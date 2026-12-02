// Deterministic independent exhaustive matching/resource comparison.
function replay() {
  let seed=0x5d943f21; const rnd=n=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)%n};
  const assert=(ok,msg)=>{if(!ok)throw Error(msg)};
  const matchings=(n,edges)=>{
    let best=-1,all=[];
    for(let b=0;b<(1<<edges.length);b++){
      let m=0,used=0,valid=true;
      for(let j=0;j<edges.length;j++)if(b>>j&1){const [u,v]=edges[j],s=(1<<u)|(1<<v);if(used&s){valid=false;break}used|=s;m++}
      if(valid&&m>=best){if(m>best){best=m;all=[]}all.push({mask:b,exposed:((1<<n)-1)^used})}
    }
    return {best,all};
  };
  const makeTree=n=>Array.from({length:n-1},(_,i)=>[i+1,rnd(i+1)]);
  const decompose=(n,edges,matching)=>{
    let D=0;for(const m of matching.all)D|=m.exposed;
    let A=0;for(const [u,v] of edges){assert(!((D>>u&1)&&(D>>v&1)),"D not independent");if(D>>u&1)A|=1<<v;if(D>>v&1)A|=1<<u}
    let C=((1<<n)-1)^(D|A);
    for(const m of matching.all)for(let j=0;j<edges.length;j++)if(m.mask>>j&1){const [u,v]=edges[j];assert(((C>>u&1)&&(C>>v&1))||((D>>u&1)&&(A>>v&1))||((A>>u&1)&&(D>>v&1)),"wrong matching type")}
    for(const m of matching.all){assert(!(m.exposed&(A|C)),"exposure outside D");}
    return {D,A,C};
  };
  let trees=0,subsets=0,models=0,feasible=0;
  for(let trial=0;trial<1000;trial++){
    const n=1+rnd(10),edges=makeTree(n),ms=matchings(n,edges),{D,A}=decompose(n,edges,ms);trees++;
    const sizes=Array.from({length:n},()=>1+rnd(5));
    const deg=Array(n).fill(0);for(const [u,v] of edges){deg[u]++;deg[v]++}
    for(let X=D;X;X=(X-1)&D){
      let N=0,e=0,v=0,x=0,p=0;
      for(let i=0;i<n;i++)if(X>>i&1){x++;v+=sizes[i];p+=sizes[i]+2-deg[i]}
      for(const [u,w] of edges){if(X>>u&1){N|=1<<w;e++}if(X>>w&1){N|=1<<u;e++}}
      const a=N.toString(2).replaceAll("0","").length,c=x+a-e;
      assert(!(N&~A)&&c>=1&&p-2*(x-a)===v-x+a+c,"port slack");
      subsets++;
    }
  }
  for(let trial=0;trial<1500;trial++){
    const count=1+rnd(3),good=rnd(3),components=[],D=[],A=[],neighbors=[];
    for(let k=0;k<count;k++){
      let n,edges,ms,decomp;
      do {n=3+rnd(5);edges=makeTree(n);ms=matchings(n,edges);decomp=decompose(n,edges,ms)}while(!decomp.D);
      const localD=[],localA=[];
      for(let i=0;i<n;i++){if(decomp.D>>i&1){localD.push([i,D.length]);D.push({k,i})}if(decomp.A>>i&1){localA.push([i,A.length]);A.push({k,i})}}
      const amap=new Map(localA);for(const [i,d] of localD){neighbors[d]=[];for(const [u,v] of edges){if(u===i)neighbors[d].push(amap.get(v));if(v===i)neighbors[d].push(amap.get(u))}}
      const exposures=[...new Set(ms.all.map(m=>localD.reduce((z,[i,d])=>(m.exposed>>i&1)?z|(1<<d):z,0)))];
      components.push({localD,exposures});
    }
    const resources=[];let nr=rnd(11);
    for(let i=0;i<nr;i++){
      const d=rnd(D.length),k=D[d].k;let other=-1,ports=[d],ends=null;
      if(rnd(2)&&count+good>1){let l=rnd(count+good-1);if(l>=k)l++;ends=[k,l];if(l<count&&rnd(2)){const ld=components[l].localD;other=ld[rnd(ld.length)][1]}}
      else if(rnd(2))other=rnd(D.length);
      if(other>=0)ports.push(other);resources.push({ports,ends});
    }
    const rank=(ids)=>{const parent=Array.from({length:count+good},(_,i)=>i),find=x=>{while(parent[x]!==x)x=parent[x];return x};let r=0;for(const j of ids){const e=resources[j].ends;if(!e){r++;continue}let a=find(e[0]),b=find(e[1]);if(a!==b){parent[a]=b;r++}}return r};
    let criterion=true;
    for(let X=1;X<(1<<D.length);X++){
      const N=new Set(),ids=[];
      let x=0;for(let i=0;i<D.length;i++)if(X>>i&1){x++;for(const a of neighbors[i])N.add(a)}
      for(let j=0;j<resources.length;j++)if(resources[j].ports.some(d=>X>>d&1))ids.push(j);
      if(N.size+rank(ids)<x){criterion=false;break}
    }
    function assign(roots,used=[]){
      if(!roots.length)return true;
      const d=roots[0];
      for(let j=0;j<resources.length;j++)if(!used.includes(j)&&resources[j].ports.includes(d)){
        const next=used.concat(j);if(rank(next)===next.length&&assign(roots.slice(1),next))return true;
      }
      return false;
    }
    function search(k,mask){if(k===count)return assign(D.map((_,i)=>i).filter(i=>mask>>i&1));return components[k].exposures.some(e=>search(k+1,mask|e))}
    const brute=search(0,0);
    assert(brute===criterion,`variable-matching criterion trial ${trial}`);
    models++;if(brute)feasible++;
  }
  return {trees,subsets,models,feasible,seed:"0x5d943f21"};
}
console.log(JSON.stringify(replay()));
