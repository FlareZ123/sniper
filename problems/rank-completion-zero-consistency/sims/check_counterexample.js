// Exact integer diagnostic. Run: node sims/check_counterexample.js
function check(){
const rank=A=>{A=A.map(r=>r.map(BigInt));let k=0;for(let j=0;j<A[0].length&&k<A.length;j++){let i=k;while(i<A.length&&A[i][j]===0n)i++;if(i===A.length)continue;[A[k],A[i]]=[A[i],A[k]];for(let h=k+1;h<A.length;h++){const z=A[h][j],p=A[k][j];if(z===0n)continue;for(let c=j;c<A[0].length;c++)A[h][c]=p*A[h][c]-z*A[k][c];}k++;}return k;};
const assert=(x,m)=>{if(!x)throw Error(m)};
const M=[[1,1,null,2],[1,1,1,null],[1,null,1,1],[1,2,2,null]];
const A=[[0,null,1,null,null],[0,0,null,1,null],[null,0,0,null,1],[1,null,null,null,null],[null,1,null,null,null]];
function minors(B){let count=0,sing=[];for(let i=0;i<B.length;i++)for(let j=i+1;j<B.length;j++)for(let k=0;k<B[0].length;k++)for(let l=k+1;l<B[0].length;l++){const a=[B[i][k],B[i][l],B[j][k],B[j][l]];if(a.includes(null))continue;count++;if(a[0]*a[3]===a[1]*a[2])sing.push([i+1,j+1,k+1,l+1]);}return{count,sing}}
const m=minors(M);assert(m.count===8&&JSON.stringify(m.sing)==="[[1,2,1,2],[2,3,1,3],[2,4,2,3]]","rank two observed minors");assert(minors(A).count===0,"core C4-free");
assert(rank([[1,1,1,2],[1,1,1,2],[1,1,1,1],[1,2,2,1]])===3,"rank3 M completion");
const u3=[0,1,2,2,0],v3=[2,0,0,1,2],A3=u3.map(i=>v3.map(j=>Number(i===j)));assert(rank(A3)===3,"rank3 core completion");for(let i=0;i<5;i++)for(let j=0;j<5;j++)if(A[i][j]!==null)assert(A3[i][j]===A[i][j],"core prescribed entries");
let samples=0;for(const N of [2n,3n,11n,101n,1001n]){let X=[N,1n,0n,N*N];let R=X.map(x=>[N*N,N*N+x-N,N*N+x,N*N+N*x]);assert(rank(R)===2,"M approximant rank");for(let i=0;i<4;i++)for(let j=0;j<4;j++)if(M[i][j]!==null){let d=R[i][j]-BigInt(M[i][j])*N*N;assert(d>=-N&&d<=N,"M observed error <=1/N")}
let C=[[0n,N,N,N*N,N*N],[0n,1n,1n,N,N],[0n,1n,1n,N,N],[N,0n,0n,0n,0n],[0n,N,N,N*N,N*N]];assert(rank(C)===2,"core approximant rank");
for(let i=0;i<5;i++)for(let j=0;j<5;j++)if(A[i][j]!==null){let d=C[i][j]-BigInt(A[i][j])*N;assert(d>=0n&&d<=1n,"core observed error <=1/N");}
for(let s=1;s<=6;s++){const S=BigInt(s),D=N*(S+1n);let full=Array.from({length:s+5},(_,i)=>Array.from({length:s+5},(_,j)=>i<s&&j<s?D*BigInt(1+Number(i===j)):i<s||j<s?D:C[i-s][j-s]*(S+1n)+N*S));assert(rank(full)===s+2,"lift rank");samples++}
}return{observedMinors:m,coreObservedMinorCount:0,rankLiftSamples:samples,status:"PASS"}}
console.log(JSON.stringify(check(),null,2));
