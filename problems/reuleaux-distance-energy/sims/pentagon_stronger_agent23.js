"use strict";
// Independent exact checker; Agent23, 2026-12-05.
function checkPentagon(input) {
  const S=10n**36n, V=10n**10n, W=10n**18n;
  const need=(x,msg)=>{if(!x)throw Error(msg)};
  const fl=(x,y)=>{need(y>0n,"denominator");return x>=0n?x/y:-((-x+y-1n)/y)};
  const ce=(x,y)=>-fl(-x,y);
  const min=(a,b)=>a<b?a:b,max=(a,b)=>a>b?a:b,abs=x=>x<0n?-x:x;
  const rat=(a,b=1n)=>[fl(a*S,b),ce(a*S,b)];
  const plus=(a,b)=>[a[0]+b[0],a[1]+b[1]];
  const neg=a=>[-a[1],-a[0]];
  const minus=(a,b)=>plus(a,neg(b));
  const times=(a,b)=>{let t=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]];return [fl(t.reduce(min),S),ce(t.reduce(max),S)]};
  const scale=(a,n,d=1n)=>n<0n?scale(neg(a),-n,d):[fl(a[0]*n,d),ce(a[1]*n,d)];
  const sq=a=>{let lo=a[0]<=0n&&a[1]>=0n?0n:min(abs(a[0]),abs(a[1])),hi=max(abs(a[0]),abs(a[1]));return [fl(lo*lo,S),ce(hi*hi,S)]};
  const inv=a=>{need(a[0]>0n,"reciprocal");return [fl(S*S,a[1]),ce(S*S,a[0])]};
  const sqrtInt=n=>{need(n>=0n,"sqrt");if(n<2n)return n;let a=1n<<BigInt(Math.ceil(n.toString(2).length/2));while(true){let b=(a+n/a)/2n;if(b>=a)return a;a=b}};
  function atan(q){let a=[0n,0n];for(let j=0n;j<60n;j++){a=plus(a,rat(j%2n?-1n:1n,(2n*j+1n)*q**(2n*j+1n)))}return [a[0],a[1]+ce(S,121n*q**121n)]}
  const PI=minus(scale(atan(5n),16n),scale(atan(239n),4n));
  let fac=1n;for(let i=1n;i<=100n;i++)fac*=i;need(S*7n**100n<fac,"trig remainder");
  function trig(a){need(a[0]>=-7n*S&&a[1]<=7n*S,"angle");let z=sq(a),s=a,c=[S,S],u=a,v=c;for(let j=1n;j<=49n;j++){u=scale(neg(times(u,z)),1n,(2n*j)*(2n*j+1n));v=scale(neg(times(v,z)),1n,(2n*j-1n)*(2n*j));s=plus(s,u);c=plus(c,v)}need(S*7n**99n<fac/100n,"cos remainder");return [[s[0]-1n,s[1]+1n],[c[0]-1n,c[1]+1n]]}
  const R=inv(scale(trig(scale(PI,1n,10n))[1],2n));
  const rows=input.trim().split(/\r?\n/).filter(l=>l.trim()&&!l.startsWith("#")).map(l=>l.trim().split(/\s+/).map(BigInt));
  need(rows.length===106&&rows.every(([v,w],i)=>v>=0n&&v<=V&&w!==0n&&(!i||v>rows[i-1][0])),"input");
  const total=rows.reduce((s,[v,w])=>s+w,0n),tv=rows.reduce((s,[v,w])=>s+abs(w),0n);need(total===0n&&tv<W,"mass or TV");
  function point(v,d=V){const [s,c]=trig(scale(PI,v-d,10n*d));return [minus(c,R),s]}
  function distance(p,q){let x=minus(p[0],q[0]),y=minus(p[1],q[1]);let lower=a=>a[0]<=0n&&a[1]>=0n?0n:min(abs(a[0]),abs(a[1])),upper=a=>max(abs(a[0]),abs(a[1]));let l=lower(x)**2n+lower(y)**2n,h=upper(x)**2n+upper(y)**2n;let a=sqrtInt(l),b=sqrtInt(h);return [a,b+(b*b<h?1n:0n)]}
  const terms=[];
  for(const [v,w] of rows)for(const e of [1n,-1n])for(let j=0n;j<5n;j++){
    const [s,c]=trig(scale(PI,e*(v-V)+4n*j*V,10n*V));
    const [sr,cr]=trig(scale(PI,2n*j,5n));
    const q=[minus(c,times(R,cr)),minus(s,times(R,sr))];
    const u=minus([S,S],plus(sq(plus(q[0],R)),sq(q[1])));
    const own=j===0n||(v===0n&&((e===1n&&j===1n)||(e===-1n&&j===4n)));
    if(own)need(u[0]<=0n&&u[1]>=0n,"own circle");else need(u[0]>0n||u[1]<0n,"off circle");
    const nl=own?0n:min(abs(u[0]),abs(u[1]))**2n,nh=own?0n:max(abs(u[0]),abs(u[1]))**2n;
    terms.push({q,w,nl,nh,own});
  }
  const cache=new Map(),D=10n*W*S;
  function pot(v){if(cache.has(v))return cache.get(v);const p=point(v);let L=0n,U=0n;for(const {q,w} of terms){let [l,h]=distance(p,q);L+=w*(w>0n?l:h);U+=w*(w>0n?h:l)}cache.set(v,[L,U]);return [L,U]}
  function curve(a,b,H){let p=point(a+b,2n*V),C=0n;for(const {q,w,nl,nh,own} of terms){let [l,h]=distance(p,q);l=max(0n,l-ce(H,2n));h+=ce(H,2n);if(!own&&l===0n)return null;if(w>0n)C+=w*((own?0n:ce(S*S*nh,4n*l**3n))-fl(l,4n));else C+=(-w)*(-(own?0n:fl(S*S*nl,4n*h**3n))+ce(h,4n));}return max(C,0n)}
  const nodes=[...new Set([0n,...rows.map(x=>x[0]),V])].sort((a,b)=>a<b?-1:a>b?1:0);
  const stack=nodes.slice(1).map((b,i)=>[nodes[i],b]);
  const deltaN=8n,deltaD=10n**11n;
  let leaves=0,splits=0,least=null;
  while(stack.length){let [a,b]=stack.pop(),P=min(pot(a)[0],pot(b)[0]);need(P*deltaD>D*deltaN,"endpoint below target");let H=ce(PI[1]*(b-a),10n*V),C=curve(a,b,H);let B=C===null?null:8n*S*S*P-C*H*H;let Q=8n*S*S*D;if(B!==null&&B*deltaD>Q*deltaN){leaves++;let val=fl(B*10n**16n,Q);least=least===null?val:min(least,val)}else{let m=(a+b)/2n;need(a<m&&m<b,"resolution");stack.push([a,m],[m,b]);splits++}need(leaves+splits<100000,"work cap")}
  let EL=0n,EU=0n;for(const [v,w] of rows){let [l,h]=pot(v);EL+=w*(w>0n?l:h);EU+=w*(w>0n?h:l)}
  const ED=D*W,unit=10n**16n,elo=fl(EL*unit,ED),ehi=ce(EU*unit,ED);
  need(EL<0n&&EU<0n&&EL*10n**10n>-225387n*ED,"energy bound"); // |I| < 2.25387e-5
  need(deltaN*deltaN*ED*10n**18n > 283n*deltaD*deltaD*(-EL),"gap > 2.83e-16");
  return {supports:rows.length,terms:terms.length,total:String(total),tv:String(tv),leaves,splits,endpoints:cache.size,lowerIn1e16:String(least),energyIn1e16:[String(elo),String(ehi)],gap:"M-M+ > 2.83e-16",delta:"8e-11"};
}
const fs=require("node:fs"), crypto=require("node:crypto"), path=require("node:path");
const input=fs.readFileSync(process.argv[2]||path.join(__dirname,"pentagon_dual_agent59.txt"));
const gitHash=crypto.createHash("sha1").update("blob "+input.length+"\0").update(input).digest("hex");
if(gitHash!=="7526e2a587d2451bfc1e8d3517fa03c35ed49215") throw Error("witness hash mismatch");
console.log(JSON.stringify(checkPentagon(input.toString("utf8")),null,2));
