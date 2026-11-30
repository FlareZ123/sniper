// Agent 41: bounded sibling–tuft split-branch bijection.
// Standard Node.js; run: node bounded-branch-codec-agent41.js
// All arrays are treated as immutable; cached properties do not enter JSON codes.
// Prime labels are canonical rooted label types. Register their stabilizer action
// on the non-parent ports; C5 and C6 are supplied for the exhaustive census.

const X = ['X'];
const code = x => x._code || (x._code=JSON.stringify(x));
const sort = xs => [...xs].sort((a,b)=>code(a).localeCompare(code(b)));
const K = xs => ['K', sort(xs)];
const H = xs => ['H', sort(xs)];
const E = (c,xs) => ['E',c,sort(xs)];
const W = x => x._weight || (x._weight=(x[0]==='X'?1:x[0]==='E'?W(x[1])+x[2].reduce((s,y)=>s+W(y),0):(x[0]==='P'?x[2]:x[1]).reduce((s,y)=>s+W(y),0)));
const primeGroups=new Map();
function registerPrime(label,permutations) { primeGroups.set(label,permutations); }
function P(label,xs) {
  const group=primeGroups.get(label)||[xs.map((_,i)=>i)];
  let best=null,bs=null;
  for(const p of group) {
    const ys=p.map(i=>xs[i]), s=JSON.stringify(ys);
    if(bs===null||s<bs){best=ys;bs=s;}
  }
  return ['P',label,best];
}
registerPrime('C5',[[0,1,2,3],[3,2,1,0]]);
registerPrime('C6',[[0,1,2,3,4],[4,3,2,1,0]]);
const eq = (a,b)=>code(a)===code(b);
const d = s => H(Array.from({length:s+2},()=>X));
const leaves = xs => xs.filter(x=>x[0]==='X').length;
function fK(k,s) {
  const out=[];
  for (const x of k[1]) {
    if (x[0]!=='H') out.push(x);
    else if (eq(x,d(s))) out.push(...Array.from({length:s+2},()=>X));
    else {
      const y=fH(x,s);
      if(y[0]==='D') throw Error('bad exceptional H');
      out.push(y);
    }
  }
  return H(out);
}
function fH(h,s) {
  const r=leaves(h[1]), q=Math.floor(r/(s+2)), rem=r%(s+2);
  const out=[...Array.from({length:rem},()=>X),...Array.from({length:q},()=>d(s))];
  for(const x of h[1]) if(x[0]!=='X') out.push(x[0]==='K'?fK(x,s):x);
  return out.length===1 ? ['D',s] : K(out);
}
function word(x,s,t) {
  if(x[0]==='X') return [['x']];
  if(x[0]==='P') return [['p',x]];
  if(x[0]==='K') return [['k',fK(x,s)]];
  if(x[0]==='H'&&!eq(x,d(t))) return [['h',x]];
  let head, tail;
  if(x[0]==='H') {
    head=['x']; tail=Array.from({length:t+1},()=>X);
  } else {
    const c=x[1]; tail=[...x[2]];
    if(c[0]==='X') head=['x'];
    else if(c[0]==='K') head=['k',fK(c,s)];
    else if(c[0]==='P') head=['p',c];
    else if(!eq(c,d(t))) head=['h',c];
    else {head=['x'];tail.push(...Array.from({length:t+1},()=>X));}
  }
  const y=tail.length===1?tail[0]:H(tail);
  return [head,...word(y,s,t)];
}
function unword(w,s,t) {
  const head=w[0];
  if(w.length===1) {
    if(head[0]==='x') return X;
    if(head[0]==='k') {
      const x=fH(head[1],s);
      if(x[0]==='D') throw Error('illegal k token');
      return x;
    }
    return head[1];
  }
  const tail=unword(w.slice(1),s,t);
  let xs=tail[0]==='H'?[...tail[1]]:[tail];
  if(head[0]==='k') return E(fH(head[1],s),xs);
  if(head[0]==='h'||head[0]==='p') return E(head[1],xs);
  if(leaves(xs)<=t) return E(X,xs);
  let left=t+1;
  xs=xs.filter(x=>{if(x[0]==='X'&&left>0){left--;return false;}return true;});
  return xs.length?E(d(t),xs):d(t);
}
const cache = new Map();
function swapH(h,s,t) {return H(h[1].map(x=>swap(x,s,t)));}
function primitive(x,s,t) {
  if(x[0]==='K'||(x[0]==='D'&&x[1]===s)) {
    const h=x[0]==='K'?fK(x,s):d(s);
    return fH(swapH(h,s,t),t);
  }
  const e=x[0]==='E'?x:d(t);
  const mapped=word(e,s,t).map(z=>z[0]==='x'?z:z[0]==='p'?['p',swap(z[1],s,t)]:[z[0]==='k'?'h':'k',swapH(z[1],s,t)]);
  const out=unword(mapped,t,s);
  return out[0]==='H'?['D',s]:out;
}
function swap(x,s,t) {
  if(s===t||x[0]==='X') return x;
  const key=s+','+t+':'+code(x);
  if(cache.has(key)) return cache.get(key);
  let out;
  if(x[0]==='P') out=P(x[1],x[2].map(y=>swap(y,s,t)));
  else if(x[0]==='H') out=swapH(x,s,t);
  else {
    out=primitive(x,s,t);
    let steps=0;
    while(out[0]==='D') {
      if(++steps>2) throw Error('cancellation cycle');
      out=primitive(out,s,t);
    }
  }
  cache.set(key,out);return out;
}
function multisets(pool,n,mincount=1,maxleaves=Infinity) {
  const out=[];
  function rec(start,left,xs,l) {
    if(left===0) {if(xs.length>=mincount)out.push([...xs]); return;}
    for(let i=start;i<pool.length;i++) {
      const x=pool[i], w=W(x), nl=l+(x[0]==='X');
      if(w>left||nl>maxleaves)continue;
      xs.push(x);rec(i,left-w,xs,nl);xs.pop();
    }
  }
  rec(0,n,[],0);return out;
}
function enumerate(s,t,N,primeSizes=[]) {
  const by=Array.from({length:N+1},()=>[]);
  by[1]=[X];
  for(let n=2;n<=N;n++) {
    const prev=by.slice(1,n).flat();
    const U=prev.filter(x=>x[0]!=='K');
    const Y=prev.filter(x=>x[0]!=='H');
    by[n].push(...multisets(U,n,2,s+1).map(K));
    by[n].push(...multisets(Y,n,2).map(H));
    const sets=new Map();
    for(const c of prev.filter(x=>x[0]!=='E')) {
      const k=(n-W(c))+':'+(c[0]==='X'?t:'inf');
      if(!sets.has(k))sets.set(k,multisets(Y,n-W(c),1,c[0]==='X'?t:Infinity));
      for(const xs of sets.get(k))by[n].push(E(c,xs));
    }
    for(const q of primeSizes) {
      const found=new Map();
      function tuples(left,slots,xs) {
        if(slots===0){if(left===0){const p=P('C'+q,xs);found.set(code(p),p);}return;}
        if(left<slots)return;
        for(const y of prev)if(W(y)<=left-slots+1)tuples(left-W(y),slots-1,[...xs,y]);
      }
      tuples(n,q-1,[]);
      by[n].push(...found.values());
    }
    if(new Set(by[n].map(code)).size!==by[n].length)throw Error('duplicate enum');
  }
  return by;
}
function valid(x,s,t) {
  if(x[0]==='X')return true;
  if(x[0]==='P')return x[2].length>=4&&x[2].every(z=>valid(z,s,t));
  if(x[0]==='K')return x[1].length>=2&&leaves(x[1])<=s+1&&x[1].every(z=>z[0]!=='K'&&valid(z,s,t));
  if(x[0]==='H')return x[1].length>=2&&x[1].every(z=>z[0]!=='H'&&valid(z,s,t));
  if(x[0]==='E')return x[2].length>=1&&x[1][0]!=='E'&&valid(x[1],s,t)&&(x[1][0]!=='X'||leaves(x[2])<=t)&&x[2].every(z=>z[0]!=='H'&&valid(z,s,t));
  return false;
}

