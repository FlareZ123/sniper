// Exact integer polynomial gcd versus independent Cartier observation matrices.
// Run: node mass_observability_agent57.js. No external dependencies.
// The accompanying manuscript proves the criterion for all rational masks.
function trim(a){while(a.length>1&&a[a.length-1]===0n)a.pop();return a}

function gcdInt(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b]}return a}

function normalizeVector(a){let g=0n;for(const x of a)g=gcdInt(g,x);return g===0n?a:a.map(x=>x/g)}

function primitive(a){trim(a);a=normalizeVector(a);if(a[a.length-1]<0n)a=a.map(x=>-x);return a}

function prem(a,b){a=trim(a.slice());b=trim(b.slice());if(b.length===1)return[0n];while(a.length>=b.length&&!(a.length===1&&a[0]===0n)){const d=a.length-b.length,ac=a[a.length-1],bc=b[b.length-1];a=a.map(x=>x*bc);for(let i=0;i<b.length;i++)a[d+i]-=ac*b[i];a=primitive(a);}return a}

function pgcd(a,b){a=primitive(a.slice());b=primitive(b.slice());while(!(b.length===1&&b[0]===0n)){[a,b]=[b,prem(a,b)];}return primitive(a)}

function exactDivide(a,b){a=trim(a.slice());b=trim(b.slice());const q=Array(Math.max(1,a.length-b.length+1)).fill(0n);while(a.length>=b.length&&!(a.length===1&&a[0]===0n)){const d=a.length-b.length;if(a[a.length-1]%b[b.length-1]!==0n)throw Error("nonintegral quotient");const v=a[a.length-1]/b[b.length-1];q[d]=v;for(let i=0;i<b.length;i++)a[d+i]-=v*b[i];trim(a);}if(a.some(x=>x!==0n))throw Error("nonzero remainder");return trim(q)}

function substitute(a,L){const b=Array((a.length-1)*L+1).fill(0n);a.forEach((v,i)=>b[i*L]=v);return b}

function criterion(U,L){const H=Math.floor((U.length-1)/(L-1));let M=[1n,-1n];let steps=[];if(H===0)return{H,rank:1,M:null,steps};for(let k=0;k<H;k++){const A=substitute(M,L);let G=pgcd(A,U);if(G[0]===-1n)G=G.map(x=>-x);if(G[0]!==1n)throw Error("unexpected gcd normalization");let N=exactDivide(A,G);steps.push(N.map(String));if(N.length-1>H)return{H,rank:H+1,M:null,steps};if(N.length===M.length&&N.every((v,i)=>v===M[i]))return{H,rank:M.length-1,M:M.map(String),steps};M=N;}throw Error("nontermination")}

function rankInteger(rows,n){rows=rows.map(r=>r.slice());let rank=0;for(let col=0;col<n&&rank<rows.length;col++){let piv=rows.findIndex((r,i)=>i>=rank&&r[col]!==0n);if(piv<0)continue;[rows[piv],rows[rank]]=[rows[rank],rows[piv]];rows[rank]=normalizeVector(rows[rank]);for(let i=rank+1;i<rows.length;i++){if(rows[i][col]===0n)continue;const a=rows[i][col],b=rows[rank][col];rows[i]=normalizeVector(rows[i].map((v,j)=>b*v-a*rows[rank][j]));}rank++;}return rank}

function observationRank(U,L){const H=Math.floor((U.length-1)/(L-1)),n=H+1;const mats=[];for(let d=0;d<L;d++){const M=Array.from({length:n},()=>Array(n).fill(0n));for(let j=0;j<n;j++)for(let u=0;u<U.length;u++){const exp=j+u;if(exp%L===d)M[(exp-d)/L][j]+=U[u];}mats.push(M)}let basis=[Array(n).fill(1n)],rank=1;for(let round=0;round<H;round++){let next=basis.slice();for(const r of basis)for(const M of mats){const row=Array.from({length:n},(_,j)=>M.reduce((s,v,i)=>s+r[i]*v[j],0n));const rk=rankInteger([...next,row],n);if(rk>next.length)next.push(row);}if(next.length===rank)break;basis=next;rank=basis.length;}return rank}


let seed=5720261204>>>0;
function rand(){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed}
let checked=0, deficient=0;
for(let j=0;j<800;j++){
  const L=2+rand()%6, D=rand()%10;
  const U=Array.from({length:D+1},(_,i)=>i===0?1n:BigInt(Number(rand()%5)-2));
  if(D>0&&U[D]===0n)U[D]=1n;
  if(U.reduce((a,b)=>a+b,0n)===0n)continue;
  const a=criterion(U,L), b=observationRank(U,L);
  checked++; if(a.rank<a.H+1)deficient++;
  if(a.rank!==b)throw Error(JSON.stringify({L,U:U.map(String),a,b}));
}
const examples=[
  {L:2,U:[1n,-1n,1n,1n,-1n,1n]},
  {L:2,U:[1n,3n]},
  {L:4,U:[1n,0n,1n,0n,1n,0n,1n]},
  {L:4,U:[1n,1n,0n,0n,1n,1n]}
];
for(const e of examples){
  const a=criterion(e.U,e.L), b=observationRank(e.U,e.L);
  if(a.rank!==b)throw Error("structured example mismatch");
}
console.log(JSON.stringify({seed:5720261204,checked,deficient,structuredExamples:examples.length,verdict:"PASS"}));

