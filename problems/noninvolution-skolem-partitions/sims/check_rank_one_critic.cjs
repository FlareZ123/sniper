// Independent finite certificate verifier; node check_rank_one_critic.cjs
const fs = require("node:fs");
const path = require("node:path");
function verify(cases){
 const expected={}; for(const p of [2,4]){expected[`C${p}_cyclic27`]=[p,27];expected[`C${p}_product3x9`]=[p,3,9];expected[`C${p}_cube3`]=[p,3,3,3];}
 for(let l=1;l<20;l++)if(([1,2].includes(l%4)&&l<6)||([0,3].includes(l%4)&&l<20))expected[`cyclic6m_${l}`]=[6*l];
 if(Object.keys(cases).length!==Object.keys(expected).length)throw Error("case count");
 let triples=0,labels=0;
 for(const [k,ms] of Object.entries(expected)){
  const [mods,ts]=cases[k];if(JSON.stringify(mods)!==JSON.stringify(ms))throw Error(k+" moduli");
  const n=mods.reduce((a,b)=>a*b,1), decode=x=>{const out=[];for(let i=mods.length-1;i>=0;i--){out.unshift(x%mods[i]);x=Math.floor(x/mods[i]);}return out;},encode=x=>x.reduce((s,t,i)=>s*mods[i]+t,0);
  const neg=x=>encode(decode(x).map((v,i)=>(mods[i]-v)%mods[i]));
  const l=n/6,a=[1,2].includes(l%4)?1:2; const allowed=x=>k.startsWith("C")?x%9!==0:![0,3*l,a,2*a,n-a,n-2*a].includes(x);
  const seen=new Set();
  for(const t of ts){if(t.length!==3||t.some(x=>!Number.isInteger(x)||x<0||x>=n))throw Error(k+" labels");
   const u=t.map(decode);if(mods.some((m,i)=>u.reduce((s,row)=>s+row[i],0)%m!==0))throw Error(k+" sum");
   for(const x of [...t,...t.map(neg)]){if(!allowed(x)||seen.has(x))throw Error(k+" repeat/excluded "+x);seen.add(x);}
  }
  for(let x=0;x<n;x++)if(seen.has(x)!==allowed(x))throw Error(k+" cover "+x);
  triples+=ts.length;labels+=seen.size;
 }
 return {cases:Object.keys(expected).length,goodSixes:triples,labels};
}
console.log(verify(JSON.parse(fs.readFileSync(path.join(__dirname,"rank_one_critic.json"),"utf8"))));
