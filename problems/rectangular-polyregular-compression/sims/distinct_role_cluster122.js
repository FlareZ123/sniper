// Agent 122, 2026-12-14. Finite combinatorial stress test; proof is in the manuscript.
// All monoid products are identity here; tests target pattern triangularity, exact realization,
// inversion, and equality-moment pullbacks on repeated templates.
function run() {
 const B=10;
 let seed=1221412; function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
 const key=p=>JSON.stringify(p);
 const cat=x=>x===null?'N':Array.isArray(x)?x[0]:'?';
 function roles(t){if(t===null)return [];if(!Array.isArray(t))return [t.r];return t.flatMap(roles)}
 function pRoles(p){if(p===null)return [];if(p[0]==='L')return [p[1]];if(p[0]==='S')return p[1].flatMap(pRoles);return [...p[1],...p[2],...p[3].flat()].flatMap(pRoles)}
 function restrict(t,R){if(t===null)return null;if(!Array.isArray(t))return R.has(t.r)?t:null;return t.map(c=>restrict(c,R))}
 function clusters(t){let z=[];for(let i=0;i<t.length;i++){if(!roles(t[i]).length)continue;if(!z.length||z.at(-1).at(-1)!==i-1)z.push([]);z.at(-1).push(i)}return z}
 const canonical=fs=>fs.slice().sort((a,b)=>Math.min(...a.flatMap(pRoles))-Math.min(...b.flatMap(pRoles)));
 function exact(t){
  if(!roles(t).length)return null;
  if(!Array.isArray(t))return ['L',t.r];
  if(t.length<=B)return ['S',t.map(exact)];
  let cs=clusters(t),l=[],r=[];
  if(cs[0][0]===0)l=cs.shift().map(i=>exact(t[i]));
  if(cs.length&&cs.at(-1).at(-1)===t.length-1)r=cs.pop().map(i=>exact(t[i]));
  return ['G',l,r,canonical(cs.map(c=>c.map(i=>exact(t[i]))))];
 }
 function cart(ls){let out=[[]];for(const l of ls){let a=[];for(const x of out)for(const y of l)a.push([...x,y]);out=a}return out}
 function parts(rs){if(!rs.length)return [[]];let [x,...tail]=rs;let out=[];for(const p of parts(tail)){out.push([[x],...p]);for(let i=0;i<p.length;i++)out.push(p.map((g,j)=>i===j?[x,...g]:g))}return out}
 let pCache=new Map;
 function patterns(t){
  if(!roles(t).length)return [null];
  if(!Array.isArray(t))return [['L',t.r]];
  const tk=key(t);if(pCache.has(tk))return pCache.get(tk);
  let out;
  if(t.length<=B){out=cart(t.map(patterns)).map(x=>['S',x]);}
  else{
   let cs=clusters(t),l=[],r=[];
   if(cs[0][0]===0)l=cs.shift().map(i=>patterns(t[i]));
   if(cs.length&&cs.at(-1).at(-1)===t.length-1)r=cs.pop().map(i=>patterns(t[i]));
   let opts=cs.map(c=>{
    let options=[];
    let rs=c.flatMap(i=>roles(t[i])).sort((a,b)=>a-b);
    for(const pp of parts(rs)){
     let gs=[];let ok=true;
     for(const g of pp){
      let R=new Set(g);let a=c.map(i=>restrict(t[i],R));let used=a.map((x,j)=>roles(x).length?j:-1).filter(j=>j>=0);
      if(used.at(-1)-used[0]+1!==used.length){ok=false;break}
      gs.push(cart(a.slice(used[0],used.at(-1)+1).map(patterns)));
     }
     if(ok)options.push(...cart(gs));
    }
    return options;
   });
   out=[];
   for(const L of cart(l))for(const R of cart(r))for(const W of cart(opts))out.push(['G',L,R,canonical(W.flat())]);
  }
  out=[...new Map(out.map(p=>[key(p),p])).values()];pCache.set(tk,out);return out;
 }
 function vec(p,d=0,v=[0,0,0,0,0,0]){
  if(p===null||p[0]==='L')return v;
  if(p[0]==='S')for(const q of p[1])vec(q,d+1,v);
  else {v[d]+=p[3].length;for(const q of [...p[1],...p[2],...p[3].flat()])vec(q,d+1,v)}
  return v;
 }
 function cmp(a,b){for(let i=0;i<a.length;i++)if(a[i]!==b[i])return a[i]-b[i];return 0}
 function gen(rs,h){
  if(!rs.length)return null;
  if(h===0){return rs.length===1?{r:rs[0]}:rs.map(r=>({r}))}
  if(rs.length===1&&rnd(3)===0)return {r:rs[0]};
  let n=rnd(2)?B+1+rnd(3):2+rnd(4);
  let buckets=Array.from({length:n},()=>[]);
  let mode=rnd(4),start=1+rnd(n-1);
  for(let i=0;i<rs.length;i++){let j=mode===0?rnd(n):mode===1?Math.min(n-1,start+rnd(3)):mode===2?(rnd(2)?rnd(Math.min(3,n)):n-1-rnd(Math.min(3,n))):start;buckets[j].push(rs[i]);}
  return buckets.map(g=>gen(g,h-1));
 }
 function template(p,m,tag='root',idx={}){
  if(p===null)return null;
  if(p[0]==='L')return {r:p[1],idx:{...idx}};
  if(p[0]==='S')return p[1].map((q,i)=>template(q,m,tag+'/s'+i,idx));
  let l=p[1].map((q,i)=>template(q,m,tag+'/l'+i,idx)),r=p[2].map((q,i)=>template(q,m,tag+'/r'+i,idx));
  let z=[...l,null];
  for(let a=0;a<m;a++)for(let f=0;f<p[3].length;f++){
   for(let j=0;j<p[3][f].length;j++)z.push(template(p[3][f][j],m,tag+'/f'+f+'c'+j,{...idx,[tag]:a}));
   z.push(null);
  }
  while(z.length+r.length<=B)z.push(null);
  z.push(...r);return z;
 }
 function leaves(t,out=[]){if(t===null)return out;if(!Array.isArray(t)){out.push(t);return out}for(const q of t)leaves(q,out);return out}
 function mark(t,selected){if(t===null)return null;if(!Array.isArray(t))return selected.has(t)?{r:t.r}:null;return t.map(q=>mark(q,selected))}
 function eqset(xs){let s=new Set;for(let i=0;i<xs.length;i++)for(let j=i+1;j<xs.length;j++)for(const b of Object.keys(xs[i].idx||{}))if(b in (xs[j].idx||{})&&xs[i].idx[b]===xs[j].idx[b])s.add(i+','+j+','+b);return s}
 function check(x,msg){if(!x)throw Error(msg)}
 let stats={trees:0,triangularComparisons:0,separations:0,inverseRecoveries:0,templates:0,assignments:0,pullbacks:0,truthTableChecks:0,uniqueCoefficient:0,maxTypes:0};
 for(let trial=0;trial<100;trial++){
  pCache=new Map;
  let k=3+rnd(2),t=gen(Array.from({length:k},(_,i)=>i),1+rnd(2)),T=exact(t),S=patterns(t),all=new Map, queue=S.slice();
  while(queue.length){let p=queue.pop(),pk=key(p);if(all.has(pk))continue;all.set(pk,p);let u=template(p,1);check(key(exact(u))===pk,'separation');stats.separations++;let ss=patterns(u);for(const q of ss){check(key(q)===pk||cmp(vec(q),vec(p))>0,'triangular');stats.triangularComparisons++;if(!all.has(key(q)))queue.push(q)}}
  let sorted=[...all.values()].sort((a,b)=>cmp(vec(b),vec(a))),cs=new Map(sorted.map(p=>[key(p),rnd(13)-6])),recovered=new Map;
  for(const p of sorted){let sat=patterns(template(p,1)).map(key),h=sat.reduce((s,q)=>s+cs.get(q),0);let c=h-sat.filter(q=>q!==key(p)).reduce((s,q)=>s+recovered.get(q),0);check(c===cs.get(key(p)),'inverse');recovered.set(key(p),c);stats.inverseRecoveries++}
  stats.trees++;stats.maxTypes=Math.max(stats.maxTypes,all.size);
  let targets=[T,S[rnd(S.length)]];
  for(const P of targets){
   let u=template(P,2),ls=leaves(u),choices=Array.from({length:k},(_,i)=>ls.filter(x=>x.r===i)),rows=cart(choices);if(rows.length>1500)continue;
   let assignments=[],truth=new Map;
   for(let i=0;i<rows.length;i++){
    let xs=rows[i],eq=eqset(xs),pats=patterns(mark(u,new Set(xs))).map(key);
    assignments.push(eq);
    for(const q of pats){if(!truth.has(q))truth.set(q,new Set);truth.get(q).add(i)}
   }
   let pkey=key(P),pt=truth.get(pkey);check(!!pt,'target absent');
   const sig=a=>[...a].sort((a,b)=>a-b).join(',');
   let pSig=sig(pt);
   for(const [q,yes] of truth){
    let req=null;
    for(const i of yes){if(req===null)req=new Set(assignments[i]);else req=new Set([...req].filter(z=>assignments[i].has(z)))}
    for(let i=0;i<rows.length;i++){let pred=[...req].every(z=>assignments[i].has(z));check(pred===yes.has(i),'not equality moment');stats.truthTableChecks++}
    check(q===pkey||sig(yes)!==pSig,'target coefficient not unique');
    stats.pullbacks++;
   }
   stats.templates++;stats.assignments+=rows.length;stats.uniqueCoefficient++;
  }
 }
 return stats;
}
console.log(JSON.stringify(run(), null, 2));
