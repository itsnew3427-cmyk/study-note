<!doctype html>
<html lang="ja">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>教科べつ勉強ノート</title>
<meta name="claude:search" content="教科ごとに勉強時間を計る学習タイマー。今日の目標リング、教科と曜日のグラフ、記録の一覧があり、アニメーションが多い。スタディログ、勉強記録アプリ。共通テスト過去問の点数を年度ごとに記入して、合計と得点率を見るタブもある。">
<style>
:root{--bg:#f2f2f7;--card:#fff;--ink:#000;--sub:#6c6c70;--line:#e5e5ea;--c:#007aff;box-sizing:border-box;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}
@media(prefers-color-scheme:dark){:root:not([data-theme="light"]){--bg:#000;--card:#1c1c1e;--ink:#fff;--sub:#98989f;--line:#38383a;color-scheme:dark}}
:root[data-theme="dark"]{--bg:#000;--card:#1c1c1e;--ink:#fff;--sub:#98989f;--line:#38383a;color-scheme:dark}
html{scroll-padding-top:env(safe-area-inset-top,0px)}
*{box-sizing:border-box}
body{margin:0;background:var(--bg);color:var(--ink);font:16px/1.5 -apple-system,system-ui,sans-serif}
main{max-width:28rem;margin:auto;padding:20px 20px 100px}
h1{font-size:2rem;margin:0 0 20px}h2{font-size:1.25rem;margin:28px 0 10px}
button,input{font:inherit;font-size:16px;color:var(--ink);background:var(--card);border:0;border-radius:12px;padding:11px 14px;min-width:0}
button{cursor:pointer;transition:transform .2s cubic-bezier(.3,2,.5,1),background .3s}button:active{transform:scale(.95)}
.row button,#undo{color:#007aff}
.chips{display:flex;flex-wrap:wrap;gap:8px}
.chips button{border-radius:20px;padding:7px 16px}.chips .on{background:var(--k);color:#fff}
.chips:has(.lock) button:not(.on){opacity:.35}
.ring{position:relative;width:min(100%,260px);margin:28px auto}
svg{display:block;width:100%;transform:rotate(-90deg)}circle{fill:none;stroke-width:8}
#arc{stroke:var(--c);stroke-linecap:round;stroke-dasharray:100;transition:stroke-dashoffset .9s,stroke .4s}
.mid{position:absolute;inset:0;display:flex;flex-direction:column;align-items:center;justify-content:center;color:var(--sub);font-size:.9rem}
#time{font-size:3.2rem;font-weight:200;color:var(--ink);font-variant-numeric:tabular-nums}
.run .ring{animation:breathe 3s ease-in-out infinite}@keyframes breathe{50%{transform:scale(1.025)}}
#go{display:block;width:100%;background:var(--c);color:#fff;border-radius:14px;padding:15px;font-weight:600;font-size:1.1rem;margin-bottom:24px}
.row{display:flex;gap:8px;margin-top:8px}.row input{flex:1}.row button{min-width:9.5em}
.bar{background:var(--card);border-radius:12px;padding:10px 14px;margin-top:8px}.bar div{display:flex;justify-content:space-between}
.track{height:6px;background:var(--line);border-radius:3px;overflow:hidden;margin-top:6px}
.track i{display:block;height:100%;width:0;background:var(--k);transition:width .9s cubic-bezier(.2,1.3,.4,1)}
.week{display:flex;gap:10px;height:160px;background:var(--card);border-radius:12px;padding:14px}
.week div{flex:1;display:flex;flex-direction:column;justify-content:flex-end;align-items:center;font-size:.7rem;color:var(--sub)}
.week i{width:60%;background:var(--c);border-radius:4px;transform-origin:bottom}
ul{list-style:none;padding:0;margin:0}small{display:block;color:var(--sub)}
li{display:flex;gap:8px;align-items:center;justify-content:space-between;background:var(--card);border-radius:12px;padding:10px 14px;margin-bottom:8px}
li span::before{content:"●";color:var(--k);margin-right:8px}li button{color:#ff3b30;background:none}
nav{position:fixed;left:0;right:0;bottom:0;display:flex;background:var(--card);border-top:1px solid var(--line);padding:6px 8px calc(6px + env(safe-area-inset-bottom,0px))}
nav button{flex:1;background:none!important;color:var(--sub)}nav .on{color:#007aff;font-weight:700}
#toast{position:fixed;left:16px;right:16px;bottom:calc(76px + env(safe-area-inset-bottom,0px));background:var(--card);box-shadow:0 4px 24px #0004;border-radius:14px;padding:8px 14px;display:flex;justify-content:space-between;align-items:center;transform:translateY(250%);visibility:hidden;transition:.4s cubic-bezier(.3,1.3,.5,1)}
#toast.on{transform:none;visibility:visible}
.fx{position:fixed;width:8px;height:8px;border-radius:50%;pointer-events:none}
#pie{width:min(100%,220px);aspect-ratio:1;border-radius:50%;margin:20px auto;-webkit-mask:radial-gradient(circle,#0000 45%,#000 46%);mask:radial-gradient(circle,#0000 45%,#000 46%)}
#p1.pie .track{display:none!important}#p1.pie .bar span:first-child::before{content:"●";color:var(--k);margin-right:8px}
[hidden]{display:none!important}
h1,h2{font-weight:800}
#range{flex-wrap:nowrap;gap:8px}#range button{flex:1;padding:9px 4px;font-weight:700;background:var(--line)}#range .on{background:var(--ink);color:var(--bg)}
#date{text-align:center;font-size:1.5rem;font-weight:800;margin:22px 0 0}
.donut{position:relative;width:min(100%,300px);margin:14px auto 22px}.donut #pie{width:100%;margin:0;-webkit-mask:radial-gradient(closest-side,#0000 68%,#000 69%);mask:radial-gradient(closest-side,#0000 68%,#000 69%)}
.center{position:absolute;inset:16%;border-radius:50%;background:var(--card);display:flex;flex-direction:column;align-items:center;justify-content:center;font-weight:700}
.center b{font-size:1.9rem;color:#0a8f7a}
.row button,#undo,nav .on{color:#0a8f7a!important}
nav .on{box-shadow:inset 0 3px #0a8f7a;border-radius:0}
@media(prefers-reduced-motion:reduce){*{animation:none!important;transition:none!important}}

#p3 .seg{display:flex;gap:6px;margin-bottom:8px}#p3 .seg button{flex:1;padding:9px 0;background:var(--line);font-weight:700;border-radius:20px}#p3 .seg .on{background:#0a8f7a;color:#fff}
#p3 .total{text-align:center;margin:16px 0;font-weight:700}#p3 .total b{display:block;font-size:2.6rem;color:#0a8f7a}
#p3 .row{justify-content:space-between;align-items:center;background:var(--card);border-radius:12px;padding:8px 14px;margin:0 0 6px}
#p3 .row input{flex:none;width:5.5em;background:var(--bg);text-align:right}#p3 .row small{display:inline;width:3.5em}#p3 .row span:first-child{flex:1}#p3 input:disabled{opacity:.4}
#p3 details input{text-align:left}#p3 details input.n{flex:1;width:auto}
#p3 .wrap{overflow-x:auto;background:var(--card);border-radius:12px}
#p3 table{border-collapse:collapse;font-size:.85rem;white-space:nowrap;width:100%}
#p3 th,#p3 td{padding:8px 10px;border-bottom:1px solid var(--line);text-align:right}#p3 th:first-child{text-align:left;position:sticky;left:0;background:var(--card)}
#p3 summary{margin-top:22px;color:#0a8f7a;font-weight:700}

@media (orientation:landscape){
main{max-width:52rem;padding-left:max(20px,env(safe-area-inset-left));padding-right:max(20px,env(safe-area-inset-right))}
#p0{display:grid;grid-template-columns:minmax(0,2fr) minmax(0,3fr);column-gap:24px;align-content:start;align-items:start}
#p0>*{grid-column:2}
#p0>.ring{grid-column:1;grid-row:1/span 12;position:sticky;top:12px;width:min(100%,260px,calc(100vh - 110px));margin:0 auto}
}
</style>
</head>
<body>
<main>
<h1 id="title">計る</h1>
<section id="p0">
 <div class="chips" id="chips"></div><div class="chips" id="kids" style="margin-top:10px"></div>
 <div class="ring"><svg viewBox="0 0 120 120"><circle cx="60" cy="60" r="52" stroke="var(--line)"/><circle id="arc" cx="60" cy="60" r="52" pathLength="100" stroke-dashoffset="100"/></svg>
  <div class="mid"><span id="label"></span><span id="time"></span><span id="goalText"></span></div></div>
 <button id="go"></button>
 <div class="row"><input id="new" placeholder="新しい教科名" aria-label="新しい教科名"><button id="add">教科を追加</button></div>
 <div class="row"><input id="newKid" placeholder="例：世界史" aria-label="選んだ教科の新しい区分"><button id="addKid">区分を追加</button></div>
 <div class="row" style="flex-wrap:wrap"><button id="del"></button><button id="delKid"></button></div>
 <div class="row"><input id="min" type="number" inputmode="numeric" min="1" placeholder="分を手入力" aria-label="手入力する分"><button id="manual">記録を追加</button></div>
 <div class="row"><input id="goal" type="number" inputmode="numeric" min="1" aria-label="1日の目標（分）"><button id="setGoal">目標（分）を変更</button></div>
</section>
<section id="p1" hidden>
 <div class="chips" id="range"></div><p id="date"></p><div class="donut"><div id="pie" role="img" aria-label="教科ごとの割合の円グラフ"></div><div class="center"><span id="plabel"></span><b id="total"></b></div></div><div id="bars"></div>
 <h2>直近7日間</h2><div class="week" id="week"></div>
</section>
<section id="p2" hidden><ul id="list"></ul></section>
<section id="p3" hidden>
<div class="seg" id="sc-years"></div>
<div class="seg" id="sc-kinds"></div>
<div class="total"><span id="sc-label"></span><b id="sc-sum"></b><span id="sc-rate"></span></div>
<div id="sc-inputs"></div>
<details><summary>科目名・満点を変える</summary><div id="sc-edit" style="margin-top:8px"></div></details>
<h2>全年度の一覧</h2>
<div class="wrap"><table id="sc-table"></table></div>
</section>
</main>
<div id="toast" role="status"><span id="msg"></span><button id="undo">元に戻す</button></div>
<nav id="nav"></nav>
<script>
const $=id=>document.getElementById(id);
let d={subs:["国語","数学","英語","理科","社会"],logs:[],run:null};
try{d=JSON.parse(localStorage.getItem("study"))||d}catch(e){}
d.goal=d.goal||120;
d.kids=d.kids||{"国語":["現代文","古文","漢文"],"社会":["日本史","政治経済"]};
d.col=d.col||{};d.subs.forEach((s,i)=>{if(!(s in d.col))d.col[s]=i});
const save=()=>{try{localStorage.setItem("study",JSON.stringify(d))}catch(e){}};
const still=matchMedia("(prefers-reduced-motion:reduce)").matches;
const COL=["#d9467a","#3b6fe0","#8a4fd3","#168a63","#c26a10","#0f86a0","#b8453a"];
const col=s=>{if(!(s in d.col))d.col[s]=Object.keys(d.col).length;return COL[d.col[s]%COL.length]};
let kid=d.run&&d.run.kid||"",sel=d.run?d.run.sub:d.subs[0],range=7,page=0,pie=true,timer,last;
const el=(t,x,c)=>{const e=document.createElement(t);if(x!==undefined)e.textContent=x;if(c)e.className=c;return e};
const fmt=s=>{const m=Math.round(s/60);return !s?"0分":m<1?"1分未満":(m>=60?Math.floor(m/60)+"時間":"")+m%60+"分"};
const day=(n=0)=>{const t=new Date();t.setHours(0,0,0,0);t.setDate(t.getDate()-n);return +t};
const sum=a=>a.reduce((x,l)=>x+l.sec,0);
const enter=(e,i)=>{if(!still)e.animate([{opacity:0,transform:"translateY(24px) scale(.95)"},{opacity:1,transform:"none"}],{duration:450,delay:i*60,easing:"cubic-bezier(.2,1.4,.4,1)",fill:"backwards"})};
function toast(m,undo){$("msg").textContent=m;$("undo").hidden=!undo;$("undo").onclick=()=>{undo();save();draw();$("toast").className=""};$("toast").className="on";clearTimeout(timer);timer=setTimeout(()=>$("toast").className="",4000)}
function confetti(){if(still)return;const r=$("go").getBoundingClientRect();for(let i=0;i<50;i++){const p=el("i",undefined,"fx");p.style.background=COL[i%COL.length];p.style.left=r.left+r.width/2+"px";p.style.top=r.top+"px";document.body.append(p);const x=(Math.random()-.5)*360,y=-80-Math.random()*250;p.animate([{transform:"none"},{transform:`translate(${x}px,${y}px) rotate(300deg)`,offset:.55},{transform:`translate(${x*1.2}px,${y+320}px) rotate(700deg)`,opacity:0}],{duration:1200+Math.random()*600,easing:"ease-out"}).onfinish=()=>p.remove()}}
function tick(){
 const s=d.run?Math.floor((Date.now()-d.run.at)/1000):0,today=sum(d.logs.filter(l=>l.at>=day()))+s;
 $("time").textContent=Math.floor(s/3600)+":"+String(Math.floor(s/60)%60).padStart(2,"0")+":"+String(s%60).padStart(2,"0");
 $("arc").style.strokeDashoffset=100-Math.min(100,today/60/d.goal*100);
 $("arc").style.opacity=today?1:0;
 $("goalText").textContent=today>=d.goal*60?"今日の目標を達成！":"今日 "+fmt(today)+" / "+d.goal+"分";
}
function chips(box,items,on,pick,color){box.replaceChildren(...items.map(([v,n])=>{const b=el("button",n,v===on?"on":"");b.style.setProperty("--k",color(v));b.setAttribute("aria-pressed",v===on);b.onclick=()=>pick(v);return b}))}
function draw(){
 document.body.className=d.run?"run":"";
 document.documentElement.style.setProperty("--c",col(sel));
 chips($("chips"),d.subs.map(s=>[s,s]),sel,s=>{if(d.run)return toast("計測中は教科を変えられません");sel=s;kid="";draw()},col);
 const ks=d.kids[sel]||[];
 chips($("kids"),ks.length?[["","指定なし"],...ks.map(k=>[k,k])]:[],kid,k=>{if(d.run)return toast("計測中は区分を変えられません");kid=k;draw()},()=>col(sel));
 if(d.run&&ks.length)$("kids").firstChild.classList.add("lock");
 $("del").textContent="教科「"+sel+"」を削除";$("delKid").textContent="区分「"+kid+"」を削除";$("delKid").hidden=!kid;
 if(d.run)$("chips").firstChild.classList.add("lock");
 $("label").textContent=sel+(kid?"・"+kid:"")+(d.run?" を勉強中":"");
 $("go").textContent=d.run?"終了して記録する":"開始する";
 $("goal").value=d.goal;
 chips($("range"),[[1,"今日"],[7,"7日"],[30,"30日"],[0,"全期間"]],range,v=>{range=v;draw();show()},()=>"var(--c)");
 const tot=[...new Set([...d.subs,...d.logs.map(l=>l.sub)])].map(s=>[s,sum(d.logs.filter(l=>l.sub===s&&(!range||l.at>=day(range-1))))]).sort((a,b)=>b[1]-a[1]),max=Math.max(1,tot[0][1]);
 $("bars").replaceChildren(...tot.map(([s,v])=>{const b=el("div",undefined,"bar"),h=el("div"),t=el("span",undefined,"track"),i=el("i");h.append(el("span",s),el("b",fmt(v)));t.style.display="block";i.style.setProperty("--k",col(s));i.dataset.w=v/max*100+"%";i.style.width=i.dataset.w;t.append(i);b.append(h,t);return b}));
 const all=sum(tot.map(x=>({sec:x[1]})));let acc=0;
 $("p1").className=pie?"pie":"";$("pie").hidden=!pie;
 $("pie").style.background=all?`conic-gradient(${tot.filter(x=>x[1]).map(([s,v])=>`${col(s)} ${acc/all*100}% ${(acc+=v)/all*100}%`).join()})`:"var(--line)";
 [...$("bars").children].forEach((b,n)=>{b.style.setProperty("--k",col(tot[n][0]));const part={};d.logs.filter(l=>l.sub===tot[n][0]&&l.kid&&(!range||l.at>=day(range-1))).forEach(l=>part[l.kid]=(part[l.kid]||0)+l.sec);Object.entries(part).forEach(([k,v])=>b.append(el("small","　└ "+k+"　"+fmt(v))));if(pie&&all)b.querySelector("b").textContent+="（"+Math.round(tot[n][1]/all*100)+"%）"});
 const now=new Date(),md=t=>t.getFullYear()+"."+(t.getMonth()+1)+"."+t.getDate();
 $("date").textContent=range===1?md(now):range?md(new Date(day(range-1)))+" 〜 "+(now.getMonth()+1)+"."+now.getDate():"これまで全部";
 $("plabel").textContent=all?"勉強時間":"記録するとグラフが出ます";$("total").textContent=fmt(all);
 const w=[6,5,4,3,2,1,0].map(n=>[new Date(day(n)),sum(d.logs.filter(l=>l.at>=day(n)&&(n===0||l.at<day(n-1))))]),wm=Math.max(1,...w.map(x=>x[1]));
 $("week").replaceChildren(...w.map(([t,v])=>{const c=el("div"),i=el("i");i.style.height=v/wm*75+"%";c.title=fmt(v);c.append(el("span",v?Math.round(v/60)+"分":""),i,el("span","日月火水木金土"[t.getDay()]));return c}));
 $("list").replaceChildren(...[...d.logs].sort((a,b)=>b.at-a.at).map(l=>{const li=el("li"),t=el("span",l.sub+(l.kid?"・"+l.kid:"")+"　"+fmt(l.sec)),x=el("button","削除");li.style.setProperty("--k",col(l.sub));t.append(el("small",new Date(l.at).toLocaleString("ja-JP",{month:"numeric",day:"numeric",hour:"2-digit",minute:"2-digit"})));
  x.onclick=()=>{x.disabled=true;const go=()=>{d.logs.splice(d.logs.indexOf(l),1);save();draw();toast("削除しました",()=>d.logs.push(l))};if(still)go();else li.animate([{},{transform:"translateX(110%)",opacity:0}],{duration:300,fill:"forwards"}).onfinish=go};
  li.append(t,x);return li}));
 if(!d.logs.length)$("list").append(el("p","まだ記録がありません。「計る」で開始しましょう。"));
 tick();
}
function show(){
 [0,1,2,3].forEach(i=>$("p"+i).hidden=i!==page);$("title").textContent=["計る","レポート","記録","点数"][page];
 chips($("nav"),[[0,"計る"],[1,"レポート"],[2,"記録"],[3,"点数"]],page,v=>{page=v;draw();show();scrollTo(0,0)},()=>"transparent");
 [...$("p"+page).querySelectorAll(page===0?":scope>*":page===1?".bar,.week":page===3?":scope>*":"li")].slice(0,12).forEach(enter);
 if(page===1&&!still){if(pie)$("pie").animate([{transform:"rotate(-180deg) scale(.4)",opacity:0},{transform:"none",opacity:1}],{duration:700,easing:"cubic-bezier(.2,1.4,.4,1)"});$("bars").querySelectorAll("i").forEach(i=>{i.style.width="0";i.offsetWidth;i.style.width=i.dataset.w});$("week").querySelectorAll("i").forEach((i,n)=>i.animate([{transform:"scaleY(0)"},{transform:"scaleY(1)"}],{duration:700,delay:n*70,easing:"cubic-bezier(.2,1.5,.4,1)",fill:"backwards"}))}
}
function record(sub,at,sec,k){const l={sub,kid:k,at,sec};d.logs.push(l);save();draw();confetti();toast(sub+"を"+fmt(sec)+"記録しました",()=>d.logs.splice(d.logs.indexOf(l),1))}
$("go").onclick=()=>{if(d.run){const r=d.run;d.run=null;record(r.sub,r.at,Math.max(1,Math.floor((Date.now()-r.at)/1000)),r.kid)}else{d.run={sub:sel,kid,at:Date.now()};save();draw()}};
$("manual").onclick=()=>{const m=Math.floor(+$("min").value);if(!(m>0&&m<=1440))return toast("1〜1440の分数を入力してください");$("min").value="";record(sel,Date.now(),m*60,kid)};
$("add").onclick=()=>{const v=$("new").value.trim();if(!v||d.subs.includes(v))return toast("まだ無い教科名を入力してください");d.subs.push(v);$("new").value="";if(!d.run){sel=v;kid=""}save();draw()};
$("addKid").onclick=()=>{const v=$("newKid").value.trim(),a=d.kids[sel]||[];if(!v||a.includes(v))return toast("まだ無い区分名を入力してください");d.kids[sel]=[...a,v];$("newKid").value="";if(!d.run)kid=v;save();draw()};
const twice=(b,f)=>b.onclick=()=>{if(d.run)return toast("計測中は削除できません");if(b.textContent!=="もう一度押すと削除"){b.textContent="もう一度押すと削除";return}f()};
twice($("del"),()=>{if(d.subs.length<2)return toast("最後の1教科は削除できません");const s=sel,i=d.subs.indexOf(s);d.subs.splice(i,1);sel=d.subs[0];kid="";save();draw();toast(s+"を削除しました",()=>{d.subs.splice(i,0,s);sel=s})});
twice($("delKid"),()=>{const s=sel,k=kid,old=d.kids[s];d.kids[s]=old.filter(x=>x!==k);kid="";save();draw();toast(k+"を削除しました",()=>{d.kids[s]=old})});
$("setGoal").onclick=()=>{const m=Math.floor(+$("goal").value);if(!(m>0))return toast("目標は1分以上にしてください");d.goal=m;save();draw();toast("目標を"+m+"分にしました")};
setInterval(tick,1000);draw();show();
;(()=>{
const Y=[2021,2022,2023,2024,2025,2026],K=["本試","追試"];
let d={subs:[["国語",200],["数学ⅠA",100],["数学ⅡBC",100],["英語R",100],["英語L",100],["理科①",100],["理科②",100],["地歴公民",100],["情報Ⅰ",100]],s:{}};
try{d=JSON.parse(localStorage.getItem("scores"))||d}catch(e){}
const save=()=>{try{localStorage.setItem("scores",JSON.stringify(d))}catch(e){}};
let y=2026,k="本試";
const el=(t,x)=>{const e=document.createElement(t);if(x!==undefined)e.textContent=x;return e};
const off=(yy,i)=>i===8&&yy<2025;
function calc(yy,kk){let a=0,m=0,n=0;const v=d.s[yy+kk]||[];d.subs.forEach(([,max],i)=>{if(!off(yy,i)&&v[i]!=null){a+=v[i];m+=max;n++}});return{a,m,n,v}}
function seg(box,list,cur,pick){box.replaceChildren(...list.map(x=>{const b=el("button",x);if(x===cur)b.className="on";b.onclick=()=>{pick(x);draw()};return b}))}
function summary(){
 const c=calc(y,k);
 $("sc-label").textContent=y+"年 "+k+"の合計";
 $("sc-sum").textContent=c.n?c.a+" / "+c.m:"未記入";
 $("sc-rate").textContent=c.n?"得点率 "+(c.a/c.m*100).toFixed(1)+"%（記入した"+c.n+"科目）":"点数を入れると自動で計算します";
 const tr=(t,cells)=>{const r=el("tr");r.append(el("th",t),...cells.map(x=>el(t==="年度"?"th":"td",x)));return r};
 $("sc-table").replaceChildren(tr("年度",[...d.subs.map(x=>x[0]),"合計","得点率"]),...[...Y].reverse().flatMap(yy=>K.map(kk=>{const c=calc(yy,kk);return tr(yy+" "+kk,[...d.subs.map((_,i)=>off(yy,i)?"—":c.v[i]??""),c.n?c.a+"/"+c.m:"",c.n?Math.round(c.a/c.m*100)+"%":""])})));
}
function draw(){
 seg($("sc-years"),Y,y,v=>y=v);seg($("sc-kinds"),K,k,v=>k=v);
 const key=y+k;
 $("sc-inputs").replaceChildren(...d.subs.map(([name,max],i)=>{
  const r=el("label"),inp=el("input");r.className="row";inp.type="number";inp.inputMode="numeric";inp.min=0;inp.max=max;inp.disabled=off(y,i);inp.value=off(y,i)?"":(d.s[key]||[])[i]??"";if(off(y,i))inp.placeholder="なし";
  inp.oninput=()=>{const n=inp.value===""?null:Math.min(max,Math.max(0,Math.floor(+inp.value)));d.s[key]=d.s[key]||[];d.s[key][i]=n;save();summary()};
  inp.onchange=()=>{inp.value=(d.s[key]||[])[i]??""};
  r.append(el("span",name),inp,el("small","/ "+max));return r}));
 summary();
}
$("sc-edit").replaceChildren(...d.subs.map((s,i)=>{const r=el("div"),a=el("input"),b=el("input");r.className="row";a.className="n";a.value=s[0];a.setAttribute("aria-label","科目名");b.value=s[1];b.type="number";b.setAttribute("aria-label","満点");
 a.onchange=()=>{s[0]=a.value.trim()||s[0];a.value=s[0];save();draw()};
 b.onchange=()=>{s[1]=Math.max(1,Math.floor(+b.value)||s[1]);b.value=s[1];save();draw()};
 r.append(a,b);return r}));
draw();
})();
</script>
<script>
(()=>{
const b=document.createElement("button");b.textContent="時計の操作をオンにする";
b.style.cssText="display:block;width:100%;margin:-12px 0 24px";$("go").after(b);
if(!("mediaSession" in navigator)){b.disabled=true;b.textContent="このブラウザは時計の操作に未対応";return}
const n=8000*30,v=new DataView(new ArrayBuffer(44+n)),str=(o,s)=>[...s].forEach((c,i)=>v.setUint8(o+i,c.charCodeAt(0)));
str(0,"RIFF");v.setUint32(4,36+n,true);str(8,"WAVEfmt ");v.setUint32(16,16,true);v.setUint16(20,1,true);v.setUint16(22,1,true);v.setUint32(24,8000,true);v.setUint32(28,8000,true);v.setUint16(32,1,true);v.setUint16(34,8,true);str(36,"data");v.setUint32(40,n,true);
for(let i=0;i<n;i++)v.setUint8(44+i,128);
const a=new Audio(URL.createObjectURL(new Blob([v],{type:"audio/wav"})));a.loop=true;
const info=()=>{if(window.MediaMetadata)navigator.mediaSession.metadata=new MediaMetadata({title:d.run?$("label").textContent+"（前へ＝終了）":sel+(kid?"・"+kid:"")+" 停止中",artist:"次へ＝開始／前へ＝終了・教科変更"})};
const set=on=>{if(!!d.run!==on)$("go").click();info()};
const h=(k,f)=>{try{navigator.mediaSession.setActionHandler(k,f)}catch(e){}};
h("nexttrack",()=>set(true));h("previoustrack",()=>{if(d.run)return set(false);const c=$("chips").children;c[(d.subs.indexOf(sel)+1)%c.length].click()});
h("play",()=>a.play());h("pause",()=>a.pause());
a.onplay=()=>{b.textContent="時計の操作：オン";info()};
a.onpause=()=>{b.textContent="時計の操作をオンにする"};
b.onclick=()=>a.paused?a.play().catch(()=>toast("音声を開始できませんでした")):a.pause();
new MutationObserver(info).observe($("go"),{childList:true});
})();
</script>
<link href="https://fonts.googleapis.com/css2?family=Cherry+Bomb+One&display=swap" rel="stylesheet">
<style>
#big{display:none}
@media(orientation:landscape) and (max-height:500px){
#big.on{display:flex;position:fixed;inset:0;z-index:20;background:#000;color:#fff;flex-direction:column;align-items:center;justify-content:center;gap:6px;--t:#6fe08a}
#big div.n{font:400 min(54vh,23vw)/1.1 "Cherry Bomb One",ui-rounded,system-ui,sans-serif;color:var(--t);display:flex}
#big .n span{width:.6em;text-align:center}#big .n span.c{width:.34em;color:#fff;opacity:.5;transform:translateY(-.06em)}#big .n span.c~span{color:color-mix(in srgb,var(--t) 55%,#fff)}
#big .n span{width:.78em;background:radial-gradient(ellipse 30% 14% at 34% 26%,#fff9,#fff0),linear-gradient(170deg,color-mix(in srgb,var(--t) 65%,#fff),var(--t) 55%,color-mix(in srgb,var(--t) 70%,#000));-webkit-background-clip:text;background-clip:text;-webkit-text-fill-color:transparent;filter:drop-shadow(0 .05em .04em #0009);animation:float 3s ease-in-out infinite}
#big .n span:nth-child(even){animation-delay:-1.5s}#big .n span.c{width:.34em}
@keyframes float{50%{translate:0 -.025em}}
#big .g{width:60%;height:12px;border-radius:6px;background:#222;overflow:hidden}#big .g i{display:block;height:100%;background:var(--t);border-radius:6px;transition:width 1s}
#big button{background:#222;color:#fff}
#big .dots{display:flex;gap:10px}#big .dots button{width:28px;height:28px;padding:0;border-radius:50%}
#big .x{position:absolute;top:12px;right:max(16px,env(safe-area-inset-right))}
}
#big .n span{background:none;-webkit-text-fill-color:var(--t);-webkit-text-stroke:.09em var(--t)}
#big .n span.c{width:.36em}
#big::after{content:"太字版";position:absolute;left:max(16px,env(safe-area-inset-left));top:12px;font-size:12px;color:#888}
</style>
<div id="big"><button class="x" aria-label="閉じる">✕</button><span></span><div class="n"></div><div class="g"><i></i></div><button class="go"></button><div class="dots"></div></div>
<script>
(()=>{
const o=$("big"),q=s=>o.querySelector(s);let closed=false,color="#6fe08a";
try{color=localStorage.getItem("clockColor")||color}catch(e){}
const paint=c=>{color=c;o.style.setProperty("--t",c);try{localStorage.setItem("clockColor",c)}catch(e){}};
["#5aa9f0","#a98cff","#ff7096","#ffd84d","#ffa257","#6fe08a","#35d0d8"].forEach(c=>{const b=document.createElement("button");b.style.background=c;b.setAttribute("aria-label","色 "+c);b.onclick=()=>paint(c);q(".dots").append(b)});
paint(color);
const p=x=>String(x).padStart(2,"0");
const update=()=>{
 let a,b;
 if(d.run){const s=Math.floor((Date.now()-d.run.at)/1000);[a,b]=s<3600?[Math.floor(s/60),s%60]:[Math.floor(s/3600),Math.floor(s/60)%60]}
 else{const t=new Date();[a,b]=[t.getHours(),t.getMinutes()]}
 const t=p(a)+":"+p(b),n=q(".n");
 while(n.children.length>t.length)n.lastChild.remove();
 while(n.children.length<t.length)n.append(document.createElement("span"));
 [...t].forEach((c,i)=>{const e=n.children[i];if(e.textContent!==c)e.textContent=c;e.className=c===":"?"c":""});
 const done=sum(d.logs.filter(l=>l.at>=day()))+(d.run?(Date.now()-d.run.at)/1000:0);
 q(".g i").style.width=Math.min(100,done/60/d.goal*100)+"%";
 q("span").textContent=d.run?$("label").textContent:sel+"　現在の時刻";
 q(".go").textContent=$("go").textContent;
 o.className=page===0&&!closed?"on":"";
};
q(".go").onclick=()=>{$("go").click();update()};
q(".x").onclick=()=>{closed=true;update()};
matchMedia("(orientation:portrait)").addEventListener("change",()=>{closed=false;update()});
setInterval(update,500);update();
})();
</script>
</body>
</html>
