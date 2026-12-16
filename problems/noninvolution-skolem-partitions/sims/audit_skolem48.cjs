// Independent exact replay by Agent48, no dependence on authors' checkers.
function audit(rank,pure,mixed,suffix){
 const assert=(p,s)=>{if(!p)throw Error(s)};
 const rg=n=>Array.from({length:n},(_,i)=>i), norm=(v,m)=>m?((v%m)+m)%m:v;
 const cart=ms=>ms.reduce((xs,m)=>xs.flatMap(x=>rg(m).map(i=>[...x,i])),[[]]);
 const same=(a,b)=>a.length===b.length&&a.every((x,i)=>x===b[i]);
 const key=x=>x.join(",");
 const checked={rank:0,pure:0,mixed:0,suffix:0,triples:0,labels:0};
 function check(name,ms,X,T,L,target,leave,kind){
  const ix=new Map(X.map((v,i)=>[key(v),i]));
  assert(ix.size===X.length,name+" duplicate grid");
  const neg=X.map(v=>ix.get(key(v.map((x,j)=>norm(-x,ms[j])))));
  assert(neg.every((n,i)=>Number.isInteger(n)&&neg[n]===i),name+" inverse not involution");
  const required=new Set(X.map((_,i)=>i).filter(i=>target(i,X[i],neg[i])));
  assert([...required].every(i=>i!==neg[i]&&required.has(neg[i])),name+" target not inversion-stable");
  const seen=new Set();
  for(const t of T){
   assert(t.length===3&&t.every(i=>Number.isInteger(i)&&i>=0&&i<X.length),name+" invalid triple");
   for(let j=0;j<ms.length;j++)assert(norm(t.reduce((a,i)=>a+X[i][j],0),ms[j])===0,name+" coordinate sum");
   for(const i of t)for(const z of [i,neg[i]]){assert(required.has(z)&&!seen.has(z),name+" repeated/forbidden label "+z);seen.add(z)}
  }
  for(const i of L){assert(Number.isInteger(i)&&i>=0&&i<X.length,name+" invalid pair");for(const z of [i,neg[i]]){assert(required.has(z)&&!seen.has(z),name+" duplicate residual");seen.add(z)}}
  assert(seen.size===required.size&&L.length===leave,name+" leave or cover");
  checked[kind]++;checked.triples+=T.length;checked.labels+=seen.size;
 }
 const rkeys=new Set();
 for(const b of [2,4])for(const t of ["cyclic27","product3x9","cube3"]){
  const n=`C${b}_${t}`, [ms,T]=rank[n];rkeys.add(n);const d=t==="cyclic27"?[b,27]:t==="product3x9"?[b,3,9]:[b,3,3,3];assert(same(ms,d),n+" wrong factors");
  check(n,ms,cart(ms),T,[],(i,v)=>t==="cyclic27"?v[1]%9!==0:t==="product3x9"?v[2]!==0:v[2]!==0||v[3]!==0,0,"rank")
 }
 for(let l=1;l<20;l++){
  const small=l%4===1||l%4===2,need=small?l-1<5:l-3<17;if(!need)continue;
  const n=`cyclic6m_${l}`, [ms,T]=rank[n],a=small?1:2;rkeys.add(n);assert(same(ms,[6*l]),n+" mod");
  check(n,ms,cart(ms),T,[],(i,v,j)=>i!==j&&![a,2*a,6*l-a,6*l-2*a].includes(i),0,"rank")
 }
 assert(Object.keys(rank).length===rkeys.size,"rank case inventory");
 const pshapes=[[[4,2],0],[[4,4],0],[[8,4],0],[[8,8],0],[[4,4,2],0],[[16,2,2],0],[[8,4,2],0],[[16,2,2,2],0],[[8,4,2,2],0],[[4,4,4,2],0],[[16,2,2,2,2],1],[[8,4,2,2,2],1],[[16,2,2,2,2,2],1],[[8,4,2,2,2,2],1],[[4,4,4,2,2,2],1],[[16,4,4],2],[[4,4,4],2],[[8,4,4],2]];
 assert(pure.length===pshapes.length,"pure case inventory");
 for(let i=0;i<pure.length;i++){
  const [ms,mode,T,L]=pure[i];assert(same(ms,pshapes[i][0])&&mode===pshapes[i][1],"pure shape "+i);
  const pred=(j,v,n)=>mode===0?j!==n:mode===1?j!==n&&(v.at(-1)!==0||v.at(-2)!==0):v.at(-1)%2!==0||v.at(-2)%2!==0;
  const X=cart(ms),want=X.filter((v,j)=>pred(j,v,X.findIndex(w=>same(w,v.map((x,k)=>norm(-x,ms[k])))))).length/2%3;
  const reps=L.map(p=>{assert(p.length===2&&same(X[p[1]],X[p[0]].map((x,j)=>norm(-x,ms[j]))),"pure leave not inverse");return p[0]});
  check("pure"+(i+1),ms,X,T,reps,pred,want,"pure")
 }
 const pm={E2:[2,2],E3:[2,2,2],A2:[4,2],B2:[8,2],D2:[8,4],A3:[4,2,2],A4:[4,2,2,2],B3:[8,2,2],D3:[4,4,2]};
 const pats={six:[[0,0],[[0,0],[1,0],[-1,0],[0,1],[0,-1],[-1,-1],[1,1]]],C3sq:[[3,3],cart([3,3])],C3x12:[[3,0],[[0,0],[1,0],[2,0],[1,1],[1,-1],[2,1],[2,-1],[1,2],[1,-2],[2,2],[2,-2],[0,2],[0,-2],[0,4],[0,-4]]]};
 for(const h of [3,5,9,23,27,29])pats["C"+h]=[[h],cart([h])];
 for(const a of [3,5,6,8,9])pats["I"+a]=[[0],rg(2*a+1).map(i=>[i-a])];
 assert(Object.keys(pats).length===Object.keys(mixed.patterns).length,"pattern count");
 for(const [k,v] of Object.entries(pats))assert(JSON.stringify(v)===JSON.stringify(mixed.patterns[k]),"pattern mismatch "+k);
 const want=new Set();
 for(const p of Object.keys(pm)){
  if(p==="B3"||p==="D3"){want.add(`${p}:C3:0`);want.add(`${p}:C3:1`);continue}
  for(const h of ["C3","C9","C5","I5","I8","C23","C29"]){
   if(p==="E3"&&h==="C3"||p==="A2"&&!(h==="C3"||h==="C9"))continue;
   want.add(`${p}:${h}:0`);if(["A3","A4"].includes(p)||["E2","E3"].includes(p)&&h.startsWith("I"))want.add(`${p}:${h}:1`)
  }
  if(["A2","D2","A4"].includes(p))want.add(`${p}:six:0`);
  if(p==="A4")want.add(`${p}:six:1`);
  if(p==="A3")for(const h of ["I3","I6","I9"])for(const t of [0,1])want.add(`${p}:${h}:${t}`);
  if(p==="E3")for(const h of ["C3sq","C27","C3x12"])want.add(`${p}:${h}:0`)
 }
 assert(want.size===78&&Object.keys(mixed.certificates).length===want.size,"mixed inventory");
 for(const k of want){
  const [p,h,st]=k.split(":"),tile=+st,v=mixed.certificates[k], [om,rows]=pats[h];
  assert(v&&same(pm[p],v.P)&&v.h===h&&v.tile===tile,"mixed shape "+k);
  const ms=[...pm[p],...(tile?[2,2]:[]),...om], X=cart(pm[p]).flatMap(x=>(tile?[[0,1],[1,0],[1,1]]:[[]]).flatMap(t=>rows.map(y=>[...x,...t,...y])));
  const f=X.filter(x=>!same(x,x.map((a,j)=>norm(-a,ms[j])))).length/2;
  assert(v.n===f&&(!tile||f%3===0),k+" f");
  check(k,ms,X,v.triples,v.pairs,(i,v,j)=>i!==j,f%3,"mixed")
 }
 const prime=p=>p>=2&&!rg(Math.floor(Math.sqrt(p))+1).slice(2).some(q=>p%q===0);
 const ss=new Set();
 for(let a=0;a<19;a++){const p=6*a+5;if(prime(p)&&!((a%4<2&&a>=12)||(a%4>=2&&a>=19))&&![5,23,29].includes(p))ss.add(p)}
 for(let a=1;a<15;a++){const h=6*a+1;if(!((a%4<2&&a>=8)||(a%4>=2&&a>=15)))ss.add(h)}
 assert(Object.keys(suffix).length===ss.size,"suffix count");
 for(const h of ss){
  const [a,T]=suffix[h];assert((h%6===5?[5,8]:[3,6,9]).includes(a)&&2*a+1<=h,"suffix interval");
  check("suffix"+h,[h],cart([h]),T.map(t=>t.map(x=>norm(x,h))),[],(i,v,j)=>i!==j&&Math.min(i,j)>a,0,"suffix")
 }
 check("C27 relative",[27],cart([27]),[[1,2,24],[5,6,16],[7,8,12],[4,10,13]],[],(i,v,j)=>i%9!==0,0,"suffix");
 return checked;
}
const fs=require('fs');const path=require('path');const names=["rank_one_critic.json","skolem_pure_cert.json","skolem_mixed34_cert.json","skolem_suffix34.json"];
console.log(audit(...names.map(n=>JSON.parse(fs.readFileSync(path.join(__dirname,n),'utf8')))));
