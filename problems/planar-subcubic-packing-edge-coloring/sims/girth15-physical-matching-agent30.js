// Exact abstract diagnostics, fixed seeds; Node.js.
function replayPhysical(){
  let seed=0x9e31f25b; const rnd=n=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return(seed>>>0)%n};
  const check=(v,m)=>{if(!v)throw Error(m)};
  function enumerate(edges,n){
    let best=-1,all=[],max=[];
    for(let b=0;b<(1<<edges.length);b++){
      let m=0,used=0n,ok=true;
      for(let j=0;j<edges.length;j++)if(b>>j&1){const[u,v]=edges[j],s=(1n<<BigInt(u))|(1n<<BigInt(v));if(used&s){ok=false;break}used|=s;m++}
      if(!ok)continue;all.push({m,used,b});if(m>best){best=m;max=[]}if(m===best)max.push({m,used,b});
    }
    return {all,max,best};
  }
  const has=(b,i)=>Boolean(b&(1n<<BigInt(i)));
  function make(n){
    const edges=Array.from({length:n-1},(_,i)=>[i+1,rnd(i+1)]),sizes=Array.from({length:n},()=>1+rnd(4)),parts=[],owner=[];
    for(let i=0;i<n;i++){parts.push([]);for(let j=0;j<sizes[i];j++){parts[i].push(owner.length);owner.push(i)}}
    const phys=edges.map(([u,v])=>[parts[u][rnd(parts[u].length)],parts[v][rnd(parts[v].length)]]);
    const q=enumerate(edges,n),p=enumerate(phys,owner.length);
    let D=0n;for(const m of p.max)D|=((1n<<BigInt(owner.length))-1n)^m.used;
    let A=0n;for(const[u,v]of phys){check(!(has(D,u)&&has(D,v)),"physical D independent");if(has(D,u))A|=1n<<BigInt(v);if(has(D,v))A|=1n<<BigInt(u)}
    const P=parts.map((vs,i)=>vs.every(v=>has(D,v))?i:-1).filter(i=>i>=0);
    const neighbors=Array.from({length:n},()=>[]);
    for(const[u,v]of phys){if(P.includes(owner[u]))neighbors[owner[u]].push(v);if(P.includes(owner[v]))neighbors[owner[v]].push(u)}
    for(const i of P){check(neighbors[i].every(v=>has(A,v)),"bad neighbor");check(new Set(neighbors[i]).size===neighbors[i].length,"parallel neighbor")}
    const uncovered=m=>parts.reduce((s,vs,i)=>vs.every(v=>!has(m.used,v))?s|(1<<i):s,0);
    const physEx=[...new Set(p.max.map(uncovered))],quoEx=[...new Set(q.max.map(m=>((1<<n)-1)^Number(m.used)))];
    for(const m of p.all)check(p.max.some(z=>(z.used&m.used)===m.used),"augment preserves saturated physical vertices");
    return{n,edges,sizes,parts,owner,phys,p,q,P,neighbors,physEx,quoEx};
  }
  let models=0,feasible=0,improved=0,subsets=0,trees=0;
  for(let trial=0;trial<1800;trial++){
    const count=1+rnd(3),good=rnd(3),cs=[],groups=[],demands=[],as=[];
    for(let k=0;k<count;k++){
      const c=make(3+rnd(5));trees++;const off=groups.length,ao=as.length;c.off=off;
      for(let i=0;i<c.n;i++){groups.push({k,i});if(c.P.includes(i))demands.push({id:off+i,N:c.neighbors[i].map(v=>ao+v)})}
      as.push(...c.owner.map((_,i)=>({k,i})));
      cs.push(c);
      for(let b=1;b<(1<<c.P.length);b++){
        const X=c.P.filter((_,i)=>b>>i&1),N=new Set(X.flatMap(i=>c.neighbors[i])),x=X.length,v=X.reduce((s,i)=>s+c.sizes[i],0),e=X.reduce((s,i)=>s+c.neighbors[i].length,0),a=N.size,cc=x+a-e;
        check(cc>=1&&v+2*x-e-2*(x-a)===v-x+a+cc,"split forest slack");subsets++;
      }
    }
    const resources=[];const nr=rnd(12);
    for(let j=0;j<nr;j++){
      const d=rnd(groups.length),k=groups[d].k;let ports=[d],ends=null;
      if(rnd(2)&&count+good>1){let l=rnd(count+good-1);if(l>=k)l++;ends=[k,l];if(l<count&&rnd(2))ports.push(cs[l].off+rnd(cs[l].n))}
      else if(rnd(2))ports.push(rnd(groups.length));
      resources.push({ports,ends});
    }
    const rank=ids=>{let par=Array.from({length:count+good},(_,i)=>i),find=x=>{while(par[x]!==x)x=par[x];return x},r=0;for(const j of ids){const e=resources[j].ends;if(!e){r++;continue}let a=find(e[0]),b=find(e[1]);if(a!==b){par[a]=b;r++}}return r};
    let criterion=true;
    for(let b=1;b<(1<<demands.length);b++){
      const X=demands.filter((_,i)=>b>>i&1),N=new Set(X.flatMap(d=>d.N)),ids=[];
      for(let j=0;j<resources.length;j++)if(resources[j].ports.some(p=>X.some(d=>d.id===p)))ids.push(j);
      if(N.size+rank(ids)<X.length){criterion=false;break}
    }
    function assign(roots,used=[]){
      if(!roots.length)return true;
      for(let j=0;j<resources.length;j++)if(!used.includes(j)&&resources[j].ports.includes(roots[0])){let next=used.concat(j);if(rank(next)===next.length&&assign(roots.slice(1),next))return true}
      return false;
    }
    function search(k,roots,key){if(k===count)return assign(roots);return cs[k][key].some(b=>search(k+1,roots.concat(groups.slice(cs[k].off,cs[k].off+cs[k].n).flatMap((g,i)=>b>>i&1?[cs[k].off+i]:[])),key))}
    const brute=search(0,[],"physEx"),old=search(0,[],"quoEx");
    check(criterion===brute,"physical matching criterion "+trial);check(!old||brute,"dominance "+trial);
    models++;if(brute)feasible++;if(brute&&!old)improved++;
  }
  return{trees,subsets,models,feasible,improved,seed:"0x9e31f25b"};
}
function selfRootReplay(){
  let seed=0x5c4a2d71;const rnd=n=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return(seed>>>0)%n};
  const check=(v,m)=>{if(!v)throw Error(m)};
  let trials=0,yes=0,no=0,overlapCases=0;
  for(let z=0;z<2400;z++){
    const n=1+rnd(9),T=[],deg=Array(n).fill(0);
    for(let i=1;i<n;i++){const avail=Array.from({length:i},(_,j)=>j).filter(j=>deg[j]<3),j=avail[rnd(avail.length)];T.push([i,j,2]);deg[i]++;deg[j]++}
    const adj=Array.from({length:n},()=>[]);T.forEach(([u,v],i)=>{adj[u].push([v,i]);adj[v].push([u,i])});
    const path=(s,t)=>{const prev=Array(n).fill(-1),pe=Array(n).fill(-1),q=[s];prev[s]=s;for(let i=0;i<q.length;i++)for(const[v,e]of adj[q[i]])if(prev[v]<0){prev[v]=q[i];pe[v]=e;q.push(v)}let out=[];for(let v=t;v!==s;v=prev[v])out.push(pe[v]);return out};
    let chords=[],pairs=new Set(T.map(([u,v])=>[u,v].sort((a,b)=>a-b).join(",")));
    for(let j=0;j<20;j++){const u=rnd(n),v=rnd(n),key=[u,v].sort((a,b)=>a-b).join(",");if(u===v||deg[u]>=3||deg[v]>=3||pairs.has(key)||rnd(3)===0)continue;const w=rnd(5)===0?4:3;chords.push([u,v,w]);deg[u]++;deg[v]++;pairs.add(key)}
    const paths=chords.map(([u,v])=>path(u,v));
    let easy=chords.some((e,i)=>e[2]===4||paths[i].length%2===0);
    let overlap=false;for(let i=0;i<chords.length;i++)for(let j=0;j<i;j++)if(paths[i].some(e=>paths[j].includes(e)))overlap=true;
    const theorem=easy||overlap;
    const edges=T.concat(chords),choices=Array.from({length:n},()=>[]);
    edges.forEach(([u,v],i)=>{choices[u].push(i);choices[v].push(i)});
    const sel=Array(n).fill(-1);
    function brute(k){
      if(k<n){for(const i of choices[k]){sel[k]=i;if(brute(k+1))return true}return false}
      const label=Array(n).fill(-1),q=[0];label[0]=0;
      for(let j=0;j<q.length;j++)for(const[v,i]of adj[q[j]])if(label[v]<0){let s=+(sel[q[j]]===i)+ +(sel[v]===i);if(s>1)return false;label[v]=label[q[j]]^s;q.push(v)}
      for(let i=T.length;i<edges.length;i++){let[u,v,w]=edges[i],s=+(sel[u]===i)+ +(sel[v]===i),p=label[u]^label[v];if(w===3&&s===1&&p!==0)return false;if(w===3&&s===2&&p!==1)return false;if(w===4&&s===2&&p!==0)return false}
      return true;
    }
    const actual=brute(0);check(actual===theorem,"self-root characterization "+z);trials++;if(actual)yes++;else no++;if(!easy&&overlap)overlapCases++;
  }
  return{trials,yes,no,overlapCases,seed:"0x5c4a2d71"};
}
console.log(JSON.stringify({physical:replayPhysical(),selfRoots:selfRootReplay()}));
