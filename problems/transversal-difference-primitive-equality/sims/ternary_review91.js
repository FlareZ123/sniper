function crossCheck(){
  const X=[...Array(81).keys()],V=[...Array(9).keys()];
  const add=Array.from({length:81},(_,a)=>X.map(b=>(a%9+b%9)%9+9*((Math.floor(a/9)+Math.floor(b/9))%9)));
  const sub=Array.from({length:81},(_,a)=>X.map(b=>(a%9-b%9+9)%9+9*((Math.floor(a/9)-Math.floor(b/9)+9)%9)));
  const red=X.map(a=>a%3+3*(Math.floor(a/9)%3));
  const lift=V.map(a=>a%3+9*Math.floor(a/3));
  const high=V.map(a=>3*(a%3)+27*Math.floor(a/3));
  const mult=(a,n)=>{let r=0;while(n--)r=add[r][a];return r};
  const bits=n=>[n&1,(n>>1)&1,(n>>2)&1];
  function support(A,B){
    const mask=new Uint8Array(81),counts=new Uint8Array(9);
    let sz=0;
    for(const a of A)for(const b of B){const d=sub[a][b];if(!mask[d]){mask[d]=1;sz++;counts[red[d]]++}}
    return {sz,counts};
  }
  let tested=0,valid=0,min=81,equality=0,untranslatedEquality=0;
  for(const h of [1,3])for(let k=1;k<9;k++){
    const rows=[];
    for(let i=0;i<8;i++)for(let j=0;j<8;j++){
      const ep=bits(i),eta=bits(j),sum=v=>v.reduce((a,b)=>a+b,0);
      if(add[mult(high[k],sum(eta))][sub[high[1]][mult(high[h],sum(ep))]]!==0)continue;
      const a=[],b=[0];
      for(let t=0;t<3;t++){
        const next=sub[add[b[t]][add[lift[1]][mult(high[k],eta[t])]]][mult(high[h],ep[(t+1)%3])];
        if(t===2){if(next!==0)throw Error("cycle recurrence failure")}else b.push(next);
      }
      for(let t=0;t<3;t++)a.push(add[b[t]][mult(high[h],ep[t])]);
      rows.push({i,j,a,b});
    }
    for(const r0 of rows)for(const r1 of rows)for(const r2 of rows)for(let z=0;z<9;z++){
      tested++;
      const epOr=r0.i|r1.i|r2.i,epAnd=r0.i&r1.i&r2.i,etaOr=r0.j|r1.j|r2.j,etaAnd=r0.j&r1.j&r2.j;
      if(epOr===0||epAnd===7||etaOr===0||etaAnd===7)continue;
      valid++;
      const offsets=[0,lift[3],add[lift[6]][high[z]]],rs=[r0,r1,r2],A=[],B=[];
      for(let y=0;y<3;y++)for(let x=0;x<3;x++){
        A.push(add[rs[y].a[x]][offsets[y]]);
        B.push(add[rs[y].b[x]][offsets[y]]);
        if(red[A.at(-1)]!==x+3*y||red[B.at(-1)]!==x+3*y)throw Error("not section");
      }
      const {sz,counts}=support(A,B);
      if(counts[0]!==2||counts[1]!==2)throw Error("normalization failure");
      min=Math.min(min,sz);
      if(sz===25){equality++;if(!counts.includes(1))untranslatedEquality++}
      if(sz<25||sz===25&&!counts.includes(1))throw Error("cross theorem failure");
    }
  }
  const free=V.filter(x=>![0,1,3].includes(x));
  const box=lift.slice();
  const key=f=>f.join(",");
  function normalize(A){
    const by=new Array(9);for(const a of A){if(by[red[a]]!==undefined)throw Error("bad diagonal");by[red[a]]=a}
    const b0=by[0],s1=sub[sub[by[1]][b0]][lift[1]],s2=sub[sub[by[3]][b0]][lift[3]];
    return key(by.map((a,i)=>sub[sub[sub[a][b0]][mult(s1,i%3)]][mult(s2,Math.floor(i/3))]));
  }
  const orbit=new Set();
  for(let u=1;u<9;u++)for(let v=1;v<9;v++){
    if(((u%3)*Math.floor(v/3)-Math.floor(u/3)*(v%3))%3===0)continue;
    const A=V.map(i=>add[mult(lift[u],i%3)][mult(lift[v],Math.floor(i/3))]);
    for(const a of A)orbit.add(normalize(A.map(x=>sub[x][a])));
  }
  let diag=0,eq=0,diagMin=81;const profiles={};
  for(let index=0;index<9**6;index++){
    let n=index;const A=box.slice();
    for(const i of free){A[i]=add[lift[i]][high[n%9]];n=Math.floor(n/9)}
    const {sz,counts}=support(A,A);diag++;diagMin=Math.min(diagMin,sz);
    if(sz<25)throw Error("diagonal violation");
    if(sz===25){
      eq++;if(!orbit.has(key(A)))throw Error("not affine box");
      const profile=[counts[1],counts[3],counts[4],counts[7]].sort((a,b)=>a-b).join(",");
      profiles[profile]=(profiles[profile]||0)+1;
    }
  }
  if(eq!==orbit.size)throw Error("orbit count mismatch");
  return {tested,valid,min,equality,untranslatedEquality,diag,eq,diagMin,orbit:orbit.size,profiles};
}

