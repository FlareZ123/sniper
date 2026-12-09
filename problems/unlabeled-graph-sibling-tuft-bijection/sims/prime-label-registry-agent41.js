// Agent 41: arbitrary finite prime labels and their rooted/unrooted quotients.
// Exhaustive finite canonicalization is intended for small or moderate prime bags.
// No vertex-transitivity assumption is made.
const {registerPrime}=require('./bounded-branch-codec-agent41.js');
const full=new Map(),rooted=new Map(),fingerprints=new Map(),canonCache=new Map();
function normalize(a) {
  const n=a.length;if(!n||a.some(r=>r.length!==n))throw Error('square nonempty adjacency required');
  const b=a.map(r=>r.map(Boolean));
  for(let i=0;i<n;i++)for(let j=0;j<n;j++)
    if((i===j&&b[i][j])||b[i][j]!==b[j][i])throw Error('simple undirected adjacency required');
  const seen=new Set([0]),q=[0];
  for(let k=0;k<q.length;k++)for(let j=0;j<n;j++)if(b[q[k]][j]&&!seen.has(j)){seen.add(j);q.push(j);}
  if(seen.size!==n)throw Error('connected graph required');
  return b;
}
function* orders(a,targetDegrees=null) {
  const ds=a.map(r=>r.filter(Boolean).length),target=targetDegrees||[...ds].sort((x,y)=>x-y);
  const used=Array(a.length).fill(false),p=[];
  function* rec(i) {
    if(i===a.length){yield [...p];return;}
    for(let v=0;v<a.length;v++)if(!used[v]&&ds[v]===target[i]) {
      used[v]=true;p.push(v);yield* rec(i+1);p.pop();used[v]=false;
    }
  }
  yield* rec(0);
}
function bits(a,p) {
  let s='';for(let i=0;i<p.length;i++)for(let j=i+1;j<p.length;j++)s+=a[p[i]][p[j]]?'1':'0';
  return s;
}
function canonical(a) {
  const key=JSON.stringify(a);if(canonCache.has(key))return canonCache.get(key);
  let best=null,order=null;
  for(const p of orders(a)){const s=bits(a,p);if(best===null||s<best){best=s;order=p;}}
  const r={key:a.length+':'+best,bits:best,order};canonCache.set(key,r);return r;
}
function automorphisms(a) {
  const ds=a.map(r=>r.filter(Boolean).length),out=[];
  for(const p of orders(a,ds)) {
    let ok=true;
    for(let i=0;i<a.length&&ok;i++)for(let j=i+1;j<a.length;j++)if(a[i][j]!==a[p[i]][p[j]]){ok=false;break;}
    if(ok)out.push(p);
  }
  return out;
}
function findSplit(a) {
  const n=a.length;if(n<4)return null;
  const end=1n<<BigInt(n-1);
  for(let mask=0n;mask<end;mask++) {
    const A=[0],B=[];
    for(let i=1;i<n;i++)((mask&(1n<<BigInt(i-1)))?A:B).push(i);
    if(A.length<2||B.length<2)continue;
    let row=null,activeA=[],activeB=null,ok=true;
    for(const v of A) {
      const ns=B.filter(w=>a[v][w]);if(!ns.length)continue;
      const key=ns.join(',');
      if(row===null){row=key;activeB=ns;}else if(row!==key){ok=false;break;}
      activeA.push(v);
    }
    if(ok&&row!==null)return {A,B,activeA,activeB};
  }
  return null;
}
function install(label,a,canonicalOrder) {
  const autos=automorphisms(a),n=a.length,info={label,adj:a,automorphisms:autos,canonicalOrder,rootedByPort:[]};
  const unseen=new Set(Array.from({length:n},(_,i)=>i));
  while(unseen.size) {
    const r=Math.min(...unseen),orbit=[...new Set(autos.map(p=>p[r]))],other=Array.from({length:n},(_,i)=>i).filter(i=>i!==r);
    const rootLabel=(label==='C5'||label==='C6')?label:label+'@'+r;
    const record={label:rootLabel,fullLabel:label,parent:r,order:other};
    rooted.set(rootLabel,record);
    registerPrime(rootLabel,autos.filter(p=>p[r]===r).map(p=>other.map(v=>other.indexOf(p[v]))));
    for(const v of orbit) {
      const transport=autos.find(p=>p[r]===v);
      info.rootedByPort[v]={...record,transport};
      unseen.delete(v);
    }
  }
  full.set(label,info);fingerprints.set(canonical(a).key,label);
  return info;
}
function registerPrimeAdjacency(input) {
  const a=normalize(input),c=canonical(a),known=fingerprints.get(c.key);
  let info;
  if(known)info=full.get(known);
  else {
    if(a.length<5||findSplit(a)!==null)throw Error('label is not a nondegenerate prime graph');
    const ca=c.order.map(i=>c.order.map(j=>a[i][j]));
    const label='P'+a.length+':'+c.bits;
    info=install(label,ca,Array.from({length:a.length},(_,i)=>i));
  }
  const inv=[];info.canonicalOrder.forEach((old,i)=>inv[old]=i);
  return {label:info.label,order:Array.from({length:a.length},(_,i)=>c.order[inv[i]])};
}
function primeLabel(label) {const x=full.get(label);if(!x)throw Error('unregistered prime label '+label);return x;}
function rootedPrimeLabel(label) {const x=rooted.get(label);if(!x)throw Error('unregistered rooted prime label '+label);return x;}
function rootAt(label,port) {return primeLabel(label).rootedByPort[port];}
for(const n of [5,6]) {
  const a=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>(i-j+n)%n===1||(j-i+n)%n===1));
  install('C'+n,a,canonical(a).order);
}
module.exports={normalize,canonical,automorphisms,findSplit,registerPrimeAdjacency,primeLabel,rootedPrimeLabel,rootAt};
