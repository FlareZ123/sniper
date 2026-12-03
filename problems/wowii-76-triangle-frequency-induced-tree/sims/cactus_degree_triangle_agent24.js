// Exact degree and triangle profiles for cacti. Run: node cactus_degree_triangle_agent24.js
"use strict";
function check(p,msg){if(!p)throw Error(msg)}
function degreeSolve(N,minDegree){
 const R=Array.from({length:3},()=>Array.from({length:N+1},()=>new Set()));
 const S=Array.from({length:N},()=>Array.from({length:4},()=>new Set()));
 const A=Array.from({length:N},()=>Array.from({length:4},()=>new Set()));
 const B=Array.from({length:N},()=>Array.from({length:3},()=>new Set()));
 const pack=(a,b,c=0)=>a+128*b+16384*c,p2=x=>[x%128,(x>>7)%128],p3=x=>[x%128,(x>>7)%128,(x>>14)%128];
 A[0][0].add(0);S[0][0].add(pack(0,127,0));
 for(let p=0;p<=2;p++)if(p>=minDegree)R[p][1].add(pack(1,1));
 const minima=[R[0][1].size?1:null];let total=0,peak=0;
 for(let n=1;n<N;n++){
  for(let a=1;a<=n;a++)for(const r of R[2][a]){const[d,b]=p2(r);for(let q=0;q<4;q++)for(const z of S[n-a][q]){const[s,m,M]=p3(z);S[n][Math.min(3,q+1)].add(pack(s+d,Math.min(m,d),Math.max(M,b)));}}
  for(const r of R[1][n])B[n][1].add(r);
  for(const z of S[n][3]){const[s,m,M]=p3(z);B[n][2].add(pack(s-m,Math.max(s,M)));}
  for(let a=1;a<=n;a++)for(let cost=1;cost<=2;cost++)for(const u of B[a][cost]){const[g,e]=p2(u);for(let h=0;h+cost<=3;h++)for(const v of A[n-a][h]){const[G,E]=p2(v);A[n][h+cost].add(pack(g+G,Math.max(e,E)));}}
  for(let p=0;p<=2;p++)for(let h=0;h+p<=3;h++)if(h+p>=minDegree)for(const v of A[n][h]){const[g,e]=p2(v);R[p][n+1].add(pack(g+1,Math.max(g+1,e)));}
  const a=R[0][n+1];minima.push(a.size?Math.min(...Array.from(a,x=>p2(x)[1])):null);
  total+=R.reduce((s,r)=>s+r[n+1].size,0);peak=Math.max(peak,S[n].reduce((s,x)=>s+x.size,0));
 }
 return {minDegree,minima,firstFail:minima.findIndex((b,i)=>b!==null&&2*b<i+1)+1,total,peak};
}
const d0=degreeSolve(65,0),d2=degreeSolve(65,2);
check(d0.firstFail===59&&d0.minima[58]===29&&d0.total===28763&&d0.peak===21252,"delta0");
check(d2.firstFail===61&&d2.minima[60]===30&&d2.total===21880&&d2.peak===13132,"delta2");
function triangleSolve(N){
 const R=Array.from({length:N+1},()=>new Map()), A=Array.from({length:N},()=>new Map()), B=Array.from({length:N},()=>new Map()), S=Array.from({length:N},()=>Array.from({length:4},()=>new Map()));
 const add=(m,a)=>m.set(a.join(","),a),merge=(m,f,n,g)=>m>n?[m,f]:m<n?[n,g]:[m,f+g];
 const full=(v,delta=0)=>merge(v[2]+delta,1,v[3],v[4]);
 add(R[1],[1,1,0,-1,0]);add(A[0],[0,0,0,-1,0]);add(S[0][0],[0,99,0,-1,0]);
 let out=[];
 for(let n=1;n<N;n++){
  for(let a=1;a<=n;a++)for(const r of R[a].values()){const[d,b]=r,[m,f]=full(r);for(let q=0;q<4;q++)for(const z of S[n-a][q].values()){const[s,l,h,M,F]=z;add(S[n][Math.min(3,q+1)],[s+d,Math.min(l,d),Math.max(h,b),...merge(M,F,m,f)]);}}
  for(const r of R[n].values())add(B[n],[r[0],r[1],0,...full(r)]);
  for(const z of S[n][3].values()){const[s,l,h,M,F]=z;add(B[n],[s-l,Math.max(s,h),0,M,F]);}
  for(let a=1;a<n;a++)for(const x of R[a].values())for(const y of R[n-a].values()){
   const [m,f]=full(x,1),[M,F]=full(y,1);
   add(B[n],[Math.max(x[0],y[0]),Math.max(x[0]+y[0],x[1],y[1]),1,...merge(m,f,M,F)]);
  }
  for(let a=1;a<=n;a++)for(const x of B[a].values())for(const y of A[n-a].values())add(A[n],[x[0]+y[0],Math.max(x[1],y[1]),x[2]+y[2],...merge(x[3],x[4],y[3],y[4])]);
  for(const v of A[n].values())add(R[n+1],[v[0]+1,Math.max(v[0]+1,v[1]),v[2],v[3],v[4]]);
  let min=Infinity,fail=0,example=null;
  for(const v of R[n+1].values()){const [m,f]=full(v),gap=2*v[1]-f;min=Math.min(min,gap);if(gap<0){fail++;example=v}}
  out.push({n:n+1,profiles:R[n+1].size,minimum2bMinusF:min,fail,example});
 }
 return out;
}
const ts=triangleSolve(18);
check(JSON.stringify(ts.map(x=>x.profiles))===JSON.stringify([1,2,4,7,12,26,42,75,118,189,274,405,546,760,1007,1346,1699]),"triangle counts");
check(JSON.stringify(ts.map(x=>x.minimum2bMinusF))===JSON.stringify([2,1,2,3,2,3,4,3,3,3,0,2,2,1,1,1,-2]),"triangle gaps");
check(ts[16].fail===1&&JSON.stringify(ts[16].example)==="[8,8,1,1,17]","order18");
console.log(JSON.stringify({degree:[d0,d2],triangle:ts}));
