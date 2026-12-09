// Literal schedule and local charge diagnostic; analytic proof does not depend on these finite tests.
function checkConnectedGrundyLift() {
  const assert = (b, message) => { if (!b) throw new Error(message); };
  function graph(n) {
    const adj = Array.from({length:n}, () => new Set());
    return {adj, addVertex() { adj.push(new Set()); return adj.length-1; },
      edge(u,v) { assert(u !== v, "loop"); adj[u].add(v); adj[v].add(u); }};
  }
  function closure(adj, seeds, withD) {
    const blue = new Uint8Array(adj.length);
    for (const v of seeds) blue[v]=1;
    let changed = true;
    while (changed) {
      changed=false;
      for (let u=0;u<adj.length;u++) {
        let w=-1, count=0;
        for (const v of adj[u]) if (!blue[v]) { w=v; if (++count>1) break; }
        if (count===1) { blue[w]=1;changed=true; }
        else if (count===0 && withD && !blue[u]) {blue[u]=1;changed=true;}
      }
    }
    return blue.every(x=>x===1);
  }
  function optimum(adj,withD) {
    let best=Array.from({length:adj.length},(_,i)=>i);
    for(let mask=0;mask<2**adj.length;mask++) {
      const S=[];for(let i=0;i<adj.length;i++) if(mask & (1<<i))S.push(i);
      if(S.length<best.length && closure(adj,S,withD)) best=S;
    }
    return best;
  }
  function makeLift(p,q,mask,d) {
    const m=p+q,s=d+2,b=m+d+3,G=graph(m);
    for(let i=0;i<p;i++)for(let j=0;j<q;j++)if(mask&(1<<(i*q+j)))G.edge(i,p+j);
    const core=G.adj.map(x=>new Set(x));
    const H=[[],[]], blocks=[[],[]];
    for(let side=0;side<2;side++)for(let i=0;i<d;i++)H[side].push(G.addVertex());
    for(const a of H[0])for(const z of H[1])G.edge(a,z);
    for(let v=0;v<m;v++)for(const h of H[v<p?1:0])G.edge(v,h);
    for(let side=0;side<2;side++)for(let t=0;t<b;t++) {
      const U=Array.from({length:s},()=>G.addVertex()),V=Array.from({length:s},()=>G.addVertex());
      for(const u of U)for(const v of V)G.edge(u,v);
      for(let i=0;i<d;i++)G.edge(H[side][i],U[i]);
      blocks[side].push({U,V});
    }
    return {G,core,H,blocks,s,b,m,d,p,q};
  }
  function checkLift(x, withD) {
    const {G,core,H,blocks,s,b,m,d,p}=x, adj=G.adj;
    const S0=optimum(core,withD), S=S0.slice(), blue=new Uint8Array(adj.length);
    for(let side=0;side<2;side++)for(let t=0;t<b;t++) {
      const {U,V}=blocks[side][t], assigned=t>=1&&t<=d?t-1:-1;
      for(let i=0;i<s-1;i++)if(i!==assigned)S.push(U[i]); // omitted U[s-1], plus port of lock
      if(!withD)S.push(...V.slice(0,s-1));
    }
    const C=withD?s-1:2*s-2;
    assert(S.length===S0.length+2*b*C-2*d,"seed shift");
    for(const u of S)blue[u]=1;
    function force(u,v) {
      assert(!blue[v]&&adj[u].has(v),"invalid target");
      assert([...adj[u]].filter(w=>!blue[w]).length===1,"not unique white neighbor");
      blue[v]=1;
    }
    function self(u) {
      assert(withD&&!blue[u]&&[...adj[u]].every(v=>blue[v]),"illegal D");
      blue[u]=1;
    }
    function finishBlock(B) {
      const {U,V}=B;
      force(V[0],U[s-1]);
      if(withD)for(const v of V)self(v);else force(U[d],V[s-1]); // nonport
    }
    for(let side=0;side<2;side++) {
      const B=blocks[side][0];finishBlock(B);
      for(let i=0;i<d;i++)force(B.U[i],H[side][i]);
    }
    // Replay a literal core sequence, independent of the gadget schedule.
    while(!blue.slice(0,m).every(v=>v)) {
      let progress=false;
      for(let u=0;u<m;u++) {
        const white=[...core[u]].filter(v=>!blue[v]);
        if(white.length===1){force(u,white[0]);progress=true;}
        else if(withD&&white.length===0&&!blue[u]){self(u);progress=true;}
      }
      assert(progress,"core stuck");
    }
    for(let side=0;side<2;side++)for(let t=d+1;t<b;t++)finishBlock(blocks[side][t]);
    for(let side=0;side<2;side++)for(let i=0;i<d;i++) {
      const B=blocks[side][i+1];
      force(H[side][i],B.U[i]);finishBlock(B);
    }
    assert(blue.every(x=>x===1),"schedule incomplete");
    assert(closure(adj,S,withD),"greedy replay failure");
    const n=adj.length,Q=2*b;assert(n===m+2*d+2*s*Q&&Q*(2*s+1)>=n,"density");
    assert(adj.every(a=>a.size>=d),"min degree");
    // Literal component recognition.
    const seen=new Set(),found=[];
    for(let u=0;u<n;u++)if(adj[u].size<=s+1&&!seen.has(u)) {
      const comp=[u];seen.add(u);
      for(let j=0;j<comp.length;j++)for(const v of adj[comp[j]])if(adj[v].size<=s+1&&!seen.has(v)){seen.add(v);comp.push(v);}
      if(comp.length===2*s&&comp.every(v=>[...adj[v]].filter(w=>comp.includes(w)).length===s))found.push(comp);
    }
    assert(blocks.flat().every(B=>found.some(c=>B.U.concat(B.V).every(v=>c.includes(v)))),"block detection");
    const seq=blocks.flat().map(B=>B.V[0]).concat(blocks.flat().map(B=>B.U[d]));
    const covered=new Set();
    for(const u of seq){assert([...adj[u]].some(v=>!covered.has(v)),"illegal total sequence");for(const v of adj[u])covered.add(v);}
  }
  let tests=0;
  for(let d=2;d<=5;d++)for(let p=1;p<=3;p++)for(let q=1;q<=3;q++)if(p+q<=5)
    for(let mask=0;mask<2**(p*q);mask++)for(const withD of [false,true]) {
      checkLift(makeLift(p,q,mask,d),withD);tests++;
    }
  // Exhaustively check each local block's exact lower charge after a arbitrary precolored ports.
  let local=0;
  for(let d=1;d<=4;d++) {
    const s=d+2,G=graph(2*s);
    for(let u=0;u<s;u++)for(let v=s;v<2*s;v++)G.edge(u,v);
    for(let a=0;a<=d;a++)for(const withD of [false,true]){
      const entries=Array.from({length:a},(_,i)=>i);let best=2*s;
      for(let mask=0;mask<2**(2*s-a);mask++) {
        const S=[];for(let i=a;i<2*s;i++)if(mask&(1<<(i-a)))S.push(i);
        if(S.length<best&&closure(G.adj,S.concat(entries),withD))best=S.length;
      }
      assert(best===(withD?s-1:2*s-2)-a,"local charge");local++;
    }
  }
  return {tests,local,status:"PASS"};
}
console.log(JSON.stringify(checkConnectedGrundyLift()));