function layerCheck(){
  const X=[...Array(243).keys()];
  const xyz=a=>[a%9,Math.floor(a/9)%9,Math.floor(a/81)];
  const enc=(x,y,z)=>((x%9+9)%9)+9*((y%9+9)%9)+81*((z%3+3)%3);
  const pts=X.map(xyz), sub=pts.map(([x,y,z])=>pts.map(([a,b,c])=>enc(x-a,y-b,z-c)));
  const add=pts.map(([x,y,z])=>pts.map(([a,b,c])=>enc(x+a,y+b,z+c)));
  const red=X.map(a=>a%3+3*(Math.floor(a/9)%3));
  const bit=X.map(a=>1n<<BigInt(a));
  const pc=m=>{let k=0;for(;m;m&=m-1n)k++;return k};
  function ds(A,B){const masks=Array(9).fill(0n),ss=new Set();for(const a of A)for(const b of B){const d=sub[a][b];ss.add(d);masks[red[d]]|=bit[d]}return {masks,arr:[...ss],mask:masks.reduce((a,b)=>a|b,0n)}}
  const classes=[{limits:[3,4,5],dirs:[1,3,4],entries:[]},{limits:[4,4,5,5],dirs:[1,3,4,7],entries:[]}];
  for(let n=0;n<3**8;n++){
    let t=n;const A=[0];
    for(let i=1;i<9;i++){A.push(enc(i%3,Math.floor(i/3),t%3));t=Math.floor(t/3)}
    const d=ds(A,A);
    for(const c of classes){
      const profile=c.dirs.map(i=>d.masks[i]);
      if(profile.every((m,j)=>pc(m)<=c.limits[j]))c.entries.push({n,A,profile,D:d});
    }
  }
  const out=[];
  const second=pts.map(([x,y,z])=>X.filter(s=>{const [a,b,c]=pts[s];return (a+x)%3===0&&(b+y)%3===0&&(c+z)%3===2}));
  function shifts(d){return X.map(s=>d.arr.reduce((m,x)=>m|bit[add[x][s]],0n))}
  for(const c of classes){
    const E=c.entries;const profiles=new Set(E.map(a=>a.profile.join(",")));
    const compatible=(...rs)=>c.limits.every((l,j)=>pc(rs.reduce((m,r)=>m|r.profile[j],0n))<=l);
    const triples=[];let pairs=0,distinctPairs=0;
    for(let i=0;i<E.length;i++)for(let j=i;j<E.length;j++)if(compatible(E[i],E[j])){
      pairs++;if(E[i].profile.join(",")!==E[j].profile.join(","))distinctPairs++;
      for(let k=j;k<E.length;k++)if(compatible(E[i],E[j],E[k])&&[0,1].every(d=>pc(E[i].profile[d]|E[j].profile[d]|E[k].profile[d])===c.limits[d]))triples.push([i,j,k]);
    }
    let checks=0,minimum=729,min0=729,min1=729,stats={},example=null;
    for(const t of triples){
      const arr=t.map(i=>E[i]);
      if(new Set(t).size===3)throw Error("needs second cyclic ordering");
      const [a,b,d]=arr;
      const zero=pc(a.D.mask|b.D.mask|d.D.mask);
      const D0=ds(b.A,a.A).mask, D1=shifts(ds(d.A,b.A)), D2=shifts(ds(a.A,d.A));
      let local=729;
      for(const s of X)for(const v of second[s]){
        checks++;const n=pc(D0|D1[s]|D2[v]);local=Math.min(local,n);
        if(zero+2*n<minimum){minimum=zero+2*n;example={template:arr.map(x=>x.n),shifts:[pts[s],pts[v]],zero,n}}
      }
      stats[zero+2*local]=(stats[zero+2*local]||0)+1;min0=Math.min(min0,zero);min1=Math.min(min1,local);
    }
    out.push({limits:c.limits,entries:E.length,profiles:profiles.size,pairs,distinctPairs,triples:triples.length,checks,minimum,min0,min1,stats,example});
  }
  return out;
}

console.log(JSON.stringify({cross:crossCheck(),layers:layerCheck()},null,2));
