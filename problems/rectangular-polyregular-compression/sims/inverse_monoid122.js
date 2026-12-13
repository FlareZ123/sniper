// Exact finite diagnostics for inverse-monoid separator tracks, Agent 122.
// Run node inverse_monoid122.js. The finite checks are not the theorem.
function diagnostics(){
  const X=[0,1,2], id=X.slice(), zero=[-1,-1,-1], a=[1,2,0], b=[1,0,2], e=[0,1,-1], A=[a,b,e], key=x=>x.join(","), mul=(x,y)=>x.map(i=>i<0?-1:y[i]), inv=x=>{let y=zero.slice();x.forEach((v,i)=>{if(v>=0)y[v]=i});return y;}, le=(x,y)=>x.every((v,i)=>v<0||v===y[i]), rank=x=>x.filter(v=>v>=0).length;
  function ck(x,msg){if(!x)throw Error(msg)}
  let M=[id], known=new Set([key(id)]);for(let i=0;i<M.length;i++)for(let g of A){let z=mul(M[i],g),k=key(z);if(!known.has(k)){known.add(k);M.push(z)}}
  ck(M.length===34,"I3 cardinality");let p=0, strict=0;
  for(let m of M){ck(known.has(key(inv(m))),"inverse");for(let f of M)if(le(f,m)){let n=inv(f);ck(key(mul(mul(m,n),m))===key(f),"m n m");ck(key(mul(mul(n,m),n))===key(n),"n m n");p++;if(key(f)!==key(m))strict++;}}
  let tuples=[[]];for(let k=1;k<=X.length;k++)for(let t of tuples.filter(t=>t.length===k-1))for(let v of X)if(!t.includes(v))tuples.push(t.concat(v));
  let byk=Array.from({length:4},(_,k)=>tuples.filter(t=>t.length===k)), colors=byk.flatMap((ts,k)=>ts.map((_,c)=>[k,c]));
  let initial=byk.map(ts=>ts.map(t=>t.slice()));
  function track(word){let state=initial.map(ts=>ts.map(t=>t.slice())), serial=byk.map(ts=>ts.map(()=>0)), states=[],ids=[];
    for(let letter of word){states.push(state.map(ts=>ts.map(t=>t.slice())));ids.push(serial.map(x=>x.slice()));if(letter<2)continue;let g=A[letter-2];
      for(let k=0;k<byk.length;k++){let next=state[k].map(t=>t.map(v=>g[v])),used=new Set(next.filter(t=>t.every(v=>v>=0)).map(key)),spare=byk[k].filter(t=>!used.has(key(t)));let j=0;
        for(let c=0;c<next.length;c++)if(next[c].some(v=>v<0)){next[c]=spare[j++].slice();serial[k][c]++}ck(j===spare.length,"color bijection");state[k]=next;}
    }return {states,ids};}
  function fMap(t,u){let f=zero.slice();t.forEach((v,j)=>f[v]=u[j]);return f;}
  function rawKernel(f,s,t){const x=key(f)+":"+s+t,y=key(inv(f))+":"+t+s,z=x<=y?x:y;let h=17;for(let ch of z)h=(31*h+ch.charCodeAt(0))%997;return h%9;}
  const idx=(f,s,t)=>key(f)+":"+s+t, coeff=new Map;
  function H(m,s,t){let z=0;for(let f of M)if(le(f,m))z=Math.max(z,rawKernel(f,s,t));return z;}
  for(let m of [...M].sort((x,y)=>rank(x)-rank(y)))for(let s of [0,1])for(let t of [0,1]){let c=rawKernel(m,s,t);for(let f of M)if(rank(f)<rank(m)&&le(f,m))c-=coeff.get(idx(f,s,t));coeff.set(idx(m,s,t),c);}
  let mobius=0,asym=0;for(let m of M)for(let s of [0,1])for(let t of [0,1]){ck(coeff.get(idx(m,s,t))===coeff.get(idx(inv(m),t,s)),"reciprocal coefficient");ck(M.filter(f=>le(f,m)).reduce((z,f)=>z+coeff.get(idx(f,s,t)),0)===rawKernel(m,s,t),"Mobius reconstruction");mobius++;if(rawKernel(m,s,t)!==rawKernel(m,t,s))asym++;}
  ck(asym>0,"order-sensitive endpoint weights");
  let comparisons=0,trackChecks=0,words=0,unions=0;
  function test(word){words++;const {states,ids}=track(word);const positions=word.map((v,i)=>v<2?i:-1).filter(i=>i>=0);let direct=0,via=0;const types=states.map((st,i)=>[word[i],st]);const typeKey=t=>JSON.stringify(t);
    for(let i of positions)for(let j of positions)if(i<j){let m=id;for(let h=i+1;h<j;h++)if(word[h]>=2)m=mul(m,A[word[h]-2]);let h=H(m,word[i],word[j]);direct+=h;let observed=new Set;let max=0;
      for(let [k,c] of colors)if(ids[i][k][c]===ids[j][k][c]){let f=fMap(states[i][k][c],states[j][k][c]);ck(le(f,m),"track restriction");observed.add(key(f));if(known.has(key(f)))max=Math.max(max,H(f,word[i],word[j]));trackChecks++;}
      for(let f of M)if(le(f,m))ck(observed.has(key(f)),"all restrictions represented");ck(max===h,"max kernel");via+=max;comparisons++;}
    ck(direct===via,"sum");
    if(positions.length<2)return;
    const groups=new Map;for(let i of positions){let k=typeKey(types[i]);if(!groups.has(k))groups.set(k,[]);groups.get(k).push(i);}
    let keys=[...groups.keys()].sort(), unionTotal=0;
    for(let u=0;u<keys.length;u++)for(let v=u;v<keys.length;v++){
      const l=groups.get(keys[u]),r=groups.get(keys[v]), [s,st]=types[l[0]], [t,tt]=types[r[0]];let families=colors.map(([k,c],ci)=>{let f=fMap(st[k][c],tt[k][c]);return {k,c,ci,h:known.has(key(f))?H(f,s,t):0};});
      for(let h=1;h<=8;h++){
        let chosen=families.filter(x=>x.h>=h), intervals=[];
        for(let {k,c,ci} of chosen){let lo=0;for(let j=1;j<=word.length;j++)if(j===word.length||ids[j][k][c]!==ids[j-1][k][c]){intervals.push({lo,hi:j-1,ci});lo=j;}}
        const keep=intervals.filter(I=>!intervals.some(J=>J.lo<=I.lo&&I.hi<=J.hi&&(J.lo<I.lo||I.hi<J.hi||J.ci<I.ci)));
        let actual=0,assigned=0;
        for(let i of l)for(let j of r){if(i===j||(u===v&&i>j))continue;let covered=intervals.some(I=>I.lo<=i&&i<=I.hi&&I.lo<=j&&j<=I.hi);actual+=+covered;let cnt=0;
          for(let I of keep)if(I.lo<=i&&i<=I.hi&&I.lo<=j&&j<=I.hi){let shared=false;
            for(let B of chosen)if(B.ci<I.ci){const tag=p=>{let J=keep.find(J=>J.ci===B.ci&&J.lo<=p&&p<=J.hi);if(!J)return 0;ck(J.lo<I.lo||J.hi>I.hi,"incomparable");return J.lo<I.lo?1:2;};let ti=tag(i),tj=tag(j);if(ti!==0&&ti===tj)shared=true;}if(!shared)cnt++;}
          ck(cnt===+covered,"interval union disjoint ownership");assigned+=cnt;unions++;}
        ck(actual===assigned,"union");unionTotal+=assigned;
      }
    }ck(unionTotal===direct,"threshold synthesis");
  }
  let seed=122;const rand=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;};
  for(let len=0;len<=5;len++){let total=5**len;for(let j=0;j<total;j++){let w=[],z=j;for(let k=0;k<len;k++){w.push(z%5);z=Math.floor(z/5)}test(w)}}
  for(let i=0;i<200;i++)test(Array.from({length:6+rand(12)},()=>rand(5)));
  ck(rank(mul(mul(e,a),e))===1&&rank(mul(mul(e,e),a))===2,"non-Parikh");
  return {monoid:M.length,restrictionPairs:p,strictRestrictionPairs:strict,colors:colors.length,words,pairComparisons:comparisons,trackChecks,unionOwnershipChecks:unions,mobiusChecks:mobius,asymmetricEndpointEntries:asym,seed:122};
}
console.log(JSON.stringify(diagnostics(),null,2));
