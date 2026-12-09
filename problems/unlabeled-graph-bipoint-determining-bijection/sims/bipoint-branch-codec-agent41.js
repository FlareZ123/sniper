// Agent 41: explicit bi-point / leafless split-branch normal form.
// Standard Node.js; requires the sibling bounded branch codec.
const lib=require('../../unlabeled-graph-sibling-tuft-bijection/sims/bounded-branch-codec-agent41.js');
const {X,K,H,E,P,code,W,eq,d,fK,fH,word,unword,enumerate,valid}=lib;
const sort=xs=>[...xs].sort((a,b)=>code(a)<code(b)?-1:code(a)>code(b)?1:0);
const xx=[['x'],['x']];
const caches={AB:new Map(),AL:new Map(),FB:new Map(),FL:new Map(),DB:new Map(),DL:new Map(),DAB:new Map(),DAL:new Map()};
function memo(name,x,fn) { const key=code(x),m=caches[name]; if(m.has(key))return m.get(key);const y=fn();m.set(key,y);return y; }
function pc(p,enc) { return P(p[1],p[2].map(enc)); }
function pd(p,dec) { return P(p[1],p[2].map(dec)); }
function AB(b) {return memo('AB',b,()=>sort(b[1].map(x=>{
  if(x[0]==='X')return ['x'];
  if(x[0]==='K'||x[0]==='H')return ['a',AB(x)];
  if(x[0]==='E')return ['w',FB(x)];
  return ['p',pc(x,FB)];
})));}
function FB(b) {return memo('FB',b,()=>{
  if(b[0]==='X')return [['x']];
  if(b[0]==='K'||b[0]==='H')return [[b[0].toLowerCase(),AB(b)]];
  if(b[0]==='P')return [['p',pc(b,FB)]];
  const head=FB(b[1]);if(head.length!==1)throw Error('invalid B center');
  const tail=b[2].length===1?b[2][0]:H(b[2]);
  return [...head,...FB(tail)];
});}
function DAB(a,type) {return memo('DAB',[type,a],()=> {
  const ys=a.map(c=>{
    if(c[0]==='x')return X;
    if(c[0]==='a')return DAB(c[1],type==='K'?'H':'K');
    if(c[0]==='w')return DB(c[1]);
    return pd(c[1],DB);
  });
  return type==='K'?K(ys):H(ys);
});}
function DB(w) {return memo('DB',w,()=>{
  const h=w[0];
  if(w.length===1) {
    if(h[0]==='x')return X;
    if(h[0]==='k'||h[0]==='h')return DAB(h[1],h[0].toUpperCase());
    return pd(h[1],DB);
  }
  const center=DB([h]), tail=DB(w.slice(1));
  return E(center,tail[0]==='H'?tail[1]:[tail]);
});}
function AL(k) {return memo('AL',k,()=>sort(k[1].map(x=>{
  if(x[0]==='X')return ['x'];
  if(x[0]==='H')return eq(x,d(0))?['w',xx]:['a',AL(fH(x,0))];
  if(x[0]==='E')return ['w',FL(x)];
  return ['p',pc(x,FL)];
})));}
function FL(b) {return memo('FL',b,()=>word(b,0,0).map(t=>{
  if(t[0]==='x')return t;
  if(t[0]==='p')return ['p',pc(t[1],FL)];
  const k=fH(t[1],0);if(k[0]!=='K')throw Error('exceptional token');
  return [t[0],AL(k)];
}));}
function DAL(a) {return memo('DAL',a,()=>K(a.map(c=>{
  if(c[0]==='x')return X;
  if(c[0]==='a')return fK(DAL(c[1]),0);
  if(c[0]==='w')return DL(c[1]);
  return pd(c[1],DL);
})));}
function DL(w) {return memo('DL',w,()=>unword(w.map(t=>{
  if(t[0]==='x')return t;
  if(t[0]==='p')return ['p',pd(t[1],DL)];
  return [t[0],fK(DAL(t[1]),0)];
}),0,0));}
const BtoL=x=>DL(FB(x));
const LtoB=x=>DB(FL(x));
function ZBtoL(x) {
  const w=FB(x);
  return eq(w,xx)?['DELTA']:DL(w);
}
function ZLtoB(x) {return x[0]==='DELTA'?DB(xx):DB(FL(x));}
function multisets(pool,n,mincount=1,maxleaves=Infinity) {
  const out=[];
  function rec(start,left,xs,l) {
    if(left===0){if(xs.length>=mincount)out.push([...xs]);return;}
    for(let i=start;i<pool.length;i++) {
      const x=pool[i],w=W(x),nl=l+(x[0]==='X');
      if(w>left||nl>maxleaves)continue;
      xs.push(x);rec(i,left-w,xs,nl);xs.pop();
    }
  }
  rec(0,n,[],0);return out;
}
function enumerateB(N,primeSizes=[]) {
  const by=Array.from({length:N+1},()=>[]);by[1]=[X];
  for(let n=2;n<=N;n++) {
    const prev=by.slice(1,n).flat();
    const U=prev.filter(x=>x[0]!=='K'),Y=prev.filter(x=>x[0]!=='H');
    by[n].push(...multisets(U,n,2,1).map(K));
    by[n].push(...multisets(Y,n,2,1).map(H));
    const sets=new Map();
    for(const c of prev.filter(x=>x[0]!=='E')) {
      const left=n-W(c);
      if(!sets.has(left))sets.set(left,multisets(Y,left,1,1));
      for(const xs of sets.get(left))by[n].push(E(c,xs));
    }
    for(const q of primeSizes) {
      const found=new Map();
      function tuples(left,slots,xs) {
        if(slots===0){if(left===0){const p=P('C'+q,xs);found.set(code(p),p);}return;}
        if(left<slots)return;
        for(const x of prev)if(W(x)<=left-slots+1)tuples(left-W(x),slots-1,[...xs,x]);
      }
      tuples(n,q-1,[]);by[n].push(...found.values());
    }
    if(new Set(by[n].map(code)).size!==by[n].length)throw Error('duplicate B enum');
  }
  return by;
}
function validB(x) {
  const lc=xs=>xs.filter(y=>y[0]==='X').length;
  if(x[0]==='X')return true;
  if(x[0]==='P')return x[2].every(validB);
  if(x[0]==='K')return x[1].length>=2&&lc(x[1])<=1&&x[1].every(y=>y[0]!=='K'&&validB(y));
  if(x[0]==='H')return x[1].length>=2&&lc(x[1])<=1&&x[1].every(y=>y[0]!=='H'&&validB(y));
  if(x[0]==='E')return x[2].length>=1&&lc(x[2])<=1&&x[1][0]!=='E'&&validB(x[1])&&x[2].every(y=>y[0]!=='H'&&validB(y));
  return false;
}
function verifyBranches() {
  const result=[];
  for(const [N,primes] of [[8,[]],[7,[5,6]]]) {
    const b=enumerateB(N,primes),l=enumerate(0,0,N,primes);
    let count=0;const rows=[];
    for(let n=1;n<=N;n++) {
      const target=new Set(l[n].map(code)),seen=new Set();
      for(const x of b[n]) {
        if(!validB(x))throw Error('invalid B input');
        const y=BtoL(x),z=LtoB(y);
        if(!valid(y,0,0)||!eq(z,x)||W(y)!==W(x)||!target.has(code(y)))throw Error('branch failure '+code(x));
        seen.add(code(y));count++;
        if(x[0]==='K'||x[0]==='E') {
          const zz=ZBtoL(x),rr=ZLtoB(zz);
          if(!eq(rr,x)||(zz[0]!=='DELTA'&&zz[0]!=='K'&&zz[0]!=='E'))throw Error('Z failure');
        }
      }
      if(seen.size!==target.size)throw Error('not onto');
      rows.push({n,B:b[n].length,L:l[n].length});
    }
    result.push({N,primes,count,rows});
  }
  return result;
}
module.exports={X,K,H,E,P,code,W,eq,FB,FL,DB,DL,BtoL,LtoB,ZBtoL,ZLtoB,enumerateB,validB,verifyBranches};
if(require.main===module)console.log(JSON.stringify(verifyBranches(),null,2));
