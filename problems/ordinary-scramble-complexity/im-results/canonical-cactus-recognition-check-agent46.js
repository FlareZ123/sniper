// Canonical cheap-cactus recognition versus all connected partitions.
// Node.js >=18, standard JavaScript only; seed and corpus are explicit.
"use strict";
function run(){
  const stats={};const inc=(x,n=1)=>stats[x]=(stats[x]||0)+n;
  const assert=(x,m)=>{if(!x)throw Error(m||"assert");};
  const pc=x=>{let n=0;for(x>>>=0;x;x&=x-1)n++;return n;};
  const conn=(s,a)=>{if(!s)return false;let seen=s&-s,todo=seen;
    while(todo){const b=todo&-todo;todo^=b;const q=a[31-Math.clz32(b)]&s&~seen;seen|=q;todo|=q;}return seen===s;};
  const partitions=n=>{
    const out=[],labels=Array(n).fill(0);
    function rec(i,max){
      if(i===n){const blocks=Array(max+1).fill(0);for(let v=0;v<n;v++)blocks[labels[v]]|=1<<v;out.push(blocks);return;}
      for(let x=0;x<=max+1;x++){labels[i]=x;rec(i+1,Math.max(max,x));}
    }if(n===1)return[[1]];rec(1,0);return out;
  };
  const allP=Array.from({length:6},(_,n)=>n?partitions(n):[]);
  const quotient=(n,edges,blocks)=>{
    const q=blocks.length,owner=Array(n),adj=Array(q).fill(0),w=Array.from({length:q},()=>Array(q).fill(0));
    for(let i=0;i<q;i++)for(let v=0;v<n;v++)if(blocks[i]&(1<<v))owner[v]=i;
    for(const [u,v]of edges){const a=owner[u],b=owner[v];if(a!==b){w[a][b]++;w[b][a]++;adj[a]|=1<<b;adj[b]|=1<<a;}}
    const cycles=[],edgeCycles=new Map();
    for(let root=0;root<q;root++){
      function dfs(path,mask){
        const v=path[path.length-1];
        for(let z=0;z<q;z++)if(adj[v]&(1<<z)){
          if(z===root&&path.length>=3&&path[1]<v){cycles.push(path.slice());}
          else if(z>root&&!(mask&(1<<z)))dfs(path.concat([z]),mask|(1<<z));
        }
      }dfs([root],1<<root);
    }
    const key=(a,b)=>a<b?a+","+b:b+","+a;
    for(const cy of cycles)for(let i=0;i<cy.length;i++){
      const e=key(cy[i],cy[(i+1)%cy.length]);edgeCycles.set(e,(edgeCycles.get(e)||0)+1);
    }
    const cactus=[...edgeCycles.values()].every(x=>x<=1),full=2**q-1;
    let maxBond=0;
    for(let s=1;s<full;s++)if(!(s&1)&&conn(s,adj)&&conn(full^s,adj)){
      let cut=0;for(let i=0;i<q;i++)for(let j=0;j<i;j++)if(!!(s&(1<<i))!==!!(s&(1<<j)))cut+=w[i][j];
      maxBond=Math.max(maxBond,cut);
    }
    if(cactus){
      let formula=0;
      for(let i=0;i<q;i++)for(let j=0;j<i;j++)if(w[i][j]&&!edgeCycles.has(key(i,j)))formula=Math.max(formula,w[i][j]);
      for(const cy of cycles){const ws=cy.map((v,i)=>w[v][cy[(i+1)%cy.length]]).sort((a,b)=>b-a);formula=Math.max(formula,ws[0]+ws[1]);}
      assert(formula===maxBond,"cactus bond-capacity formula");inc("cactus_capacity_checks");
    }
    return {cactus,maxBond};
  };
  let rng=461132;const rand=()=>{rng^=rng<<13;rng^=rng>>>17;rng^=rng<<5;return(rng>>>0)/4294967296;};
  const graphs=[];
  for(let n=1;n<=5;n++){
    const possible=[];for(let u=0;u<n;u++)for(let v=0;v<u;v++)possible.push([u,v]);
    for(let em=0;em<2**possible.length;em++){
      const edges=possible.filter((_,i)=>em&(1<<i)),adj=Array(n).fill(0);
      for(const[u,v]of edges){adj[u]|=1<<v;adj[v]|=1<<u;}
      if(conn(2**n-1,adj))graphs.push({n,edges,adj});
    }
  }
  const labeled=graphs.length;
  for(let rep=0;rep<100;rep++){
    const n=3+Math.floor(rand()*3),edges=[],adj=Array(n).fill(0);
    for(let v=1;v<n;v++)edges.push([v,Math.floor(rand()*v)]);
    for(let u=0;u<n;u++)for(let v=0;v<u;v++)if(rand()<.4){
      const m=1+Math.floor(rand()*3);for(let z=0;z<m;z++)edges.push([u,v]);
    }
    for(const[u,v]of edges){adj[u]|=1<<v;adj[v]|=1<<u;}graphs.push({n,edges,adj});
  }
  for(const{n,edges,adj}of graphs){
    const full=2**n-1,bonds=[];
    for(let S=1;S<full;S++)if(!(S&1)&&conn(S,adj)&&conn(full^S,adj))
      bonds.push({S,small:Math.min(pc(S),n-pc(S)),cap:edges.filter(([u,v])=>!!(S&(1<<u))!==!!(S&(1<<v))).length});
    const ps=allP[n].filter(blocks=>blocks.every(B=>conn(B,adj))).map(blocks=>({blocks,...quotient(n,edges,blocks)}));
    inc("connected_partitions",ps.length);
    for(let k=2;k<=n+1;k++){
      const cheap=bonds.filter(b=>b.cap<k);
      const candidates=ps.map(P=>({...P,requiredS:cheap.filter(({S})=>P.blocks.some(B=>(B&S)&&(B&(full^S)))).reduce((m,b)=>Math.max(m,b.small),0)}));
      let firstPass=null,previous=false;
      for(let s=0;s<=Math.floor(n/2);s++){
        const large=cheap.filter(b=>b.small>s),F=Array(n).fill(0);
        for(const[u,v]of edges)if(!large.some(({S})=>!!(S&(1<<u))!==!!(S&(1<<v)))){F[u]|=1<<v;F[v]|=1<<u;}
        const blocks=[];let remaining=full;
        while(remaining){let reached=remaining&-remaining,todo=reached;
          while(todo){const b=todo&-todo;todo^=b;const q=F[31-Math.clz32(b)]&remaining&~reached;reached|=q;todo|=q;}
          blocks.push(reached);remaining^=reached;
        }
        assert(blocks.every(B=>conn(B,adj)),"canonical connectedness");
        assert(large.every(({S})=>blocks.every(B=>!(B&S)||!(B&(full^S)))),"canonical condition2");
        const Q=quotient(n,edges,blocks),canonical=Q.cactus&&Q.maxBond<k;
        const valid=candidates.filter(P=>P.cactus&&P.maxBond<k&&P.requiredS<=s);
        assert(canonical===(valid.length>0),"canonical/exhaustive recognition");
        for(const P of valid){
          assert(P.blocks.every(B=>blocks.some(C=>(B&C)===B)),"coarsest property");
          inc("valid_partition_coarsenings");
        }
        assert(!previous||canonical,"parameter monotonicity");
        if(canonical&&firstPass===null)firstPass=s;previous=canonical;
        inc("parameter_cases");inc(canonical?"accepted_cases":"rejected_cases");
        if(!Q.cactus)inc("noncactus_canonical_failures");else if(Q.maxBond>=k)inc("noncheap_canonical_failures");
      }
      assert(firstPass!==null,"finite sigma");inc("sigma_values_checked");
    }
  }
  return {status:"PASS",seed:461132,rng:"xorshift32",labeled_connected_simple_orders_1_to_5:labeled,
    random_weighted_orders_3_to_5:100,...stats,
    scope:"Canonical recognition versus every connected partition; coarsest property, cactus capacity formula, parameter monotonicity. Exact finite check, not an MSO implementation."};
}
console.log(JSON.stringify(run(),null,2));
