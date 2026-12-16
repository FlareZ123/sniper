// Exact small-integer normal-cone feasibility census. All determinants/products remain small integers, so JS Number operations are exact here.
function run(){
const det=(a,b,c)=>a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]);
const signs=[];for(let a=-1;a<=1;a++)for(let b=-1;b<=1;b++)for(let c=-1;c<=1;c++)if(a||b||c)signs.push([a,b,c]);signs.sort((a,b)=>a.filter(Boolean).length-b.filter(Boolean).length);
function feasible(C,nonnegative){for(const S of signs){let I=[0,1,2].filter(i=>S[i]),d=I.length;let Q=Array.from({length:d},(_,j)=>Array.from({length:d},(_,i)=>Number(i===j)));let seen=new Set(Q.map(q=>q.join(",")));
const add=q=>{if(q.every(v=>v===0))return;let g=q.join(",");if(!seen.has(g)){seen.add(g);Q.push(q)}};
for(const col of C){let q=I.map(i=>col[i]<0?0:S[i]*col[i]),pos=I.some(i=>col[i]<0&&S[i]>0),neg=I.some(i=>col[i]<0&&S[i]<0);
if(nonnegative){if(!pos)add(q);if(!neg)add(q.map(x=>-x));}else if(!pos&&!neg){add(q);add(q.map(x=>-x));}}
let mask=0;const test=v=>{if(v.every(x=>x===0))return false;if(v.reduce((a,b)=>a+b,0)<0)v=v.map(x=>-x);if(v.reduce((a,b)=>a+b,0)<=0)return false;for(const q of Q)if(q.reduce((a,b,i)=>a+b*v[i],0)<0)return false;for(let i=0;i<d;i++)if(v[i]>0)mask|=1<<i;return mask===(1<<d)-1};
if(d===1){if(test([1]))return true;}else if(d===2){for(const q of Q)if(test([q[1],-q[0]]))return true;}else{for(let i=0;i<Q.length;i++)for(let j=i+1;j<Q.length;j++){let a=Q[i],b=Q[j];if(test([a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]]))return true;}}
}return false}
function pattern(C,positive){let f=0,D=[0,0,0],s=[0,0,0];for(const c of C){let I=[0,1,2].filter(i=>c[i]>=0);if(I.length===3)f++;else if(I.length===2)D[3-I[0]-I[1]]++;else if(I.length===1)s[I[0]]++;}let types=D.filter(Boolean).length;let bad=positive?(f>=2&&types>0)||(f===1&&D.every(x=>x>=2)):(f>=2&&types>0)||(f>=1&&types>=2)||types===3||(f===1&&types===1&&D.some((x,i)=>x>=2&&s[i]>0));let key=JSON.stringify([f,...D,...s]);return {bad,key}}
function census(vals,n,positive){const types=[];for(const a of vals)for(const b of vals)for(const c of vals)types.push([a,b,c]);let total=0,badData=0,patterns=new Set(),witness=new Set();function visit(C,start){if(C.length<n){for(let j=start;j<types.length;j++)visit([...C,types[j]],j);return}total++;let {bad,key}=pattern(C,positive);if(bad)patterns.add(key);let non=feasible(C,true);if(non)return;let real=feasible(C,false);if(real){badData++;if(!bad)throw Error("false good pattern "+JSON.stringify(C));witness.add(key)}}visit([],0);if([...patterns].some(k=>!witness.has(k)))throw Error("no witness in alphabet for "+[...patterns].filter(k=>!witness.has(k)).join(";"));return{total,badData,badPatterns:patterns.size}}
const result={nonnegative:census([-1,0,1],4,false),positive:census([-1,1,4],4,true)};
const C=[[1,1,1],[1,4,-1],[4,1,-1],[1,-1,4],[4,-1,1],[-1,1,4],[-1,4,1]];
if(feasible(C,true)||!feasible(C,false)||!pattern(C,true).bad)throw Error("positive width7");
result.positiveWidthSevenWitness="PASS";
let seed=1234567;const rnd=()=>{seed=(Math.imul(seed,1664525)+1013904223)|0;return seed>>>0};let sampled=0;for(let t=0;t<5000;t++){let n=3+rnd()%8,C=Array.from({length:n},()=>Array.from({length:3},()=>[-1,0,1,2,4][rnd()%5]));let positive=C.every(c=>c.every(x=>x!==0));let {bad}=pattern(C,positive);if(!bad&&!feasible(C,true)&&feasible(C,false))throw Error("sample false good");sampled++;}result.sampled=sampled;return result
}
console.log(JSON.stringify(run(),null,2));
