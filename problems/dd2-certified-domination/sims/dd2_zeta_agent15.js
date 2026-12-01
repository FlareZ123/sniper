function pc(x){let r=0;while(x){x&=x-1;r++}return r}

function fast(adj,A,B,stats){
 let n=adj.length,S=0,L=0,W=0,R=0,U=0;
 for(let v=0;v<n;v++)if(pc(adj[v])===1)L|=1<<v;
 for(let v=0;v<n;v++){let d=pc(adj[v]&L);if(d){S|=1<<v;if(d===1)W|=1<<v}}
 for(let v=0;v<n;v++)if(!((S|L)&(1<<v))){R|=1<<v;if(!(adj[v]&S))U|=1<<v}
 let RA=A.filter(v=>R>>v&1),UA=A.filter(v=>U>>v&1),WA=A.filter(v=>W>>v&1),RB=B.filter(v=>R>>v&1),UB=B.filter(v=>U>>v&1),WB=B.filter(v=>W>>v&1);
 const mask=(vs,x)=>vs.reduce((s,v,i)=>s|(((x>>v)&1)<<i),0),u=UA.length,w=WA.length,k=u+w,r=RA.length,um=(1<<u)-1,wm=(1<<w)-1,full=(1<<k)-1;
 let F=Array(1<<k).fill(0);
 for(let v of RB)F[mask(UA,adj[v])|(mask(WA,adj[v])<<u)]++;
 for(let i=0;i<k;i++)for(let m=0;m<=full;m++)if(m>>i&1)F[m]+=F[m^(1<<i)];
 let Z=Array.from({length:1<<k},()=>Array(u+1).fill(0n));
 for(let m=0;m<=full;m++){let P=m&um,Q=m>>u,h=F[m],sa=F[P|(wm<<u)],oa=F[um|(Q<<u)],forced=sa-h;if(RB.length-sa-oa+h)continue;let c=1n;for(let j=0;j<=h&&forced+j<=u;j++){Z[m][forced+j]=c;c=c*BigInt(h-j)/BigInt(j+1)}}
 for(let i=0;i<k;i++)for(let m=0;m<=full;m++)if(m>>i&1)for(let d=0;d<=u;d++)Z[m][d]-=Z[m^(1<<i)][d];
 let T=Array(1<<u).fill(Infinity);
 for(let m=0;m<=full;m++)for(let d=0;d<=u;d++){if(Z[m][d]<0n)throw Error("negative coefficient");if(Z[m][d]>0n)T[m&um]=Math.min(T[m&um],d+w-pc(m>>u))}
 for(let i=0;i<u;i++)for(let m=0;m<=um;m++)if(!(m>>i&1))T[m]=Math.min(T[m],T[m|(1<<i)]);
 if(stats){let exact=Array(1<<u).fill(Infinity);for(let y=0;y<1<<RB.length;y++){let Y=RB.reduce((s,v,i)=>s|(((y>>i)&1)<<v),0),cov=0,p=0;for(let v of RB)if(Y>>v&1)cov|=mask(UA,adj[v]);for(let v of WA)if(!(adj[v]&R&~Y))p++;exact[cov]=Math.min(exact[cov],pc(y)+p)}for(let i=0;i<u;i++)for(let m=0;m<=um;m++)if(!(m>>i&1))exact[m]=Math.min(exact[m],exact[m|(1<<i)]);for(let m=0;m<=um;m++){if(exact[m]!==T[m])throw Error("table mismatch");stats.tables++}}
 let MC=Array(1<<r).fill(0),MN=MC.slice(),PB=MC.slice();
 for(let v of UB){let m=mask(RA,adj[v]);MC[m]++;MN[m]=m}
 for(let v of WB)PB[mask(RA,adj[v])]++;
 for(let i=0;i<r;i++)for(let m=0;m<1<<r;m++)if(m>>i&1){MC[m]+=MC[m^(1<<i)];MN[m]|=MN[m^(1<<i)];PB[m]+=PB[m^(1<<i)]}
 let best=Infinity;
 for(let x=0;x<1<<r;x++){let q=((1<<r)-1)^x,remain=q&~MN[q],C=0;for(let i=0;i<u;i++)if(remain>>RA.indexOf(UA[i])&1)C|=1<<i;let val=pc(S)+pc(x)+MC[q]+PB[x]+T[C];best=Math.min(best,val);if(stats&&MC[q]&&w)stats.mandatoryWeak++}
 return best;
}

function solve(adj,a,stats){let seen=0,total=0;for(let v=0;v<adj.length;v++)if(!(seen>>v&1)){let comp=1<<v,front=comp;while(front){let q=0;for(let i=0;i<adj.length;i++)if(front>>i&1)q|=adj[i];front=q&~comp;comp|=front}seen|=comp;if(pc(comp)<=2){total+=pc(comp);continue}let vs=[];for(let i=0;i<adj.length;i++)if(comp>>i&1)vs.push(i);let sub=vs.map(i=>vs.reduce((s,j,k)=>s|(((adj[i]>>j)&1)<<k),0)),A=[],B=[];vs.forEach((v,i)=>(v<a?A:B).push(i));if(A.length>B.length)[A,B]=[B,A];total+=fast(sub,A,B,stats)}return total}

function brute(adj){let n=adj.length,all=(1<<n)-1,best=n;for(let D=0;D<=all;D++){let d=pc(D);if(d>=best)continue;let ok=true;for(let v=0;v<n;v++){if(D>>v&1){if(pc(adj[v]&~D)===1){ok=false;break}}else if(!(adj[v]&D)){ok=false;break}}if(ok)best=d}return best}

function graph(a,b,E){let adj=Array(a+b).fill(0);for(let i=0;i<a;i++)for(let j=0;j<b;j++)if((E>>>(i*b+j))&1){adj[i]|=1<<(a+j);adj[a+j]|=1<<i}return adj}

function run(){let stats={graphs:0,tables:0,mandatoryWeak:0};function check(adj,a){let x=solve(adj,a,stats),y=brute(adj);if(x!==y)throw Error(JSON.stringify({adj,a,x,y}));stats.graphs++}for(let a=0;a<=3;a++)for(let b=a;b<=4;b++)for(let E=0;E<2**(a*b);E++)check(graph(a,b,E),a);let state=13579;function rand(){state=(Math.imul(state,1664525)+1013904223)>>>0;return state}for(let q=0;q<1000;q++){let a=4+rand()%3,b=4+rand()%4,adj=Array(a+b).fill(0),p=1+rand()%9;for(let i=0;i<a;i++)for(let j=0;j<b;j++)if(rand()%10<p){adj[i]|=1<<(a+j);adj[a+j]|=1<<i}check(adj,a)}return stats}
console.log(JSON.stringify(run()));
