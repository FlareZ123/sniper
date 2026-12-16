// Agent 2: weighted path-interface certificates, exact BigInt subsets.
// Run: node weighted-check.mjs (Node 18+, no third-party dependencies).
import {readFileSync} from "node:fs";
function certify(profileText){
 const rows=profileText.trim().split("\n").map(x=>x.split(/\s+/)), rs=rows.map(x=>+x[0]), P=rows.map(x=>x.slice(1).map(y=>y.split(",").map(Number)).filter(x=>x[0]<5));
 if(rs.length!==16||rs.some(x=>x!==1&&x!==3))throw Error("unexpected family table");
 const U=[0,2,0,-1],V=[0,1,0,-1],W=[1,1,0,-1],D=[[0,0,0,0],[-1,1,1,-1],[-1,2,-1,0],[0,1,-2,1]];
 const sign=c=>1-2*c;
 const weights=[1,0,1,1,1,1,1,2,2,2,1,1,1,2,2,2];
 function autom(F){
  const states=[],idx=new Map(),edges=[];
  function id(s){let k=s.join(",");if(!idx.has(k)){idx.set(k,states.length);states.push(s)}return idx.get(k)}
  const root=1n<<BigInt(id([0,0,0,0,0,0,0]));
  for(let j=0;j<states.length;j++){
   const [c,f,l,...d]=states[j],row=[];
   for(let i=0;i<16;i++){
    let b=0n;for(const [p,...e] of P[i]){
     if(l+1<=4&&(f||l+1<F)){
      const g=d.map((x,h)=>x+sign(1-c)*(e[h]+(h===p-1?1:0)));
      if(g.every(x=>Math.abs(x)<=3))b|=1n<<BigInt(id([c,f,l+1,...g]));
     }
     for(let s=0;s<2;s++){
      const t=l+1+(s===c?p:0),u=1+(s!==c?p:0);
      if((f?t>5:t!==F)||u>4)continue;
      const g=d.map((x,h)=>x+sign(s)*e[h]+(f&&h===t-2?sign(c):0));
      if(g.every(x=>Math.abs(x)<=3))b|=1n<<BigInt(id([1-c,f||t,u,...g]));
     }
    }row.push(b)
   }edges.push(row)
  }
  function target(c,e,t,end=2){const g=U.map((x,h)=>x-(h===F-1?1:0)+sign(c)*(U[h]-(h===end-1?1:0))+t*W[h]+e[h]);let i=idx.get([c,F,end,...g].join(","));return i===undefined?0n:1n<<BigInt(i)}
  function required(c,e,t,end=2){const b=target(c,e,t,end);if(!b)throw Error("missing required signed target");return b}
  let vector2=0n;
  if(F===2)for(let i=0;i<states.length;i++){
   const [c,f,l,...d]=states[i];if(f!==2||l!==2)continue;
   const e=d.map((x,h)=>x-(1+sign(c))*V[h]);
   if(e.reduce((s,x,h)=>s+(h+2)*x,0)!==0)throw Error("charge lattice");
   const t=e.reduce((s,x)=>s+x,0),b=-e[3]-t,g=b-e[2];
   if(e.some((x,h)=>x!==t*W[h]+b*D[1][h]+g*D[2][h]))throw Error("charge basis");
   if(Math.abs(t)<=3&&Math.abs(b)<=1&&Math.abs(g)<=1)vector2|=1n<<BigInt(i);
  }
  const targets={};
  for(const r of [0,2]){
   const ts=r===0?[-1,1]:[0],opp=(F===2?D:[D[0]]).map(e=>ts.reduce((b,t)=>b|required(1,e,t),0n));
   const like=F===2?[ts.reduce((b,t)=>b|required(0,D[0],t),0n)]:[];
   const buffer=r===2&&F===2?target(1,D[0],-2)|target(1,D[0],2):0n;
   if(opp.some(x=>x===0n)||like.some(x=>x===0n)||(F===2&&r===2&&!buffer))throw Error("missing target");
   const likeBuffer=r===2&&F===2?target(0,D[0],-2)|target(0,D[0],2):0n;
   const double2=r===2&&F===2?required(1,D[0],-2)|required(1,D[0],2):0n;
   const parent1=ts.reduce((b,t)=>b|required(1,D[0],t,1),0n);
   targets[r]={opp,like,buffer,likeBuffer,double2,vector2,parent1}
  }
  const memo=new Map();function step(b,i){const k=b.toString(16)+":"+i;let t=memo.get(k);if(t!==undefined)return t;t=0n;for(let j=0,x=b;x;x>>=1n,j++)if(x&1n)t|=edges[j][i];memo.set(k,t);return t}
  return {F,root,step,targets,states:states.length}
 }
 function check(A,H,kind,score=weights){
  const anti=Array.from({length:H+1},()=>[[],[],[],[]]), nodes=[];
  function ins(b,h,r,parent,i){const a=anti[h][r];if(a.some(n=>(n.b&b)===n.b))return;const keep=[];for(const n of a){if((n.b&b)===b)n.live=false;else keep.push(n)}const node={b,h,r,parent,i,live:true};keep.push(node);anti[h][r]=keep;nodes.push(node)}
  function pred(r,b){const {opp,like,buffer,likeBuffer,double2,vector2,parent1}=A.targets[r];if(kind==="parent1")return (parent1&b)===parent1;if(kind==="vector2")return !!(vector2&b);if(kind==="double9")return opp.every(t=>(t&b)===t)&&(double2&b)===double2;if(kind==="signedUnit")return !!((opp[0]|like[0])&b);if(kind==="signedWide")return !!((opp[0]|like[0]|buffer|likeBuffer)&b);if(kind==="weak")return !!(opp[0]&b);if(kind==="split")return r===0?!!(opp[0]&b):!!(opp[0]&b)||(!!(buffer&b)&&!!(like[0]&b));if(kind==="port")return opp.every(t=>(t&b)===t)&&(A.F!==2||r===0||!!(buffer&b));if(kind==="full")return opp.every(t=>(t&b)===t)&&like.every(t=>(t&b)===t);throw Error("bad mode")}
  ins(A.root,0,0,null,-1);let done=0;
  for(const n of nodes){if(!n.live)continue;done++;for(let i=0;i<16;i++){const b=A.step(n.b,i),h=Math.min(H,n.h+score[i]),r=(n.r+1+rs[i])%4;if(h===H&&!pred(r,b)){const word=[i];for(let z=n;z.i!==-1;z=z.parent)word.push(z.i);throw Error("target failure "+JSON.stringify({F:A.F,H,kind,r,word:word.reverse()}))}ins(b,h,r,n,i)}}
  // Independently certify the retained antichains, including base, every
  // transition and every terminal target. This checks unbounded words.
  function covered(h,r,b){return anti[h][r].some(n=>(n.b&b)===n.b)}
  if(!covered(0,0,A.root))throw Error("base");
  let retained=0,closure=0,terminal=0;
  for(let h=0;h<=H;h++)for(const r of [0,2])for(const n of anti[h][r]){
   retained++;if(h===H){terminal++;if(!pred(r,n.b))throw Error("terminal")}
   for(let i=0;i<16;i++){let hh=Math.min(H,h+score[i]),rr=(r+1+rs[i])%4;if(!covered(hh,rr,A.step(n.b,i)))throw Error("closure");closure++}
  }
  return {F:A.F,states:A.states,H,kind,processed:done,inserted:nodes.length,retained,terminal,closure}
 }
 const out=[];
 for(const F of [1,2,3]){
  const a=autom(F);
  if(F===2){out.push(check(a,2,"vector2",weights.map(x=>Math.min(x,1))));out.push(check(a,9,"double9"));out.push(check(a,3,"signedWide",weights.map(x=>Math.min(x,1))));out.push(check(a,4,"signedUnit"));out.push(check(a,4,"split",weights.map(x=>Math.min(x,1))));out.push(check(a,5,"weak"));}
  out.push(check(a,F===3?8:7,"parent1"));
  out.push(check(a,7,F===3?"weak":"port"));
  out.push(check(a,8,"full"));
 }
 return out;
}
console.log(JSON.stringify(certify(readFileSync(new URL("../profiles.txt",import.meta.url),"utf8")),null,2));
