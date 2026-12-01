// Exact full multivariate forest-vs-matrix check, no dependencies.
// Run: node check-eight-variables.js
function verifyGilmore() {
  const zero=()=>Array(8).fill(0);
  const assert=(x,msg)=>{if(!x)throw Error(msg)};
  const plus=(x,y)=>x.map((v,i)=>v+y[i]);
  const add=(m,key,c=1)=>m.set(key,(m.get(key)||0)+c);
  const key=(k,e)=>k+"|"+e.join(",");
  function forestTable(n) {
    const out=new Map(), par=Array(n+1).fill(0);
    let count=0;
    function consume() {
      for(let v=1;v<=n;v++){
        let u=v,seen=new Set();
        while(u!==0){if(seen.has(u))return;seen.add(u);u=par[u]}
      }
      count++;
      const child=Array.from({length:n+1},()=>[]);
      for(let v=1;v<=n;v++)child[par[v]].push(v);
      const minOf=u=>child[u].reduce((a,w)=>Math.min(a,minOf(w)),u);
      let proper=0;
      for(let v=1;v<=n;v++)if(par[v] && par[v]<minOf(v))proper++;
      const A=Array.from({length:n+1},()=>[]);
      const B=Array.from({length:n+1},()=>[]);
      function split(root) {
        const m=minOf(root), spine=[];
        for(let v=m;v!==root;v=par[v])spine.push(v);
        spine.push(root);spine.reverse();
        for(let t=0;t+1<spine.length;t++) {
          const u=spine[t],w=spine[t+1];
          child[u].splice(child[u].indexOf(w),1);
        }
        A[m]=child[m].map(split);
        B[m]=spine.slice(0,-1).map(split);
        return m;
      }
      const roots=child[0].map(split);
      const back=Array(n+1).fill(0), ap=Array(n+1).fill(0);
      for(let v=1;v<=n;v++)for(const w of A[v])ap[w]=v;
      function inverse(v) {
        for(const a of A[v])back[inverse(a)]=v;
        const b=B[v].map(inverse);
        for(let t=0;t<b.length;t++)back[t+1<b.length?b[t+1]:v]=b[t];
        return b.length?b[0]:v;
      }
      for(const root of roots)back[inverse(root)]=0;
      assert(back.every((x,i)=>x===par[i]),"minimum-spine inverse");
      const free=n?[n]:[], e=zero(); // p,q,r,s,gamma,mu,y,z
      for(let v=n-1;v>=1;v--){
        assert(free.includes(v+1),"pending root absent");
        const h=v+free.length, j=ap[v+1];
        if(j){
          assert(j<=v,"proper parent not lower");
          e[0]+=v-j;e[1]+=j-1;e[4]+=h-1;e[7]++;
          free.splice(free.indexOf(v+1),1);
        }
        for(const w of B[v]){
          const t=free.indexOf(w);
          assert(t>=0,"improper child absent");
          e[2]+=free.length-1-t;e[3]+=t;e[5]+=v-1;e[6]++;
          free.splice(t,1);
        }
        free.unshift(v);
      }
      assert(free.length===roots.length&&free.every(x=>roots.includes(x)),"root set");
      assert(e[7]===proper&&e[6]===n-roots.length-proper,"edge weights");
      add(out,key(roots.length,e));
    }
    function enumerate(v){if(v>n){consume();return}for(let u=0;u<=n;u++)if(u!==v){par[v]=u;enumerate(v+1)}}
    enumerate(1);
    assert(count===(n===0?1:(n+1)**(n-1)),"forest census");
    return {out,count};
  }
  function matrixTable(n) {
    let row=new Map([[key(n,zero()),1]]);
    for(let v=n-1;v>=1;v--){
      const next=new Map();
      for(const [k,c] of row){
        const [hstr,estr]=k.split("|"),h=Number(hstr),e=estr.split(",").map(Number);
        function tblock(l,exp) {
          add(next,key(v+l,exp),c);
          if(l>0)for(let rank=0;rank<l;rank++) {
            const d=zero();d[2]=l-1-rank;d[3]=rank;d[5]=v-1;d[6]=1;
            tblock(l-1,plus(exp,d));
          }
        }
        tblock(h-v,e);
        if(h>v)for(let j=1;j<=v;j++){
          const d=zero();d[0]=v-j;d[1]=j-1;d[4]=h-1;d[7]=1;
          tblock(h-v-1,plus(e,d));
        }
      }
      row=next;
    }
    return row;
  }
  const stats=[];
  for(let n=0;n<=6;n++){
    const f=forestTable(n), m=matrixTable(n);
    assert(f.out.size===m.size&&[...f.out].every(([k,c])=>m.get(k)===c),"coefficient mismatch n="+n);
    stats.push({n,forests:f.count,monomials:f.out.size});
  }
  return stats;
}
console.log(JSON.stringify(verifyGilmore(),null,2));
