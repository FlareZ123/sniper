// Exact F5 cubic core-intersection classification.
// Field E=F5[z]/(z^3+z+1). Direct E-scalar intersection test, no
// reliance on the norm-trace compatibility formula for classification.
const Q=125,q=5,n=31;
function add(a,b){let r=0,m=1;for(let i=0;i<3;i++,m*=5){r+=((a%5+b%5)%5)*m;a=(a/5)|0;b=(b/5)|0;}return r}
function mul(a,b){let x=[],y=[],c=[0,0,0,0,0];for(let i=0;i<3;i++){x.push(a%5);y.push(b%5);a=(a/5)|0;b=(b/5)|0;}for(let i=0;i<3;i++)for(let j=0;j<3;j++)c[i+j]+=x[i]*y[j];for(let i=4;i>=3;i--){c[i-2]-=c[i];c[i-3]-=c[i]}return ((c[0]%5+5)%5)+5*((c[1]%5+5)%5)+25*((c[2]%5+5)%5)}
const A=Array.from({length:Q},(_,a)=>Array.from({length:Q},(_,b)=>add(a,b))),M=Array.from({length:Q},(_,a)=>Array.from({length:Q},(_,b)=>mul(a,b)));
function pow(a,n){let r=1;for(;n;n>>=1,a=M[a][a])if(n&1)r=M[r][a];return r}
const neg=M[4],iv=Array.from({length:Q},(_,a)=>a?pow(a,123):0),p5=Array.from({length:Q},(_,a)=>pow(a,5)),p25=Array.from({length:Q},(_,a)=>pow(a,25)),N=Array.from({length:Q},(_,a)=>pow(a,31));
const Tr=Array.from({length:Q},(_,a)=>A[A[a][p5[a]]][p25[a]]);
for(let a=1;a<Q;a++)if(M[a][iv[a]]!==1||N[a]>=5||Tr[a]>=5)throw Error("field");
const canon=Array.from({length:Q},(_,a)=>a?Math.min(...[1,2,3,4].map(s=>M[s][a])):0),reps=Array.from({length:Q-1},(_,i)=>i+1).filter(x=>canon[x]===x);
if(reps.length!==31)throw Error("reps");
const sl1=Array(Q).fill(0),sl2=Array(Q).fill(0);
for(let x of reps){sl1[M[p5[x]][iv[x]]]=x;sl2[M[p25[x]][iv[x]]]=x}
function dot(a,b){let s=0;for(let i=0;i<3;i++){s+=(a%5)*(b%5);a=(a/5)|0;b=(b/5)|0}return s%5}
const lines=reps.map(n=>reps.map((y,i)=>dot(y,n)===0?i:-1).filter(i=>i>=0));
if(lines.some(l=>l.length!==6))throw Error("line reps");
const counts={},details={},rank8={},singular={},rankCounts={};let total=0,bad=0,oppBad=0,bothBad=0,good=0,all=0,line=0,noline=0;
function bump(o,k){o[k]=(o[k]||0)+1}
function check(a,b,c,d){
 const det=A[M[a][d]][neg[M[b][c]]];if(!det)return;
 total++;
 const rnk=!b&&!c?6:b&&c&&N[c]===N[neg[b]]?8:9;
 const shared=[],seen1=new Set(),seen2=new Set();let fail1=false,fail2=false,sing=0;
 for(let y of reps){
  const u=A[M[a][p5[y]]][M[b][y]],v=A[M[c][p5[y]]][M[d][y]];
  let is=!!u&&!!v&&N[u]===N[v];shared.push(is);if(!is)continue;
  const z=M[u][iv[v]],x=sl1[z],w=sl2[z];if(!x||!w)throw Error("slope");
  const l1=canon[M[x][iv[v]]],l2=canon[M[w][iv[v]]];
  if(seen1.has(l1))fail1=true;if(seen2.has(l2))fail2=true;
  seen1.add(l1);seen2.add(l2);
  const der=M[M[det][M[y][p5[y]]]][iv[M[u][v]]];if(der<5)sing++;
 }
 if(fail1)bad++;if(fail2)oppBad++;if(fail1&&fail2){bothBad++;throw Error("both bad")}
 if(fail1)return;
 good++;const t=shared.filter(Boolean).length,lc=lines.filter(l=>l.every(i=>shared[i])).length;
 const kind=t===31?"zero":lc?"line":"none";
 if(kind==="zero"){all++;if(!fail2||lc!==31||seen2.size!==1)throw Error("zero classification")}
 else if(kind==="line"){line++;if(!fail2||lc!==1)throw Error("line classification");if(![6,7,10,11,12].includes(t))throw Error("line bound")}
 else{noline++;if(fail2||t>10)throw Error("nonline bound")}
 bump(counts,kind);bump(details,[rnk,kind,t].join(","));bump(singular,[kind,t,sing].join(","));bump(rankCounts,rnk);
 if(rnk===8){
  if(b!==1||c!==4)throw Error("normalization");
  const h0=d,h1=4,h2=neg[a],DH=A[M[h0][h2]][neg[M[h1][h1]]];if(!DH)throw Error("H");
  let iso=0,zeros=0;
  for(let k of reps){
   const u=A[p25[M[k][h0]]][M[k][h2]],v=M[k][h1],w=p25[M[k][h1]];
   const s=(N[u]+N[v]+N[w]-Tr[M[M[u][p5[v]]][p25[w]]]+5)%5;
   const C=(N[h0]+N[h2]+2*N[h1]+Tr[A[M[M[p5[DH]][p25[h0]]][M[p5[k]][iv[k]]]][M[M[DH][p25[h2]]][M[k][iv[p5[k]]]]]])%5;
   if(s!==(N[k]*C)%5)throw Error("cubic expansion");
   if(s===0){zeros++;if(!seen1.has(canon[iv[M[k][det]]]))throw Error("det intersection")}
  }
  for(let x of reps){let z=M[p5[x]][iv[x]];let val=A[A[M[h0][M[z][z]]][M[2][M[h1][z]]]][h2];if(!val)iso++}
  if(zeros!==t)throw Error("det count");
  bump(rank8,[kind,t,iso,N[neg[DH]]===1||N[neg[DH]]===4?"split":"anisotropic"].join(","));
 }
}
for(let s=1;s<5;s++){
 check(s,0,0,1);
 for(let a=1;a<Q;a++)check(a,0,s,1);
 for(let b=1;b<Q;b++)check(s,b,0,1);
 for(let a=0;a<Q;a++)for(let d=0;d<Q;d++)check(a,1,s,d);
}
if(total!==63000||good!==59310||bad!==3690||oppBad!==3690||bothBad||all!==1||line!==3689||noline!==55620)throw Error("aggregate");
const output={total,good,bad,oppBad,bothBad,all,line,noline,rankCounts,details,singular,rank8};console.log(JSON.stringify(output,null,2));
