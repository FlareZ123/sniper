// Exact diagnostics for the quadratic-shift theorem (Agent 42).
function gcd(a,b){while(b){let t=a%b;a=b;b=t;}return a<0n?-a:a}
function Q(n,d=1n){n=BigInt(n);d=BigInt(d);let g=gcd(n,d);return [n/g,d/g]}
function add([a,b],[c,d]){return Q(a*d+b*c,b*d)}
function mul([a,b],[c,d]){return Q(a*c,b*d)}
function div([a,b],[c,d]){return Q(a*d,b*c)}
function le([a,b],[c,d]){return a*d<=b*c}
function sum(l,h){let v=Q(0);for(let i=l;i<=h;i++)v=add(v,Q(1,i));return v}
function crit(r,s,E){let k=r-1,b=Math.floor(k*k/2)+k,R=k+Math.floor(k*k/4);let S=sum(s-R,s),L=sum(b+E,s-1);let T=Q((E+1+b)*(R+1)*(R+2),E*(E+1)*(s-R-1)*(s-R-2));return add(div(S,L),T)}
let count=0;for(let k=1;k<=80;k++)for(let e=0;e<=20;e++){const n=k=>Math.floor(k*k/2)+k;let lo=n(k-1)+1+Math.max(0,e-1),hi=n(k)+Math.max(0,e-1);if(!le(Q(1,Math.ceil(k/2)+e),sum(lo,hi)))throw Error("block");count++;}
const cases=[[3,12,2],[4,18,3],[5,27,4],[6,37,4],[7,49,5],[8,62,6],[9,77,7],[10,93,7],[11,111,10],[12,130,10],[20,341,19],[50,2003,69],[100,7809,167]];
const out={blocks:count,examples:cases.map(([r,s,E])=>{let q=crit(r,s,E);if(!le(q,Q(1)))throw Error("criterion");let approx=Number(q[0]*1000000n/q[1])/1e6;return {r,s,E,criterion_floor_6:approx,exact:r===3?q.map(String):undefined}})};
console.log(JSON.stringify(out,null,2));
