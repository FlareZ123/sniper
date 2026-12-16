#!/usr/bin/env node
// Exact BigInt lower certificate; float only proposes a grid point checked by directed logs.
function exactOpenCert67(z){
 const S=1n<<112n,M=1000000000000n,N=80;
 const fl=(n,d)=>{if(d<=0n)throw Error("den");return n>=0n?n/d:-((-n+d-1n)/d)};
 const ce=(n,d)=>-fl(-n,d);
 const iv=(n,d=1n)=>[fl(n*S,d),ce(n*S,d)];
 const add=(a,b)=>[a[0]+b[0],a[1]+b[1]],neg=a=>[-a[1],-a[0]],sub=(a,b)=>add(a,neg(b));
 function scale(a,n,d=1n){if(n<0n)return neg(scale(a,-n,d));return [fl(a[0]*n,d),ce(a[1]*n,d)]}
 function mul(a,b){let q=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]],lo=q[0],hi=q[0];for(let x of q){if(x<lo)lo=x;if(x>hi)hi=x}return [fl(lo,S),ce(hi,S)]}
 if(!(9n*S<4n*3n**BigInt(2*N+1)))throw Error("log tail");
 function unitLog(n,d){if(n<d||n>2n*d)throw Error("log range");let y=iv(n-d,n+d),y2=mul(y,y),p=y,r=iv(0n);for(let k=0;k<N;k++){r=add(r,scale(p,2n,BigInt(2*k+1)));p=mul(p,y2)}return [r[0],r[1]+1n]}
 const LOG2=unitLog(2n,1n),cache=new Map();
 function logq(n,d){if(n<=0n||d<=0n)throw Error("log domain");let key=n+"/"+d;if(cache.has(key))return cache.get(key);let e=n.toString(2).length-d.toString(2).length,a=n,b=d;if(e>=0)b<<=BigInt(e);else a<<=BigInt(-e);if(a<b){e--;a*=2n}if(a<b||a>=2n*b)throw Error("range reduction");let r=add(unitLog(a,b),scale(LOG2,BigInt(e)));cache.set(key,r);return r}
 function xlog(n,d){return n?scale(logq(n,d),n,d):iv(0n)}
 function logmean(d,delta,D){if(delta<=0n)throw Error("delta");return sub(scale(sub(xlog(d+delta,D),xlog(d,D)),D,delta),iv(1n))}
 function sqrt(n){if(n<0n)throw Error("sqrt");if(n<2n)return n;let x=1n<<BigInt(Math.ceil(n.toString(2).length/2));for(;;){let y=(x+n/x)/2n;if(y>=x)return x;x=y}}
 function vLower(d,delta,x,y,D){if(!x||!y||!(d+delta))return 0n;let ell=(delta?logmean(d,delta,D):logq(d,D))[0]+logq(x,D)[0]+logq(y,D)[0];let v=BigInt(Math.max(0,Math.min(Number(M),Math.floor(Math.exp(Number(ell)/(3*Number(S)))*Number(M))-2)));let good=k=>!k||3n*logq(k,M)[1]<=ell;if(!good(v)){let lo=0n,hi=v;while(hi-lo>1n){let m=(hi+lo)/2n;if(good(m))lo=m;else hi=m}v=lo}if(!good(v))throw Error("v bound");return v}
 function req(v,msg){if(!v)throw Error(msg)}
 req(Number.isSafeInteger(z.D)&&z.D>0,"D");const D=BigInt(z.D);let d=[0n,D,0n],o=new Map(),released=new Set([0,2]),J=0n,bins=0,early=0;
 req(!z.drain?.length,"drain");
 for(let e=0;e<z.epochs.length;e++){let ep=z.epochs[e],split=ep[0],rows=ep[1],rel=ep[2]??[];
  if(e){req(ep.length===3&&split.length===3&&split.every(Number.isSafeInteger),"split");let [i,a,b]=split;req(i>=1&&i<d.length-1&&!released.has(i),"split location");a=BigInt(a);b=BigInt(b);let c=d[i]-a-b;req(a>=0n&&b>=0n&&c>=0n,"split stock");d.splice(i,1,a,b);released=new Set([...released].map(j=>j+(j>=i?1:0)));o=new Map([...o].map(([j,v])=>[j+(j>=i?1:0),v]));req(!o.has(i),"new edge");o.set(i,c)}
  else req(ep.length===2&&!split.length,"initial");
  const q=d.length-2;
  for(let row of rows){req(row.length%3===0&&row.every(x=>Number.isSafeInteger(x)&&x>=0),"row");let x=Array(q+1).fill(0n),y=x.slice(),seen=new Set(),a=D;for(let j of released)a-=d[j];req(a>=0n,"active mass");for(let k=0;k<row.length;k+=3){let j=row[k],u=BigInt(row[k+1]),v=BigInt(row[k+2]);req(o.has(j)&&!seen.has(j),"edge");seen.add(j);if(u||v)req(!released.has(j)&&!released.has(j+1),"released flow");x[j]=u;y[j]=v;let s=o.get(j)-u-v;req(s>=0n,"remaining stock");o.set(j,s)}
    const delta=Array(d.length).fill(0n);for(let j=0;j<=q;j++){delta[j]+=x[j];delta[j+1]+=y[j]}let v=0n;for(let h=2;h<q;h++)if(!released.has(h-1)&&!released.has(h)&&!released.has(h+1))v+=vLower(d[h],delta[h],x[h-1],y[h],D);
    if(a)J+=sqrt(v*v*v*D/(M*a));else req(!v,"zero active");bins++;d=d.map((u,j)=>u+delta[j]);req(d.reduce((a,b)=>a+b,0n)+[...o.values()].reduce((a,b)=>a+b,0n)===D&&!d[0]&&!d.at(-1),"mass");
  }
  req(rel.every(j=>Number.isSafeInteger(j)&&j>=1&&j<=q)&&new Set(rel).size===rel.length,"release list");for(let j of rel){req(!released.has(j)&&!(o.get(j-1)??0n)&&!(o.get(j)??0n),"release incident stock");released.add(j);if(e+1<z.epochs.length)early++}
 }
 req(![...o.values()].some(x=>x)&&d.reduce((a,b)=>a+b,0n)===D&&released.size===d.length,"final");
 let H=iv(0n);for(let x of d)if(x)H=sub(H,xlog(x,D));req(H[0]>0n&&J>0n,"positive ratio");
 return {J_num:J,J_den:M,H_num:H[1],H_den:S,G_num:27n*J*J*S*S,G_den:M*M*H[1]*H[1],roots:d.length-2,bins,early};
}
const fs=require('fs'); const z=JSON.parse(fs.readFileSync(process.argv[2],'utf8')); const v=exactOpenCert67(z); const lower=process.argv[3]||'1.81'; const [a,b='']=lower.split('.');const den=10n**BigInt(b.length),num=BigInt(a)*den+BigInt(b||'0');if(v.G_num*den<=num*v.G_den)throw Error('threshold failed'); console.log(JSON.stringify(Object.fromEntries(Object.entries(v).map(([k,x])=>[k,String(x)])),null,2)); console.log('EXACT lower '+lower+'; diagnostic '+Number(v.G_num)/Number(v.G_den));
