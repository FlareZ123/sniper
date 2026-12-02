// Exhaust all punctured admissible downsets for d=2..5 and compare closed formulas.
const byN=(n)=>{const N=1<<n,all=N-1,pairs=[];for(let a=0;a<N;a++){const b=all^a;if(a<b)pairs.push([a,b]);}
const out=new Map();for(let j=0;j<pairs.length;j++){let [b,c]=pairs[j];if(!b||!c)continue;const s=new Int8Array(N);
function force(a,val,trail){if(s[a]===val)return true;if(s[a]!==0)return false;s[a]=val;trail.push(a);if(val===1){for(let z=a;;z=(z-1)&a){if(z!==a&&!force(z,1,trail))return false;if(!z)break;}}else if(val===-1){const rem=all^a;for(let z=rem;;z=(z-1)&rem){if(z&&!force(a|z,-1,trail))return false;if(!z)break;}}return true}
s[b]=2;s[c]=2;let init=[];let ok=true;for(const x of [b,c]){for(let z=(x-1)&x;;z=(z-1)&x){if(!force(z,1,init)){ok=false;break;}if(!z)break;}if(!ok)break;}if(!ok)throw Error("init");
function rec(k){while(k<pairs.length){let [a,b]=pairs[k];if(s[a]===2){k++;continue;}if(s[a]===1&&s[b]===-1||s[b]===1&&s[a]===-1){k++;continue;}break;}
if(k===pairs.length){let f=[];for(let a=0;a<N;a++)if(s[a]===1)f.push(a);out.set(f.join(","),f);return;}
let [a,b]=pairs[k];for(const [x,y] of [[a,b],[b,a]]){let t=[];if(force(x,1,t)&&force(y,-1,t))rec(k+1);for(const z of t)s[z]=0;}}
rec(0);}
return [...out.values()];};
const pop=x=>{let k=0;for(;x;x&=x-1)k++;return k};
let checks=0, stats=[];
for(let n=2;n<=5;n++){let Fs=byN(n),N=1<<n,all=N-1;for(const f of Fs){if(f.length!==N/2-1)throw Error("size");for(let t=0;t<=n;t++){let lhs=f.filter(x=>pop(x)>=t).length,rhs=Array.from({length:1<<(n-1)},(_,i)=>i).filter(x=>x!==(1<<(n-1))-1&&pop(x)>=t).length;if(lhs>rhs)throw Error("tail");}}
for(let test=0;test<160;test++){let a=Array.from({length:n},(_,i)=>1+(17*test+11*i+7*i*test)%9),b=Array.from({length:n},(_,i)=>2+(13*test+5*i+3*i*test)%19);let weight=Array.from({length:N},(_,x)=>a.reduce((p,v,i)=>p*((x>>i&1)?b[i]:v),1));let actual=Math.max(...Fs.map(f=>f.reduce((z,x)=>z+weight[x],0)));
let H=0;for(let i=0;i<n;i++)if(b[i]<=a[i])H|=1<<i;let pred;
if(H===0){pred=Math.max(...a.map((v,i)=>v*(a.reduce((p,x,j)=>p*(j===i?1:x+b[j]),1)-b.reduce((p,x,j)=>p*(j===i?1:x),1))));}
else{let hweights=new Map;for(let x=H;;x=(x-1)&H){hweights.set(x,a.reduce((p,v,i)=>p*((H>>i&1)?((x>>i&1)?b[i]:v):1),1));if(!x)break;}let A=0,m=Infinity;for(let [x,v] of hweights){let y=H^x;if(x<y){let w=Math.max(v,hweights.get(y));A+=w;m=Math.min(m,w);}}
let p=1,q=1;for(let i=0;i<n;i++)if(!(H>>i&1)){p*=a[i]+b[i];q*=b[i];}pred=A*p-m*q;}
if(actual!==pred)throw Error(JSON.stringify({n,a,b,actual,pred}));checks++;}
stats.push({n,F:Fs.length});}console.log(JSON.stringify({checks,stats}));
