// Agent 41: executable split-tree unrooting and sibling/tuft involution.
// Arbitrary finite prime labels are handled by the registry; C5/C6 APIs remain available.
const {X,K,H,E,P,code,W,eq,swap,enumerate}=require('./bounded-branch-codec-agent41.js');
const {registerPrimeAdjacency,primeLabel,rootedPrimeLabel,rootAt}=require('./prime-label-registry-agent41.js');
const sort=xs=>[...xs].sort((a,b)=>code(a).localeCompare(code(b)));

const cmp=(a,b)=>code(a)<code(b)?-1:code(a)>code(b)?1:0;
function NP(label,ports) {
  const info=primeLabel(label);if(ports.length!==info.adj.length)throw Error('wrong prime port count');
  let best=null;
  for(const p of info.automorphisms) {
    const n=['NP',label,p.map(i=>ports[i])];if(best===null||cmp(n,best)<0)best=n;
  }
  return best;
}
function treeBuilder() {
  const ns=[];
  const add=(type,props={})=>{const id=ns.length;ns.push({type,adj:[],...props});return id;};
  const link=(a,b)=>{ns[a].adj.push(b);ns[b].adj.push(a);};
  function branch(x,parent=null) {
    const type=x[0]==='H'||x[0]==='E'?'S':x[0],v=add(type);
    if(parent!==null)link(v,parent);
    if(x[0]==='X')return v;
    if(x[0]==='K')for(const y of x[1])branch(y,v);
    if(x[0]==='H') {ns[v].center=parent;for(const y of x[1])branch(y,v);}
    if(x[0]==='E') {ns[v].center=branch(x[1],v);for(const y of x[2])branch(y,v);}
    if(x[0]==='P') {
      const ri=rootedPrimeLabel(x[1]);ns[v].label=ri.fullLabel;ns[v].parentPort=ri.parent;
      ns[v].ports=Array(ri.order.length+1);ns[v].ports[ri.parent]=parent;
      ri.order.forEach((port,i)=>{ns[v].ports[port]=branch(x[2][i],v);});
    }
    return v;
  }
  return {ns,add,branch,link};
}
function treeFromN(n) {
  const b=treeBuilder();let root;
  if(n[0]==='NK') {root=b.add('K');for(const x of n[1])b.branch(x,root);}
  else if(n[0]==='NS') {root=b.add('S');b.ns[root].center=b.branch(n[1],root);for(const x of n[2])b.branch(x,root);}
  else if(n[0]==='NP') {root=b.add('P',{label:n[1]});b.ns[root].ports=n[2].map(x=>b.branch(x,root));}
  else throw Error('unknown N');
  return {ns:b.ns,root};
}
function treeFromPair(a,b) {
  const t=treeBuilder(),u=t.branch(a),v=t.branch(b,u);
  if(a[0]==='H')t.ns[u].center=v;
  if(a[0]==='P')t.ns[u].ports[t.ns[u].parentPort]=v;
  return {ns:t.ns,edge:[u,v]};
}
function branchAt(t,v,parent) {
  const u=t.ns[v];
  if(u.type==='X')return X;
  const other=u.adj.filter(w=>w!==parent);
  if(u.type==='K')return K(other.map(w=>branchAt(t,w,v)));
  if(u.type==='S') {
    if(u.center===parent)return H(other.map(w=>branchAt(t,w,v)));
    return E(branchAt(t,u.center,v),other.filter(w=>w!==u.center).map(w=>branchAt(t,w,v)));
  }
  if(u.type==='P') {
    const j=u.ports.indexOf(parent);
    if(j<0)throw Error('missing prime parent');
    const ri=rootAt(u.label,j);
    return P(ri.label,ri.order.map(port=>branchAt(t,u.ports[ri.transport[port]],v)));
  }
  throw Error('unknown bag');
}
function nodeAt(t,v) {
  const u=t.ns[v];
  if(u.type==='K')return ['NK',sort(u.adj.map(w=>branchAt(t,w,v)))];
  if(u.type==='S')return ['NS',branchAt(t,u.center,v),sort(u.adj.filter(w=>w!==u.center).map(w=>branchAt(t,w,v)))];
  if(u.type==='P')return NP(u.label,u.ports.map(w=>branchAt(t,w,v)));
  throw Error('not an internal node');
}
function graphCanon(t) {
  let best=null;
  for(let v=0;v<t.ns.length;v++)if(t.ns[v].type!=='X') {
    const n=nodeAt(t,v);if(best===null||cmp(n,best)<0)best=n;
  }
  return ['G',best];
}
function centers(t) {
  let alive=new Set(t.ns.map((u,i)=>u.type!=='X'?i:-1).filter(i=>i>=0));
  while(alive.size>2) {
    const gone=[...alive].filter(v=>t.ns[v].adj.filter(w=>alive.has(w)).length<=1);
    if(!gone.length)throw Error('not a tree');
    for(const v of gone)alive.delete(v);
  }
  return [...alive];
}
function distances(t,seeds) {
  const dist=new Map(seeds.map(v=>[v,0])),parent=new Map(),queue=[...seeds];
  for(let k=0;k<queue.length;k++)for(const w of t.ns[queue[k]].adj)
    if(t.ns[w].type!=='X'&&!dist.has(w)) {dist.set(w,dist.get(queue[k])+1);parent.set(w,queue[k]);queue.push(w);}
  return {dist,parent};
}
function Cpair(a,b) {
  if(eq(a,b))throw Error('C pair equal');
  return cmp(a,b)<0?['C',a,b]:['C',b,a];
}
function gamma(x) {
  const t=x[0]==='G'?treeFromN(x[1]):treeFromPair(x[1],x[2]),cs=centers(t);let v;
  if(x[0]==='G') {
    if(cs.length===1)v=cs[0];
    else {const [a,b]=cs;v=cmp(branchAt(t,a,b),branchAt(t,b,a))<=0?a:b;}
  } else {
    const [a,b]=t.edge,dd=distances(t,cs).dist;
    if(cs.length===2&&cs.includes(a)&&cs.includes(b))v=cmp(branchAt(t,a,b),branchAt(t,b,a))>0?a:b;
    else v=dd.get(a)>dd.get(b)?a:b;
  }
  return nodeAt(t,v);
}
function gammaInv(n) {
  const t=treeFromN(n),cs=centers(t),r=t.root;
  if(cs.length===1&&r===cs[0])return graphCanon(t);
  if(cs.length===2&&cs.includes(r)) {
    const other=cs.find(v=>v!==r);
    if(cmp(branchAt(t,r,other),branchAt(t,other,r))<=0)return graphCanon(t);
    return Cpair(branchAt(t,r,other),branchAt(t,other,r));
  }
  const p=distances(t,cs).parent.get(r);
  if(p===undefined)throw Error('missing centerward edge');
  return Cpair(branchAt(t,r,p),branchAt(t,p,r));
}

