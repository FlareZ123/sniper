// Exact affine-envelope certificate for fourth positive surplus.
"use strict";
function match(d){const R=Array(d.length+1).fill(0n);R[0]=1n;for(let i=0;i<d.length;i++)for(let r=i+1;r>=1;r--)R[r]+=R[r-1]*BigInt(Math.max(0,d[i]-r+1));return R}
function terms(d,x,n,A,B,M){let L=[[A*M,B*M]];for(let i=n-1;i>=0;i--){let u=BigInt(x-2*i),v=BigInt(d[i]),g=u*(u-1n)+v;L=L.flatMap(([a,b])=>[[g*a,g*b],[g*a+2n*b*u*v,b*(g-u)]]);}return L}
function covers(L,a,b){if(a===0n&&b===0n)return true;if(L.some(([p,r])=>p>=a&&r>=b))return true;if(!L.some(([p])=>p>=a))return false;let ln=0n,ld=1n,un=null,ud=1n;for(let [p,r] of L){p-=a;r-=b;if(r<0n&&p>=0n&&p*ld>ln*(-r)){ln=p;ld=-r;}if(r>0n&&p<0n&&(un===null||(-p)*ud<un*r)){un=-p;ud=r;}}return un!==null&&un*ld<=ln*ud}
let total=0;
for(let j=2;j<=10;j++){let x=j+5,d=Array(j).fill(0),count=0,hard=0;
function check(){let R=match(d),Q=match(d.map(v=>Math.max(0,v-1))),get=(R,r)=>R[r]??0n,a=120n*get(R,j)+1800n*get(R,j-1)+20160n*get(R,j-2)+120960n*get(R,j-3),b=get(Q,j)+20n*get(Q,j-1)+360n*get(Q,j-2)+5040n*get(Q,j-3)+40320n*get(Q,j-4);count++;if(a===0n&&b===0n)return;let L;
if(j<=3){let u=BigInt(x-2*(j-1)),e=BigInt(d[j-1]),y=u-2n,g=u*(u-1n)+e;L=terms(d,x,j-1,g*(y**3n-y)+3n*u*e*(y*y-1n),g,1n);}
else{let m=1n,m0=1n;for(let i=3;i<j;i++){let f=BigInt(Math.max(0,d[i]-i+3));m*=f;if(i>=4)m0*=f;}let g=1n;for(let i=0;i<3;i++){let u=BigInt(x-2*i);g*=u*(u-1n)+BigInt(d[i]);}if(6n*g*m>=a&&2n*g*m>=b)return;if(a===0n){let u=BigInt(x-6);if(g*(u*(u-1n)+BigInt(d[3]))*m0>=b)return;}L=[...terms(d,x,3,6n,2n,m),...terms(d,x,4,0n,1n,m0)];}
hard++;if(!covers(L,a,b))throw Error("FAIL "+j+" "+d);}
function rec(i,min){if(i===j){check();return;}for(let v=min;v<=x;v++){d[i]=v;rec(i+1,v);}}
rec(0,0);total+=count;console.log(j,count,hard,"PASS");}
console.log("TOTAL",total);
