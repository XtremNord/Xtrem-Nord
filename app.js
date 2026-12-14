// Configuration Supabase à renseigner après création du projet (voir README.md).
const SUPABASE_URL = 'REMPLACER_PAR_URL_SUPABASE';
const SUPABASE_ANON_KEY = 'REMPLACER_PAR_CLE_PUBLIQUE_SUPABASE';
const configured = SUPABASE_URL.startsWith('https://') && !SUPABASE_URL.includes('REMPLACER') && !SUPABASE_ANON_KEY.includes('REMPLACER');
const db = configured && window.supabase ? window.supabase.createClient(SUPABASE_URL,SUPABASE_ANON_KEY) : null;
const esc = s => String(s ?? '').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
const dateFR = d => new Date(d).toLocaleDateString('fr-FR',{day:'numeric',month:'long',year:'numeric'});
async function loadPublic(){if(!db)return;const {data,error}=await db.from('content').select('*').eq('status','approved').order('created_at',{ascending:false});if(error)return;const projects=data.filter(x=>x.type==='project');const news=data.filter(x=>['news','event','photo'].includes(x.type));document.querySelector('#project-list').innerHTML=projects.length?projects.map(card).join(''):'<p class="empty">Les projets de l’association seront bientôt présentés ici.</p>';document.querySelector('#news-list').innerHTML=news.length?news.map(card).join(''):'<p class="empty">Les actualités validées par l’équipe apparaîtront ici.</p>';}
function card(x){return `<article class="content-card">${x.image_url?`<img src="${esc(x.image_url)}" alt="">`:''}<time>${esc(x.type==='event'?'ÉVÉNEMENT':x.type==='project'?'PROJET':x.type==='photo'?'GALERIE':'ACTUALITÉ')} · ${dateFR(x.created_at)}</time><h3>${esc(x.title)}</h3><p>${esc(x.body)}</p></article>`}
const toggle=document.querySelector('.nav-toggle');toggle?.addEventListener('click',()=>document.querySelector('.nav').classList.toggle('open'));
document.querySelectorAll('.nav a').forEach(a=>a.addEventListener('click',()=>document.querySelector('.nav').classList.remove('open')));loadPublic();
