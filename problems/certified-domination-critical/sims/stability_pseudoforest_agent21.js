// Exhaustive labelled-graph regression for Agent 21's pseudoforest stability classification.
// Run: node stability_pseudoforest_agent21.js
// No dependencies. Counts are regression evidence only; see analytic proof.
function run(){
  function popcount(x){let k=0;for(;x;x&=x-1)k++;return k}
  function cert(A,active=(1<<A.length)-1){let best=popcount(active);for(let D=active;D>=0;D=(D-1)&active){let k=popcount(D);if(k<best){let B=active^D,ok=true;for(let i=0;i<A.length;i++){let b=1<<i;if(!(active&b))continue;if(D&b){let v=A[i]&B;if(v&&!(v&(v-1))){ok=false;break}}else if(!(A[i]&D)){ok=false;break}}if(ok)best=k}if(!D)break}return best}
  function graph(n,edges){let A=Array(n).fill(0);for(let [u,v] of edges){A[u]|=1<<v;A[v]|=1<<u}return A}
  function connected(A){if(!A.length)return true;let R=1;for(let q=0;q<A.length;q++){let P=R;for(let i=0;i<A.length;i++)if(R&(1<<i))P|=A[i];R=P}return R===(1<<A.length)-1}
  function stable(A,edges){let c=cert(A);let E=edges.every(([u,v])=>{A[u]^=1<<v;A[v]^=1<<u;let d=cert(A);A[u]^=1<<v;A[v]^=1<<u;return c===d});let V=A.every((_,i)=>cert(A,((1<<A.length)-1)^(1<<i))===c);return {E,V}}
  function fail(msg,obj){throw Error(msg+" "+JSON.stringify(obj))}
  function check(A,edges,EV){
    let n=A.length,deg=A.map(popcount),S=deg.map((d,i)=>A.some((x,j)=>deg[j]===1&&!!(A[i]&(1<<j))));
    if(n>=3&&(EV.E||EV.V)){for(let i=0;i<n;i++)if(S[i]){let leaves=A.filter((_,j)=>deg[j]===1&&!!(A[i]&(1<<j))).length;if(leaves!==1||deg[i]<3)fail("support restriction",{A,EV,i});}
      let C=(1<<n)-1;for(let i=0;i<n;i++)if(deg[i]===1)C^=1<<i;for(let i=0;i<n;i++)if((C&(1<<i))&&popcount(A[i]&C)<2)fail("2-core restriction",{A,EV,i});
    }
    if(edges.length===n-1){if(EV.E!==(n<=2)||EV.V)fail("forest prediction",{A,EV});return "tree"}
    if(edges.length===n){let pure=deg.every(d=>d===2);let alt=deg.filter(d=>d===1).length*3===n&&deg.every((d,i)=>d===1||(d===3&&S[i]&&popcount(A[i]&deg.reduce((m,x,j)=>m|((x===2)?1<<j:0),0))===2)||(d===2&&popcount(A[i]&S.reduce((m,x,j)=>m|(x?1<<j:0),0))===2));
      let E=pure&&n!==4,V=(pure&&n>=6&&n%3!==1)||alt;if(EV.E!==E||EV.V!==V)fail("unicyclic prediction",{A,EV,E,V});return "unicyclic"}
    return "other";
  }
  let totals={connected:0,trees:0,unicyclic:0,edgeStable:0,vertexStable:0,cycleLeafPatterns:0};for(let n=1;n<=6;n++){let ed=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)ed.push([i,j]);for(let z=0;z<(1<<ed.length);z++){let edges=ed.filter((_,i)=>z&(1<<i)),A=graph(n,edges);if(!connected(A))continue;let ev=stable(A,edges),kind=check(A,edges,ev);totals.connected++;if(kind==="tree")totals.trees++;if(kind==="unicyclic")totals.unicyclic++;if(ev.E)totals.edgeStable++;if(ev.V)totals.vertexStable++;}}
  for(let n=3;n<=8;n++)for(let m=0;m<(1<<n);m++){let edges=[],nn=n;for(let i=0;i<n;i++)edges.push([i,(i+1)%n]);for(let i=0;i<n;i++)if(m&(1<<i))edges.push([i,nn++]);let A=graph(nn,edges);check(A,edges,stable(A,edges));totals.cycleLeafPatterns++;}
  return totals;
}
console.log(JSON.stringify(run()));
