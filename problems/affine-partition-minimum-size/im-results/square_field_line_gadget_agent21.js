// Exact finite-field witness checker for square-field line gadgets (Agent 21).
// Run: node square_field_line_gadget_agent21.js
function squareFieldCheck(p, modulus) {
  const n=modulus.length, q=p**n, s=p**(n/2);
  if(!Number.isInteger(s)) throw Error("not a square");
  const F=Array.from({length:q},(_,i)=>i);
  const digits=F.map(a=>Array.from({length:n},(_,i)=>Math.floor(a/p**i)%p));
  const encode=d=>d.reduce((a,b,i)=>a+((b%p+p)%p)*p**i,0);
  const plus=F.map(a=>F.map(b=>encode(digits[a].map((x,i)=>x+digits[b][i]))));
  const neg=F.map(a=>encode(digits[a].map(x=>-x)));
  const times=F.map(a=>F.map(b=>{
    const d=Array(2*n-1).fill(0);
    for(let i=0;i<n;i++)for(let j=0;j<n;j++)d[i+j]=(d[i+j]+digits[a][i]*digits[b][j])%p;
    for(let k=2*n-2;k>=n;k--)for(let i=0;i<n;i++)d[k-n+i]=(d[k-n+i]-d[k]*modulus[i])%p;
    return encode(d.slice(0,n));
  }));
  const pow=(a,k)=>{let b=1;while(k){if(k%2)b=times[b][a];a=times[a][a];k=Math.floor(k/2);}return b;};
  const check=(v,m)=>{if(!v)throw Error(m)};
  check(F.slice(1).every(a=>pow(a,q-1)===1),"field inverse check");
  const E=F.filter(a=>pow(a,s)===a), eset=new Set(E), theta=F.find(a=>!eset.has(a));
  check(E.length===s,"subfield size");
  const xco=Array(q),yco=Array(q);
  for(const x of E)for(const y of E){const a=plus[x][times[theta][y]];check(xco[a]===undefined,"basis");xco[a]=x;yco[a]=y;}
  let A=null,basis=null;
  outer:for(const u of F)for(const v of F){
    const map=F.map(a=>plus[times[xco[a]][u]][times[yco[a]][v]]);
    if(F.slice(1).every(a=>!eset.has(times[neg[pow(a,s-1)]][map[a]]))){A=map;basis=[u,v];break outer;}
  }
  check(A!==null,"cubic lift");
  const lines=[], bad=[];
  const addLine=(P,D,kind)=>lines.push({P,D,kind});
  for(const a of F)for(const j of E)addLine([0,pow(a,s),j],[1,a,A[a]],"transverse");
  for(const y of F){
    const image=F.map(a=>plus[pow(a,s)][times[y][a]]);
    const set=new Set(image);
    if(set.size===q){
      const c=F.find(c=>F.every(a=>eset.has(plus[times[y][A[a]]][neg[times[c][image[a]]]])));
      check(c!==undefined,"row functional");
      for(const b of F)if(!eset.has(b))addLine([y,0,b],[0,1,c],"horizontal");
    }else{
      check(set.size===s,"singular row rank");
      bad.push(y);
      for(const x of F)if(!set.has(x))addLine([y,x,0],[0,0,1],"vertical");
    }
  }
  check(bad.length===s+1,"number of bad rows");
  check(lines.length===q*q,"line count");
  const vertical=lines.filter(L=>L.kind==="vertical").length;
  check(vertical===s*(q-1),"marked count");
  const seen=new Uint8Array(q*q*q);
  for(const {P,D} of lines)for(const t of F){
    const u=P.map((a,i)=>plus[a][times[t][D[i]]]);
    const id=u[0]*q*q+u[1]*q+u[2];
    check(seen[id]===0,"point collision");seen[id]=1;
  }
  check(seen.every(x=>x===1),"point cover");
  const normals=[];
  for(const a of F)for(const b of F)normals.push([1,a,b]);
  for(const b of F)normals.push([0,1,b]);
  normals.push([0,0,1]);
  const dot=(a,b)=>plus[plus[times[a[0]][b[0]]][times[a[1]][b[1]]]][times[a[2]][b[2]]];
  let maxPlane=0;
  for(const normal of normals){
    const count=new Uint16Array(q);
    for(const {P,D} of lines)if(dot(normal,D)===0)count[dot(normal,P)]++;
    for(const c of count){check(c<q,"closed affine plane");maxPlane=Math.max(maxPlane,c);}
  }
  check(new Set(lines.map(L=>L.D.join(","))).size>1,"tightness");
  return {s,q,modulus,basis,vertical,unmarked:q*q-vertical,points:q**3,planes:q*normals.length,maxPlane,badRows:bad};
}
const cases=[[2,[1,1]],[3,[1,0]],[2,[1,1,0,0]],[5,[3,0]],[7,[4,0]]];
for(const [p,m] of cases) console.log(JSON.stringify(squareFieldCheck(p,m)));
