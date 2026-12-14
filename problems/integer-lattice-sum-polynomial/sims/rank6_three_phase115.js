#!/usr/bin/env node
"use strict";
/* Direct algebra for the exact rank-six three-phase theorem on 0<x<=sqrt(5)-2.
The complete finite parity inputs have separate exhaustive checkers.
This file certifies the literal attaining systems and every comparison factor. */
function trim(a){while(a.length>1&&a[a.length-1]===0n)a.pop();return a}
function add(a,b){const c=Array(Math.max(a.length,b.length)).fill(0n);for(let i=0;i<c.length;i++)c[i]=(a[i]||0n)+(b[i]||0n);return trim(c)}
function sub(a,b){return add(a,b.map(v=>-v))}
function mul(a,b){const c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return trim(c)}
function choose(n,k){if(k<0||k>n)return 0n;let c=1n;for(let i=1;i<=k;i++)c=c*BigInt(n+1-i)/BigInt(i);return c}
function equal(a,b){return JSON.stringify(trim([...a]).map(String))===JSON.stringify(trim([...b]).map(String))}
function assert(v,msg){if(!v)throw new Error(msg)}
function balanced(r){const s=r+2,q=Math.floor(s/3),j=s%3;return [0,1,2].map(i=>q+(i<j?1:0))}
function comparator(r){const abc=balanced(r);let E=[1n],O=[1n];for(const n of abc){const e=Array(n+1).fill(0n),o=Array(n+1).fill(0n);for(let j=0;j<=n;j++)(j%2?o:e)[j]=choose(n,j);E=mul(E,trim(e));O=mul(O,trim(o));}return add(E,O)}
function family(r){const p=Array(2*r-1).fill(0n);for(let k=0;k<r;k++)p[2*k]=choose(r-1,k);p[3]+=1n<<BigInt(r-1);return trim(p)}
function homogeneousEval(p,num,den){let out=p[p.length-1],pow=den;for(let i=p.length-2;i>=0;i--){out=out*num+p[i]*pow;pow*=den;}return out}
const PF=family(6),PF5=family(5),Q=comparator(6),Q5=comparator(5);
const PA=[1n,0n,6n,24n,12n,8n,10n,0n,3n];
const PI=mul([1n,1n],PF5),sq=[1n,-2n,1n],evenSq=[1n,0n,-2n,0n,1n],fac=[0n,0n,1n,-1n,-1n,1n];
let factors=0;
function factor(p,q,parts){const f=parts.reduce(mul,[1n]);assert(equal(sub(p,q),f),"factor "+factors);factors++;}
factor(PA,PF,[fac,[1n,-7n,-4n,-4n,-1n,-1n]]);
factor(PA,Q,[fac,[-1n,5n,1n,3n]]);
factor(PI,Q,[[0n,1n],sq,[1n,2n,1n],[1n,-3n,4n,1n,1n]]);
factor(mul([1n,1n],Q5),Q,[[0n,1n],sq,evenSq]);
factor([1n,0n,12n,0n,38n,0n,12n,0n,1n],Q,[[0n,0n,1n],[1n,-4n,6n,-4n,1n],[5n,2n,1n]]);
factor([1n,0n,7n,24n,7n,8n,17n],PA,[[0n,0n,1n],evenSq,[1n,0n,-3n]]);
factor([1n,0n,8n,16n,13n,16n,10n],Q,[[0n,0n,1n],evenSq,[1n,-2n]]);
const b=[3n,-16n,7n,16n,-7n,0n,-3n];
factor([1n,0n,9n,8n,19n,24n,3n],PA,[[0n,0n,1n],b]);
factor([1n,0n,9n,8n,19n,24n,3n],Q,[[0n,0n,2n],sq,[1n,1n],[1n,-4n,-1n]]);
const cert=b.map((_,k)=>b.slice(0,k+1).reduce((s,c,j)=>s+c*5n**BigInt(6-j)*choose(6-j,k-j),0n));
assert(cert.every(x=>x>0n)&&cert[6]===3072n,"closed c1 interval");
assert(homogeneousEval([-1n,7n,4n,4n,1n,1n],1n,6n)===2311n,"alpha bracket");
assert(homogeneousEval([-1n,5n,1n,3n],1n,6n)===-27n,"beta lower bracket");
assert(homogeneousEval([-1n,5n,1n,3n],1n,5n)===8n,"beta upper bracket");
assert(homogeneousEval(PA,1n,5n)===568128n&&568128n<2n*390625n,"nonpositive-weight exclusion");
assert(homogeneousEval(PA.slice(2),1n,4n)===52899n&&52899n<14n*4096n,"large parity coefficient exclusion");
assert(homogeneousEval([1n,-4n,-1n],1n,5n)===4n&&homogeneousEval([1n,-4n,-1n],1n,4n)===-1n,"lambda enclosure");
assert(homogeneousEval(Q,1n,4n)===29350n&&29350n<2n*16384n,"nonpositive exclusion through lambda");
assert(homogeneousEval(Q.slice(2),1n,4n)===12966n&&12966n<14n*1024n,"large coefficient exclusion through lambda");
function parity(n){let out=0;while(n){out^=n&1;n>>>=1;}return out}
function literal(pos,neg){const w=[];for(let t=0;t<64;t++)w.push(pos.reduce((s,g)=>s+parity(t&g),0)-neg.reduce((s,[g,k])=>s+k*parity(t&g),0));assert(Math.min(...w)===0,"literal negative weight");const p=Array(Math.max(...w)+1).fill(0n);for(const v of w)p[v]++;return p}
assert(equal(literal([2,3,4,5,8,9,16,17,32,33],[[1,2]]),PF),"full paired construction");
assert(equal(literal([1,2,4,8,16,32,57,58,60],[[56,1]]),PA),"hybrid construction");
assert(equal(literal([1,2,4,8,16,32,51,60],[]),Q),"balanced construction");
assert(Q.reduce((s,c,k)=>s+c*BigInt(k*k),0n)===1152n,"Q equality moment");
console.log(JSON.stringify({literalConstructions:3,exactFactors:factors,phaseBracket:"PASS",closedInterval:"0<x<=sqrt(5)-2",nonpositiveWeights:"EXCLUDED",unitWeightResidual:"PASS",paritySectorComparisons:"PASS",equalityMoment:"PASS",status:"PASS"}));

