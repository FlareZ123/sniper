// Exact integer regression for fixed short directions. Node.js, no dependencies.
function gcd(a,b){a=Math.abs(a);b=Math.abs(b);while(b){[a,b]=[b,a%b]}return a}

function mod(a,m){return ((a%m)+m)%m}

function inv(a,m){if(m===1)return 0;let x=0,y=1,b=m,c=mod(a,m);while(c){const q=Math.floor(b/c);[b,c]=[c,b-q*c];[x,y]=[y,x-q*y]}if(b!==1)throw Error("nonunit");return mod(x,m)}

function scan(p,r){const v=mod(r*r-r-1,p);for(let i=0;i<p;i++){if(mod(v-i*r,p)<=i)return i}throw Error("impossible")}

function shortTuples(p,B){const out=[];for(let x=1;x<=B;x++){const d=gcd(x,p),q=x/d,P=p/d;for(let s=-Math.floor(B/d);s<=Math.floor(B/d);s++){if(gcd(s,q)!==1)continue;const E=s*s-q*s-q*q,K=q===1?(s>=0?1:-1):mod(-inv(P,q)*s*s,q),C=(E+K*P)/q;if(!Number.isInteger(C))throw Error("bad C");for(let k=0;k<x;k++){if(mod(P*k+s,q)!==0||gcd(k,d)!==1)continue;const raw=(s+P*k)/q,r=mod(raw,p),a=[];const levels=q===1?[C]:[C,C-P];for(const y of levels){const den=y>0?s+q:-s;if(den<=0)continue;const D=(q*(raw*raw-raw-1)-y)/P;if(!Number.isInteger(D))throw Error("bad D");const u=mod(inv(k,x)*D,x);const i=u+x*Math.ceil((Math.abs(y)/den-u)/x);const j=(y-s*i)/q;if(!Number.isInteger(j)||j<0||j>i||i<0||i>=p)throw Error(`rounding failure ${JSON.stringify({p,B,x,d,q,s,k,y,i,j})}`);if(mod(raw*i+j-raw*raw+raw+1,p)!==0)throw Error("bad hit");a.push(i)}if(!a.length)throw Error("empty");const L=q===1?1/(d*(s>=0?s+1:-s)):Math.min(s+q>0?K/(x*(s+q)):Infinity,s<0?(q-K)/(x*(-s)):Infinity);out.push({x,d,q,s,k,r,i:Math.min(...a),L,H:Math.max(x,d*Math.abs(s))})}}}return out}

function run(){let moduli=0,tuples=0,profiles=0,largestErr=0;for(let p=137;p<=2000;p+=7){const B=Math.max(2,Math.floor(Math.cbrt(p/16)));if(p<16*B**3)continue;const a=shortTuples(p,B);if(new Set(a.map(t=>t.r)).size!==a.length)throw Error("collision");for(const t of a){if(scan(p,t.r)!==t.i)throw Error(`scan mismatch ${JSON.stringify({p,B,t,actual:scan(p,t.r)})}`);largestErr=Math.max(largestErr,Math.abs(t.i-p*t.L)/t.H);if(Math.abs(t.i-p*t.L)>5*t.H+1e-8)throw Error("error bound")};moduli++;tuples+=a.length}
for(let p of [1009,2048,3003,5003,5040,8192,10007,11025,20011,27720]){const B=Math.floor(Math.cbrt(p/16));const a=shortTuples(p,B),top=a.map(t=>t.i).sort((a,b)=>b-a);const real=Array.from({length:p},(_,r)=>scan(p,r)).sort((a,b)=>b-a);const K=Math.max(1,Math.floor(B/8));for(let k=0;k<K;k++)if(top[k]!==real[k])throw Error("top mismatch");profiles++;console.log({p,B,top5:real.slice(0,5),moment3:real.reduce((z,i)=>z+(i/p)**3,0)})}
return {moduli,tuples,profiles,largestErr}}

console.log(run());
