// Independent A28 finite audit. Run: node check_tannenbaum_agent28.cjs
const fs=require("node:fs"),path=require("node:path"),crypto=require("node:crypto");
const names=["TannenbaumTwoGroups34.lean","TannenbaumMixed34.lean","mixed_compact.json"], pins=["d406b06f6f592ff124c832b3c84b43114ae19745","eb1a6f0e21e2286fa86bae30cfc997f164a31390","8c24d2eb12c1113f827b76347ec83b09d5f45579"];
const values=names.map((n,i)=>{const b=fs.readFileSync(path.join(__dirname,n));const sha=crypto.createHash("sha1").update("blob "+b.length+"\0").update(b).digest("hex");if(sha!==pins[i])throw Error("pin drift "+n);return b.toString("utf8")});
function audit(pure,mixed,compact){
 const A=(b,m)=>{if(!b)throw Error(m)};
 const prod=xs=>xs.reduce((a,b)=>a*b,1);
 const mod=(a,m)=>((a%m)+m)%m;
 const decode=(x,ms)=>{let a=[];for(let i=ms.length-1;i>=0;i--){a.unshift(x%ms[i]);x=Math.floor(x/ms[i])}return a};
 const rows={Pair:[[0],[-1],[1]],Six:[[0,0],[1,0],[-1,0],[0,1],[0,-1],[-1,-1],[1,1]],I2:[[0],...Array.from({length:5},(_,i)=>i-2).filter(Boolean).map(x=>[x])],I8:[[0],...Array.from({length:17},(_,i)=>i-8).filter(Boolean).map(x=>[x])],C11:Array.from({length:11},(_,i)=>[i])};
 const expected=new Set(),seen=new Set(),expectedMixed=new Map(),actualMixed=new Map();let labels=0,blocks=0,pc=0,mc=0,pr=0;
 const profiles=(ms,tag="")=>{let h=tag?rows[tag].length:1,e=2**ms.length,f=(prod(ms)*h-e)/2;return Array.from({length:f+1},(_,t)=>t).filter(t=>t!==1&&(e-1+2*t)%3===0)};
 const key=(ms,tag,t)=>`${ms.join("x")}${tag?"_"+tag:""}:${t}`;
 const add=(ms,tag="",ts=profiles(ms,tag))=>{for(const t of ts)expected.add(key(ms,tag,t))};
 for(const ms of [[4,2,2],[4,2,2,2],[8,2,2],[4,4,2],[4,4,4]])add(ms);
 for(const tag of Object.keys(rows))add([2,2,2],tag);
 add([4,2,2,2],"Pair");add([4,2],"I2");add([4,2],"I8");add([4,2,2,2],"I2",[27,51]);
 function check(ms,tag,t,bs){
  const k=key(ms,tag,t);A(expected.has(k)&&!seen.has(k),"profile "+k);seen.add(k);
  let rr=tag?rows[tag]:[[0]],h=rr.length,n=prod(ms)*h,e=2**ms.length,f=(n-e)/2;
  let flat=bs.flat();A(flat.length===n-1&&new Set(flat).size===n-1&&flat.every(x=>Number.isInteger(x)&&x>0&&x<n),"coverage "+k);
  A(bs.filter(b=>b.length===2).length===f-t&&bs.filter(b=>b.length===3).length===(e-1+2*t)/3&&bs.every(b=>b.length===2||b.length===3),"sizes "+k);
  for(const b of bs){
   let ds=b.map(x=>decode(Math.floor(x/h),ms)),rs=b.map(x=>rr[x%h]);
   A(ms.every((m,j)=>mod(ds.reduce((s,d)=>s+d[j],0),m)===0),"group sum "+k);
   A(rr[0].every((_,j)=>{let s=rs.reduce((a,r)=>a+r[j],0);return tag==="C11"?mod(s,11)===0:s===0}),"row sum "+k);
  }
  labels+=flat.length;blocks+=bs.length;
  if(tag){mc++;let ct=tag==="Pair"||tag==="Six"?tag.toLowerCase():tag;actualMixed.set(`${ms.join("x")}_${ct}:${t}`,flat.map(x=>x.toString(16).padStart(2,"0")).join(""))}else pc++;
 }
 for(const l of pure.split("\n").filter(l=>l.startsWith("theorem base_"))){let m=l.match(/^theorem \S+ : valid (\[[^\]]+\]) (\d+) (\[\[.*\]\]) = true := by decide$/);A(m,"pure parse");check(JSON.parse(m[1]),"",+m[2],JSON.parse(m[3]))}
 const actualPrimes=new Map();
 for(const l of mixed.split("\n").filter(l=>l.startsWith("theorem base_")||l.startsWith("theorem prime_"))){
  if(l.startsWith("theorem base_")){let m=l.match(/^theorem \S+ : valid (\[[^\]]+\]) rows(\w+) (\d+) (\d+) (\[\[.*\]\]) = true := by decide$/);A(m&&+m[3]===(m[2]==="C11"?11:0),"mixed parse");check(JSON.parse(m[1]),m[2],+m[4],JSON.parse(m[5]));}
  else {let m=l.match(/^theorem \S+ : validPrimeCover (\d+) (\d+) (\[.*\]) = true := by decide$/);A(m,"prime parse");let p=+m[1],r=+m[2],bs=JSON.parse(m[3]),flat=bs.flat(),n=(p-1)/2;A(!actualPrimes.has(p)&&flat.length===n-r&&new Set(flat).size===flat.length&&flat.every(x=>x>r&&x<=n),"prime coverage "+p);for(const b of bs){A(b.length===3&&Array.from({length:8},(_,s)=>s).some(s=>mod(b.reduce((a,x,j)=>a+((s>>j)&1?-x:x),0),p)===0),"prime signed sum "+p)}actualPrimes.set(p,[r,bs]);pr++;}
 }
 A(seen.size===expected.size,"missing profiles");
 for(const [tag,t,hex] of compact.profiles){let k=`${tag}:${t}`;A(!expectedMixed.has(k),"duplicate compact");expectedMixed.set(k,hex)}
 A(expectedMixed.size===actualMixed.size&&[...expectedMixed].every(([k,h])=>actualMixed.get(k)===h),"compact mismatch");
 const isPrime=p=>p>=2&&Array.from({length:Math.floor(Math.sqrt(p))-1},(_,i)=>i+2).every(d=>p%d!==0);
 const exceptional=[];for(let a=0;a<19;a++){let p=6*a+5;if(isPrime(p)&&!(a>=5&&a%4<2))exceptional.push(p)}
 A(exceptional.length===pr&&exceptional.every(p=>actualPrimes.has(p)),"prime exceptions");
 for(const [p,r,bs] of compact.primes)A(JSON.stringify(actualPrimes.get(p))===JSON.stringify([r,bs]),"compact prime");
 A(compact.primes.length===pr&&new Set(compact.primes.map(x=>x[0])).size===pr,"compact primes count");
 function sixCover(ms,ts,removed){let n=prod(ms),enc=a=>a.reduce((z,x,j)=>z*ms[j]+x,0);let flat=[];for(const t of ts){let ds=t.map(x=>decode(x,ms));A(ms.every((m,j)=>mod(ds.reduce((s,d)=>s+d[j],0),m)===0),"six sum");flat.push(...t,...ds.map(d=>enc(d.map((x,j)=>mod(-x,ms[j])))))}let target=Array.from({length:n},(_,i)=>i).filter(x=>!removed(decode(x,ms)));A(new Set(flat).size===flat.length&&flat.length===target.length&&target.every(x=>flat.includes(x)),"six coverage");}
 sixCover([8],[[1,2,5]],d=>d[0]===0||d[0]===4);
 sixCover([4,4],[[1,5,14],[4,7,9]],d=>d.every(x=>x%2===0));
 sixCover([8,2,2],[[4,5,25],[6,8,22],[7,10,21],[11,12,15]],d=>d[0]===0||d[0]===4);
 sixCover([4,4,2],[[2,8,30],[3,11,28],[9,14,19],[13,15,22]],d=>d[0]%2===0&&d[1]%2===0);
 return {pure:pc,mixed:mc,labels,blocks,primeCases:pr,exceptional,goodSixCovers:4};
}
console.log(JSON.stringify(audit(values[0],values[1],JSON.parse(values[2])),null,2));
