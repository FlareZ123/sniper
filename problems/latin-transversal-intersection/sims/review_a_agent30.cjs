// Node standard library; independent replay reading only author data vectors.
const fs=require('node:fs'),path=require('node:path');
const read=f=>fs.readFileSync(path.join(__dirname,f),'utf8');
const data=JSON.parse(read('check_uniform_agent18.py').split("DATA = ")[1].split("\nA=")[0].replace(/\(/g,"[").replace(/\)/g,"]").replace(/(^|\n)([0-3]):/g,'$1"$2":'));
const small=JSON.parse(read('check_small_agent18.py').split("X_T=")[1].split("\n\ndef")[0].replace(/(^|\n)(28|32):/g,'$1"$2":'));
const ts30=JSON.parse(read('check_order30_agent18.py').split("T = ")[1].split("\nL =")[0].replace(/,\s*\]/g,"]"));
const range=n=>Array.from({length:n},(_,i)=>i),mod=(x,n)=>(x%n+n)%n,eq=(a,b)=>a.length===b.length&&a.every((v,i)=>v===b[i]),assert=(q,s)=>{if(!q)throw Error(s)};
function check(n,L,T,sp,lo,hi){
 const S=range(n);for(const r of S){assert(eq([...L[r]].sort((a,b)=>a-b),S),"row");assert(eq(S.map(i=>L[i][r]).sort((a,b)=>a-b),S),"column")}
 const D=L.map((v,r)=>v.map((s,c)=>mod(s-r-c+n/2,n)-n/2));
 assert(D.reduce((s,row)=>s+Math.min(...row),0)===lo,"lo");assert(D.reduce((s,row)=>s+Math.max(...row),0)===hi,"hi");
 assert(eq(range(hi-lo+1).map(x=>x+lo).filter(x=>mod(x,n)===n/2),[n/2]),"sums");
 const losses=sp.map(([r,c])=>Math.max(...D[r])-Math.max(...D[r].filter((_,j)=>j!==c))).sort((a,b)=>a-b);
 assert(losses[0]+losses[1]>hi-n/2,"forcing");
 for(let j=0;j<T.length;j++){let v=T[j];assert(eq([...v].sort((a,b)=>a-b),S),"t columns");assert(eq(v.map((c,r)=>L[r][c]).sort((a,b)=>a-b),S),"t symbols");assert(sp.filter(([r,c])=>v[r]===c).length===2,"pin counts")}
 assert(S.every(r=>new Set(T.map(v=>v[r])).size>1),"empty intersection");return D;
}
const cyclic=n=>range(n).map(r=>range(n).map(c=>mod(r+c,n)));
const swap=(L,r,s,c)=>{[L[r][c],L[s][c]]=[L[s][c],L[r][c]]};
for(const t of range(4)){
 const [l,anchors,pairs,vs]=data[t];
 for(const h of [l+1,l+2,l+5]){
  const m=4*h+t,n=2*m,L=cyclic(n),sp=[],used=new Set();
  for(const [g,a0,b0] of anchors){let a=mod(g*m+a0,n),b=mod(g*m+b0,n);for(const r of [a,mod(a+1,n),mod(a+4,n)]){assert(!used.has(r),"overlap");used.add(r)}
   const A=a,E=mod(a+1,n),F=mod(a+4,n);
   if(t%2===0){for(let x=1;x<n;x+=4)swap(L,A,F,mod(b+x,n));for(let x=1;x<=4;x++)swap(L,A,E,mod(b+x,n));sp.push([E,mod(b+1,n)])}
   else {swap(L,E,F,mod(b+2,n));for(const x of [3,4])swap(L,A,E,mod(b+x,n));let z=mod(b+5,n);[L[A][z],L[E][z],L[F][z]]=[L[F][z],L[A][z],L[E][z]];for(let x=9;x<n;x+=4)swap(L,A,F,mod(b+x,n));sp.push([E,mod(b+2,n)])}
  }
  const pair=(g,a,b,p)=>{let r=mod(g*m+a,n),s=mod(g*m+b,n);assert(!used.has(r)&&!used.has(s),"pair overlap");used.add(r);used.add(s);for(let c=mod(g*m+p,2);c<n;c+=2)swap(L,r,s,c)};
  for(const q of pairs)pair(...q);for(const g of [0,1])for(let i=l;i<=h-2;i++)pair(g,4*i,4*i+2,0);
  const w=4*l+4+t,R=range(w).map(i=>i-4-t),C=[-4-t,-2-t,...range(4*l+t).map(i=>i-t),4*l+1,4*l+3].sort((a,b)=>a-b);
  const T=vs.map((v,j)=>{let z=Array(n).fill(-1);for(const g of [0,1]){assert(eq(v.slice(g*w,(g+1)*w).sort((a,b)=>a-b),C),"core columns");for(let k=0;k<w;k++)z[mod(g*m+R[k],n)]=mod(g*m+v[g*w+k],n);for(let i=l;i<=h-2;i++){let p=(g+j)%2===0?[0,1,3,2]:[2,3,1,0];for(let r=0;r<4;r++)z[g*m+4*i+r]=g*m+4*i+p[r]+4*(p[r]%2)}}return z});
  const D=check(n,L,T,sp,-m+3-t%2,m+3+t%2);
  for(let j=0;j<3;j++){let sy=[];for(const g of [0,1])for(let k=0;k<w;k++){const r=R[k],cc=vs[j][g*w+k];sy.push(r+cc+D[mod(g*m+r,n)][mod(g*m+cc,n)])}assert(eq(sy.sort((a,b)=>a-b),range(2*w).map(i=>i-6-2*t)),"integer core");assert(sp.every(([r,c],k)=>(T[j][r]===c)===(j!==k)),"specified pin")}
  console.log(n,"PASS");
 }
}
function xd(n,a,b){let k=n/4,x=b-a;if([0,4].includes(a)&&[1,5,8].includes(x))return 3;if([0,1].includes(a)&&b>10&&b%2)return 2;if([4,5].includes(a)&&b%2&&![5,7,9,11,13].includes(b))return 2;if([1,5].includes(a)&&[3,6,8].includes(x))return 2;if(a===8&&b%2&&b!==13)return 2;if(11<=a&&a<3*k-10&&a%3===2&&b%2)return 2;if([1,5].includes(a)&&[0,1,2,5].includes(x))return 1;if([[0,4],[2,3],[4,8],[6,7],[8,13],[8,14],[9,13]].some(q=>eq(q,[a,b])))return 1;if([2,6].includes(a)&&[0,4,7].includes(x))return -1;if(([3,7].includes(a)&&[1,2,5,6].includes(x))||(a===9&&b===14))return -1;if(11<=a&&a<3*k-10&&a%3===1&&b%2)return -2;if([2,3].includes(a)&&b%2&&b!==9&&![[2,3],[2,7],[3,5]].some(q=>eq(q,[a,b])))return -2;if([6,7].includes(a)&&b%2&&b!==13&&![[6,7],[6,11],[7,9]].some(q=>eq(q,[a,b])))return -2;if(a===10&&b%2)return -2;if([2,6].includes(a)&&[2,6].includes(x))return -2;return 0}
for(const n of [28,32]){const L=range(n).map(r=>range(n).map(c=>mod(r+c+xd(n,r,c),n)));check(n,L,small[n],[[2,3],[6,7],[9,13]],-n/2+3,n/2+1);console.log(n,"PASS");}
const n=30,L=cyclic(n);for(const a of [0,4,8]){for(let c=0;c<n;c++)if(mod(c-a,3)===1)swap(L,a,a+3,c);for(let x=1;x<=3;x++)swap(L,a,a+1,a+x)}for(let c=0;c<n;c+=2)swap(L,12,14,c);check(30,L,ts30,[[1,1],[5,5],[9,9]],-14,17);console.log(30,"PASS");
