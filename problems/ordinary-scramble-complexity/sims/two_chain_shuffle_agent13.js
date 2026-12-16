// Agent13: finite regression for the two-chain shuffle theorem, no dependencies.
"use strict";
function run() {
  let partialCases=0, monotoneCases=0, shuffles=0, stateChecks=0, layerChecks=0,
      graphCases=0, frontierChecks=0, bondChecks=0, witnessCases=0, witnessYes=0;
  function ok(x,msg) {if(!x) throw Error(msg);}
  function perms(u,v,fn,p=0,q=0,s=[]) {
    if(p===u&&q===v) return fn(s);
    if(p<u) {s.push(["x",p+1]);perms(u,v,fn,p+1,q,s);s.pop();}
    if(q<v) {s.push(["y",v-q]);perms(u,v,fn,p,q+1,s);s.pop();}
  }
  function matrix(u,v,s) {
    const px=[],py=[];
    s.forEach(([z,i],t)=>(z==="x"?px:py)[i]=t);
    return Array.from({length:u*v},(_,k)=>+(py[k%v+1]<px[Math.floor(k/v)+1]));
  }
  function encode(u,v,a) {
    const s=[];let q=v;
    for(let i=0;i<u;i++) {
      let j=0;while(j<v&&!a[i*v+j]) j++;
      while(q>j) s.push(["y",q--]);
      s.push(["x",i+1]);
    }
    while(q>0)s.push(["y",q--]);return s;
  }
  function below(k,l,v) {return Math.floor(k/v)<=Math.floor(l/v)&&k%v<=l%v;}
  for(let u=1;u<=4;u++)for(let v=1;v<=4;v++){
    const seen=new Set(),words=[];
    perms(u,v,s=>{const a=matrix(u,v,s); const key=a.join("");
      ok(!seen.has(key),"two shuffles encode same product");
      seen.add(key);words.push(s.map(x=>x[0]).join(""));shuffles++;
      ok(matrix(u,v,encode(u,v,a)).join("")===key,"threshold round trip");
      for(let k=0;k<a.length;k++)for(let l=0;l<a.length;l++)
        ok(!below(k,l,v)||a[k]<=a[l],"nonmonotone shuffle");
    });
    if(u*v<=12)for(let mask=0;mask<2**(u*v);mask++){
      const a=Array.from({length:u*v},(_,k)=>(mask>>k)&1);
      const mono=a.every((x,k)=>a.every((y,l)=>!below(k,l,v)||x<=y));
      ok(mono===seen.has(a.join("")),"full product mismatch");monotoneCases++;
    }
    // A toy finite automaton: hash mod 11 of the word with X=1,Y=2,
    // combined with number of changes in adjacent letters mod 5.
    function step([z,c,last],s) {return [(3*z+(s==="x"?1:2))%11,(c+(last!==""&&last!==s?1:0))%5,s];}
    const dp=Array.from({length:u+1},()=>Array.from({length:v+1},()=>new Map()));
    dp[0][0].set("0,0,",[0,0,""]);
    for(let i=0;i<=u;i++)for(let j=0;j<=v;j++)for(const st of dp[i][j].values()){
      if(i<u){const n=step(st,"x");dp[i+1][j].set(n.join(","),n);}
      if(j<v){const n=step(st,"y");dp[i][j+1].set(n.join(","),n);}
    }
    const exact=new Set(words.map(s=>[...s].reduce(step,[0,0,""]).join(",")));
    ok(exact.size===dp[u][v].size&&[...exact].every(k=>dp[u][v].has(k)),"cursor DP mismatch");stateChecks++;
  }
  // Exhaust every partial assignment (unrealized, negative, positive) on small products.
  for(let u=1;u<=3;u++)for(let v=1;v<=3;v++)for(let mask=0;mask<3**(u*v);mask++){
    let z=mask;const a=Array.from({length:u*v},()=>{const x=z%3;z=Math.floor(z/3);return x;});
    const mono=a.every((x,k)=>a.every((y,l)=>x!==2||y!==1||!below(k,l,v)));
    if(mono){
      const ext=a.map((_,k)=>+(a.some((x,l)=>x===2&&below(l,k,v))));
      const b=matrix(u,v,encode(u,v,ext));
      ok(a.every((x,k)=>x===0||x-1===b[k]),"partial-poset extension failed");
    }
    partialCases++;
  }
  // Random bounded-width path layers with explicit edge occurrence capacities.
  let seed=38135013;
  function rand(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
  for(let rep=0;rep<600;rep++){
    const n=2+rand(12),sizes=Array.from({length:n},()=>1+rand(4)),
          layer=[],edges=[];
    sizes.forEach((s,i)=>{for(let j=0;j<s;j++)layer.push(i);});
    for(let x=0;x<layer.length;x++)for(let y=x+1;y<layer.length;y++)
      if(Math.abs(layer[x]-layer[y])<=1&&rand(6)===0) edges.push([x,y,1+rand(3)]);
    const cap=[];
    for(let k=0;k<n-1;k++){
      const X=layer.map(l=>l<=k),cross=edges.filter(([x,y])=>X[x]!==X[y]),
            F=new Set(cross.map(([x,y])=>X[x]?x:y)),
            revF=new Set(cross.map(([x,y])=>X[x]?y:x)),
            c=cross.reduce((s,e)=>s+e[2],0);
      ok(F.size<=c&&revF.size<=c,"frontier larger than occurrence cut");cap.push(c);frontierChecks++;
    }
    for(const dir of [1,-1]){
      const seen=new Set(),introduced=new Set(),front=new Set();
      for(let pos=0;pos<n;pos++){
        const k=dir===1?pos:n-1-pos;
        const now=layer.flatMap((l,v)=>l===k?[v]:[]);
        for(const v of now)seen.add(v);
        edges.forEach(([x,y],i)=>{
          if(seen.has(x)&&seen.has(y)&&!introduced.has(i)){
            ok((now.includes(x)||front.has(x))&&(now.includes(y)||front.has(y)),"lost endpoint");
            introduced.add(i);
          }
        });
        front.clear();
        for(const [x,y] of edges){if(seen.has(x)!==seen.has(y))front.add(seen.has(x)?x:y);}
        layerChecks++;
      }
      ok(introduced.size===edges.length,"edge not introduced");
    }
  }
  // Explicit two-rail example: A consists of two heavy triples, each rail
  // has N interior vertices, and every internal link has weight two.
  // Enumerate all actual connected shore pairs for small N.
  function conn(n,edges,mask){
    if(!mask)return false;let reached=mask&-mask;
    for(;;){let old=reached;
      for(const [x,y] of edges)if((mask>>x&1)&&(mask>>y&1)&&((reached>>x&1)||(reached>>y&1)))reached|=(1<<x)|(1<<y);
      if(old===reached)return reached===mask;
    }
  }
  function cost(edges,S){return edges.reduce((a,[x,y,c])=>a+(((S>>x&1)!==(S>>y&1))?c:0),0);}
  function build(N){
    const n=6+2*N,e=[[0,1,5],[1,2,5],[3,4,5],[4,5,5]];
    for(let j=0;j<2;j++){const v=6+j*N;
      e.push([0,v,5],[1,v,5],[3,v+N-1,5],[4,v+N-1,5]);
      for(let i=0;i<N-1;i++)e.push([v+i,v+i+1,2]);
    }return [n,e];
  }
  for(let N=2;N<=6;N++){
    const [n,e]=build(N),all=(1<<n)-1,got=new Set(),expected=new Set();
    for(let S=1;S<all;S+=2)
      if((S&63)!==63&&cost(e,S)<5&&conn(n,e,S)&&conn(n,e,all^S)){
        ok((S&63)===7,"heavy trace not forced");got.add(S);bondChecks++;
      }
    for(let i=1;i<N;i++)for(let j=1;j<N;j++)
      expected.add(7|(((1<<i)-1)<<6)|(((1<<j)-1)<<(6+N)));
    ok(got.size===expected.size&&[...got].every(x=>expected.has(x)),"two-rail product mismatch");graphCases++;
    if(N<=4)for(const h of [5,6]){
      // Independent direction oracle: orientations of every relevant bond,
      // deletion components provide maximal connected avoiding eggs.
      // Compare arbitrary orientation search with the shuffle restriction.
      const cuts=[...got];
      const deletions=[];
      for(let H=0;H<=all;H++){let c=0;for(let x=H;x;x&=x-1)c++;if(c===h-1)deletions.push(H);}
      const domains=deletions.map(H=>{
        let left=all^H,cs=[];
        while(left){let reached=left&-left;
          for(;;){let old=reached;for(const [x,y] of e)if((left>>x&1)&&(left>>y&1)&&((reached>>x&1)||(reached>>y&1)))reached|=(1<<x)|(1<<y);if(old===reached)break;}
          if(reached&63)cs.push(reached);left^=reached;
        }return cs;
      });
      const test=allowed=>domains.every(cs=>cs.some(C=>allowed.every(S=>C&S)));
      let brute=false;for(let bits=0;bits<2**cuts.length;bits++)if(test(cuts.map((S,i)=>bits>>i&1?S:all^S))){brute=true;break;}
      let shuffle=false;perms(N-1,N-1,s=>{
        const f=matrix(N-1,N-1,s),allowed=[];
        for(let i=1;i<N;i++)for(let j=1;j<N;j++){
          const S=7|(((1<<i)-1)<<6)|(((1<<j)-1)<<(6+N));
          allowed.push(f[(i-1)*(N-1)+j-1]?S:all^S);
        }if(test(allowed))shuffle=true;
      });
      ok(brute===shuffle,"directional orientation oracle mismatch");witnessCases++;witnessYes+=+brute;
    }
  }
  return {partialCases,monotoneCases,shuffles,stateChecks,layerChecks,graphCases,frontierChecks,bondChecks,witnessCases,witnessYes};
}
console.log(JSON.stringify(run(),null,2));
