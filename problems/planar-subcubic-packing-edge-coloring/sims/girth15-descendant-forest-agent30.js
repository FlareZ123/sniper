// Exact boundary token routing diagnostic, independent of geometry.
let seed=20261202;
function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return Math.floor(seed/4294967296*n)}
function trial(n){
 const es=[],parents=Array.from({length:n},()=>[]),children=Array.from({length:n},()=>[]);
 for(let v=0;v<n;v++)for(let k=0;k<2;k++){
  const u=rnd(v+4)-4,e={id:es.length,u,v,hu:rnd(2),hv:rnd(2),outsideBit:rnd(2),outsideLabel:rnd(2)};
  es.push(e);parents[v].push(e);if(u>=0)children[u].push(e)
 }
 const forest=Array.from({length:n},()=>[]);let cyc=null;
 for(const e of es){if(e.u<0)continue;const q=[e.u],seen=new Map([[e.u,null]]);
  for(let i=0;i<q.length;i++){let x=q[i];for(let f of forest[x]){let y=f.u===x?f.v:f.u;if(!seen.has(y)){seen.set(y,[x,f]);q.push(y)}}}
  if(seen.has(e.v)){let vs=[e.v],fs=[],x=e.v;while(x!==e.u){let [y,f]=seen.get(x);fs.push(f);vs.push(y);x=y}fs.push(e);cyc={vs,fs};break}
  forest[e.u].push(e);forest[e.v].push(e)
 }
 if(!cyc)return 0;
 const {vs,fs}=cyc,k=vs.length,inc=new Set(vs),route=new Map();
 for(let i=0;i<k;i++){let prev=fs[(i+k-1)%k],next=fs[i],v=vs[i];if(prev.u===v&&next.u===v){
  let j=i;while(fs[j].u===vs[j]){if(route.has(vs[j]))throw Error("overlapping routes");route.set(vs[j],fs[j].id);j=(j+1)%k;if(j===i)throw Error("directed cycle")}
 }}
 const q=[...inc];for(let i=0;i<q.length;i++)for(let e of children[q[i]])if(!inc.has(e.v)){inc.add(e.v);q.push(e.v)}
 const phase=new Map(),root=new Map();let tokens=0;
 for(let v=0;v<n;v++)if(inc.has(v)){
  let ps=parents[v].map(e=>{let inside=e.u>=0&&inc.has(e.u);let b=inside?Number(root.get(e.u)===e.id):e.outsideBit,l=inside?phase.get(e.u)^e.hu:e.outsideLabel;return {e,b,p:l^e.hv}});
  let sel=ps.filter(x=>x.b);
  if(sel.length===2&&sel[0].p===sel[1].p){
   if(!route.has(v))throw Error("stranded token");phase.set(v,sel[0].p);root.set(v,route.get(v));tokens++;
  }else if(sel.length===2){phase.set(v,sel[1].p);root.set(v,sel[0].e.id)}
  else if(sel.length===1){phase.set(v,sel[0].p^1);root.set(v,sel[0].e.id)}
  else {phase.set(v,ps[0].p);root.set(v,ps[0].e.id)}
 }
 for(let e of es)if(inc.has(e.v)){let inside=e.u>=0&&inc.has(e.u);let a=inside?Number(root.get(e.u)===e.id):e.outsideBit,b=Number(root.get(e.v)===e.id);
  let u=inside?phase.get(e.u)^e.hu:e.outsideLabel,v=phase.get(e.v)^e.hv;
  if((a+b===1&&u!==v)||(a+b===2&&u===v))throw Error("bad relation");
 }
 return 1+tokens;
}
let checked=0,tokens=0;
for(let i=0;i<40000;i++){let z=trial(2+rnd(70));if(z){checked++;tokens+=z-1}}
console.log(JSON.stringify({checked,tokens,seed}));