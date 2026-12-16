"use strict";
// Finite monoid separator theorem: exact deterministic diagnostics.
function diagnostics() {
  let seed=934567;
  function rng(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
  function check(x,msg){if(!x)throw Error(msg)}
  function transformations(n){
    const a=Array.from({length:n**n},(_,k)=>Array.from({length:n},(_,i)=>Math.floor(k/n**i)%n));
    let idx=new Map(a.map((f,i)=>[f.join(","),i]));
    return {name:"T"+n,tab:a.map(f=>a.map(g=>idx.get(f.map(j=>g[j]).join(",")))),one:idx.get(Array.from({length:n},(_,i)=>i).join(","))};
  }
  function generated(name,a,generators,one){
    let el=[one],seen=new Set(el);
    for(let i=0;i<el.length;i++)for(let g of generators){let x=a[el[i]][g];if(!seen.has(x)){seen.add(x);el.push(x)}}
    const ix=new Map(el.map((x,i)=>[x,i]));
    return {name,tab:el.map(x=>el.map(y=>ix.get(a[x][y]))),one:0};
  }
  const monoids=[transformations(2),transformations(3),
    {name:"nilpotent3",tab:[[0,1,2],[1,2,2],[2,2,2]],one:0},
    {name:"leftZero+1",tab:[[0,1,2],[1,1,1],[2,2,2]],one:0},
    {name:"rightZero+1",tab:[[0,1,2],[1,1,2],[2,1,2]],one:0}];
  const t4=transformations(4);
  for(let k=0;k<8;k++)monoids.push(generated("randomT4_"+k,t4.tab,[rng(256),rng(256),rng(256)],t4.one));
  let stats={monoids:0,tableElements:0,outerInversePairs:0,reciprocityPairs:0,words:0,idempotentNodes:0,pairTests:0,sameChild:0,adjacentChild:0,farChild:0,maxTests:0,signedTests:0,cfpTests:0,maxDepth:0};
  for(let {name,tab,one} of monoids){
    let N=tab.length, times=(...xs)=>xs.reduce((a,b)=>tab[a][b],one),eid=Array.from({length:N},(_,x)=>x).filter(e=>times(e,e)===e);
    stats.monoids++;stats.tableElements+=N;
    // Two data labels; reflexive directed graph of reciprocity and sandwich relations.
    let id=(x,s,t)=>4*x+2*s+t;
    let R=Array.from({length:4*N},(_,i)=>new Set([i]));
    let E=R.map(s=>new Set(s));let G=R.map(s=>new Set(s));
    for(let m=0;m<N;m++)for(let n=0;n<N;n++)if(times(n,m,n)===n){
      const f=times(m,n,m);stats.outerInversePairs++;
      check(times(f,n,f)===f && times(n,f,n)===n,name+" sandwich");
      if(f===m)stats.reciprocityPairs++;
      for(let s=0;s<2;s++)for(let t=0;t<2;t++){
        const a=id(m,s,t),b=id(f,s,t),c=id(n,t,s);
        E[a].add(b);G[a].add(b);G[b].add(a);
        R[b].add(c);R[c].add(b);E[b].add(c);E[c].add(b);G[b].add(c);G[c].add(b);
      }
    }
    const base=Array.from({length:4*N},()=>rng(20));
    function weights(graph){return graph.map((_,i)=>{let a=[i],seen=new Set(a),best=base[i];for(let j=0;j<a.length;j++)for(let v of graph[a[j]])if(!seen.has(v)){seen.add(v);a.push(v);best=Math.max(best,base[v])}return best;})}
    let wr=weights(R),we=weights(E),wg=weights(G);
    // Word letters -1,-2 are data, others denote an element of M.
    for(let trial=0;trial<260;trial++){
      let len=trial<8?trial:8+rng(41);
      let w=Array.from({length:len},()=>rng(5)<3?-1-rng(2):rng(N));
      // Guarantee some idempotent stretches with data and separators.
      if(trial%3===0 && len>=6){
        let e=eid[rng(eid.length)];for(let k=0;k<len;k++)w[k]=(k%3===1)?e:-1-rng(2);
      }
      let prod=(l,r)=>times(...w.slice(l,r).map(a=>a<0?one:a));
      function tree(l,r,depth){
        stats.maxDepth=Math.max(stats.maxDepth,depth);
        if(r-l<=1)return {l,r,kids:[],kind:"leaf"};
        let partition=null,ep=null;
        if(trial%7!==0 || depth%2===0)for(let e of eid){
          // maximum number of consecutive nonempty e-product factors
          let dp=Array(r-l+1).fill(null);dp[0]=[];
          for(let j=1;j<=r-l;j++)for(let i=0;i<j;i++)
            if(dp[i]!==null&&prod(l+i,l+j)===e&&(!dp[j]||dp[i].length+1>dp[j].length))dp[j]=[...dp[i],l+j];
          if(dp[r-l]&&dp[r-l].length>=3&&(!partition||dp[r-l].length>partition.length)){partition=dp[r-l];ep=e}
        }
        if(partition){let p=l,kids=partition.map(q=>{let ch=tree(p,q,depth+1);p=q;return ch});stats.idempotentNodes++;return {l,r,kids,kind:"idem",e:ep};}
        let mid=l+1+rng(r-l-1);return {l,r,kids:[tree(l,mid,depth+1),tree(mid,r,depth+1)],kind:"binary"};
      }
      const root=tree(0,len,0);
      for(let i=0;i<len;i++)if(w[i]<0)for(let j=i+1;j<len;j++)if(w[j]<0){
        let s=-w[i]-1,t=-w[j]-1,m=prod(i+1,j),best=-Infinity,signed=0,cfp=0,stopped=false,seenLca=false;
        function visit(node){
          if(node.kind==="leaf")return;
          let ki=node.kids.findIndex(c=>c.l<=i&&i<c.r),kj=node.kids.findIndex(c=>c.l<=j&&j<c.r);
          let ci=node.kids[ki],cj=node.kids[kj];
          let pi=prod(i+1,ci.r),qi=prod(ci.l,i),pj=prod(j+1,cj.r),qj=prod(cj.l,j);
          if(node.kind==="idem"){
            let e=node.e,g=times(pi,e,qj),n=times(pj,e,qi);
            check(times(qi,pi)===e && times(qj,pj)===e,"child product");
            check(times(g,n,g)===g && times(n,g,n)===n,"baseline inverse");
            check(times(n,m,n)===n && times(m,n,m)===g,`baseline sandwich ${name}`);
            check(wr[id(g,s,t)]===wr[id(n,t,s)],"baseline reciprocal");
            check(we[id(g,s,t)]<=we[id(m,s,t)],"envelope");
            check(wg[id(g,s,t)]===wg[id(m,s,t)],"equality");
            best=Math.max(best,we[id(g,s,t)]);
            if(!stopped){cfp+=wg[id(g,s,t)];stopped=true;}
            if(ki===kj)stats.sameChild++;
            else if(kj===ki+1){
              stats.adjacentChild++;check(times(pi,qj)===m,"adjacent exact");
              best=Math.max(best,we[id(m,s,t)]);signed+=wr[id(g,s,t)]+wr[id(m,s,t)]-wr[id(g,s,t)];seenLca=true;
            }else{
              stats.farChild++;check(g===m,"nonadjacent exact");signed+=wr[id(g,s,t)];seenLca=true;
            }
          } else if(ki!==kj){
            check(times(pi,qj)===m,"binary exact");best=Math.max(best,we[id(m,s,t)]);signed+=wr[id(m,s,t)];if(!stopped){cfp+=wg[id(m,s,t)];stopped=true;}seenLca=true;
          }
          if(ki===kj)visit(ci);
        }
        visit(root);check(seenLca,"LCA");stats.pairTests++;
        check(best===we[id(m,s,t)],"threshold max");stats.maxTests++;
        check(signed===wr[id(m,s,t)],"signed telescoping");stats.signedTests++;
        check(cfp===wg[id(m,s,t)],"CFP stop");stats.cfpTests++;
      }
      stats.words++;
    }
  }
  return stats;
}
console.log(JSON.stringify(diagnostics(),null,2));