function nu(j) {
  const kind=j[1],a=j[2],b=j[3];
  if(kind==='V')return ['Q','FF',a,b];
  const at=a[0],bt=b[0],get=t=>at===t?a:b;
  if(at===bt) {
    if(at==='X')return ['Q','XX'];
    const xs=cmp(a,b)<=0?[a,b]:[b,a];if(kind==='C')xs.reverse();
    return ['Q',at==='P'?'PF':'FF',...xs];
  }
  const types=[at,bt].sort().join('');
  if(kind==='M') {
    if(types==='HX')return ['Q','FF',get('X'),get('H')];
    if(types==='EX')return ['Q','FF',get('E'),get('X')];
    if(types==='EH')return ['Q','FF',get('E'),get('H')];
    if(types==='HP')return ['Q','FF',get('P'),get('H')];
    if(types==='EP')return ['Q','FF',get('E'),get('P')];
    if(types==='PX')return ['Q','PF',get('P'),get('X')];
  } else {
    if(types==='HK')return ['Q','FF',get('K'),get('H')];
    if(types==='EK')return ['Q','FF',get('E'),get('K')];
    if(types==='KP')return ['Q','PF',get('P'),get('K')];
    if(types==='HP')return ['Q','PF',get('P'),get('H')];
    if(types==='EP')return ['Q','PF',get('P'),get('E')];
  }
  throw Error('nu missing case '+code(j));
}
function nuInv(q) {
  if(q[1]==='XX')return ['J','M',X,X];
  const a=q[2],b=q[3],at=a[0],bt=b[0];
  if(q[1]==='PF') {
    if(bt==='X')return ['J','M',a,b];
    if(bt==='P')return ['J',cmp(a,b)<=0?'M':'C',a,b];
    return ['J','C',a,b];
  }
  if('XKHP'.includes(at)&&'XKEP'.includes(bt))return ['J','V',a,b];
  if(at===bt)return ['J',cmp(a,b)<=0?'M':'C',a,b];
  if((at==='K'&&bt==='H')||(at==='E'&&bt==='K'))return ['J','C',a,b];
  return ['J','M',a,b];
}
function nToR(n) {
  if(n[0]==='NK')return ['R','Z',K(n[1])];
  if(n[0]==='NS')return ['R','Z',E(n[1],n[2])];
  return ['R','P',n];
}
function eta(x,s,t) {
  if(x[0]==='G')return nToR(gamma(x));
  const j=nuInv(x),a=j[2],b=j[3];
  if(j[1]==='C')return nToR(gamma(Cpair(a,b)));
  if(j[1]==='M')return a[0]==='X'&&b[0]==='X'&&s===0?['R','DS']:['R','Z',K([a,b])];
  return a[0]==='X'&&b[0]==='X'&&t===0?['R','DT']:['R','Z',E(a,[b])];
}
function etaInv(r,s,t) {
  if(r[1]==='DS')return nu(['J','M',X,X]);
  if(r[1]==='DT')return nu(['J','V',X,X]);
  let n;
  if(r[1]==='P')n=r[2];
  else {
    const z=r[2];
    if(z[0]==='K') {
      if(z[1].length===2)return nu(['J','M',...z[1]]);
      n=['NK',z[1]];
    } else {
      if(z[2].length===1)return nu(['J','V',z[1],z[2][0]]);
      n=['NS',z[1],z[2]];
    }
  }
  const x=gammaInv(n);
  return x[0]==='G'?x:nu(['J','C',x[1],x[2]]);
}
function mapR(r,s,t) {
  if(r[1]==='DS')return ['R','DT'];
  if(r[1]==='DT')return ['R','DS'];
  if(r[1]==='Z')return ['R','Z',swap(r[2],s,t)];
  const n=r[2];return ['R','P',NP(n[1],n[2].map(x=>swap(x,s,t)))];
}
function mapQ(q,s,t) {return q[1]==='XX'?q:['Q',q[1],swap(q[2],s,t),swap(q[3],s,t)];}
const betaCache=new Map(), exactCache=new Map();
const metrics={boundedCalls:0,maxBoundedSteps:0,exactCalls:0,maxExactSteps:0};
function beta(g,s,t) {
  if(typeof g[1]==='number'||s===t)return g;
  const key=s+','+t+':'+code(g);if(betaCache.has(key))return betaCache.get(key);
  let x=g,steps=0;
  while(true) {
    x=etaInv(mapR(eta(x,s,t),s,t),t,s);steps++;
    if(x[0]==='G')break;
    x=mapQ(x,t,s);
  }
  metrics.boundedCalls++;metrics.maxBoundedSteps=Math.max(metrics.maxBoundedSteps,steps);
  betaCache.set(key,x);return x;
}
function splitStats(g) {
  if(typeof g[1]==='number')return g[1]===1?[0,0]:[1,1];
  const t=treeFromN(g[1]);let s=0,u=0;
  for(const v of t.ns) {
    if(v.type==='K')s=Math.max(s,v.adj.filter(w=>t.ns[w].type==='X').length-1);
    if(v.type==='S'&&t.ns[v.center].type==='X')u=Math.max(u,v.adj.filter(w=>w!==v.center&&t.ns[w].type==='X').length);
  }
  return [s,u];
}
function exact(g) {
  if(typeof g[1]==='number')return g;
  const key=code(g);if(exactCache.has(key))return exactCache.get(key);
  const [s,t]=splitStats(g);if(s===t)return g;
  let x=g,steps=0;
  while(true) {
    x=beta(x,s,t);steps++;
    const [a,b]=splitStats(x);if(a===t&&b===s)break;
    if(a+b>=s+t)throw Error('exact induction did not decrease');
    x=exact(x);
  }
  metrics.exactCalls++;metrics.maxExactSteps=Math.max(metrics.maxExactSteps,steps);
  exactCache.set(key,x);return x;
}

