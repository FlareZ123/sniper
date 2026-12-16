"use strict";
// Agent13: exact p=5 five-constant-pool capacity checker.
// Each pool consists of two odd constant binary fibers differing by delta=1.
// Aggregate pair mass N lies in {0,1,2}; full pool size is 2N+2.
// No moments, compressed matching, endpoint search, or support-minimality input.
const cases = [
 {name:"I", labels:[1,5,25,31,30], binary:[4,6,8,10,14], bound:7, sharp:[0,2,2,2,1]},
 {name:"II",labels:[1,5,25,106,105],binary:[4,6,8,10,14],bound:7,sharp:[0,1,2,2,2]},
 {name:"III",labels:[1,5,25,46,105],binary:[4,6,8,10,14],bound:7,sharp:[0,1,2,2,2]},
 {name:"IV",labels:[1,5,25,46,26],binary:[4,6,8,10,12],bound:5,sharp:[0,0,2,2,1]}
];
function assert(v,s){if(!v)throw Error(s);}
function digits(x){return [x%5,Math.floor(x/5)%5,Math.floor(x/25)%5,Math.floor(x/125)%5];}
// A proper physical zero subset with these five pool totals exists exactly
// when this function accepts. Any positive odd count has a free delta bit.
// A positive even count below full pool size also has a free delta bit;
// a full even count forces delta, and a zero count forces zero.
function validCounts(n,c,cs) {
 const cap=n.map(x=>2*x+2);
 if(c.every(x=>x===0)||c.some((x,i)=>x<0||x>cap[i]))return false;
 const sum=[0,0,0,0];let quotient=0,forced=0,free=false;
 for(let i=0;i<5;i++){
  const y=digits(cs.labels[i]);for(let j=0;j<4;j++)sum[j]+=c[i]*y[j];
  if(c[i]%2){quotient^=cs.binary[i]>>1;free=true;}
  else if(c[i]>0){if(c[i]===cap[i])forced^=1;else free=true;}
 }
 return sum.every(x=>x%5===0)&&quotient===0&&(free||forced===0);
}
function firstWitness(n,cs) {
 const cap=n.map(x=>2*x+2),c=[0,0,0,0,0];
 function rec(i) {
  if(i===5)return validCounts(n,c,cs)?c.slice():null;
  for(c[i]=0;c[i]<=cap[i];c[i]++){const w=rec(i+1);if(w)return w;}
  return null;
 }
 return rec(0);
}
function main() {
 const summary=[],certificates=[];
 for(const cs of cases) {
  let profiles=0,max=-1,zeroFree=0,violating=0;
  const n=[0,0,0,0,0];
  function rec(i) {
   if(i<5){for(n[i]=0;n[i]<=2;n[i]++)rec(i+1);return;}
   profiles++;const total=n.reduce((a,b)=>a+b,0),w=firstWitness(n,cs);
   if(w)assert(validCounts(n,w,cs),"invalid witness");
   else {zeroFree++;max=Math.max(max,total);}
   if(total>cs.bound){
    assert(w!==null,"capacity violation without witness");
    violating++;certificates.push({case:cs.name,N:n.slice(),counts:w});
   }
  }
  rec(0);
  assert(profiles===243,"profile coverage");
  assert(max===cs.bound,"sharp maximum");
  assert(firstWitness(cs.sharp,cs)===null,"sharp profile has a zero subset");
  summary.push({case:cs.name,profiles,zeroFree,max,violating,sharp:cs.sharp});
 }
 assert(certificates.length===159,"witness coverage");
 return {summary,certificates};
}
const result=main();
if(typeof process!=="undefined"&&process.argv.includes("--witnesses"))
 console.log(JSON.stringify(result.certificates));
else console.log(JSON.stringify(result.summary));
