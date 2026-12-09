// Exact integer diagnostic for the weighted Bhargava field threshold and free cubes.
// Run: node verify_weighted_threshold_agent42.js
function exactThresholdDiagnostic(){
 let seed=20261204;
 const rnd=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return Math.floor(seed*n/4294967296);};
 const pop=x=>{let k=0;while(x){x&=x-1;k++;}return k;};
 const bits=x=>{let a=[];for(let i=0;x;i++,x>>>=1)if(x&1)a.push(i);return a;};
 const mod=(a,p)=>(a%p+p)%p;
 const inv=(a,p)=>{for(let b=1;b<p;b++)if(mod(a*b,p)===1)return b;throw Error("zero inverse");};
 const pow=(a,b,p)=>{let r=1;while(b-- >0)r=mod(r*a,p);return r;};
 function rank(M,p){let A=M.map(r=>r.map(x=>mod(x,p))), h=A.length,w=h?A[0].length:0,k=0;for(let j=0;j<w&&k<h;j++){let i=k;while(i<h&&!A[i][j])i++;if(i===h)continue;[A[k],A[i]]=[A[i],A[k]];let u=inv(A[k][j],p);for(let l=j;l<w;l++)A[k][l]=mod(A[k][l]*u,p);for(let i=k+1;i<h;i++){let c=A[i][j];for(let l=j;l<w;l++)A[i][l]=mod(A[i][l]-c*A[k][l],p);}k++;}return k;}
 function tree(L,D,parent,strict,n){let node={L,D,parent,mask:L.reduce((a,x)=>a|(1<<x),0),children:[],n};if(L.length===1){node.inc=[rnd(9)-4];return node;}let h=2+rnd(Math.min(L.length,4)-1),ls=L.slice();for(let i=ls.length-1;i>0;i--){let j=rnd(i+1);[ls[i],ls[j]]=[ls[j],ls[i]];}let chunks=Array.from({length:h},(_,i)=>[ls[i]]);for(let i=h;i<ls.length;i++)chunks[rnd(h)].push(ls[i]);node.children=chunks.map(c=>tree(c,D-1-rnd(3),D,strict,n));if(strict)node.inc=L.map((_,i)=>parent===null?0:(D-parent)*i);else{let t=rnd(7)-3;node.inc=L.map(()=>{let x=t;t-=rnd(3);return x;});}return node;}
 function marg(v){if(v.L.length===1){v.A=v.inc.slice();v.B=[];v.m=1;return 1;}let M=Math.max(...v.children.map(marg));v.B=v.children.flatMap((c,j)=>c.A.map((a,i)=>({a,j,i}))).sort((x,y)=>y.a-x.a||x.j-y.j||x.i-y.i);v.A=v.B.map((b,i)=>b.a+v.inc[i]);v.m=M;for(let i=0;i<v.B.length;){let j=i+1;while(j<v.B.length&&v.B[j].a===v.B[i].a)j++;v.m=Math.max(v.m,j-i);i=j;}return v.m;}
 function matrix(v,p){if(!v.children.length){let r=Array(v.n).fill(0);r[v.L[0]]=1;return [r];}let ms=v.children.map(c=>matrix(c,p)),out=[];for(let i=0;i<v.B.length;){let j=i+1;while(j<v.B.length&&v.B[j].a===v.B[i].a)j++;for(let k=0;k<j-i;k++){let row=Array(v.n).fill(0);for(let l=i;l<j;l++){let b=v.B[l],u=pow(l-i,k,p),r=ms[b.j][b.i];for(let z=0;z<v.n;z++)row[z]=mod(row[z]+u*r[z],p);}out.push(row);}i=j;}return out;}
 function score(v,S){let k=pop(v.mask&S),z=v.inc.slice(0,k).reduce((a,b)=>a+b,0);return z+v.children.reduce((a,c)=>a+score(c,S),0);}
 function literal(v){let best=Array(v.L.length+1).fill(-Infinity),val=new Map();for(let S=v.mask;;S=(S-1)&v.mask){let x=score(v,S),k=pop(S);val.set(S,x);best[k]=Math.max(best[k],x);if(!S)break;}v.good=new Set([...val].filter(([S,x])=>x===best[pop(S)]).map(([S])=>S));v.children.forEach(literal);}
 function perms(v){return [v,...v.children.flatMap(perms)];}
 function f2patterns(n){let out=new Set(),m=1<<n,byrank=Array.from({length:n+1},()=>[]);for(let s=0;s<m;s++)byrank[pop(s)].push(s);function walk(span,k,pat){for(let S of byrank[k])if(span.every(z=>!z||(z&S)))pat|=1n<<BigInt(S);if(k===n){out.add(pat.toString());return;}let seen=new Set(span);for(let v=1;v<m;v++)if(!seen.has(v)){let cos=span.map(x=>x^v);for(let x of cos)seen.add(x);walk(span.concat(cos),k+1,pat);}}walk([0],0,0n);return out;}
 const f2=Array.from({length:6},(_,n)=>f2patterns(n));
 let matdec=0,resdec=0,f2dec=0,free=0,strictCases=0,generalCases=0,caseSizes=Array(9).fill(0),thresholds=Array(9).fill(0);
 function checkCube(v){for(let i=0;i<v.B.length;){let j=i+1;while(j<v.B.length&&v.B[j].a===v.B[i].a)j++;let m=j-i,found=false;for(let C of v.good){if(pop(C)!==i)continue;let U=v.mask^C;for(let R=U;;R=(R-1)&U){if(pop(R)===m){let ok=true;for(let S=R;;S=(S-1)&R){if(!v.good.has(C|S)){ok=false;break;}if(!S)break;}if(ok){found=true;break;}}if(!R)break;}if(found)break;}if(!found)throw Error("free cube missing");free++;i=j;}}
 for(let strict of [true,false])for(let t=0;t<500;t++){let n=1+rnd(8),v=tree(Array.from({length:n},(_,i)=>i),rnd(7)-3,null,strict,n),m=marg(v);literal(v);for(let w of perms(v))checkCube(w);if(!strict){generalCases++;continue;}strictCases++;caseSizes[n]++;thresholds[m]++;let p=[2,3,5,7,11].find(q=>q>=m);let A=matrix(v,p);for(let S=0;S<(1<<n);S++){let cols=bits(S),k=cols.length,ok=rank(A.slice(0,k).map(r=>cols.map(j=>r[j])),p)===k;if(ok!==v.good.has(S))throw Error("constructive minor failure");matdec++;}
 for(let w of perms(v)){let last=-1;for(let k=0;k<=n;k++){let a=rank(A.slice(0,k).map(r=>w.L.map(j=>r[j])),p);if(a===last)continue;last=a;for(let S=w.mask;;S=(S-1)&w.mask){if(pop(S)===a){let cols=bits(S),ok=rank(A.slice(0,k).map(r=>cols.map(j=>r[j])),p)===a;if(ok!==w.good.has(S))throw Error("restriction failure");resdec++;}if(!S)break;}}}
 if(n<=5){let pat=0n;for(let S of v.good)pat|=1n<<BigInt(S);if(f2[n].has(pat.toString())!==(m<=2))throw Error("F2 necessity mismatch");f2dec++;}
 }
 return {seed:20261204,strictCases,generalCases,matdec,resdec,f2dec,free,caseSizes,thresholds,distinctF2FlagPatterns:f2.map(x=>x.size)};
}
console.log(JSON.stringify(exactThresholdDiagnostic(),null,2));
