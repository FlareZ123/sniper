// Node.js, no dependencies. Exact integer diagnostics for Hamiltonian four-type theorem.
"use strict";
function interval(n,d,k,l){
  if(k===d||l===0)return null;
  let H=[0,2*d+1,2*k+1,2*l].sort((a,b)=>a-b); H.push(2*n);
  let B=0,O=0,odd=0,mA=0,mB=0;
  for(let i=0;i<4;i++){let x=H[i]+1,len=H[i+1]-x,m=Math.floor(len/2);
    if(len%2){O+=m;odd++;}else if(x%2){B+=m;mB=Math.max(mB,m);}else mA=Math.max(mA,m);
  }
  if(odd!==0&&odd!==2)throw Error("odd count");
  return odd===2?[B,B+O]:[B-mB,B+mA-1];
}
function literal(n,d,k,l){
  if(k===d||l===0)return [];
  const holes=new Set([0,2*d+1,2*k+1,2*l]), values=new Set();
  function visit(i,m,b){
    if(m===n-3){values.add(b);return;}
    if(i>=2*n||m+Math.floor((2*n-i)/2)<n-3)return;
    visit(i+1,m,b);
    if(i+1<2*n&&!holes.has(i)&&!holes.has(i+1))visit(i+2,m+1,b+(i%2));
  }
  visit(1,0,0);return [...values].sort((a,b)=>a-b);
}
function mm(G){
  let n=G.length,mt=Array(n).fill(-1);
  function dfs(i,S){for(let j of G[i])if(!S[j]){S[j]=true;if(mt[j]<0||dfs(mt[j],S)){mt[j]=i;return true;}}return false;}
  return G.reduce((s,_,i)=>s+dfs(i,Array(n).fill(false)),0);
}
let literalChecks=0,hallChecks=0,badChecks=0;
for(let n=5;n<=10;n++)for(let d=0;d<n;d++)for(let k=0;k<n;k++)for(let l=0;l<n;l++){
  let r=interval(n,d,k,l),a=literal(n,d,k,l);
  let b=r?Array.from({length:Math.max(0,r[1]-r[0]+1)},(_,i)=>r[0]+i):[];
  if(JSON.stringify(a)!==JSON.stringify(b))throw Error(JSON.stringify({n,d,k,l,a,b}));
  literalChecks++;
}
for(let n=5;n<=40;n++)for(let d=0;d<n;d++){
 let E=Array.from({length:n},(_,k)=>Array.from({length:n},(_,l)=>interval(n,d,k,l)));
 for(let b=1;b<n-3;b++){
  let G=E.map(row=>row.map((v,l)=>!v||b<v[0]||b>v[1]?l:-1).filter(l=>l>=0));
  let exists=mm(G)===n,expected=d===b+1&&b!==n-3-b;
  if(exists!==expected)throw Error(JSON.stringify({n,d,b,exists,expected}));hallChecks++;
  if(expected&&b<n-3-b){let Q=Array.from({length:n},(_,k)=>k<=d?k:(k===n-1?d+1:k+1));if(!Q.every((l,k)=>G[k].includes(l)))throw Error("bad Q");badChecks++}
 }
}
console.log(JSON.stringify({literalChecks,hallChecks,badChecks}));
