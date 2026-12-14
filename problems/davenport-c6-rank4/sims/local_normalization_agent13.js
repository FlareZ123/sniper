// Independent local normalization and symmetry certificate for initial C10^4 census.
// Scalar F5 arithmetic; no imported candidate search implementation or result tables.
const P=5, inverse=[0,1,3,2,4];
const mod=x=>((x%P)+P)%P;
const unit=(d,i)=>Array.from({length:d},(_,j)=>+(i===j));
const dec=(d,n)=>Array.from({length:d},()=>{const r=n%P;n=Math.floor(n/P);return r;});
const rowKey=r=>r.flat().join("");
function rref(m,ncols=m[0].length){
  m=m.map(r=>r.slice());let rank=0;
  for(let col=0;col<ncols&&rank<m.length;col++){
    let p=rank;while(p<m.length&&!m[p][col])p++;
    if(p===m.length)continue;
    [m[p],m[rank]]=[m[rank],m[p]];
    const s=inverse[m[rank][col]];m[rank]=m[rank].map(v=>mod(v*s));
    for(let i=0;i<m.length;i++)if(i!==rank&&m[i][col]){
      const t=m[i][col];m[i]=m[i].map((v,j)=>mod(v-t*m[rank][j]));
    }rank++;
  }return {m,rank};
}
function normalize(r){
  const d=r[0].length, m=Array.from({length:d},(_,j)=>r.map(v=>v[j]));
  const a=rref(m);
  if(a.rank!==d)throw Error("row has wrong rank");
  return Array.from({length:4},(_,i)=>a.m.map(v=>v[i]));
}
function admissible(r){
  let pairs=0;const d=r[0].length;
  for(let i=0;i<4;i++){
    if(r[i].every(x=>!x))return false;
    for(let j=0;j<i;j++){
      if(r[i].every((x,k)=>x===r[j][k])){if(++pairs>1)return false;}
      else for(let s=2;s<P;s++)if(r[i].every((x,k)=>x===mod(s*r[j][k])))return false;
    }
  }return true;
}
class Linear {
  constructor(n){this.n=n;this.p=Array(n);this.rank=0;this.ok=true;}
  add(a){
    if(!this.ok)return false;
    for(let j=0;j<this.n;j++)if(a[j]){
      if(!this.p[j]){
        const v=inverse[a[j]];
        for(let k=j;k<=this.n;k++)a[k]=mod(a[k]*v);
        this.p[j]=a;this.rank++;return true;
      }
      const v=a[j],b=this.p[j];
      for(let k=j;k<=this.n;k++)a[k]=mod(a[k]-v*b[k]);
    }
    return this.ok=a[this.n]===0;
  }
}
function cubicSlots(d){
  let out=[],idx=Array.from({length:d},()=>Array.from({length:d},()=>Array(d)));
  for(let i=0;i<d;i++)for(let j=i;j<d;j++)for(let k=j;k<d;k++){
    const n=out.length;out.push([i,j,k]);
    for(const a of [[i,j,k],[i,k,j],[j,i,k],[j,k,i],[k,i,j],[k,j,i]])idx[a[0]][a[1]][a[2]]=n;
  }return {out,idx};
}
function g1(r){
  const d=r[0].length,{out,idx}=cubicSlots(d),s=new Linear(out.length);
  for(let i=0;i<4;i++)for(let j=i+1;j<4;j++)for(let k=j+1;k<4;k++){
    const a=Array(out.length+1).fill(0);a[out.length]=1;
    for(let x=0;x<d;x++)for(let y=0;y<d;y++)for(let z=0;z<d;z++)
      a[idx[x][y][z]]=mod(a[idx[x][y][z]]+r[i][x]*r[j][y]*r[k][z]);
    s.add(a);
  }return s;
}
function makeRows2(){
  const m=new Map(),e0=unit(2,0),e1=unit(2,1);
  for(let a=1;a<25;a++)for(let b=1;b<25;b++){
    const r=[e0,e1,dec(2,a),dec(2,b)];if(admissible(r))m.set(rowKey(r),r);
  }
  for(let a=1;a<25;a++){const r=[e0,e0,e1,dec(2,a)];if(admissible(r))m.set(rowKey(r),r);}
  return [...m.values()].sort((a,b)=>rowKey(a).localeCompare(rowKey(b)));
}
function makeRows3(){
  const m=new Map(),weights={};
  for(let n=1;n<625;n++){
    const rel=dec(4,n),first=rel.find(x=>x);if(first!==1)continue;
    const support=rel.map((x,i)=>x?i:-1).filter(x=>x>=0);
    if(support.length<2)continue;
    if(support.length===2&&mod(rel.reduce((a,b)=>a+b,0))!==0)continue;
    const p=support[support.length-1],r=[],free=[0,1,2,3].filter(i=>i!==p);
    for(let i=0;i<4;i++)r.push(i!==p?unit(3,free.indexOf(i)):free.map(j=>mod(-rel[j]*inverse[rel[p]])));
    if(!admissible(r))throw Error("kernel criterion is insufficient");
    const q=normalize(r);m.set(rowKey(q),q);weights[support.length]=(weights[support.length]||0)+1;
  }
  return {rows:[...m.values()].sort((a,b)=>rowKey(a).localeCompare(rowKey(b))),weights};
}
function perms(a){
  if(!a.length)return [[]];
  return a.flatMap((v,i)=>perms(a.filter((_,j)=>i!==j)).map(p=>[v,...p]));
}
function action(rows,ps){
  const ids=new Map(rows.map((r,i)=>[rowKey(r),i]));
  return rows.map(r=>ps.map(p=>{
    const k=ids.get(rowKey(normalize(p.map(i=>r[i]))));
    if(k===undefined)throw Error("local action escaped census");return k;
  }));
}
function group96(ps){
  const ids=new Map(ps.map((p,i)=>[p.join(),i])),g=[];
  for(let a=0;a<24;a++)for(let b=0;b<24;b++){
    if(!ps[a].every((v,i)=>(v^ps[a][0])===(ps[b][i]^ps[b][0])))continue;
    const q=ps[a].map(v=>v^ps[b][0]),c=ids.get(q.join());
    if(c===undefined)throw Error("bad affine permutation");
    g.push([a,b,c]);
  }return g;
}
function cross(A,B,C){
  const d=A[0].length,e=B[0].length,f=C[0].length,n=d*e*f,s=new Linear(n);
  const add=(a,i,j,k)=>{for(let x=0;x<d;x++)if(A[i][x])for(let y=0;y<e;y++)if(B[j][y])for(let z=0;z<f;z++)if(C[k][z]){
    const p=(x*e+y)*f+z;a[p]=mod(a[p]+A[i][x]*B[j][y]*C[k][z]);}};
  for(let i=0;i<4;i++)for(let j=0;j<4;j++){
    const a=Array(n+1).fill(0);a[n]=1;add(a,i,j,i^j);if(!s.add(a))return s;
  }
  for(let j=0;j<4;j++)for(let k=0;k<4;k++){
    const a=Array(n+1).fill(0);a[n]=2;for(let h=0;h<4;h++)add(a,h,j^h,k^h);if(!s.add(a))return s;
  }return s;
}
function pairs(d){
  const seen=new Set(),out=[];
  for(let i=0;i<4;i++)if(!seen.has(i)){out.push([i,i^d]);seen.add(i);seen.add(i^d);}
  return out;
}
function g4(X,Y,Z){
  const dx=X[0].length,dy=Y[0].length,dz=Z[0].length;
  const nx=dx*(dx+1)/2,nz=dz*(dz+1)/2,off=dy*nx,n=off+dy*nz,s=new Linear(n);
  const id=(d,i,j)=>{if(i>j)[i,j]=[j,i];return i*d-i*(i-1)/2+j-i;};
  const add=(a,R,i,j,k,start,d,nd)=>{
    for(let u=0;u<d;u++)for(let v=0;v<d;v++)for(let w=0;w<dy;w++){
      const p=start+w*nd+id(d,u,v);a[p]=mod(a[p]+R[i][u]*R[j][v]*Y[k][w]);
    }};
  for(let d=1;d<4;d++)for(let k=0;k<4;k++)for(let q=0;q<2;q++){
    const a=Array(n+1).fill(0);a[n]=1;
    const p=pairs(d),[i,j]=p[q],[l,r]=p[1^q^+(k!==0&&k!==d)];
    add(a,X,i,j,k,0,dx,nx);add(a,Z,l,r,k^d,off,dz,nz);
    if(!s.add(a))return s;
  }return s;
}
function census333(rows,act,g){
  let total=0,crossOK=0,passed=0,Kassign=0,hist={},keys=[];
  for(let a=0;a<rows.length;a++)for(let b=a;b<rows.length;b++)for(let c=b;c<rows.length;c++){
    const key=[a,b,c];let canonical=true;
    for(const [p,q,r] of g){
      const x=[act[a][p],act[b][q],act[c][r]].sort((u,v)=>u-v);
      if(x[0]<a||(x[0]===a&&(x[1]<b||(x[1]===b&&x[2]<c)))){canonical=false;break;}
    }
    if(!canonical)continue;total++;
    const s=cross(rows[a],rows[b],rows[c]);if(!s.ok)continue;crossOK++;
    const gs=[g4(rows[b],rows[a],rows[c]),g4(rows[a],rows[b],rows[c]),g4(rows[a],rows[c],rows[b])];
    if(gs.some(s=>!s.ok))continue;
    passed++;const free=s.n-s.rank,grank=Math.max(...gs.map(s=>s.rank)),gfree=gs[0].n-grank;
    const hk=free+","+gfree;hist[hk]=(hist[hk]||0)+1;Kassign+=5**free;keys.push(key);
  }return {total,crossOK,passed,Kassign,hist,keys};
}
function census233(A,B,ta,tb,g){
  let localA=0,total=0,crossOK=0,passed=0,Kassign=0,hist={};
  for(let a=0;a<A.length;a++){
    if(Math.min(...ta[a])!==a)continue;localA++;
    for(let b=0;b<B.length;b++)for(let c=b;c<B.length;c++){
      let canonical=true;
      for(const [p,q,r] of g)if(ta[a][p]===a){
        let x=tb[b][q],y=tb[c][r];if(x>y)[x,y]=[y,x];
        if(x<b||(x===b&&y<c)){canonical=false;break;}
      }
      if(!canonical)continue;total++;
      const s=cross(A[a],B[b],B[c]);if(!s.ok)continue;crossOK++;
      const gs=[g4(B[b],A[a],B[c]),g4(A[a],B[b],B[c]),g4(A[a],B[c],B[b])];
      if(gs.some(s=>!s.ok))continue;passed++;
      const free=s.n-s.rank,hk=free+","+(gs[0].n-gs[0].rank);
      hist[hk]=(hist[hk]||0)+1;Kassign+=5**free;
    }
  }return {localA,total,crossOK,passed,Kassign,hist};
}
function fullSolution(s){
 if(!s.ok||s.rank!==s.n)throw Error("not a unique solution");
 const x=Array(s.n).fill(0);
 for(let i=s.n-1;i>=0;i--){
  let z=s.p[i][s.n];for(let j=i+1;j<s.n;j++)z-=s.p[i][j]*x[j];
  x[i]=mod(z);
 }return x;
}
function census22(rows,act,g){
 const free=Array.from({length:4},(_,i)=>unit(4,i)),survivors=[];
 for(let a=0;a<rows.length;a++)for(let b=a;b<rows.length;b++){
  const s=cross(rows[a],rows[b],free);
  if(s.ok)survivors.push({a,b,rank:s.rank,k:fullSolution(s)});
 }
 const orbitKeys=new Set();
 for(const {a,b} of survivors){
  let key=null;
  for(const [p,q] of g){
   const xy=[act[a][p],act[b][q]].sort((u,v)=>u-v);
   if(!key||xy[0]<key[0]||(xy[0]===key[0]&&xy[1]<key[1]))key=xy;
  }orbitKeys.add(key.join(","));
 }
 const representative=[[1,0],[0,1],[2,4],[3,3]],s=cross(representative,representative,free),v=fullSolution(s);
 return {tested:rows.length*(rows.length+1)/2,count:survivors.length,
  ranks:[...new Set(survivors.map(s=>s.rank))],orbits:orbitKeys.size,
  representativeK:Array.from({length:4},(_,k)=>[v[k],v[4+k],v[8+k],v[12+k]])};
}
const rows2=makeRows2(),r3=makeRows3(),rows3=r3.rows,ps=perms([0,1,2,3]),g=group96(ps);
const act2=action(rows2,ps),act3=action(rows3,ps);
const counts={rows2:rows2.length,rows3:rows3.length,relationWeights:r3.weights,group:g.length,
  localOrbits2:act2.filter((a,i)=>Math.min(...a)===i).length,
  localOrbits3:act3.filter((a,i)=>Math.min(...a)===i).length,
  g1Ranks:{}};
for(const [d,rows] of [[2,rows2],[3,rows3]])for(const r of rows){
  const s=g1(r);if(!s.ok)throw Error("unexpected local G1 obstruction");
  const k=d+":"+s.rank;counts.g1Ranks[k]=(counts.g1Ranks[k]||0)+1;
}
const result={local:counts,twoPlanes:census22(rows2,act2,g),mixed:census233(rows2,rows3,act2,act3,g),three:census333(rows3,act3,g)};
delete result.three.keys;
console.log(JSON.stringify(result,null,2));
