// Verify the finite witness certificate using exact BigInt cyclic arithmetic.
// Factor primality is assumed from the cited Cunningham tables.
import { readFileSync } from 'node:fs';
import { strict as assert } from 'node:assert';
const data=JSON.parse(readFileSync(new URL('./witnesses-3001.json',import.meta.url),'utf8'));
function eligible(p){
  if(p<=5 || p%2===0) return false;
  for(let d=3;d*d<=p;d+=2) if(p%d===0) return false;
  let x=2,k=1;
  while(x!==1){x=x*2%p;k++;}
  return k===p-1;
}
function operations(p){
  const B=BigInt(p),mask=(1n<<B)-1n,identity=mask^1n;
  // Dilate bits, then fold exponent 2j modulo p.
  let w=1;while(w<p)w*=2;
  const masks=[];
  for(let s=w/2;s>=1;s/=2){
    let block=(1n<<BigInt(s))-1n,m=0n;
    for(let i=0;i<2*w;i+=2*s)m|=block<<BigInt(i);
    masks.push([BigInt(s),m]);
  }
  function square(x){
    for(const [s,m] of masks)x=(x|(x<<s))&m;
    return (x&mask)^(x>>B);
  }
  const rotate=(x,s)=>((x<<s)|(x>>(B-s)))&mask;
  function power(S,n){
    // Start from identity 1 of the ambient cyclic ring, not even-ideal identity.
    // All exponents tested are positive, so outputs belong to the even ideal.
    assert(n>0n);
    let x=1n;const sh=S.map(BigInt);
    for(const bit of n.toString(2)){
      x=square(x);
      if(bit==='1'){let y=0n;for(const s of sh)y^=rotate(x,s);x=y;}
    }
    return x;
  }
  return {identity,power,square};
}
const seen=new Set(), hist={};let powers=0;
for(const r of data.records){
  const {p,pattern,factors}=r;
  assert(eligible(p)&&p<=data.bound&&!seen.has(p));seen.add(p);
  assert(pattern.length===4&&new Set(pattern).size===4);
  assert(pattern.every(t=>Number.isSafeInteger(t)&&0<=t&&t<p));
  assert(pattern[0]===0&&pattern[1]===1&&pattern[2]===2&&pattern[3]<=15);
  const N=(1n<<BigInt(p-1))-1n,fs=factors.map(BigInt);
  assert(fs.every(t=>t>1n));
  assert.equal(fs.reduce((a,b)=>a*b,1n),N);
  const {identity,power}=operations(p);
  assert.equal(power(pattern,N),identity);
  for(const ell of new Set(fs)){
    assert.equal(N%ell,0n);
    assert.notEqual(power(pattern,N/ell),identity, 'order failure p='+p+' factor='+ell);
    powers++;
  }
  hist[pattern[3]]=(hist[pattern[3]]??0)+1;
}
const expected=[];
for(let p=7;p<=data.bound;p+=2)if(eligible(p))expected.push(p);
assert.deepEqual(expected.filter(p=>!seen.has(p)),data.missing);
assert.equal(seen.size,157);
assert.deepEqual(data.missing,[2459,2531,2579,2699,2819,2843,2939,2963]);
console.log(JSON.stringify({verified:seen.size,eligible:expected.length,orderTests:powers,missing:data.missing,histogram:hist,primeLabels:'published Cunningham factors, not independently certified'},null,2));
