"use strict";
/*
Agent13 independent small terminal certificate, C10^4 family B.
No network, package, native extension, floating-point approximation or pair DFS.
Run: node small_double_terminal_agent13.js
Optional: --emit-witnesses (full reconstructible row-combination certificate).
Optional: --rebuild-initial (rebuild both radical charts and compare exact keys).

Scope: The complete initial key sets are independently reconstructed scalar-F5
radical quotient outputs. The terminal implications assume actual A/B fibers
are constant. The common-W result additionally assumes all actual C labels lie
in its initial 3-space. The rank4-AB support reduction uses the stated Rado and
constant-duplicate-pair arguments; the script checks their finite premises and
all subsequent affine and product-image contradictions. The remaining seven
rank3-AB exceptional support branches are reported, not silently accepted.

For each inconsistent moment system, a sparse F5 row combination is generated,
then checked separately against the original input rows to give (0,...,0,1).
For four consistent common-W systems, a covector is checked to annihilate all
C labels and take value1 on the required C-pair total. These are exact scalar
certificates; this source does not claim that its entire computation is a Lean
kernel proof. Slots [a,a',b,b',C0,C1,C2,C3] expand to duplicate A/B labels.
Vector code is x+5y+25z+125w. Initial keys use four coordinate digits per slot.
*/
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



function physicalMoment(slots){
 const labels=slots.length===8?[slots[0],slots[0],slots[1],slots[1],slots[2],slots[2],slots[3],slots[3],...slots.slice(4)]:slots.flatMap(x=>[x,x]);
 const c=Array(4).fill(0);for(const y of labels)for(let k=0;k<4;k++)c[k]=mod(c[k]+3*y[k]);
 const {out}=cubicSlots(4),s=new Linear(24);
 for(let mask=0;mask<4096;mask++){
  let xor=0;for(let j=0;j<12;j++)if(mask>>j&1)xor^=j+4;if(xor)continue;
  const x=c.slice();for(let j=0;j<12;j++)if(mask>>j&1)for(let k=0;k<4;k++)x[k]=mod(x[k]-labels[j][k]);
  const a=Array(25).fill(0);out.forEach(([i,j,k],t)=>a[t]=mod((i===k?1:i===j||j===k?3:6)*x[i]*x[j]*x[k]));
  for(let k=0;k<4;k++)a[20+k]=x[k];a[24]=mask===0?1:mask===4095?4:0;
  if(!s.add(a))throw Error("physical centered system inconsistent");
 }return s;
}
function forcedCubic(s,y){
 const {out}=cubicSlots(4),a=Array(25).fill(0);
 out.forEach(([i,j,k],t)=>a[t]=mod((i===k?1:i===j||j===k?3:6)*y[i]*y[j]*y[k]));
 for(let i=0;i<24;i++)if(a[i]&&s.p[i]){
  const z=a[i];for(let j=i;j<25;j++)a[j]=mod(a[j]-z*s.p[i][j]);
 }
 return a.slice(0,24).some(x=>x)?null:mod(-a[24]);
}
function diagCensus(keys){
 const hist={},qHist={},results=[];
 for(const key of keys){
  const slots=Array.from({length:8},(_,i)=>Array.from(key.slice(4*i,4*i+4),Number)),s=physicalMoment(slots);
  const values=slots.slice(0,4).map(y=>forcedCubic(s,y)),nonzero=values.filter(x=>x!==null&&x!==0).length;
  hist[nonzero]=(hist[nonzero]||0)+1;qHist[24-s.rank]=(qHist[24-s.rank]||0)+1;
  results.push({tuple:slots.map(vectorCode),diag:values,free:24-s.rank});
 }return {hist,qHist,results};
}



function monomialsTo(degree){
 const ex=[];for(let a=0;a<=degree;a++)for(let b=0;b<=degree-a;b++)for(let c=0;c<=degree-a-b;c++)for(let d=0;d<=degree-a-b-c;d++)ex.push([a,b,c,d]);
 return ex;
}
function parameterize(s){
 const free=[];for(let i=0;i<s.n;i++)if(!s.p[i])free.push(i);
 const f=free.length,forms=Array(s.n);
 for(let i=s.n-1;i>=0;i--){
  const v=Array(f+1).fill(0);
  if(!s.p[i])v[free.indexOf(i)]=1;
  else{v[f]=s.p[i][s.n];for(let j=i+1;j<s.n;j++)if(s.p[i][j])for(let k=0;k<=f;k++)v[k]=mod(v[k]-s.p[i][j]*forms[j][k]);}
  forms[i]=v;
 }return {f,forms};
}
function punctureDomain(tuple,g){
 const slots=tuple.map(z=>dec(4,z)),labels=[slots[0],slots[0],slots[1],slots[1],slots[2],slots[2],slots[3],slots[3],...slots.slice(4)];
 const ex=monomialsTo(3),idx=new Map(ex.map((a,i)=>[a.join(),i])),base=new Linear(ex.length),sum=Array(4).fill(0);
 const value=(e,v)=>e.reduce((s,d,i)=>mod(s*v[i]**d),1);
 for(let i=0;i<12;i++)if(i!==g)for(let k=0;k<4;k++)sum[k]=mod(sum[k]+labels[i][k]);
 for(let mask=0;mask<4096;mask++){
  if(mask>>g&1)continue;let xor=0;for(let j=0;j<12;j++)if(mask>>j&1)xor^=j+4;if(xor)continue;
  const point=Array(4).fill(0);for(let j=0;j<12;j++)if(mask>>j&1)for(let k=0;k<4;k++)point[k]=mod(point[k]-labels[j][k]);
  const row=ex.map(e=>value(e,point));row.push(mask===0?1:0);if(!base.add(row))throw Error("absent system inconsistent");
 }
 const {f,forms}=parameterize(base),result=[];
 const reduced=coeff=>{
  const r=Array(f+1).fill(0);
  for(let i=0;i<35;i++)if(coeff[i])for(let j=0;j<=f;j++)r[j]=mod(r[j]+coeff[i]*forms[i][j]);
  r[f]=mod(-r[f]);return r;
 };
 for(let z=0;z<625;z++){
  const zz=dec(4,z),center=sum.map((v,i)=>mod(-3*(v+zz[i]))),s=new Linear(f);let okay=true;
  for(let j=0;j<35;j++)if(ex[j].reduce((a,b)=>a+b,0)===2){
   const coeff=Array(35).fill(0);coeff[j]=1;
   for(let i=0;i<4;i++){const e=ex[j].slice();e[i]++;coeff[idx.get(e.join())]=mod(coeff[idx.get(e.join())]+e[i]*center[i]);}
   if(!s.add(reduced(coeff))){okay=false;break;}
  }
  if(okay&&s.add(reduced(ex.map(e=>value(e,center)))))result.push(z);
 }
 return {g,baseRank:base.rank,free:f,domain:result};
}



