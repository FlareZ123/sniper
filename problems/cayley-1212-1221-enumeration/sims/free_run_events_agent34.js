// Exact replay of Agent34's saturated 1221 interval-event recurrence.
// Node.js 18+; node free_run_events_agent34.js [maxK=8]. No packages.
function eventCount(k, weighted=true) {
  if(!Number.isInteger(k)||k<1||k>8)throw Error("replay implements 1 <= k <= 8");
  const q=2**k, full=q-1, top=2**(k-1);
  let id=0;
  const pair=Array.from({length:k},()=>Array(k).fill(0));
  const clear=Array(k).fill(0);
  for(let y=0;y<k;y++)for(let a=0;a<y;a++){
    const b=2**id++;pair[a][y]=b;clear[a]|=b;clear[y]|=b;
  }
  const rows=Array.from({length:q},(_,O)=>Array.from({length:k},(_,y)=>pair.reduce((s,p,a)=>s|((O>>a&1)?p[y]:0),0)));
  const memo=new Map();let calls=0;
  function dp(U,O,M,S){
    calls++;
    if(!O)return !U&&M===k-1?(weighted?[1n]:1n):(weighted?[]:0n);
    const key=(((S*q+U)*q+O)*k+M);
    if(memo.has(key))return memo.get(key);
    let v=weighted?[]:0n;
    function add(w,d=0){
      if(!weighted){v+=w;return;}
      for(let i=0;i<w.length;i++)v[i+d]=(v[i+d]||0n)+w[i];
    }
    const xb=O&-O,x=31-Math.clz32(xb);
    if((O^xb)||!U)add(dp(U,O^xb,M,S&~clear[x]));
    for(let y=0;y<x;y++){const b=1<<y;if(U&b)add(dp(U^b,O|b,M,S));}
    for(let y=x+1;y<k;y++){
      const b=1<<y;if(!((U|O)&b))continue;
      const r=rows[O][y];if(S&r)continue;
      const T=S|r;
      if(U&b)add(dp(U^b,O|b,M,T),1);
      else {
        add(dp(U,O^b,M,T&~clear[y]),1);
        if(M<k-1)add(dp(U,O,M+1,T));
      }
    }
    if(weighted)for(let i=0;i<v.length;i++)v[i]??=0n;
    memo.set(key,v);return v;
  }
  const value=dp(full^top,top,0,0);
  return {k,coefficients:weighted?value.map(String):null,total:String(weighted?value.reduce((a,b)=>a+b,0n):value),states:memo.size,calls};
}

function literalCensus(k){
  const w=[],full=(1<<k)-1,counts=[];let total=0,maxFree=0;
  function dfs(used,blocked,seen){
    if(used===full){
      total++;
      const f=Array(k).fill(-1),l=Array(k).fill(-1);
      w.forEach((a,i)=>{if(f[a]<0)f[a]=i;l[a]=i;});
      let F=0,c=0;
      w.forEach((a,i)=>{const free=!f.some((v,b)=>b<a&&v<i&&i<l[b]);if(free)F++;else if(i===f[a]||i===l[a])c++;});
      maxFree=Math.max(maxFree,F);
      if(F===3*k-2)counts[c]=(counts[c]||0n)+1n;
    }
    for(let a=0;a<k;a++){
      const bit=1<<a;if((blocked&bit)||w.at(-1)===a)continue;
      const ss=seen.slice();let bb=blocked;
      for(let i=0;i<a;i++)if(used>>i&1){if(ss[i]&bit)bb|=1<<i;ss[i]|=bit;}
      w.push(a);dfs(used|bit,bb,ss);w.pop();
    }
  }
  dfs(0,0,Array(k).fill(0));
  for(let i=0;i<counts.length;i++)counts[i]??=0n;
  return {k,packed:total,maxFree,coefficients:counts.map(String)};
}

function factorial(n){let r=1n;for(let i=2;i<=n;i++)r*=BigInt(i);return r;}

function binom(n,j){return factorial(n)/(factorial(j)*factorial(n-j));}

function replay(maxK=8){
  const result=[];
  for(let k=1;k<=maxK;k++){
    const x=eventCount(k,k<8);
    if(k<=5){
      const y=literalCensus(k);
      if(JSON.stringify(x.coefficients)!==JSON.stringify(y.coefficients)||y.maxFree!==3*k-2)throw Error("literal mismatch k="+k);
      x.literalPacked=y.packed;
    }
    if(x.coefficients){
      const low=factorial(k-1)*binom(3*k-3,k-1)/BigInt(2*k-1);
      if(BigInt(x.coefficients[0])!==low)throw Error("ternary Catalan mismatch k="+k);
      if(k>=5&&(x.coefficients.length!==2*k-5||BigInt(x.coefficients.at(-1))!==6n*factorial(k-3)))throw Error("longest-stratum mismatch k="+k);
    }
    result.push(x);
  }
  return result;
}

if (typeof module !== 'undefined') module.exports={eventCount,literalCensus,replay};
if (typeof require !== 'undefined' && require.main===module) console.log(JSON.stringify(replay(Number(process.argv[2]||8)),null,2));
