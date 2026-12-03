"use strict";
// Standalone rooted block census. Run: node bounded_block_frontier_agent24.js
function pop(x){let k=0;for(;x;x&=x-1)k++;return k}
function blocks(q){
 const defs=[];
 for(let n=2;n<=q;n++){
 const E=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)E.push([i,j]);const ix=Array.from({length:n},()=>Array(n));E.forEach(([i,j],z)=>ix[i][j]=ix[j][i]=z);
 const perms=[];function rec(p,left){if(!left.length){perms.push(p);return}for(let i=0;i<left.length;i++)rec([...p,left[i]],left.filter((_,k)=>k!==i));}rec([0],Array.from({length:n-1},(_,i)=>i+1));const seen=new Uint8Array(1<<E.length);
 function conn(A,mask){let reached=mask&-mask;for(;;){let u=reached;for(let z=reached;z;z&=z-1){let i=31-Math.clz32(z&-z);u|=A[i]&mask}if(u===reached)return reached===mask;reached=u;}}
 for(let m=1;m<(1<<E.length);m++){
 if(seen[m]||n>2&&pop(m)<n)continue;const A=Array(n).fill(0);
 for(let z=m;z;z&=z-1){let b=31-Math.clz32(z&-z);const[i,j]=E[b];A[i]|=1<<j;A[j]|=1<<i;}
 if(n>2&&A.some(a=>(a&(a-1))===0))continue;
 if(E.some(([i,j])=>(A[i]>>j&1)&&(A[i]&A[j])))continue;
 const full=(1<<n)-1;if(!conn(A,full)||n>2&&A.some((_,i)=>!conn(A,full^(1<<i))))continue;
 const ee=E.filter((_,i)=>m>>i&1);
 for(const p of perms){let z=0;for(const[i,j]of ee)z|=1<<ix[p[i]][p[j]];seen[z]=1;}
 const ts=[];for(let mask=1;mask<=full;mask++){if(!conn(A,mask))continue;let e=0;for(let i=0;i<n;i++)if(mask>>i&1)e+=pop(A[i]&mask);if(e===2*(pop(mask)-1))ts.push(mask);}
 const mr=ts.filter(x=>(x&1)&&!ts.some(y=>y!==x&&(y&1)&&(x&y)===x));
 const mn=ts.filter(x=>!(x&1)&&!ts.some(y=>y!==x&&!(y&1)&&(x&y)===x));
 defs.push({n,m,mr:mr.map(x=>Array.from({length:n-1},(_,i)=>i).filter(i=>x>>(i+1)&1)),mn:mn.map(x=>Array.from({length:n-1},(_,i)=>i).filter(i=>x>>(i+1)&1)),c:ee.length-(n-1)});
 }
 }
 return defs;
}
function census(defs,N,sparse){
 const R=Array.from({length:N+1},()=>[]),Q=Array.from({length:N+1},()=>[]);R[1]=[{d:1,b:1,c:0}];Q[0]=[{d:0,b:0,c:0}];
 function add(arr,d,b,c){if(arr.some(x=>x.d<=d&&x.b<=b&&x.c<=c))return;for(let i=arr.length-1;i>=0;i--)if(d<=arr[i].d&&b<=arr[i].b&&c<=arr[i].c)arr.splice(i,1);arr.push({d,b,c});}
 let tests=0;const lines=[],maxC=sparse?13:0;
 for(let n=2;n<=N;n++){
 const m=n-1,H=[];
 for(const z of defs){
 const k=z.n,zc=sparse?z.c:0;if(k-1>m||zc>maxC)continue;const ps=[];
 function rec(rem,l,c,bb){
 if(l===k-1){
 if(rem)return;
 function val(masks){let best=0;for(const mask of masks){let v=0;for(const j of mask)v+=ps[j].d;best=Math.max(best,v);}return best;}
 const g=val(z.mr),b=Math.max(bb,val(z.mn));tests++;
 add(H,g,b,c);return;
 }
 if(l===k-2){for(const p of R[rem])if(c+p.c<=maxC){ps.push(p);rec(0,l+1,c+p.c,Math.max(bb,p.b));ps.pop();}return;}
 for(let s=1;s<=rem-(k-2-l);s++)for(const p of R[s])if(c+p.c<=maxC){ps.push(p);rec(rem-s,l+1,c+p.c,Math.max(bb,p.b));ps.pop();}
 }rec(m,0,zc,0);
 }
 for(const h of H)add(Q[m],h.d,h.b,h.c);
 for(let a=1;a<m;a++)for(const x of Q[a])for(const y of Q[m-a])if(x.c+y.c<=maxC)add(Q[m],x.d+y.d,Math.max(x.b,y.b),x.c+y.c);
 for(const x of Q[m])add(R[n],1+x.d,Math.max(1+x.d,x.b),x.c);
 const b=Math.min(...R[n].filter(x=>!sparse||x.c<=Math.floor((n+1)/2)).map(x=>x.b));lines.push(b);
 }
 return {lines,tests};
}
const defs=blocks(7);const counts=Array.from({length:6},(_,i)=>defs.filter(x=>x.n===i+2).length);
const results=[census(defs.filter(x=>x.n<=6),25,false),census(defs,23,false),census(defs,23,true)];
const expected=[[2,3,3,4,4,5,6,6,7,7,7,8,8,9,9,9,10,10,11,11,11,12,12,12],[2,3,3,4,4,5,5,6,6,7,7,7,8,8,9,9,9,9,10,10,11,11],[2,3,3,4,4,5,6,6,7,7,7,8,8,9,9,9,10,10,10,11,11,11]];
if(JSON.stringify(counts)!==JSON.stringify([1,0,1,3,11,54]))throw Error("block counts");
for(let i=0;i<3;i++)if(JSON.stringify(results[i].lines)!==JSON.stringify(expected[i]))throw Error("minimum mismatch "+i);
console.log(JSON.stringify({counts,results},null,2));
