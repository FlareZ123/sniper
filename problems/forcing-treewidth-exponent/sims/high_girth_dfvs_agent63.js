// Agent 63: literal high-girth DFVS compiler diagnostic; run with Node.js >=18.
function highGirthDiagnostic(emit) {
  function check(x,msg){if(!x)throw Error(msg);}
  function topo(n,arcs,removed){
    const d=Array(n).fill(0),out=Array.from({length:n},()=>[]);
    for(const [u,v] of arcs)if(!removed.has(u)&&!removed.has(v)){d[v]++;out[u].push(v);}
    const a=[];for(let i=0;i<n;i++)if(!removed.has(i)&&!d[i])a.push(i);
    for(let i=0;i<a.length;i++)for(const v of out[a[i]])if(!--d[v])a.push(v);
    return a.length===n-removed.size?a:null;
  }
  function subsets(n){return Array.from({length:2**n},(_,s)=>new Set(Array.from({length:n},(_,i)=>i).filter(i=>s&(1<<i))));}
  function build(n,arcs,g) {
    const din=Array(n).fill(0),dout=Array(n).fill(0);
    for(const [u,v] of arcs){check(u!==v,"loop");din[v]++;dout[u]++;}
    const delta=Math.max(1,...din,...dout),Delta=2*delta;
    const B=Array.from({length:g-1},(_,i)=>Delta**i).reduce((a,b)=>a+b,0),K=3*B+1;
    const h=Math.ceil(g/2),p=1+(K-1)*h,q=K*h,M=2*(p+q),N=n*M;
    const A=Array.from({length:N},()=>new Set());
    const r=(v,i)=>v*M+2*(i-1),l=(v,i)=>r(v,i)+1;
    const t=(v,j)=>v*M+2*p+2*(j-1),s=(v,j)=>t(v,j)+1;
    function add(x,y){check(x!==y&&!A[x].has(y),"duplicate edge");A[x].add(y);A[y].add(x);}
    function del(x,y){check(A[x].delete(y)&&A[y].delete(x),"missing edge");}
    function ball(x,skip=-1){
      const seen=new Set([x]);let front=[x];
      for(let d=0;d<g-2;d++){
        const next=[];for(const u of front)for(const v of A[u]){
          if((u===x&&v===skip)||(v===x&&u===skip))continue;
          if(!seen.has(v)){seen.add(v);next.push(v);}
        }front=next;if(!front.length)break;
      }return seen;
    }
    let switches=0;
    const portsR=v=>Array.from({length:K},(_,j)=>r(v,1+j*h));
    const portsL=v=>Array.from({length:K},(_,j)=>s(v,(j+1)*h));
    for(const [a,b] of arcs)for(let twice=0;twice<2;twice++){
      const U=portsL(a),V=portsR(b),unused=new Set(V),match=new Map();
      for(const u of U){
        const bu=ball(u);let v;for(const y of unused)if(!bu.has(y)){v=y;break;}
        if(v!==undefined){add(u,v);match.set(u,v);unused.delete(v);continue;}
        v=unused.values().next().value;const bv=ball(v);let chosen;
        for(const [x,y] of match)if(!bu.has(x)&&!bu.has(y)&&!bv.has(x)&&!bv.has(y)){chosen=[x,y];break;}
        check(chosen,"switch existence");const [x,y]=chosen;del(x,y);add(u,y);add(x,v);match.set(u,y);match.set(x,v);unused.delete(v);switches++;
      }check(!unused.size,"perfect external matching");
    }
    let ext=0;for(let x=0;x<N;x++)for(const y of A[x])if(x<y){check(!ball(x,y).has(y),"external girth");ext++;}
    for(let v=0;v<n;v++)for(let i=v*M;i<(v+1)*M-1;i++)add(i,i+1);
    for(let i=0;i<N;i++){check(A[i].size<=2*delta+2,"degree bound");check(A[i].has(i^1),"matching");for(const j of A[i])check((i%2)!==(j%2),"bipartition");}
    return {n,arcs,g,K,p,q,M,N,A,r,l,t,s,switches,ext};
  }
  function schedule(H,X,td){
    const {n,arcs,p,q,N,A,r,l,t,s}=H,order=topo(n,arcs,X);
    check(order!==null,"non-FVS");const blue=new Uint8Array(N);
    for(const v of X){blue[r(v,p)]=1;if(!td)blue[l(v,p)]=1;}
    let moves=0;
    function force(u,v){
      check(!blue[v]&&A[u].has(v),"target");
      let w=0;for(const x of A[u])if(!blue[x])w++;
      check(w===1&&(!td||!blue[u]),"neighbor force legality");blue[v]=1;moves++;
    }
    function isolate(u){check(!blue[u]&&[...A[u]].every(v=>blue[v]),"isolate legality");blue[u]=1;moves++;}
    function receive(v){for(let i=p-1;i>=1;i--){force(l(v,i),r(v,i));if(td)isolate(l(v,i));}}
    function send(v){for(let j=q;j>=1;j--){force(s(v,j),t(v,j));if(td)isolate(s(v,j));}}
    for(const v of X)receive(v);
    for(const v of [...order].reverse()){send(v);force(l(v,p),r(v,p));if(td)isolate(l(v,p));receive(v);}
    for(const v of X){send(v);if(td)isolate(l(v,p));}
    if(!td){
      function sendL(v){for(let j=1;j<=q;j++)force(t(v,j),s(v,j));}
      function recvL(v,k){for(let i=1;i<=k;i++)force(r(v,i),l(v,i));}
      for(const v of X)sendL(v);
      for(const v of order){recvL(v,p);sendL(v);}
      for(const v of X)recvL(v,p-1);
    }
    check(blue.every(x=>x),"complete");check(moves===N-X.size*(td?1:2),"move count");return moves;
  }
  function fort(H,W){
    const {N,M,A}=H;
    for(let i=0;i<N;i++){let d=0;for(const j of A[i])if(W.has(Math.floor(j/M)))d++;
      check(W.has(Math.floor(i/M))?d>=2:d!==1,"fort and shore forts");}
  }
  function connectedAfter(H,deleted){
    const {N,A}=H;let root=deleted===0?1:0;const reached=new Set([root]),queue=[root];
    for(let i=0;i<queue.length;i++)for(const v of A[queue[i]])if(v!==deleted&&!reached.has(v)){reached.add(v);queue.push(v);}
    return reached.size===N-(deleted>=0?1:0);
  }
  function splitDigraph(n,arcs) {
    const a=[],centers=[],owners=[],inp=Array.from({length:n},()=>[]),out=Array.from({length:n},()=>[]);
    function node(v){owners.push(v);return owners.length-1;}
    for(let i=0;i<arcs.length;i++){out[arcs[i][0]].push(i);inp[arcs[i][1]].push(i);}
    const L=[],R=[];
    function tree(v,ids,isIn){
      if(!ids.length)return null;
      if(ids.length===1){const x=node(v);(isIn?R:L)[ids[0]]=x;return x;}
      const mid=Math.floor(ids.length/2),x=node(v),y=tree(v,ids.slice(0,mid),isIn),z=tree(v,ids.slice(mid),isIn);
      a.push(isIn?[y,x]:[x,y],isIn?[z,x]:[x,z]);return x;
    }
    for(let v=0;v<n;v++){
      const c=node(v),i=tree(v,inp[v],true),o=tree(v,out[v],false);centers.push(c);
      if(i!==null)a.push([i,c]);if(o!==null)a.push([c,o]);
    }
    for(let i=0;i<arcs.length;i++)a.push([L[i],R[i]]);
    return {n:owners.length,arcs:a,centers,owners};
  }
  let graphs=0,schedules=0,moves=0,forts=0,switches=0,edges=0,deletionChecks=0,largest=0;
  function inspect(n,arcs,g,full=true) {
    const H=build(n,arcs,g);graphs++;switches+=H.switches;edges+=H.ext;largest=Math.max(largest,H.N);
    if(full){
      for(const X of subsets(n))if(topo(n,arcs,X)!==null){moves+=schedule(H,X,true)+schedule(H,X,false);schedules+=2;}
      for(const W of subsets(n))if(W.size&&[...W].every(v=>arcs.some(([a,b])=>b===v&&W.has(a))&&arcs.some(([a,b])=>a===v&&W.has(b)))){fort(H,W);forts++;}
    }return H;
  }
  const pairs=[];for(let a=0;a<3;a++)for(let b=0;b<3;b++)if(a!==b)pairs.push([a,b]);
  for(let m=0;m<64;m++)inspect(3,pairs.filter((_,i)=>m&(1<<i)),3);
  for(const g of [4,5,6]){const H=inspect(2,[[0,1],[1,0]],g);for(const v of [0,H.p*2-1,H.M-1,H.M,H.N-1]){check(connectedAfter(H,v),"2-connection");deletionChecks++;}}
  const core=[[0,1],[1,0],[1,2],[2,1],[2,0],[0,2],[0,3],[3,0]];
  const T=splitDigraph(4,core);
  const H=inspect(T.n,T.arcs,4,false);
  for(const X of subsets(4))if(topo(4,core,X)!==null){const Y=new Set([...X].map(v=>T.centers[v]));moves+=schedule(H,Y,true)+schedule(H,Y,false);schedules+=2;}
  for(const [u,v] of core){const W=new Set(T.owners.map((a,i)=>[u,v].includes(a)?i:-1).filter(i=>i>=0));
    // Entire two gadgets contain extra branches, so select actual lifted cycle.
    const C=new Set();let start=T.centers[u],path=[start],seen=new Set(path),found=false;
    function dfs(x){for(const [a,b] of T.arcs)if(a===x&&W.has(b)){if(b===start&&path.length>1){found=true;return true;}if(!seen.has(b)){seen.add(b);path.push(b);if(dfs(b))return true;path.pop();seen.delete(b);}}return false;}
    check(dfs(start)&&found,"lifted cycle");for(const x of path)C.add(x);fort(H,C);forts++;
  }
  for(const v of [0,H.M-1,2*H.M+1,H.N-1]){check(connectedAfter(H,v),"split 2-connection");deletionChecks++;}
  // Exact minimum test for a 2-cycle at g=3 with all possible single seeds:
  const small=build(2,[[0,1],[1,0]],3);
  function closure(seeds,D){const b=new Uint8Array(small.N);for(const v of seeds)b[v]=1;let change=true;while(change){change=false;for(let u=0;u<small.N;u++){const w=[...small.A[u]].filter(v=>!b[v]);if(w.length===1){b[w[0]]=1;change=true;}else if(D&&!b[u]&&!w.length){b[u]=1;change=true;}}}return b.every(x=>x);}
  check(!closure([],true)&&!closure([],false),"empty set");for(let v=0;v<small.N;v++)check(!closure([v],false),"skew single seed");check(closure([small.r(0,small.p)],true),"ZTD exact 1");check(closure([small.r(0,small.p),small.l(0,small.p)],false),"ZT exact 2");
  emit({status:"PASS",graphs,schedules,moves,forts,switches,externalEdges:edges,deletionChecks,largest,exactSkewSingleSeeds:small.N});
}
highGirthDiagnostic(console.log);