function normalizeToSpace(slots,generators){
 const basis=[];
 for(const v of generators){if(rref([...basis,v]).rank>basis.length)basis.push(v);}
 const d=basis.length;
 for(let i=0;i<4;i++){const e=unit(4,i);if(rref([...basis,e]).rank>basis.length)basis.push(e);if(basis.length===4)break;}
 return {d,ys:slotNormalize([...basis,...slots]).slice(4)};
}
function multiplyFixed(ys,indices,masses){
 const pow=[1,5,25,125];let f=new Map([[0,1]]);
 for(let a=0;a<indices.length;a++)for(let copy=0;copy<masses[a];copy++){
  const y=ys[indices[a]],next=new Map();
  for(const [code,c] of f)for(let j=0;j<4;j++)if(y[j]&&Math.floor(code/pow[j])%5<4){
   const key=code+pow[j],v=mod((next.get(key)||0)+c*y[j]);if(v)next.set(key,v);else next.delete(key);
  }f=next;
 }return f;
}
function fixedSpaceImage(ys,indices,masses,d,degree){
 const f=multiplyFixed(ys,indices,masses),hs=[];
 for(let code=0;code<5**d;code++){
  const e=dec(d,code);if(e.reduce((a,b)=>a+b,0)===degree)hs.push([...e,...Array(4-d).fill(0)]);
 }
 const {out}=cubicSlots(4);
 return out.map(t=>{
  const target=[4,4,4,4];for(const k of t)target[k]--;
  return hs.map(h=>{const diff=target.map((v,i)=>v-h[i]);return diff.some(x=>x<0)?0:(f.get(vectorCode(diff))||0);});
 });
}
function momentImageRows(ys,image){
 const labels=[ys[0],ys[0],ys[1],ys[1],ys[2],ys[2],ys[3],ys[3],...ys.slice(4)],center=Array(4).fill(0),{out}=cubicSlots(4),nh=image[0].length,rows=[];
 for(const y of labels)for(let j=0;j<4;j++)center[j]=mod(center[j]+3*y[j]);
 for(let mask=0;mask<4096;mask++){
  let xor=0;for(let j=0;j<12;j++)if(mask>>j&1)xor^=j+4;if(xor)continue;
  const x=center.slice();for(let j=0;j<12;j++)if(mask>>j&1)for(let k=0;k<4;k++)x[k]=mod(x[k]-labels[j][k]);
  const row=Array(nh+5).fill(0);
  out.forEach(([i,j,k],t)=>{
   const v=mod((i===k?1:i===j||j===k?3:6)*x[i]*x[j]*x[k]);
   for(let h=0;h<nh;h++)row[h]=mod(row[h]+v*image[t][h]);
  });
  for(let j=0;j<4;j++)row[nh+j]=x[j];row[nh+4]=mask===0?1:mask===4095?4:0;rows.push(row);
 }return rows;
}
function solveRows(rows){const s=new Linear(rows[0].length-1);for(const r of rows)if(!s.add(r.slice()))break;return s;}
function singleFiberImageTests(record){
 const slots=record.tuple.map(z=>dec(4,z)),{d,ys}=normalizeToSpace(slots,record.domain.map(z=>dec(4,z)));
 const indices=[0,1,2,3,4+record.fixed[0],4+record.constantIndex],passing=[];
 for(const m of record.masses){
  const image=fixedSpaceImage(ys,indices,[...m.ab,m.c,m.d],d,m.r),s=solveRows(momentImageRows(ys,image));
  if(s.ok)passing.push({...m,imageRank:rref(image).rank,free:s.n-s.rank});
 }
 return {tuple:record.tuple,fixed:record.fixed,variableIndex:record.variableIndex,constantIndex:record.constantIndex,domain:record.domain,span:d,tested:record.masses.length,passing};
}



