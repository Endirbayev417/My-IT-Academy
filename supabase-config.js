const SB_URL = "https://bnbqoyhpkucabmdsxguu.supabase.co";
const SB_KEY = "sb_publishable_lmid3q1u0j2msLVaL1jedQ_juTEs4tp";
const ADMIN_EMAIL = ""; // Укажите email администратора при необходимости
const PREMIUM_CONTACT = ""; // Укажите контакт для активации Premium

let sb = null, user = null, tm, prem = false;

function push() {
  if (!sb || !user) return;
  clearTimeout(tm);
  tm = setTimeout(async () => {
    const { error } = await sb
      .from("progress")
      .upsert({
        user_id: user.id,
        data: S,
        updated_at: new Date().toISOString()
      });
    if (error) console.warn("Supabase push error:", error.message);
  }, 1500);
}

async function pull() {
  if (!sb || !user) return;
  try {
    const { data, error } = await sb
      .from("progress")
      .select("data")
      .eq("user_id", user.id)
      .maybeSingle();
    if (!error && data && data.data && Object.keys(data.data).length) {
      Object.assign(S, data.data);
      S.day = S.day || {};
    } else {
      push();
    }
    localStorage.setItem("mia", JSON.stringify(S));
  } catch (e) {
    console.warn("Supabase pull error:", e);
  }
  if (typeof loadProf === "function") {
    await loadProf();
  }
}

window.sbReady = (async function initSB() {
  if (!SB_URL || !SB_KEY) {
    if (typeof render === "function") render();
    return;
  }
  try {
    if (!window.supabase) {
      await new Promise((resolve, reject) => {
        const s = document.createElement("script");
        s.src = "https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2.45.4/dist/umd/supabase.js";
        s.onload = resolve;
        s.onerror = reject;
        document.head.appendChild(s);
      });
    }
    sb = window.supabase.createClient(SB_URL, SB_KEY);

    sb.auth.onAuthStateChange(async (ev, session) => {
      if (ev === "SIGNED_IN" && session && session.user) {
        user = session.user;
        await pull();
        if (typeof closeOverlays === "function") closeOverlays();
        if (typeof render === "function") render();
      } else if (ev === "SIGNED_OUT") {
        user = null;
        prem = false;
        if (typeof render === "function") render();
      }
    });

    const { data } = await sb.auth.getSession();
    if (data && data.session && data.session.user) {
      user = data.session.user;
      await pull();
      if (typeof closeOverlays === "function") closeOverlays();
    }
    if (typeof render === "function") render();
  } catch (e) {
    console.warn("Supabase init error:", e);
    if (typeof render === "function") render();
  }
})();
