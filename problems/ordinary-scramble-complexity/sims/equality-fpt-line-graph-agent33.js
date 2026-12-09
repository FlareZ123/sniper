// Agent 33: exact small-instance localization/profile diagnostics and star cut bound.
function run() {
 const assert=(x,m)=>{if(!x)throw Error(m)};
 let seed=330154;const rand=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n};
 const pc=x=>{let a=0;while(x){x&=x-1;a++}return a};
 const cap=(E,m)=>E.reduce((s,[u,v])=>s+((m>>u&1)!==(m>>v&1)?1:0),0);
 function comp(n,E,m){let a=[];while(m){let z=m&-m,old=0;while(z!==old){old=z;for(let [u,v] of E)if((m>>u&1)&&(m>>v&1)&&((z>>u&1)||(z>>v&1)))z|=(1<<u)|(1<<v)}a.push(z);m^=z}return a}
 function witness(n,E,h,r,forbidden=[]){
  if(n<h)return null;let all=(1<<n)-1,eggs=[];
  for(let m=1;m<=all;m++)if(!forbidden.some(x=>(m&x)===m)&&comp(n,E,m).length===1)eggs.push(m);
  let dels=[],cuts=[];for(let H=0;H<=all;H++)if(pc(H)===h-1){let z=0n;eggs.forEach((m,i)=>{if(!(m&H))z|=1n<<BigInt(i)});dels.push(z)}
  for(let m=1;m<(1<<(n-1));m++)if(cap(E,m)<r){let a=0n,b=0n;eggs.forEach((e,i)=>{let z=1n<<BigInt(i);if((e&m)===e)a|=z;if(!(e&m))b|=z});if(a&&b)cuts.push([a,b])}
  let memo=new Set();
  function dfs(F){if(memo.has(F))return null;if(dels.some(z=>!(z&F))){memo.add(F);return null}for(let [a,b] of cuts)if((a&F)&&(b&F)){let w=dfs(F&~a)||dfs(F&~b);if(!w)memo.add(F);return w}return eggs.filter((e,i)=>F&(1n<<BigInt(i)))}
  return dfs((1n<<BigInt(eggs.length))-1n);
 }
 function profile(n,E,p,r){
  let all=(1<<n)-1,T=(1<<p)-1,mu=Array(T+1).fill(r),caps=Array(all+1);
  for(let m=0;m<=all;m++){caps[m]=cap(E,m);mu[m&T]=Math.min(mu[m&T],caps[m])}
  let types=Array.from({length:p},()=>new Set());
  for(let H=0;H<=all;H++)if(!(H&T)&&pc(H)<p){let row=[];for(let S=1;S<=T;S++){let cs=comp(n,E,all&~(H|(T&~S))).filter(c=>c&S),C=cs.reduce((a,b)=>a|b,0);row.push(cs.map(c=>c&T).sort((a,b)=>a-b).join(","));for(let Q=S;Q<=T;Q++)if((Q&S)===S){let nu=r;for(let m=0;m<=all;m++)if((m&T)===Q&&(m&C)===C)nu=Math.min(nu,caps[m]);row.push(nu)}}types[pc(H)].add(row.join("|"))}
  return JSON.stringify([mu,types.map(s=>[...s].sort())]);
 }
 let localization=0,transfer=0,positive=0,cutChecks=0,unbreakability=0;
 function randGraph(n){let E=[];for(let i=1;i<n;i++)E.push([i,rand(i)]);for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(rand(5)===0)for(let k=0;k<1+rand(3);k++)E.push([i,j]);return E}
 for(let z=0;z<80;z++){
  let n=6+rand(3),E=randGraph(n),h=z%2?3:6,r=z%2?3:5,d=h-r+1,F=witness(n,E,h,r);if(!F)continue;
  for(let A=1;A<(1<<(n-1));A++){let S=E.map(([u,v],i)=>(A>>u&1)!==(A>>v&1)?i:-1).filter(i=>i>=0);if(S.length>d)continue;
   let C=comp(n,E.filter((e,i)=>!S.includes(i)),(1<<n)-1),dist=C.filter(c=>F.some(e=>(e&c)===e));assert(dist.length===1&&pc(dist[0])>=2,"unique distinguished component");
   let side=(dist[0]&A)===dist[0]?A:((1<<n)-1)^A,bag=E.map(([u,v],i)=>((side>>u&1)||(side>>v&1))?i:-1).filter(i=>i>=0);
   let W=comp(n,E.filter((e,i)=>!bag.includes(i)),(1<<n)-1);for(let c of W)if(pc(c)>1){assert(cap(E,c)<=d,"peripheral adhesion");assert(!F.some(e=>(e&c)===e),"sink forbids peripheral egg")}localization++
  }
 }
 const p=2,r=5,groups=new Map();
 for(let n=2;n<=4;n++)for(let z=0;z<80;z++){let E=randGraph(n),key=profile(n,E,p,r);if(!groups.has(key))groups.set(key,[]);groups.get(key).push({n,E})}
 const pairs=[...groups.values()].filter(g=>g.length>1);
 for(let z=0;z<100;z++){
  let g=pairs[rand(pairs.length)],a=g[rand(g.length)],b=g[rand(g.length)],c={n:1+rand(2),E:[]},d={n:1+rand(2),E:[]};if(c.n===2)c.E=[[0,1]];if(d.n===2)d.E=[[0,1]];
  let k=4+rand(3),base=randGraph(k);if(z%4===0)for(let i=1;i<k;i++)for(let j=0;j<5;j++)base.push([i-1,i]);
  let x=rand(k),y=rand(k),zz=rand(k),join=(z%3===0);
  function build(A,B){let n=k+A.n+B.n,E=base.concat(A.E.map(([u,v])=>[u+k,v+k]),B.E.map(([u,v])=>[u+k+A.n,v+k+A.n]),[[x,k],[join?k+A.n:y,k+1]]);if(!join)E.push([zz,k+A.n]);let F=[((1<<A.n)-1)<<k,((1<<B.n)-1)<<(k+A.n)];return {n,E,F}}
  let X=build(a,c),Y=build(b,d);if(X.n>10||Y.n>10)continue;assert(profile(c.n,c.E,1,r)===profile(d.n,d.E,1,r),"one-port profile");
  let w1=witness(X.n,X.E,6,5,X.F),w2=witness(Y.n,Y.E,6,5,Y.F);assert(!!w1===!!w2,"directional equivalence");transfer++;if(w1)positive++;
 }
 for(let z=0;z<100;z++){
  let d=1+rand(3),m=3+rand(4),n=1,regions=[],old=[];
  for(let j=0;j<m;j++){let p=1+rand(d),s=p+rand(3),A=randGraph(s),start=n;regions.push({start,s,p,A});n+=s;old.push(...A.map(([u,v])=>[u+start,v+start]));for(let i=0;i<p;i++)old.push([0,start+i])}
  let C=Math.max(...regions.map(a=>a.s),1);if(n>18)continue;
  for(let mask=0;mask<(1<<(n-1));mask++){let M=mask<<1;if(cap(old,M)>d)continue;let num=regions.filter(a=>((M>>a.start)&((1<<a.s)-1))===((1<<a.s)-1)).length,split=regions.filter(a=>{let b=(M>>a.start)&((1<<a.s)-1);return b&&b!==((1<<a.s)-1)}).length;assert(num<=d&&split<=d,"whole and split region bound");assert(Math.min(pc(M),n-pc(M))<=3*d*C,"small shore");cutChecks++}
  unbreakability++;
 }
 return {localization,transfer,positive,cutChecks,unbreakability};
}
console.log(JSON.stringify(run()));
