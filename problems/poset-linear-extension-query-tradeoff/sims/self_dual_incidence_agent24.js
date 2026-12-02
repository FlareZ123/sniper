"use strict";
function selfDualReplay(){
  function enumerate(s){
    const m=1<<s,full=m-1,all=(1n<<BigInt(m))-1n;
    const bit=Array.from({length:m},(_,a)=>1n<<BigInt(a));
    const pc=a=>{let n=0;while(a){a&=a-1;n++;}return n;};
    const up=bit.map((_,a)=>bit.reduce((z,b,j)=>z|((j&a)===a?b:0n),0n));
    const down=bit.map((_,a)=>bit.reduce((z,b,j)=>z|((j&a)===j?b:0n),0n));
    const seq=Array.from({length:m},(_,i)=>i).sort((a,b)=>pc(a)-pc(b)||a-b);
    const out=[];
    function go(W,L){
      if((W|L)===all){out.push(W);return;}
      const a=seq.find(a=>!((W|L)&bit[a]));
      for(const b of [a,full^a]){
        if(!(up[b]&L)&&!(down[full^b]&W))go(W|up[b],L|down[full^b]);
      }
    }
    go(bit[full],bit[0]);
    if(new Set(out).size!==out.length)throw Error("duplicate functions");
    let monotonicityChecks=0,dualityChecks=0;
    const fs=out.map(f=>{
      const t=bit.map(b=>Number(Boolean(f&b)));
      const e=[];
      for(let a=0;a<m;a++){
        if(t[a]+t[full^a]!==1)throw Error("not self-dual");
        dualityChecks++;
        for(let i=0;i<s;i++)if(!(a&(1<<i))){
          if(t[a]>t[a|(1<<i)])throw Error("not monotone");
          monotonicityChecks++;
        }
      }
      for(let i=0;i<s;i++)if(t.some((x,a)=>x!==t[a^(1<<i)]))e.push(i);
      return {t,e};
    });
    const essentialCounts=Array(s+1).fill(0);
    for(const f of fs)essentialCounts[f.e.length]++;
    // Construct all functions on s coordinates simultaneously (all budgets follow by restriction).
    // For each coordinate, lexicographically order the truth tables with reversed signs off each coalition.
    const ranks=Array.from({length:s},(_,i)=>{
      const order=Array.from({length:fs.length},(_,j)=>j);
      order.sort((u,v)=>{
        for(let a=0;a<m;a++)if(fs[u].t[a]!==fs[v].t[a])
          return ((a&(1<<i))?1:-1)*(fs[u].t[a]-fs[v].t[a]);
        return 0;
      });
      const rank=new Int32Array(fs.length);order.forEach((v,j)=>rank[v]=j);return rank;
    });
    let pairChecks=0;
    for(let u=0;u<fs.length;u++)for(let v=u+1;v<fs.length;v++){
      let D=0;
      for(let i=0;i<s;i++)if(ranks[i][v]<ranks[i][u])D|=1<<i;
      if(fs[u].t[D]!==1||fs[v].t[full^D]!==1)throw Error("winning coalition violation");
      pairChecks++;
    }
    return {s,total:fs.length,essentialCounts,monotonicityChecks,dualityChecks,pairChecks};
  }
  const results=[];
  for(let s=1;s<=6;s++)results.push(enumerate(s));
  const choose=(n,k)=>{let b=1;for(let i=1;i<=k;i++)b=b*(n-i+1)/i;return b;};
  for(const z of results)for(let k=1;k<=z.s;k++)
    if(z.essentialCounts[k]!==choose(z.s,k)*results[k-1].essentialCounts[k])throw Error("bad support count");
  return {status:"PASS",results,orderedCoalitionChecks:2*results.reduce((a,b)=>a+b.pairChecks,0)};
}
console.log(JSON.stringify(selfDualReplay(),null,2));
