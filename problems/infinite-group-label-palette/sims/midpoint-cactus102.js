// Agent 102: branching private-tree and midpoint-return extension of all-decorations102.js.
// Run: node midpoint-cactus102.js
function midpointCactus102() {
  const C=[0,1,2], assert=(b,s)=>{if(!b)throw Error(s)};
  const gcd=(a,b)=>{a=Math.abs(a);b=Math.abs(b);while(b)[a,b]=[b,a%b];return a};
  const third=(a,b)=>{assert(a!==b,"third");return 3-a-b};
  function midpoint(n){const m=Math.floor(n/2);return n%2?m:m%2?m+2:m+1}
  function dsu(n){let p=Array.from({length:n},(_,i)=>i);function f(x){while(p[x]!==x){p[x]=p[p[x]];x=p[x]}return x}return {f,join:(a,b)=>{a=f(a);b=f(b);if(a===b)return false;p[b]=a;return true}}}
  function adj(n,es){const a=Array.from({length:n},()=>[]);for(const e of es){a[e.a].push([e.b,e]);a[e.b].push([e.a,e])}return a}
  // Orient a spanning forest toward specified roots, with one parent edge at each nonroot.
  function forest(n,es,roots,put){const a=adj(n,es), seen=new Set(roots), q=[...roots];for(let j=0;j<q.length;j++){let v=q[j];for(const [w,e] of a[v])if(!seen.has(w)){seen.add(w);q.push(w);put(w,e,v)}}return seen}
  // Fundamental cycle, including parallel-edge cycles.
  function cycle(n,es){let d=dsu(n), t=[];for(const e of es){if(d.join(e.a,e.b)){t.push(e);continue}let par=new Map();forest(n,t,[e.a],(w,f,v)=>par.set(w,[f,v]));let ans=[[e.b,e]],v=e.b;while(v!==e.a){let [f,u]=par.get(v);ans.push([u,f]);v=u}return ans}return null}
  function colorGraph(n,rels){
    let d=dsu(n);for(const [a,b,eq] of rels)if(eq)d.join(a,b);
    let g=Array.from({length:n},()=>new Set());
    for(const [a,b,eq] of rels)if(!eq){let u=d.f(a),v=d.f(b);assert(u!==v,"loop after contraction");g[u].add(v);g[v].add(u)}
    const live=new Set(C.slice(0,0)), order=[],q=[];
    for(let i=0;i<n;i++)if(d.f(i)===i){live.add(i);if(g[i].size<=2)q.push(i)}
    for(let j=0;j<q.length;j++){const v=q[j];if(!live.has(v))continue;live.delete(v);const ns=[...g[v]];order.push([v,ns]);for(const w of ns){g[w].delete(v);if(g[w].size===2)q.push(w)}}
    assert(live.size===0,"not 2-degenerate");let m=[];
    for(let i=order.length-1;i>=0;i--){let [v,ns]=order[i];m[v]=C.find(c=>ns.every(w=>m[w]!==c));assert(m[v]!==undefined,"color")}
    return Array.from({length:n},(_,i)=>m[d.f(i)])
  }
  // D pieces: {u,v,k:"D",trees:[parent arrays],cycles:[lengths>=3]}, not both empty.
  // A tree has first vertex 0 with parent -1; parent of i>0 lies in [0,i-1].
  // Ordinary pieces {u,v,k:"P",l>=2}; private {u,k:"A",tree} or {u,k:"R",l>=3}.
  function construct(n,pieces,priv){
    let es=pieces.map((p,i)=>({a:p.u,b:p.v,i})), de=es.filter(e=>pieces[e.i].k==="D"), d=dsu(n);
    for(const e of de)d.join(e.a,e.b);
    let ids=[...new Set(Array.from({length:n},(_,i)=>d.f(i)))], index=new Map(ids.map((x,i)=>[x,i])), comp=Array.from({length:n},(_,i)=>index.get(d.f(i))), N=ids.length;
    let qe=es.filter(e=>comp[e.a]!==comp[e.b]).map(e=>({a:comp[e.a],b:comp[e.b],i:e.i}));
    let internal=es.filter(e=>pieces[e.i].k==="P"&&comp[e.a]===comp[e.b]);
    let sel=Array(n).fill(null), root=Array.from({length:N},()=>[]), rel=[], mark=[], force=new Map(), mode="", special=null;
    const ek=(v,i)=>`${v}e${i}`, pk=(v,j,p)=>`${v}p${j}:${p}`;
    const want=(v,i)=>force.get(ek(v,i));
    const setE=(v,i)=>{assert(sel[v]===null,"duplicate selected");sel[v]=["e",i]};
    const setP=(v,j)=>{assert(sel[v]===null,"duplicate private selected");sel[v]=["p",j]};
    const qselect=(c,e)=>{let p=pieces[e.i],v=comp[p.u]===c?p.u:p.v;setE(v,e.i);root[c].push(v)};
    const qor=(rs)=>forest(N,qe,rs,(c,e)=>{qselect(c,e);rel.push([e.a,e.b,false])});
    const dc=cycle(n,de), qc=cycle(N,qe), pseed=priv.findIndex(p=>p.k==="R"&&p.l>=4), cross=qe.find(e=>pieces[e.i].l!==3), ins=internal.find(e=>pieces[e.i].l!==3);
    const returnIndex=priv.findIndex(p=>p.k==="R");
    function setSpecialSlots(v,j,isReturn){
      const ps=priv.map((p,i)=>[p,i]).filter(([p])=>p.u===v), r=ps.filter(([p])=>p.k==="R").length;
      const slots=[];
      for(let i=0;i<pieces.length;i++){const p=pieces[i];if((p.u===v||p.v===v)&&(isReturn||i!==j))slots.push(ek(v,i))}
      for(const [p,i] of ps)if(p.k==="A")slots.push(pk(v,i,0));
      if(isReturn)slots.push(pk(v,j,1));
      let q;
      if(isReturn){const degree=2*r+slots.length-1; q=midpoint(degree-2);assert(q>=r-1&&q<=degree-r&&gcd(q,degree-2)===1,"midpoint");q-=r-1}
      else q=1;
      assert(q>=0&&q<=slots.length,"special slots");
      for(let i=0;i<slots.length;i++)force.set(slots[i],i<q?1:2)
    }
    function orientD(){
      // One multicomponent spanning forest, so every hub is reached once.
      const all=root.flat(), seen=forest(n,de,all,(v,e)=>setE(v,e.i));
      assert(seen.size===n,"unreached D component")
    }
    function specialQ(v){
      let m=Array(N).fill(-1);m[comp[v]]=0;
      forest(N,qe,[comp[v]],(c,e,pa)=>{
        const p=pieces[e.i],parentHub=comp[p.u]===pa?p.u:p.v;
        const f=want(parentHub,e.i);
        m[c]=f===undefined?C.find(x=>x!==m[pa]):third(m[pa],f);
      });
      return comp.map(c=>m[c])
    }
    if(dc){
      mode="Dcycle";let rs=dc.map(([v,e])=>{setE(v,e.i);return v}), c=comp[rs[0]];root[c]=rs;qor([c]);
    }else if(pseed>=0){
      mode="private-long";let v=priv[pseed].u,c=comp[v];setP(v,pseed);root[c]=[v];qor([c]);
    }else if(qc){
      mode="quotient-cycle";let rs=[];for(const [c,e] of qc){qselect(c,e);rs.push(c);rel.push([e.a,e.b,false])}qor(rs);
    }else if(cross){
      mode=pieces[cross.i].l===2?"cross-L2":"cross-long";qselect(cross.a,cross);qselect(cross.b,cross);
      rel.push([cross.a,cross.b,pieces[cross.i].l===2]);qor([cross.a,cross.b]);
    }else if(ins){
      mode=pieces[ins.i].l===2?"internal-L2":"internal-long";let c=comp[ins.a];setE(ins.a,ins.i);root[c]=[ins.a];
      if(pieces[ins.i].l===2){setE(ins.b,ins.i);root[c].push(ins.b)}qor([c]);
    }else if(returnIndex>=0&&(n>1||priv.some(p=>p.k==="A"))){
      mode="triangle-seed";let v=priv[returnIndex].u;special={k:"R",v,j:returnIndex};setP(v,returnIndex);root[comp[v]]=[v];qor([comp[v]]);setSpecialSlots(v,returnIndex,true);mark=specialQ(v)
    }else if(internal.length){
      mode="internal-L3";let e=internal[0],v=e.a;special={k:"I",v,j:e.i};setE(v,e.i);root[comp[v]]=[v];qor([comp[v]]);setSpecialSlots(v,e.i,false);mark=specialQ(v)
    }else if(n>1){
      mode="tree-double-"+pieces[0].k;let e=es[0],u=e.a,v=e.b;special={k:"T",j:e.i,u,v};setE(u,e.i);setE(v,e.i);mark[u]=0;mark[v]=1;
      for(const w of [u,v]){
        for(const f of es)if(f.i!==e.i&&(f.a===w||f.b===w))force.set(ek(w,f.i),2);
        for(let j=0;j<priv.length;j++)if(priv[j].u===w)force.set(pk(w,j,0),2)
      }
      let seen=forest(n,es,[u,v],(w,f,p)=>{setE(w,f.i);if(pieces[f.i].k==="D")mark[w]=mark[p];else{let t=want(p,f.i);mark[w]=t===undefined?C.find(x=>x!==mark[p]):third(mark[p],t)}});
      assert(seen.size===n,"tree not connected")
    }else{
      mode=returnIndex>=0?"pure-bouquet":"tree-or-isolate";mark=[0]
    }
    if(!["tree-double-D","tree-double-P","pure-bouquet","tree-or-isolate"].includes(mode)){
      orientD();if(mark.length===0){const cm=colorGraph(N,rel);mark=comp.map(c=>cm[c])}
    }
    // Literal expansion, not a local-profile-only check.
    let nv=n, edges=[];
    const edge=(u,v,c)=>{assert(u!==v&&C.includes(c),"bad actual edge");edges.push([u,v,c])};
    function path(u,v,w){let x=u;for(let i=0;i<w.length;i++){let y=i===w.length-1&&v!==null?v:nv++;edge(x,y,w[i]);x=y}}
    function arm(l,a,b=a){let w=[a];if(l>=2)w.push(b);while(w.length<l)w.push(C.find(c=>c!==w[w.length-2]));return w}
    function long(l,a,b){
      if(l===4){assert(a!==b,"L4");return[a,a,b,b]}
      if(l===5){assert(a!==b,"L5");return[a,a,third(a,b),b,b]}
      let w=Array(l).fill(-1);w[0]=w[1]=a;w[l-2]=w[l-1]=b;
      for(let i=2;i<l-2;i++)w[i]=C.find(c=>c!==w[i-2]&&c!==w[i+2]);return w
    }
    function ports(a,b,sa,sb,fa,fb,distinct=true){
      let A=sa?[a]:fa===undefined?C.filter(c=>c!==a):[fa],B=sb?[b]:fb===undefined?C.filter(c=>c!==b):[fb];
      for(const x of A)for(const y of B)if(!distinct||x!==y)return[x,y];throw Error("no endpoint pair")
    }

    // The branch root has incoming color a exactly once. It has witness-color
    // count k (0 or 1); a distinct witness of count one needs a nonleaf root.
    // Every later vertex keeps its incoming color as unique marker and avoids
    // its parent's marker, giving a unit comparison.
    function attachTree(center,T,a,witness,k){
      assert(T.length>=1&&T[0]===-1,"tree root");
      if(a===witness)assert(k===1,"tree root witness equals port");
      let rootChildren=0;for(let i=1;i<T.length;i++){assert(T[i]>=0&&T[i]<i,"tree parent");if(T[i]===0)rootChildren++}
      if(a!==witness&&k===1)assert(rootChildren>0,"leaf cannot acquire distinct witness");
      let id=nv;nv+=T.length;let incol=[a], used=false;
      edge(center,id,a);
      for(let i=1;i<T.length;i++){
        let p=T[i],c;
        if(p===0){
          if(a===witness)c=C.find(x=>x!==a);
          else if(k===1&&!used){c=witness;used=true}
          else c=third(a,witness);
        }else c=third(incol[p],incol[T[p]]);
        incol[i]=c;edge(id+p,id+i,c)
      }
    }
    function treeEvenMarker(center,T,a,x){
      if(a===x)attachTree(center,T,a,x,1);
      else if(T.length>1)attachTree(center,T,a,x,1);
      else edge(center,nv++,a)
    }
    // A degree-two interior with x=0 is primitive against a center with
    // x=2 if its two remaining parities differ. Its fixed port is b.
    function parityInward(b,x,q){
      let y=C.find(c=>c!==x),z=third(x,y);
      if(q[y]%2===q[z]%2)return q[y]%2?b:third(x,b);
      return b;
    }
    function evenCycle(l,x,a,b,q){
      let y=C.find(c=>c!==x),z=third(x,y);
      if(a!==x&&b===x)return evenCycle(l,x,b,a,q).reverse();
      const h=(a===x?1:0)+(b===x?1:0);
      if(l===3){assert(a!==b,"triangle ports");return[a,h===0?x:parityInward(b,x,q),b]}
      if(l===4){
        if(h===0)return[a,x,x,b];
        if(h===1)return[x,third(x,b),parityInward(b,x,q),b];
        return[x,y,y,x]
      }
      if(l===5){
        if(h===0)return[a,x,C.find(c=>c!==a&&c!==b),parityInward(b,x,q),b];
        if(h===1)return[x,y,third(x,b),x,b];
        return[x,y,y,z,x]
      }
      let w=Array(l).fill(-1);w[0]=a;w[1]=a===x?y:x;w[l-2]=b===x?y:x;w[l-1]=b;
      for(let i=2;i<l-2;i++)w[i]=C.find(c=>c!==w[i-2]&&c!==w[i+2]);
      return w
    }
    // The ordinary template has distinct ports. A special double-D seed
    // fixes distinct hub markers and prescribes third-color other root ports.
    // For nonseed D's both endpoint markers equal m.
    function decorated(center,p,a,b,m,double){
      let T=p.trees,K=p.cycles;
      assert(T.length+K.length>0&&a!==b,"decorated ports");
      if(K.length===0){
        if(double){let t=third(a,b);for(const tr of T)attachTree(center,tr,t,a,0)}
        else if(a===m||b===m){let t=a===m?b:a,z=third(m,t);for(let i=0;i<T.length;i++)i===0?attachTree(center,T[i],m,m,1):attachTree(center,T[i],z,t,0)}
        else for(const tr of T)attachTree(center,tr,a,b,0);
        return
      }
      const x=m,y=double?b:C.find(c=>c!==x),z=third(x,y);
      let h=(a===x?1:0)+(b===x?1:0),tports=T.map(()=>y),rports=K.map(()=>[y,z]);
      assert(h===0||h===1,"x hub ports");
      if(h===0&&K.length===1&&T.length===0&&K[0]===3){
        path(center,center,[y,x,z]);return
      }
      let adjust=false;
      if(h===1){rports[0]=[x,z];adjust=true}
      else if(K.length>=2){rports[0]=[x,z];rports[1]=[x,z];adjust=true}
      else if(T.length>=1){rports[0]=[x,z];tports[0]=x;adjust=true}
      else {assert(K[0]>=4,"double marker return");rports[0]=[x,x]}
      let q=[0,0,0];q[a]++;q[b]++;for(const c of tports)q[c]++;for(const [c,d] of rports){q[c]++;q[d]++}
      if(adjust&&q[y]%2){assert(rports[0][1]===z,"adjust port");rports[0][1]=y;q[z]--;q[y]++}
      assert(q[x]===2&&(!adjust||q[y]%2===0),"center profile");
      for(let i=0;i<T.length;i++)treeEvenMarker(center,T[i],tports[i],x);
      for(let i=0;i<K.length;i++)path(center,center,evenCycle(K[i],x,...rports[i],q))
    }

    for(let i=0;i<pieces.length;i++){
      const p=pieces[i],u=p.u,v=p.v,a=mark[u],b=mark[v],sa=sel[u]?.[0]==="e"&&sel[u][1]===i,sb=sel[v]?.[0]==="e"&&sel[v][1]===i,fa=want(u,i),fb=want(v,i);
      if(p.k==="D"){
        let center=nv++,x,y,db=special?.k==="T"&&special.j===i;
        if(db){x=a;y=b;assert(x!==y,"special D")}
        else {assert(a===b&&!(sa&&sb),"D equality");[x,y]=ports(a,b,sa,sb,fa,fb)}
        edge(u,center,x);edge(v,center,y);decorated(center,p,x,y,a,db)
      }else{
        let l=p.l,w;
        if(special?.k==="I"&&special.j===i){assert(sa&&!sb&&a===b,"internal seed");w=[a,2,2]}
        else if(special?.k==="T"&&special.j===i){w=[a,a,b]}
        else if(l===2){let t=sa?a:sb?b:C.find(c=>c!==a&&c!==b);assert((t===a)===sa&&(t===b)===sb,"L2");w=[t,t]}
        else if(l===3){
          if(sa||sb){assert(sa!==sb&&a!==b,"L3 single");let t=third(a,b);w=sa?[a,a,t]:[t,b,b];assert(fa===undefined||w[0]===fa,"forced L3 a");assert(fb===undefined||w[2]===fb,"forced L3 b")}
          else {const [x,y]=ports(a,b,false,false,fa,fb);w=[x,C.find(c=>c!==a&&c!==b),y]}
        }else {let [x,y]=ports(a,b,sa,sb,fa,fb,l<=5);w=long(l,x,y)}
        path(u,v,w)
      }
    }
    for(let j=0;j<priv.length;j++){
      const p=priv[j],v=p.u,a=mark[v],s=sel[v]?.[0]==="p"&&sel[v][1]===j, f=force.get(pk(v,j,0)), x=C.find(c=>c!==a),y=third(a,x);let w;
      if(mode==="pure-bouquet"){assert(p.k==="R"&&p.l===3,"bouquet");w=[1,0,2]}
      else if(mode==="tree-or-isolate"){
        assert(p.k==="A","tree only");
        if(priv.length===1){assert(p.tree.length>=2,"K2 excluded");attachTree(v,p.tree,0,1,1)}
        else if(j===0)attachTree(v,p.tree,0,1,0);
        else attachTree(v,p.tree,j===1?1:2,0,0);
        continue
      }
      else if(p.k==="A"){assert(!s,"private tree not selected");attachTree(v,p.tree,f??x,a,0);continue}
      else if(p.l===3){w=special?.k==="R"&&special.j===j?[a,2,force.get(pk(v,j,1))]:[x,x,y]}
      else {let t=s?a:x,z=y;w=long(p.l,t,z)}
      path(v,v,w)
    }
    const counts=Array.from({length:nv},()=>[0,0,0]), seen=new Set();
    for(const [u,v,c] of edges){let key=u<v?`${u},${v}`:`${v},${u}`;assert(!seen.has(key),"nonsimple");seen.add(key);counts[u][c]++;counts[v][c]++}
    let nonunit=0;
    for(const [u,v] of edges){let D=counts[u].map((x,i)=>x-counts[v][i]);assert(gcd(gcd(D[0],D[1]),D[2])===1,JSON.stringify({mode,u,v,D,n,pieces,priv,mark,sel,force:[...force]}));if(!D.some(x=>Math.abs(x)===1))nonunit++}
    if(pieces.every(p=>p.k!=="D"||p.cycles.length===0))assert(nonunit<=1,"tree-only midpoint unit bound");
    return {mode,edges:edges.length,nonunit}
  }

  const P=(u,v,l)=>({u,v,k:"P",l}), D=(u,v,trees,cycles)=>({u,v,k:"D",trees,cycles}), A=(u,tree)=>({u,k:"A",tree}), R=(u,l)=>({u,k:"R",l});
  let seed=0x291eab37;
  const rand=()=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return seed>>>0}, pick=n=>rand()%n;
  const tree=k=>[-1,...Array.from({length:k-1},(_,i)=>pick(i+1))];
  let tally={}, comparisons=0, exceptions=0,cases=0, localCases=0;
  function check(n,ps,pv){const r=construct(n,ps,pv);tally[r.mode]=(tally[r.mode]||0)+1;comparisons+=r.edges;exceptions+=r.nonunit;cases++}
  // Force selected, unselected, and exceptional double D's; include all
  // cycle-length residues, odd/even degree, arbitrary mixtures of leaf and
  // nonleaf tree branches, and fixed nonmarker ports at a special root.
  for(let l=0;l<=18;l++)for(let r=1;r<=5;r++)for(let j=3;j<=10;j++){
    const ts=Array.from({length:l},(_,i)=>tree(i%3===0?1:1+pick(10)));
    const cs=Array.from({length:r},(_,i)=>i===0?j:3+pick(10));
    const d=D(0,1,ts,cs);
    check(2,[d],[]); // double D
    check(2,[d],[R(0,4)]); // singly selected D
    check(3,[D(0,1,[[-1]],[3]),D(1,2,[[-1]],[5]),D(0,2,ts,cs),D(0,2,ts,cs)],[]); // cyclic D + unselected D
    check(3,[d,D(1,2,[tree(4)],[5]),P(0,2,3)],[R(0,3),R(0,3),A(0,tree(6))]); // fixed port
    localCases+=4
  }
  check(1,[],[]);check(1,[],[A(0,tree(12))]);check(1,[],[A(0,tree(1)),A(0,tree(9))]);
  check(1,[],[R(0,3)]);check(1,[],[R(0,3),A(0,tree(17))]);
  check(2,[P(0,1,2)],[]);check(2,[P(0,1,3)],[]);check(2,[P(0,1,5)],[]);
  check(3,[P(0,1,3),P(1,2,3),P(2,0,3)],[]);
  check(3,[D(0,1,[tree(6)],[]),D(1,2,[tree(9)],[]),P(0,2,3)],[]);
  check(3,[D(0,1,[tree(7)],[3]),D(1,2,[tree(8)],[4]),P(0,2,2)],[]);
  check(3,[D(0,1,[tree(7)],[5]),D(1,2,[tree(8)],[6]),P(0,2,4)],[]);
  for(let t=0;t<3000;t++){
    let n=1+pick(15),ps=[],pv=[];
    const piece=(u,v)=>{
      if(pick(3)===0)return P(u,v,2+pick(10));
      let nt=pick(8),nr=pick(6);if(nt+nr===0)nt=1;
      return D(u,v,Array.from({length:nt},()=>tree(1+pick(10))),Array.from({length:nr},()=>3+pick(10)))
    };
    for(let v=1;v<n;v++)ps.push(piece(v,pick(v)));
    for(let i=0,m=pick(n+1);i<m&&n>1;i++){let u=pick(n),v=pick(n-1);if(v>=u)v++;ps.push(piece(u,v))}
    for(let v=0;v<n;v++)for(let i=0,m=pick(6);i<m;i++)pv.push(pick(2)?R(v,3+pick(7)):A(v,tree(1+pick(12))));
    if(n===1&&pv.length===1&&pv[0].k==="A"&&pv[0].tree.length===1)pv.push(A(0,tree(1)));
    check(n,ps,pv)
  }
  return {cases,localCases,comparisons,nonunit:exceptions,tally}
}
console.log(JSON.stringify(midpointCactus102(),null,2));
