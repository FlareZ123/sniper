// Exact rational finite diagnostics; not a substitute for the analytic proof.
function checkDependentUpper(){
 const gcd=(a,b)=>{a=a<0n?-a:a;while(b)[a,b]=[b,a%b];return a||1n};
 const Q=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);if(b<=0n)throw Error("denominator");const g=gcd(a,b);return[a/g,b/g]};
 const add=(a,b)=>Q(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),sub=(a,b)=>Q(a[0]*b[1]-b[0]*a[1],a[1]*b[1]),mul=(a,b)=>Q(a[0]*b[0],a[1]*b[1]),div=(a,b)=>Q(a[0]*b[1],a[1]*b[0]);
 const eq=(a,b)=>a[0]===b[0]&&a[1]===b[1],le=(a,b)=>a[0]*b[1]<=b[0]*a[1];
 const Z=Q(0),O=Q(1),sum=xs=>xs.reduce(add,Z),assert=(x,msg)=>{if(!x)throw Error(msg)},put=(m,k,p)=>m.set(k,add(m.get(k)||Z,p));
 let rowsChecked=0,pathsChecked=0,naChecked=0,arithmeticChecked=0;
 const laws=[{lo:[9,12,15],up:[12,16,20],den:45,rows:[[9,16,20],[12,13,20],[12,16,17],[10,16,19]]},{lo:[4,4,4,4],up:[6,6,6,6],den:20,rows:[[4,4,6,6],[5,6,4,5],[6,5,5,4],[5,4,5,6]]},{lo:[2,2],up:[3,3],den:6,rows:[[3,3]]}];
 for(const law of laws){
  const lo=law.lo.map(a=>Q(a,law.den)),up=law.up.map(a=>Q(a,law.den)),k=lo.length,cats=lo.map((_,i)=>i);
  const row=h=>law.rows[h.reduce((a,b,i)=>a+(i+1)*(b+1),h.length)%law.rows.length].map(a=>Q(a,law.den));
  const scenarios=[{kind:"lo",I:cats}];
  for(let mask=1;mask<(1<<k);mask++){const I=cats.filter(i=>(mask>>i)&1);if(le(sum(I.map(i=>up[i])),O))scenarios.push({kind:"up",I})}
  const T=3,expectedReal=new Map();
  function real(h,p){if(h.length===T){put(expectedReal,h.join(","),p);return}const r=row(h);for(const i of cats)real([...h,i],mul(p,r[i]))}
  real([],O);
  for(const {kind,I} of scenarios){
   const v=kind==="lo"?lo:up,refProbs=new Map(I.map(i=>[i,v[i]]));refProbs.set(-1,sub(O,sum(I.map(i=>v[i]))));
   const actualReal=new Map(),actualRef=new Map(),kernels=new Map();
   function kernel(h){
    const key=h.join(",");if(kernels.has(key))return kernels.get(key);
    const r=row(h),pairs=[];assert(eq(sum(r),O)&&cats.every(i=>le(lo[i],r[i])&&le(r[i],up[i])),"bad real row");
    if(kind==="lo"){for(const i of cats)pairs.push([i,i,lo[i]],[i,-1,sub(r[i],lo[i])])}
    else{const rest=sub(O,sum(I.map(i=>r[i])));for(const a of cats){
     if(I.includes(a)){pairs.push([a,a,r[a]]);continue}
     if(eq(rest,Z)){assert(eq(r[a],Z),"zero remainder");continue}
     for(const b of I)pairs.push([a,b,div(mul(r[a],sub(up[b],r[b])),rest)]);
     pairs.push([a,-1,div(mul(r[a],refProbs.get(-1)),rest)]);
    }}
    assert(eq(sum(pairs.map(x=>x[2])),O),"mass");
    for(const i of cats)assert(eq(sum(pairs.filter(x=>x[0]===i).map(x=>x[2])),r[i]),"real marginal");
    for(const [i,p] of refProbs)assert(eq(sum(pairs.filter(x=>x[1]===i).map(x=>x[2])),p),"reference marginal");
    for(const [a,b,p] of pairs){assert(le(Z,p),"negative probability");if(!eq(p,Z))for(const i of I)assert(kind==="lo"?Number(b===i)<=Number(a===i):Number(a===i)<=Number(b===i),"monotone order")}
    rowsChecked++;kernels.set(key,pairs.filter(x=>!eq(x[2],Z)));return kernels.get(key);
   }
   function joint(h,y,p){if(h.length===T){put(actualReal,h.join(","),p);put(actualRef,y.join(","),p);pathsChecked++;return}for(const [a,b,w] of kernel(h))joint([...h,a],[...y,b],mul(p,w))}
   joint([],[],O);
   assert(actualReal.size===expectedReal.size,"real support");for(const [h,p] of expectedReal)assert(eq(actualReal.get(h),p),"dependent law changed");
   const support=[...refProbs].filter(x=>!eq(x[1],Z)).map(x=>x[0]);assert(actualRef.size===support.length**T,"product support");
   for(const [y,p] of actualRef){const w=y.split(",").map(Number).reduce((a,b)=>mul(a,refProbs.get(b)),O);assert(eq(p,w),"reference law not iid")}
   const entries=[...actualRef].map(([y,p])=>[y.split(",").map(Number),p]),prob=f=>sum(entries.filter(([y])=>f(y)).map(([,p])=>p)),count=(y,i)=>y.filter(a=>a===i).length;
   for(const i of I)for(const j of I)if(i<j)for(const dir of [1,-1])for(let a=0;a<=T;a++)for(let b=0;b<=T;b++){const f=y=>dir*count(y,i)>=dir*a,g=y=>dir*count(y,j)>=dir*b;assert(le(prob(y=>f(y)&&g(y)),mul(prob(f),prob(g))),"same-direction NA");naChecked++}
  }
 }
 for(let d=1;d<=100;d++)for(let n=d;n<=Math.floor(1.42*d);n++){const rho=Q(n,d),rho2=mul(rho,rho);if(!le(rho2,Q(2))||eq(rho2,Q(2)))continue;const delta=div(sub(Q(2),rho2),mul(Q(2),add(O,rho2)));assert(le(delta,Q(1,4))&&delta[0]>0n,"delta range");assert(!le(sub(Q(2),delta),mul(add(O,delta),rho2)),"strict defect gap");assert(!le(mul(sub(O,div(delta,Q(8))),add(O,mul(Q(3,4),delta))),O),"factorial gap");arithmeticChecked++}
 return {rowsChecked,pathsChecked,naChecked,arithmeticChecked,status:"PASS"};
}
console.log(JSON.stringify(checkDependentUpper()));
