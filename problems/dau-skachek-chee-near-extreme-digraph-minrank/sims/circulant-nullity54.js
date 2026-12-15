'use strict';
function regression(){
 const assert=(x,m)=>{if(!x)throw Error(m)};
 function field(p,r=1,mod=[0]){
  const q=p**r,dig=x=>Array.from({length:r},(_,i)=>Math.floor(x/p**i)%p),enc=a=>a.reduce((s,x,i)=>s+((x%p+p)%p)*p**i,0);
  const A=Array.from({length:q},(_,a)=>Array.from({length:q},(_,b)=>enc(dig(a).map((x,i)=>x+dig(b)[i]))));
  const N=Array.from({length:q},(_,a)=>enc(dig(a).map(x=>-x)));
  const M=Array.from({length:q},(_,a)=>Array.from({length:q},(_,b)=>{const x=dig(a),y=dig(b),z=Array(2*r-1).fill(0);for(let i=0;i<r;i++)for(let j=0;j<r;j++)z[i+j]+=x[i]*y[j];for(let i=2*r-2;i>=r;i--)for(let j=0;j<r;j++)z[i-r+j]-=z[i]*mod[j];return enc(z.slice(0,r))}));
  const V=Array(q).fill(0);for(let a=1;a<q;a++){for(let b=1;b<q;b++)if(M[a][b]===1){V[a]=b;break}assert(V[a],"not field")}
  return {q,p,r,add:(a,b)=>A[a][b],mul:(a,b)=>M[a][b],neg:a=>N[a],inv:a=>{assert(a!==0,"division zero");return V[a]},num:a=>((a%p)+p)%p};
 }
 const I=[[1,0,0],[0,1,0],[0,0,1]],fields=[[2],[3],[5],[7],[11],[13],[17],[19],[2,2,[1,1]],[2,3,[1,1,0]],[2,4,[1,1,0,0]],[2,5,[1,0,1,0,0]],[3,2,[1,0]],[3,3,[1,2,0]],[5,2,[2,0]],[7,2,[1,0]]].map(x=>field(...x));
 function det(F,a,b,c){const {add,mul,neg}=F;let r=0;for(let i=0;i<3;i++){const j=(i+1)%3,k=(i+2)%3;const minor=add(mul(b[j],c[k]),neg(mul(b[k],c[j])));r=add(r,mul(a[i],minor))}return r}
 function check(F,V){const n=V.length;for(let i=0;i<n;i++){assert(det(F,V[i],V[(i+1)%n],V[(i+2)%n])!==0,`basis q${F.q} n${n} i${i}`);assert(det(F,V[i],V[(i+1)%n],V[(i+3)%n])===0,`span q${F.q} n${n} i${i}`)}}
 function root(F){const {q,add,mul,neg}=F;for(let t=0;t<q;t++)if(add(add(mul(t,t),neg(t)),1)===0)return t;return null}
 function base7(F){assert(F.p===2,"char2");return [...I,[1,1,0],[0,1,1],[1,1,1],[1,0,1]]}
 function base8(F){const {add,neg,inv}=F,t=root(F);assert(t!==null,"root");const u=inv(add(t,neg(1))),w=neg(inv(t));return [...I,[1,1,0],[0,1,1],[t,t,1],[1,add(1,u),u],[neg(1),0,add(1,w)]]}
 function base10(F){if(F.p===2)return base7(F).concat(I);const {num,inv}=F,b=inv(num(2));return [...I,[1,0,0],[0,1,1],[0,0,1],[1,1,1],[0,1,b],[num(-2),num(-2),num(-1)],[1,0,b]]}
 function base11(F){if(F.q===3||F.q===4)return base8(F).concat(I);const {q,add,mul,neg,inv}=F;let d=null,D;for(let x=1;x<q;x++){if(x===neg(1))continue;const y=add(add(mul(x,x),x),1);if(y){d=x;D=y;break}}assert(d!==null,"parameter");const b=mul(neg(d),inv(D)),u=mul(b,add(1,d)),c=inv(u),z=add(add(b,neg(1)),neg(u));return [...I,[1,0,0],[0,1,1],[0,0,1],[1,1,1],[0,1,b],[c,c,add(1,c)],[1,add(1,d),add(1,mul(d,b))],[neg(1),0,z]]}
 function construct(F,n){let V;if(n%3===0)V=[];else if(n===7)return F.p===2?base7(F):null;else if(n===8)return root(F)!==null?base8(F):null;else if(n%3===1)V=base10(F);else if(F.q===2){if(n===11)return null;V=base7(F).concat(base7(F))}else V=base11(F);while(V.length<n)V=V.concat(I);assert(V.length===n,"length");return V}
 function walk(F,n){
  const {q,add,mul,inv}=F,Q=q**3,vec=Array.from({length:Q},(_,i)=>[i%q,Math.floor(i/q)%q,Math.floor(i/(q*q))]),code=a=>a[0]+q*a[1]+q*q*a[2],norm=a=>{const z=inv(a.find(x=>x!==0));return code(a.map(x=>mul(x,z)))};
  const comb=(a,b,t)=>norm(vec[a].map((x,i)=>add(x,mul(t,vec[b][i])))),key=(a,b,c)=>(a*Q+b)*Q+c,decode=k=>[Math.floor(k/(Q*Q)),Math.floor(k/Q)%Q,k%Q],start=key(1,q,q*q);let A=new Set([start]),B=new Set([start]);
  for(let i=0;i<Math.floor(n/2);i++){const C=new Set();for(const z of A){const [a,b,c]=decode(z);for(let t=0;t<q;t++)C.add(key(b,c,comb(a,b,t)))}A=C}
  for(let i=0;i<Math.ceil(n/2);i++){const C=new Set();for(const z of B){const [a,b,c]=decode(z);for(let t=0;t<q;t++)C.add(key(comb(c,a,t),a,b))}B=C}
  return [...A].some(x=>B.has(x))
 }
 let constructed=0,excluded=0,walkChecks=0;
 for(const F of fields){for(let n=6;n<=60;n++){const V=construct(F,n);if(V){check(F,V);constructed++}else excluded++}if(F.q<=9)for(const n of [7,8,10,11]){assert(walk(F,n)===Boolean(construct(F,n)),`walk q${F.q} n${n}`);walkChecks++}}
 let binaryCounts=[],R=new Set([1*64+2*8+4]);for(let i=0;i<=11;i++){binaryCounts.push(R.size);if(i===11)break;const S=new Set();for(const z of R){const a=z>>6,b=(z>>3)&7,c=z&7;S.add((b<<6)+(c<<3)+a);S.add((b<<6)+(c<<3)+(a^b))}R=S}assert(!R.has(1*64+2*8+4),"binary length11");
 function acyclic(n,removed){const S=new Set(removed),d=Array(n).fill(0),N=Array.from({length:n},(_,i)=>[(i+1)%n,(i+3)%n]);for(let u=0;u<n;u++)if(!S.has(u))for(const v of N[u])if(!S.has(v))d[v]++;const Q=Array.from({length:n},(_,i)=>i).filter(i=>!S.has(i)&&!d[i]);for(const u of Q)for(const v of N[u])if(!S.has(v)&&!--d[v])Q.push(v);return Q.length===n-S.size}
 let fvsChecks=0;for(let n=6;n<=40;n++){assert(acyclic(n,[0,1,2]),"upper FVS");for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){assert(!acyclic(n,[i,j]),"lower FVS");fvsChecks++}}
 function inverse(W){return W.slice().reverse().map(([a,b,t])=>[a,b,-t])}
 function remote(k,from,to,t){const P=[from];while(P.at(-1)!==to)P.push((P.at(-1)+1)%k);const l=P.length-1;if(l===1)return [[to,from,t]];
  function prefix(start){const W=[];for(let i=l-2;i>=start;i--)W.push([P[i+1],P[i],1]);return W}
  const A=prefix(0),B=prefix(1);return [...inverse(A),[P[l],P[l-1],t],...A,...inverse(B),[P[l],P[l-1],-t],...B];
 }
 const wordLengths={};let generalSteps=0;for(let k=3;k<=24;k++){
  const W=[];for(let i=k-2;i>=0;i--)W.push([i+1,i,1],...remote(k,i+1,i,-1),[i+1,i,1]);
  let V=Array.from({length:k},(_,i)=>Array.from({length:k},(_,j)=>BigInt(+(i===j)))),L=0;
  function step(t){const a=V[0],b=V[1];V.shift();V.push(a.map((x,i)=>x+BigInt(t)*b[i]));L++}
  for(const [a,b,t] of W){assert(a===(b+1)%k,"nonadjacent elementary");for(let j=0;j<k;j++)step(j===b?t:0)}step(0);
  assert(L===k*(k-1)*(4*k-6)+1,"universal length");for(let i=0;i<k;i++)for(let j=0;j<k;j++)assert(i===j?(V[i][j]===1n||V[i][j]===-1n):V[i][j]===0n,"integral closure");
  generalSteps+=L;wordLengths[k]=L;
 }
 return {status:"PASS",fields:fields.map(F=>F.q),constructed,excluded,walkChecks,binaryCounts,fvsChecks,generalSteps,wordLengths};
}
console.log(JSON.stringify(regression()));
