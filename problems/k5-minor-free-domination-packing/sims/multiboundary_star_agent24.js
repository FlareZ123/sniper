// Deterministic surface star packing diagnostic (Node.js, no dependencies).
function replay(){
  const assert=(x,m)=>{if(!x)throw Error(m)};
  let seed=0xbb67ae85;
  const rand=()=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed/4294967296};
  const pick=n=>Math.floor(rand()*n);
  const ek=(a,b)=>a<b?a+","+b:b+","+a;
  const pairs=a=>a.flatMap((x,i)=>a.slice(i+1).map(y=>[x,y]));
  const triEdges=t=>[ek(t[0],t[1]),ek(t[1],t[2]),ek(t[2],t[0])];
  function surface(){
    let n=3,faces=[[0,1,2]],boundary=[[0,1,2]];
    const steps=2+pick(24);
    for(let i=0;i<steps;i++){
      if(pick(3)===0&&boundary.length<9){
        const j=pick(faces.length),[a,b,c]=faces[j],x=n++,y=n++,z=n++;
        faces.splice(j,1,[a,b,y],[a,y,x],[b,c,z],[b,z,y],[c,a,x],[c,x,z]);
        boundary.push([x,y,z]);
      }else{
        const q=pick(boundary.length),cyc=boundary[q],j=pick(cyc.length),a=cyc[j],b=cyc[(j+1)%cyc.length],x=n++;
        const fi=faces.findIndex(t=>t.includes(a)&&t.includes(b));assert(fi>=0,"boundary face");
        const c=faces[fi].find(v=>v!==a&&v!==b);
        faces.splice(fi,1,[a,x,c],[x,b,c]);cyc.splice(j+1,0,x);
      }
    }
    const be=new Set(boundary.flatMap(c=>c.map((a,i)=>ek(a,c[(i+1)%c.length]))));
    const ec=new Map();for(const t of faces)for(const e of triEdges(t))ec.set(e,(ec.get(e)||0)+1);
    const internal=[...ec].filter(([e,c])=>c===2).map(([e])=>e);
    assert([...ec].every(([e,c])=>c===(be.has(e)?1:2)),"side multiplicities");
    assert(internal.length===n+3*boundary.length-6,"Euler internal count");
    const seen=new Set(),adj=Array.from({length:n},()=>[]);
    for(const e of internal){const [a,b]=e.split(",").map(Number);adj[a].push(b);adj[b].push(a)}
    const root=adj.findIndex(a=>a.length);if(root>=0){const Q=[root];seen.add(root);for(let i=0;i<Q.length;i++)for(const a of adj[Q[i]])if(!seen.has(a)){seen.add(a);Q.push(a)}}
    assert(adj.every((a,i)=>!a.length||seen.has(i)),"internal edges not connected");
    return {n,faces,b:boundary.length,be,internal};
  }
  function groupsFrom(S){
    const {n,faces,be,internal}=S,groups=[],used=new Set();
    function add(v,es){
      if(pairs(v).some(([a,b])=>be.has(ek(a,b))))return false;
      if(groups.some(g=>v.filter(x=>g.includes(x)).length>=2))return false;
      if(es.some(e=>used.has(e)))return false;
      for(const e of es)used.add(e);groups.push(v);return true;
    }
    // A group polygon is a tree of triangular cells, adding exactly one new vertex per cell.
    for(let q=0;q<faces.length;q++){
      const fi=pick(faces.length),cells=[fi],v=faces[fi].slice(),es=new Set(triEdges(faces[fi]));
      if(v.some((a,i)=>v.slice(i+1).some(b=>be.has(ek(a,b)))))continue;
      for(let j=0;j<4;j++){
        const cand=[];for(let t=0;t<faces.length;t++){
          if(cells.includes(t))continue;
          const shared=faces[t].filter(x=>v.includes(x));
          if(shared.length!==2||!es.has(ek(...shared)))continue;
          // Grow across an exposed polygon side, not an already internal diagonal.
          if(cells.filter(c=>faces[c].includes(shared[0])&&faces[c].includes(shared[1])).length!==1)continue;
          const x=faces[t].find(x=>!v.includes(x));
          if(v.some(a=>be.has(ek(a,x))))continue;
          cand.push([t,x]);
        }
        if(!cand.length||pick(2)===0)break;
        const [t,x]=cand[pick(cand.length)];cells.push(t);v.push(x);for(const e of triEdges(faces[t]))es.add(e);
      }
      assert(es.size===2*v.length-3,"polygon triangulation size");
      if([...es].every(e=>internal.includes(e)))add(v,[...es]);
    }
    for(const e of internal)if(pick(3)!==0){const v=e.split(",").map(Number);add(v,[e])}
    return {groups,Eg:used.size};
  }
  function pack(n,b,groups,Eg){
    const adj=Array.from({length:n},()=>[]);
    for(const g of groups)for(const x of g.slice(1)){adj[g[0]].push(x);adj[x].push(g[0])}
    const color=new Array(n).fill(-1),comp=new Array(n).fill(-1),parts=[];
    for(let i=0;i<n;i++)if(color[i]<0){
      const id=parts.length,Q=[i];color[i]=0;comp[i]=id;
      for(let j=0;j<Q.length;j++)for(const x of adj[Q[j]])if(color[x]<0){color[x]=1-color[Q[j]];comp[x]=id;Q.push(x)}
      parts.push(Q);
    }
    const c1=parts.filter(p=>p.length>1).length;
    assert(Eg===groups.reduce((a,g)=>a+2*g.length-3,0),"group edge total");
    if(c1)assert(Eg<=n+3*b-5-c1,"surface component budget");
    const keep=[],del=new Set();
    for(const g of groups){const seen=new Set();for(const x of g){if(seen.has(color[x]))del.add(x);else seen.add(color[x])}}
    for(const vs of parts){const A=vs.filter(x=>!del.has(x)&&color[x]===0),B=vs.filter(x=>!del.has(x)&&color[x]===1);keep.push(...(A.length>=B.length?A:B))}
    assert(groups.every(g=>g.filter(x=>keep.includes(x)).length<=1),"conflict");
    assert(2*keep.length>=n+5-3*b,"surface packing bound");
    return keep;
  }
  let models=0,holes=0,small=0,maxB=0,maxRank=0,polygons=0;
  for(let t=0;t<5000;t++){
    const S=surface(),{groups,Eg}=groupsFrom(S);
    const keep=pack(S.n,S.b,groups,Eg);
    models++;holes+=Number(S.b>1);maxB=Math.max(maxB,S.b);maxRank=Math.max(maxRank,...groups.map(g=>g.length));polygons+=groups.filter(g=>g.length>=3).length;
    if(S.n<=14){
      let alpha=0;
      for(let m=0;m<(1<<S.n);m++){
        if(groups.some(g=>g.filter(x=>(m>>x)&1).length>1))continue;
        alpha=Math.max(alpha,m.toString(2).replaceAll("0","").length);
      }
      assert(alpha>=keep.length&&2*alpha>=S.n+5-3*S.b,"small exhaustive alpha");small++;
    }
  }
  return {models,holes,small,maxB,maxRank,polygons,status:"PASS"};
}
if(typeof module!=="undefined"&&module.exports){module.exports={replay};if(require.main===module)console.log(replay())}
