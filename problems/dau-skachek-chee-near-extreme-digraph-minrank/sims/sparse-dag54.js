'use strict';
function main(){
  const assert=(x,m)=>{if(!x)throw Error(m)};
  function quotient(n,arcs){
    const out=Array.from({length:n},()=>[]),ind=Array(n).fill(0),p=Array.from({length:n},(_,i)=>i);
    const find=x=>p[x]===x?x:(p[x]=find(p[x]));
    function join(x,y){x=find(x);y=find(y);if(x!==y)p[y]=x}
    for(const [u,v] of arcs){assert(u!==v,"loop in B");out[u].push(v);ind[v]++}
    for(const vs of out)for(let j=1;j<vs.length;j++)join(vs[0],vs[j]);
    const mp=new Map(),cls=p.map((_,i)=>{let r=find(i);if(!mp.has(r))mp.set(r,mp.size);return mp.get(r)});
    const adj=Array.from({length:mp.size},()=>new Set()),rows=new Map();
    let loop=false;
    for(let u=0;u<n;u++)if(out[u].length){
      let a=cls[u],b=cls[out[u][0]];
      if(a===b){loop=true;continue}
      adj[a].add(b);adj[b].add(a);const key=Math.min(a,b)+":"+Math.max(a,b);
      if(!rows.has(key))rows.set(key,[a,b,out[u].length]);
    }
    return {out,ind,cls,adj,rows,loop};
  }
  function coloring(adj,k){
    const order=Array.from({length:adj.length},(_,i)=>i).sort((a,b)=>adj[b].size-adj[a].size),c=Array(adj.length).fill(-1);
    function rec(i){if(i===order.length)return true;let u=order[i];for(let col=0;col<k;col++)if([...adj[u]].every(v=>c[v]!==col)){c[u]=col;if(rec(i+1))return true;c[u]=-1}return false}
    return rec(0);
  }
  function hasK5(adj){
    function rec(chosen,start){if(chosen.length===5)return true;for(let i=start;i<=adj.length-(5-chosen.length);i++)if(chosen.every(v=>adj[v].has(i))&&rec([...chosen,i],i+1))return true;return false}return rec([],0);
  }
  function caps(q){return {a:Math.max(0,...q.out.map(x=>x.length)),b:Math.max(0,...q.ind),c:Math.max(0,...q.ind.map((x,i)=>x+q.out[i].length))}}
  function checkSparse(n,arcs){
    const q=quotient(n,arcs),{a,b,c}=caps(q);
    if(a<=1||b<=1){assert(!q.loop,"low in/out loop");assert(coloring(q.adj,3),"low in/out chromatic");}
    if(c<=2&&!q.loop)assert(coloring(q.adj,3),"total degree2 chromatic");
    if(a<=2&&b<=2&&c<=3&&!q.loop){
      const charged=Array(q.adj.length).fill(0);
      for(const [u,v,d] of q.rows.values())charged[d===2?u:v]++;
      assert(charged.every(x=>x<=2),"capacity charge");
      assert(coloring(q.adj,5),"5 color");
      assert(coloring(q.adj,4)===!hasK5(q.adj),"K5 iff not 4 color");
    }
    return q;
  }
  function build(c,edges,mode,g){
    const arcs=[],labels=[],level=[],outs=Array.from({length:c},()=>[]),ins=Array.from({length:c},()=>[]);
    let nextLabel=c;
    function vertex(label,l){let u=labels.length;labels.push(label);level.push(l);return u}
    for(const [u,v] of edges){let x=vertex(u,1);outs[u].push(x);ins[v].push(x)}
    for(let v=0;v<c;v++){
      const a=outs[v].length,b=ins[v].length;
      function sink(){return vertex(v,2)}
      function connector(xs,x=null){if(x===null)x=vertex(nextLabel++,0);for(let y of xs)arcs.push([x,y])}
      function stretch(x,y){let u=x;for(let k=1;k<g;k++){const w=sink();connector([u,w]);u=w}connector([u,y])}
      if(mode==="out3"){
        const s=Array.from({length:2*(a+b)+1},sink);
        for(let j=0;j<s.length-1;j++){
          if(j%2===0&&j/2<b)connector([s[j],s[j+1]],ins[v][j/2]);
          else if(j%2===0)connector([s[j],s[j+1],outs[v][j/2-b]]);
          else stretch(s[j],s[j+1]);
        }
      } else {
        const s=Array.from({length:2*b+1+(mode==="in3"?a:0)},sink);
        for(let j=0;j<s.length-1;j++){
          if(j%2===0&&j/2<b)connector([s[j],s[j+1]],ins[v][j/2]);else stretch(s[j],s[j+1]);
        }
        if(mode==="in3"){
          for(let j=0;j<a;j++)stretch(s[2*b+j+1],outs[v][j]);
        } else if(mode==="sub22"){
          assert(a<=2,"orientation exceeds 2");
          if(a>=1)stretch(outs[v][0],s[0]);
          if(a===2)stretch(s[s.length-1],outs[v][1]);
        } else {
          let u=s[s.length-1];for(const x of outs[v]){stretch(u,x);u=x}
        }
      }
    }
    const n=labels.length,q=quotient(n,arcs),d=caps(q);
    assert(!q.loop,"constructed loop");
    assert(arcs.every(([u,v])=>level[u]<level[v]),"height");
    const lim={path:[2,2,4],in3:[2,3,3],out3:[3,2,3],sub22:[2,2,3]}[mode];
    assert(d.a<=lim[0]&&d.b<=lim[1]&&d.c<=lim[2],"degree "+mode);
    const m1=new Map(),m2=new Map();
    for(let i=0;i<n;i++){let x=labels[i],y=q.cls[i];if(m1.has(x))assert(m1.get(x)===y,"split");else m1.set(x,y);if(m2.has(y))assert(m2.get(y)===x,"merge");else m2.set(y,x)}
    const actual=new Set();
    for(const [u,v] of q.rows.values()){let x=m2.get(u),y=m2.get(v);if(x<c&&y<c)actual.add(Math.min(x,y)+":"+Math.max(x,y));else{assert((x<c)!==(y<c),"bad aux edge")}}
    assert(actual.size===edges.length&&edges.every(([u,v])=>actual.has(Math.min(u,v)+":"+Math.max(u,v))),"wrong H quotient");
    for(let i=c;i<nextLabel;i++)assert(q.adj[m1.get(i)].size===1,"not pendant");
    const und=Array.from({length:n},()=>[]);
    for(const [u,v] of arcs){und[u].push(v);und[v].push(u)}
    assert(new Set(arcs.map(([u,v])=>u+":"+v)).size===arcs.length,"duplicate arc");
    for(let s=0;s<n;s++){
      const dist=new Map([[s,0]]),parent=new Map([[s,-1]]),queue=[s];
      for(let j=0;j<queue.length;j++){
        const u=queue[j],du=dist.get(u);
        if(2*du+1>=g+1)continue;
        for(const v of und[u]){
          if(!dist.has(v)){dist.set(v,du+1);parent.set(v,u);queue.push(v)}
          else if(parent.get(u)!==v&&parent.get(v)!==u)assert(du+dist.get(v)+1>=g,"short undirected cycle");
        }
      }
    }
    return {n,m:arcs.length};
  }
  let graphs=0,constructions=0,vertices=0;
  for(let n=1;n<=5;n++){
    const pairs=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)pairs.push([i,j]);
    for(let m=0;m<2**pairs.length;m++){
      const edges=pairs.filter((_,i)=>(m>>i)&1).map(([u,v])=>((v-u+5)%5)<=2?[u,v]:[v,u]);graphs++;
      for(const mode of ["path","in3","out3","sub22"]){const r=build(n,edges,mode,7);vertices+=r.n;constructions++}
    }
  }
  for(const n of [6,8,12]){
    const edges=[];for(let u=0;u<n;u++)for(let v=u+1;v<n;v++)edges.push([u,v]);
    for(const mode of ["path","in3","out3"]){const r=build(n,edges,mode,15);vertices+=r.n;constructions++}
  }
  let digraphs=0,oriented=0;
  for(let n=1;n<=4;n++){
    const pairs=[];for(let u=0;u<n;u++)for(let v=0;v<n;v++)if(u!==v)pairs.push([u,v]);
    for(let m=0;m<2**pairs.length;m++){checkSparse(n,pairs.filter((_,i)=>(m>>i)&1));digraphs++}
  }
  const pairs=[];for(let u=0;u<5;u++)for(let v=u+1;v<5;v++)pairs.push([u,v]);
  for(let m=0;m<3**pairs.length;m++){let z=m;const arcs=[];for(const [u,v] of pairs){let t=z%3;z=Math.floor(z/3);if(t===1)arcs.push([u,v]);else if(t===2)arcs.push([v,u])}checkSparse(5,arcs);oriented++}
  const k4=[[6,0],[6,1],[0,2],[0,3],[1,4],[2,4],[3,5],[4,5],[5,1]],q4=checkSparse(7,k4);
  assert(!q4.loop&&!coloring(q4.adj,3)&&coloring(q4.adj,4),"n7 chi4 witness");
  assert(caps(q4).c===3&&caps(q4).a===2&&caps(q4).b===2,"n7 caps");
  const k5=[];for(let i=0;i<5;i++){k5.push([2*i,2*((i+1)%5)],[2*i,2*((i+1)%5)+1],[2*i+1,2*((i+2)%5)+1])}
  const q5=checkSparse(10,k5);assert(!q5.loop&&hasK5(q5.adj)&&caps(q5).c===3,"n10 chi5 witness");
  let orientations=0,feasible=0;
  const K4=[];for(let u=0;u<4;u++)for(let v=u+1;v<4;v++)K4.push([u,v]);
  for(let m=0;m<64;m++){
    const e=K4.map(([u,v],i)=>(m>>i)&1?[v,u]:[u,v]),row=Array.from({length:4},()=>[]);
    for(let i=0;i<6;i++)row[e[i][0]].push(i);
    if(row.some(r=>r.length===0||r.length===3))continue;
    orientations++;const arcs=[];for(let i=0;i<6;i++)for(const j of row[e[i][1]])arcs.push([i,j]);
    const q=quotient(6,arcs),d=caps(q);if(!q.loop&&d.a<=2&&d.b<=2&&d.c<=3)feasible++;
  }
  assert(feasible===0,"n6 K4 impossible");
  return {graphs,constructions,vertices,digraphs,oriented,n6_nonsource_nonsink_tournaments:orientations,n6_feasible:feasible,extrema:[[3,3],[7,9],[10,15]]};
}
console.log(JSON.stringify(main()));
