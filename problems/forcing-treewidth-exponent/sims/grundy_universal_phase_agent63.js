// Exact phase dichotomy test for universal hubs with arbitrary positive isolate count.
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
  function verify(x,p,q,doExact) {
    const {adj,core,H,I,B,d,M,r,m}=x;
    const Z=exact(core,false),D=exact(core,true);
    const T=[Z.S.filter(u=>u<p),Z.S.filter(u=>u>=p)];
    assert(p-T[0].length===q-T[1].length,"shore symmetry");
    const double=D.k+r+2*(d-1);
    const t=T[0].length<=T[1].length?0:1, single=T[t].length+r+d+M-2;
    const pred=Math.min(double,single);
    const S=single<double?T[t].concat(H[t].slice(0,d-1),I[t].slice(0,M-1),B.map(b=>b[t][0])):D.S.concat(H[0].slice(0,d-1),H[1].slice(0,d-1),B.map(b=>b[0][0]));
    assert(S.length===pred,"seed size");
    const blue=new Uint8Array(adj.length);for(const v of S)blue[v]=1;
    let progress=true;
    while(progress){
      progress=false;
      for(let u=0;u<adj.length;u++){
        const w=[...adj[u]].filter(v=>!blue[v]);
        if(w.length===1){blue[w[0]]=1;progress=true}
        else if(w.length===0&&!blue[u]){blue[u]=1;progress=true}
      }
    }
    assert(blue.every(x=>x),"constructive schedule fails");
    if(doExact){
      const zz=exact(adj,false).k,dd=exact(adj,true).k;
      assert(zz===Z.k+2*r+2*(d-1)+2*(M-1),"ZT formula");
      assert(dd===pred,`ZTD formula actual=${dd} predicted=${pred}, d=${d} M=${M}`);
    }
    return single<double?"single":single===double?"tie":"double";
  }
  let exactCount=0,largeCount=0,phases={single:0,double:0,tie:0};
  for(let d=1;d<=4;d++)for(let M=1;M<=3;M++)for(let p=0;p<=3;p++)for(let q=0;q<=3;q++)if(p+q<=4&&p+q+2*d+2*M+4<=18)
    for(let mask=0;mask<2**(p*q);mask++)for(let r=0;r<=1;r++){
      phases[verify(make(p,q,mask,d,r,M),p,q,true)]++;exactCount++;
    }
  for(let d=5;d<=20;d++)for(let M=1;M<=2;M++)for(let p=0;p<=3;p++)for(let q=0;q<=3;q++)if(p+q<=4)
    for(let mask=0;mask<2**(p*q);mask++){
      phases[verify(make(p,q,mask,d,p+q,M),p,q,false)]++;largeCount++;
    }
  return {exactLiftComparisons:exactCount*2,largeScheduleChecks:largeCount,phases,status:"PASS"};
}
console.log(JSON.stringify(checkUniversalGrundyLift()));
