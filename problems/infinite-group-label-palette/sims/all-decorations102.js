// Agent 102: deterministic construction and literal edge checker.
// Run: node all-decorations102.js
function directFreeAllDecorations102() {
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
  // pieces: {u,v,k:"D",arms:[positive lengths]} or {u,v,k:"P",l>=2}.
  // private: {u,k:"A",l>=1} or {u,k:"R",l>=3}. Input hub graph connected.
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
    const dc=cycle(n,de), qc=cycle(N,qe), pseed=priv.findIndex(p=>p.k==="A"?p.l>=2:p.l>=4), cross=qe.find(e=>pieces[e.i].l!==3), ins=internal.find(e=>pieces[e.i].l!==3);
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
      mode=returnIndex>=0?"pure-bouquet":"star-or-isolate";mark=[0]
    }
    if(!["tree-double-D","tree-double-P","pure-bouquet","star-or-isolate"].includes(mode)){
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
    for(let i=0;i<pieces.length;i++){
      const p=pieces[i],u=p.u,v=p.v,a=mark[u],b=mark[v],sa=sel[u]?.[0]==="e"&&sel[u][1]===i,sb=sel[v]?.[0]==="e"&&sel[v][1]===i,fa=want(u,i),fb=want(v,i);
      if(p.k==="D"){
        let center=nv++,x,y,arms=[];
        if(special?.k==="T"&&special.j===i){x=a;y=b;assert(x!==y,"special D");arms=p.arms.map(l=>arm(l,third(x,y)))}
        else {assert(a===b&&!(sa&&sb),"D equality");[x,y]=ports(a,b,sa,sb,fa,fb);if(sa||sb){let z=sa?y:x,t=third(a,z);arms=p.arms.map((l,j)=>j===0?arm(l,a,t):arm(l,t))}else arms=p.arms.map(l=>arm(l,x))}
        edge(u,center,x);edge(v,center,y);for(const w of arms)path(center,null,w)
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
    let starCounter=0;
    for(let j=0;j<priv.length;j++){
      const p=priv[j],v=p.u,a=mark[v],s=sel[v]?.[0]==="p"&&sel[v][1]===j, f=force.get(pk(v,j,0)), x=C.find(c=>c!==a),y=third(a,x);let w;
      if(mode==="pure-bouquet"){assert(p.k==="R"&&p.l===3,"bouquet");w=[1,0,2]}
      else if(mode==="star-or-isolate"){assert(p.k==="A"&&p.l===1,"star");w=[Math.min(starCounter++,2)]}
      else if(p.k==="A"){let t=s?a:f??x;w=arm(p.l,t)}
      else if(p.l===3){w=special?.k==="R"&&special.j===j?[a,2,force.get(pk(v,j,1))]:[x,x,y]}
      else {let t=s?a:x,z=y;w=long(p.l,t,z)}
      path(v,p.k==="R"?v:null,w)
    }
    const counts=Array.from({length:nv},()=>[0,0,0]), seen=new Set();
    for(const [u,v,c] of edges){let key=u<v?`${u},${v}`:`${v},${u}`;assert(!seen.has(key),"nonsimple");seen.add(key);counts[u][c]++;counts[v][c]++}
    let nonunit=0;
    for(const [u,v] of edges){let D=counts[u].map((x,i)=>x-counts[v][i]);assert(gcd(gcd(D[0],D[1]),D[2])===1,JSON.stringify({mode,u,v,D,n,pieces,priv,mark,sel,force:[...force]}));if(!D.some(x=>Math.abs(x)===1))nonunit++}
    assert(nonunit<=1,"more than one nonunit");
    return {mode,edges:edges.length,nonunit}
  }
  const P=(u,v,l)=>({u,v,k:"P",l}), D=(u,v,...arms)=>({u,v,k:"D",arms}), A=(u,l)=>({u,k:"A",l}), R=(u,l)=>({u,k:"R",l});
  let seed=0x5badc0de;
  const rand=()=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return seed>>>0}, pick=n=>rand()%n;
  let tally={}, comparisons=0, exceptions=0, cases=0;
  function check(n,ps,pv){const r=construct(n,ps,pv);tally[r.mode]=(tally[r.mode]||0)+1;comparisons+=r.edges;exceptions+=r.nonunit;cases++}
  for(let l=1;l<=80;l++){
    let arms=Array.from({length:l},(_,i)=>1+(i%7));
    check(2,[D(0,1,...arms),D(0,1,1,2,3)],[R(0,3),R(1,3)]);
    check(3,[D(0,1,...arms),D(1,2,3),P(0,2,3)],[]);
    check(3,[D(0,1,...arms),D(1,2,5),P(0,2,3)],Array.from({length:l},()=>R(0,3)));
    check(3,[D(0,1,...arms),D(1,2,3),P(0,2,2)],[]);
    check(3,[D(0,1,...arms),D(1,2,3),P(0,2,4+l%6)],[]);
    check(3,[D(0,1,...arms),P(1,2,3)],[]);
    check(3,[P(0,1,3),P(1,2,3)],Array.from({length:l},()=>R(1,3)));
    check(1,[],Array.from({length:l},()=>R(0,3)));
    check(1,[],[...Array.from({length:l},()=>R(0,3)),A(0,1)]);
  }
  check(1,[],[]);check(1,[],[A(0,1),A(0,1)]);check(2,[P(0,1,3)],[]);check(2,[P(0,1,2)],[]);check(2,[P(0,1,5)],[]);
  check(3,[P(0,1,3),P(1,2,3),P(2,0,3)],[]);
  check(2,[D(0,1,9)],[A(0,2)]);
  for(let t=0;t<3000;t++){
    let n=1+pick(18),ps=[],pv=[];
    const piece=(u,v)=>pick(3)?D(u,v,...Array.from({length:1+pick(12)},()=>1+pick(7))):P(u,v,2+pick(10));
    for(let v=1;v<n;v++)ps.push(piece(v,pick(v)));
    for(let i=0,m=pick(n+1);i<m&&n>1;i++){let u=pick(n),v=pick(n-1);if(v>=u)v++;ps.push(piece(u,v))}
    for(let v=0;v<n;v++)for(let i=0,m=pick(6);i<m;i++)pv.push(pick(2)?R(v,3+pick(7)):A(v,1+pick(8)));
    if(n===1&&pv.length===1&&pv[0].k==="A"&&pv[0].l===1)pv.push(A(0,1));
    check(n,ps,pv)
  }
  return {cases,comparisons,nonunitEdges:exceptions,tally}
}
console.log(JSON.stringify(directFreeAllDecorations102(),null,2));
