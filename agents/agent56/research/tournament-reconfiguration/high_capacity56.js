// Exact positive obstruction and small-increment evacuation controls.
function highCapacity56(){
  const assert=(x,m)=>{if(!x)throw Error(m)};
  const pc=m=>{let c=0;while(m){m&=m-1;c++}return c};
  const bits=m=>{let a=[];while(m){let z=m&-m;a.push(31-Math.clz32(z));m^=z}return a};
  const acyc=(t,m)=>{for(const i of bits(m))for(const j of bits(t[i]&m))for(const z of bits(t[j]&m))if(t[z]&(1<<i))return false;return true};
  const checkT=t=>t.every((m,i)=>!(m&(1<<i))&&t.every((r,j)=>i===j||Boolean(m&(1<<j))!==Boolean(r&(1<<i))));
  const rev=g=>{let r=g.map(()=>[]);g.forEach((a,i)=>a.forEach(j=>r[j].push(i)));return r};
  const reach=(g,seeds)=>{let s=new Set(seeds),a=[...s];while(a.length){for(const v of g[a.pop()])if(!s.has(v)){s.add(v);a.push(v)}}return s};
  const strong=g=>reach(g,[0]).size===g.length&&reach(rev(g),[0]).size===g.length;
  const twoStrong=q=>q.every((_,deleted)=>{const S=q.map((_,i)=>i).filter(i=>i!==deleted),g=S.map(i=>S.map((j,z)=>q[i]&(1<<j)?z:-1).filter(z=>z>=0));return strong(g)});
  const trans=n=>Array.from({length:n},(_,i)=>((1<<n)-1)^((1<<(i+1))-1));
  const child=k=>{let t=trans(k+1);t[0]=6;for(let i=3;i<k+1;i++)t[i]|=1;return t};
  function count(q,k){
    const C=[];function go(c,r){if(c.length===q.length){if(!r&&acyc(q,c.reduce((m,x,i)=>m|(x?1<<i:0),0)))C.push(c);return}for(let a=0;a<=r;a++)go([...c,a],r-a)}go([],k);
    const id=new Map(C.map((c,i)=>[c.join(","),i]));
    const E=C.map(c=>{let a=[];for(let i=0;i<q.length;i++)if(c[i])for(let j of bits(q[i])){let d=c.slice();d[i]--;d[j]++;let v=id.get(d.join(","));if(v!==undefined)a.push([v,i,j])}return a});
    return {C,id,E,H:E.map(a=>a.map(e=>e[0]))}
  }
  function witness(k){
    const q=[6,12,24,17,3],children=[trans(k),child(k),child(k),trans(k),trans(k)];
    assert(checkT(q)&&children.every(checkT)&&twoStrong(q),"tournament masks");
    assert(acyc(q,7)&&!acyc(q,15)&&!acyc(q,23),"maximal support");
    const u=[4,13,24,17,3];
    for(let m=1;m<32;m++)if(pc(m)>=2&&pc(m)<=4)assert(bits(31^m).some(i=>(u[i]&m)!==0&&(u[i]&m)!==m),"U5 prime");
    const L=children.map(t=>{let a=Array.from({length:t.length+1},()=>[]);for(let m=0;m<1<<t.length;m++)if(acyc(t,m))a[pc(m)].push(m);return a});
    const alpha=L.map(a=>a.reduce((r,x,i)=>x.length?i:r,0));assert(alpha.every(x=>x===k),"capacities");
    const {C,id,H}=count(q,k);assert(strong(H),"count graph");
    const fibers=[];
    for(let i=0;i<5;i++){
      const t=children[i],V=[],I=new Map();
      for(let c=0;c<C.length;c++)for(let m of L[i][C[c][i]]){I.set(c+"/"+m,V.length);V.push([c,m])}
      const G=V.map(([c,m])=>{let a=[];
        for(let u of bits(m))for(let v of bits(t[u]&~m)){let z=I.get(c+"/"+((m^(1<<u))|(1<<v)));if(z!==undefined)a.push(z)}
        for(let d of H[c]){let delta=C[d][i]-C[c][i];let ms=delta===0?[m]:delta>0?bits(((1<<t.length)-1)&~m).map(v=>m|(1<<v)):bits(m).map(v=>m^(1<<v));
          for(let z of ms){let v=I.get(d+"/"+z);if(v!==undefined)a.push(v)}
        }return a});
      assert(strong(G),"fiber "+i);fibers.push({vertices:V.length,arcs:G.reduce((a,g)=>a+g.length,0)})
    }
    const b=[k-6,3,3,0,0],m=[((1<<k)-1)^63,7,7,0,0],c=id.get(b.join(","));
    assert(c!==undefined&&m.every((x,i)=>acyc(children[i],x)&&pc(x)===b[i]),"deadlock feasibility");
    for(let i=0;i<5;i++)for(let u of bits(m[i]))for(let v of bits(children[i][u]&~m[i]))assert(!acyc(children[i],(m[i]^(1<<u))|(1<<v)),"internal slide");
    const ports=new Set();
    for(let d of H[c]){const i=C[d].findIndex((a,j)=>a>b[j]);ports.add(i);for(let v of bits(((1<<children[i].length)-1)&~m[i]))assert(!acyc(children[i],m[i]|(1<<v)),"cross slide")}
    assert(ports.size===2&&ports.has(1)&&ports.has(2),"escape destinations");
    const literalStates=C.reduce((s,c)=>s+c.reduce((a,x,i)=>a*BigInt(L[i][x].length),1n),0n);
    return {order:children.reduce((a,t)=>a+t.length,0),k,quotient:q,childMasks:children,alpha,countVertices:C.length,countArcs:H.reduce((a,g)=>a+g.length,0),fibers,literalStates:literalStates.toString(),deadlockCounts:b,deadlockMasks:m,escapeDestinations:[...ports],literalOutdegree:0};
  }
  // Exhaustive labelled order-five and seeded order-six/seven quotient
  // checks of the capacity-3 evacuation lemma, independent of the proof.
  let seed=5607001;
  const rng=()=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return seed>>>0};
  const fromBits=(n,x)=>{let q=Array(n).fill(0),j=0;for(let u=0;u<n;u++)for(let v=u+1;v<n;v++,j++){if(x&(1<<j))q[u]|=1<<v;else q[v]|=1<<u}return q};
  const stats={quotients:0,levels:0,countStates:0,evacuationStarts:0};
  function check(q){
    if(!twoStrong(q))return;stats.quotients++;
    for(let k=3;k<=6;k++){
      const {C,E,H}=count(q,k);assert(strong(H),"high capacity count graph");stats.levels++;stats.countStates+=C.length;
      for(let i=0;i<q.length;i++){
        const g=E.map((a,c)=>a.filter(([d,s,j])=>j!==i&&C[d][j]<=3).map(e=>e[0]));
        const roots=C.map((c,v)=>c[i]===0?v:-1).filter(v=>v>=0);
        const good=reach(rev(g),roots);
        for(let v=0;v<C.length;v++)if(C[v][i]>=3){assert(good.has(v),"evacuation");stats.evacuationStarts++}
      }
    }
  }
  for(let m=0;m<1024;m++)check(fromBits(5,m));
  for(let n of [6,7])for(let m=0;m<300;m++)check(fromBits(n,rng()));
  return {witnesses:[7,8,9].map(witness),evacuation:stats};
}
console.log(JSON.stringify(highCapacity56(),null,2));
