// Replay cross-puncture lemma and exact graph formulas.
const downsets=n=>{let N=1<<n,out=[];function go(i,mask){if(i===N){out.push(mask);return;}go(i+1,mask);let ok=true;for(let s=i;s;s=(s-1)&i)if(s!==i&&!(mask&(1n<<BigInt(s))))ok=false;if(i&&!(mask&1n))ok=false;if(ok)go(i+1,mask|(1n<<BigInt(i)));}go(0,0n);return out;};
let cases=0,pairCounts=[];
for(let n=2;n<=5;n++){const N=1<<n,all=N-1,full=(1n<<BigInt(N))-1n,ds=downsets(n),pairs=[];for(let R of ds){if(R===0n||R===full)continue;let L=0n;for(let i=0;i<N;i++)if(!(R&(1n<<BigInt(all^i))))L|=1n<<BigInt(i);if(L===1n)continue;for(let i=1;i<N;i++)if(L&(1n<<BigInt(i))){let max=true;for(let j=i+1;j<N;j++)if((j&i)===i&&(L&(1n<<BigInt(j)))){max=false;break;}if(max)pairs.push([L^(1n<<BigInt(i)),R]);}}
for(let t=0;t<100;t++){let r=Array.from({length:n},(_,i)=>2+((t+1)*(i+1)*7+5*i+3*t*t)%9);let w=Array.from({length:N},(_,s)=>r.reduce((p,x,i)=>p*((s>>i&1)?x:1),1));let sum=m=>w.reduce((p,x,i)=>p+((m&(1n<<BigInt(i)))?x:0),0);let act=-1;for(let [L,R] of pairs)act=Math.max(act,sum(L)+sum(R));let Q=r.reduce((p,x)=>p*(x+1),1),P=r.reduce((p,x)=>p*x,1),pred=Q-P-P/Math.max(...r)+1;if(act!==pred)throw Error(JSON.stringify({n,r,act,pred}));cases++;}
pairCounts.push({n,pairs:pairs.length});}
const pop=x=>{let k=0;for(;x;x&=x-1)k++;return k};
function check(qparts,lambda,mu){
 const words=[];function gen(i,w,m){if(i===qparts.length){words.push([w,m]);return;}for(let j=0;j<qparts[i].length;j++)gen(i+1,[...w,j],m*qparts[i][j]);}gen(0,[],1);
 const L=[],R=[];for(const [w,m] of words){for(let j=0;j<lambda*m;j++)L.push(w);for(let j=0;j<mu*m;j++)R.push(w);}
 if(L.length>20||R.length>20||L.length+R.length>25)return null;
 const n=L.length,m=R.length,lm=(1<<n)-1,rm=(1<<m)-1;
 const adj=(a,b)=>a.every((x,i)=>x!==b[i]);
 let nbrL=L.map(x=>R.reduce((a,y,j)=>a|(adj(x,y)?1<<j:0),0)),nbrR=R.map(y=>L.reduce((a,x,j)=>a|(adj(x,y)?1<<j:0),0));
 function tab(n,opp,nbrOther,nbrOwn){const N=1<<n,union=new Uint32Array(N),priv=new Array(N);for(let s=1;s<N;s++){let bit=s&-s,i=31-Math.clz32(bit);union[s]=union[s^bit]|nbrOwn[i];}for(let s=0;s<N;s++){let lists=[];for(let j=0;j<opp;j++){let hit=nbrOther[j]&s;if(hit&&(hit&(hit-1))===0)lists.push([hit,1<<j]);}priv[s]=lists;}return [union,priv];}
 const [NL,PL]=tab(n,m,nbrR,nbrL),[NR,PR]=tab(m,n,nbrL,nbrR);let M=-1,T=-1;
 for(let l=1;l<=lm;l++)for(let r=1;r<=rm;r++){
 let sl=l&NR[r],sr=r&NL[l];if(!sl||!sr)continue;
 let t=pop(l)+pop(r);if(t<=M&&(!(sl===l&&sr===r)||t<=T))continue;
 let mask=0;for(let [x,j] of PL[l])if(!(j&r))mask|=x;if(sl&~mask)continue;
 mask=0;for(let [x,j] of PR[r])if(!(j&l))mask|=x;if(sr&~mask)continue;
 M=Math.max(M,t);if(sl===l&&sr===r)T=Math.max(T,t);}
 return {M,T,n,m};}
function pred(parts,l,u){let h=parts.length;if(!h)return u>=2?{M:2,T:2}:{M:-1,T:-1};let qs=parts.map(p=>p.length),a=parts.map(p=>Math.max(...p)),b=parts.map((p,i)=>p.reduce((x,y)=>x+y,0)-a[i]);let Q=qs.reduce((x,y)=>x*y,1),R=qs.reduce((x,y)=>x*(y-1),1),qm=Math.max(...qs);
 if(u===1&&a.every(x=>x===1)){if(h===1){let t=qm>=4?4:l>=2?3:2;return {M:t,T:t};}let T=2**(h+1);return {M:Math.max(T,l*(Q-R-R/(qm-1))+Math.min(4,qm)),T};}
 a.unshift(l);b.unshift(u);let d=h+1,H=0;for(let i=0;i<d;i++)if(b[i]<=a[i])H|=1<<i;
 let V=0,m=Infinity;const w=s=>a.reduce((z,x,i)=>z*((H>>i&1)?((s>>i&1)?b[i]:x):1),1);for(let s=H;;s=(s-1)&H){if(s<(H^s)){let t=Math.max(w(s),w(H^s));V+=t;m=Math.min(m,t);}if(!s)break;}let P=1,B=1;for(let i=0;i<d;i++)if(!(H>>i&1)){P*=a[i]+b[i];B*=b[i];}
 let T=2**d;return {M:Math.max(T,V*P-m*B+2),T};}
let graphs=0;for(let p of [[],[[1,1,1]],[[1,1,1,1]],[[1,1,1,1,1]],[[2,1,1]],[[2,2,1]],[[3,1,1]],[[1,1,1],[1,1,1]],[[1,1,1],[1,1,1,1]]])for(let [l,u] of [[1,1],[2,1],[3,1],[2,2],[3,2],[4,1]]){let ans=check(p,l,u);if(!ans)continue;let v=pred(p,l,u);if(ans.M!==v.M||ans.T!==v.T)throw Error(JSON.stringify({p,l,u,ans,v}));graphs++;}
console.log(JSON.stringify({cases,pairCounts,graphs}));
