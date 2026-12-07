// Diagnostic only; the mathematical proof does not depend on these tests.
function coneDiagnostic(){
 const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a), det=(v,w)=>v[0]*w[1]-v[1]*w[0], mod=(n,q)=>((n%q)+q)%q, inward=(v,w)=>{const s=Math.sign(det(v,w));return [-s*v[1],s*v[0]];};
 const cases=[
  {v:[1,-1],w:[1,0],a:1,b:1,q:2},
  {v:[1,-1],w:[1,0],a:1,b:3,q:2},
  {v:[1,1],w:[-1,1],a:1,b:1,q:2},
  {v:[1,0],w:[0,1],a:5,b:3,q:15},
  {v:[1,2],w:[-2,1],a:1,b:2,q:5},
  {v:[2,3],w:[3,-2],a:2,b:1,q:7},
  {v:[1,1],w:[1,2],a:1,b:2,q:3},
  {v:[-2,-1],w:[1,-3],a:1,b:2,q:7},
  {v:[0,1],w:[-3,-1],a:2,b:0,q:5}
 ];
 function init(c){if(!det(c.v,c.w)||gcd(...c.v)!==1||gcd(...c.w)!==1||mod(c.a,c.q)===0)throw Error("bad case");return [inward(c.v,c.w),inward(c.w,c.v)];}
 function sum(c,R,brute=false){const ls=init(c), counts=Array(c.q).fill(0);for(let n=-R;n<=R;n++){
  let h=Math.floor(Math.sqrt(R*R-n*n));while((h+1)**2<=R*R-n*n)h++;while(h*h>R*R-n*n)h--;
  let lo=-h,hi=h,valid=true;
  if(!brute){for(const [A,B] of ls){if(A>0)lo=Math.max(lo,Math.ceil(-B*n/A));else if(A<0)hi=Math.min(hi,Math.floor(B*n/(-A)));else if(B*n<0)valid=false;}if(!valid||lo>hi)continue;const period=c.q/gcd(c.a,c.q);hi=lo+(hi-lo+1)%period-1;}
  for(let m=lo;m<=hi;m++){if(brute&&ls.some(([A,B])=>A*m+B*n<0))continue;counts[mod(c.a*m+c.b*n,c.q)]++;}
 }return counts.reduce(([x,y],n,j)=>[x+n*Math.cos(2*Math.PI*j/c.q),y+n*Math.sin(2*Math.PI*j/c.q)],[0,0]);}
 function coeff(c){let x=0,y=0,ix=0,iy=0;for(const [v,w] of [[c.v,c.w],[c.w,c.v]]){const [A,B]=inward(v,w),L=Math.hypot(...v), dot=c.a*v[0]+c.b*v[1];if(mod(dot,c.q)!==0)continue;let z;const M=Math.max(Math.abs(A),Math.abs(B))+1;for(let i=-M;i<=M&&!z;i++)for(let j=-M;j<=M;j++)if(A*i+B*j===1){z=[i,j];break;}if(!z)throw Error("Bezout");const t=mod(c.a*z[0]+c.b*z[1],c.q);if(t===0)throw Error("trivial phase");x+=0.5/L;y+=0.5/(L*Math.tan(Math.PI*t/c.q));if(dot===0){const normal=(A*c.a+B*c.b)/(c.q*L);iy+=1/(2*Math.PI*normal);}}return {sum:[x,y],integral:[ix,iy],discrepancy:[x-ix,y-iy]};}
 let directChecks=0;const rows=[];
 for(const c of cases){for(let R=1;R<=25;R++){const a=sum(c,R),b=sum(c,R,true);if(Math.hypot(a[0]-b[0],a[1]-b[1])>1e-8)throw Error("direct row mismatch");directChecks++;}const co=coeff(c),samples=[];for(const R of [256,1024,4096,16384,32768]){const s=sum(c,R),err=Math.hypot(s[0]-R*co.sum[0],s[1]-R*co.sum[1]);samples.push({R,scaledError:err/R**(2/3),normalized:s.map(t=>t/R)});if(err/R**(2/3)>5)throw Error("diagnostic tolerance");}rows.push({case:c,...co,samples});}
 return {directChecks,largeChecks:rows.reduce((n,r)=>n+r.samples.length,0),rows};
}
console.log(JSON.stringify(coneDiagnostic(),null,2));
