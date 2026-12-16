"use strict";
function incidenceDiagnostics(){
  const comb=(n,k)=>{const a=[];function go(s,c){if(c.length===k){a.push(c.slice());return;}for(let i=s;i<=n-(k-c.length);i++){c.push(i);go(i+1,c);c.pop();}}go(0,[]);return a;};
  const check=(x,msg)=>{if(!x)throw Error(msg);};
  let lowerCases=0, lowerPairs=0, maskPairs=0, fullCases=0, fullRelations=0, colorCases=0, realizerCases=0;
  function verifyLower(orders,qs,adj=null){
    const K=orders.length,n=qs.length;
    const ranks=orders.map(o=>{check(o.length===n&&new Set(o).size===n,"not a permutation");const r=new Int32Array(n);o.forEach((v,j)=>r[v]=j);return r;});
    for(let v=0;v<n;v++){
      const S=qs[v],full=(1<<S.length)-1, groups=new Map();
      for(let w=0;w<n;w++)if(w!==v){let m=0;for(let j=0;j<S.length;j++)if(ranks[S[j]][w]>ranks[S[j]][v])m|=1<<j;check(m!==full,"lower vertex not excluded");groups.set(w,m);lowerPairs++;}
      if(adj===null){const ms=[...new Set(groups.values())];for(const m of ms)for(const p of ms){check((m|p)!==full,"complete graph edge not excluded");maskPairs++;}}
      else for(let w=0;w<n;w++)if(w!==v)for(let z=w+1;z<n;z++)if(z!==v&&adj[w][z]){check((groups.get(w)|groups.get(z))!==full,"edge not excluded");maskPairs++;}
    }
    lowerCases++;return ranks;
  }
  function lift(orders,qs,adj=null,checkAll=true){
    const n=qs.length,K=orders.length,ranks=verifyLower(orders,qs,adj);
    const E=[],eid=Array.from({length:n},()=>new Int32Array(n).fill(-1));
    for(let v=0;v<n;v++)for(let w=v+1;w<n;w++)if(!adj||adj[v][w]){const e=n+E.length;E.push([v,w]);eid[v][w]=eid[w][v]=e;}
    const N=n+E.length,out=[],q=qs.map(s=>s.slice());
    const masks=Array.from({length:n},(_,v)=>{const ms=new Int32Array(n);for(let w=0;w<n;w++)if(w!==v)for(let t=0;t<qs[v].length;t++)if(ranks[qs[v][t]][w]>ranks[qs[v][t]][v])ms[w]|=1<<t;return ms;});
    const pc=x=>{let s=0;for(;x;x&=x-1)s++;return s;};
    for(let i=0;i<K;i++){
      const row=[];
      for(const v of orders[i]){
        row.push(v);
        const ws=[];for(let w=0;w<n;w++)if(eid[v][w]>=0&&ranks[i][w]<ranks[i][v])ws.push(w);
        const S=qs[v],j=S.indexOf(i);
        if(S.length>=2&&j>=0)ws.sort((w,z)=>{
          const a=masks[v][w],b=masks[v][z];
          if(a!==b)return pc(b)-pc(a)||a-b;
          if(!a)return j===0?w-z:z-w;
          const t=31-Math.clz32(a&-a);
          return ranks[S[t]][z]-ranks[S[t]][w];
        });
        row.push(...ws.map(w=>eid[v][w]));
      }
      check(row.length===N&&new Set(row).size===N,"lift not a permutation");
      const rr=new Int32Array(N);row.forEach((x,j)=>rr[x]=j);
      for(let e=0;e<E.length;e++)check(rr[E[e][0]]<rr[n+e]&&rr[E[e][1]]<rr[n+e],"not linear extension");
      out.push(rr);
    }
    for(const [v,w] of E){
      if(qs[v].length>=2)q.push(qs[v].slice());
      else if(qs[w].length>=2)q.push(qs[w].slice());
      else {check(qs[v][0]!==qs[w][0],"two terminal vertices in one order");q.push([qs[v][0],qs[w][0]]);}
    }
    if(checkAll)for(let x=0;x<N;x++)for(let y=0;y<N;y++){
      const expected=x===y||(x<n&&y>=n&&(E[y-n][0]===x||E[y-n][1]===x));
      let found=true;for(const i of q[x])if(out[i][y]<out[i][x]){found=false;break;}
      check(found===expected,`bad full query ${x},${y}`);fullRelations++;
    }
    fullCases++;return {N,K,n};
  }
  function tripleConstruction(K){
    const labels=[...Array.from({length:K},(_,i)=>[i]),...comb(K,3)],n=labels.length;
    const orders=Array.from({length:K},(_,i)=>Array.from({length:n},(_,j)=>j).sort((a,b)=>{
      const score=v=>labels[v].length===1?(labels[v][0]===i?2:0):(labels[v].includes(i)?1:0);
      const sa=score(a),sb=score(b);if(sa!==sb)return sa-sb;
      if(sa===1){const f=v=>labels[v].filter(j=>j!==i).reduce((p,j)=>p*(j-i),1);return f(a)-f(b)||a-b;}
      return a-b;
    }));
    return {orders,qs:labels};
  }
  const exact=[];
  for(let K=1;K<=10;K++){const {orders,qs}=tripleConstruction(K);exact.push(lift(orders,qs));}
  function gridConstruction(r,L){
    const n=L**r,ds=Array.from({length:n},(_,v)=>Array.from({length:r},(_,j)=>Math.floor(v/L**(r-1-j))%L));
    const s=Array.from({length:r},(_,j)=>{
      const A=[];
      if(r%2){for(let i=0;i<r;i++)if(i!==j&&A.length<(r-1)/2)A.push(i);}
      else{for(let i=0;i<=r/2;i++)if(i!==j&&A.length<r/2)A.push(i);}
      return new Set(A);
    });
    const qs=ds.map(v=>v.map((a,i)=>i*L+a));
    const orders=Array.from({length:r*L},(_,t)=>{
      const i=Math.floor(t/L),a=t%L;
      return Array.from({length:n},(_,v)=>v).sort((v,w)=>{
        const vv=ds[v][i]===a,ww=ds[w][i]===a;if(vv!==ww)return Number(vv)-Number(ww);
        for(let j=0;j<r;j++)if(ds[v][j]!==ds[w][j])return (s[j].has(i)?1:-1)*(ds[v][j]-ds[w][j]);
        return v-w;
      });
    });
    return {orders,qs};
  }
  for(const [r,L] of [[3,2],[3,3],[4,2],[4,3],[5,2],[5,3],[6,2],[6,3],[7,2],[8,2]]){
    const {orders,qs}=gridConstruction(r,L);if(qs.length<=100)lift(orders,qs);else verifyLower(orders,qs);
  }
  function polynomialConstruction(K,r){
    const labels=[...Array.from({length:K},(_,i)=>[i]),...comb(K,r)],n=labels.length;
    // Large, irregular deterministic integers; exact BigInt products and explicit tie check.
    const xs=Array.from({length:K},(_,j)=>BigInt(1000003)**BigInt(j+1)+BigInt(j*j*j+3));
    const orders=Array.from({length:K},(_,i)=>{
      const val=labels.map(T=>T.length===r&&T.includes(i)?T.filter(j=>j!==i).reduce((p,j)=>p*(xs[i]-xs[j]),1n):null);
      const a=val.filter(x=>x!==null);check(new Set(a.map(String)).size===a.length,"nongeneric key collision");
      return Array.from({length:n},(_,v)=>v).sort((v,w)=>{
        const score=z=>labels[z].length===1?(labels[z][0]===i?2:0):(labels[z].includes(i)?1:0);
        const sv=score(v),sw=score(w);if(sv!==sw)return sv-sw;
        if(sv===1)return val[v]<val[w]?-1:val[v]>val[w]?1:v-w;
        return v-w;
      });
    });return {orders,qs:labels};
  }
  for(const [K,r] of [[5,5],[6,5],[7,5],[8,5],[9,5],[10,5],[7,7],[9,7],[11,7]]){
    const {orders,qs}=polynomialConstruction(K,r);if(qs.length<=100)lift(orders,qs);else verifyLower(orders,qs);
  }
  let seed=1234567;const rnd=()=>{seed=(Math.imul(seed,1664525)+1013904223)|0;return (seed>>>0)/4294967296;};
  for(let n=2;n<=16;n++)for(let c=1;c<=Math.min(5,n);c++){
    const col=Array.from({length:n},(_,v)=>v%c),adj=Array.from({length:n},()=>new Uint8Array(n));
    for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(col[i]!==col[j]&&rnd()<.7)adj[i][j]=adj[j][i]=1;
    const orders=[];for(let h=0;h<c;h++){
      const inside=[],outside=[];for(let v=0;v<n;v++)(col[v]===h?inside:outside).push(v);
      orders.push(outside.concat(inside),outside.concat(inside.slice().reverse()));
    }
    lift(orders,col.map(h=>[2*h,2*h+1]),adj);colorCases++;
  }
  // The explicit realizer of graph incidence: all bit-pair high-match
  // orders plus the two upper-antichain orders.
  for(let n=2;n<=30;n++){
    const m=Math.ceil(Math.log2(n)),E=comb(n,2),N=n+E.length,ords=[];
    for(let i=0;i<m;i++)for(let j=0;j<m;j++)for(let a=0;a<2;a++)for(let b=0;b<2;b++){
      const o=Array.from({length:n},(_,v)=>v).sort((v,w)=>{const s=x=>Number(((x>>i)&1)===a)+Number(((x>>j)&1)===b);return s(v)-s(w)||v-w;});
      const rank=new Int32Array(n);o.forEach((v,t)=>rank[v]=t);
      const row=[];for(const v of o){row.push(v);for(let e=0;e<E.length;e++)if(E[e].includes(v)&&E[e].every(w=>rank[w]<=rank[v]))row.push(n+e);}
      ords.push(row);
    }
    const a=Array.from({length:n},(_,v)=>v),b=Array.from({length:E.length},(_,e)=>n+e);
    ords.push(a.concat(b),a.concat(b.slice().reverse()));
    const rs=ords.map(o=>{check(o.length===N&&new Set(o).size===N,"bad bit order");const z=new Int32Array(N);o.forEach((v,t)=>z[v]=t);return z;});
    for(let x=0;x<N;x++)for(let y=0;y<N;y++){
      const exp=x===y||(x<n&&y>=n&&E[y-n].includes(x));
      check(rs.every(z=>z[x]<=z[y])===exp,"bad explicit realizer");
    }
    realizerCases++;
  }
  return {status:"PASS",exact,lowerCases,lowerPairs,maskPairs,fullCases,fullRelations,colorCases,realizerCases};
}
console.log(JSON.stringify(incidenceDiagnostics(),null,2));