function verify() {
  const results=[];
  for(const [s,t,N,primes] of [[0,1,8,[]],[0,2,8,[]],[1,2,8,[]],[1,3,8,[]],[0,1,7,[5,6]],[1,2,7,[5,6]]]) {
    const a=enumerate(s,t,N,primes),b=enumerate(t,s,N,primes);
    let count=0,codecChecks=0,primeCount=0;
    const rows=[];
    const hasP=x=>x[0]==='P'||(x[0]==='X'?false:x[0]==='E'?hasP(x[1])||x[2].some(hasP):x[1].some(hasP));
    for(let n=1;n<=N;n++) {
      const target=new Set(b[n].map(code)), image=new Set();
      for(const x of a[n]) {
        if(!valid(x,s,t))throw Error('input invalid');
        const y=swap(x,s,t),z=swap(y,t,s);
        if(!valid(y,t,s)||W(y)!==W(x)||!eq(z,x))
          throw Error('swap failed '+s+','+t+' '+code(x)+' => '+code(y)+' => '+code(z));
        if(!target.has(code(y)))throw Error('not in target');
        image.add(code(y));count++;if(hasP(x))primeCount++;
        if(!eq(unword(word(x,s,t),s,t),x))throw Error('word codec failed');
        codecChecks++;
      }
      if(image.size!==target.size)throw Error('not onto');
      rows.push({n,total:a[n].length,K:a[n].filter(x=>x[0]==='K').length,
        H:a[n].filter(x=>x[0]==='H').length,E:a[n].filter(x=>x[0]==='E').length,
        P:a[n].filter(x=>x[0]==='P').length});
    }
    results.push({s,t,N,primes,count,primeCount,codecChecks,rows});
  }
  return results;
}
if (typeof module!=='undefined') {
  module.exports={X,K,H,E,P,code,W,eq,d,registerPrime,fK,fH,word,unword,swap,enumerate,valid,verify};
  if(require.main===module) console.log(JSON.stringify(verify(),null,2));
}
