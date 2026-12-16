// Complete exact rank-six, total-eight, negative-mass-one slice.
// Node.js, no packages. See rank6_intermediate_agent115.md for exhaustive reduction.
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

function quotientExact(a,b){let rem=[...a],q=Array(Math.max(1,a.length-b.length+1)).fill(0n);for(let i=a.length-b.length;i>=0;i--){const lead=rem[i+b.length-1],den=b[b.length-1];assert(lead%den===0n,"noninteger quotient");q[i]=lead/den;for(let j=0;j<b.length;j++)rem[i+j]-=q[i]*b[j];}assert(rem.every(v=>v===0n),"nonzero division remainder");return trim(q)}

function homogeneousEval(p,num,den){let out=p[p.length-1],pow=den;for(let i=p.length-2;i>=0;i--){out=out*num+p[i]*pow;pow*=den;}return out}

const parity=x=>{x^=x>>>4;x^=x>>>2;x^=x>>>1;return x&1};
const star=[1n,0n,6n,24n,12n,8n,10n,0n,3n];
const intermediate=[1n,1n,4n,20n,22n,6n,4n,4n,1n,1n];
function transformed(p){
 const first=p.findIndex(c=>c!==0n);
 if(first<0)return [0n];
 const R=p.slice(first),d=R.length-1,C=Array(d+1).fill(0n);
 for(let i=0;i<R.length;i++)for(let j=0;j<=d-i;j++)C[i+j]+=R[i]*choose(d-i,j);
 return C;
}
function positive(p){const c=transformed(p);return c.every(v=>v>=0n)&&c.some(v=>v>0n)}
function literal(pos,neg){
 assert(!pos.includes(0)&&neg>0&&!pos.includes(neg),"noncanonical labels");
 const P=Array(10).fill(0n);
 for(let t=0;t<64;t++){const w=pos.reduce((s,g)=>s+parity(t&g),0)-parity(t&neg);assert(w>=0,"unexpected negative witness weight");P[w]++}
 return trim(P);
}
assert(equal(literal([1,2,4,8,16,32,57,58,60],56),star),"hybrid literal weights");
assert(equal(literal([2,3,4,5,8,9,16,17,32],1),intermediate),"singleton literal weights");
const factor=[0n,0n,1n,-1n,-1n,1n];
assert(equal(sub(star,family(6)),mul(factor,[1n,-7n,-4n,-4n,-1n,-1n])),"full crossing");
assert(equal(sub(star,comparator(6)),mul(factor,[-1n,5n,1n,3n])),"nonnegative crossing");
assert(equal(sub(intermediate,star),mul([0n,1n,-2n,0n,2n,-1n],[1n,0n,-4n,0n,-1n])),"M1 crossing");
assert(homogeneousEval([-1n,7n,4n,4n,1n,1n],1n,6n)===2311n,"alpha rational sign");
assert(homogeneousEval([-1n,5n,1n,3n],1n,6n)===-27n,"beta rational sign");

let compositions=0,canonical=0;
const spectra=new Map();
function inspect(n){
 compositions++;
 const labels=[];
 for(let i=0;i<8;i++)for(let j=0;j<n[i];j++)labels.push(i);
 const piv=[],span=new Set([0]);
 for(let i=0;i<9&&piv.length<3;i++)if(!span.has(labels[i])){
  piv.push(i);for(const q of [...span])span.add(q^labels[i]);
 }
 if(piv.length<3)return;
 const frees=[];
 for(let i=0;i<9;i++)if(!piv.includes(i))frees.push(i);
 const pivotMask=Array(8).fill(0);
 for(let p=0;p<8;p++){
  let image=0,word=0;
  for(let j=0;j<3;j++)if(p>>j&1){image^=labels[piv[j]];word|=1<<piv[j]}
  pivotMask[image]=word;
 }
 const codeBasis=frees.map(i=>(1<<i)^pivotMask[labels[i]]);
 const G=labels.map((_,i)=>codeBasis.reduce((v,word,j)=>v|(((word>>i)&1)<<j),0));
 if(G.includes(0))return;
 const wpos=Array.from({length:64},(_,t)=>G.reduce((s,g)=>s+parity(t&g),0));
 for(let neg=1;neg<64;neg++){
  if(G.includes(neg))continue;
  const P=Array(10).fill(0n);
  for(let t=0;t<64;t++){
   const w=wpos[t]-parity(t&neg);
   assert(w>=0,"negative weight with positive rank six");
   P[w]++;
  }
  canonical++;
  const key=P.map(String).join(",");
  if(!spectra.has(key))spectra.set(key,{P,n:[...n],G:[...G],neg});
 }
}
function compose(n,left){
 if(n.length===7){inspect([...n,left]);return}
 for(let v=0;v<=left;v++)compose([...n,v],left-v);
}
compose([],9);
assert(compositions===11440,"composition census");
assert(canonical===365419,"canonical-parameter census");
assert(spectra.size===625,"spectrum census");
let equalsStar=0,equalsIntermediate=0,strict=0,minTwoSpectra=0;
for(const d of spectra.values()){
 if(d.P[0]===1n&&d.P[1]===0n)minTwoSpectra++;
 if(equal(d.P,star)){equalsStar++;continue}
 if(equal(d.P,intermediate)){equalsIntermediate++;continue}
 assert(positive(sub(d.P,star)),"uncertified spectrum "+d.P.map(String).join(","));
 strict++;
}
assert(equalsStar===1&&equalsIntermediate===1&&strict===623,"dominance census");
assert(minTwoSpectra===28,"minimum-two sector census");

const binomial10=Array.from({length:11},(_,i)=>choose(10,i));
const rankFiveNumerator=sub(binomial10,mul([0n,16n],intermediate));
const rankFiveQuotient=quotientExact(rankFiveNumerator,[1n,-2n,1n]);
assert(equal(rankFiveQuotient,[1n,-4n,20n,100n,70n,-60n,-76n,-36n,-15n]),"rank-five quotient");
assert(equal(transformed(rankFiveQuotient),[1n,4n,20n,192n,800n,1536n,1408n,512n,0n]),"rank-five positivity certificate");
assert(positive(rankFiveQuotient),"rank-five strict bound");

function gcd(a,b){while(b)[a,b]=[b,a%b];return a<0n?-a:a}
function exactZ(p,num,den){
 const value=homogeneousEval(p,num,den),bottom=64n*den**BigInt(p.length-1),g=gcd(value,bottom);
 return String(value/g)+"/"+String(bottom/g);
}
assert(exactZ(star,1n,6n)==="721273/35831808","hybrid rational value");
assert(exactZ(family(6),1n,6n)==="78301909/3869835264","full rational value");
assert(exactZ(comparator(6),1n,6n)==="22589/1119744","nonnegative rational value");
console.log(JSON.stringify({compositions,canonical,spectra:spectra.size,minTwoSpectra,strictDominance:strict,equalitySpectra:equalsStar+equalsIntermediate,rankFiveCertificate:"PASS",literalConstructions:"PASS",factorizations:"PASS",rationalWitness:"PASS",status:"PASS"}));

