// Run with Node.js. Finite diagnostics, not the proof.
function checkDegreeUniformization() {
  function assert(x,msg){if(!x)throw Error(msg)}
  function good(a,b){let prior=false;for(let j=0;j<a.length;j++){if(a[j]&&!b[j])prior=true; if(prior&&!a[j]&&b[j])return false}return true}
  function valid(M){for(let i=0;i<M.length;i++)for(let j=i+1;j<M.length;j++)if(!good(M[i],M[j]))return false;return true}
  function degree(M){return M[0].map((_,j)=>M.reduce((s,r)=>s+r[j],0))}
  function variation(k){return k.slice(1).reduce((s,x,i)=>s+Math.abs(x-k[i]),0)}
  function pad(M){const p=M[0].length,k=degree(M),u=[],d=[];for(let j=1;j<p;j++){let v=k[j]-k[j-1];while(v>0){d.push(Array.from({length:p},(_,i)=>+(i<j)));v--}while(v<0){u.push(Array.from({length:p},(_,i)=>+(i>=j)));v++}}return [...u,...M,...d]}
  function runCount(M){return M.reduce((s,r)=>s+r.reduce((t,v,j)=>t+(v&&(!j||!r[j-1])?1:0),0),0)}
  function sweep(M){let order=M.map((_,i)=>i),cost=0,all=0,K=degree(M)[0],N=M.length;for(let j=0;j<M[0].length;j++){for(let a=1;a<N;a++){let i=a;while(i>0&&M[order[i-1]][j]>M[order[i]][j]){assert(order[i-1]<order[i],"repeat reversal");[order[i-1],order[i]]=[order[i],order[i-1]];if(i===N-K)cost++;all++;i--}}assert(order.slice(0,N-K).every(r=>!M[r][j])&&order.slice(N-K).every(r=>M[r][j]),"suffix invariant")}return [cost,all]}
  function example(m){const U=Array.from({length:3*m},(_,i)=>i),cols=[];for(let j=0;j<m;j++)cols.push(U.map(i=>+(i>=2*m||(i>=m&&i<m+j))));for(let i=0;i<m;i++){cols.push(U.map(j=>+(j<i||(j>=m&&j<2*m)||(j>=2*m+i))));cols.push(U.map(j=>+(j<=i||j>=2*m+i)))}return U.map(i=>cols.map(c=>c[i]))}
  let matrices=0,level=0,families=0,opposite=0;
  for(let q=1;q<=4;q++)for(let p=1;p<=4;p++)if(q*p<=12)for(let mask=0;mask<2**(q*p);mask++){
    const M=Array.from({length:q},(_,i)=>Array.from({length:p},(_,j)=>(mask>>(i*p+j))&1));if(!valid(M))continue;
    const P=pad(M);assert(valid(P),"padding invalid");assert(degree(P).every(k=>k===degree(P)[0]),"degree unequal");assert(P.length-q===variation(degree(M)),"nonexact padding");const [C,A]=sweep(P);assert(runCount(P)<=degree(P)[0]+C,"run count");assert(A<=P.length*(P.length-1)/2,"pair repeat");matrices++;level++;
  }
  for(let m=2;m<=28;m++){
    const M=example(m);assert(M.length===3*m&&M[0].length===3*m,"size");assert(valid(M),"obstruction invalid");assert(new Set(M.map(r=>r.join(""))).size===3*m,"row clones");assert(new Set(M[0].map((_,j)=>M.map(r=>r[j]).join(""))).size===3*m,"column clones");
    const k=degree(M);let witness=0;for(let j=m;j<3*m-1;j++){
      assert(Math.abs(k[j+1]-k[j])===m-1,"chain degree");assert((k[j+1]-k[j])*(M[2*m-1][j+1]-M[2*m-1][j])>0,"witness");let a=M.map(r=>r[j]),b=M.map(r=>r[j+1]);assert(a.some((x,i)=>x&&!b[i])&&b.some((x,i)=>x&&!a[i]),"chain comparability");assert(good(b,a)===false,"forced order (transpose pair)");witness+=m-1;
    }assert(witness===(2*m-1)*(m-1),"lower sum");families++;
  }
  for(let p=1;p<=6;p++)for(let x=0;x<2**p;x++)for(let y=0;y<2**p;y++){const a=Array.from({length:p},(_,i)=>(x>>i)&1),b=Array.from({length:p},(_,i)=>(y>>i)&1);if(!good(a,b)&&!good(b,a))continue;let flips=0;for(let j=1;j<p;j++)if(a[j-1]!==b[j-1]&&a[j]!==b[j]&&a[j]!==a[j-1])flips++;assert(flips<=1,"witness charged twice");opposite++}
  return {matrices,level,families,opposite}
}
console.log(checkDegreeUniformization());
