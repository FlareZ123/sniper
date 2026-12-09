// Independent integer-only verifier for smooth Fano TNS certificates.
// Usage: node verify-fano-tns.js [path-to-fano-tns-4-5-certificates.json]
const fs = require("node:fs");
const path = require("node:path");
function verifyFano(data){
  function require(ok,msg){if(!ok)throw Error(msg)}
  function *subsets(n,k,min=0,p=[]){if(k===0){yield p;return}for(let i=min;i<=n-k;i++)yield*subsets(n,k-1,i+1,p.concat(i))}
  function determinant(A){
    // Fraction-free elimination with row pivots, exactly in safe integers.
    const n=A.length;if(!n)return 1;
    const B=A.map(row=>row.slice());let sign=1,prev=1;
    for(let k=0;k<n-1;k++){
      let i=k;while(i<n&&B[i][k]===0)i++;if(i===n)return 0;
      if(i!==k){[B[i],B[k]]=[B[k],B[i]];sign=-sign}
      const pivot=B[k][k];
      for(let i=k+1;i<n;i++)for(let j=k+1;j<n;j++){
        const a=B[i][j]*pivot,b=B[i][k]*B[k][j],c=a-b;
        require(Number.isSafeInteger(a)&&Number.isSafeInteger(b)&&Number.isSafeInteger(c)&&c%prev===0,"unsafe determinant");
        B[i][j]=c/prev
      }
      for(let i=k+1;i<n;i++)B[i][k]=0;
      prev=pivot;
    }
    return sign*B[n-1][n-1];
  }
  function dot(a,b){let z=0;for(let i=0;i<a.length;i++){const t=a[i]*b[i];z+=t;require(Number.isSafeInteger(t)&&Number.isSafeInteger(z),"unsafe dot")}return z}
  function allFacets(v,d){
    const F=[];
    // Exhaust every affinely independent d-subset, including any
    // hypothetical nonunimodular facet or facet through the origin.
    for(const I of subsets(v.length,d)){
      const a=v[I[0]],M=I.slice(1).map(i=>v[i].map((x,j)=>x-a[j]));
      const N=Array.from({length:d},(_,j)=>(j%2?-1:1)*determinant(M.map(row=>row.filter((_,k)=>k!==j))));
      if(N.every(x=>x===0))continue;
      const h=dot(N,a),diff=v.map(x=>dot(N,x)-h);
      const nonneg=diff.every(x=>x>=0),nonpos=diff.every(x=>x<=0);
      if(!nonneg&&!nonpos)continue;
      require(nonneg!==nonpos,"polytope not full dimensional");
      require((nonneg&&h<0)||(nonpos&&h>0),"origin not strictly interior");
      require(diff.filter(x=>x===0).length===d,"nonsimplicial facet");
      require(Math.abs(determinant(I.map(i=>v[i])))===1,"nonunimodular facet");
      // Every supporting facet here has exactly d vertices, so no duplicates.
      F.push(I)
    }
    require(F.length>0&&v.every((_,i)=>F.some(f=>f.includes(i))),"unused vertex");
    return F;
  }
  function minorRankFull(v,I,d){
    if(I.length>d)return false;
    for(const J of subsets(d,I.length))if(determinant(I.map(i=>J.map(j=>v[i][j])))!==0)return true;
    return false;
  }
  function exactLeading(A){
    const B=A.map(row=>row.slice());let prev=1n;const L=[];
    for(let k=0;k<B.length;k++){
      const p=B[k][k];require(p>0n,"nonpositive leading principal minor");L.push(String(p));
      for(let i=k+1;i<B.length;i++)for(let j=k+1;j<B.length;j++){
        const a=p*B[i][j]-B[i][k]*B[k][j];require(a%prev===0n,"Bareiss noninteger");B[i][j]=a/prev
      }
      prev=p
    }
    return L
  }
  const summaries=[];
  for(const entry of data.dimensions){
    const d=entry.d,ids=new Set();let yes=0,no=0;
    require(entry.count===(d===4?124:d===5?866:0)&&entry.polytopes.length===entry.count,"wrong dimensions/count");
    for(const p of entry.polytopes){
      require(!ids.has(p.id),"duplicate id");ids.add(p.id);
      const v=p.v,m=v.length;require(v.every(row=>row.length===d&&row.every(Number.isSafeInteger)),"bad vertices");
      require(new Set(v.map(x=>x.join(","))).size===m,"duplicate vertex");
      const F=allFacets(v,d);require(F.length===p.facetCount,p.id+" facet count mismatch");
      const edges=Array.from({length:m},()=>Array(m).fill(false));
      for(const f of F)for(const i of f)for(const j of f)if(i!==j)edges[i][j]=true;
      const miss=[];for(let i=0;i<m;i++)for(let j=i+1;j<m;j++)if(!edges[i][j])miss.push([i,j]);
      if(p.dependentClique){
        const I=p.dependentClique;
        require(I.length>=3&&new Set(I).size===I.length&&I.every(i=>Number.isSafeInteger(i)&&i>=0&&i<m),p.id+" invalid clique");
        require(I.every((i,k)=>I.slice(k+1).every(j=>edges[i][j])),p.id+" not a clique");
        require(!minorRankFull(v,I,d),p.id+" clique independent");
        no++;
        continue
      }
      require(p.flag===true,p.id+" uncertified");
      // A complex of dimension d-1 is flag iff all cliques of size <= d
      // are faces and there is no (d+1)-clique. Every larger clique has one.
      for(let k=3;k<=d+1;k++)for(const I of subsets(m,k))if(I.every((i,l)=>I.slice(l+1).every(j=>edges[i][j]))){
        require(k<=d&&F.some(f=>I.every(i=>f.includes(i))),p.id+" nonflag clique")
      }
      const I=p.basis;require(F.some(f=>JSON.stringify(f)===JSON.stringify(I)),p.id+" invalid basis facet");
      const J=Array.from({length:m},(_,i)=>i).filter(i=>!I.includes(i)),h=J.length;
      const M=Array.from({length:d},(_,k)=>I.map(i=>v[i][k])),den=determinant(M);require(Math.abs(den)===1,"bad basis det");
      const Z=Array.from({length:m},()=>Array(h).fill(0));
      for(let j=0;j<h;j++){Z[J[j]][j]=1;for(let k=0;k<d;k++)Z[I[k]][j]=determinant(M.map((row,a)=>row.map((x,b)=>b===k?-v[J[j]][a]:x)))/den}
      for(let a=0;a<d;a++)for(let j=0;j<h;j++)require(dot(v.map(row=>row[a]),Z.map(row=>row[j]))===0,p.id+" nonkernel basis");
      require(p.coefficients.length===miss.length&&p.coefficients.every(Number.isSafeInteger),p.id+" malformed coefficients");
      const A=Array.from({length:h},(_,i)=>Array.from({length:h},(_,j)=>miss.reduce((s,[u,w],k)=>s+BigInt(p.coefficients[k])*(BigInt(Z[u][i])*BigInt(Z[w][j])+BigInt(Z[u][j])*BigInt(Z[w][i])),0n)));
      require(JSON.stringify(exactLeading(A))===JSON.stringify(p.leadingMinors),p.id+" leading minors mismatch");
      yes++
    }
    require(yes===entry.counts.flag&&no===entry.counts.dep&&yes+no===entry.count,"totals mismatch");
    summaries.push({dimension:d,total:entry.count,flagTNS:yes,nonflagNonTNS:no})
  }
  return summaries
}
const filename=process.argv[2]||path.join(__dirname,"../im-results/fano-tns-4-5-certificates.json");
const data=JSON.parse(fs.readFileSync(filename,"utf8"));
console.log(JSON.stringify(verifyFano(data),null,2));
