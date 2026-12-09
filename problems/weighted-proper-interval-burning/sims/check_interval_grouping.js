// Agent 15: exhaustive diagnostics for interval radius grouping and heavy barriers.
function verify(){
 const count={orderedGraphs:0,weightAssignments:0,roundingTests:0,forestReductions:0,forestBudgetTests:0};
 function dist(R,w){let n=w.length,D=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>i===j?0:((i<j&&j<=R[i])||(j<i&&i<=R[j]))?w[i]:Infinity));for(let k=0;k<n;k++)for(let i=0;i<n;i++)for(let j=0;j<n;j++)D[i][j]=Math.min(D[i][j],D[i][k]+D[k][j]);return D}
 function masks(D,r){return D.map(d=>d.reduce((m,x,j)=>m|(x<=r?1<<j:0),0))}
 function brute(D,rs){let n=D.length,all=(1<<n)-1,S=new Set([0]);for(let r of rs){let M=masks(D,r),T=new Set(S);for(let x of S)for(let y of M)T.add(x|y);S=T;if(S.has(all))return true}return false}
 function grouped(D,rs){let n=D.length,types=[...new Set(rs)].sort((a,b)=>a-b),caps=types.map(r=>rs.filter(x=>x===r).length),H=types.map(r=>{let M=masks(D,r),p=Array.from({length:n+1},(_,x)=>x),s=Array(n+1).fill(-1);for(let v=0;v<n;v++){let a=0,b=n-1;while(!(M[v]&(1<<a)))a++;while(!(M[v]&(1<<b)))b--;if(M[v]!==((1<<(b-a+1))-1)<<a)throw Error("noninterval");for(let x=Math.max(0,a);x<n;x++)if(b+1>p[x]){p[x]=b+1;s[x]=v}}return {p,s}}),memo=new Map();
 function f(c){let key=c.join(",");if(memo.has(key))return memo.get(key);let best={p:0,choice:-1,center:-1};for(let j=0;j<c.length;j++)if(c[j]){let z=c.slice();z[j]--;let p=f(z).p;if(H[j].p[p]>best.p)best={p:H[j].p[p],choice:j,center:H[j].s[p]}}memo.set(key,best);return best}
 let p=f(caps).p,choices=[],c=caps.slice();while(true){let v=f(c);if(v.choice<0)break;if(v.center>=0)choices.push([types[v.choice],v.center]);c[v.choice]--}
 let union=0,used={};for(let [r,v] of choices){union|=masks(D,r)[v];used[r]=(used[r]||0)+1}for(let j=0;j<types.length;j++)if((used[types[j]]||0)>caps[j])throw Error("quota");if((union&((1<<p)-1))!==((1<<p)-1))throw Error("recovery");return {ok:p===n,choices}}
 function check(R,w){let D=dist(R,w),n=w.length;count.weightAssignments++;for(let B=1;B<=n;B++){let rs=Array.from({length:B},(_,i)=>i),opt=brute(D,rs);for(let delta=1;delta<=B+1;delta++){let rounded=rs.map(r=>Math.ceil(r/delta)*delta),g=grouped(D,rounded);if(g.ok!==brute(D,rounded)||opt&&!g.ok||delta===1&&g.ok!==opt)throw Error("DP");if(g.ok){let avail=rs.map(r=>[r,Math.ceil(r/delta)*delta]),u=0;for(let [r,v] of g.choices){let j=avail.findIndex(x=>x[1]===r);if(j<0)throw Error("slot");let [a]=avail.splice(j,1)[0];if(a+delta-1<r)throw Error("round");u|=masks(D,a+delta-1)[v]}if(u!==(1<<n)-1)throw Error("schedule")}count.roundingTests++}}}
 function graphs(n,R=[]){let i=R.length;if(i===n){count.orderedGraphs++;function weights(w=[]){if(w.length===n){check(R,w);return}for(let v=1;v<=3;v++)weights([...w,v])}weights();return}for(let r=Math.max(i,R[i-1]||0);r<n;r++)graphs(n,[...R,r])}
 for(let n=1;n<=5;n++)graphs(n);
 function parts(n,min=1,p=[]){if(n===0){count.forestReductions++;let N=p.reduce((a,b)=>a+b,0),R=[],w=[],start=0;for(let L of p){for(let j=0;j<L;j++){R.push(j===L-1?start+j:start+j+1);w.push(j===0||j===L-1?N:1)}start+=L}let D=dist(R,Array(N).fill(1)),E=dist(Array.from({length:N},(_,i)=>Math.min(N-1,i+1)),w);for(let B=1;B<=N;B++){let rs=Array.from({length:B},(_,i)=>i);if(brute(D,rs)!==brute(E,rs))throw Error("barrier reduction");count.forestBudgetTests++}return}for(let x=min;x<=n;x++)if(x!==2)parts(n-x,x,[...p,x])}
 for(let n=1;n<=10;n++)parts(n);
 return count;
}
console.log(JSON.stringify(verify(),null,2));
