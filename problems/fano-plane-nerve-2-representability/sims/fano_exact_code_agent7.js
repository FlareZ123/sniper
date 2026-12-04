// Agent 7, 2026-12-04. Exact sign-enumeration and integer geometry checker.
// Run: node fano_exact_code_agent7.js
function run() {
  "use strict";
  const assert=(x,m)=>{if(!x)throw new Error(m)};
  const V=[0,1,2,3,4,5,6];
  const L=[[0,1,2],[0,3,4],[0,5,6],[1,3,5],[1,4,6],[2,3,6],[2,4,5]];
  const key=a=>a.slice().sort((x,y)=>x-y).join("");
  const lines=new Set(L.map(key));
  const choose=(a,k)=>k===0?[[]]:a.flatMap((x,i)=>choose(a.slice(i+1),k-1).map(t=>[x,...t]));
  const perms=a=>a.length===0?[[]]:a.flatMap((x,i)=>perms(a.filter((_,j)=>i!==j)).map(t=>[x,...t]));
  const T=choose(V,3), id=new Map(T.map((t,i)=>[key(t),i]));
  const sgn=a=>a.reduce((s,x,i)=>s*a.slice(i+1).reduce((r,y)=>r*(x>y?-1:1),1),1);
  const ref=(a,b,c)=>[id.get(key([a,b,c])),sgn([a,b,c])];
  const aut=perms(V).filter(p=>L.every(l=>lines.has(key(l.map(x=>p[x])))));
  assert(aut.length===168&&new Set(aut.map(p=>p[0])).size===7,"Fano automorphisms");
  for(const p of V) assert(key(V.filter(i=>L[i].includes(p)))===key(L[p]),"symmetric incidence");
  const gps=[], cs=[];
  for(const a of V)for(const [b,c,d,e] of choose(V.filter(x=>x!==a),4))
    gps.push([[ref(a,b,c),ref(a,d,e),1],[ref(a,b,d),ref(a,c,e),-1],[ref(a,b,e),ref(a,c,d),1]]);
  for(const l of L)for(const p of V.filter(x=>!l.includes(x))) {
    const [a,b,c]=l;cs.push([ref(a,b,c),ref(a,b,p),ref(b,c,p),ref(c,a,p)]);
  }
  assert(gps.length===105&&cs.length===28,"constraint counts");
  const value=Array(35).fill(null), rv=([i,s])=>value[i]===null?null:s*value[i];
  const chi=(a,b,c)=>new Set([a,b,c]).size<3?0:rv(ref(a,b,c));
  const gpOK=g=>{let terms=[];for(const [x,y,s] of g){let a=rv(x),b=rv(y);if(a===null||b===null)return true;terms.push(s*a*b)}return terms.every(x=>x===0)||(terms.some(x=>x>0)&&terms.some(x=>x<0))};
  const cOK=c=>{let a=c.map(rv);return a.some(x=>x===null)||a[0]===0||a.slice(1).some(x=>x*a[0]<0)};
  const depGP=T.map((_,i)=>gps.filter(g=>g.some(([x,y])=>x[0]===i||y[0]===i)));
  const depC=T.map((_,i)=>cs.filter(c=>c.some(x=>x[0]===i)));
  const edges=L.map(l=>choose(l,2));
  const crosses=([a,b],[c,d])=>chi(a,b,c)*chi(a,b,d)<0&&chi(c,d,a)*chi(c,d,b)<0;
  function forbiddenCrossing(){
    for(const [i,j] of choose(V,2))for(const e of edges[i])for(const f of edges[j])if(crosses(e,f))for(const k of V) {
      if(k===i||k===j||lines.has(key([i,j,k])))continue;
      const l=L[k], o=chi(...l);if(o===0)continue;
      const onSide=(g,a,b)=>g.every(x=>o*chi(a,b,x)>=0);
      if(l.every((a,h)=>onSide(e,a,l[(h+1)%3])||onSide(f,a,l[(h+1)%3])))return true;
    }
    return false;
  }
  const inCone=(p,r,i)=>{
    const [a,b]=L[i].filter(x=>x!==p),o=chi(p,a,b);
    return o===0?(r===a||r===b):o*chi(p,a,r)>=0&&o*chi(p,r,b)>=0;
  };
  function localPairs(){
    let n=0;
    for(const p of V)for(const [i,j] of choose(L[p],2)){
      const k=L[p].find(x=>x!==i&&x!==j);
      if(V.some(r=>r!==p&&inCone(p,r,i)&&inCone(p,r,j)&&!inCone(p,r,k)))n++;
    }
    return n;
  }
  function oppositeCrossings(){
    return choose(V,2).filter(([i,j])=>{
      const p=L[i].find(x=>L[j].includes(x));
      return crosses(L[i].filter(x=>x!==p),L[j].filter(x=>x!==p));
    });
  }
  function middle(p,l){
    if(chi(...l)!==0)return false;
    const [a,b]=l.filter(x=>x!==p),z=V.find(x=>!l.includes(x));
    return chi(z,a,p)*chi(z,p,b)>0;
  }
  const hist={}, survives=[], stats={orders:0,nodes:0,signs:0,excluded:0,doubleMiddle:0,oppositeNotOne:0};
  function visit(){
    stats.signs++;
    if(forbiddenCrossing()){stats.excluded++;return;}
    const opp=oppositeCrossings(), double=V.some(p=>L[p].filter(i=>middle(p,L[i])).length>=2);
    if(opp.length!==1)stats.oppositeNotOne++;
    if(double)stats.doubleMiddle++;
    const n=localPairs();hist[n]=(hist[n]||0)+1;
    survives.push({s:value.map(x=>x===0?"0":x>0?"+":"-").join(""),opposite:opp.map(x=>x.map(i=>i+1).join("")),local:n,double});
  }
  function dfs(v,h){
    stats.nodes++;
    if(h===v.length){visit();return;}
    const i=v[h];
    for(const w of (lines.has(key(T[i]))?[-1,0,1]:[-1,1])){
      value[i]=w;
      if(depGP[i].every(gpOK)&&depC[i].every(cOK))dfs(v,h+1);
    }
    value[i]=null;
  }
  // Radial weak orders around an extreme point. Every tie has two labels forming a Fano line with 0.
  const orbit=new Set(), stab=aut.filter(p=>p[0]===0), orders=perms(V.slice(1));
  assert(stab.length===24,"stabilizer");
  for(const o of orders)for(let mask=0;mask<32;mask++){
    if(o.slice(0,5).some((a,h)=>(mask>>h&1)&&(!lines.has(key([0,a,o[h+1]]))||(h<4&&(mask>>(h+1)&1)))))continue;
    const rank=Array(7).fill(-1);let top=0;
    for(let i=0;i<6;i++){rank[o[i]]=top;if(i<5&&!(mask>>i&1))top++;}
    const sig=rank.slice(1).join("");
    if(orbit.has(sig))continue;
    for(const p of stab){
      const r=Array(7).fill(-1);for(let i=1;i<7;i++)r[p[i]]=rank[i];
      orbit.add(r.slice(1).join(""));orbit.add(r.slice(1).map(x=>top-x).join(""));
    }
    stats.orders++;value.fill(null);
    for(const [i,j] of choose(V.slice(1),2))value[id.get(key([0,i,j]))]=Math.sign(rank[j]-rank[i]);
    // It is safe to omit constraints already fully assigned at the root: that only enlarges the necessary-condition superset.
    dfs(V.flatMap(()=>[]).concat(T.map((_,i)=>i).filter(i=>value[i]===null)),0);
  }
  assert(stats.orders===29&&stats.nodes===63998&&stats.signs===1511&&stats.excluded===1481,"census mismatch");
  assert(survives.length===30&&stats.doubleMiddle===0&&stats.oppositeNotOne===0,"structural lemma");
  assert(JSON.stringify(hist)===JSON.stringify({5:12,6:6,7:8,8:4}),"triangle lower bound");
  // An exact five-pair realization, via integer homogeneous supporting-line intersections.
  const P=[[-9,-1],[0,2],[5,4],[3,1],[4,3],[7,-1],[5,1]];
  const orient=(a,b,c)=>(b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0]);
  const tr=L.map(l=>{let t=l.map(i=>P[i]);assert(orient(...t)!==0,"degenerate upper witness");if(orient(...t)<0)[t[1],t[2]]=[t[2],t[1]];return t});
  const hs=tr.map(t=>t.map((a,i)=>{const b=t[(i+1)%3],dx=b[0]-a[0],dy=b[1]-a[1];return [-dy,dx,dy*a[0]-dx*a[1]]}));
  const val=(h,p)=>h[0]*p[0]+h[1]*p[1]+h[2]*p[2];
  const inside=(i,p)=>hs[i].every(h=>val(h,p)>=0);
  const label=p=>V.filter(i=>inside(i,p));
  function vertices(S){
    const h=S.flatMap(i=>hs[i]), out=[];
    for(const [a,b] of choose(h,2)){
      let d=a[0]*b[1]-a[1]*b[0];if(!d)continue;
      let p=[a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],d];if(d<0)p=p.map(x=>-x);
      if(h.every(x=>val(x,p)>=0))out.push(p);
    }
    return out;
  }
  let triples=0;
  for(const t of choose(V,3)){const yes=vertices(t).length>0;assert(yes===lines.has(key(t)),"triple witness mismatch "+key(t));triples+=yes;}
  const extra=[], pairWitness={};
  for(const [i,j] of choose(V,2)){
    const k=L.find(l=>l.includes(i)&&l.includes(j)).find(x=>x!==i&&x!==j);
    const q=vertices([i,j]).find(p=>!inside(k,p));
    if(q){assert(key(label(q))===key([i,j]),"pair label");let s=[i+1,j+1].join("");extra.push(s);pairWitness[s]=q;}
  }
  assert(extra.join(",")==="24,25,34,56,67","pair augmentation");
  const singles=[];
  for(const i of V){
    let w=null;
    for(let a=1;a<40&&!w;a++)for(let b=1;a+b<40&&!w;b++){
      const c=40-a-b, p=[a*tr[i][0][0]+b*tr[i][1][0]+c*tr[i][2][0],a*tr[i][0][1]+b*tr[i][1][1]+c*tr[i][2][1],40];
      if(key(label(p))===String(i))w=p;
    }
    assert(w!==null,"singleton "+i);singles.push(w);
  }
  assert(label([100,100,1]).length===0,"empty code");
  return {stats,weakOrders:orbit.size,hist,survives,upper:{P,triples,extra,pairWitness,singles}};
}
console.log(JSON.stringify(run(), null, 2));
