// Node >= 14, no dependencies. Run node check_matching_join.js [max_c].
// Complete one-card extension census; target type recognized without graph iso search.
function F(a,b,k) {
  const N=a+b, A=Array.from({length:N},()=>Array(N).fill(0));
  for(let i=0;i<a;i++)for(let j=0;j<b;j++)if(i!==j||i>=k) A[i][a+j]=A[a+j][i]=1;
  return A;
}
function del(A,v){return A.filter((_,i)=>i!==v).map(row=>row.filter((_,i)=>i!==v));}
function type(A) {
  const n=A.length, color=Array(n).fill(-1),q=[0];color[0]=0;
  for(let i=0;i<q.length;i++)for(let j=0;j<n;j++)if(A[q[i]][j]) {
    if(color[j]===color[q[i]])return null;
    if(color[j]<0){color[j]=1-color[q[i]];q.push(j);}
  }
  if(q.length!==n)return null;
  let k=0;
  for(let i=0;i<n;i++){let d=0;for(let j=0;j<n;j++)if(color[i]!==color[j]&&!A[i][j])d++;if(d>1)return null;k+=d;}
  const a=color.filter(x=>x===0).length,b=n-a;
  return [Math.max(a,b),Math.min(a,b),k/2].join(",");
}
function check(a,b,k){
  const G=F(a,b,k), n=a+b, target=type(G);
  const cards=[...new Map(G.map((_,v)=>{const C=del(G,v);return [type(C),C];})).entries()];
  const capacities=cards.map(([T])=>G.filter((_,v)=>type(del(G,v))===T).length);
  const vectors=new Map();
  for(const [,C] of cards)for(let mask=0;mask<2**(n-1);mask++){
    const H=C.map((row,i)=>[...row,(mask>>i)&1]);H.push([...H.map(row=>row[n-1]),0]);
    if(type(H)===target)continue;
    const types=H.map((_,v)=>type(del(H,v)));
    const vec=cards.map(([T],i)=>Math.min(capacities[i],types.filter(t=>t===T).length));
    vectors.set(vec.join(","),vec);
  }
  const max=[...vectors.values()].filter(v=>![...vectors.values()].some(w=>w.some((x,i)=>x>v[i])&&w.every((x,i)=>x>=v[i])));
  let rn=Infinity,arn=1+Math.max(...max.map(v=>v.reduce((x,y)=>x+y,0)));
  function visit(v){if(v.length===cards.length){if(!max.some(w=>w.every((x,i)=>x>=v[i])))rn=Math.min(rn,v.reduce((x,y)=>x+y,0));return;}for(let i=0;i<=capacities[v.length];i++)visit([...v,i]);}visit([]);
  return {a,b,k,capacities,types:cards.map(([T])=>T),max,rn,arn};
}
function verify(c,b){
  const d=c-b,R=check(c,c,b),boxes=[[2*d+2,0],[0,2*b+2],[b,d+1]];
  for(let i=0;i<=2*b;i++)for(let j=0;j<=2*d;j++){
    const actual=R.max.some(w=>w[0]>=i&&w[1]>=j);
    const expected=boxes.some(w=>w[0]>=i&&w[1]>=j);
    if(actual!==expected)throw Error(JSON.stringify({c,b,i,j,R}));
  }
  const e=d>=2?Math.min(b+2,d+3):Math.min(b+2,Math.max(b,4)+1);
  if(R.rn!==e||R.arn!==c+2)throw Error(JSON.stringify(R));
  return R;
}
if(typeof require!=="undefined"&&require.main===module){
  const max=Number(process.argv[2]||7);
  for(let c=3;c<=max;c++)for(let b=2;b<c;b++)console.log(JSON.stringify(verify(c,b)));
}
if(typeof module!=="undefined")module.exports={F,del,type,check,verify};
