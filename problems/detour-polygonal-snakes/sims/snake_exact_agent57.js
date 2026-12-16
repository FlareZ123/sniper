function snakeExact(k,t,mode="structural",checkPairRule=false){
  if(!Number.isInteger(k)||k<3||!Number.isInteger(t)||t<1)throw Error("bad parameters");
  const p=k-1,n=p*t+1,V=Array.from({length:n},(_,i)=>i),B=V.map(i=>1n<<BigInt(i)),F=(1n<<BigInt(n))-1n,I=new Map(B.map((b,i)=>[b,i]));
  function each(m,fn){while(m){const b=m&-m;m-=b;fn(I.get(b),b)}}
  const bits=m=>{const a=[];each(m,i=>a.push(i));return a};
  const pop=m=>{let s=0;while(m){m&=m-1n;s++}return s};
  const dcyc=(a,b)=>a===b?0:k-Math.min(Math.abs(a-b),k-Math.abs(a-b));
  const D=V.map(()=>Array(n).fill(0));
  for(let u=0;u<n;u++)for(let v=u+1;v<n;v++){
    const i=Math.floor(u/p),j=Math.floor((v-1)/p);
    const d=i===j?dcyc(u-i*p,v-i*p):dcyc(u-i*p,p)+(j-i-1)*p+dcyc(0,v-j*p);
    D[u][v]=D[v][u]=d;
  }
  const W=V.map(()=>Array(n).fill(0n));
  for(let u=0;u<n;u++)for(let v=u+1;v<n;v++){
    let m=0n;for(let w=0;w<n;w++)if(D[w][u]===D[w][v])m|=B[w];W[u][v]=W[v][u]=m;
  }
  const share=(u,v)=>{if(u>v)[u,v]=[v,u];return Math.floor(u/p)===Math.floor((v-1)/p)};
  const lam=v=>{const j=v%p,i=(v-j)/p;return i*p+(j? p-dcyc(j,p):0)};
  const rho=v=>{const j=v%p,i=(v-j)/p;return i*p+(j?dcyc(0,j):0)};
  if(checkPairRule){
    const bySum=new Map();
    for(const v of V){const s=lam(v)+rho(v);bySum.set(s,(bySum.get(s)||0n)|B[v])}
    for(let u=0;u<n;u++)for(let v=u+1;v<n;v++)if(!share(u,v)){
      const m=bySum.get(lam(u)+rho(v))||0n;
      if(W[u][v]!==m)throw Error(`pair formula ${k},${t},${u},${v}`);
    }
  }
  function close(S,newMask){
    let A=S|newMask,pending=newMask&~S;
    while(pending){
      const b=pending&-pending;pending-=b;const i=I.get(b);
      let force=0n;each(A^b,j=>{force|=W[i][j]});
      const add=force&~A;A|=add;pending|=add;if(A===F)return A;
    }
    return A;
  }
  const bad=V.map(()=>0n);
  for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(close(B[i],B[j])===F){bad[i]|=B[j];bad[j]|=B[i]}
  function maximal(S){
    let forbidden=0n;each(S,i=>{forbidden|=bad[i]});
    let R=F&~(S|forbidden);
    while(R){const b=R&-R;R-=b;if(close(S,b)!==F)return false}return true;
  }
  let count=0,min=n,max=0,minS=0n,maxS=0n,hist={};
  function record(S){
    if(S===0n||S===F)return;
    const size=pop(S);count++;
    if(size>max){max=size;maxS=S}
    if(maximal(S)){hist[size]=(hist[size]||0)+1;if(size<min){min=size;minS=S}}
  }
  if(mode==="generic"){
    function visit(S,start){
      record(S);
      for(let i=start;i<n;i++){
        if((S&B[i])||(S&bad[i]))continue;
        const T=close(S,B[i]);if(T===F||((T^S)&(B[i]-1n)))continue;
        visit(T,i+1);
      }
    }
    visit(0n,0);
  }else{
    if(k<7)throw Error("structural mode requires k>=7");
    const sigma=k%2?2:1,core=Array.from({length:sigma*t+1},(_,x)=>sigma===1?x*p:x%2?Math.floor(x/2)*p+(k-1)/2:x/2*p);
    const coreU=core.reduce((m,v)=>m|B[v],0n),loc=new Set([0n]);
    for(let j=0;j<k;j++)loc.add(1n<<BigInt(j));
    if(k%2===0)for(let a=0;a<k;a++)for(let b=a+1;b<k;b++)if((a-b)%2!==0)loc.add((1n<<BigInt(a))|(1n<<BigInt(b)));
    for(let d=3;d<k;d+=2)if(k%d===0&&k/d>=3)
      for(let a=0;a<d;a++){let m=0n;for(let j=a;j<k;j+=d)m|=1n<<BigInt(j);loc.add(m)}
    const local=Array.from({length:t},(_,i)=>{
      const opts=[];
      for(const m of loc){
        const vs=Array.from({length:k},(_,j)=>j).filter(j=>m&(1n<<BigInt(j)));
        let valid=true;
        for(let a=0;a<vs.length;a++)for(let b=a+1;b<vs.length;b++){
          if(i>0&&dcyc(vs[a],0)===dcyc(vs[b],0)||i<t-1&&dcyc(vs[a],p)===dcyc(vs[b],p))valid=false;
        }
        if(!valid)continue;
        const all=m<<BigInt(i*p),sides=all&~coreU,sideV=bits(sides);
        const slots=sideV.reduce((z,v)=>z|(1n<<BigInt(2*(v%p)+i%2)),0n);
        opts.push({all,sides,sideV,slots});
      }
      return opts;
    });
    function process(C){
      const cv=bits(C);
      const opts=local.map((L,i)=>{
        const block=F&(((1n<<BigInt(k))-1n)<<BigInt(i*p)),want=C&block;
        return L.filter(o=>(o.all&coreU)===want&&o.sideV.every(v=>cv.every(u=>share(u,v)||!(W[u][v]&~C))));
      });
      if(opts.some(L=>L.length===0))return;
      const incompatible=V.map(()=>0n);
      // Cross-block side pairs may only force vertices already present in the core.
      for(let u=0;u<n;u++)if(!(B[u]&coreU))for(let v=u+1;v<n;v++)if(!(B[v]&coreU)&&!share(u,v)&&(W[u][v]&~C)){
        incompatible[u]|=B[v];incompatible[v]|=B[u];
      }
      function dfs(i,S,used){
        if(i===t){const all=S|C;record(all);return}
        for(const o of opts[i]){
          if(used&o.slots)continue;
          if(o.sideV.some(v=>incompatible[v]&S))continue;
          dfs(i+1,S|o.sides,used|o.slots);
        }
      }
      dfs(0,0n,0n);
    }
    process(0n);for(const v of core)process(B[v]);
    const dmin=k%2?3:1;
    for(let d=dmin;d<core.length;d+=2)for(let a=0;a+d<core.length;a++){
      let m=B[core[a]];
      for(let z=a+d;z<core.length;z+=d){m|=B[core[z]];process(m)}
    }
  }
  return {k,t,count,dd:min,DD:max,hist,minWitness:bits(minS).map(v=>[Math.floor(v/p),v%p]),maxWitness:bits(maxS).map(v=>[Math.floor(v/p),v%p])};
}
if (require.main === module) {
  const [k,t,mode="structural"]=process.argv.slice(2);
  console.log(JSON.stringify(snakeExact(Number(k),Number(t),mode,true),null,2));
}
module.exports={snakeExact};
