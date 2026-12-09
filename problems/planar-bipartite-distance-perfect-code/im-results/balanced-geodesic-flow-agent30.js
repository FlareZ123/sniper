"use strict";
function gcd(a,b){while(b){[a,b]=[b,a%b]}return a}

function weights(delta,p){
  let b=[delta,...p.map(x=>delta-x)],W=[[1n,1n]],D=[1n];
  for(let j=1;j<=p.length;j++){let [a,c]=W[j-1];a*=BigInt(b[j-1]);c*=BigInt(p[j-1]);let g=gcd(a,c);W.push([a/g,c/g]);D.push(D[j-1]*BigInt(p[j-1]))}
  let l=W.reduce((s,[a,c])=>s*c/gcd(s,c),1n),n=W.map(([a,c])=>a*(l/c));
  return {b,W,D,n}
}

function graph(delta,p,bip,cap=5000){
  let {b,n}=weights(delta,p);let N=n.reduce((s,a)=>s+a,0n)*BigInt(2*delta)*(bip?2n:1n);
  if(N>BigInt(cap))return null;
  let ns=n.map(x=>Number(x)*2*delta),L=[],k=0;
  for(let a of ns){L.push(Array.from({length:a},()=>k++))}
  let G=Array.from({length:k},()=>[]);
  function edge(u,v){if(u===v||G[u].includes(v))throw Error("bad edge");G[u].push(v);G[v].push(u)}
  for(let j=0;j<p.length;j++)for(let t=0;t<ns[j]*b[j];t++)edge(L[j][Math.floor(t/b[j])],L[j+1][t%ns[j+1]]);
  let h=p.length,m=ns[h];
  for(let a=1;a<=Math.floor(b[h]/2);a++)for(let i=0;i<m;i++)edge(L[h][i],L[h][(i+a)%m]);
  if(b[h]%2)for(let i=0;i<m/2;i++)edge(L[h][i],L[h][i+m/2]);
  let R=L[0];
  if(bip){let H=Array.from({length:2*k},()=>[]);for(let u=0;u<k;u++)for(let v of G[u])for(let s=0;s<2;s++)H[2*u+s].push(2*v+1-s);G=H;R=R.flatMap(v=>[2*v,2*v+1])}
  if(G.some(a=>a.length!==delta))throw Error("bad degree");
  return {G,R}
}

function check(G,R,p,delta){
 let n=G.length,h=p.length,{b,W,D}=weights(delta,p),d=Array(n).fill(-1),g=Array(n).fill(0n),Q=R.slice();
 for(let v of R){d[v]=0;g[v]=1n}
 for(let i=0;i<Q.length;i++){let v=Q[i];for(let u of G[v]){if(d[u]<0){d[u]=d[v]+1;Q.push(u)}if(d[u]===d[v]+1)g[u]+=g[v]}}
 if(d.some(x=>x<0||x>h))return [false,false];
 let I=d.every((j,v)=>g[v]%D[j]===0n);
 let sz=Array(h+1).fill(0n);for(let j of d)sz[j]++;
 let eq=W.every(([a,c],j)=>sz[j]*c===a*BigInt(R.length));
 let direct=d.every((j,v)=>G[v].filter(u=>d[u]===j-1).length===(j?p[j-1]:0)&&G[v].filter(u=>d[u]===j+1).length===(j<h?b[j]:0));
 if(I){if(W.some(([a,c],j)=>sz[j]*c>a*BigInt(R.length))||eq!==direct)throw Error("metric mismatch")}
 let P=[d.map(j=>j===0?1n:0n)],A=x=>G.map(a=>a.reduce((s,v)=>s+x[v],0n));
 P.push(A(P[0]));for(let j=2;j<=h;j++)P.push(A(P[j-1]).map((x,v)=>x-BigInt(b[j-2]*p[j-2])*P[j-2][v]));
 let poly=d.every((_,v)=>P.reduce((s,x,j)=>s+x[v]*(D[h]/D[j]),0n)===D[h]);
 let cong=p.every((a,j)=>j+1===h||a===1||P[j+1].every(x=>x%D[j+1]===0n));
 if((poly&&cong)!==direct)throw Error("polynomial mismatch");
 return [I,direct]
}

function run(){
 let pos=0,vertices=0,gen=0,genV=0,tests=0,integ=0,exact=0;
 for(let h=9;h<=25;h++)for(let t=1;t<=2*h;t++){if(gcd(t,2*h+1)!==1)continue;let p=Array.from({length:h},(_,j)=>(j+1)*t%(2*h+1)<=h?1:2),z=graph(3,p,true);if(!z)continue;if(!check(z.G,z.R,p,3)[1])throw Error("positive failed");pos++;vertices+=z.G.length}
 let state=301382;function rnd(n){state=(Math.imul(state,1664525)+1013904223)>>>0;return state%n}
 for(let delta=3;delta<=8;delta++)for(let h of [1,2,5,9,13])for(let k=0;k<6;k++){let p=Array.from({length:h},()=>Math.floor(delta/2)+((delta%2)?rnd(2):0)),z=graph(delta,p,!!(k%2),10000);if(!z)continue;if(!check(z.G,z.R,p,delta)[1])throw Error("balanced failed");gen++;genV+=z.G.length}
 // all root sets up to half of each small cubic circulant (opposite matching).
 for(let n of [6,8,10,12,14]){let G=Array.from({length:n},(_,i)=>[(i+1)%n,(i+n-1)%n,(i+n/2)%n]);for(let m=1;m<(1<<n);m++){let R=Array.from({length:n},(_,v)=>v).filter(v=>m&(1<<v));if(R.length>n/2)continue;for(let p of [[1,2],[2,1],[1,1,2],[2,2,1]]){let [a,b]=check(G,R,p,3);tests++;integ+=+a;exact+=+b}}}
 return {pos,vertices,gen,genV,tests,integ,exact}
}
console.log(JSON.stringify(run()));
