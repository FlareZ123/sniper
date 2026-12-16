// Exact finite search and polynomial certificate; node dimension-seven-domination-agent9.js
function find(q,p,e,poly,limit=10000){
let add=Array.from({length:q},()=>Array(q)),mul=Array.from({length:q},()=>Array(q)),neg=Array(q),inv=Array(q);
function digits(x){return Array.from({length:e},()=>{let a=x%p;x=(x-a)/p;return a})}let ds=Array.from({length:q},(_,x)=>digits(x));function encode(d){let x=0;for(let i=e-1;i>=0;i--)x=x*p+(d[i]%p+p)%p;return x}
for(let a=0;a<q;a++)for(let b=0;b<q;b++){add[a][b]=encode(ds[a].map((x,i)=>x+ds[b][i]));let c=Array(2*e-1).fill(0);for(let i=0;i<e;i++)for(let j=0;j<e;j++)c[i+j]=(c[i+j]+ds[a][i]*ds[b][j])%p;for(let i=2*e-2;i>=e;i--)for(let j=0;j<e;j++)c[i-e+j]=(c[i-e+j]-c[i]*poly[j])%p;mul[a][b]=encode(c)}
for(let a=0;a<q;a++){neg[a]=add[a].indexOf(0);inv[a]=mul[a].indexOf(1);if(a&&inv[a]<0)throw Error('not field')}
let seed=1234567;function rand(){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed/4294967296}function elt(){return Math.floor(rand()*q)}
function insert(B,v){for(let j=0;j<7;j++){if(!v[j])continue;if(B[j]){let c=neg[v[j]],b=B[j];for(let k=j;k<7;k++)v[k]=add[v[k]][mul[c][b[k]]]}else{let c=inv[v[j]];for(let k=j;k<7;k++)v[k]=mul[v[k]][c];B[j]=v;return 1}}return 0}
function randA(){let B=Array(7),r=0;while(r<4)r+=insert(B,Array.from({length:7},elt));return B.filter(Boolean)}
let pts=[];for(let a=0;a<q;a++)for(let b=0;b<q;b++)pts.push([1,a,b]);for(let a=0;a<q;a++)pts.push([0,1,a]);pts.push([0,0,1]);
function evals(A,P,offset){return A.map(a=>add[add[mul[a[offset]][P[0]]][mul[a[offset+1]][P[1]]]][mul[a[offset+2]][P[2]]])}
function prep(A){return {A,X:pts.map(x=>evals(A,x,0)),Y:pts.map(y=>evals(A,y,3))}}
function test(As){for(let ix=0;ix<pts.length;ix++)for(let iy=0;iy<pts.length;iy++){let B=Array(7),r=0;for(let {A,X,Y} of As){let u=X[ix],v=Y[iy],i=u.findIndex(x=>x);if(i<0)continue;let j=-1;for(let k=0;k<4;k++)if(add[mul[u[i]][v[k]]][neg[mul[u[k]][v[i]]]]){j=k;break}if(j<0)continue;let D=inv[add[mul[u[i]][v[j]]][neg[mul[u[j]][v[i]]]]];for(let k=0;k<4;k++)if(k!==i&&k!==j){let a=mul[D][add[mul[u[j]][v[k]]][neg[mul[u[k]][v[j]]]]],b=mul[D][add[mul[u[k]][v[i]]][neg[mul[u[i]][v[k]]]]];let row=A[k].map((x,l)=>add[x][add[mul[a][A[i][l]]][mul[b][A[j][l]]]]);r+=insert(B,row);if(r>=5)break}if(r>=5)break}if(r<5)return false}return true}
for(let it=0;it<limit;it++){let A=Array.from({length:4},randA);if(test(A.map(prep)))return {q,p,e,poly,it,A}}throw Error('not found '+q)}
function polycheck(){function add(a,b){return Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]||0n)+(b[i]||0n))}function scale(a,c){return a.map(x=>x*c)}function mul(a,b){let r=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)r[i+j]+=a[i]*b[j];return r}function pow(a,n){let r=[1n];while(n--)r=mul(r,a);return r}function shift(a,s){let r=[0n];for(let i=a.length-1;i>=0;i--)r=add(mul(r,[s,1n]),[a[i]]);return r}
let N=Array(13).fill(0n);for(let a=0;a<=4;a++)for(let b=0;b<=a;b++)for(let c=0;c<=b;c++)N[a+b+c]++;
let D=Array(13).fill(0n);for(let i=9;i<=12;i++)D[i]=1n;let P=add(N,scale(D,-1n)),q47=Array(48).fill(0n);q47[47]=1n;let F=add(add(scale(pow(N,5),16n),scale(pow(P,6),-16n)),mul(mul(D,q47),[-48n,1n]));let C=shift(F,166n);if(C[0]<=0n||C.some(x=>x<0n))throw Error('polynomial');let dp=new Map([['0,0,0',1n]]);for(let z=0;z<6;z++){let nd=new Map;for(let [s,c] of dp){let l=s.split(',').map(Number);for(let a=l[0];a<=4;a++)for(let b=l[1];b<=a;b++)for(let d=l[2];d<=b;d++){if(a+b+d-l.reduce((x,y)=>x+y)!==2||b>l[0]||d>l[1])continue;let k=[a,b,d].join(',');nd.set(k,(nd.get(k)||0n)+c)}}dp=nd}if(dp.get('4,4,4')!==16n)throw Error('Pieri');return {threshold:166,intersectionNumber:16,positiveCoefficients:C.filter(x=>x>0n).length}}
console.log(polycheck());
const cases=[[4,2,2,[1,1],31],[5,5,1,[0],12],[7,7,1,[0],7],[8,2,3,[1,1,0],6],[9,3,2,[1,0],7],[11,11,1,[0],3],[13,13,1,[0],5]];
for(const c of cases) console.log(JSON.stringify(find(...c)));
