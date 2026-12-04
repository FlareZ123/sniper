#!/usr/bin/env node
"use strict";
// Exact diagnostic, no external dependencies. Agent48, 4 Dec 2026.
function runWidthThree(seed=20261204,profiles=1200,maxn=9,flagN=4) {
  let rng=seed>>>0;
  const rand=()=>{rng=(Math.imul(rng,1664525)+1013904223)>>>0;return rng};
  const ri=n=>rand()%n;
  const pop=x=>{let s=0;while(x){x&=x-1;s++}return s};
  const fields=[2,3,4,5,7,8,11,13,17,19,23,29,31].map(q=>{
    const ext=q===4||q===8,poly=q===4?7:11;
    const add=(a,b)=>ext?a^b:(a+b)%q,neg=a=>ext?a:(q-a)%q,sub=(a,b)=>add(a,neg(b));
    const mul=(a,b)=>{if(!ext)return a*b%q;let z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&q)a^=poly}return z};
    const inv=Array.from({length:q},(_,a)=>a?Array.from({length:q},(_,b)=>b).find(b=>mul(a,b)===1):0);
    const div=(a,b)=>{if(!b)throw Error("zero denominator");return mul(a,inv[b])};
    const pow=(a,k)=>{let r=1;while(k--)r=mul(r,a);return r};
    return {q,add,sub,mul,div,pow};
  });
  const chk=(b,msg)=>{if(!b)throw Error(msg)};
  function makeTree(n,kind) {
    let next=0;
    function rec(m){
      if(m===1)return {C:[],delta:[kind===0?ri(3)-1:0],x:next++};
      let sizes;
      if(kind===2)sizes=[m-1,1];
      else {let k=2+ri(Math.min(m,4)-1);const cuts=new Set();while(cuts.size<k-1)cuts.add(1+ri(m-1));const a=[0,...[...cuts].sort((a,b)=>a-b),m];sizes=a.slice(1).map((b,i)=>b-a[i])}
      const C=sizes.map(rec);let delta;
      if(kind===0)delta=Array.from({length:m},()=>ri(5)-2).sort((a,b)=>b-a);
      else if(kind===1){delta=[ri(3)-1];for(let i=1;i<m;i++)delta.push(delta[i-1]-[0,0,0,1,2][ri(5)])}
      else if(kind===2)delta=Array.from({length:m},(_,i)=>-Math.max(0,i-1));
      else if(kind===3)delta=Array.from({length:m},(_,i)=>i<2?0:-ri(3)-i).sort((a,b)=>b-a);
      else {const a=1+ri(m);delta=Array.from({length:m},(_,i)=>+(i<a))}
      return {C,delta};
    }
    return rec(n);
  }
  function objective(v,S){let k=0;for(const x of v.X)k+=(S>>>x)&1;return v.delta.slice(0,k).reduce((a,b)=>a+b,0)+v.C.reduce((a,c)=>a+objective(c,S),0)}
  function preprocess(v){
    if(!v.C.length){v.X=[v.x];v.A=v.delta.slice();v.B=[];v.blocks=[];v.D={};v.width=0;v.threshold=1;v.opt=[[0],[1<<v.x]];return v}
    v.C.forEach(preprocess);v.X=v.C.flatMap(c=>c.X);
    const slots=v.C.flatMap((c,j)=>c.A.map((a,i)=>({a,j,i}))).sort((a,b)=>b.a-a.a||a.j-b.j||a.i-b.i);
    v.B=slots.map(s=>s.a);v.A=v.B.map((a,i)=>a+v.delta[i]);v.D={};v.blocks=[];
    v.width=Math.max(...v.C.map(c=>c.width));v.threshold=Math.max(...v.C.map(c=>c.threshold));
    for(let l=0,h;l<slots.length;l=h){h=l+1;while(h<slots.length&&slots[h].a===slots[l].a)h++;const b=h-l,g={};for(const {j,i} of slots.slice(l,h))(g[j]??=[]).push(i);const groups=Object.entries(g).map(([j,r])=>({j:+j,r}));v.blocks.push({l,h,groups});v.width=Math.max(v.width,b)}
    if(v.width<=3){
      for(const {l,h,groups:g} of v.blocks){const b=h-l;
        if(g.length===1){const {j,r}=g[0];for(let s=0;s<b-1;s++)v.D[l+s]=v.C[j].D[r[0]+s]}
        else if(g.length===b){for(let s=0;s<b-1;s++)v.D[l+s]=b}
        else {chk(b===3&&g.length===2,"bad split");const {j,r}=g.find(z=>z.r.length===2);for(let s=0;s<2;s++)v.D[l+s]=v.C[j].D[r[0]]+1}
      }
      v.threshold=Math.max(v.threshold,1,...Object.values(v.D));
    }
    const n=v.X.length;v.opt=Array.from({length:n+1},()=>[]);const best=Array(n+1).fill(-Infinity);
    for(let mask=0;mask<1<<n;mask++){let S=0;for(let i=0;i<n;i++)if(mask>>i&1)S|=1<<v.X[i];const k=pop(mask),z=objective(v,S);if(z>best[k]){best[k]=z;v.opt[k]=[S]}else if(z===best[k])v.opt[k].push(S)}
    return v;
  }
  function det(A,F){A=A.map(r=>r.slice());for(let i=0;i<A.length;i++){let p=i;while(p<A.length&&!A[p][i])p++;if(p===A.length)return false;[A[i],A[p]]=[A[p],A[i]];for(let j=i+1;j<A.length;j++)if(A[j][i]){const u=F.div(A[j][i],A[i][i]);for(let k=i;k<A.length;k++)A[j][k]=F.sub(A[j][k],F.mul(u,A[i][k]))}}return true}
  function residual(v,M,C,x,l,b,F){
    const I=v.X.map((y,i)=>(C>>y&1)?i:-1).filter(i=>i>=0);I.push(v.X.indexOf(x));chk(I.length===l+1,"C size");
    const A=M.slice(0,l+b).map(row=>I.map(i=>row[i]));
    for(let i=0;i<l;i++){let p=i;while(p<l&&!A[p][i])p++;chk(p<l,"C singular");[A[i],A[p]]=[A[p],A[i]];const u=F.div(1,A[i][i]);A[i]=A[i].map(a=>F.mul(u,a));for(let j=0;j<l+b;j++)if(j!==i&&A[j][i]){const z=A[j][i];A[j]=A[j].map((a,k)=>F.sub(a,F.mul(z,A[i][k])))}}
    return A.slice(l,l+b).map(row=>row[l]);
  }
  function slopes(v,M,l,F){
    const D=new Set(),good=new Set(v.opt[l+1]);for(const C of v.opt[l])for(const x of v.X)if(!(C>>x&1)&&good.has(C|(1<<x))){const [a,b]=residual(v,M,C,x,l,2,F);D.add(F.div(b,a))}
    return D;
  }
  const stat={minors:0,slopes:0,mixed21:0};
  function construct(v,F){
    if(!v.C.length)return [[1]];
    const ms=v.C.map(c=>construct(c,F)),n=v.X.length;let off=0;const ext=ms.map((M,j)=>{const a=M.map(r=>[...Array(off).fill(0),...r,...Array(n-off-r.length).fill(0)]);off+=v.C[j].X.length;return a});
    const rows=[],lin=(vv,a)=>Array.from({length:n},(_,i)=>vv.reduce((z,r,j)=>F.add(z,F.mul(a[j],r[i])),0));
    for(const {l,h,groups:g} of v.blocks){const b=h-l;
      if(g.length===1){const {j,r}=g[0];rows.push(...r.map(i=>ext[j][i]))}
      else if(g.length===b){const vv=g.map(({j,r})=>ext[j][r[0]]);for(let i=0;i<b;i++)rows.push(lin(vv,g.map((_,j)=>F.pow(j,i))))}
      else{const a=g.find(z=>z.r.length===2),c=g.find(z=>z.r.length===1),D=slopes(v.C[a.j],ms[a.j],a.r[0],F);chk(D.size===v.C[a.j].D[a.r[0]],"child D");const z=Array.from({length:F.q},(_,i)=>i).find(i=>!D.has(i));chk(z!==undefined,"no slope");const vv=[ext[a.j][a.r[0]],ext[a.j][a.r[1]],ext[c.j][c.r[0]]];rows.push(lin(vv,[1,0,1]),lin(vv,[0,1,z]),vv[2]);stat.mixed21++}
    }
    chk(rows.length===n,"row count");
    const good=v.opt.map(a=>new Set(a));
    for(let mask=0;mask<1<<n;mask++){let S=0;const I=[];for(let i=0;i<n;i++)if(mask>>i&1){S|=1<<v.X[i];I.push(i)}const k=I.length;chk(det(rows.slice(0,k).map(r=>I.map(i=>r[i])),F)===good[k].has(S),`minor ${F.q},${v.X},${S}`);stat.minors++}
    for(const [l,d] of Object.entries(v.D)){const a=slopes(v,rows,+l,F);chk(a.size===d,`slope ${F.q},${v.X},${l},${a.size},${d}`);stat.slopes++}
    return rows;
  }
  function flags(n,F){
    const ss=Array.from({length:n+1},()=>[]);for(let m=0;m<1<<n;m++)ss[pop(m)].push([m,Array.from({length:n},(_,i)=>i).filter(i=>m>>i&1)]);
    const pats=new Set();let count=0;
    function rec(rows,basis,piv,pat){const k=rows.length;if(k===n){pats.add(pat>>>0);count++;return}
      const free=Array.from({length:n},(_,i)=>i).filter(i=>!piv.includes(i));
      for(let pos=0;pos<free.length;pos++){const i=free[pos];for(let num=0;num<F.q**(free.length-pos-1);num++){const r=Array(n).fill(0);r[i]=1;let a=num;for(const j of free.slice(pos+1)){r[j]=a%F.q;a=Math.floor(a/F.q)}
          const B=basis.map(old=>old.map((z,j)=>F.sub(z,F.mul(old[i],r[j]))));B.push(r);const newRows=[...rows,r];let p=pat;
          for(const [m,I] of ss[k+1])if(det(newRows.map(row=>I.map(j=>row[j])),F))p|=1<<m;
          rec(newRows,B,[...piv,i],p);
      }}
    }
    rec([],[],[],1);let expected=1;for(let i=1;i<=n;i++)expected*=(F.q**i-1)/(F.q-1);chk(count===expected,"flag census count");return {pats,count};
  }
  const tables={},census=[];for(let n=1;n<=flagN;n++)for(const F of fields.slice(0,3)){if(F.q===4&&n>=5)continue;const z=flags(n,F);tables[`${n},${F.q}`]=z.pats;census.push([n,F.q,z.count,z.pats.size])}
  let accepted=0,skipped=0,constructed=0,compare=0,negative=0;const hist={};
  for(let i=0;i<profiles;i++){const n=2+ri(maxn-1),v=preprocess(makeTree(n,i%5));if(v.width>3){skipped++;continue}accepted++;const t=v.threshold;chk(t>=1&&t<=n,"threshold size");hist[t]=(hist[t]??0)+1;
    let pat=0;for(const a of v.opt)for(const m of a)pat|=1<<m;pat>>>=0;
    for(const F of fields){if(F.q>=t&&F.q<=Math.max(8,t+3)){construct(v,F);constructed++}const table=tables[`${n},${F.q}`];if(table){const a=table.has(pat);chk(a===(F.q>=t),`flag membership ${n},${F.q},${t}`);compare++;negative+=+!a}}
  }
  for(let n=2;n<=maxn;n++){const v=preprocess(makeTree(n,2));chk(v.width<=3&&v.threshold===n&&v.opt[1].length===n&&v.opt[2].length===n*(n-1)/2,"comb gap")}
  return {seed,profiles,maxn,flagN,accepted,skipped,hist,constructed,compare,negative,census,...stat};
}
console.log(JSON.stringify(runWidthThree(20261204,1200,9,4),null,2));
