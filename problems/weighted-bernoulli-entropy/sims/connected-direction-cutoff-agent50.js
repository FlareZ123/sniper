// Exact independent JS/BigInt replay of numerical bounds; no external libraries.
const D=1024, M=1000000n;
function assert(ok,msg="assertion failed"){if(!ok)throw Error(msg)}

function pow(a,k){return BigInt(a)**BigInt(k)}

function choose(n,k){let a=1n;for(let j=1;j<=k;j++)a=a*BigInt(n-j+1)/BigInt(j);return a}

function cost(n,h){const m=n-h,e=Math.floor(h/2)-1,base=pow(D,m+2),den=8n*base*pow(D,2*e)*BigInt(h%2?2:1);let best=0n;for(let a=0;a<D/2;a++){let b=a+1;let w=Array.from({length:m+1},(_,j)=>choose(m,j)*pow(b,j)*pow(D-a,m-j));let fac=pow(b*(D-b),e)*M;let f=Array.from({length:n+1},(_,k)=>{let v=z=>BigInt(k-k*k)*pow(D,2)+BigInt(2*k*(n-1)*D*z)-BigInt(n*(n-1)*z*z);let aa=v(a),bb=v(b),cc=n*a<=k*D&&k*D<=n*b?(BigInt(D*D*k*(n-k))+BigInt(n-1))/BigInt(n):0n;return [0n,aa,bb,cc].reduce((x,y)=>x>y?x:y)});for(let d=h%2;d<=h-2;d+=2){let u=(h+d)/2,v=(h-d)/2,s=0n;for(let j=0;j<=m;j++)s+=w[j]*(f[j+u]+f[j+v]);let c=(fac*(7n*s+4n*base*BigInt(d*d))+den-1n)/den;if(c>best)best=c}}return best}

function verify(){let expected=[966281,988795,1019507,1043731,1071146,734168,746162];let max5=0n;for(let n=17;n<=23;n++){let h=Math.ceil((n+4)/5),u=cost(n,h);assert(u===BigInt(expected[n-17]));let b=14n*M+51n*u;assert(2n*b<141n*M);if(b>max5)max5=b}assert(2n*153n*223n<9n*8192n);let U={};for(let h=9;h<=22;h++){U[h]=cost(22,h);if(h>9)assert(U[h]<=U[h-1])}const A=[13852666,12178872,10560625,7778887,6688648,5199753,3832210,3369940,2914143,2543866,2194499,2021541];let rows=[];for(let m=5;m<=22;m++){let e;if(m<=8)e=4n*M;else if(m<=13)e=BigInt(m)*M;else{let u=cost(m,8);assert(u<M);e=[4n*M,BigInt(A[m-14]),3n*M+BigInt(m<=21?22:17)*u].reduce((x,y)=>x>y?x:y)}if(m===22){assert(e+66n*U[9]===21815985n);assert(e+66n*U[9]<22n*M);rows.push([m,Number(e),Number(66n*U[9]),Number(e+66n*U[9])]);continue}let remaining=51n,c=0n;for(let j=0;j<=4;j++){let cap=choose(4,j)*pow(2,j),k=cap<remaining?cap:remaining;c+=k*U[Math.max(9,22-m+j)];remaining-=k}assert(e+c<22n*M);rows.push([m,Number(e),Number(c),Number(e+c)])}assert(3n*M+67n*U[9]<22n*M);return {rank5MaximumScaled:Number(max5),rank22Rows:rows,rank22Cost9:Number(U[9])}}
console.log(JSON.stringify(verify(),null,2));
