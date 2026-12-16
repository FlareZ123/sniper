// Agent 102: full-direct signed-parity orientation theorem, literal constructor and checker.
// Run: node full-direct-signed102.js
function fullDirectSigned102(){
  const C=[-1,0,1],assert=(x,s)=>{if(!x)throw Error(s)},mod=(x,m)=>((x%m)+m)%m;
  function gcd(a,b){a=Math.abs(a);b=Math.abs(b);while(b)[a,b]=[b,a%b];return a}
  const key=(a,b)=>a<b?`${a},${b}`:`${b},${a}`;
  function backbone(par){
    const n=par.length,es=[[0,1],[1,2],[0,2]],inc=Array.from({length:n},()=>[]),emap=new Map();
    for(let v=3;v<n;v++){let [a,b]=par[v];assert(a<b&&b<v,"parent order");es.push([a,v],[b,v])}
    es.forEach(([a,b],i)=>{inc[a].push(i);inc[b].push(i);emap.set(key(a,b),i)});
    let col=[0,1,2];for(let v=3;v<n;v++){let [a,b]=par[v];assert(col[a]!==col[b]&&emap.has(key(a,b)),"proper parent edge");col[v]=3-col[a]-col[b]}
    return {n,es,inc,emap,col,par};
  }
  // Edge-rooted orientation of a construction prefix: w has outdegree
  // 0, u has 1, all other prefix vertices have 2. A path reversal moves
  // the unique outdegree-one vertex from the root neighbor to any u!=w.
  function twoRoot(B,N,w,u,tail){
    const {par,es,emap}=B,tris=[[0,1,2]],tradj=[[]],first=new Map();
    function addEdges(t,i){for(let j=0;j<3;j++){let k=key(t[j],t[(j+1)%3]);if(!first.has(k))first.set(k,i)}}
    addEdges(tris[0],0);
    for(let v=3;v<N;v++){
      let [a,b]=par[v],pa=first.get(key(a,b)),i=tris.length;assert(pa!==undefined,"clique parent");
      tris.push([v,a,b]);tradj.push([pa]);tradj[pa].push(i);addEdges(tris[i],i)
    }
    let z=-1;for(let i=0;i<es.length;i++){let [a,b]=es[i];if(a<N&&b<N&&(a===w||b===w)){z=a===w?b:a;break}}
    assert(z>=0&&u!==w,"root edge");
    // Prefer the actual odd vertex as the edge root if adjacent.
    if(emap.has(key(w,u)))z=u;
    let rt=first.get(key(w,z)),t=tris[rt],c=t.find(x=>x!==w&&x!==z);
    function put(a,b){const i=emap.get(key(a,b));assert(i!==undefined&&tail[i]===undefined,"duplicate oriented edge");tail[i]=a}
    put(z,w);put(c,w);put(c,z);
    let seen=new Set(t),q=[[rt,-1]];
    for(let j=0;j<q.length;j++){
      let [i,p]=q[j];for(let h of tradj[i])if(h!==p){
        let s=tris[h],v=s.find(x=>!tris[i].includes(x));assert(v!==undefined&&!seen.has(v),"reroot new vertex");
        seen.add(v);for(const x of s)if(x!==v)put(v,x);q.push([h,i])
      }
    }
    assert(seen.size===N,"reroot coverage");
    if(u!==z){
      let prev=new Map([[u,null]]),q=[u];
      for(let j=0;j<q.length&&!prev.has(z);j++){
        let v=q[j];for(let i of B.inc[v])if(tail[i]===v){let [a,b]=es[i],x=a===v?b:a;if(x<N&&!prev.has(x)){prev.set(x,[v,i]);q.push(x)}}
      }
      assert(prev.has(z),"root-neighbor directed reachability");
      for(let v=z;v!==u;){let [p,i]=prev.get(v);tail[i]=v;v=p}
    }
  }
  function orient(B,p,slack){
    const {n,es,par,emap}=B;let tail=Array(es.length),r=p.slice(),k=r.reduce((a,b)=>a+b,0),critical=false;
    assert(k%2===1&&k>=1,"orientation parity");
    const put=(a,b)=>{let i=emap.get(key(a,b));assert(tail[i]===undefined,"orientation duplicate");tail[i]=a};
    if(k===1){assert(r[slack]===0,"slack sink even");twoRoot(B,n,slack,r.indexOf(1),tail)}
    else{
      let N=n;
      while(N>3){
        let v=N-1,[a,b]=par[v];
        if(r[v]===0){put(v,a);put(v,b);N--;continue}
        if(r[a]===0||r[b]===0||k>=5){
          let x=r[a]===0?a:r[b]===0?b:a,y=x===a?b:a;
          put(x,v);put(v,y);k+=r[x]===0?0:-2;r[x]^=1;N--;continue
        }
        assert(k===3&&r[a]===1&&r[b]===1,"critical ear");
        put(a,v);put(v,b);twoRoot(B,N-1,a,b,tail);critical=true;N=0;break
      }
      if(N===3){assert(k===3&&r[0]&&r[1]&&r[2],"root parity");put(0,1);put(1,2);put(2,0)}
    }
    let out=Array(n).fill(0);for(let i=0;i<es.length;i++){assert(es[i].includes(tail[i]),"bad tail");out[tail[i]]++}
    for(let v=0;v<n;v++)assert(out[v]%2===p[v]&&(out[v]>0||v===slack&&p[v]===0),"wrong outdegree");
    return {tail,critical}
  }
  const qtarget=s=>s===0?2:1;
  const parity=s=>s===-1?[1,0]:s===0?[1,1]:[0,1];
  function safe(s,w){
    let t=w.reduce((a,b)=>a+b,0),d=Math.abs(t-s),p=parity(s);
    return d===1||([2,4].includes(d)&&(w.filter(x=>x===-1).length%2!==p[0]||w.filter(x=>x===1).length%2!==p[1]))
  }
  function construct(B,bundles,priv,longs){
    const {n,es,inc,col}=B,deg=inc.map(x=>x.length),ears=deg.map((d,i)=>d===2?i:-1).filter(x=>x>=0);
    const w=priv.findIndex(p=>p.r>=2);assert(w>=0,"need high-return slack");
    let protect=n===3?[w,ears.find(x=>x!==w)]:deg[w]===2?[w,ears.find(x=>x!==w)]:ears.slice(0,2);
    const zero=[0,1,2].find(c=>protect.every(v=>col[v]!==c)),other=[0,1,2].filter(c=>c!==zero),s=col.map(c=>c===zero?0:c===other[0]?-1:1);
    let slots=Array.from({length:n},()=>[]),base=Array(n).fill(0),tri=Array.from({length:n},()=>[]),extra=Array.from({length:es.length},()=>[]),direct=Array(es.length).fill(null),res=Array(es.length).fill(null);
    const slot=v=>{let x={sign:0};slots[v].push(x);return x},active=v=>{base[v]++;return slot(v)};
    // Extra eligible pieces: the protected ears receive no activity;
    // on a three-hub core they may receive two, preserving their parity.
    for(let i=0;i<es.length;i++){
      let [a,b]=es[i],m=bundles[i].length-1,pa=protect.includes(a),pb=protect.includes(b);
      for(let j=0;j<m;j++){
        let v;
        if(pa&&pb){assert(n===3,"adjacent protected ears");let u=protect.find(x=>x!==w);v=priv[w].r===2&&m%4===2&&j<2?u:w}
        else v=pa?b:pb?a:a;
        extra[i].push({v,ref:active(v)})
      }
    }
    let treePorts=Array.from({length:n},()=>[]),leafPorts=Array.from({length:n},()=>[]);
    for(let v=0;v<n;v++){
      for(let j=0;j<priv[v].leaves;j++)leafPorts[v].push(s[v]===0?active(v):null);
      // All nonleaf private trees begin with zero. They don't change q.
      for(let j=0;j<priv[v].trees.length;j++)treePorts[v].push(0);
      if(v!==w){for(let j=0;j<priv[v].r;j++)tri[v].push(null);base[v]+=2*priv[v].r}
    }
    let p=base.map((b,v)=>mod(deg[v]+b-qtarget(s[v]),2));
    p[w]=mod(1-p.reduce((a,b,i)=>a+(i===w?0:b),0),2);
    let k=p.reduce((a,b)=>a+b,0),R=priv[w].r,ract=-1;
    for(let t=R;t<=2*R;t++){
      if(mod(deg[w]+base[w]+t-qtarget(s[w]),2)!==p[w])continue;
      if(k===1&&mod(deg[w]+base[w]+t-qtarget(s[w]),4)!==0)continue;
      ract=t;break
    }
    assert(ract>=0,JSON.stringify({error:"slack residue",n,es,bundles,priv,s,base,p,w,k,protect}));
    for(let j=0;j<R;j++)if(j<ract-R){tri[w].push(null);base[w]+=2}else tri[w].push(active(w));
    assert(base.every((b,v)=>mod(deg[v]+b-qtarget(s[v]),2)===p[v]),"baseline parity");
    const {tail,critical}=orient(B,p,w);
    let q=base.slice(),out=Array.from({length:n},()=>[]);
    for(let i=0;i<es.length;i++){let [a,b]=es[i],u=tail[i],v=u===a?b:a;q[v]++;out[u].push(i)}
    let tog=Array(es.length).fill(false);
    for(let v=0;v<n;v++)if(mod(q[v]-qtarget(s[v]),4)!==0){
      assert(mod(q[v]-qtarget(s[v]),4)===2&&out[v].length>0,"toggle availability");
      tog[out[v][0]]=true;q[v]+=2
    }
    let Fout=Array(n).fill(-1),Fin=Array.from({length:n},()=>[]),head=Array(es.length).fill(-1);
    for(let i=0;i<es.length;i++){
      let [a,b]=es[i],u=tail[i],v=u===a?b:a;head[i]=v;
      if(tog[i]){assert(Fout[u]<0,"toggle count");Fout[u]=i;Fin[v].push(i);direct[i]={sign:0}}
      let t=tog[i]?u:v;res[i]={v:t,ref:slot(t)}
    }
    // Sign assignment on the active-direct pseudoforest.
    const choose=(vars,sum)=>{
      let n=vars.length;assert(Math.abs(sum)<=n&&mod(sum-n,2)===0,"sign interval "+n+" "+sum);
      let plus=(n+sum)/2;for(let i=0;i<n;i++){assert(vars[i].sign===0,"fixed sign");vars[i].sign=i<plus?1:-1}
    };
    let done=new Set(),cycleCount=0,oddCycles=0;
    function descend(roots,cycEdges=new Set()){
      let todo=[...roots];for(let j=0;j<todo.length;j++){
        let v=todo[j];assert(!done.has(v),"duplicate sign root");done.add(v);
        let incoming=Fin[v],fixed=0,vars=[...slots[v]];
        if(Fout[v]>=0){assert(direct[Fout[v]].sign!==0,"outgoing not fixed");fixed+=direct[Fout[v]].sign}
        for(let i of incoming){
          if(cycEdges.has(i)){assert(direct[i].sign!==0,"cycle sign");fixed+=direct[i].sign}
          else {vars.push(direct[i]);todo.push(tail[i])}
        }
        choose(vars,s[v]-fixed)
      }
    }
    for(let v=0;v<n;v++)if(Fout[v]<0&&!done.has(v))descend([v]);
    for(let v=0;v<n;v++)if(!done.has(v)){
      let seen=new Map(),seq=[],x=v;
      while(!seen.has(x)){assert(!done.has(x)&&Fout[x]>=0,"functional cycle");seen.set(x,seq.length);seq.push(x);x=head[Fout[x]]}
      let cyc=seq.slice(seen.get(x)),z=cyc[0],sign=s[z]||1,ces=new Set();
      cycleCount++;if(cyc.length%2)oddCycles++;
      for(let j=0;j<cyc.length;j++){let i=Fout[cyc[j]];direct[i].sign=j%2?-sign:sign;ces.add(i)}
      descend(cyc,ces)
    }
    assert(done.size===n,"sign coverage");
    // Fill literal graph.
    let nv=n,edges=[];
    const edge=(a,b,c)=>{assert(a!==b&&C.includes(c),"actual edge");edges.push([a,b,c])};
    function path(a,b,word){let v=a;for(let j=0;j<word.length;j++){let u=j===word.length-1&&b!==null?b:nv++;edge(v,u,word[j]);v=u}}
    function short3(a,b,x,y){assert(x!==y,"equal L3 ports");let z=C.find(c=>safe(s[a],[x,c])&&safe(s[b],[y,c]));assert(z!==undefined,"L3 inward");path(a,b,[x,z,y])}
    function eligible(a,b,kind,x,y){
      if(kind==="L3"){short3(a,b,x,y);return}
      let z=C.find(c=>safe(s[a],[x,y,c])&&safe(s[b],[x,y,c]));assert(x!==y&&z!==undefined,"D1 inward");
      let m=nv++;edge(a,m,x);edge(b,m,y);edge(m,nv++,z)
    }
    function long(a,b,L){
      let A=C.filter(c=>safe(s[a],[0,c])),Z=C.filter(c=>safe(s[b],[0,c]));assert(A.length>=2&&Z.length>=2,"long inward");
      if(L===4){path(a,b,[0,A.find(c=>c!==0),Z.find(c=>c!==0),0]);return}
      if(L===5){let c=A[0],d=Z.find(x=>x!==c);path(a,b,[0,c,1,d,0]);return}
      let word=Array(L).fill(99);word[0]=word[L-1]=0;word[1]=A[0];word[L-2]=Z[0];
      for(let j=2;j<L-2;j++)word[j]=C.find(c=>c!==word[j-2]&&c!==word[j+2]);
      path(a,b,word)
    }
    const third=(a,b)=>{assert(a!==b,"third");return -a-b};
    // Nonleaf tree with port zero; its first vertex has unique zero
    // marker. Select a signed sum t at a power-of-two gap from s[v].
    function tree(v,T){
      let id=nv;nv+=T.length;assert(T.length>=2&&T[0]===-1,"nonleaf tree");
      let k=T.filter(x=>x===0).length,t,sv=s[v];
      assert(k>=1,"root children");
      if(sv===0)t=k%2?1:k%4===2?2:4;
      else t=k%2===0?0:k%4===1?-sv:-3*sv;
      assert(Math.abs(t)<=k&&mod(k-t,2)===0,"tree signed sum");
      let plus=(k+t)/2,incol=[0];edge(v,id,0);
      for(let i=1;i<T.length;i++){
        let p=T[i],c=p===0?(plus-->0?1:-1):third(incol[p],incol[T[p]]);
        incol[i]=c;edge(id+p,id+i,c)
      }
    }
    for(let i=0;i<es.length;i++){
      let [a,b]=es[i];edge(a,b,direct[i]?.sign??0);
      let A=[res[i],...extra[i]];
      for(let j=0;j<A.length;j++){
        let {v,ref}=A[j],x=v===a?ref.sign:0,y=v===b?ref.sign:0;eligible(a,b,bundles[i][j],x,y)
      }
    }
    for(let v=0;v<n;v++){
      for(let ref of tri[v])ref===null?short3(v,v,-1,1):short3(v,v,ref.sign,0);
      for(let ref of leafPorts[v])edge(v,nv++,ref?.sign??0);
      for(let T of priv[v].trees)tree(v,T)
    }
    for(let [a,b,l] of longs)long(a,b,l);
    let counts=Array.from({length:nv},()=>[0,0,0]),seen=new Set();
    for(let [a,b,c] of edges){let k=key(a,b);assert(!seen.has(k),"duplicate actual edge");seen.add(k);counts[a][c+1]++;counts[b][c+1]++}
    for(let v=0;v<n;v++){let [a,z,b]=counts[v];assert(b-a===s[v]&&(a+b)%4===qtarget(s[v]),JSON.stringify({error:"hub profile",v,counts:counts[v],s:s[v],p,w,k,q}))}
    for(let [a,b] of edges){let d=counts[a].map((x,i)=>x-counts[b][i]);assert(gcd(gcd(d[0],d[1]),d[2])===1,JSON.stringify({error:"literal gcd",a,b,d,counts:[counts[a],counts[b]],n,es,bundles,priv,s,p,w,k}))}
    return {edges:edges.length,k,critical,cycleCount,oddCycles,slackSink:k===1}
  }
  let seed=0x5c71e213;
  const rand=()=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return seed>>>0},pick=n=>rand()%n;
  const mkTree=k=>[-1,...Array.from({length:k-1},(_,i)=>pick(i+1))];
  function gen(n){
    let pa=[null,null,null],es=[[0,1],[1,2],[0,2]];
    for(let v=3;v<n;v++){let [a,b]=es[pick(es.length)];if(a>b)[a,b]=[b,a];pa.push([a,b]);es.push([a,v],[b,v])}
    return backbone(pa)
  }
  let cases=0,comparisons=0,sinks=0,critical=0,cycs=0,oddcycs=0,orientChecks=0;
  function check(B,b,p,L=[]){let z=construct(B,b,p,L);cases++;comparisons+=z.edges;sinks+=z.slackSink?1:0;critical+=z.critical?1:0;cycs+=z.cycleCount;oddcycs+=z.oddCycles}
  const kinds=k=>Array.from({length:k},()=>pick(2)?"L3":"D1");
  for(let n=3;n<=11;n++)for(let t=0;t<25;t++){
    let B=gen(n);for(let mask=1;mask<(1<<n);mask++){
      let p=Array.from({length:n},(_,i)=>mask>>i&1),k=p.reduce((a,b)=>a+b,0);if(k%2===0)continue;
      if(k===1){for(let w=0;w<n;w++)if(!p[w]){orient(B,p,w);orientChecks++}}
      else {orient(B,p,-1);orientChecks++}
    }
  }
  // Exhaust root multiplicity residues and leaf parities, including the
  // exceptional two-extra-piece transfer at the protected root pair.
  const B3=gen(3);
  for(let a=1;a<=5;a++)for(let b=1;b<=5;b++)for(let c=1;c<=5;c++)for(let w=0;w<3;w++)for(let mask=0;mask<8;mask++){
    let p=Array.from({length:3},(_,i)=>({r:i===w?2:pick(2),leaves:mask>>i&1,trees:[]}));
    check(B3,[kinds(a),kinds(b),kinds(c)],p)
  }
  for(let t=0;t<3000;t++){
    let n=3+pick(24),B=gen(n),w=pick(n),p=Array.from({length:n},(_,v)=>({r:v===w?2+pick(10):pick(4)?pick(2):pick(10),leaves:pick(6),trees:Array.from({length:pick(4)},()=>mkTree(2+pick(12)))}));
    let b=B.es.map(()=>kinds(1+pick(6))),L=[];
    for(let j=0,m=pick(n+1);j<m;j++)L.push([pick(n),pick(n),4+pick(8)]);
    check(B,b,p,L)
  }
  // Explicit pure-star branch roots of every child count, for all signed types.
  for(let k=1;k<=30;k++){
    let p=[{r:2,leaves:0,trees:[]},{r:0,leaves:0,trees:[]},{r:0,leaves:0,trees:[]}];
    for(let v=0;v<3;v++)p[v].trees=[[-1,...Array(k).fill(0)]];
    check(B3,[["D1"],["L3"],["D1"]],p)
  }
  return {cases,comparisons,slackSinks:sinks,criticalEars:critical,activeCycles:cycs,oddActiveCycles:oddcycs,orientationChecks:orientChecks}
}
console.log(JSON.stringify(fullDirectSigned102(),null,2));