function supportRectangles(record){
 const left=record.domains[0].domain,right=record.domains[1].domain,[li,ri]=record.variable;
 const edge=left.map(()=>right.map(()=>false));
 for(let i=0;i<left.length;i++)for(let j=0;j<right.length;j++){
  const t=record.tuple.slice();t[4+li]=left[i];t[4+ri]=right[j];
  try{physicalMoment(t.map(z=>dec(4,z)));edge[i][j]=true;}catch(e){if(!String(e).includes("inconsistent"))throw e;}
 }
 const initLeft=left.indexOf(record.tuple[4+li]),initRight=right.indexOf(record.tuple[4+ri]),sets=new Map();
 for(let mask=0;mask<2**left.length;mask++)if(mask>>initLeft&1){
  const rids=right.map((_,j)=>j).filter(j=>left.every((_,i)=>!(mask>>i&1)||edge[i][j]));
  if(!rids.includes(initRight))continue;
  const lids=left.map((_,i)=>i).filter(i=>rids.every(j=>edge[i][j]));
  const key=lids.join()+"/"+rids.join();if(sets.has(key))continue;
  const l=lids.map(i=>left[i]),r=rids.map(i=>right[i]),points=[record.tuple[4+record.fixed[0]],...l,...r].map(z=>dec(4,z));
  sets.set(key,{left:l,right:r,rank:rref(points).rank});
 }
 return {tuple:record.tuple,k:record.k,fixed:record.fixed,variable:record.variable,edges:edge.reduce((s,r)=>s+r.filter(x=>x).length,0),rectangles:[...sets.values()]};
}



function singleFiberMasses(record){
 const left=record.rectangle.left,right=record.rectangle.right;
 const constantSide=left.length===1?0:1,domain=constantSide===0?right:left;
 const variableIndex=record.variable[1-constantSide],constantIndex=record.variable[constantSide];
 const y=record.tuple.map(z=>dec(4,z)),c=y[4+record.fixed[0]],d=y[4+constantIndex],e=y[4+variableIndex];
 const q=physicalMoment(y),caps=y.slice(0,4).map(v=>{const z=forcedCubic(q,v);return z!==null&&z!==0?1:2;});
 const cv=forcedCubic(q,c),dv=forcedCubic(q,d),ccap=cv!==null&&cv!==0?1:2,dcap=dv!==null&&dv!==0?1:3;
 const dirs=domain.map(z=>dec(4,z)).map(v=>v.map((x,j)=>mod(x-e[j]))),dirRank=rref(dirs).rank;
 let tested=0;const masses=[];
 for(let a=0;a<=caps[0];a++)for(let b=0;b<=caps[1];b++)for(let f=0;f<=caps[2];f++)for(let g=0;g<=caps[3];g++)for(let h=0;h<=ccap;h++)for(let k=0;k<=dcap;k++){
  const ns=[a,b,f,g],r=13-a-b-f-g-h-k;if(r<0||r>12)continue;tested++;
  const target=Array(4).fill(0);
  for(let j=0;j<4;j++){
   for(let i=0;i<4;i++)target[j]=mod(target[j]-2*(ns[i]+1)*y[i][j]);
   target[j]=mod(target[j]-2*(h+1)*c[j]-(2*k+1)*d[j]-(2*r+1)*e[j]);
  }
  if(rref([...dirs,target]).rank!==dirRank)continue;
  masses.push({ab:ns,c:h,d:k,r});
 }
 return {tuple:record.tuple,k:record.k,fixed:record.fixed,variableIndex,constantIndex,domain,caps,ccap,dcap,tested,masses};
}



function twoPointActualCounts(record){
 const slots=record.tuple.map(z=>dec(4,z)),q=physicalMoment(slots),c=slots[4+record.fixed[0]];
 const caps=slots.slice(0,4).map(v=>{const x=forcedCubic(q,v);return x!==null&&x!==0?1:2;});
 const cv=forcedCubic(q,c),ccap=cv!==null&&cv!==0?1:2;
 const values=[...record.rectangle.left,...record.rectangle.right].map(z=>dec(4,z)),by=new Map();let variableProfiles=0;
 for(let a=0;a<10;a++)for(let b=0;b<10;b++)for(let f=0;f<10;f++)for(let g=0;g<10;g++){
  if((a+b)%2!==1||(f+g)%2!==1||(a>=5&&b>=5)||(f>=5&&g>=5))continue;
  const n=[a,b,f,g],total=a+b+f+g,v=[0,0,0,0];for(let i=0;i<4;i++)for(let j=0;j<4;j++)v[j]=mod(v[j]+n[i]*values[i][j]);
  const key=total+":"+v.join();if(!by.has(key))by.set(key,[]);by.get(key).push(n);variableProfiles++;
 }
 const passing=[];let massProfiles=0;
 for(let a=0;a<=caps[0];a++)for(let b=0;b<=caps[1];b++)for(let f=0;f<=caps[2];f++)for(let g=0;g<=caps[3];g++)for(let h=0;h<=ccap;h++){
  const ns=[a,b,f,g],need=28-2*(a+b+f+g+h),target=[0,0,0,0];
  for(let j=0;j<4;j++){for(let i=0;i<4;i++)target[j]=mod(target[j]-2*(ns[i]+1)*slots[i][j]);target[j]=mod(target[j]-2*(h+1)*c[j]);}
  massProfiles++;for(const counts of by.get(need+":"+target.join())||[])passing.push({ab:ns,c:h,counts});
 }
 return {tuple:record.tuple,fixed:record.fixed,variable:record.variable,left:record.rectangle.left,right:record.rectangle.right,caps,ccap,variableProfiles,massProfiles,passing};
}



