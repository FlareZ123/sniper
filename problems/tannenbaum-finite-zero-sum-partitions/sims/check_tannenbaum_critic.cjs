// Independent check of the exact source-revision certificates.
// node check_tannenbaum_critic.cjs (from this directory or any cwd)
const fs=require("node:fs"),path=require("node:path");
const read=name=>fs.readFileSync(path.join(__dirname,name),"utf8");
function check(two,mixed,compact){
const check=(ms,rows,hm,t,blocks)=>{
 const h=rows.length,n=ms.reduce((a,b)=>a*b,1)*h,e=2**ms.length,f=(n-e)/2;
 const decode=x=>{const out=[rows[x%h]];let u=Math.floor(x/h);for(let i=ms.length-1;i>=0;i--){out.unshift(u%ms[i]);u=Math.floor(u/ms[i]);}return out;};
 const seen=new Set();let pairCount=0,tripleCount=0;
 for(const b of blocks){if(b.length===2)pairCount++;else if(b.length===3)tripleCount++;else throw Error("block size");
  const a=b.map(v=>{if(!Number.isInteger(v)||v<=0||v>=n||seen.has(v))throw Error("label "+v);seen.add(v);return decode(v);});
  for(let i=0;i<ms.length;i++)if(a.reduce((s,u)=>s+u[i],0)%ms[i]!==0)throw Error("2-primary sum");
  for(let i=0;i<rows[0].length;i++){const sum=a.reduce((s,u)=>s+u.at(-1)[i],0);if(hm?sum%hm!==0:sum!==0)throw Error("row sum");}
 }
 if(seen.size!==n-1||pairCount!==f-t||tripleCount!==(e-1+2*t)/3||t<0||t>f)throw Error("profile");
 return seen.size;
};
const expectedTwo=new Set(), expectedMixed=new Set(), add=(out,ms,pat,ts)=>ts.forEach(t=>out.add(ms.join("x")+(pat?"_"+pat:"")+"_"+t)),range=(a,b)=>Array.from({length:Math.floor((b-a)/3)+1},(_,i)=>a+3*i);
add(expectedTwo,[4,2,2],"",[4]);add(expectedTwo,[4,2,2,2],"",[0,3,6]);add(expectedTwo,[8,2,2],"",range(4,10));add(expectedTwo,[4,4,2],"",range(4,10));add(expectedTwo,[4,4,4],"",range(4,28));
const rows={pair:[[0],[-1],[1]],six:[[0,0],[1,0],[-1,0],[0,1],[0,-1],[-1,-1],[1,1]],I2:[[0],[-2],[-1],[1],[2]],I8:[[0],...Array.from({length:16},(_,i)=>[i<8?i-8:i-7])],C11:Array.from({length:11},(_,i)=>[i])};
for(const [p,h] of Object.entries(rows)){const f=4*(h.length-1);add(expectedMixed,[2,2,2],p,range(4,f));}
add(expectedMixed,[4,2,2,2],"pair",range(0,40));add(expectedMixed,[4,2],"I2",range(0,18));add(expectedMixed,[4,2],"I8",range(0,66));add(expectedMixed,[4,2,2,2],"I2",[27,51]);
let nTwo=0,nMixed=0,totalLabels=0,nPrime=0;
for(const m of two.matchAll(/^theorem base_\S+ : valid (\[[^\]]+\]) (\d+) (\[\[.*\]\]) = true := by decide$/gm)){const ms=JSON.parse(m[1]),t=+m[2],b=JSON.parse(m[3]);if(!expectedTwo.delete(ms.join("x")+"_"+t))throw Error("unexpected two case");totalLabels+=check(ms,[[0]],0,t,b);nTwo++;}
const jsonMap=new Map(compact.profiles.map(([k,t,hex])=>[k+"_"+t,hex]));
for(const m of mixed.matchAll(/^theorem base_\S+ : valid (\[[^\]]+\]) rows(\w+) (\d+) (\d+) (\[\[.*\]\]) = true := by decide$/gm)){
 const ms=JSON.parse(m[1]),pat=m[2].toLowerCase()==="pair"?"pair":m[2].toLowerCase()==="six"?"six":m[2],hm=+m[3],t=+m[4],b=JSON.parse(m[5]),key=ms.join("x")+"_"+pat+"_"+t;
 if(!expectedMixed.delete(key))throw Error("unexpected mixed "+key);
 if(hm!==(pat==="C11"?11:0))throw Error("row modulus");
 totalLabels+=check(ms,rows[pat],hm,t,b);nMixed++;
 const hex=b.flat().map(x=>x.toString(16).padStart(2,"0")).join("");if(hex!==jsonMap.get(key))throw Error("data mismatch "+key);jsonMap.delete(key);
}
if(expectedTwo.size||expectedMixed.size||jsonMap.size)throw Error("missing cases "+[...expectedTwo,...expectedMixed,...jsonMap.keys()].join(","));
const primeExpected=new Set([5,11,17,23,29,41,47,71,89,113]);for(const [p,m,bs] of compact.primes){
 if(!primeExpected.delete(p)||m!==(p===11?5:2))throw Error("prime reserve");
 const seen=new Set();
 for(const b of bs){if(b.length!==3)throw Error("prime size");for(const v of b){if(v<=m||v>(p-1)/2||seen.has(v))throw Error("prime label");seen.add(v);}
  if(![0,1,2,3,4,5,6,7].some(k=>b.reduce((s,x,i)=>s+((k>>i&1)?x:-x),0)%p===0))throw Error("prime sum");}
 if(seen.size!==(p-1)/2-m)throw Error("prime cover");nPrime++;
}
if(primeExpected.size)throw Error("prime missing");
return {nTwo,nMixed,nPrime,totalLabels};
}
console.log(check(read("TannenbaumTwoGroups34.lean"),read("TannenbaumMixed34.lean"),JSON.parse(read("mixed_compact.json"))));
