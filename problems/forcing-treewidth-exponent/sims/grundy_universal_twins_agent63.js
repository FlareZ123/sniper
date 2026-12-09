// Exact small lifted optima and explicit schedule diagnostic for the universal-twin/isolates lift.
function checkUniversalGrundyLift() {
  const assert=(b,m)=>{if(!b)throw Error(m)};
  function make(p,q,mask,d,r,M=d) {
    const m=p+q,adj=Array.from({length:m},()=>new Set());
    function node(){adj.push(new Set());return adj.length-1}
    function edge(u,v){adj[u].add(v);adj[v].add(u)}
    const shore=[Array.from({length:p},(_,i)=>i),Array.from({length:q},(_,i)=>p+i)];
    for(let i=0;i<p;i++)for(let j=0;j<q;j++)if(mask&(1<<(i*q+j)))edge(i,p+j);
    const core=adj.map(a=>new Set(a));
    const H=[[],[]],I=[[],[]],B=[];
    for(let t=0;t<2;t++) {
      for(let i=0;i<d;i++){const u=node();H[t].push(u);shore[t].push(u)}
      for(let i=0;i<M;i++){const u=node();I[t].push(u);shore[t].push(u)}
    }
    for(let i=0;i<r;i++){
      const A=[node(),node()],C=[node(),node()];B.push([A,C]);
      shore[0].push(...A);shore[1].push(...C);
      for(const u of A)for(const v of C)edge(u,v);
    }
    for(let t=0;t<2;t++)for(const u of H[t])for(const v of shore[1-t])edge(u,v);
    return {adj,core,H,I,B,shore,m,d,M,r};
  }
  function exact(adj,D){
    const n=adj.length;if(n>24)throw Error("too large exact test");
    const N=adj.map(a=>[...a].reduce((s,v)=>s|(1<<v),0)),all=(1<<n)-1;
    function closure(b){
      let last;
      do{
        last=b;
        for(let u=0;u<n;u++){
          const w=N[u]&~b;
          if(w!==0&&(w&(w-1))===0)b|=w;
          else if(D&&w===0)b|=1<<u;
        }
      }while(last!==b&&b!==all);
      return b===all;
    }
    function rec(k,start,b){
      if(k===0)return closure(b)?b:-1;
      for(let i=start;i<=n-k;i++){const x=rec(k-1,i+1,b|(1<<i));if(x!==-1)return x;}
      return -1;
    }
    for(let k=0;k<=n;k++){const b=rec(k,0,0);if(b!==-1)return {k,S:Array.from({length:n},(_,i)=>i).filter(i=>b&(1<<i))}}
  }
  function verifySchedule(x,D) {
    const {adj,core,H,I,B,d,M,r,m}=x,opt=exact(core,D);
    const S=opt.S.slice(),blue=new Uint8Array(adj.length);
    for(let t=0;t<2;t++){S.push(...H[t].slice(0,d-1));if(!D)S.push(...I[t].slice(0,M-1))}
    for(const [A,C] of B){S.push(A[0]);if(!D)S.push(C[0])}
    const shift=D?r+2*(d-1):2*r+2*(d-1)+2*(M-1);
    assert(S.length===opt.k+shift,"wrong seed count");
    for(const u of S)blue[u]=1;
    function force(u,v){assert(!blue[v]&&adj[u].has(v)&&[...adj[u]].filter(w=>!blue[w]).length===1,"illegal force");blue[v]=1}
    function self(u){assert(D&&!blue[u]&&[...adj[u]].every(v=>blue[v]),"illegal D");blue[u]=1}
    for(let t=0;t<2;t++)force(I[t][M-1],H[1-t][d-1]);
    if(D)for(const v of I.flat())self(v);
    for(const [A,C] of B){
      force(C[0],A[1]);
      if(D){self(C[0]);self(C[1])}else force(A[0],C[1]);
    }
    while(!blue.slice(0,m).every(v=>v)){
      let progress=false;
      for(let u=0;u<m;u++){
        const w=[...core[u]].filter(v=>!blue[v]);
        if(w.length===1){force(u,w[0]);progress=true}
        else if(D&&w.length===0&&!blue[u]){self(u);progress=true}
      }
      assert(progress,"core stuck");
    }
    if(!D)for(let t=0;t<2;t++)force(H[1-t][0],I[t][M-1]);
    assert(blue.every(v=>v),"incomplete");
    return {opt:opt.k,shift};
  }
  let exactTests=0,large=0;
  for(let d=2;d<=3;d++)for(let p=0;p<=3;p++)for(let q=0;q<=3;q++)if(p+q<=(d===2?4:3))
    for(let mask=0;mask<2**(p*q);mask++)for(let r=0;r<=1;r++) {
      const x=make(p,q,mask,d,r);
      for(const D of [false,true]) {
        const y=verifySchedule(x,D),z=exact(x.adj,D);
        assert(z.k===y.opt+y.shift,`optimum mismatch d=${d} p=${p} q=${q} mask=${mask} r=${r} D=${D} got=${z.k} expected=${y.opt+y.shift}`);
        exactTests++;
      }
    }
  for(let d=4;d<=12;d++)for(let p=1;p<=2;p++)for(let q=1;q<=2;q++)for(let mask=0;mask<2**(p*q);mask++){
    const m=p+q,x=make(p,q,mask,d,m);
    for(const D of [false,true]){verifySchedule(x,D);large++}
    for(let t=0;t<2;t++)assert(x.shore[t].filter(u=>x.adj[u].size===x.shore[1-t].length).length===d,"universal recognition");
    assert(x.adj.every(a=>a.size>=d),"min degree");
  }
  return {exactTests,large,status:"PASS"};
}
console.log(JSON.stringify(checkUniversalGrundyLift()));
