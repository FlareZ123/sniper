function verify382cd(){
  // Exact integer graph construction, independent set and 2-dominating set enumeration.
  function graph(n){
    const A=Array(n).fill(0n);
    function edge(i,j){if(i===j)throw Error("loop");A[i]|=1n<<BigInt(j);A[j]|=1n<<BigInt(i)}
    function clique(V){for(let i=0;i<V.length;i++)for(let j=i+1;j<V.length;j++)edge(V[i],V[j])}
    return {n,A,edge,clique};
  }
  const seq=(a,b)=>Array.from({length:b-a},(_,i)=>a+i);
  function c22(){
    const G=graph(22),P=[[0,1],[2,3],[4,5,6],[7,8,9]],H=[];let k=10;
    P.forEach(V=>G.clique(V));
    for(let i=0;i<4;i++){
      const tip=20+i%2;
      P[i].forEach(v=>G.edge(v,tip));
      for(const v of P[(i+1)%4]){
        const h=k++;H.push(h);P[i].forEach(u=>G.edge(h,u));G.edge(h,v);G.edge(h,tip);
      }
    }
    G.clique(H);return G;
  }
  function d34(){
    const G=graph(34),P=[[0,1,2],[3,4,5],[6,7,8]],H=[9];let k=10;
    P.forEach(V=>{G.clique(V);G.edge(V[0],9)});
    for(let i=0;i<3;i++)for(let j=i+1;j<3;j++)
      for(const u of P[i])for(const v of P[j]){
        if(u===P[i][0]&&v===P[j][0])continue;
        H.push(k);G.edge(k,u);G.edge(k,v);k++;
      }
    G.clique(H);return G;
  }
  function d16(){
    const G=graph(16);G.clique(seq(0,5));G.clique([0,5,6]);G.edge(0,7);
    for(let i=1;i<5;i++)G.clique([i,6+2*i,7+2*i]);return G;
  }
  function inv(G){
    const {n,A}=G,B=seq(0,n).map(i=>1n<<BigInt(i));
    const neighbors=A.map(m=>seq(0,n).filter(i=>(m&B[i])!==0n));
    function maxIndependent(V){
      let best=0;
      function visit(R,k){
        if(k+R.length<=best)return;
        if(!R.length){best=Math.max(best,k);return}
        const v=R[R.length-1],T=R.slice(0,-1);
        visit(T.filter(u=>(A[v]&B[u])===0n),k+1);
        visit(T,k);
      }
      visit(V,0);return best;
    }
    const alpha=maxIndependent(seq(0,n)),lambdas=neighbors.map(maxIndependent);
    const lambda=Math.max(...lambdas),X=lambdas.flatMap((v,i)=>v===lambda?[i]:[]);
    const ecc=seq(0,n).map(i=>{
      const d=Array(n).fill(-1),q=[i];d[i]=0;
      for(let j=0;j<q.length;j++)for(const u of neighbors[q[j]])if(d[u]<0){d[u]=d[q[j]]+1;q.push(u)}
      if(q.length!==n)throw Error("disconnected");return Math.max(...d);
    });
    const diam=Math.max(...ecc),periphery=ecc.flatMap((e,i)=>e===diam?[i]:[]);
    const delta=Math.min(...neighbors.map(V=>V.length)),mins=neighbors.flatMap((V,i)=>V.length===delta?[i]:[]);
    let count=0,dom=null;
    function search(k,start,m){
      if(k===0){
        count++;
        for(let i=0;i<n;i++)if(!(m&B[i])){
          const v=m&A[i];if(!v||!(v&(v-1n)))return null;
        }
        return m;
      }
      for(let i=start;i<=n-k;i++){const out=search(k-1,i+1,m|B[i]);if(out!==null)return out}
      return null;
    }
    let gamma2=0;
    for(;gamma2<=n;gamma2++){dom=search(gamma2,0,0n);if(dom!==null)break}
    return {n,alpha,diam,delta,minimumDegreeVertices:mins,eccSum:mins.reduce((s,i)=>s+ecc[i],0),periphery,lambda,X,gamma2,dominationWitness:seq(0,n).filter(i=>(dom&B[i])!==0n),subsetsExamined:count};
  }
  const results=[c22(),d34(),d16()].map(inv);
  if(results[0].gamma2!==6||results[0].alpha!==4||results[0].periphery.length!==2||results[0].eccSum!==2*results[0].minimumDegreeVertices.length)throw Error("c22 mismatch");
  for(const [i,d,a,g] of [[1,2,4,6],[2,3,6,11]])if(results[i].diam!==d||results[i].alpha!==a||results[i].X.length!==1||results[i].gamma2!==g)throw Error("d mismatch");
  return results;
}
console.log(JSON.stringify(verify382cd(),null,2));
