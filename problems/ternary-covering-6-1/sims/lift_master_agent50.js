// Agent 50. Minimal witness cuts and bounded master sample.
const L=require("./exact_lift_agent50.js");
function minimalCut(m,result,L,expand=true,limit=10000){
  let W=L.usedWitnesses(result.proof),proof=result.proof,calls=0;
  for(const w of [...W]){
    const T=W.filter(x=>x!==w),r=L.exactLift(m,T,limit);calls++;
    if(r.status==="unsat"){W=L.usedWitnesses(r.proof);proof=r.proof;}
  }
  let cut=L.capCut(m,proof);
  const c=cut.cap.slice();
  if(expand)for(const [v] of cut.terms){
    const old=c[v];
    for(let b=3;b>old;b--){
      c[v]=b;const r=L.exactLift(c,cut.W,limit);calls++;
      if(r.status==="unsat"){proof=r.proof;break;}c[v]=old;
    }
  }
  cut=L.capCut(c,proof);L.verifyUnsat(cut.cap,cut.W,cut.proof);
  if(!L.rejects(cut,m))throw Error("cut fails source");
  return {...cut,calls};
}

function slack(m,N){return m.map((x,v)=>3*x+N[v].reduce((s,u)=>s+m[u],0)-3)}

function margins(m){return [1,3,9,27,81].flatMap(p=>[0,1,2].map(a=>m.reduce((s,x,v)=>s+(Math.floor(v/p)%3===a?x:0),0)))}

function valid(m,N){return m.reduce((s,x)=>s+x,0)===71&&m.reduce((s,x)=>s+Math.max(0,x-1),0)<=10&&slack(m,N).every(x=>x>=0)&&margins(m).every(x=>x>=22)}

function projectWord(x,j){const p=3**j;return x%p+Math.floor(x/(3*p))*p;}

function neighborhoodSample(F,near,N){
 const seen=new Map(),types={};function add(m,origin){if(!valid(m,N))return;const key=m.join("");if(!seen.has(key)){seen.set(key,{m:m.slice(),origin});types[origin]=(types[origin]||0)+1;}}
 let attempts=0;
 for(const {m} of F)for(let v=0;v<243;v++)if(m[v])for(let u=0;u<243;u++)if(u!==v&&m[u]<3){
   m[v]--;m[u]++;attempts++;add(m,"one-unit-shift");m[v]++;m[u]--;
 }
 const extras=[603,null,327,96];
 for(let k=0;k<4;k++)if(extras[k]!==null){
   const C=[...near[k],extras[k]];for(let j=0;j<6;j++){
     const m=Array(243).fill(0),pr=C.map(x=>projectWord(x,j));for(const v of pr)m[v]++;
     for(let a=0;a<C.length;a++)for(let b=a+1;b<C.length;b++){m[pr[a]]--;m[pr[b]]--;attempts++;add(m,"two-deletion-73-cover");m[pr[a]]++;m[pr[b]]++;}
   }
 }
 return {samples:[...seen.values()],attempts,types};
}
module.exports={minimalCut,slack,margins,valid,projectWord,neighborhoodSample};