function contradictionWitness(rows){
 const n=rows[0].length-1,piv=Array(n),weights=Array(n);
 const scaleMap=(w,a)=>{for(const [i,c] of w){const z=mod(c*a);if(z)w.set(i,z);else w.delete(i);}};
 for(let r=0;r<rows.length;r++){
  const a=rows[r].slice(),w=new Map([[r,1]]);let inserted=false;
  for(let j=0;j<n;j++)if(a[j]){
   if(!piv[j]){
    const z=inverse[a[j]];for(let k=j;k<=n;k++)a[k]=mod(a[k]*z);scaleMap(w,z);
    piv[j]=a;weights[j]=w;inserted=true;break;
   }
   const z=a[j];for(let k=j;k<=n;k++)a[k]=mod(a[k]-z*piv[j][k]);
   for(const [i,c] of weights[j]){const v=mod((w.get(i)||0)-z*c);if(v)w.set(i,v);else w.delete(i);}
  }
  if(!inserted&&a[n]){
   scaleMap(w,inverse[a[n]]);return [...w].sort((a,b)=>a[0]-b[0]);
  }
 }
 return null;
}
function verifyContradiction(rows,witness){
 if(!witness)return false;
 const sum=Array(rows[0].length).fill(0);
 for(const [i,c] of witness){
  if(!Number.isInteger(i)||i<0||i>=rows.length||!Number.isInteger(c)||c<1||c>4)return false;
  for(let j=0;j<sum.length;j++)sum[j]=mod(sum[j]+c*rows[i][j]);
 }
 return sum[sum.length-1]===1&&sum.slice(0,-1).every(x=>x===0);
}
function annihilatorWitness(generators,target){
 const s=new Linear(4);for(const v of generators)s.add([...v,0]);const a=parameterize(s);
 for(let k=0;k<a.f;k++){
  const v=a.forms.map(r=>r[k]),dot=mod(v.reduce((z,x,i)=>z+x*target[i],0));
  if(!dot)continue;const w=v.map(x=>mod(x*inverse[dot]));
  if(generators.some(g=>mod(g.reduce((z,x,i)=>z+x*w[i],0))))throw Error("bad annihilator");
  if(mod(target.reduce((z,x,i)=>z+x*w[i],0))!==1)throw Error("bad normalized obstruction");
  return w;
 }
 return null;
}
function certifyCommonW(records){
 let cases=0,tested=0,inconsistent=0,consistent=0;const witnesses=[],totals=[];
 for(const record of records){
  const slots=record.tuple.map(z=>dec(4,z)),c=slots.slice(4);
  if(rref(c).rank!==3)continue;cases++;
  const {d,ys}=normalizeToSpace(slots,c);if(d!==3)throw Error("C rank mismatch");
  const caps=record.diag.map(x=>x!==null&&x!==0?1:2);
  for(let a=0;a<=caps[0];a++)for(let b=0;b<=caps[1];b++)for(let f=0;f<=caps[2];f++)for(let g=0;g<=caps[3];g++){
   const masses=[a,b,f,g],mass=a+b+f+g;if(mass<4)continue;tested++;
   const image=fixedSpaceImage(ys,[0,1,2,3],masses,3,13-mass),rows=momentImageRows(ys,image),w=contradictionWitness(rows);
   if(w){
    if(!verifyContradiction(rows,w))throw Error("common-W witness failed");
    inconsistent++;witnesses.push({tuple:record.tuple,masses,witness:w});continue;
   }
   if(!solveRows(rows).ok)throw Error("witness finder missed contradiction");consistent++;
   const target=Array(4).fill(0);
   for(let j=0;j<4;j++){for(let i=0;i<4;i++)target[j]=mod(target[j]-2*(masses[i]+1)*slots[i][j]);for(const v of c)target[j]=mod(target[j]-v[j]);}
   const annihilator=annihilatorWitness(c,target);if(!annihilator)throw Error("common-W total survived");
   totals.push({tuple:record.tuple,masses,target,annihilator});
  }
 }
 return {cases,tested,inconsistent,consistent,witnesses,totals};
}
function certifySingleFiber(records){
 const witnesses=[];let tested=0;
 for(const record of records){
  const slots=record.tuple.map(z=>dec(4,z)),{d,ys}=normalizeToSpace(slots,record.domain.map(z=>dec(4,z)));
  const indices=[0,1,2,3,4+record.fixed[0],4+record.constantIndex];
  for(const m of record.masses){
   tested++;const image=fixedSpaceImage(ys,indices,[...m.ab,m.c,m.d],d,m.r),rows=momentImageRows(ys,image),w=contradictionWitness(rows);
   if(!w||!verifyContradiction(rows,w))throw Error("single-fiber image survived or witness failed");
   witnesses.push({tuple:record.tuple,fixed:record.fixed,variableIndex:record.variableIndex,constantIndex:record.constantIndex,domain:record.domain,masses:m,witness:w});
  }
 }
 return {cases:records.length,tested,witnesses};
}

