// Exact small-instance tests; brute-force mincuts used only for the diagnostics.
function diagnostics(){
  let seed=20261202;
  const rand=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n};
  const pop=x=>{let k=0;while(x){x&=x-1;k++}return k};
  function conn(s,g){if(!s)return false;let reached=s&-s,old=0;while(reached!==old){old=reached;for(const [u,v,w] of g)if(w>0&&(reached&(1<<u|1<<v)))reached|=s&(1<<u|1<<v)}return reached===s}
  const cap=(s,g)=>g.reduce((a,[u,v,w])=>a+(((s>>u^s>>v)&1)?w:0),0);
  function shores(n,g,A,z){let a=[];for(let s=1;s<(1<<n);s++)if((s&A)===A&&!(s&z)&&conn(s,g))a.push([s,cap(s,g)]);return a}
  function important(rows,b){return rows.filter(([s,c])=>c<=b&&!rows.some(([t,d])=>t!==s&&(s&t)===s&&d<=c)).map(([s])=>s)}
  function enumI(n,g,A,z,b){let rows=shores(n,g,A,z),l=Math.min(...rows.map(x=>x[1]));if(l>b)return [];let R=rows.filter(x=>x[1]===l).reduce((a,x)=>a|x[0],0);if(l===0)return [R];
    let i=g.findIndex(([u,v,w])=>w>0&&((R>>u^R>>v)&1));if(i<0)throw Error("no edge");let [u,v,w]=g[i];if(!(R>>u&1))[u,v]=[v,u];let H=g.map(e=>e.slice());H[i][2]--;
    return [...(z>>v&1?[]:enumI(n,g,R|1<<v,z,b)),...enumI(n,H,A,z,b-1)]}
  const greedy=(S,rows)=>{for(let v=0;v<32;v++){let b=1<<v;if(S&b&&rows.every(T=>T&(S^b)))S^=b}return S}
  function components(s,g){let out=[];while(s){let c=s&-s,old=0;while(c!==old){old=c;for(const [u,v,w] of g)if(w&&(c&(1<<u|1<<v)))c|=s&(1<<u|1<<v)}out.push(c);s^=c}return out}
  const counts={graphs:0,importantCases:0,importantShores:0,orientationCases:0,yesCases:0,supports:0,canonicalRootChecks:0,ringCases:0};
  for(let trial=0;trial<300;trial++){
    let n=3+rand(5),all=(1<<n)-1,g=[];
    for(let i=1;i<n;i++)g.push([i,rand(i),1+rand(3)]);
    for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(rand(5)===0)g.push([i,j,1+rand(2)]);
    counts.graphs++;
    for(let test=0;test<4;test++){let x=rand(n),z=rand(n-1);if(z>=x)z++;let b=rand(7),A=1<<x,zz=1<<z;
      let rows=shores(n,g,A,zz),I=important(rows,b),out=enumI(n,g,A,zz,b);
      if(I.length>4**b||!I.every(S=>out.includes(S))||out.length>4**b)throw Error("important bound or coverage");
      counts.importantCases++;counts.importantShores+=I.length}
    for(let r=1;r<=Math.min(4,n);r++){
      let h=r;let cheap=[];for(let s=1;s<all;s+=2)if(cap(s,g)<r)cheap.push(s);
      let choices=[];for(let D=0;D<=all;D++)if(pop(D)===h-1){
        let cs=components(all^D,g).map(C=>{let p=0n,q=0n;cheap.forEach((s,i)=>{if((C&s)===C)p|=1n<<BigInt(i);if(!(C&s))q|=1n<<BigInt(i)});return [C,p,q]});choices.push(cs)}
      choices.sort((a,b)=>a.length-b.length);
      function dfs(i,p,q,pick){if(i===choices.length)return pick;for(let [C,a,b] of choices[i])if(!(p&b)&&!(q&a)){let out=dfs(i+1,p|a,q|b,[...pick,C]);if(out)return out}return null}
      let pick=dfs(0,0n,0n,[]);counts.orientationCases++;
      let R=1<<rand(n);R|=1<<rand(n);
      for(let D=0;D<=all;D++)if(pop(D)===h-1)for(let C of components(all^D,g))if(C&R){
        let connected=[];for(let s=1;s<=all;s++)if((s&R)&&(s&C)&&cap(s,g)<r&&conn(s,g))connected.push(s);
        let T=0;for(let v=0;v<n;v++)if(R>>v&1){let family=connected.filter(s=>s>>v&1);let a=C>>v&1?1<<v:greedy(C,family);if(pop(a)>r*4**r)throw Error("rooted bound");T|=a}
        if(!connected.every(s=>s&T)||(T&C)!==T||(T&R)!==(C&R))throw Error("canonical support");
        counts.canonicalRootChecks++}
      if(!pick)continue;counts.yesCases++;
      let A=[all];for(let s of cheap){let left=pick.some(E=>(E&s)===E),right=pick.some(E=>!(E&s));if(left===right)throw Error("orientation not unique");A.push(left?s:all^s)}
      let M=A.filter(s=>!A.some(t=>s!==t&&(s&t)===t));
      if(!M.every(s=>conn(s,g)&&M.every(t=>s&t)))throw Error("minimal allowed");
      let T=pick.map(E=>greedy(E,M));counts.supports+=T.length;
      if(T.some(s=>!s||pop(s)>1+(r-1)*r*4**r||!M.every(t=>s&t)))throw Error("support bound");
      for(let s of cheap)if(T.some(t=>(t&s)===t)&&T.some(t=>!(t&s)))throw Error("incompatible");
      for(let D=0;D<=all;D++)if(pop(D)===h-1&&!components(all^D,g).some(C=>T.some(t=>(C&t)===t)))throw Error("hitting loss");
    }
  }
  for(let m=1;m<=20;m++){let n=2*m+1;for(let t=1;t<=3;t++){for(let i=0;i<n;i++){let long=new Set(Array.from({length:m+1},(_,j)=>(i+j)%n));let allowed=[];for(let j=0;j<n;j++)if(long.has(j)&&long.has((j+m)%n))allowed.push(j);if(allowed.length!==1||allowed[0]!==i)throw Error("ring unique")};counts.ringCases++}}
  return counts
}
console.log(JSON.stringify(diagnostics(),null,2));
