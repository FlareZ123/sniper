// Optional floating-point cut discovery, adapted from Agent8's phase-I generator.
// All accepted cuts are integer inequalities, independently replayed by C++.
// Run: node degree20-winding-agent35.gen.js cuts.txt
const f=[1,-1,1,-1,0,0,-1,1,-1,1,-1,1,-1,1,-1,0,0,-1,1,-1,1], d=f.length-1, alphabet=[-7,-5,-3,-1,1,3,5,7], eps=1e-8;
function phaseI(A,b){
 const m=b.length,n=A[0].length,B=Int32Array.from({length:m},(_,i)=>n+i),N=Int32Array.from({length:n+1},(_,i)=>i<n?i:-1);
 const D=Array.from({length:m+2},()=>new Float64Array(n+2));
 for(let i=0;i<m;i++){D[i].set(A[i]);D[i][n]=-1;D[i][n+1]=b[i]} D[m+1][n]=1;
 function pivot(r,s){
  const R=D[r],v=1/R[s];
  for(let i=0;i<m+2;i++)if(i!==r){const I=D[i],a=I[s]*v;if(a!==0){for(let j=0;j<n+2;j++)if(j!==s)I[j]-=R[j]*a;I[s]=-a}}
  for(let j=0;j<n+2;j++)if(j!==s)R[j]*=v;R[s]=v;
  const t=B[r];B[r]=N[s];N[s]=t;
 }
 let r=0;for(let i=1;i<m;i++)if(D[i][n+1]<D[r][n+1])r=i;
 if(D[r][n+1]>=-eps)return null;
 pivot(r,n);
 for(let iter=0;iter<2000;iter++){
  let s=-1;for(let j=0;j<=n;j++)if(s<0||D[m+1][j]<D[m+1][s]-eps||(Math.abs(D[m+1][j]-D[m+1][s])<=eps&&N[j]<N[s]))s=j;
  if(D[m+1][s]>=-eps){
   if(D[m+1][n+1]>=-eps)return null;
   const q=new Float64Array(m);for(let j=0;j<=n;j++)if(N[j]>=n)q[N[j]-n]=D[m+1][j];return q;
  }
  r=-1;for(let i=0;i<m;i++)if(D[i][s]>eps){const v=D[i][n+1]/D[i][s],w=r<0?Infinity:D[r][n+1]/D[r][s];if(r<0||v<w-eps||(Math.abs(v-w)<=eps&&B[i]<B[r]))r=i}
  if(r<0)return null; pivot(r,s);
 }
 return null;
}
function gcd(a,b){while(b){const t=a%b;a=b;b=t;}return Math.abs(a)}
function cut(v){let c=Array(v.length+d).fill(0);for(let j=0;j<v.length;j++)for(let k=0;k<=d;k++)c[j+k]+=v[j]*f[k];return [v,c.reduce((a,x)=>a+Math.abs(x),0)]}
function violates(c,w){const [v,B]=c;let a=0,b=0;for(let i=0;i<v.length;i++){a+=v[i]*alphabet[+w[i]];b+=v[i]*alphabet[+w[w.length-1-i]];}return 2*Math.max(Math.abs(a),Math.abs(b))>B}
function prepare(l){
 const B=[],R=[],A=[];for(let j=0;j<l+d;j++){
  let b=new Float64Array(d),r=new Float64Array(l);
  if(j<d)b[j]=1;else {r[j-d]=1/f[d];for(let k=0;k<d;k++){let c=-f[k]/f[d],h=j-d+k;for(let i=0;i<d;i++)b[i]+=c*B[h][i];for(let i=0;i<l;i++)r[i]+=c*R[h][i];}}
  B.push(b);R.push(r);A.push(b,Float64Array.from(b,x=>-x));
 }
 const shift=B.map(b=>b.reduce((a,x)=>a+x,0)/2);
 return function(w){
  let b=[];for(let j=0;j<l+d;j++){let v=0;for(let i=0;i<l;i++)v+=R[j][i]*alphabet[+w[i]];v-=shift[j];b.push(1/2-v,1/2+v)}
  const q=phaseI(A,b);if(!q)return null;
  const ray=new Float64Array(l);for(let j=0;j<l+d;j++)for(let i=0;i<l;i++)ray[i]+=(q[2*j]-q[2*j+1])*R[j][i];
  const max=Math.max(...ray.map(Math.abs));if(!(max>0))return null;
  for(let scale of [1,10,100,1000,1e4,1e5,1e6,1e7,1e8,1e9]){let v=Array.from(ray,x=>Math.round(x/max*scale));const g=v.reduce((a,x)=>gcd(a,Math.abs(x)),0);if(!g)continue;v=v.map(x=>x/g);if(!v.every(x=>Number.isSafeInteger(x)&&Math.abs(x)<=1e9))continue;const c=cut(v);if(violates(c,w))return c}
  return null;
 };
}
function sym(w){let r=w.split('').reverse().join(''),n=w.replace(/./g,x=>String(7-+x)),nr=n.split('').reverse().join('');return [w,r,n,nr]}
function trim(words){if(!words.size||[...words][0].length<2)return words;while(true){let p=new Set(),s=new Set();for(let w of words){p.add(w.slice(0,-1));s.add(w.slice(1));}let v=new Set([...words].filter(w=>s.has(w.slice(0,-1))&&p.has(w.slice(1))));if(v.size===words.size)return v;words=v}}
const fs=require('fs');let old=new Set(['']),cert=[];for(let l=1;l<=60;l++){
 let newset=new Set(),cuts=[],oracle=prepare(l),candidate=0,calls=0;
 for(let w of old)for(let k=0;k<alphabet.length;k++){
  let v=w+k;if(l>1&&!old.has(v.slice(1)))continue;let ss=sym(v);if(v!==ss.slice().sort()[0])continue;candidate++;
  if(cuts.some(c=>violates(c,v)))continue;
  calls++;let c=oracle(v);if(c){cuts.push(c);continue;} for(let z of ss)newset.add(z);
 }
 cert.push(...cuts.map(c=>[l,...c[0]].join(' ')));
 let pre=newset.size;old=trim(newset);console.log([l,candidate,pre,old.size,cuts.length,calls].join(' '));fs.writeFileSync(process.argv[2]||'degree20-winding-agent35.cuts.txt',cert.join('\n')+'\n');if(!old.size)break;
}
if(old.size)throw Error('nonempty language');
