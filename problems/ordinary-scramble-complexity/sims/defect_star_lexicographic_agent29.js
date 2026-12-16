"use strict";
function check(){
 let seed=2912027;const rand=n=>((seed=(Math.imul(seed,1664525)+1013904223)>>>0)%n);
 const pc=x=>{let z=0;while(x){x&=x-1;z++}return z};
 const cut=(e,s)=>e.reduce((a,[u,v])=>a+(((s>>u)^(s>>v))&1),0);
 const parts=(e,labels)=>e.filter(([u,v])=>labels[u]!==labels[v]);
 const cover=(e,n)=>{let b=n;for(let s=0;s<(1<<n);s++)if(pc(s)<b&&e.every(([u,v])=>((s>>u)|(s>>v))&1))b=pc(s);return b};
 const cmp=(a,b)=>{for(let i=0;i<a.length;i++)if(a[i]!==b[i])return a[i]-b[i];return 0};
 let graphs=0,halfCuts=0,pairs=0,strictCorners=0,yes=0,no=0,classes=0,maxDepth=0,branches=0;
 function trial(n,H,R,r,h){
 const F=(1<<n)-1,E=H.concat(...R),score=[],cheap=[];
 for(let s=0;s<=F;s++){
 const a=cut(E,s);if(cut(H,s)<r){if(2*cover(H.filter(([u,v])=>((s>>u)^(s>>v))&1),n)>cut(H,s))throw Error("bad H");halfCuts++}
 score[s]=[a,...R.map(e=>cut(e,s))];if(a<r)cheap.push(s);
 }
 const lab=(s,t)=>Array.from({length:n},(_,i)=>((s>>i)&1)?(((t>>i)&1)?0:1):2);
 for(const s of cheap)for(const t of cheap)if(s<t){
 const a=score[s][0];if(a!==score[t][0])continue;
 const eq=cmp(score[s],score[t])===0;
 const q1=cover(parts(E,lab(s,t)),n),q2=cover(parts(E,lab(t,s)),n);
 if(eq){pairs++;if(q1+q2>2*a)throw Error("equal rank corner")}
 else if(Math.min(q1,q2)>a)strictCorners++;
 }
 // Exact orientation oracle: for each deletion H choose one component
 // compatible with all currently forced allowed shores.
 const canon=cheap.filter(s=>s<(F^s));
 const adj=Array(n).fill(0);for(const[u,v]of E){adj[u]|=1<<v;adj[v]|=1<<u;}
 const demands=[];
 for(let d=0;d<=F;d++)if(pc(d)===h-1){
 let remain=F^d;const opts=[];
 while(remain){let c=remain&-remain,old=0;while(old!==c){old=c;for(let i=0;i<n;i++)if(c>>i&1)c|=adj[i]&remain;}remain^=c;let p=0n,m=0n;
 canon.forEach((s,i)=>{const bit=1n<<BigInt(i);if((c&s)===c)p|=bit;else if((c&s)===0)m|=bit;});opts.push([p,m]);}
 demands.push(opts);
 }
 function dfs(p,m){
 let best=null;
 for(const opts of demands){
 if(opts.some(([a,b])=>(a&~p)===0n&&(b&~m)===0n))continue;
 const avail=opts.filter(([a,b])=>(a&m)===0n&&(b&p)===0n);
 if(!avail.length)return null;
 if(!best||avail.length<best.length)best=avail;
 }
 if(!best)return [p,m];
 for(const[a,b]of best){const z=dfs(p|a,m|b);if(z)return z;}
 return null;
 }
 const result=dfs(0n,0n);
 if(!result){no++;return}
 yes++;
 const allowed=Array(F+1).fill(false);
 canon.forEach((s,i)=>{allowed[s]=!!(result[0]&(1n<<BigInt(i)));allowed[F^s]=!allowed[s]});
 function visit(A,depth){
 classes++;maxDepth=Math.max(maxDepth,depth);
 const x=A.filter(s=>allowed[s]),y=A.filter(s=>!allowed[s]);if(!x.length||!y.length)return;
 x.sort((s,t)=>cmp(score[s],score[t]));y.sort((s,t)=>cmp(score[s],score[t]));
 const xx=x.filter(s=>cmp(score[s],score[x[0]])===0),yy=y.filter(s=>cmp(score[s],score[y[0]])===0);
 for(const L of [xx,yy])for(const s of L)for(const t of L)if(!L.includes(s&t)||!L.includes(s|t))throw Error("lattice");
 const a=xx.reduce((s,t)=>s&t,F),b=yy.reduce((s,t)=>s|t,0),v=a&~b;
 if(!v)throw Error("no marker");
 const mark=v&-v;branches++;visit(A.filter(s=>s&mark),depth+1);visit(A.filter(s=>!(s&mark)),depth+1);
 }
 visit(cheap,0);
 graphs++;
 }
 for(let z=0;z<450;z++){
 const n=4+rand(3),H=[],R=Array.from({length:1+rand(3)},()=>[]);
 for(let i=0;i<1+rand(4);i++){
 const v=[...new Set(Array.from({length:3+rand(2)},()=>rand(n)))];
 if(v.length>=3)for(let a=0;a<v.length;a++)for(let b=a+1;b<v.length;b++)H.push([v[a],v[b]]);
 }
 for(let i=0;i<rand(5);i++){let u=rand(n),v=rand(n);if(u!==v)H.push([u,v],[u,v]);}
 for(const e of R){const u=rand(n);for(let i=0;i<n;i++)if(i!==u&&rand(3)===0)e.push([u,i]);}
 const h=2+rand(n-1),r=1+rand(h);trial(n,H,R,r,h);
 }
 return {graphs:graphs+no,halfCuts,equalScorePairs:pairs,unequalScoreStrictCorners:strictCorners,yes,no,traceClasses:classes,maxDepth,branches,pass:true};
}
console.log(JSON.stringify(check()));
