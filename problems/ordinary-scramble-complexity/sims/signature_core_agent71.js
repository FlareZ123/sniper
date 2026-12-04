// Agent71 recurring-signature core checker; Node.js, no dependencies.
function run() {
  const B=i=>1n<<BigInt(i), count=x=>{let n=0;for(;x;x&=x-1n)n++;return n;};
  const bits=function*(x){let i=0;while(x){if(x&1n)yield i;x>>=1n;i++;}};
  const subsets=(n,k)=>{let a=[0n];for(let i=0;i<n;i++)for(const x of a.slice())if(count(x)<k)a.push(x|B(i));return a;};
  const comps=(n,edges,D,removed=new Set())=>{let adj=Array(n).fill(0n);for(let i=0;i<edges.length;i++)if(!removed.has(i)){let [a,b]=edges[i];adj[a]|=B(b);adj[b]|=B(a);}let left=((1n<<BigInt(n))-1n)&~D,C=[];while(left){let todo=left&-left,s=0n;while(todo){let w=todo&-todo;todo^=w;if(s&w)continue;s|=w;let i=[...bits(w)][0];todo|=adj[i]&left&~s;}left&=~s;C.push(s);}return C;};
  const cut=(s,edges)=>edges.reduce((a,[u,v,w])=>a+(((s&B(u))===0n)!==((s&B(v))===0n)?w:0),0);
  function catalog(n,edges,r,fast=false){
    let U=(1n<<BigInt(n))-1n, ss=new Set();
    if(fast){let occ=[];for(const [a,b,w] of edges)for(let i=0;i<w;i++)occ.push([a,b,1]);for(const D of subsets(occ.length,r-1)){let cs=comps(n,occ,0n,new Set(bits(D)));for(let m=0;m<2**cs.length;m++){let s=0n;cs.forEach((c,i)=>{if((m>>i)&1)s|=c;});if(s&1n)ss.add(s);}}}
    else for(let s=1n;s<=U;s+=2n)if(cut(s,edges)<r)ss.add(s);
    let L=[];for(const s of ss){L.push(s,U^s);}return L;
  }
  function model(n,edges,h,r,root=null,fast=false){
    let L=catalog(n,edges,r,fast), F=0n,P=0n;for(let i=0;i<L.length;i++)if(count(L[i])<h){F|=B(i);P|=B(i^1);}
    if(F&P)return {impossible:true};
    let sigs=[],ids=new Map(),doms=new Map(),deletions=0;
    const sig=C=>{let s=0n;for(let i=0;i<L.length;i++)if(!(B(i)&(F|P))&&(C&L[i])===C)s|=B(i);return s;};
    const getId=s=>{if(!ids.has(s)){ids.set(s,sigs.length);sigs.push(s);}return ids.get(s);};
    for(const D of subsets(n,h-1)){
      deletions++;let cs=comps(n,edges,D).filter(c=>(root===null||c&root)&&[...bits(P)].every(i=>c&L[i]));
      let raw=[...new Set(cs.map(sig))];
      let d=raw.filter(s=>!raw.some(t=>t!==s&&(s&t)===t)).map(getId).sort((a,b)=>a-b);
      doms.set(d.join(","),d);
    }
    return {L,P,F,sigs,doms:[...doms.values()],ids,sig,deletions};
  }
  function coreSearch(ds,b,K=new Set()){
    let bad=ds.find(d=>d.filter(x=>!K.has(x)).length>=3);
    if(!bad)return [...K];if(!b)return null;
    for(const x of bad.filter(x=>!K.has(x)).slice(0,3)){let q=coreSearch(ds,b-1,new Set([...K,x]));if(q!==null)return q;}return null;
  }
  function sat2(n,clauses){
    let a=Array.from({length:n},()=>[]),rev=Array.from({length:n},()=>[]);
    for(const [x,y] of clauses){a[x^1].push(y);rev[y].push(x^1);a[y^1].push(x);rev[x].push(y^1);}
    let seen=new Set(),ord=[];
    function dfs(x){if(seen.has(x))return;seen.add(x);for(const y of a[x])dfs(y);ord.push(x);}
    for(let i=0;i<n;i++)dfs(i);
    let cc=Array(n).fill(-1),k=0;
    function label(x){if(cc[x]>=0)return;cc[x]=k;for(const y of rev[x])label(y);}
    for(const x of ord.reverse())if(cc[x]<0){label(x);k++;}
    for(let i=0;i<n;i+=2)if(cc[i]===cc[i+1])return false;return true;
  }
  function solve(M,K){
    if(M.impossible)return false;
    const {L,P,sigs,doms}=M, all=new Set(K);
    for(let m=0;m<2**K.length;m++){
      let on=new Set(K.filter((x,i)=>(m>>i)&1)),clauses=[...bits(P)].map(i=>[i,i]),ok=true;
      for(const x of on)for(const l of bits(sigs[x]))clauses.push([l,l]);
      for(const d of doms){
        if(d.some(x=>on.has(x)))continue;let e=d.filter(x=>!all.has(x));
        if(e.length===0){ok=false;break;}if(e.length>2)throw Error("bad core");
        if(e.length===1){for(const l of bits(sigs[e[0]]))clauses.push([l,l]);}
        else for(const l of bits(sigs[e[0]]))for(const j of bits(sigs[e[1]]))clauses.push([l,j]);
      }
      if(ok&&sat2(L.length,clauses))return true;
    }return false;
  }
  function brute(M){
    if(M.impossible)return false;let free=[];
    for(let i=0;i<M.L.length;i+=2)if(!(M.P&(B(i)|B(i+1))))free.push(i);
    if(free.length>15)return null;
    for(let j=0;j<2**free.length;j++){let p=M.P;free.forEach((i,k)=>{p|=B(i+((j>>k)&1));});if(M.doms.every(d=>d.some(x=>(M.sigs[x]&p)===M.sigs[x])))return true;}
    return false;
  }
  let seed=710154,rand=n=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)%n;};
  let checked=0,yes=0,skip=0,maxCore=0;
  for(let trial=0;trial<800;trial++){
    let n=3+rand(5),edges=[];for(let i=1;i<n;i++)edges.push([i,rand(i),1+rand(3)]);
    for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(rand(5)===0)edges.push([i,j,1+rand(3)]);
    let h=2+rand(Math.min(4,n)-1),r=1+rand(h),R=trial%3===0?BigInt(1+rand(2**n-1)):null;
    let M=model(n,edges,h,r,R),ans=brute(M);if(ans===null){skip++;continue;}
    if(M.impossible){if(ans)throw Error("forced contradiction");checked++;continue;}
    let K=null;for(let b=0;b<=5&&K===null;b++)K=coreSearch(M.doms,b);
    if(K===null){skip++;continue;}
    maxCore=Math.max(maxCore,K.length);if(solve(M,K)!==ans)throw Error("solver disagreement");checked++;yes+=Number(ans);
  }
  let synthetic={checked:0,yes:0,positiveCore:0,maxCore:0};
  for(let trial=0;trial<300;trial++){
    const n=4+rand(5);let sigs=[],ids=new Map();
    for(let j=0;j<10;j++){let s=0n;for(let i=0;i<n;i++)if(rand(3)!==0)s|=B(2*i+rand(2));if(!ids.has(s)){ids.set(s,sigs.length);sigs.push(s);}}
    let doms=[];for(let j=0;j<6+rand(5);j++){let d=[...new Set(Array.from({length:1+rand(6)},()=>rand(sigs.length)))];doms.push(d.filter(x=>!d.some(y=>x!==y&&(sigs[x]&sigs[y])===sigs[y])));}
    let M={L:Array(2*n),P:0n,sigs,doms},K=null;
    for(let b=0;b<=sigs.length&&K===null;b++)K=coreSearch(doms,b);
    const ans=brute(M);if(solve(M,K)!==ans)throw Error("synthetic disagreement");
    synthetic.checked++;synthetic.yes+=Number(ans);synthetic.positiveCore+=Number(K.length>0);synthetic.maxCore=Math.max(synthetic.maxCore,K.length);
  }
  let planted=[];
  for(const n of [5,7,9,13,17,21]){
    let edges=[];for(let i=0;i<n;i++){edges.push([2*i,2*i+1,3],[2*i+1,2*((i+1)%n),1]);}
    for(let t=0;t<2;t++){let a=2*n+3*t;edges.push([0,a,1],[a,a+1,1],[a+1,a+2,1],[a+2,0,1]);}
    let M=model(2*n+6,edges,3,3,null,true);
    let petals=[0,1].map(t=>{let a=2*n+3*t;return B(a)|B(a+1)|B(a+2);});
    let K=petals.map(c=>M.ids.get(M.sig(c)));
    if(K.some(x=>x===undefined)||K[0]===K[1])throw Error("missing fixed signatures");
    if(M.doms.some(d=>d.filter(x=>!K.includes(x)).length>2))throw Error("planted core");
    let e=M.doms.filter(d=>d.length>=3).length,max=Math.max(...M.doms.map(d=>d.length));
    if(e<n-3||max!==4||coreSearch(M.doms,1)!==null)throw Error("planted separation");
    for(const D of subsets(2*n+6,2)){if(!comps(2*n+6,edges,D).some(C=>{let b=0;for(let i=0;i<n;i++)if(C&(B(2*i)|B(2*i+1)))b++;return b>n/2;}))throw Error("ring witness");}
    if(n<=9&&!solve(M,K))throw Error("planted solver");
    planted.push({n,cheap:M.L.length/2-1,e,max,core:2,deletions:M.deletions});
  }
  return {checked,yes,skip,maxCore,synthetic,planted};
}
console.log(JSON.stringify(run()));
