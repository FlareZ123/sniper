#!/usr/bin/env node
// Agent25 independent outer-certificate replay. Node >=22.
// Rational capacity roundups are verified by effective_cutoff_agent25.py.
const fs=require('node:fs'),zlib=require('node:zlib'),crypto=require('node:crypto'),path=require('node:path');
function checkOuter(raw){
const A=(x,msg="assert")=>{if(!x)throw Error(msg)};
const data=JSON.parse(raw,(k,v,c)=>typeof v==="number"&&!Number.isSafeInteger(v)?BigInt(c.source):v);
const gcd=(a,b)=>{if(a<0n)a=-a;while(b)[a,b]=[b,a%b];return a},Q=(n,d=1n)=>{n=BigInt(n);d=BigInt(d);if(d<0n){n=-n;d=-d}A(d>0n);let g=gcd(n,d);return[n/g,d/g]};
const add=(a,b)=>Q(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),neg=a=>[-a[0],a[1]],sub=(a,b)=>add(a,neg(b)),mul=(a,b)=>Q(a[0]*b[0],a[1]*b[1]),div=(a,b)=>Q(a[0]*b[1],a[1]*b[0]),eq=(a,b)=>a[0]===b[0]&&a[1]===b[1];
const caps=new Map([["8651/20000",[974782451359455n,1661831122201771n]],["21679/50000",[978268975026290n,1654081830676281n]],["43359/100000",[978302916945011n,1654006862279999n]],["4335911/10000000",[978306650664550n,1653998616069401n]],["1083991/2500000",[978324640705517n,1653958885196895n]],["271/625",[978336860640661n,1653931899010408n]]]);const scale=10n**16n;
const rng=n=>Array.from({length:n},(_,i)=>i);
function comb(v,k){if(!k)return[[]];let out=[];for(let i=0;i<=v.length-k;i++)for(const w of comb(v.slice(i+1),k-1))out.push([v[i],...w]);return out}
function perm(v,k){if(!k)return[[]];let out=[];for(let i=0;i<v.length;i++)for(const w of perm(v.filter((_,j)=>i!==j),k-1))out.push([v[i],...w]);return out}
const ps=Array.from({length:7},(_,n)=>comb(rng(n),2));
function mat(n,z){let M=Array.from({length:n},()=>Array(n).fill(0));ps[n].forEach(([i,j],k)=>M[i][j]=M[j][i]=(z>>k)&1);return M}
function mask(M,v){let z=0;ps[v.length].forEach(([i,j],k)=>z|=M[v[i]][v[j]]<<k);return z}
const oc=new Map();function orbit(n,t){let key=n+","+t;if(oc.has(key))return oc.get(key);let N=1<<ps[n].length,lu=new Int32Array(N).fill(-1),orders=perm(rng(n).slice(t),n-t).map(v=>[...rng(t),...v]);for(let z=0;z<N;z++){if(lu[z]>=0)continue;let M=mat(n,z);for(const v of orders){let y=mask(M,v);A(y>=z&&(lu[y]===-1||lu[y]===z));lu[y]=z}}A(lu.every(z=>z>=0));oc.set(key,lu);return lu}
const reps=[...new Set(orbit(6,0))];A(reps.length===156);const all=rng(6),groups=new Map(),types=new Map(),gf=new Map(data.groups.map(([k,f])=>[k.join(","),f]));gf.set("1,1,0",[0,1]);
function group(t,m,z){let key=[t,m,z].join(",");if(groups.has(key))return groups.get(key);let flags=gf.get(key),lu=orbit(t+m,t),ix=new Map(flags.map((f,i)=>[f,i]));A(t+2*m<=6&&t>=1&&m>=1);const actual=[...new Set(lu)].filter(f=>mask(mat(t+m,f),rng(t))===z).sort((a,b)=>a-b);A(JSON.stringify(flags)===JSON.stringify(actual));let draws=[];for(const roots of perm(all,t)){let rest=all.filter(i=>!roots.includes(i));for(const X of comb(rest,m))for(const Y of comb(rest.filter(i=>!X.includes(i)),m))draws.push([roots,[...roots,...X],[...roots,...Y]])}let g={key,t,m,z,lu,ix,d:flags.length,draws};groups.set(key,g);return g}
function type(j,z){let key=j+","+z;if(types.has(key))return types.get(key);let lu=orbit(j,0);A(lu[z]===z);let draws=[];for(const X of comb(all,j))for(const Y of comb(all.filter(i=>!X.includes(i)),2))draws.push([X,Y]);let t={key,j,z,lu,draws};types.set(key,t);return t}
const certs=data.outer.map(c=>{
const l=Q(...c.lo.split("/")),h=Q(...c.hi.split("/")),den=BigInt(c.weight_den),vd=BigInt(c.vector_den),wa=Q(c.capacity_weights[0],den),wb=Q(c.capacity_weights[1],den);A(wa[0]>=0n&&wb[0]>=0n&&eq(add(wa,wb),Q(1)));
const line=i=>{let u=Q(caps.get(c.lo)[i],scale),v=Q(caps.get(c.hi)[i],scale),s=div(sub(v,u),sub(h,l));return[sub(u,mul(s,l)),s]};
let U=line(0),C=line(1),constant=neg(add(mul(wa,U[0]),mul(wb,C[0]))),edge=div(neg(add(mul(wa,U[1]),mul(wb,C[1]))),Q(15)),red=div(wa,Q(20)),blue=div(wb,Q(20));
let cons=c.q_constraints.map(([j,z,s,k])=>{A((s===0||s===1)&&BigInt(k)>0n);let t=type(j,z),kq=Q(k,den*BigInt(t.draws.length));return {t,p:s===0?mul(kq,l):neg(mul(kq,h)),e:s===0?neg(kq):kq}});
let mats=new Map();for(const [t,m,z,vec,k] of c.square_terms){let g=group(t,m,z);A(vec.length===g.d&&BigInt(k)>0n);let a=mats.get(g.key)||Array(g.d*g.d).fill(0n);for(let i=0;i<g.d;i++)for(let j=0;j<g.d;j++)a[i*g.d+j]+=BigInt(k)*BigInt(vec[i])*BigInt(vec[j]);mats.set(g.key,a)}
let terms=[constant,edge,red,blue,...cons.flatMap(x=>[x.p,x.e])],gram=[...mats].map(([key,a])=>({key,a,den:den*vd*vd*BigInt(groups.get(key).draws.length)}));let D=1n;for(const x of [...terms.map(x=>x[1]),...gram.map(x=>x.den)])D=D/gcd(D,x)*x;let sc=x=>x[0]*(D/x[1]);return {lo:c.lo,hi:c.hi,D,constant:sc(constant),edge:sc(edge),red:sc(red),blue:sc(blue),cons:cons.map(x=>({key:x.t.key,p:sc(x.p),e:sc(x.e)})),gram:gram.map(x=>({key:x.key,a:x.a.map(v=>-v*(D/x.den))}))}
});
A(JSON.stringify(certs.map(c=>[c.lo,c.hi]))===JSON.stringify([["8651/20000","21679/50000"],["21679/50000","43359/100000"],["43359/100000","4335911/10000000"],["1083991/2500000","271/625"]]));
let mins=certs.map(()=>null);
for(const rep of reps){let M=mat(6,rep),ec=ps[6].reduce((s,[i,j])=>s+M[i][j],0),ac=0,bc=0;for(const [i,j,k] of comb(all,3)){ac+=(1-M[i][j])*(1-M[i][k])*(1-M[j][k]);bc+=M[i][j]*M[i][k]*M[j][k]}
let dp=new Map();for(const [key,t] of types){let p=0,e=0;for(const [X,Y] of t.draws)if(t.lu[mask(M,X)]===t.z){p++;e+=M[Y[0]][Y[1]]}dp.set(key,[BigInt(p),BigInt(e)])}
let fm=new Map();for(const [key,g] of groups){let cnt=Array(g.d*g.d).fill(0);for(const [R,X,Y] of g.draws){if(mask(M,R)!==g.z)continue;let i=g.ix.get(g.lu[mask(M,X)]),j=g.ix.get(g.lu[mask(M,Y)]);A(i!==undefined&&j!==undefined);cnt[i*g.d+j]++}fm.set(key,cnt)}
for(let j=0;j<certs.length;j++){let c=certs[j],res=c.constant+c.edge*BigInt(ec)+c.red*BigInt(ac)+c.blue*BigInt(bc);for(const x of c.cons){let [p,e]=dp.get(x.key);res+=x.p*p+x.e*e}for(const x of c.gram){let cnt=fm.get(x.key);for(let i=0;i<cnt.length;i++)if(cnt[i])res+=BigInt(cnt[i])*x.a[i]}A(res*10n**10n>2n*c.D,"margin "+j+" host "+rep);if(mins[j]===null||res<mins[j])mins[j]=res}}
return {hosts:reps.length,groups:groups.size,normalizedWeights:true,strictLower:"2e-10",approxMargins:mins.map((x,i)=>Number(x*10n**20n/certs[i].D)/1e20)}
}
const raw=zlib.gunzipSync(Buffer.from(fs.readFileSync(path.join(__dirname,'sharp_data.b64'),'utf8'),'base64'));
if(crypto.createHash('sha256').update(raw).digest('hex')!=='990ed1047f6bbfe133b618554d27834c21f3361cfdbb3c642c1fea5067f4712d')throw Error('wrong certificate data');
console.log(JSON.stringify(checkOuter(raw.toString('utf8')),null,2));