function accessibility(g) {
  if(typeof g[1]==='number')return g[1]===1?[[false]]:[[false,true],[true,false]];
  const t=treeFromN(g[1]),ls=t.ns.map((u,i)=>u.type==='X'?i:-1).filter(i=>i>=0);
  const matrix=ls.map(()=>ls.map(()=>false));
  function adjacent(u,a,b) {
    if(u.type==='K')return true;
    if(u.type==='S')return u.center===a||u.center===b;
    const i=u.ports.indexOf(a),j=u.ports.indexOf(b);
    return primeLabel(u.label).adj[i][j];
  }
  for(let i=0;i<ls.length;i++) {
    const parent=new Map([[ls[i],null]]),queue=[ls[i]];
    for(let k=0;k<queue.length;k++)for(const w of t.ns[queue[k]].adj)
      if(!parent.has(w)){parent.set(w,queue[k]);queue.push(w);}
    for(let j=i+1;j<ls.length;j++) {
      const path=[ls[j]];let v=ls[j];
      while(v!==ls[i]){v=parent.get(v);path.push(v);}
      let ok=true;
      for(let k=1;k+1<path.length;k++)if(!adjacent(t.ns[path[k]],path[k-1],path[k+1])){ok=false;break;}
      matrix[i][j]=matrix[j][i]=ok;
    }
  }
  return matrix;
}
function graphStats(g) {
  const a=accessibility(g),n=a.length,degrees=a.map(row=>row.filter(Boolean).length),closed=new Map();
  for(let i=0;i<n;i++) {
    const key=a[i].map((x,j)=>x||i===j?'1':'0').join('');
    closed.set(key,(closed.get(key)||0)+1);
  }
  return [Math.max(...closed.values())-1,Math.max(...a.map(row=>row.filter((x,j)=>x&&degrees[j]===1).length))];
}
function enumerateGraphs(s,t,N,primeSizes=[]) {
  const branches=enumerate(s,t,N,primeSizes),by=Array.from({length:N+1},()=>[]);
  if(N>=1)by[1]=[['G',1]];
  if(N>=2&&s>=1&&t>=1)by[2]=[['G',2]];
  for(let n=3;n<=N;n++) {
    const found=new Map(),put=n0=>{const g=graphCanon(treeFromN(n0));found.set(code(g),g);};
    for(const x of branches[n]) {
      if(x[0]==='K'&&x[1].length>=3)put(['NK',x[1]]);
      if(x[0]==='E'&&x[2].length>=2)put(['NS',x[1],x[2]]);
    }
    const prev=branches.slice(1,n).flat();
    for(const q of primeSizes) {
      function tuples(left,slots,xs) {
        if(slots===0){if(left===0)put(NP('C'+q,xs));return;}
        if(left<slots)return;
        for(const x of prev)if(W(x)<=left-slots+1)tuples(left-W(x),slots-1,[...xs,x]);
      }
      tuples(n,q,[]);
    }
    by[n]=[...found.values()];
  }
  return by;
}

module.exports={registerPrimeAdjacency,primeLabel,rootedPrimeLabel,rootAt,NP,treeFromN,treeFromPair,branchAt,nodeAt,graphCanon,centers,distances,Cpair,gamma,gammaInv,nu,nuInv,nToR,eta,etaInv,mapR,mapQ,beta,exact,splitStats,accessibility,graphStats,enumerateGraphs,metrics};
