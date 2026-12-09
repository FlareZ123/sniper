// Agent68 independent diagnostics for cyclic doubling and second-largest spectrum.
// Run node cyclic_second_fibre_agent68.js. No external dependencies.
function arithmeticCheck(limit=10000){
  const spf=new Int32Array(limit+1),phi=new Int32Array(limit+1),om=new Int32Array(limit+1);
  phi[1]=1;
  for(let n=2;n<=limit;n++){if(!spf[n])for(let k=n;k<=limit;k+=n)if(!spf[k])spf[k]=n;let p=spf[n],m=n/p;om[n]=om[m]+1;phi[n]=phi[m]*(m%p===0?p:p-1)}
  const vals=Array.from({length:limit+1},()=>new Set());
  vals[1].add(1);
  for(let d=2;d<=limit;d++)for(let n=d;n<=limit;n+=d)for(let j=0;j<=om[n/d];j++)vals[n].add(phi[d]*2**j);
  let cases=0,above=0;
  for(let n=2;n<=limit;n++){
    let m=n,a=0;while(m%2===0){m/=2;a++}
    for(let j=0;j<=om[n]-(m===1?1:0);j++)vals[n].add(2**j);
    const v=[...vals[n]].sort((a,b)=>a-b),M=m===1?2**(a-1):2**a*phi[m];
    if(v.at(-1)!==M)throw Error(`max ${n}`);
    if(n===2){if(v.length!==1)throw Error("n=2");continue}
    const p=spf[n];let S;
    if(m%9===0)S=2*M/3;
    else if(a>0||m%3===0)S=M/2;
    else S=2*M/(n%(p*p)===0?p:p-1);
    if(v.at(-2)!==S)throw Error(`second ${n} ${v.at(-2)} ${S}`);
    const high=v.filter(x=>2*x>M&&x!==M);
    if(high.length!==(m%9===0?1:0)||(high.length&&high[0]!==2*M/3))throw Error(`gap ${n}`);
    if(high.length)above++;
    cases++;
  }
  return {limit,cases,aboveHalfNonmax:above}
}

function cyclicCheck(){
  const cfgs=[[2,3,0x43],[2,4,0x11b],[3,3,0x211],[2,5,0x409]];
  const out=[];
  const gcd=(a,b)=>b?gcd(b,a%b):a;
  for(const [m,b,poly] of cfgs){
    const n=m*b,N=1<<n,full=N-1;
    const mul=(x,y)=>{let r=0;while(y){if(y&1)r^=x;y>>=1;x<<=1;if(x&N)x^=poly}return r};
    const pow=(x,e)=>{let r=1;while(e){if(e&1)r=mul(r,x);x=mul(x,x);e>>=1}return r};
    for(let x=1;x<N;x++)if(pow(x,N-1)!==1)throw Error("field");
    const E=Array.from({length:N},(_,i)=>i).filter(x=>pow(x,1<<m)===x);
    if(E.length!==1<<m)throw Error("subfield");
    const pop=new Uint8Array(N);
    for(let x=1;x<N;x++)pop[x]=pop[x>>1]+(x&1);
    const masks=Array.from({length:N},(_,i)=>i).filter(x=>(x&1)&&pop[x]>=2&&pop[x]<=n-2);
    const verts=Array.from({length:N},(_,x)=>Array.from({length:n},(_,i)=>i).filter(i=>(x>>i)&1));
    const hs=Array.from({length:m},(_,r)=>Array.from({length:b},(_,i)=>1<<(r+i*m)).reduce((x,y)=>x|y));
    const cross=(x,y)=>(x&y)&&(x&(full^y))&&((full^x)&y)&&((full^x)&(full^y));
    let maps=0,cutTests=0;
    const check=(h,a,s)=>{
      const coeff=Array.from({length:n},(_,i)=>h[i%m]^(i===s*m?a:0));
      const A=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>pow(coeff[(j-i+n)%n],1<<i)));
      const rank1=(rows,cols)=>{
        let pi=-1,pj=-1;
        outer:for(const i of rows)for(const j of cols)if(A[i][j]){pi=i;pj=j;break outer}
        if(pi<0)return false;
        for(const i of rows)for(const j of cols)if(mul(A[pi][pj],A[i][j])!==mul(A[i][pj],A[pi][j]))return false;
        return true;
      };
      const cuts=[];
      for(const x of masks){const y=full^x;if(rank1(verts[x],verts[y])&&rank1(verts[y],verts[x]))cuts.push(x)}
      for(const H of hs){
        if(!cuts.includes(H&1?H:full^H))throw Error("H not cut");
        if(cuts.some(x=>cross(x,H)))throw Error(`cross ${m},${b},${h},${a},${s}`);
      }
      for(const x of cuts)if(Math.min(pop[x],pop[full^x])<b)throw Error(`smaller cut ${m},${b},${h},${a},${s}`);
      maps++;cutTests+=masks.length;
    };
    for(let t=0;t<E.length**m;t++){
      let k=t,h=[];for(let i=0;i<m;i++){h.push(E[k%E.length]);k=Math.floor(k/E.length)}
      let g=m;for(let i=1;i<m;i++)if(h[i])g=gcd(g,i);
      if(g!==1)continue;
      for(const a of E.slice(1))for(let s=1;s<b;s++)if(gcd(s,b)===1)check(h,a,s)
    }
    out.push({m,b,maps,cutTests})
  }
  return out;
}
console.log(JSON.stringify({arithmetic:arithmeticCheck(),cyclic:cyclicCheck()},null,2));