const FRESH_KEYS={"rank4":["10000100001000010101010101101004","10000100001000010101010101102443","10000100001000010101010101103332","10000100001000010101010101104221","10000100001000010101010101401004","10000100001000010101010101402413","10000100001000010101010101403322","10000100001000010101010101404231","10000100001000010101010104101324","10000100001000010101010104102142","10000100001000010101010104102233","10000100001000010101010104103142","10000100001000010101010104103233","10000100001000010101010104104324","10000100001000010101010113242233","10000100001000010101010113243142","10000100001000010101010121423233","10000100001000010101010121424324","10000100001000010101010122333142","10000100001000010101010124433332","10000100001000010101101001400140","10000100001000010101101001401004","10000100001000010101101001402413","10000100001000010101101001403322","10000100001000010101101001404231","10000100001000010101101013241324","10000100001000010101101013242233","10000100001000010101101013243142","10000100001000010101101022332233","10000100001000010101104001101004","10000100001000010101104001102443","10000100001000010101104001103332","10000100001000010101104001104221","10000100001000010101104010041004","10000100001000010101104010042443","10000100001000010101104010043332","10000100001000010101104010044221","10000100001000010101104013341334","10000100001000010101104022232223","10000100001000010101104024432443","10000100001000010101104024433332","10000100001000010101104024434221","10000100001000010101104031123112","10000100001000010101104033323332","10000100001000010101104033324221","10000100001000010101104040014001","10000100001000010101104042214221","10000100001000010101124201400140","10000100001000010101124204100410","10000100001000010101124204102142","10000100001000010101124204103233","10000100001000010101124204104324","10000100001000010101124210012142","10000100001000010101124210013233","10000100001000010101124210014324","10000100001000010101124212311231","10000100001000010101124221422142","10000100001000010101124221423233","10000100001000010101124221424324","10000100001000010101124223222322","10000100001000010101124232333233","10000100001000010101124232334324","10000100001000010101124234133413","10000100001000010101124243244324","10000100001000010101233301400140","10000100001000010101233304100410","10000100001000010101233304102142","10000100001000010101233304103233","10000100001000010101233304104324","10000100001000010101233310013233","10000100001000010101233310014324","10000100001000010101233312311231","10000100001000010101233321422142","10000100001000010101233321423233","10000100001000010101233321424324","10000100001000010101233323222322","10000100001000010101233332333233","10000100001000010101233332334324","10000100001000010101233334133413","10000100001000010101233343244324","10000100001000010101242401400140","10000100001000010101242401401004","10000100001000010101242401402413","10000100001000010101242401403322","10000100001000010101242401404231","10000100001000010101242404100410","10000100001000010101242404101324","10000100001000010101242404102233","10000100001000010101242404103142","10000100001000010101242413241324","10000100001000010101242413242233","10000100001000010101242413243142","10000100001000010101242422332233","10000100001000010101242422333142","10000100001000010101242431423142","10000100001000010101243401102443","10000100001000010101243410041004","10000100001000010101243410042443","10000100001000010101243410043332","10000100001000010101243410044221","10000100001000010101243413341334","10000100001000010101243422232223","10000100001000010101243424432443","10000100001000010101243424433332","10000100001000010101243424434221","10000100001000010101243431123112","10000100001000010101243433323332","10000100001000010101243433324221","10000100001000010101243440014001","10000100001000010101243442214221","10000100001000010101333301400140","10000100001000010101333301401004","10000100001000010101333301402413","10000100001000010101333301403322","10000100001000010101333301404231","10000100001000010101333304100410","10000100001000010101333304101324","10000100001000010101333304102233","10000100001000010101333304103142","10000100001000010101333313241324","10000100001000010101333313242233","10000100001000010101333313243142","10000100001000010101333322332233","10000100001000010101333322333142","10000100001000010101333331423142","10000100001000010101424201400140","10000100001000010101424201401004","10000100001000010101424201402413","10000100001000010101424201403322","10000100001000010101424201404231","10000100001000010101424204100410","10000100001000010101424204101324","10000100001000010101424204102233","10000100001000010101424204103142","10000100001000010101424213241324","10000100001000010101424213242233","10000100001000010101424213243142","10000100001000010101424222332233","10000100001000010101424222333142","10000100001000010101424231423142","10000100001000010104010401401234","10000100001000010104010401402323","10000100001000010104010401402412","10000100001000010104010401403323","10000100001000010104010401403412","10000100001000010104010401404001","10000100001000010104010401404234","10000100001000010104010404101004","10000100001000010104010404101132","10000100001000010104010404102143","10000100001000010104010404102304","10000100001000010104010404103232","10000100001000010104010404104243","10000100001000010104010404104321","10000100001000010104010410042143","10000100001000010104010410043232","10000100001000010104010410044321","10000100001000010104010412242333","10000100001000010104010412243442","10000100001000010104010412244001","10000100001000010104010412342323","10000100001000010104010412343412","10000100001000010104010412344001","10000100001000010104010421433232","10000100001000010104010421434321","10000100001000010104010423233412","10000100001000010104010423234001","10000100001000010104010423333442","10000100001000010104010423334001","10000100001000010104010424123323","10000100001000010104010424124234","10000100001000010104010424423333","10000100001000010104010424424224","10000100001000010104010432324321","10000100001000010104010433234234","10000100001000010104010433334224","10000100001000010104010434124001","10000100001000010104010434424001","10000100001000010104104024422442","10000100001000010104104024423333","10000100001000010104104024424224","10000100001000010104104033333333","10000100001000010104124301401234","10000100001000010104124301402323","10000100001000010104124301403412","10000100001000010104124301404001","10000100001000010104124304101004","10000100001000010104124304102143","10000100001000010104124304103232","10000100001000010104124304104321","10000100001000010104124310042143","10000100001000010104124310043232","10000100001000010104124310044321","10000100001000010104124312341234","10000100001000010104124312342323","10000100001000010104124312343412","10000100001000010104124312344001","10000100001000010104124321432143","10000100001000010104124321433232","10000100001000010104124321434321","10000100001000010104124323232323","10000100001000010104124323233412","10000100001000010104124323234001","10000100001000010104124332323232","10000100001000010104124332324321","10000100001000010104124334123412","10000100001000010104124343214321","10000100001000010104233201402323","10000100001000010104233201403412","10000100001000010104233201404001","10000100001000010104233204101004","10000100001000010104233204102143","10000100001000010104233204103232","10000100001000010104233210043232","10000100001000010104233210044321","10000100001000010104233212341234","10000100001000010104233212342323","10000100001000010104233212343412","10000100001000010104233212344001","10000100001000010104233221432143","10000100001000010104233221433232","10000100001000010104233221434321","10000100001000010104233223232323","10000100001000010104233223233412","10000100001000010104233232323232","10000100001000010104233232324321","10000100001000010104233234123412","10000100001000010104233243214321","10000100001000010104242101402412","10000100001000010104242101403323","10000100001000010104242101404234","10000100001000010104242113211321","10000100001000010104242122322232","10000100001000010104242124122412","10000100001000010104242124123323","10000100001000010104242124124234","10000100001000010104242131433143","10000100001000010104242133233323","10000100001000010104242133234234","10000100001000010104242142344234","10000100001000010104243124422442","10000100001000010104243124423333","10000100001000010104243124424224","10000100001000010104243133333333","10000100001000010104243133334224","10000100001000010104243142244224","10000100001000010104332224422442","10000100001000010104332224423333","10000100001000010104332224424224","10000100001000010104332233333333","10000100001000010104332233334224","10000100001000010104332242244224","10000100001000010104333201403323","10000100001000010104333201404234","10000100001000010104333213211321","10000100001000010104333222322232","10000100001000010104333224122412","10000100001000010104333224123323","10000100001000010104333224124234","10000100001000010104333231433143","10000100001000010104333233233323","10000100001000010104333233234234","10000100001000010104333242344234","10000100001000010104342101403412","10000100001000010104342101404001","10000100001000010104342104101004","10000100001000010104342104102143","10000100001000010104342110044321","10000100001000010104342112341234","10000100001000010104342112342323","10000100001000010104342112343412","10000100001000010104342121432143","10000100001000010104342121433232","10000100001000010104342121434321","10000100001000010104342123232323","10000100001000010104342123233412","10000100001000010104342132323232","10000100001000010104342132324321","10000100001000010104342134123412","10000100001000010104342143214321","10000100001000010104401001404001","10000100001000010104401012341234","10000100001000010104401012342323","10000100001000010104401012343412","10000100001000010104401021432143","10000100001000010104401021433232","10000100001000010104401023232323","10000100001000010104421324422442","10000100001000010104421324423333","10000100001000010104421324424224","10000100001000010104421333333333","10000100001000010104421333334224","10000100001000010104421342244224","10000100001000010104424301404234","10000100001000010104424313211321","10000100001000010104424322322232","10000100001000010104424324122412","10000100001000010104424324123323","10000100001000010104424324124234","10000100001000010104424331433143","10000100001000010104424333233323","10000100001000010104424333234234","10000100001000010104424342344234","10000100001000011213121312242333","10000100001000011213121312243442","10000100001000011213121323333442","10000100001000011242124221423233","10000100001000011242124221424324","10000100001000011242124232334324","10000100001000011242233321423233","10000100001000011242233321424324","10000100001000011242233323222322","10000100001000011242233332333233","10000100001000011242233332334324","10000100001000011242233334133413","10000100001000011242233343244324","10000100001000011242342421424324","10000100001000011242342423222322","10000100001000011242342432333233","10000100001000011242342432334324","10000100001000011242342434133413","10000100001000011242342443244324","10000100001000011243124312342323","10000100001000011243124312343412","10000100001000011243124321433232","10000100001000011243124321434321","10000100001000011243124323233412","10000100001000011243124332324321","10000100001000011243233212342323","10000100001000011243233212343412","10000100001000011243233221433232","10000100001000011243233221434321","10000100001000011243233223232323","10000100001000011243233223233412","10000100001000011243233232323232","10000100001000011243342112343412","10000100001000011243342123232323","10000100001000011342134224423333","10000100001000011342134224424224","10000100001000011342134233334224","10000100001000011342223324422442","10000100001000011342223324423333","10000100001000011342223324424224","10000100001000011342223333333333","10000100001000011342223333334224","10000100001000011342223342244224","10000100001000011342312424422442","10000100001000011342312424423333","10000100001000011342312424424224","10000100001000011342312433333333","10000100001000011343134324433332","10000100001000012223222333234234","10000100001000012233223324423333","10000100001000012233223324424224","10000100001000012333233332334324","10000100001000012333342432334324","10000100001000012333342443244324"],"rank3":["10000100001011100001000101101121","10000100001011100001000101101124","10000100001011100001000101102132","10000100001011100001000101102133","10000100001011100001000101103142","10000100001011100001000101103143","10000100001011100001000101104101","10000100001011100001000101104104","10000100001011100001000111212132","10000100001011100001000111213143","10000100001011100001000111214104","10000100001011100001000111242133","10000100001011100001000111243142","10000100001011100001000111244101","10000100001011100001000121323143","10000100001011100001000121324104","10000100001011100001000121333142","10000100001011100001000121334101","10000100001011100001000131424101","10000100001011100001000131434104","10000100001011100001101000010110","10000100001011100001101001100110","10000100001011100001101001100224","10000100001011100001101001100333","10000100001011100001101001101124","10000100001011100001101001101233","10000100001011100001101001102133","10000100001011100001101001102301","10000100001011100001101001103201","10000100001011100001101001104101","10000100001011100001101011242133","10000100001011100001101011243142","10000100001011100001101011244101","10000100001011100001101021333142","10000100001011100001101021334101","10000100001011100001101031424101","10000100001011100001202401100110","10000100001011100001202411242133","10000100001011100001202411243142","10000100001011100001202411244101","10000100001011100001202421333142","10000100001011100001212201100110","10000100001011100001303301100110","10000100001011100001303311242133","10000100001011100001303311243142","10000100001011100001303321334101","10000100001011400001000101401131","10000100001011400001000101401134","10000100001011400001000101402122","10000100001011400001000101402123","10000100001011400001000111312122","10000100001011400001000111313113","10000100001011400001000111314104","10000100001011400001000111342123","10000100001011400001000111343112","10000100001011400001000121223113","10000100001011400001104000010140","10000100001011400001104001400140","10000100001011400001104001400323","10000100001011400001104001401134","10000100001011400001104001401223","10000100001011400001104001402123","10000100001011400001104001402301","10000100001011400001104001403201","10000100001011400001104001404101","10000100001011400001104011342123","10000100001011400001104011343112","10000100001011400001104011344101","10000100001011400001104021233112","10000100001011400001104021234101","10000100001011400001104031124101","10000100001011400001104201400140","10000100001011400001104211312122","10000100001011400001104211313113","10000100001011400001104211314104","10000100001011400001104221223113","10000100001011400001104231134104","10000100001011400001203401400140","10000100001011400001203411344101","10000100001011400001203421233112","10000100001014100001000101401104","10000100001014100001000101402113","10000100001014100001000101403122","10000100001014100001000101404131","10000100001014100001000111042113","10000100001014100001000111043122","10000100001014100001000111044131","10000100001014100001000121133122","10000100001014100001000121134131","10000100001014100001000131224131","10000100001014100001101000240410","10000100001014100001101001400140","10000100001014100001101001401104","10000100001014100001101001402113","10000100001014100001101001403122","10000100001014100001101001404131","10000100001014100001101011041104","10000100001014100001101011042113","10000100001014100001101011043122","10000100001014100001101011044131","10000100001014100001101021132113","10000100001014100001101021133122","10000100001014100001101021134131","10000100001014100001101031223122","10000100001014100001101031224131","10000100001014100001101041314131","10000100001014100001124101400140","10000100001014100001202401400140","10000100001014100001202401401104","10000100001014100001202401402113","10000100001014100001202411041104","10000100001014100001202411042113","10000100001014100001202411043122","10000100001014100001202411044131","10000100001014100001202421132113","10000100001014100001202421133122","10000100001014100001303301400140","10000100001014100001303301401104","10000100001014100001303301402113","10000100001014100001303301403122","10000100001014100001303301404131","10000100001014100001303311041104","10000100001014100001303311042113","10000100001014100001303311043122","10000100001014100001303311044131","10000100001014100001303321132113","10000100001014100001303321133122","10000100001014100001303321134131","10000100001014100001303331223122","10000100001014100001303331224131","10000100001014100001303341314131","10000100001014101010101000010140","10000100001014101010101000010142","10000100001014101010101000010234"]};

