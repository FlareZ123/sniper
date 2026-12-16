// Seeded exact boundary diagnostics for reflection-quotient-aligned-agent57.md.
const run=()=>{
let seed=16938403; const rand=n=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)%n};
const shuffle=a=>{for(let i=a.length-1;i>0;i--){let j=rand(i+1);[a[i],a[j]]=[a[j],a[i]]}return a};
const assert=(x,msg)=>{if(!x)throw Error(msg)};
const graph=(n,E)=>{const a=Array.from({length:n},()=>[]);for(const [x,y,z] of E){a[x].push([y,z]);a[y].push([x,z])}return a};
const solve=(n,E)=>{const a=graph(n,E),b=Array(n).fill(-1);let count=0;for(let i=0;i<n;i++)if(b[i]<0){count++;b[i]=0;let q=[i];for(const x of q)for(const [y,z] of a[x]){if(b[y]<0){b[y]=b[x]^z;q.push(y)}else if(b[y]!=(b[x]^z))return null}}return {b,count}};
const parity=r=>{let p=[rand(2)];for(let i=1;i<r;i++)p.push(p[i-1]^(i%2?1:rand(2)));return p};
const refl=(C,p,e)=>{let r=C.length,L=C.map(x=>x+e[x]*r);return [L.concat(L.slice().reverse().map(x=>(x+r)%(2*r))),p.concat(p.slice().reverse().map(x=>x^1))]};
const literal=(C,p,e,classes)=>{let r=C.length,[L,q]=refl(C,p,e);assert(new Set(classes.flat()).size===2*r && classes.flat().length===2*r,"partition");for(let s of classes){let S=new Set(s),I=L.map((x,i)=>S.has(x)?q[i]:-1).filter(x=>x>=0);assert(I.length===s.length && I.length%2===1,"odd size");for(let i=1;i<I.length;i++)assert(I[i]!=I[i-1],"internal parity");assert(I[0]===I.at(-1),"wrap parity")}};
const full=(C,p,e)=>{let r=C.length,[L,q]=refl(C,p,e),E=[];for(let i=1;i<2*r;i+=2){let j=(i+1)%(2*r);E.push([L[i],L[j],1^q[i]^q[j]^(j===0?1:0)])}return E};
const quotient=(R,B,p,q,e,f)=>{let r=R.length,E=[],tags=Array.from({length:r},()=>[]);for(let [C,h,s] of [[R,p,e],[B,q,f]]){tags[C[0]].push(1);tags[C[r-1]].push(0);for(let i=1;i<r-1;i+=2)E.push([C[i],C[i+1],+(h[i]===h[i+1]),s[C[i]]^s[C[i+1]]])}let a=Array.from({length:r},()=>[]);E.forEach(([x,y,d,v],i)=>{a[x].push([y,i]);a[y].push([x,i])});let visited=new Set(),c=0,b=0,ok=true;for(let x of R)if(!visited.has(x)){let Q=[x],edges=new Set(),end=[];visited.add(x);for(let y of Q){end.push(...tags[y]);for(let [z,i] of a[y]){edges.add(i);if(!visited.has(z)){visited.add(z);Q.push(z)}}}if(end.length){assert(end.length===2,"path deficiency");if(end[0]!==end[1])ok=false;c++}else{let d=0,v=0;for(let i of edges){d^=E[i][2];v^=E[i][3]}b+=d;if(d&&!v)ok=false;c+=2-v}}return {ok,c,b}};
const groups=(R,B,p,q,e,f,U)=>{let r=R.length,out=[];for(let G of [U,new Set(R.filter(x=>!U.has(x)))]){let E=[];for(let [C,h,s] of [[R,p,e],[B,q,f]]){let I=C.map((x,i)=>G.has(x)?i:-1).filter(i=>i>=0);assert(I.length%2===1,"group size");for(let i=0;i+1<I.length;i+=2)assert(h[I[i]]!==h[I[i+1]],"phase");for(let i=1;i+1<I.length;i+=2){let x=C[I[i]],y=C[I[i+1]];E.push([x,y,+(h[I[i]]===h[I[i+1]])^s[x]^s[y]])}}let g=[...G],M=new Map(g.map((x,i)=>[x,i])),S=solve(g.length,E.map(([x,y,z])=>[M.get(x),M.get(y),z]));if(!S)return null;let A=g.map((x,i)=>x+r*S.b[i]);out.push(A,A.map(x=>(x+r)%(2*r)))}return out};
let general=0,aligned=0,two=0,four=0,split=0,splitok=0;
for(let r=2;r<=100;r+=2)for(let t=0;t<120;t++){
let R=Array.from({length:r},(_,i)=>i),B=shuffle(R.slice()),p=parity(r),q=parity(r),e=R.map(()=>rand(2)),f=R.map(()=>rand(2));
let test=()=>{let Q=quotient(R,B,p,q,e,f),F=solve(2*r,full(R,p,e).concat(full(B,q,f)));assert(Q.ok===!!F,"quotient feasibility");if(F){assert(Q.c===F.count,"quotient count");let cls=[R.concat(R.map(x=>x+r)).filter(x=>F.b[x]===0),R.concat(R.map(x=>x+r)).filter(x=>F.b[x]===1)];literal(R,p,e,cls);literal(B,q,f,cls)}return F};test();general++;
let mate=C=>{let a=[];for(let i=0;i<r;i+=2){a[C[i]]=C[i+1];a[C[i+1]]=C[i]}return a},M=mate(R),N=mate(B),K=new Set([0]),todo=[0];for(let x of todo)for(let y of [M[x],N[x]])if(!K.has(y)){K.add(y);todo.push(y)}
let X=R.filter(x=>K.has(x)),Y=B.filter(x=>K.has(x)),rr=X.length,mp=new Map(X.map((x,i)=>[x,i])),u=X.map(x=>mp.get(x)),v=Y.map(x=>mp.get(x)),pp=X.map(x=>p[R.indexOf(x)]),qq=Y.map(x=>q[B.indexOf(x)]),ee=X.map(x=>e[x]),ff=X.map(x=>f[x]);
let G=new Set([X.at(-1)]),T=[X.at(-1)],re=new Set(X.slice(-2)),be=new Set(Y.slice(-2));for(let x of T){for(let [y,cut] of [[M[x],re],[N[x],be]])if(!(cut.has(x)&&cut.has(y))&&!G.has(y)){G.add(y);T.push(y)}}
let cls=groups(u,v,pp,qq,ee,ff,new Set([...G].map(x=>mp.get(x))));split++;if(cls){literal(u,pp,ee,cls);literal(v,qq,ff,cls);splitok++}
let pairs=shuffle(Array.from({length:r/2},(_,i)=>[2*i+1,(2*i+2)%r]));B=pairs.flatMap(a=>rand(2)?a:a.slice().reverse());let wrap=B.findIndex(x=>x===0),last=B.slice(-2),C;
if(last.includes(0)){C=groups(R,B,p,q,e,f,new Set([r-1]));four++}
else if(wrap%2===1){let j=Math.min(...last);C=groups(R,B,p,q,e,f,new Set(R.slice(j+1,r-1)));four++}
else{let F=test();assert(F,"aligned two");C=[Array.from({length:2*r},(_,i)=>i).filter(i=>F.b[i]===0),Array.from({length:2*r},(_,i)=>i).filter(i=>F.b[i]===1)];two++}
assert(C,"aligned construction");literal(R,p,e,C);literal(B,q,f,C);aligned++;
}
return {general,aligned,two,four,split,splitok,seed:seed>>>0};
};
if(typeof module!=="undefined"&&require.main===module)console.log(run());
