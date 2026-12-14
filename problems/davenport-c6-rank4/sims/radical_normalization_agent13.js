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
// Independent formal-moment and radical-quotient census.
// The helpers preceding this file are from local_normalization_agent13.js.
function cloneSystem(s){const t=new Linear(s.n);t.p=s.p.slice();t.rank=s.rank;t.ok=s.ok;return t;}
function formalMoment(n){
 const {out:slots,idx}=cubicSlots(n),nv=slots.length+n,base=new Linear(nv),profiles=new Set();
 const slot=j=>n===6?Math.floor(j/2):(j<8?Math.floor(j/2):j-4);
 for(let mask=0;mask<4096;mask++){
  let xor=0;for(let j=0;j<12;j++)if(mask>>j&1)xor^=j+4;
  if(xor)continue;
  const x=Array(n).fill(0);
  for(let j=0;j<12;j++)x[slot(j)]=mod(x[slot(j)]+3-(mask>>j&1));
  const row=Array(nv+1).fill(0);
  slots.forEach(([i,j,k],t)=>row[t]=mod((i===k?1:i===j||j===k?3:6)*x[i]*x[j]*x[k]));
  for(let i=0;i<n;i++)row[slots.length+i]=x[i];
  row[nv]=mask===0?1:mask===4095?4:0;profiles.add(row.join(""));
  if(!base.add(row))throw Error("formal moments inconsistent");
 }
 const free=[];for(let i=0;i<nv;i++)if(!base.p[i])free.push(i);
 const f=free.length,forms=Array(nv);
 for(let i=nv-1;i>=0;i--){
  const v=Array(f+1).fill(0);
  if(!base.p[i])v[free.indexOf(i)]=1;
  else{
   v[f]=base.p[i][nv];
   for(let j=i+1;j<nv;j++)if(base.p[i][j])for(let k=0;k<=f;k++)
    v[k]=mod(v[k]-base.p[i][j]*forms[j][k]);
  }forms[i]=v;
 }
 const equations=r=>{
  const result=[];
  for(let j=0;j<n;j++)for(let k=j;k<n;k++){
   const v=Array(f+1).fill(0);
   for(let i=0;i<n;i++)if(r[i])for(let a=0;a<=f;a++)v[a]=mod(v[a]+r[i]*forms[idx[i][j][k]][a]);
   v[f]=mod(-v[f]);result.push(v);
  }
  const v=Array(f+1).fill(0);
  for(let i=0;i<n;i++)if(r[i])for(let a=0;a<=f;a++)v[a]=mod(v[a]+r[i]*forms[slots.length+i][a]);
  v[f]=mod(-v[f]);result.push(v);return result;
 };
 return {n,nv,rank:base.rank,profileCount:profiles.size,f,equations};
}
function imposeEquations(s,eq){for(const r of eq)if(!s.add(r.slice()))return false;return true;}
function radicalCandidates(q,target,basis){
 const result=[];
 for(let z=1;z<5**basis.length;z++){
  const cs=dec(basis.length,z),r=Array(q.n).fill(0);r[target]=1;
  basis.forEach((v,i)=>r[v]=mod(-cs[i]));
  const eq=q.equations(r),s=new Linear(q.f);
  if(imposeEquations(s,eq))result.push({z,r,eq,s});
 }return result;
}
function radicalLines6(q){
 const result=[];
 for(let z=1;z<15625;z++){
  const r=dec(6,z),p=r.findIndex(x=>x);if(r[p]!==1)continue;
  const eq=q.equations(r),s=new Linear(q.f);
  if(imposeEquations(s,eq))result.push({r,p,eq,s});
 }return result;
}
function slotNormalize(y){
 const m=Array.from({length:4},(_,j)=>y.map(v=>v[j])),q=rref(m);
 if(q.rank!==4)throw Error("quotient not rank4");
 return Array.from({length:y.length},(_,i)=>q.m.map(v=>v[i]));
}
function quotient6(r,s){
 const rr=rref([r,s]).m,p=rr.map(r=>r.findIndex(x=>x)),free=[0,1,2,3,4,5].filter(i=>!p.includes(i));
 const y=Array.from({length:6},()=>Array(4).fill(0));
 free.forEach((i,j)=>{y[i][j]=1;for(let k=0;k<2;k++)y[p[k]][j]=mod(-rr[k][i]);});return y;
}
function canonThreeD(y){
 let best=null;for(const p of perms([0,1,2]))for(const f of [0,3,5,6]){
  const z=[];for(let i=0;i<3;i++){const flip=f>>i&1;z.push(y[2*p[i]+flip],y[2*p[i]+1-flip]);}
  const key=slotNormalize(z).flat().join("");if(best===null||key<best)best=key;
 }return best;
}
function radicalPlanes6(lines){
 let tested=0,passed=0,valid=0;const keys=new Set();
 for(const a of lines)for(const b of lines){
  if(a.p>=b.p||a.r[b.p])continue;tested++;
  const s=cloneSystem(a.s);if(!imposeEquations(s,b.eq))continue;passed++;
  const y=quotient6(a.r,b.r);let okay=true;
  for(let i=0;i<6;i++){
   if(y[i].every(x=>!x))okay=false;
   for(let j=0;j<i;j++){
    if(y[i].every((x,k)=>x===mod(-y[j][k])))okay=false;
    if(Math.floor(i/2)===Math.floor(j/2))for(let c=1;c<5;c++)if(y[i].every((x,k)=>x===mod(c*y[j][k])))okay=false;
   }
  }
  if(!okay)continue;valid++;keys.add(canonThreeD(y));
 }return {tested,passed,valid,canonical:keys.size,keys:[...keys].sort()};
}
function canonTwoD(y){
 let best=null;
 for(let swap=0;swap<2;swap++)for(const f of [0,3,5,6])for(let rev=0;rev<4;rev++){
  const z=[];
  for(let i=0;i<2;i++){const flip=f>>i&1,ri=i^swap;z.push(y[2*ri+flip],y[2*ri+1-flip]);}
  for(let q=0;q<2;q++){const p=q^(f>>2&1),flip=rev>>q&1;z.push(y[4+2*p+flip],y[4+2*p+1-flip]);}
  const key=slotNormalize(z).flat().join("");if(best===null||key<best)best=key;
 }return best;
}
function vectorCode(v){let z=0;for(let i=v.length-1;i>=0;i--)z=z*5+v[i];return z;}
function validSlot(i,z,ys){
 if(!z)return false;const x=dec(4,z);
 for(let j=0;j<i;j++)if(ys[j]){
  const y=dec(4,ys[j]);
  if(x.every((v,k)=>v===mod(-y[k])))return false;
  const same=(i<2&&j<2)||(i>=2&&i<4&&j>=2&&j<4)||(i>=4&&j>=4);
  if(same&&z!==ys[j])for(let c=2;c<5;c++)if(x.every((v,k)=>v===mod(c*y[k])))return false;
 }return true;
}
function radicalTwoCensus(q,mode){
 const ys=[1,5,25,125,0,0,0,0],keys=new Set(),tested=[0,0,0,0],passed=[0,0,0,0];let full=0;
 const candidates=mode===4?[4,5,6,7].map(i=>radicalCandidates(q,i,[0,1,2,3])):[5,6,7].map(i=>radicalCandidates(q,i,[0,1,2,4]));
 function extend(depth,system){
  if(depth===candidates.length){
   full++;if(ys[4]===ys[5]&&ys[6]===ys[7])return;
   keys.add(canonTwoD(ys.map(z=>dec(4,z))));return;
  }
  const pos=(mode===4?4:5)+depth;
  for(const c of candidates[depth]){
   if(!validSlot(pos,c.z,ys))continue;
   if(mode===4&&pos===5&&c.z<=ys[4])continue;
   if(pos===7&&c.z<ys[6])continue;
   tested[depth]++;const s=cloneSystem(system);if(!imposeEquations(s,c.eq))continue;
   passed[depth]++;ys[pos]=c.z;extend(depth+1,s);ys[pos]=0;
  }
 }
 if(mode===4)extend(0,new Linear(q.f));
 else{
  ys[4]=125;
  for(const c of radicalCandidates(q,3,[0,1,2])){
   if(c.z%25===0||!validSlot(3,c.z,ys))continue;
   ys[3]=c.z;extend(0,c.s);
  }
 }
 return {mode,tested,passed,full,canonical:keys.size,keys:[...keys].sort()};
}
const formal6=formalMoment(6),formal8=formalMoment(8);
const lines6=radicalLines6(formal6);
const tripleDouble=radicalPlanes6(lines6);
const twoDouble4=radicalTwoCensus(formal8,4);
const twoDouble3=radicalTwoCensus(formal8,3);
const compact=s=>({n:s.n,nv:s.nv,rank:s.rank,profiles:s.profileCount,free:s.f});
console.log(JSON.stringify({formal6:compact(formal6),formal8:compact(formal8),radicalLines:lines6.length,tripleDouble,twoDouble4,twoDouble3},null,2));
