// Odd-group quotient and all-order parity-compatible reflected covers.
const run=()=>{
let seed=8675309; const rand=n=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)%n};
const sh=a=>{for(let i=a.length-1;i>0;i--){let j=rand(i+1);[a[i],a[j]]=[a[j],a[i]]}return a};
const A=(n)=>Array.from({length:n},(_,i)=>i), assert=(x,msg)=>{if(!x)throw Error(msg)};
const solve=(n,E)=>{let a=Array.from({length:n},()=>[]),b=Array(n).fill(-1),c=0;for(let [x,y,z] of E){a[x].push([y,z]);a[y].push([x,z])}for(let i=0;i<n;i++)if(b[i]<0){b[i]=0;c++;let Q=[i];for(let x of Q)for(let [y,z] of a[x]){if(b[y]<0){b[y]=b[x]^z;Q.push(y)}else if(b[y]!=(b[x]^z))return null}}return {b,c}};
const refl=(C,p,e,r)=>{let L=C.map(x=>x+e[x]*r);return [L.concat(L.slice().reverse().map(x=>(x+r)%(2*r))),p.concat(p.slice().reverse().map(x=>x^1))]};
const literal=(C,p,e,r,cls)=>{let [L,q]=refl(C,p,e,r);for(let s of cls){let S=new Set(s),I=L.map((x,i)=>S.has(x)?q[i]:-1).filter(x=>x>=0);assert(I.length===s.length && I.length%2===1,"odd size");for(let i=1;i<I.length;i++)assert(I[i]!=I[i-1],"internal parity");assert(I[0]===I.at(-1),"wrap parity")}};
const exact=(R,B,p,q,e,f,G)=>{let r=R.length,g=G.size,labels=[...G],M=new Map(labels.map((x,i)=>[x,i])),D=[],E=[],T=Array.from({length:g},()=>[]),vpos=new Map(),dpos=new Map();
for(let [C,h,s] of [[R,p,e],[B,q,f]]){let I=C.map((x,i)=>G.has(x)?i:-1).filter(i=>i>=0),X=I.map(i=>M.get(C[i])),H=I.map(i=>h[i]),S=labels.map(x=>s[x]);for(let i=0;i<g-1;i+=2)if(H[i]===H[i+1])return {phase:false};
let [L,z]=refl(X,H,S,g);
for(let i=1;i<2*g;i+=2){let j=(i+1)%(2*g);E.push([L[i],L[j],1^z[i]^z[j]^(j===0?1:0)])}
for(let i=1;i<g-1;i+=2)D.push([X[i],X[i+1],+(H[i]===H[i+1]),S[X[i]]^S[X[i+1]]]);
}
for(let i=0;i<D.length;i++){let [x,y]=D[i];T[x].push([y,i]);T[y].push([x,i])}
let seen=new Set(),c=1,tc=0,b=0,ok=true,eqok=true,paths=0;
for(let x=0;x<g;x++)if(!seen.has(x)){let Q=[x],ed=new Set();seen.add(x);for(let y of Q)for(let [z,i] of T[y]){ed.add(i);if(!seen.has(z)){seen.add(z);Q.push(z)}}if(ed.size===Q.length-1){paths++;continue}assert(ed.size===Q.length,"quotient cycle");let d=0,v=0;for(let i of ed){d^=D[i][2];v^=D[i][3]}let dx=0,vx=0;for(let j of Q){let y=labels[j];dx^=p[R.indexOf(y)]^q[B.indexOf(y)];vx^=e[y]^f[y]}assert(d===dx&&v===vx,"cycle parity identity");if(d&&!v)ok=false;if(d!==v)eqok=false;c+=2-v;b+=d;tc++}
assert(paths===1,"one path");let F=solve(2*g,E),H=solve(2*g,E.concat(A(g).map(x=>[x,x+g,1])));
assert(!!F===ok && (!F||F.c===c),"unrestricted count");assert(!!H===eqok && (!H||H.c===1+tc),"equivariant count");
let cls=null;if(F){cls=[0,1].map(t=>A(2*g).filter(x=>F.b[x]===t).map(x=>labels[x%g]+(x>=g?r:0)));literal(R,p,e,r,cls);literal(B,q,f,r,cls)}
return {phase:true,ok,eqok,b,cls}
};
let checks=0,phase=0,success=0,strict=0,global=0,kind=[0,0];
for(let r=1;r<=99;r+=2)for(let t=0;t<100;t++){let R=A(r),B=sh(R.slice()),p=R.map(()=>rand(2)),q=R.map(()=>rand(2)),e=R.map(()=>rand(2)),f=R.map(()=>rand(2)),G=new Set(R);
// Half of tests force the local odd phase, half leave it unrestricted.
if(t%2===0)for(let i=0;i<r-1;i+=2){p[i+1]=p[i]^1;q[i+1]=q[i]^1}
let F=exact(R,B,p,q,e,f,G);checks++;if(F.phase){phase++;if(F.ok)success++;if(F.ok&&!F.eqok)strict++}
}
for(let m=2;m<=100;m++)for(let t=0;t<100;t++){let R=A(m),p=R.map(i=>i%2),q=p.slice(),e=R.map(()=>rand(2)),B,f;
if(t%2===0){let ev=sh(R.filter(x=>x%2===0)),od=sh(R.filter(x=>x%2===1));B=R.map(i=>(i%2?od:ev).pop());if(m%2===0 && rand(2))B.reverse();f=R.map(()=>rand(2));kind[0]++}
else{B=sh(R.slice());let c=rand(2),pos=new Map(B.map((x,i)=>[x,i]));f=R.map(x=>e[x]^x%2^pos.get(x)%2^c);kind[1]++}
let J=new Set(R);if(m%2){let x=R.find(x=>x%2===0&&B.indexOf(x)%2===0);J.delete(x)}
let X=R.filter(x=>J.has(x)),Y=B.filter(x=>J.has(x));let mate=C=>{let M=new Map();for(let i=0;i<C.length;i+=2){M.set(C[i],C[i+1]);M.set(C[i+1],C[i])}return M},M=mate(X),N=mate(Y),K=new Set([X[0]]),todo=[X[0]];
for(let x of todo)for(let y of [M.get(x),N.get(x)])if(!K.has(y)){K.add(y);todo.push(y)}
X=X.filter(x=>K.has(x));Y=Y.filter(x=>K.has(x));let re=new Set(X.slice(-2)),be=new Set(Y.slice(-2)),U=new Set([X.at(-1)]),T=[X.at(-1)];
for(let x of T)for(let [y,cut] of [[M.get(x),re],[N.get(x),be]])if(!(cut.has(x)&&cut.has(y))&&!U.has(y)){U.add(y);T.push(y)}
let V=new Set(X.filter(x=>!U.has(x))),F=exact(R,B,p,q,e,f,U),H=exact(R,B,p,q,e,f,V);assert(F.ok&&H.ok,"parity-compatible construction");
let cls=F.cls.concat(H.cls),S=[2*m].concat(R.filter(x=>!K.has(x)).flatMap(x=>[x,x+m]));cls.push(S);
// Full literal odd cyclic gaps, including the fixed label (represented by 2*m).
for(let [C,s] of [[R,e],[B,f]]){let [L]=refl(C,p,s,m);L=[2*m,...L];let flat=cls.flat();assert(flat.length===2*m+1&&new Set(flat).size===2*m+1,"full partition");for(let W of cls){let Wset=new Set(W),I=L.map((x,i)=>Wset.has(x)?i:-1).filter(i=>i>=0);assert(I.length===W.length&&I.length%2===1,"full class");for(let i=0;i<I.length;i++){let d=I[(i+1)%I.length]-I[i]+(i===I.length-1?L.length:0);assert(d%2===1,"full cyclic gap")}}}global++;
}
return {checks,phase,success,strict,global,kind,seed:seed>>>0}
};
if(typeof module!=="undefined"&&require.main===module)console.log(run());
