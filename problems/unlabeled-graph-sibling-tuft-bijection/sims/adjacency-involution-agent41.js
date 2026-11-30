// Agent 41: ordinary adjacency matrix -> reduced split tree -> exact involution.
// Exhaustive split discovery/canonicalization gives a finite algorithm, not a
// polynomial-time implementation. Input must be a nonempty connected simple graph.
const {registerPrimeAdjacency}=require('./prime-label-registry-agent41.js');
const {graphCanon,accessibility,exact}=require('./split-tree-engine-agent41.js');

function checkedAdjacency(input) {
  if(!Array.isArray(input)||input.length<1)throw Error('nonempty adjacency matrix required');
  const n=input.length;
  if(input.some(r=>!Array.isArray(r)||r.length!==n))throw Error('matrix must be square');
  const a=input.map(r=>r.map(x=>Boolean(x)));
  for(let i=0;i<n;i++) {
    if(a[i][i])throw Error('simple graph required');
    for(let j=0;j<n;j++)if(a[i][j]!==a[j][i])throw Error('symmetric adjacency required');
  }
  const seen=new Set([0]),q=[0];
  for(let k=0;k<q.length;k++)for(let j=0;j<n;j++)if(a[q[k]][j]&&!seen.has(j)){seen.add(j);q.push(j);}
  if(seen.size!==n)throw Error('connected graph required');
  return a;
}
function findSplit(a) {
  const n=a.length;
  if(n<4)return null;
  // Vertex zero belongs to the first shore. Both shores have at least two vertices.
  // A recursive subset walk avoids fixed-width integer masks.
  let answer=null;
  function walk(i,A,B) {
    if(answer)return;
    if(i===n) {
      if(A.length<2||B.length<2)return;
      let pattern=null;
      for(const u of A) {
        const row=B.map(v=>a[u][v]);
        if(!row.some(Boolean))continue;
        const key=row.map(Number).join('');
        if(pattern===null)pattern=key;else if(pattern!==key)return;
      }
      if(pattern!==null)answer=[A.slice(),B.slice()];
      return;
    }
    A.push(i);walk(i+1,A,B);A.pop();
    B.push(i);walk(i+1,A,B);B.pop();
  }
  walk(1,[0],[]);return answer;
}
function splitDecompositionTree(input) {
  const original=checkedAdjacency(input),ns=[];
  let markerSerial=0;
  const add=(type,props={})=>{const id=ns.length;ns.push({type,adj:[],...props});return id;};
  const link=(a,b)=>{ns[a].adj.push(b);ns[b].adj.push(a);};
  function replaceNeighbor(v,oldId,newId) {
    const u=ns[v];u.adj=u.adj.map(w=>w===oldId?newId:w);
    if(u.type==='S'&&u.center===oldId)u.center=newId;
    if(u.type==='P')u.ports=u.ports.map(w=>w===oldId?newId:w);
  }
  function solve(a,tokens) {
    const n=a.length,degrees=a.map(r=>r.filter(Boolean).length);
    const complete=degrees.every(d=>d===n-1);
    const center=degrees.findIndex(d=>d===n-1);
    const star=center>=0&&degrees.every((d,i)=>i===center||d===1);
    const cut=complete||star?null:findSplit(a);
    if(cut) {
      const [A,B]=cut,ma='marker-'+(++markerSerial),mb='marker-'+(++markerSerial);
      function shore(side,other,marker) {
        const sub=side.map(u=>side.map(v=>a[u][v]));
        const active=side.map(u=>other.some(v=>a[u][v]));
        for(let i=0;i<side.length;i++)sub[i].push(active[i]);
        sub.push([...active,false]);
        return solve(sub,[...side.map(i=>tokens[i]),marker]);
      }
      const la=shore(A,B,ma),lb=shore(B,A,mb),xa=la.get(ma),xb=lb.get(mb);
      const u=ns[xa].adj[0],v=ns[xb].adj[0];
      replaceNeighbor(u,xa,v);replaceNeighbor(v,xb,u);
      ns[xa].removed=ns[xb].removed=true;ns[xa].adj=[];ns[xb].adj=[];
      la.delete(ma);lb.delete(mb);
      return new Map([...la,...lb]);
    }
    const v=add(complete?'K':star?'S':'P');
    const leaves=tokens.map(token=>{const w=add('X',{token});link(v,w);return w;});
    if(star&&!complete)ns[v].center=leaves[center];
    if(!complete&&!star) {
      const reg=registerPrimeAdjacency(a);
      ns[v].label=reg.label;
      ns[v].ports=reg.order.map(i=>leaves[i]);
      ns[v].matrix=reg.order.map(i=>reg.order.map(j=>a[i][j]));
    }
    return new Map(tokens.map((token,i)=>[token,leaves[i]]));
  }
  if(original.length===1)return {ns:[{type:'X',adj:[],token:0}],root:0};
  if(original.length===2)return {ns:[{type:'X',adj:[1],token:0},{type:'X',adj:[0],token:1}],root:0};
  solve(original,original.map((_,i)=>i));
  let changed=true;
  while(changed) {
    changed=false;
    outer:for(let u=0;u<ns.length;u++)if(!ns[u].removed&&ns[u].type!=='X')
      for(const v of ns[u].adj)if(v>u&&!ns[v].removed&&ns[v].type!=='X') {
        const a=ns[u],b=ns[v],kk=a.type==='K'&&b.type==='K';
        const ss=a.type==='S'&&b.type==='S'&&((a.center===v)!==(b.center===u));
        if(!kk&&!ss)continue;
        const center=ss?(a.center===v?b.center:a.center):undefined;
        const ua=a.adj.filter(w=>w!==v),vb=b.adj.filter(w=>w!==u);
        for(const w of vb)replaceNeighbor(w,v,u);
        a.type=kk?'K':'S';a.adj=[...ua,...vb];
        if(ss)a.center=center;else delete a.center;
        b.removed=true;b.adj=[];
        changed=true;break outer;
      }
  }
  const alive=ns.map((u,i)=>!u.removed?i:-1).filter(i=>i>=0),index=new Map(alive.map((v,i)=>[v,i]));
  const out=alive.map(v=>{
    const u={...ns[v],adj:ns[v].adj.map(w=>index.get(w))};delete u.removed;
    if(u.type==='S')u.center=index.get(u.center);
    if(u.type==='P')u.ports=u.ports.map(w=>index.get(w));
    return u;
  });
  return {ns:out,root:out.findIndex(u=>u.type!=='X')};
}
function inputOrderedAccessibility(t) {
  const ls=t.ns.map((u,i)=>u.type==='X'?i:-1).filter(i=>i>=0).sort((a,b)=>t.ns[a].token-t.ns[b].token);
  const matrix=ls.map(()=>ls.map(()=>false));
  function adjacent(u,a,b) {
    if(u.type==='K')return true;
    if(u.type==='S')return u.center===a||u.center===b;
    return u.matrix[u.ports.indexOf(a)][u.ports.indexOf(b)];
  }
  for(let i=0;i<ls.length;i++) {
    const parent=new Map([[ls[i],null]]),queue=[ls[i]];
    for(let k=0;k<queue.length;k++)for(const w of t.ns[queue[k]].adj)
      if(!parent.has(w)){parent.set(w,queue[k]);queue.push(w);}
    for(let j=i+1;j<ls.length;j++) {
      const path=[ls[j]];let v=ls[j];
      while(v!==ls[i]){v=parent.get(v);path.push(v);}
      let ok=true;
      for(let k=1;k+1<path.length;k++)if(!adjacent(t.ns[path[k]],path[k-1],path[k+1])){ok=false;break;}
      matrix[i][j]=matrix[j][i]=ok;
    }
  }
  return matrix;
}
function graphFromAdjacency(input) {
  const a=checkedAdjacency(input);
  if(a.length<=2)return ['G',a.length];
  return graphCanon(splitDecompositionTree(a));
}
function involutionAdjacency(input) {return accessibility(exact(graphFromAdjacency(input)));}

module.exports={checkedAdjacency,findSplit,splitDecompositionTree,inputOrderedAccessibility,graphFromAdjacency,involutionAdjacency};
if(require.main===module){const fs=require('node:fs');const a=JSON.parse(fs.readFileSync(0,'utf8'));console.log(JSON.stringify(involutionAdjacency(a).map(r=>r.map(Number))));}
