// رفيق المشوار: يشغّل الصفحة والخرائط المحفوظة بدون إنترنت
const APP='rafiq-app-v1',TILES='rafiq-tiles-v1';
const PRE=['trip.html','icon-192.png','apple-touch-icon.png',
  'https://cdnjs.cloudflare.com/ajax/libs/leaflet/1.9.4/leaflet.min.css',
  'https://cdnjs.cloudflare.com/ajax/libs/leaflet/1.9.4/leaflet.min.js',
  'https://cdn.jsdelivr.net/npm/mqtt@5.15.2/dist/mqtt.min.js'];
self.addEventListener('install',e=>{self.skipWaiting();e.waitUntil(caches.open(APP).then(c=>Promise.all(PRE.map(u=>c.add(u).catch(()=>{})))))});
self.addEventListener('activate',e=>e.waitUntil(self.clients.claim()));
const ASSET_HOSTS=['cdnjs.cloudflare.com','cdn.jsdelivr.net','fonts.googleapis.com','fonts.gstatic.com'];
self.addEventListener('fetch',e=>{const r=e.request;if(r.method!=='GET')return;const u=new URL(r.url);
  // صور الخريطة: المحفوظ أولاً، وإلا من الشبكة
  if(u.hostname==='server.arcgisonline.com'&&u.pathname.includes('/tile/')){
    e.respondWith(caches.open(TILES).then(c=>c.match(r.url)).then(m=>m||fetch(r)));return}
  const mine=u.origin===self.location.origin&&(/\/trip(\.html)?$/.test(u.pathname)||/\.(png|ico)$/.test(u.pathname));
  if(!mine&&!ASSET_HOSTS.includes(u.hostname))return;
  // الصفحة والمكتبات: من الشبكة إذا فيه نت (عشان التحديثات)، ومن المحفوظ إذا ما فيه
  e.respondWith(fetch(r).then(res=>{if(res&&(res.ok||res.type==='opaque')){const cp=res.clone();caches.open(APP).then(c=>c.put(mine&&/\/trip$/.test(u.pathname)?'trip.html':r,cp))}return res})
    .catch(()=>caches.open(APP).then(c=>c.match(r,{ignoreSearch:mine}).then(m=>m||(mine&&r.mode==='navigate'?c.match('trip.html'):null))).then(m=>m||Response.error())))});
