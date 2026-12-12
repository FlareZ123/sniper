// Exact exhaustive planar classification and rational projection certificates (Agent106).
// Run: node ProjectionCharge106.js
// All finite geometric counts are safe JS integers; all rational comparisons use BigInt.
function projection106(){
  const q=17,ALL=(1<<17)-1,C2=n=>n*(n-1)/2,C3=n=>n*(n-1)*(n-2)/6;
  function check(x,msg){if(!x)throw Error(msg);}
  const mod=x=>(x%17+17)%17,inv=Array(17).fill(0);
  for(let a=1;a<17;a++)for(let b=1;b<17;b++)if(a*b%17===1)inv[a]=b;
  function pc(n){let c=0;while(n){n&=n-1;c++;}return c;}
  const dirs=Array.from({length:18},(_,i)=>i===17?[0,1]:[1,i]);
  const perms=[],permkeys=new Set;
  for(let a=0;a<17;a++)for(let b=0;b<17;b++)for(let c=0;c<17;c++)for(let d=0;d<17;d++){
    if((a||b||c||d)!==1||mod(a*d-b*c)===0)continue;
    const p=dirs.map(([x,y])=>{let u=mod(a*x+b*y),v=mod(c*x+d*y);return u===0?17:mod(v*inv[u]);});
    check(new Set(p).size===18,"PGL permutation");const key=p.join(",");
    check(!permkeys.has(key),"duplicate PGL permutation");permkeys.add(key);perms.push(p);
  }
  check(perms.length===4896,"PGL size");
  function representatives(k){
    const used=new Uint8Array(1<<18),reps=[];let total=0;
    for(let m=0;m<(1<<18);m++){
      if(pc(m)!==k||used[m])continue;
      let best=1<<18;
      const sites=dirs.map((_,i)=>i).filter(i=>(m>>>i)&1);
      const orb=new Set;
      for(const p of perms){let n=0;for(const i of sites)n|=1<<p[i];orb.add(n);if((n&((1<<17)|3))===((1<<17)|3))best=Math.min(best,n);}
      check(best<(1<<18),"three-direction normalization");
      for(const n of orb){check(!used[n]&&pc(n)===k,"disjoint orbit");used[n]=1;total++;}
      reps.push(best);
    }
    check(total===(k===6?18564:43758),"complete masks");
    check(reps.length===(k===6?10:17),"orbit count");
    return reps;
  }
  const proj=Array.from({length:17},(_,d)=>Array.from({length:17},(_,x)=>Array.from({length:17},(_,y)=>mod(y-d*x))));
  function census(n,k){
    const rows=[];
    for(const mask of representatives(k)){
      const ds=Array.from({length:17},(_,i)=>i).filter(d=>(mask>>>d)&1);
      const seen=new Int32Array(17),dup=new Uint8Array(17),ys=new Int32Array(17);
      for(const d of ds)seen[d]=n===17?1:3;
      let nodes=0,leaves=0,nonlinear=0;const hist={};
      function leaf(){
        leaves++;
        const cnt=Array.from({length:18},()=>new Uint8Array(17));
        for(let x=0;x<17;x++){for(let d=0;d<17;d++)cnt[d][proj[d][x][ys[x]]]++;cnt[17][x]++;}
        if(n===18){for(let d=0;d<17;d++)cnt[d][1]++;cnt[17][0]++;}
        let B=0,R=0,T=C3(n),nine=0,other=0;
        for(const cs of cnt){let full=true;for(const a of cs){if(a===0)full=false;R=Math.max(R,a);T-=C3(a);if(a===9)nine++;else if(a>2)other++;}B+=Number(full);}
        check(B>=k,"requested full directions");
        if(R>=17)return;
        nonlinear++;
        if(n===17)check(B===8&&R===9&&T===512&&nine===2&&other===0,"17-point classification");
        else check(B===8&&(R===9||R===10),"18-point classification");
        const key=B+","+R;hist[key]=(hist[key]||0)+1;
      }
      function dfs(todo){
        nodes++;if(!todo){leaf();return;}
        let best=18,x0=-1,ys0=0;
        for(let t=todo;t;t&=t-1){
          const x=31-Math.clz32(t&-t);let avail=ALL;
          for(const d of ds)if(n===17||dup[d]){
            const s=mod(d*x),v=seen[d],rot=((v<<s)|(v>>>(17-s)))&ALL;avail&=~rot;
          }
          const size=pc(avail);
          if(!size)return;
          if(size<best){best=size;x0=x;ys0=avail;if(size===1)break;}
        }
        for(let yb=ys0;yb;yb&=yb-1){
          const y=31-Math.clz32(yb&-yb);ys[x0]=y;let dups=0;
          for(const d of ds){const b=1<<proj[d][x0][y];if(seen[d]&b){check(n===18&&!dup[d],"illegal duplicate");dup[d]=1;dups|=1<<d;}else seen[d]|=b;}
          dfs(todo^(1<<x0));
          for(const d of ds)if((dups>>>d)&1)dup[d]=0;else seen[d]^=1<<proj[d][x0][y];
        }
      }
      dfs(ALL^1);rows.push({mask,nodes,leaves,nonlinear,hist});
    }
    return {n,k,orbits:rows.length,nodes:rows.reduce((s,r)=>s+r.nodes,0),leaves:rows.reduce((s,r)=>s+r.leaves,0),nonlinear:rows.reduce((s,r)=>s+r.nonlinear,0),rows};
  }
  const a17=census(17,6),a18=census(18,8);
  const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a;};
  const lcm=(a,b)=>a/gcd(a,b)*b,bi=BigInt;
  function fmt(a,b){const g=gcd(a,b);return (a/g).toString()+"/"+(b/g).toString();}
  function certify(N,k,cn,cd,bn,bd){
    const m=N/17,h=r=>Math.floor((N-r)/(17-r));let scale=bi(cd);
    for(let r=2;r<=16;r++)scale=lcm(scale,bi(bd*h(r)));
    const c=scale/bi(cd)*bi(cn),b=scale/bi(bd)*bi(bn),lambda=Array(17).fill(0n),a=Array(17).fill(0n);
    for(let r=2;r<=16;r++){lambda[r]=scale/bi(bd*h(r))*bi(bn*Math.max(0,C2(r)-k));a[r]=c*bi(C3(r))-lambda[r];}
    let minN=c*512n+2n*lambda[9]-scale*bi(k*8),minD=scale;
    check(minN>=0n,"17 exceptional charge");
    for(let t=17;t<=16+k;t++)for(let r=2;r<=16;r++){
      let B=Math.min(18,t<=25?t-9:18,t-r+Number(r<=t-16));
      if(t===17)B=Math.min(B,5);
      if(t===18)B=Math.min(B,(r===9||r===10)?8:7);
      const w=(k+17-t)*B,s=t-r;
      const T=Math.max(C3(t)-Math.floor((r-2)*C2(t)/3),C3(t)-C3(r)-Math.min(C3(s),Math.floor((r-2)*C2(s)/3))-C2(s));
      const L1=c*bi(T)+lambda[r];
      let u0=2;
      for(let u=3;u<=r;u++)if(a[u]*bi(C2(u0))>a[u0]*bi(C2(u)))u0=u;
      const den=bi(C2(u0)),L2=(c*bi(C3(t))-a[r])*den-a[u0]*bi(C2(t)-C2(r));
      const num=(L1*den>L2?L1*den:L2)-scale*den*bi(w),d=scale*den;
      check(num>=0n,`local ${N},${t},${r}`);
      if(num*minD<minN*d){minN=num;minD=d;}
    }
    check(b>=bi(m)*scale,"b>=m");
    for(let d=0;d<=k;d++)check(scale*bi((k-d)*Math.max(0,m-Math.floor(2*d/17)))>=scale*bi(m*k)-b*bi(d),"affine minorant");
    const gap=scale*bi(m*k*5220)-b*bi(C2(N))-c*bi(C3(N));
    check(gap>0n,"strict global gap");
    return {N,k,J:2*(k-1),c:cn+"/"+cd,b:bn+"/"+bd,minMargin:fmt(minN,minD),gap:fmt(gap,scale)};
  }
  const certificates=[[187,4,1,28,11,1],[204,5,1,22,12,1],[221,6,5,98,13,1],[238,8,1,12,14,1],[255,10,2,19,136,9],[272,15,5,26,50,3]].map(r=>certify(...r));
  return {a17,a18,certificates};
}
console.log(JSON.stringify(projection106(),null,2));
