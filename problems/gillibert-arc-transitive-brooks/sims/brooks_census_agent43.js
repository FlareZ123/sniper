// Agent43 deterministic independent exact 3-colouring search.
// GraphSym census (all connected tetravalent arc-transitive graphs through 640).
// A search cap yields UNKNOWN, never UNSAT. SAT assignments are checked edgewise.
function parseSparse6(s) {
  if(s.startsWith(">>sparse6<<"))s=s.slice(11);
  if(s[0]!==":")throw Error("bad sparse6");
  let d=[...s.slice(1)].map(c=>c.charCodeAt(0)-63);
  if(d.some(x=>x<0||x>63))throw Error("bad sparse6 character");
  let n=d.shift();if(n===63){if(d[0]===63)throw Error("order too large");n=d.shift()*4096+d.shift()*64+d.shift()}
  let k=1;while((1<<k)<n)k++;
  let a=Array.from({length:n},()=>new Set()),v=0,pos=0;
  function bit(){const x=(d[pos/6|0]>>(5-pos%6))&1;pos++;return x;}
  while(pos+k+1<=6*d.length){const b=bit();let x=0;for(let i=0;i<k;i++)x=(x<<1)|bit();v+=b;if(x>=n||v>=n)break;if(x>v)v=x;else if(x!==v){a[x].add(v);a[v].add(x)}}
  a=a.map(s=>[...s]);if(a.some(z=>z.length!==4))throw Error("not tetravalent "+n);return a;
}
function solve3(a,cap=250000) {
  const n=a.length,c=new Int8Array(n).fill(-1),d=new Uint8Array(n).fill(7),trail=[],pc=[0,1,1,2,1,2,2,3];
  let nodes=0;
  function set(v,col){if(c[v]>=0)return c[v]===col;if(!(d[v]&(1<<col)))return false;trail.push([v,d[v],-1]);c[v]=col;d[v]=1<<col;for(const w of a[v]){if(c[w]===col)return false;if(c[w]>=0)continue;let nd=d[w]&~(1<<col);if(nd!==d[w]){trail.push([w,d[w],-2]);d[w]=nd;if(!nd)return false;if(pc[nd]===1&&!set(w,Math.log2(nd)))return false}}return true}
  function undo(q){while(trail.length>q){let [v,old,tag]=trail.pop();d[v]=old;if(tag===-1)c[v]=-1}}
  function go(){if(++nodes>cap)return null;let v=-1,best=Infinity,deg=-1;for(let i=0;i<n;i++)if(c[i]<0){let s=pc[d[i]],q=0;for(const j of a[i])if(c[j]<0)q++;if(s<best||s===best&&q>deg){v=i;best=s;deg=q}}if(v<0)return Array.from(c);let q=trail.length,m=d[v];for(let col=0;col<3;col++)if(m&(1<<col)){let res=false;if(set(v,col))res=go();if(res!==false)return res;undo(q)}return false}
  if(!set(0,0)||!set(a[0][0],1))return {status:"UNSAT",nodes};
  const x=go();
  if(x&&a.some((l,v)=>l.some(w=>x[v]===x[w])))throw Error("color validation");
  return {status:x===null?"UNKNOWN":x===false?"UNSAT":"SAT",nodes,colors:x||undefined};
}
function scanText(data,n,cap=250000){let j=0,sat=0,unsat=[],unknown=[],max=0;for(const line of data.trim().split(/\r?\n/)){const a=parseSparse6(line);if(a.length!==n)throw Error("order");const c=solve3(a,cap);j++;max=Math.max(max,c.nodes);if(c.status==="SAT")sat++;else (c.status==="UNSAT"?unsat:unknown).push({n,index:j,nodes:c.nodes,s6:line})}return {n,count:j,sat,unsat,unknown,max}}
if(typeof module!=="undefined"&&module.exports)module.exports={parseSparse6,solve3,scanText};
