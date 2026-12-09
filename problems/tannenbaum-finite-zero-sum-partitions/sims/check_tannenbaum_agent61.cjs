// Independent exact replay of A34's finite witnesses, Agent 61.
// Run: node check_tannenbaum_agent61.cjs (from any directory).
const fs=require('node:fs'),path=require('node:path'),crypto=require('node:crypto');
const filenames=['TannenbaumTwoGroups34.lean','TannenbaumMixed34.lean','mixed_compact.json'];
const expectedHashes=['d406b06f6f592ff124c832b3c84b43114ae19745','eb1a6f0e21e2286fa86bae30cfc997f164a31390','8c24d2eb12c1113f827b76347ec83b09d5f45579'];
const contents=filenames.map((p,i)=>{
 const b=fs.readFileSync(path.join(__dirname,p));
 const sha=crypto.createHash('sha1').update('blob '+b.length+'\0').update(b).digest('hex');
 if(sha!==expectedHashes[i])throw Error('wrong input revision: '+p+' '+sha);
 return b.toString('utf8');
});
const [pure,mix,compact]=contents;
const rows={pair:[[0],[-1],[1]],six:[[0,0],[1,0],[-1,0],[0,1],[0,-1],[-1,-1],[1,1]],I2:[[0],[-2],[-1],[1],[2]],I8:[[0],...Array.from({length:16},(_,i)=>[i<8?i-8:i-7])],C11:Array.from({length:11},(_,i)=>[i])};
const prod=a=>a.reduce((x,y)=>x*y,1),mod=(x,m)=>((x%m)+m)%m;
function decode(x,ms){const out=[];for(let i=ms.length-1;i>=0;i--){out.unshift(x%ms[i]);x=Math.floor(x/ms[i]);}if(x)throw Error('overflow');return out}
function verify(ms,t,blocks,rowName=null,hm=0){const rr=rowName?rows[rowName]:[[0]],h=rr.length,n=prod(ms)*h,e=2**ms.length,f=(n-e)/2;const flat=blocks.flat().slice().sort((a,b)=>a-b);if(flat.length!==n-1||flat.some((x,i)=>x!==i+1))throw Error('coverage');if(!Number.isInteger(f)||t>f||blocks.filter(b=>b.length===2).length!==f-t||blocks.filter(b=>b.length===3).length!==(e-1+2*t)/3||blocks.some(b=>![2,3].includes(b.length)))throw Error('profile');for(const b of blocks){const vals=b.map(x=>decode(Math.floor(x/h),ms));for(let j=0;j<ms.length;j++)if(mod(vals.reduce((a,v)=>a+v[j],0),ms[j]))throw Error('group sum');for(let j=0;j<rr[0].length;j++){const s=b.reduce((a,v)=>a+rr[v%h][j],0);if(hm?mod(s,hm):s)throw Error('row sum')}}return n-1}
const seen=new Set(),mixedBlocks=new Map();let counts=[0,0],labels=[0,0];
for(const line of pure.split('\n')){const m=line.match(/^theorem base_\S+ : valid (\[[^\]]+\]) (\d+) (\[\[.*\]\]) = true := by decide$/);if(!m)continue;const ms=JSON.parse(m[1]),t=+m[2],b=JSON.parse(m[3]);const k=ms.join('x')+':'+t;if(seen.has(k))throw Error('duplicate '+k);seen.add(k);labels[0]+=verify(ms,t,b);counts[0]++}
for(const line of mix.split('\n')){const m=line.match(/^theorem base_\S+ : valid (\[[^\]]+\]) rows(\w+) (\d+) (\d+) (\[\[.*\]\]) = true := by decide$/);if(!m)continue;const ms=JSON.parse(m[1]),rn=m[2];const key=({Pair:'pair',Six:'six'})[rn]??rn,t=+m[4],b=JSON.parse(m[5]);if(+m[3]!== (key==='C11'?11:0))throw Error('modulus');const k=ms.join('x')+'_'+key+':'+t;if(seen.has(k))throw Error('duplicate '+k);seen.add(k);labels[1]+=verify(ms,t,b,key,+m[3]);counts[1]++;mixedBlocks.set(k,b)}
const expected=new Set();for(const ms of [[4,2,2],[4,2,2,2],[8,2,2],[4,4,2],[4,4,4]]){const e=2**ms.length,f=(prod(ms)-e)/2;for(let t=0;t<=f;t++)if(t!==1&&(e-1+2*t)%3===0)expected.add(ms.join('x')+':'+t)}
for(const [ms,names] of [[[2,2,2],['pair','six','I2','I8','C11']],[[4,2,2,2],['pair']],[[4,2],['I2','I8']]])for(const rn of names){const e=2**ms.length,f=(prod(ms)*rows[rn].length-e)/2;for(let t=0;t<=f;t++)if(t!==1&&(e-1+2*t)%3===0)expected.add(ms.join('x')+'_'+rn+':'+t)}
for(const t of [27,51])expected.add('4x2x2x2_I2:'+t);
if(seen.size!==expected.size||[...expected].some(k=>!seen.has(k)))throw Error('incomplete profile list');
const primes=[];for(const line of mix.split('\n')){const m=line.match(/^theorem prime_\S+ : validPrimeCover (\d+) (\d+) (\[.*\]) = true := by decide$/);if(!m)continue;const p=+m[1],res=+m[2],b=JSON.parse(m[3]);const flat=b.flat().sort((a,b)=>a-b);if(flat.length!==(p-1)/2-res||flat.some((x,i)=>x!==i+res+1))throw Error('prime coverage');for(const z of b){if(z.length!==3||!Array.from({length:8},(_,mask)=>mod(z.reduce((s,x,i)=>s+((mask>>i)&1?x:-x),0),p)).includes(0))throw Error('prime sum')}primes.push([p,res,b]);}
const data=JSON.parse(compact);if(data.profiles.length!==mixedBlocks.size||new Set(data.profiles.map(([k,t])=>k+':'+t)).size!==mixedBlocks.size)throw Error('compact coverage');
for(const [key,t,hex] of data.profiles){const b=mixedBlocks.get(key+':'+t);const actual=b.flat().map(n=>n.toString(16).padStart(2,'0')).join('');if(hex!==actual)throw Error('compact mismatch '+key+':'+t)}
if(JSON.stringify(primes)!==JSON.stringify(data.primes)||JSON.stringify(primes.map(z=>z[0]))!==JSON.stringify([5,11,17,23,29,41,47,71,89,113]))throw Error('prime list mismatch');
console.log(JSON.stringify({counts,labels,requiredProfiles:expected.size,exactProfileSetMatch:true,compactRecords:data.profiles.length,primeCovers:primes.map(z=>z[0]),sha:expectedHashes}));
