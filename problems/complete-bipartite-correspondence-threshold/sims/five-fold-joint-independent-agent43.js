// Independent Agent 43 exact review of Agent 30 pinned blob 714e57051f69d51581c04ae3d1495abb68d5f624.
const weights={"1":1774,"3":6177,"7":3287,"27":507,"33":6429,"122":2760,"126":1204,"128":12044,"136":6519,"146":7872,"150":2894,"152":7952,"160":11276,"367":3805,"368":3034,"370":56,"388":991,"390":6583,"420":1767,"421":320,"424":1327,"425":1037,"866":714,"867":1703,"881":2129,"1108":2665,"1120":1789,"3304":1030,"4012":353};
function jointReview(weights){
 const ck=(x,msg)=>{if(!x)throw Error(msg??"assertion");};
 function perms(a){if(!a.length)return [[]];return a.flatMap((x,i)=>perms(a.filter((_,j)=>i!==j)).map(p=>[x,...p]));}
 const P=perms([0,1,2,3,4]),n=P.length,ix=new Map(P.map((p,i)=>[p.join(""),i]));
 const mul=P.map(p=>P.map(q=>ix.get(q.map(x=>p[x]).join("")))),inv=mul.map(row=>row.indexOf(0));
 const B=[];for(let a=0;a<n;a++)for(let b=0;b<n;b++)if(!P.some(p=>p.every((x,j)=>x!==j&&x!==P[a][j]&&x!==P[b][j])))B.push([a,b]);
 ck(B.length===80);const Bs=new Set(B.map(([a,b])=>a*n+b));for(const [a,b] of B)ck(Bs.has(inv[a]*n+inv[b]));
 // Union-find generated equivalence relation, independently of the author's orbit traversal.
 const par=Array.from({length:n*n},(_,i)=>i),find=x=>{while(par[x]!==x){par[x]=par[par[x]];x=par[x];}return x;},union=(a,b)=>{a=find(a);b=find(b);par[Math.max(a,b)]=Math.min(a,b);};
 // Four adjacent transpositions suffice to generate all conjugations.
 const gs=[0,1,2,3].map(i=>ix.get([0,1,2,3,4].map(j=>j===i?i+1:j===i+1?i:j).join("")));
 for(let a=0;a<n;a++)for(let b=0;b<n;b++){const x=a*n+b;union(x,b*n+a);union(x,inv[a]*n+inv[b]);union(x,inv[a]*n+mul[inv[a]][b]);for(const h of gs)union(x,mul[mul[h][a]][inv[h]]*n+mul[mul[h][b]][inv[h]]);}
 const roots=[...new Set(par.map((_,x)=>find(x)))].sort((a,b)=>a-b),R=new Map(roots.map((x,j)=>[x,j])),oi=par.map((_,x)=>R.get(find(x))),K=roots.length;ck(K===43&&roots[0]===0);const s=new Int32Array(K);for(const j of oi)s[j]++;ck(s[0]===1);
 const T=roots.map(()=>null);for(let a=0;a<n;a++)for(let b=0;b<n;b++){const row=new Int32Array(K);for(const [p,q] of B){const u=mul[inv[p]][a],v=mul[inv[q]][b];for(const [r,t] of B)row[oi[mul[u][r]*n+mul[v][t]]]++;}const j=oi[a*n+b];if(T[j]===null)T[j]=row;else ck(row.every((x,i)=>x===T[j][i]),"non-equitable partition");}
 for(let i=0;i<K;i++)for(let j=0;j<K;j++)ck(s[i]*T[i][j]===s[j]*T[j][i]);
 const w=roots.map(x=>weights[x]??0),W=roots.map((_,i)=>w.reduce((v,x,j)=>v+x*T[j][i],0)),total=w.reduce((x,y)=>x+y,0);ck(total===99998&&W[0]===32315&&w.filter(x=>x>0).length===29);
 let imax=1;for(let i=2;i<K;i++)if(W[i]*s[imax]>W[imax]*s[i])imax=i;ck(5*W[imax]===222459*s[imax]);const t=183,lower=(160*t-14400)*total,upper5=5*t*W[0]+(t*t-t)*222459;ck(lower===1487970240&&upper5===7438787679&&5*lower-upper5===1063521);return {orbits:K,rowsChecked:n*n,weights:w.filter(x=>x>0).length,lower,upperTimes5:upper5,gapTimes5:5*lower-upper5};
}
console.log(JSON.stringify(jointReview(weights),null,2));
