"use strict";
// Exact finite diagnostic; not the proof of the infinite-family theorem.
function run() {
  const assert = (x,m) => {if(!x)throw Error(m)};
  function pattern(n,edges,vc=Array(n).fill(0),oriented=true,parent=[]){
    let a=Array.from({length:n},()=>Array(n).fill(0));
    for(let [u,v,c] of edges){a[u][v]=c;if(!oriented)a[v][u]=c}
    return {n,a,vc,oriented,parent};
  }
  function embeddings(F,H,injective,cb){
    const map=Array(F.n).fill(-1),used=Array(H.n).fill(false);
    function rec(i){
      if(i===F.n){cb(map);return}
      for(let v=0;v<H.n;v++){
        if(F.vc[i]!==H.vc[v]||(injective&&used[v]))continue;
        let ok=true;for(let j=0;j<i;j++){
          if((F.a[i][j]&&F.a[i][j]!==H.a[v][map[j]])||
             (F.a[j][i]&&F.a[j][i]!==H.a[map[j]][v])){ok=false;break}
        }
        if(ok){map[i]=v;if(injective)used[v]=true;rec(i+1);if(injective)used[v]=false}
      }
    }
    rec(0);
  }
  function certificate(F){
    let noninjective=0,all=0;
    embeddings(F,F,false,f=>{
      all++;if(new Set(f).size===F.n)return;noninjective++;
      let blocked=false;
      for(let x=0;x<F.n;x++)for(let y=0;y<F.n;y++){
        let j=f[y];
        if(j<3||f[x]!==F.parent[j]||!(F.a[x][y]||F.a[y][x]))continue;
        for(let z=y+1;z<F.n;z++)if(f[z]===j&&(F.a[x][z]||F.a[z][x]))blocked=true;
      }
      assert(blocked,"unblocked fold: "+JSON.stringify(f));
    });
    return {all,noninjective};
  }
  function tree(parent,reverse=false,ec=[]) {
    let E=[];for(let v=1;v<parent.length;v++)
      E.push(reverse?[v,parent[v],ec[v]||1]:[parent[v],v,ec[v]||1]);
    return pattern(parent.length,E,undefined,true,parent);
  }
  let trees=0,endo=0,folds=0,noncores=0;
  function record(F){let s=certificate(F);trees++;endo+=s.all;folds+=s.noninjective;if(s.noninjective)noncores++}
  for(let n=3;n<=7;n++){
    let p=[-1,0,1];
    function gen(j){if(j===n){for(let rev of [false,true])record(tree(p.slice(),rev));return}
      for(let i=2;i<j;i++){p[j]=i;gen(j+1)}
    }
    gen(3);
  }
  // Two same-type root branches are distinct protected classes; seed branch has unique edge type.
  const colored=tree([-1,0,1,0,0],false,[0,1,1,2,2]);
  const coloredReverse=tree([-1,0,1,0,0],true,[0,1,1,2,2]);
  const broom=tree([-1,0,1,2,2]);
  const coreAttachment=pattern(5,[[0,1,1],[1,2,1],[2,0,1],[2,3,1],[2,4,1]],[0,0,0,1,1],false,[-1,-1,-1,2,2]);
  // Uniformly colored out-tree: uniquely shortest root branch is 0->1->2;
  // the other root branch has height two and cannot map into the seed branch.
  const shortest=tree([-1,0,1,0,3,4]);
  for(let F of [colored,coloredReverse,broom,coreAttachment,shortest])record(F);
  // Construct independently from seed adjacency, then compare actual injective
  // embeddings divided by automorphisms with the recursively propagated counts.
  function hostCheck(F,m){
    const L=i=>i<3?1:5**(i-2);
    const cls=Array.from({length:F.n},(_,i)=>Array.from({length:m/L(i)},()=>-1));
    let N=0;for(let C of cls)for(let t=0;t<C.length;t++)C[t]=N++;
    const H={n:N,vc:Array(N),a:Array.from({length:N},()=>new Uint8Array(N))};
    const counts=Array(N).fill(0);
    for(let i=0;i<F.n;i++)for(let u of cls[i])H.vc[u]=F.vc[i];
    function edge(i,j,u,v){H.a[u][v]=F.a[i][j];H.a[v][u]=F.a[j][i]}
    const h=(m+1)/2;
    for(let i=1;i<=m;i++)for(let j=1;j<=m;j++){
      if(j<=i)edge(0,1,cls[0][j-1],cls[1][i-1]);
      if(i!==j&&!(i===m-2&&j===h)&&!(i===m&&j===h+2))edge(1,2,cls[1][i-1],cls[2][j-1]);
      edge(0,2,cls[0][i-1],cls[2][j-1]);
    }
    let T=0;
    for(let i=1;i<=m;i++)for(let j=1;j<=i;j++)for(let l=1;l<=m;l++)
      if(i!==l&&!(i===m-2&&l===h)&&!(i===m&&l===h+2)){
        T++;counts[cls[0][j-1]]++;counts[cls[1][i-1]]++;counts[cls[2][l-1]]++;
      }
    for(let j=3;j<F.n;j++){
      const p=F.parent[j],c=cls[j],sorted=cls[p].slice().sort((a,b)=>counts[a]-counts[b]);
      for(let k=0;k<sorted.length;k++){let v=c[k%c.length];edge(p,j,sorted[k],v);counts[v]+=counts[sorted[k]]}
      for(let i=0;i<j;i++)if(i!==p)for(let u of cls[i])for(let v of c)edge(i,j,u,v);
    }
    assert(counts.every(x=>x>0)&&new Set(counts).size===N,"bad propagated counts");
    let aut=0;embeddings(F,F,true,()=>aut++);
    let emb=0,actual=Array(N).fill(0);
    embeddings(F,H,true,f=>{emb++;for(let v of f)actual[v]++});
    assert(emb===T*aut&&actual.every((v,i)=>v===aut*counts[i]),"literal count mismatch");
    return {m,N,transversals:T,automorphisms:aut,embeddings:emb};
  }
  const hosts=[];
  for(let [name,F] of [["out-broom",broom],["root-branch-color",colored],["in-root-branch-color",coloredReverse],["triangle-attachment",coreAttachment]])
    hosts.push({name,...hostCheck(F,25)});
  return {trees,endomorphisms:endo,noninjective:folds,noncores,hosts};
}
console.log(JSON.stringify(run(), null, 2));
