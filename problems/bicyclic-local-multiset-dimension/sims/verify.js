// Exhaustive small graph checks and parametric core checks. Run: node verify.js
function verifyBicyclic(){
  function graph(n,edges){
    const adj=Array.from({length:n},()=>[]);
    for(const [u,v] of edges){adj[u].push(v);adj[v].push(u);}
    return {n,edges,adj};
  }
  function distances(g,s){
    const d=Array(g.n).fill(-1),q=[s];d[s]=0;
    for(let i=0;i<q.length;i++)for(const v of g.adj[q[i]])if(d[v]<0){d[v]=d[q[i]]+1;q.push(v);}
    return d;
  }
  function formula(g){
    let d=distances(g,0);if(d.includes(-1))return null;
    if(g.edges.every(([u,v])=>(d[u]+d[v])%2))return 1;
    const alive=Array(g.n).fill(true),deg=g.adj.map(a=>a.length),q=[];
    for(let i=0;i<g.n;i++)if(deg[i]<2)q.push(i);
    for(let i=0;i<q.length;i++){let u=q[i];alive[u]=false;for(let v of g.adj[u])if(alive[v]&&--deg[v]===1)q.push(v);}
    let br=Array.from({length:g.n},(_,i)=>i).filter(i=>alive[i]&&deg[i]>2);
    if(br.length===1){if(deg[br[0]]!==4)throw Error("bad core");return 2;}
    if(br.length!==2||br.some(i=>deg[i]!==3))throw Error("bad core");
    const seen=new Set(),paths=[];
    const key=(a,b)=>Math.min(a,b)*g.n+Math.max(a,b);
    for(let u of br)for(let v of g.adj[u])if(alive[v]&&!seen.has(key(u,v))){
      let seq=[u,v];seen.add(key(u,v));
      while(!br.includes(v)){
        let w=g.adj[v].find(w=>alive[w]&&w!==u);
        if(w===undefined)throw Error("walk dead end");
        seen.add(key(v,w));seq.push(w);u=v;v=w;
      }
      paths.push(seq);
      u=seq[0];
    }
    if(paths.length!==3)throw Error("bad paths "+JSON.stringify(paths));
    let loops=paths.filter(p=>p[0]===p[p.length-1]);
    if(!loops.length){
      let [a,b,c]=paths.map(p=>p.length-1).sort((a,b)=>a-b);
      return alive.every(Boolean)&&((a===b&&(a+c)%2===1)||(b===c&&b===a+1))?3:2;
    }
    if(loops.length!==2)throw Error("bad loops");
    let joining=paths.find(p=>p[0]!==p[p.length-1]);
    return loops.every(p=>p.length===4&&p.slice(1,-1).every(u=>g.adj[u].length===2))&&(joining.length-1)%2===1?3:2;
  }
  function exact(g){
    const d=Array.from({length:g.n},(_,s)=>distances(g,s));
    if(d[0].includes(-1))return null;
    for(let p=0;p<g.n;p++)if(g.edges.every(([u,v])=>d[p][u]!==d[p][v]))return 1;
    for(let p=0;p<g.n;p++)for(let q=p+1;q<g.n;q++)
      if(g.edges.every(([u,v])=>!((d[p][u]===d[p][v]&&d[q][u]===d[q][v])||(d[p][u]===d[q][v]&&d[q][u]===d[p][v]))))return 2;
    for(let p=0;p<g.n;p++)for(let q=p+1;q<g.n;q++)for(let r=q+1;r<g.n;r++){
      let m=Array.from({length:g.n},(_,v)=>[d[p][v],d[q][v],d[r][v]].sort((a,b)=>a-b).join(","));
      if(g.edges.every(([u,v])=>m[u]!==m[v]))return 3;
    }
    return 4;
  }
  let counts={labeled:0,theta:0,figureEight:0,barbell:0,attached:0},dims=[0,0,0,0];
  function check(g,kind){
    let f=formula(g);if(f===null)return;
    let e=exact(g);if(f!==e)throw Error(JSON.stringify({g,f,e,kind}));
    counts[kind]++;dims[f]++;
  }
  for(let n=4;n<=7;n++){
    let all=[];for(let u=0;u<n;u++)for(let v=u+1;v<n;v++)all.push([u,v]);
    let selected=[];
    function enumerate(i,k){
      if(!k){check(graph(n,selected.slice()),"labeled");return;}
      if(all.length-i<k)return;
      selected.push(all[i]);enumerate(i+1,k-1);selected.pop();enumerate(i+1,k);
    }
    enumerate(0,n+1);
  }
  function theta(a,b,c){
    let n=2,edges=[];
    for(let l of [a,b,c]){let u=0;for(let i=1;i<l;i++){edges.push([u,n]);u=n++;}edges.push([u,1]);}
    return graph(n,edges);
  }
  function twoCycles(m,n,h){
    let N=1,edges=[];
    function cycle(root,l){let u=root;for(let i=1;i<l;i++){edges.push([u,N]);u=N++;}edges.push([u,root]);}
    cycle(0,m);let r=0;
    for(let i=0;i<h;i++){edges.push([r,N]);r=N++;}
    cycle(r,n);return graph(N,edges);
  }
  function attachment(g,r){return graph(g.n+1,g.edges.concat([[r,g.n]]));}
  for(let a=1;a<=12;a++)for(let b=Math.max(a,2);b<=12;b++)for(let c=b;c<=12;c++){
    let g=theta(a,b,c);check(g,"theta");
    if(formula(g)===3)for(let r=0;r<g.n;r++)check(attachment(g,r),"attached");
  }
  for(let m=3;m<=12;m++)for(let n=m;n<=12;n++){
    check(twoCycles(m,n,0),"figureEight");
    for(let h=1;h<=12;h++){
      let g=twoCycles(m,n,h);check(g,"barbell");
      if(formula(g)===3)for(let r=0;r<g.n;r++)check(attachment(g,r),"attached");
    }
  }
  return {counts,dims};
}
console.log(JSON.stringify(verifyBicyclic(),null,2));
