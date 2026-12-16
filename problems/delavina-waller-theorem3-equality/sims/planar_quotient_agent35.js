// Agent35: planar simple-quotient reduction and independent finite diagnostics (Node.js).
function planarQuotientDiagnostic(){
  const cell=(i,j,k)=>i*k+j,coord=(v,k)=>[Math.floor(v/k),v%k],red=(v,k)=>v===k*k||((Math.floor(v/k)+v%k)%2===0);
  function trees(k){
    let z=k*k,R=k*k+1,faces=[];
    for(let i=0;i<k-1;i++)for(let j=0;j<k-1;j++)faces.push([cell(i,j,k),cell(i,j+1,k),cell(i+1,j+1,k),cell(i+1,j,k)]);
    let interior=faces.length,bound=[];
    for(let j=0;j<k;j++)bound.push(cell(0,j,k));for(let i=1;i<k;i++)bound.push(cell(i,k-1,k));for(let j=k-2;j>=0;j--)bound.push(cell(k-1,j,k));for(let i=k-2;i>0;i--)bound.push(cell(i,0,k));
    for(let i=0;i<bound.length;i++)if(red(bound[i],k))faces.push([z,bound[(i+bound.length-1)%bound.length],bound[i],bound[(i+1)%bound.length]]);
    const uf=()=>{let p=Array.from({length:R},(_,i)=>i),f=i=>p[i]===i?i:(p[i]=f(p[i]));return {f,join:(a,b)=>{a=f(a);b=f(b);if(a===b)return false;p[a]=b;return true}}};
    let d=uf(),rt=[],bt=[],used=new Set();
    for(let f=0;f<interior;f++){let pair=faces[f].filter(v=>red(v,k));if(d.join(...pair)){rt.push(pair);used.add(f)}}
    let pair=faces[interior].filter(v=>red(v,k));if(!d.join(...pair))throw Error("dummy");rt.push(pair);used.add(interior);
    for(let f=0;f<faces.length;f++)if(!used.has(f))bt.push(faces[f].filter(v=>!red(v,k)));
    for(let [list,color] of [[rt,true],[bt,false]]){let u=uf(),v=Array.from({length:R},(_,i)=>i).filter(i=>red(i,k)===color);if(list.length!==v.length-1||list.some(pair=>!u.join(...pair))||v.some(x=>u.f(x)!==u.f(v[0])))throw Error("not tree "+k);}
    let adj=Array.from({length:R+1},()=>new Set()),add=(a,b)=>{adj[a].add(b);adj[b].add(a)};
    for(let i=0;i<k;i++)for(let j=0;j<k;j++){if(i+1<k)add(cell(i,j,k),cell(i+1,j,k));if(j+1<k)add(cell(i,j,k),cell(i,j+1,k))}
    for(let [a,b] of rt.concat(bt))add(a,b);add(R,0);add(R,1);
    let deg=Math.max(...adj.map(x=>x.size));if(deg>8||adj[z].size!==1)throw Error("degree "+k);
    for(let i=0;i<k*k;i++)for(let j of adj[i])if(j<k*k&&Math.abs(coord(i,k)[0]-coord(j,k)[0])>2)throw Error("pathwidth edge");
    return {rt,bt,deg};
  }
  function each(arr,fn,i=0,p=[]){if(i===arr.length){fn(p);return}for(let x of arr[i]){p.push(x);each(arr,fn,i+1,p);p.pop()}}
  const edgeKey=(i,x,j,y)=>i<j?[i,x,j,y].join(","):[j,y,i,x].join(",");
  function domainsFor(d,edges){
    let k=d.length,ds=[];
    for(let i=0;i<k;i++)for(let j=0;j<k;j++){let v=[];for(let x=0;x<d[i];x++)for(let y=0;y<d[j];y++)if(i===j?x===y:edges.has(edgeKey(i,x,j,y)))v.push([x,y]);ds.push(v)}ds.push([[0,0]]);return ds;
  }
  function clique(d,edges){let yes=false;each(d.map(n=>Array.from({length:n},(_,i)=>i)),v=>{if(v.every((x,i)=>v.slice(i+1).every((y,j)=>edges.has(edgeKey(i,x,i+j+1,y)))))yes=true});return yes}
  function tiling(d,ds){let k=d.length,yes=false;function visit(i,p){if(yes)return;if(i===k*k){yes=true;return}for(let x of ds[i]){if(i%k&&p[i-1][0]!==x[0])continue;if(i>=k&&p[i-k][1]!==x[1])continue;p.push(x);visit(i+1,p);p.pop()}}visit(0,[]);return yes}
  function bruteGap(d,ds,t){
    let k=d.length,R=k*k+1,sizes=ds.map(v=>v.length).concat(2);if(sizes.some(n=>n===0))return 0;
    let types=[],add=(i,x,j,y)=>types.push([[i,[x]],[j,[y]]]);
    for(let i=0;i<R;i++)for(let x=0;x<sizes[i];x++)for(let y=0;y<x;y++)types.push([[i,[x,y]]]);
    for(let [i,j] of t.rt.concat(t.bt))for(let x=0;x<sizes[i];x++)for(let y=0;y<sizes[j];y++)add(i,x,j,y);
    for(let [i,c] of [[0,0],[1,1]])for(let x=0;x<sizes[i];x++)add(i,x,R,c);
    for(let i=0;i<k;i++)for(let j=0;j<k;j++){
      let a=cell(i,j,k);
      for(let [b,l] of [[j+1<k?a+1:-1,0],[i+1<k?a+k:-1,1]])if(b>=0)for(let x=0;x<sizes[a];x++)for(let y=0;y<sizes[b];y++)if(ds[a][x][l]!==ds[b][y][l])add(a,x,b,y);
    }
    const states=n=>{let s=[];for(let r=-1;r<n;r++)for(let b=-1;b<n;b++)if(r<0||b<0||r!==b)s.push([r,b]);return s};
    let best=-Infinity,seen=0;
    each(sizes.map(states),v=>{seen++;let score=v.reduce((z,[a,b])=>z+(a>=0)+(b>=0)-1,0);if(score<=best)return;for(let type of types){let c=0;for(let [i,ns] of type)c|=(ns.includes(v[i][0])?1:0)|(ns.includes(v[i][1])?2:0);if(c===3){score--;if(score<=best)return}}best=Math.max(best,score)});
    return best;
  }
  let maxDegree=0;for(let k=2;k<=64;k++)maxDegree=Math.max(maxDegree,trees(k).deg);
  let tilingChecks=0,scoreChecks=0,seed=7919;
  for(let d of [[1,1],[1,2],[2,2],[1,1,2],[2,2,2]]){
    let k=d.length,pot=[];for(let i=0;i<k;i++)for(let j=i+1;j<k;j++)for(let x=0;x<d[i];x++)for(let y=0;y<d[j];y++)pot.push(edgeKey(i,x,j,y));
    let n=pot.length<=8?2**pot.length:64;
    for(let t=0;t<n;t++){
      seed=(Math.imul(seed,1664525)+1013904223)>>>0;let bits=pot.length<=8?t:seed%(2**pot.length),edges=new Set(pot.filter((_,i)=>bits&(1<<i)));
      let ds=domainsFor(d,edges),want=clique(d,edges),have=tiling(d,ds);if(want!==have)throw Error("tiling mismatch");tilingChecks++;
      if(k===2&&ds.every(x=>x.length)&&!(d[0]===2&&d[1]===2&&t%3!==0)){let b=bruteGap(d,ds,trees(k));if(b!==Number(want))throw Error("gap mismatch "+JSON.stringify({d,t,b,want}));scoreChecks++}
    }
  }
  return {grid_sizes:63,maximum_simple_quotient_degree:maxDegree,tiling_checks:tilingChecks,full_colored_score_checks:scoreChecks,status:"PASS"};
}
console.log(JSON.stringify(planarQuotientDiagnostic(),null,2));
