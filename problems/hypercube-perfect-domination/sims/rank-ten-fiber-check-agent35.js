// Exact, dependency-free replay: node rank-ten-fiber-check-agent35.js
function verifyRank10(){
 const assert=(b,m)=>{if(!b)throw Error(m)};
 function pc(n){let c=0;while(n){n&=n-1;c++}return c}
 // Outer rank-six Fourier spectrum when the lower-class union is a 16-point coset.
 const ws=[2,4,6,7,8,9,12,13], q=[-10,-8,-4,0,8,32,-40,-32];let spectra=[];
 for(let a9=0;a9<=3;a9++)for(let a12=0;a12<=2;a12++)for(let a13=0;a13<=1;a13++)for(let a2=0;a2<=63;a2++)for(let a4=0;a4<=63-a2-a9-a12-a13;a4++){
  let m=63-a2-a4-a9-a12-a13,first=416-2*a2-4*a4-9*a9-12*a12-13*a13,sec=2496-2*a2-12*a4-72*a9-132*a12-156*a13;
  let u=first-7*m,v=sec-42*m,a6=(v-14*u)/2,a8=a6+u,a7=m-a6-a8;
  if([a6,a7,a8].some(x=>x<0||!Number.isInteger(x)))continue;
  let a=[a2,a4,a6,a7,a8,a9,a12,a13];
  if(a.reduce((s,x,i)=>s+x*q[i],0)!==-40)continue;
  let norm=(1600+a.reduce((s,x,i)=>s+x*q[i]**2,0))/64,doubles=(norm-40)/2;
  if(doubles<0||doubles>20||!Number.isInteger(doubles))continue;
  if(a13&&a.some((x,i)=>x!==(ws.includes(13-ws[i])?a[ws.indexOf(13-ws[i])]:ws[i]===13?1:0)))continue;
  spectra.push({a,norm,doubles})
 }
 assert(JSON.stringify(spectra)===JSON.stringify([{a:[0,15,0,32,15,0,1,0],norm:80,doubles:20}]),"outer spectra");
 const pairs=[];for(let i=0;i<6;i++)for(let j=i+1;j<6;j++)pairs.push((1<<i)|(1<<j));
 const X=[];for(let m=0;m<64;m++)if(pc(m)==3&&(m&32))X.push(m);
 const idx=m=>X.indexOf(m&32?m:m^63);
 const inc=pairs.map(p=>Array.from({length:6},(_,i)=>i).filter(i=>!(p>>i&1)).map(i=>[i,idx(p|1<<i)]));
 const shared=Array.from({length:10},()=>Array.from({length:10},()=>[]));
 for(let p of inc)for(let [i,x] of p)for(let [j,y] of p)if(x!==y)shared[x][y].push([i,j]);
 assert(!shared.some((a,x)=>a.some((b,y)=>x!==y&&b.length!==2)),"incidence");
 // All parity-preserving linear coordinate changes on F2^3 x F2:
 // (x,p) -> (M x + p z,p), with M invertible. Odd shifts can be normalized to contain zero low bits.
 const Ms=[];for(let a=1;a<8;a++)for(let b=1;b<8;b++)if(b!==a)for(let c=1;c<8;c++)if(![0,a,b,a^b].includes(c))Ms.push(Array.from({length:8},(_,x)=>(x&1?a:0)^(x&2?b:0)^(x&4?c:0)));
 assert(Ms.length===168,"GL3");
 function multisets(n,min=0){let a=[];function go(p,r){if(!r){a.push(p);return}for(let i=p.length?p.at(-1):min;i<8;i++)go([...p,i],r-1)}go([],n);return a}
 function parityPatterns(t){let seen=new Set(),reps=[];for(let o of multisets(t))for(let e of multisets(6-t,1)){if(t&&o[0]!==0)continue;let key=o.join("")+"/"+e.join("");if(seen.has(key))continue;reps.push([...o.map(x=>x+8),...e]);for(let m of Ms){let E=e.map(x=>m[x]).sort().join("");for(let z of(t?Array.from(new Set(o)):[0])){let O=o.map(x=>m[x^z]).sort().join("");seen.add(O+"/"+E)}}}return reps}
 // XOR the eight parity-zero elements of each required tile. This yields a linear necessary system
 // for the low three bits v_X of the odd difference of each selected pair.
 function consistent(D){let rows=inc.map(p=>{let m=0,r=0;for(let[i,x]of p){r^=D[i]&7;if(D[i]&8)m^=1<<x}return [m,r]});let pivot=0;for(let j=0;j<10;j++){let i=rows.findIndex(([m,r],k)=>k>=pivot&&(m>>j&1));if(i<0)continue;[rows[pivot],rows[i]]=[rows[i],rows[pivot]];for(let k=0;k<15;k++)if(k!==pivot&&(rows[k][0]>>j&1)){rows[k][0]^=rows[pivot][0];rows[k][1]^=rows[pivot][1]}pivot++}return !rows.some(([m,r])=>!m&&r)}
 const bit=Array.from({length:64},(_,i)=>1n<<BigInt(i));const getbit=new Map(bit.map((v,i)=>[v,i]));
 // Exact binary CSP, no heuristic cutoff. Every partition variable selects one even and one odd
 // vertex. Its four-element contribution in a tile must be disjoint from each other contribution.
 function solve(D,h){
  let P=[];for(let a=0;a<8;a++)for(let b=0;b<8;b++)if(!D.includes((a^b)+8))P.push([a,b+8]);
  if(!P.length)return {nodes:0,win:null};
  const masks=P.map(([a,b])=>D.map((d,i)=>{let o=i===5?h:0;return (1<<(a^o))|(1<<(b^o))|(1<<(a^o^d))|(1<<(b^o^d))}));
  const allowed=Array.from({length:10},()=>Array.from({length:10},()=>null));
  for(let x=0;x<10;x++)for(let y=x+1;y<10;y++){let [[i,j],[k,l]]=shared[x][y],ar=P.map(()=>0n),br=P.map(()=>0n);for(let u=0;u<P.length;u++){let m=masks[u];for(let v=0;v<P.length;v++){let n=masks[v];if(!(m[i]&n[j])&&!(m[k]&n[l])){ar[u]|=bit[v];br[v]|=bit[u]}}}allowed[x][y]=ar;allowed[y][x]=br}
  let nodes=0,win=null;const full=(1n<<BigInt(P.length))-1n;let dom=Array(10).fill(full);dom[0]=P.reduce((s,p,i)=>p[0]===0?s|bit[i]:s,0n);
  function go(ds,done,as){nodes++;if(done===1023){win=as.map(x=>P[x]);return true}let best=-1,min=65;for(let x=0;x<10;x++)if(!(done>>x&1)){let n=0,v=ds[x];while(v&&n<min){v&=v-1n;n++}if(n===0)return false;if(n<min){min=n;best=x;if(n===1)break}}let vals=ds[best];while(vals){let b=vals&-vals;vals^=b;let z=getbit.get(b),nd=ds.slice(),ok=true;for(let y=0;y<10;y++)if(y!==best&&!(done>>y&1)){nd[y]&=allowed[best][y][z];if(!nd[y]){ok=false;break}}if(ok){as[best]=z;if(go(nd,done|1<<best,as))return true}}return false}
  go(dom,0,[]);return {nodes,win}
 }
 let summary=[];for(let t=0;t<=6;t++){let ps=parityPatterns(t),cs=ps.filter(consistent),nodes=0;for(let D of cs)for(let h=0;h<16;h++){let r=solve(D,h);assert(!r.win,"tile witness "+JSON.stringify({D,h,win:r.win}));nodes+=r.nodes}summary.push({t,patterns:ps.length,consistent:cs.length,nodes})}
 assert(JSON.stringify(summary.map(x=>[x.patterns,x.consistent,x.nodes]))===JSON.stringify([[19,1,127632],[11,1,2720],[29,3,6112],[26,1,2912],[31,5,5920],[18,1,2528],[14,14,87168]]),"census totals");
 return {spectra,summary};
}
console.log(JSON.stringify(verifyRank10(),null,2));
