// Agent120 exact rank-two pair-free certificates; Node.js standard library only.
function checker(){
"use strict";
const F=Array.from({length:9},(_,i)=>[Math.floor(i/3),i%3]);
const core3=[[1,0],[0,1],[1,1],[1,2],[2,1]];
const mod=x=>(x%3+3)%3;
const parity=x=>{let p=0;while(x){p^=1;x&=x-1}return p};
const weight=x=>{let p=0;while(x){p++;x&=x-1}return p};
const assert=(x,msg)=>{if(!x)throw Error(msg)};
const enc=(g,x,y)=>9*g+3*mod(x)+mod(y);
const dec=e=>[Math.floor(e/9),Math.floor((e%9)/3),e%3];
function support(bs,vs){
  let S=new Set([0]),G=0,X=0,Y=0;
  for(let i=0;i<bs.length;i++){
    const b=bs[i], [x,y]=vs[i];
    G^=b; X=mod(X-x);Y=mod(Y-y);
    const T=[...S].map(e=>{const [g,s,t]=dec(e);return enc(g^b,s-x,t-y)});
    if(T.includes(0))return null;
    T.forEach(e=>S.add(e));
  }
  return {S:[...S].sort((a,b)=>a-b),end:enc(G,X,Y)};
}
function rowRank(rows,n){
  const basis=Array(n).fill(null);let r=0;
  for(const src of rows){
    let a=src.slice();
    for(let i=0;i<n;i++)if(a[i]){
      if(!basis[i]){
        if(a[i]===2)a=a.map(x=>mod(2*x));
        basis[i]=a;r++;break;
      }
      const q=a[i];a=a.map((x,j)=>mod(x-q*basis[i][j]));
    }
  }
  return r;
}
function distances(B,h,wg){
  const O=Array.from({length:27},(_,i)=>i+1).filter(g=>!B.includes(g));
  const w=wg===0?0:1<<O.indexOf(wg);
  assert(wg===0||O.includes(wg),"character uses a removed coordinate");
  const rows=Array.from({length:32},(_,a)=>O.reduce((m,g,j)=>m|(parity(a&g)<<j),0));
  return Array.from({length:1<<h},(_,a)=>Math.min(...rows.filter((_,b)=>(b&((1<<h)-1))===a).map(r=>weight(w^r))));
}
const coeff=(k,t)=>[Number(t===0),mod(2*t),2][k];
function degreeRows(S,ds){
  const M=[];
  for(let a=0;a<ds.length;a++)for(let i=0;i<3;i++)for(let j=0;j<3;j++)
    if(i+j>=ds[a]-6)M.push(S.map(e=>{const[g,s,t]=dec(e);return mod((parity(a&g)?2:1)*coeff(i,s)*coeff(j,t))}));
  return M;
}
function excluded(S,end,ds,odd){
  const rows=degreeRows(S,ds);
  const target=S.map(e=>mod(Number(e===0)+(odd?2:1)*Number(e===end)));
  return rowRank([...rows,target],S.length)>rowRank(rows,S.length);
}
function graphExcluded(S,end){
  // target lies in incidence rowspace iff row/column potentials can satisfy every edge.
  const E=S.map(e=>{const [g,x,y]=dec(e);return [g,4+3*x+y,Number(e===0)+Number(e===end)]});
  const adj=Array.from({length:13},()=>[]);
  for(const [a,b,t] of E){adj[a].push([b,t]);adj[b].push([a,t])}
  const v=Array(13).fill(null);
  for(let i=0;i<13;i++)if(v[i]===null){
    v[i]=0;const q=[i];
    for(let k=0;k<q.length;k++){
      const a=q[k];
      for(const [b,t] of adj[a]){
        const x=mod(t-v[a]);
        if(v[b]===null){v[b]=x;q.push(b)}
        else if(v[b]!==x)return true;
      }
    }
  }
  return false;
}
const oneWitness=[];
for(const c of core3)for(const v of F.slice(1)){
  if(mod(c[1]*v[0]+c[0]*v[1])!==2)continue;
  const a=support([1,2,3,4],[[1,0],[0,1],c,v]);
  assert(a!==null,"unexpected proper core zero");
  const w=[0,5,6,7].find(g=>excluded(a.S,a.end,distances([1,2,3,4],3,g),g!==0));
  assert(w!==undefined,`mu=2 survivor ${c} ${v}`);
  oneWitness.push([c,v,w]);
}
assert(oneWitness.length===15,"one-extra coverage");
const hist={zero:0,fourier:0,survive:0};const kept=[];
const ds=distances([1,2,3,4,5,6,7],2,0);
assert(ds.join()==="0,10,10,10","pair coset distance profile");
for(const c of core3)for(const u of F.slice(1))for(const v of F.slice(1)){
  const a=support([1,2,3,1,1],[[1,0],[0,1],c,u,v]);
  if(a===null){hist.zero++;continue}
  const graph=graphExcluded(a.S,a.end);
  assert(graph===excluded(a.S,a.end,ds,false),"graph vs polynomial rowspace disagreement");
  if(graph)hist.fourier++;
  else{hist.survive++;kept.push([c,u,v]);assert(u.join()==="1,0"&&v.join()==="1,0"&&c.join()!=="1,0","unexpected pair survivor")}
}
assert(hist.zero===175&&hist.fourier===141&&hist.survive===4,"pair census");
assert(kept.length===4,"pair survivor count");
// Independent finite sanity check of the analytic seven-factor lemma.
// Use basis normalization and enumerate sorted remaining four vectors in F3^3.
const Z=Array.from({length:27},(_,i)=>[Math.floor(i/9),Math.floor(i/3)%3,i%3]);
const PhiCache=new Map();
function phi(ys){
  const key=ys.slice().sort((a,b)=>a-b).join(",");
  if(PhiCache.has(key))return PhiCache.get(key);
  let p=Array(27).fill(0);p[0]=1;
  for(const j of ys){
    const q=Array(27).fill(0),v=Z[j];
    for(let k=0;k<27;k++)if(p[k]){
      const e=Z[k];
      for(let d=0;d<3;d++)if(e[d]<2&&v[d]){const n=k+[9,3,1][d];q[n]=mod(q[n]+p[k]*v[d])}
    }
    p=q;
  }
  const r=p[26];PhiCache.set(key,r);return r;
}
let normalized=0,uniform=0;
for(let a=1;a<27;a++)for(let b=a;b<27;b++)for(let c=b;c<27;c++)for(let d=c;d<27;d++){
  const z=[9,3,1,a,b,c,d];
  if([0,1,2].some(i=>mod(z.reduce((s,j)=>s+Z[j][i],0))!==0))continue;
  normalized++;
  const cf=z.map((_,k)=>phi(z.filter((_,j)=>j!==k)));
  if(!cf[0]||cf.some(x=>x!==cf[0]))continue;
  uniform++;assert(cf[0]===1,"uniform cofactor sign");
  for(let m=1;m<127;m++)
    assert([0,1,2].some(i=>mod(z.reduce((s,j,k)=>s+((m>>k&1)?Z[j][i]:0),0))!==0),"uniform cofactor proper zero");
}
assert(uniform===79,"uniform cofactor count");
return {oneWitness,oneExtraExcluded:oneWitness.length,pairHistogram:hist,pairSurvivors:kept,normalizedSevenForms:normalized,uniformSevenForms:uniform,pass:true};
}
console.log(JSON.stringify(checker(),null,2));
