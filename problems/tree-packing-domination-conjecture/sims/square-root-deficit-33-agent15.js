// Node.js, constructive costs on all rooted unlabeled shapes of order <=12.
function calc(t){
 const z=t.map(calc),n=1+z.reduce((s,v)=>s+v.n,0),D=Math.max(t.length,0,...z.map(v=>v.D));
 const R=1+z.reduce((s,v)=>s+v.f1,0),f1=z.reduce((s,v)=>s+v.f2,0),f2=z.reduce((s,v)=>s+v.f3,0);
 const f3=z.length?Math.min(...z.map(v=>f1+v.R-v.f2)):0;
 const A=2*(n-1)-3*(f1+f2),E=2*n-3*(f2+f3),C=2*n-3*(R+f3);
 if(A<0||E<0||(n>=3&&C<0)||n>3*D*E+3)throw Error(JSON.stringify({n,D,R,f1,f2,f3,A,E,C,t}));
 return {n,D,R,f1,f2,f3,A,E,C}
}
const all=[{n:1,t:[]}];let checks=1;
for(let n=2;n<=12;n++){
 let cur=[];
 function gen(remaining,start,kids){
  if(remaining===0){const t=kids.slice();calc(t);cur.push({n,t});checks++;return}
  for(let i=start;i<all.length&&all[i].n<=remaining;i++)gen(remaining-all[i].n,i,[...kids,all[i].t])
 }
 gen(n-1,0,[]);all.push(...cur)
}
let state=12345678;function rand(n){state=(Math.imul(state,1664525)+1013904223)>>>0;return state%n}
for(let z=0;z<500;z++){const n=3+rand(500),t=Array.from({length:n},()=>[]);for(let i=1;i<n;i++)t[rand(i)].push(t[i]);calc(t[0]);checks++}
console.log({checks,rootedShapes:all.length});
