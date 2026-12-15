'use strict';
function emptyPoly(){return new Map()}

function unitPoly(){return new Map([[0,1n]])}

function addPoly(a,b){for(const [r,v] of b)a.set(r,(a.get(r)||0n)+v)}

function mulPoly(a,b){const o=emptyPoly();for(const [r,x] of a)for(const [s,y] of b)o.set(r+s,(o.get(r+s)||0n)+x*y);return o}

function filterPoly(p,type){return new Map([...p].filter(([r,v])=>v>0n&&r>0&&(type===0||Math.min(r,2)===type)))}

function nonself(lo,hi,self){return lo<=hi&&(lo!==hi||lo!==self)}

function frozenThree(Q,C,F){
  const q=Q.length, m=C.map(x=>x.length), pos=Array(q), color=Array(q);
  for(let c=0;c<3;c++)C[c].forEach((v,i)=>{pos[v]=i;color[v]=c});
  const T=Q.map((row,v)=>C.map((chain,c)=>{
    let t=chain.findIndex(w=>row[w]);if(t<0)t=m[c];
    if(chain.some((w,j)=>Boolean(row[w])!==(j>=t)))throw Error("nonmonotone threshold");
    return t;
  }));
  for(let c=0;c<3;c++)for(let d=0;d<3;d++)for(let i=1;i<m[c];i++)
    if(T[C[c][i-1]][d]>T[C[c][i]][d])throw Error("nonmonotone chain");
  const types=F.map(f=>[1,2].filter(w=>f.some(p=>filterPoly(p,w).size)));
  const init=C.map(chain=>{
    const a=[[]];
    for(let i=0;i<chain.length;i++)for(const wi of types[chain[i]]){
      a.push([[chain[i],wi]]);
      for(let j=i+1;j<chain.length;j++)for(const wj of types[chain[j]])a.push([[chain[i],wi],[chain[j],wj]]);
    }
    return a;
  });
  const memo=new Map();
  function rec(prev,qs){
    const key=JSON.stringify([prev,qs]);if(memo.has(key))return memo.get(key);
    const out=[emptyPoly(),emptyPoly()];
    const first=prev.every(v=>v<0);
    const prefix=m.map((_,c)=>Math.max(0,...prev.filter(v=>v>=0).map(v=>T[v][c])));
    const heads=qs.map(a=>a.length?a[0][0]:-1).filter(v=>v>=0);
    if(!heads.length){
      if(first)out[1]=unitPoly();
      else if(prefix.every((p,c)=>p===m[c]))out[0]=unitPoly();
      memo.set(key,out);return out;
    }
    const v=heads.find(x=>heads.every(y=>x===y||Q[x][y]));
    if(v===undefined){memo.set(key,out);return out}
    const d=color[v], w=qs[d][0][1];
    if(prev.some(x=>x>=0&&!Q[x][v])){memo.set(key,out);return out}
    const remaining=qs[d].slice(1), choices=[remaining];
    if(remaining.length){
      for(let j=pos[remaining[0][0]]+1;j<m[d];j++)
        for(const t of types[C[d][j]])choices.push([...remaining,[C[d][j],t]]);
    }
    const np=prev.slice();np[d]=v;
    for(const choice of choices){
      const nq=qs.slice();nq[d]=choice;
      let fail=false,ext=false;
      for(let c=0;c<3;c++){
        const a=[m[c],m[c]];
        for(const queue of nq)for(const [u,z] of queue)for(let k=0;k<z;k++)a.push(T[u][c]);
        a.sort((x,y)=>x-y);
        const self=color[v]===c?pos[v]:-1;
        const lo=first?a[0]:prefix[c],hi=Math.min(T[v][c],a[1])-1;
        if(nonself(lo,hi,self)){fail=true;break}
        if(first&&nonself(0,Math.min(T[v][c],a[0])-1,self))ext=true;
      }
      if(fail)continue;
      const sub=rec(np,nq);
      for(let e=0;e<=(first?1:0);e++){
        const p=filterPoly(F[v][e],w);
        for(let z=0;z<2;z++)addPoly(out[Number(Boolean(e||z||ext))],mulPoly(p,sub[z]));
      }
    }
    memo.set(key,out);return out;
  }
  const out=[emptyPoly(),emptyPoly()];
  for(const a of init[0])for(const b of init[1])for(const c of init[2]){
    const x=rec([-1,-1,-1],[a,b,c]);addPoly(out[0],x[0]);addPoly(out[1],x[1]);
  }
  return out;
}

function frozenCyclic(F){
  const q=F.length,r=(q-1)/2;
  if(!Number.isInteger(r)||r<1)throw Error("cyclic q");
  const out=[emptyPoly(),unitPoly()];
  for(let a=0;a<q;a++)for(let e=0;e<2;e++){
    let p=filterPoly(F[a][e],0);
    for(let j=1;j<=r;j++)p=mulPoly(p,filterPoly(F[(a+j)%q][0],j===r?2:0));
    addPoly(out[e],p);
  }
  return out;
}

function frozenTransitive(F){
  const out=[emptyPoly(),unitPoly()];let suffix=unitPoly();
  for(let i=F.length-1;i>=0;i--){
    for(let e=0;e<2;e++)addPoly(out[Number(Boolean(i||e))],mulPoly(filterPoly(F[i][e],0),suffix));
    suffix=mulPoly(suffix,filterPoly(F[i][0],0));
  }
  return out;
}

