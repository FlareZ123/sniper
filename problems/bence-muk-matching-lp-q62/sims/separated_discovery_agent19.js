// Exact BigInt discovery for the separated three-lane construction.
// No external module; suitable for Node or a JavaScript isolate.
// r<=40, Q<=12, integer DP state and row keys below 2^53.
function laneval(r,Q,u,selected=null){
let n=3*r+1,T=1<<Q,N=T,Q0=Q-3,base=N+1,M=r+2;
function F(s,t){return s<0?-1:Math.min(r,(t-s)>>1)}function G(s,t,v){return s<0?-1:Math.max(-1,Math.min(v,t-2*s))}
const pow=[1,3,9,27,81,243,729],enc=(s,g,gf,gg,h,a)=>s+M*(g+1+M*(gf+1+M*(gg+1+M*(h+2187*a))));
function dec(k){let s=k%M;k=Math.floor(k/M);let g=k%M-1;k=Math.floor(k/M);let gf=k%M-1;k=Math.floor(k/M);let gg=k%M-1;k=Math.floor(k/M);return[s,g,gf,gg,k%2187,Math.floor(k/2187)]}
function step(a,s,t){let f=F(s,t),g=G(s,t,a[1]),gf=G(f,t,a[2]),gg=G(g,t,a[3]),v=[s,f,g,F(f,t),gf,F(g,t),gg],h=0,al=a[5],cut=u[t];for(let i=0;i<7;i++){let p=pow[i],z=Math.floor(a[4]/p)%3,q=v[i];if(z&&q>=0&&2*cut+q>t)h+=p*(z===2||q>=cut?2:1);if(i<3&&q>=0&&3*q>t)al|=1<<i}return[s,g,gf,gg,h,al]}
function valid(s,t){return s>=1&&s<=r&&s<=t-2&&s>=r-(n-t)}
let cur=new Map([[enc(...step([r,r,r,r,1093,0],r,n)),1n]]);
for(let t=n-1;t>=Q;t--){let nxt=new Map;for(let [k,w]of cur){let a=dec(k);for(let b=0;b<=1;b++){let s=a[0]-b;if(valid(s,t)){let j=enc(...step(a,s,t));nxt.set(j,(nxt.get(j)||0n)+w)}}}cur=nxt}
let rows=new Map,hs=Array(N).fill(0n),loss=new Map,total=0n;function addloss(a,b,w){if(a<0&&b<0)return;if(a===b)b=-1;if(a>b)[a,b]=[b,a];let k=(a+1)*base+b+1;loss.set(k,(loss.get(k)||0n)+w)}
function end(a,m,fm,gm,lane){for(let t=3;t>0;t--){let s=a[0]-((t===lane)?1:0),c=step(a,s,t-1);m|=(t===lane?1:0)<<(t-1);fm|=(F(a[0],t)-F(s,t-1))<<(t-1);gm|=(a[1]>=0&&c[1]>=0&&a[1]>c[1]?1:0)<<(t-1);a=c}
let h=i=>Math.floor(a[4]/pow[i])%3===2?1:0,typ=(mask,h1,h2,h3)=>(mask+T*(h1+2*(1-h2)+4*(1-h3)))>>3;return[(a[5]&1)&&(m&7)===4?typ(m,h(0),h(1),h(2)):-1,(a[5]&2)&&(fm&7)===4?typ(fm,h(1),h(3),h(4)):-1,a[1]>=0&&(a[5]&4)&&(gm&7)===4?typ(gm,h(2),h(5),h(6)):-1]}
function prefix(a,t,m,fm,gm,w){if(t===3){let x=end(a,m,fm,gm,1),y=end(a,m,fm,gm,2),z=end(a,m,fm,gm,3),b=z[0],f=x[1],f2=y[1],g2=y[2];if(b>=0)hs[b]+=w;addloss(f,-1,w);addloss(f2,g2,w);let k=(b+1)+base*(f+1+base*(f2+1+base*(g2+1)));rows.set(k,(rows.get(k)||0n)+w);total+=w;return}
let f=F(a[0],t);for(let b=0;b<=1;b++){let s=a[0]-b;if(!valid(s,t-1))continue;let c=step(a,s,t-1);prefix(c,t-1,m+(b<<(t-1)),fm+((f-F(s,t-1))<<(t-1)),gm+((a[1]>=0&&c[1]>=0&&a[1]>c[1]?1:0)<<(t-1)),w)}}
for(let[k,w]of cur)prefix(dec(k),Q,0,0,0,w);
if(total!==choose(n-3,r-1))throw Error("tail mass");
let z;
if(selected!==null){z=Array.from({length:N},(_,i)=>!!selected(i,Q0));}
else{
let s=N+loss.size,t=s+1,adj=Array.from({length:t+1},()=>[]),INF=3n*total+1n;function edge(i,j,cap){let x={j,rev:adj[j].length,cap},y={j:i,rev:adj[i].length,cap:0n};adj[i].push(x);adj[j].push(y)}
let tot=0n;for(let i=0;i<N;i++){if(hs[i]){edge(s,i,hs[i]);tot+=hs[i]}for(let j=0;j<Q;j++)if(!(i>>j&1))edge(i,i|(1<<j),INF);for(let j=1;j<Q0;j++)if((i>>j&1)&&!(i>>(j-1)&1))edge(i,i^(3<<(j-1)),INF)}
let k=N;for(let [key,w]of loss){edge(k,t,w);let a=Math.floor(key/base)-1,b=key%base-1;if(a>=0)edge(a,k,INF);if(b>=0)edge(b,k,INF);k++}
let flow=0n,lev,it;function bfs(){lev=Array(t+1).fill(-1);lev[s]=0;let q=[s];for(let z=0;z<q.length;z++)for(let e of adj[q[z]])if(e.cap>0n&&lev[e.j]<0){lev[e.j]=lev[q[z]]+1;q.push(e.j)}return lev[t]>=0}function dfs(i,w){if(i===t)return w;for(;it[i]<adj[i].length;it[i]++){let e=adj[i][it[i]];if(e.cap>0n&&lev[e.j]===lev[i]+1){let f=dfs(e.j,w<e.cap?w:e.cap);if(f){e.cap-=f;adj[e.j][e.rev].cap+=f;return f}}}return 0n}while(bfs()){it=Array(t+1).fill(0);let f;while(f=dfs(s,INF))flow+=f}
z=lev.slice(0,N).map(k=>k>=0);let gain=0n;for(let i=0;i<N;i++)if(z[i])gain+=hs[i];for(let[key,w]of loss){let a=Math.floor(key/base)-1,b=key%base-1;if(z[a]||z[b])gain-=w}if(gain!==tot-flow)throw Error("cut")}
for(let i=0;i<N;i++){for(let j=0;j<Q;j++)if(!(i>>j&1)&&z[i]&&!z[i|(1<<j)])throw Error("flag monotonicity");for(let j=1;j<Q0;j++)if((i>>j&1)&&!(i>>(j-1)&1)&&z[i]&&!z[i^(3<<(j-1))])throw Error("prefix monotonicity")}
let B=0n,C=0n,D=0n;for(let[key,w]of rows){let b=key%base-1;key=Math.floor(key/base);let f=key%base-1;key=Math.floor(key/base);let f2=key%base-1,g2=Math.floor(key/base)-1;let P=z[f2]||z[g2];if(z[f]&&!P)throw Error("subset");if(z[b]&&!P)B+=w;if(!z[b]&&P)C+=w;if(!z[b]&&z[f])D+=w}return [B-C-D,B,C,D,z.map(Number).join("")]}
function choose(n,r){let z=1n;for(let i=1;i<=r;i++)z=z*BigInt(n-i+1)/BigInt(i);return z}
function rule(i,Q0){let m=i&((1<<Q0)-1),f=i>>Q0;let pc=x=>{let c=0;while(x){c+=x&1;x>>=1}return c};return f===7||((f&2)!==0&&((m&1)!==0||((f&4)!==0&&(pc(m&7)>=2||pc(m&31)>=3))))}
function highval(r,L,U){let n=3*r+1,M=r+2;const step=(s,g,h,j,a,t)=>{g=Math.max(-1,Math.min(g,t-2*s));h=h&&s>=L[t]?(h===2||s>=U[t]?2:1):0;j=j&&g>=0&&g>=L[t]?(j===2||g>=U[t]?2:1):0;return [s,g,h,j,a||3*s>t?1:0]},enc=(s,g,h,j,a)=>s+M*(g+1+M*(h+3*(j+3*a))),dec=k=>{let s=k%M;k=Math.floor(k/M);let g=k%M-1;k=Math.floor(k/M);return [s,g,k%3,Math.floor(k/3)%3,Math.floor(k/9)]};let cur=new Map([[enc(...step(r,r,1,1,0,n)),1n]]);
for(let t=n-1;t>=3;t--){let nxt=new Map;for(let[k,w]of cur){let [s,g,h,j,a]=dec(k);for(let b=0;b<=1;b++){let x=s-b;if(x<0||x>t||x<r-(n-t))continue;let z=enc(...step(x,g,h,j,a,t));nxt.set(z,(nxt.get(z)||0n)+w)}}cur=nxt}
let H=0n,Z=0n;function fin(s,g,h,j,a,t,p3,g3,w){if(!t){if(p3>=2&&h===2)H+=w;if(p3===0&&a&&g3>=2&&g>=0&&j===2)Z+=w;return}for(let b=0;b<=1;b++){let x=s-b;if(x<0||x>t-1||x<r-(n-t+1))continue;fin(...step(x,g,h,j,a,t-1),t-1,p3,g3,w)}}for(let[k,w]of cur){let [s,g,h,j,a]=dec(k);fin(s,g,h,j,a,3,s,g,w)}
return [H-Z,H,Z]}
if(typeof module!=="undefined")module.exports={laneval,highval,rule,choose};
