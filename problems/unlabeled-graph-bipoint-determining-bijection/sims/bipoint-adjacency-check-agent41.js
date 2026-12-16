// Agent 41: independent ordinary-graph census for the B/L adjacency interface.
const {graphFromAdjacency}=require('../../unlabeled-graph-sibling-tuft-bijection/sims/adjacency-involution-agent41.js');
const {code}=require('../../unlabeled-graph-sibling-tuft-bijection/sims/bounded-branch-codec-agent41.js');
const {bijectionAdjacency}=require('./bipoint-adjacency-agent41.js');
function properties(a) {
  const n=a.length,open=a.map(row=>row.map(Number).join(''));
  const closed=a.map((row,i)=>row.map((v,j)=>Number(v||i===j)).join(''));
  const leaf=a.some(row=>row.filter(Boolean).length===1);
  const seen=new Set([0]),q=[0];
  for(let k=0;k<q.length;k++)for(let j=0;j<n;j++)if(a[q[k]][j]&&!seen.has(j)){seen.add(j);q.push(j);}
  return {connected:seen.size===n,B:new Set(open).size===n&&new Set(closed).size===n,
    L:new Set(closed).size===n&&!leaf};
}
function verify(N=6) {
  const rows=[];let connectedLabeled=0,bijectiveTypes=0;
  for(let n=1;n<=N;n++) {
    const edges=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)edges.push([i,j]);
    const B=new Map(),L=new Set();let connected=0;
    for(let mask=0;mask<2**edges.length;mask++) {
      const a=Array.from({length:n},()=>Array(n).fill(false));
      edges.forEach(([i,j],k)=>{if(Math.floor(mask/2**k)%2)a[i][j]=a[j][i]=true;});
      const p=properties(a);if(!p.connected)continue;connected++;
      if(!p.B&&!p.L)continue;
      const c=code(graphFromAdjacency(a));
      if(p.B)B.set(c,a);if(p.L)L.add(c);
    }
    const image=new Set();
    for(const [c,a]of B) {
      const out=bijectionAdjacency(a,true),p=properties(out);
      if(!p.L||out.length!==n)throw Error('ordinary output not in L');
      const target=code(graphFromAdjacency(out));if(!L.has(target))throw Error('output absent from independent L census');
      image.add(target);
      const back=bijectionAdjacency(out,false);
      if(code(graphFromAdjacency(back))!==c)throw Error('ordinary inverse failed');
      bijectiveTypes++;
    }
    if(image.size!==L.size)throw Error('ordinary map not onto');
    connectedLabeled+=connected;
    rows.push({n,connectedLabeled:connected,B:B.size,L:L.size});
  }
  let rejected=false;
  try{bijectionAdjacency([[0,1],[1,0]],true);}catch(e){rejected=/bi-point/.test(e.message);}
  if(!rejected)throw Error('K2 accepted outside domain');
  return {status:'complete ordinary-graph B/L census through order '+N,rows,connectedLabeled,
    bijectiveIsomorphismTypes:bijectiveTypes,arbitraryPrimeLabels:true,K2Rejected:true};
}
module.exports={properties,verify};
if(require.main===module)console.log(JSON.stringify(verify(),null,2));