function assertEqual(actual,expected,label){if(JSON.stringify(actual)!==JSON.stringify(expected))throw Error(label+": "+JSON.stringify(actual)+" != "+JSON.stringify(expected));}
function enrich(records,unionRank){
 return records.map(r=>{
  const c=r.tuple.slice(4).map(z=>dec(4,z)),ell=new Linear(4);for(const v of c)ell.add([...v,1]);
  return {...r,unionRank,cRank:rref(c).rank,affineRank:rref(c.slice(1).map(v=>v.map((x,j)=>mod(x-c[0][j])))).rank,commonLevelOne:ell.ok,k:r.diag.filter(x=>x!==null&&x!==0).length};
 });
}
function punctureRemainingPair(record){
 const c=record.tuple.slice(4),fixed=[];for(let i=0;i<4;i++)for(let j=i+1;j<4;j++)if(c[i]===c[j])fixed.push(i,j);
 if(fixed.length!==2)throw Error("expected one equal C pair");
 const variable=[0,1,2,3].filter(i=>!fixed.includes(i)),domains=variable.map(i=>punctureDomain(record.tuple,8+i));
 const initial=c.map(z=>dec(4,z));
 return {tuple:record.tuple,k:record.k,fixed,variable,domains,unionRank:rref([...initial,...domains.flatMap(d=>d.domain.map(z=>dec(4,z)))]).rank};
}
function distinctTripleRank(record){
 const v=record.tuple.slice(4).map(z=>dec(4,z));
 for(let i=0;i<4;i++)if(rref(v.filter((_,j)=>j!==i)).rank!==3)return false;return true;
}
function allCdomains(record){
 const c=record.tuple.slice(4).map(z=>dec(4,z)),domains=[8,9,10,11].map(g=>punctureDomain(record.tuple,g));
 const outside=domains.map(d=>d.domain.filter(z=>rref([...c,dec(4,z)]).rank>3));
 return {tuple:record.tuple,k:record.k,domains,outside,common:outside.every(x=>!x.length)};
}
function runTerminalCertificate(options=new Set()){
 if(options.has("--rebuild-initial")){
  const q6=formalMoment(6),q8=formalMoment(8),lines=radicalLines6(q6),three=radicalPlanes6(lines);
  const a=radicalTwoCensus(q8,4),b=radicalTwoCensus(q8,3);
  assertEqual([q6.nv,q6.rank,q6.profileCount,lines.length,three.tested,three.passed,three.canonical],[62,38,76,918,14523,602,31],"three-double radical census");
  assertEqual([q8.nv,q8.rank,q8.profileCount],[128,66,132],"two-double formal system");
  assertEqual(a.keys,FRESH_KEYS.rank4,"rank4 initial key set");
  assertEqual(b.keys,FRESH_KEYS.rank3,"rank3 initial key set");
 }
 assertEqual([FRESH_KEYS.rank4.length,FRESH_KEYS.rank3.length],[357,134],"initial key counts");
 const d4=diagCensus(FRESH_KEYS.rank4),d3=diagCensus(FRESH_KEYS.rank3);
 assertEqual(d4.qHist,{"0":286,"1":64,"2":7},"rank4 centered nullities");
 assertEqual(d3.qHist,{"0":106,"1":14,"2":6,"3":4,"6":4},"rank3 centered nullities");
 const rows4=enrich(d4.results,4),rows3=enrich(d3.results,3),records=[...rows4,...rows3];
 assertEqual(rows4.filter(distinctTripleRank).length,162,"four independent C triples");
 const commonW=certifyCommonW(records);
 assertEqual([commonW.cases,commonW.tested,commonW.inconsistent,commonW.consistent],[490,1790,1786,4],"common-W terminal");
 const pairs=rows4.filter(r=>new Set(r.tuple.slice(4)).size===3).map(punctureRemainingPair);
 assertEqual([pairs.length,pairs.filter(r=>r.unionRank===3).length,pairs.filter(r=>r.unionRank===4).length],[195,152,43],"rank4 repeated-C punctures");
 const graphs=pairs.filter(r=>r.unionRank===4).map(supportRectangles);
 const rectangles=graphs.flatMap(r=>r.rectangles.filter(t=>t.rank===4).map(t=>({...r,rectangle:t})));
 const low=graphs.reduce((n,r)=>n+r.rectangles.filter(t=>t.rank===3).length,0);
 const singleRects=rectangles.filter(r=>r.rectangle.left.length===1||r.rectangle.right.length===1);
 const twoRects=rectangles.filter(r=>r.rectangle.left.length===2&&r.rectangle.right.length===2);
 assertEqual([low,rectangles.length,singleRects.length,twoRects.length],[40,51,47,4],"support rectangles");
 const singleMasses=singleRects.map(singleFiberMasses);
 assertEqual([singleMasses.reduce((s,r)=>s+r.tested,0),singleMasses.reduce((s,r)=>s+r.masses.length,0)],[10305,517],"single-fiber affine totals");
 const singleImages=certifySingleFiber(singleMasses);
 assertEqual([singleImages.cases,singleImages.tested],[47,517],"single-fiber image witnesses");
 const counts=twoRects.map(twoPointActualCounts);
 for(const r of counts)assertEqual([r.variableProfiles,r.massProfiles,r.passing.length],[1444,72,0],"two-point actual counts");
 const exceptional=rows3.filter(r=>r.cRank===3&&(new Set(r.tuple.slice(4)).size<4||!distinctTripleRank(r))).map(allCdomains);
 assertEqual([exceptional.length,exceptional.filter(r=>r.common).length],[69,62],"rank3 exceptional punctures");
 const uniqueC4=rows3.find(r=>r.cRank===4),uniqueC4Domains=[8,9,10,11].map(g=>punctureDomain(uniqueC4.tuple,g));
 assertEqual(uniqueC4Domains.map(d=>d.domain.length),[7,1,7,1],"unique C4 punctures");
 return {
  summary:{
   initial:{rank4:357,rank3:134,qSystemsRank4:781,qSystemsRank3:63326},
   commonW:{cases:490,systems:1790,checkedContradictions:1786,checkedAnnihilatorObstructions:4},
   rank4AB:{fourIndependentCTriples:162,repeatedCRows:195,directCommonSpace:152,supportGraphs:43,commonSpaceRectangles:40,singleFiberRectangles:47,singleFiberMassProfiles:10305,singleFiberImageContradictions:517,twoPointRectangles:4,twoPointProfilesEach:1444,constantMassProfilesEach:72,countSurvivors:0},
   rank3AB:{exceptionalC3Rows:69,directCommonSpace:62,remaining:7,uniqueC4DomainSizes:[7,1,7,1]},
   witnessNonzeros:commonW.witnesses.concat(singleImages.witnesses).reduce((n,c)=>n+c.witness.length,0)
  },
  commonW,singleImages,punctures:pairs,supportGraphs:graphs,singleMasses,twoPointCounts:counts,
  rank3Exceptions:exceptional,uniqueC4:{tuple:uniqueC4.tuple,domains:uniqueC4Domains}
 };
}
const terminalOptions=typeof process==="object"&&Array.isArray(process.argv)?new Set(process.argv.slice(2)):new Set();
const terminalReport=runTerminalCertificate(terminalOptions);
console.log(JSON.stringify(terminalOptions.has("--emit-witnesses")?terminalReport:terminalReport.summary,null,2));