function literalFrozen(Q){
  const n=Q.length, N=1<<n, ok=new Uint8Array(N);ok[0]=1;
  const pop=x=>{let a=0;while(x){x&=x-1;a++}return a};
  const out=[emptyPoly(),emptyPoly()];
  let valid=0;
  for(let s=1;s<N;s++){
    // A tournament is transitive iff it has a source whose deletion is transitive.
    for(let u=0;u<n;u++)if(s&(1<<u)){
      const t=s^(1<<u);if(!ok[t])continue;
      let good=true;for(let v=0;v<n;v++)if((t&(1<<v))&&!Q[u][v]){good=false;break}
      if(good){ok[s]=1;break}
    }
  }
  for(let s=0;s<N;s++)if(ok[s]){
    valid++;let frozen=true, ext=false;
    for(let v=0;v<n;v++)if(!(s&(1<<v))){
      if(ok[s|(1<<v)])ext=true;
      for(let u=0;u<n;u++)if((s&(1<<u))&&Q[u][v]&&ok[(s^(1<<u))|(1<<v)])frozen=false;
    }
    if(frozen){const p=out[+ext],k=pop(s);p.set(k,(p.get(k)||0n)+1n)}
  }
  return {out,valid};
}

function substitute(Q,K){
  const owner=[],local=[];K.forEach((A,i)=>A.forEach((_,j)=>{owner.push(i);local.push(j)}));
  return owner.map((i,a)=>owner.map((j,b)=>i===j?K[i][local[a]][local[b]]:Q[i][j]));
}

function cyclic(q){const r=(q-1)/2;return Array.from({length:q},(_,i)=>Array.from({length:q},(_,j)=>i!==j&&(j-i+q)%q<=r))}

function transpose(Q){return Q.map((row,i)=>row.map((_,j)=>Q[j][i]))}

function canonical(F){return JSON.stringify(F.map(p=>[...p].sort((a,b)=>a[0]-b[0]).map(([r,v])=>[r,String(v)])))}

function regression(){
  let seed=25020261215>>>0;
  function rng(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
  function randomT(n){const Q=Array.from({length:n},()=>Array(n).fill(false));for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){Q[i][j]=Boolean(rng(11)%2);Q[j][i]=!Q[i][j]}return Q}
  function three(q){const C=[[],[],[]],Q=Array.from({length:q},()=>Array(q).fill(false));for(let i=0;i<q;i++)C[rng(3)].push(i);
    for(const chain of C)for(let i=0;i<chain.length;i++)for(let j=i+1;j<chain.length;j++)Q[chain[i]][chain[j]]=true;
    for(let c=0;c<3;c++)for(let d=c+1;d<3;d++){let i=0,j=0;const p=[];while(i<C[c].length||j<C[d].length){if(j===C[d].length||(i<C[c].length&&rng(2)===0))p.push(C[c][i++]);else p.push(C[d][j++])}
      for(let a=0;a<p.length;a++)for(let b=a+1;b<p.length;b++)Q[p[a]][p[b]]=true}
    return {Q,C};
  }
  let cases=0,states=0,threeCases=0,cyclicCases=0,transitiveCases=0;
  function check(Q,C,K,mode){
    for(let rev=0;rev<2;rev++){
      const A=rev?transpose(Q):Q,B=rev?K.map(transpose):K,D=rev?C.map(c=>c.slice().reverse()):C;
      const F=B.map(x=>literalFrozen(x).out),Ffull=literalFrozen(substitute(A,B));
      let got;if(mode==="three"){got=frozenThree(A,D,F);threeCases++}
      else if(mode==="cyclic"){got=frozenCyclic(rev?F.slice().reverse():F);cyclicCases++}
      else{got=frozenTransitive(rev?F.slice().reverse():F);transitiveCases++}
      if(canonical(got)!==canonical(Ffull.out))throw Error(JSON.stringify({mode,Q:A,C:D,K:B,got:canonical(got),want:canonical(Ffull.out)}));
      cases++;states+=Ffull.valid;
    }
  }
  for(let t=0;t<220;t++){
    const q=2+rng(6),{Q,C}=three(q);let room=12-q;
    const K=Array.from({length:q},()=>{const z=rng(Math.min(4,room+1));room-=z;return randomT(z+1)});
    check(Q,C,K,"three");
  }
  for(let t=0;t<100;t++){
    const q=3+2*rng(4);let room=12-q;const K=Array.from({length:q},()=>{const z=rng(Math.min(4,room+1));room-=z;return randomT(z+1)});
    check(cyclic(q),[[],[],[]],K,"cyclic");
  }
  for(let t=0;t<80;t++){
    const q=2+rng(7);let room=12-q;const K=Array.from({length:q},()=>{const z=rng(Math.min(4,room+1));room-=z;return randomT(z+1)});
    const Q=Array.from({length:q},(_,i)=>Array.from({length:q},(_,j)=>i<j));
    check(Q,[[],[],[]],K,"transitive");
  }
  // Exhaust every triple of pairwise interleavings with two vertices per chain.
  const C=[[0,1],[2,3],[4,5]], merges=[];
  for(let i=0;i<4;i++)for(let j=i+1;j<4;j++)merges.push([0,1,2,3].map(k=>+(k===i||k===j)));
  for(const a of merges)for(const b of merges)for(const c of merges){
    const Q=Array.from({length:6},()=>Array(6).fill(false));
    for(const [x,y,z] of [[0,1,a],[0,2,b],[1,2,c]]){
      let i=0,j=0;const p=z.map(t=>t?C[x][i++]:C[y][j++]);
      for(let u=0;u<4;u++)for(let v=u+1;v<4;v++)Q[p[u]][p[v]]=true;
    }
    check(Q,C,Array.from({length:6},(_,i)=>i===0?[[false,true],[false,false]]:[[false]]),"three");
  }
  return {cases,states,threeCases,cyclicCases,transitiveCases};
}

if (require.main === module) console.log('PASS', JSON.stringify(regression()));
module.exports={frozenThree,frozenCyclic,frozenTransitive,literalFrozen,substitute,cyclic,transpose,canonical};
