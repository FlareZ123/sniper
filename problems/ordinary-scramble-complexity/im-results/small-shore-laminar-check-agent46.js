// Exact finite checks for the small-shore/laminar-bond theorem.
// Run with Node.js >= 18: node small-shore-laminar-check-agent46.js
// Standard JavaScript only. This does not implement MSO model checking.
"use strict";
function run() {
  const count = {}, hist = {};
  const inc = (key,n=1) => count[key]=(count[key]||0)+n;
  const pc = x => {let n=0; for(x>>>=0;x;x&=x-1)n++;return n;};
  const bitIndex = x => 31-Math.clz32(x);
  const assert = (x,m) => {if(!x)throw Error(m||"assertion failed");};
  const connected = (s,a) => {
    if(!s)return false; let seen=s&-s,todo=seen;
    while(todo){const b=todo&-todo;todo^=b;const q=a[bitIndex(b)]&s&~seen;seen|=q;todo|=q;}
    return seen===s;
  };
  const cross = (a,b,f) => !!(a&b)&&!!(a&~b)&&!!(b&~a)&&!!(f&~(a|b));
  const del = (shores,f) => {
    const es=[];for(let i=0;i<shores.length;i++)for(let j=0;j<i;j++)
      if(cross(shores[i],shores[j],f))es.push([i,j]);
    const memo=new Map();
    function vc(active){
      if(memo.has(active))return memo.get(active);
      const e=es.find(([i,j])=>(active&(1<<i))&&(active&(1<<j)));
      if(!e)return 0;
      const [u,v]=e;
      const a=(1<<u)|vc(active&~(1<<u)),b=(1<<v)|vc(active&~(1<<v));
      const out=pc(a)<=pc(b)?a:b;memo.set(active,out);return out;
    }
    const cut=vc(2**shores.length-1);
    return {lam:shores.filter((_,i)=>!(cut&(1<<i))),r:pc(cut)};
  };
  const hComponents=(n,k,f,a)=>{
    const out=[];
    for(let h=0;h<=f;h++)if(pc(h)===k-1){
      let rest=f^h;const cs=[];
      while(rest){let seen=rest&-rest,todo=seen;
        while(todo){const b=todo&-todo;todo^=b;const q=a[bitIndex(b)]&rest&~seen;seen|=q;todo|=q;}
        cs.push(seen);rest^=seen;
      }out.push(cs);
    }return out;
  };
  const orientation=(n,k,f,cs,shores,base=()=>true)=>{
    if(k<=1)return true;if(k>n)return false;
    const opts=shores.map(s=>[s,f^s].filter(x=>pc(x)>=k));
    if(opts.some(o=>o.length===0))return false;
    function rec(i,allowed){
      if(i===opts.length)return cs.every(row=>row.some(c=>base(c)&&allowed.every(s=>c&s)));
      return opts[i].some(s=>rec(i+1,allowed.concat([s])));
    }return rec(0,[]);
  };
  const clique=(n,k,f,eggs,shores)=>{
    if(k<=1)return true;if(k>n)return false;
    const hs=[];for(let h=0;h<=f;h++)if(pc(h)===k-1)hs.push(h);
    const covers=eggs.map(e=>hs.reduce((m,h,i)=>m|(!(h&e)?1<<i:0),0));
    const goal=2**hs.length-1,adj=eggs.map(()=>0n);
    const ei=b=>b.toString(2).length-1,epc=b=>{let c=0;while(b){b&=b-1n;c++;}return c;};
    for(let i=0;i<eggs.length;i++)for(let j=0;j<i;j++){
      const e=eggs[i],b=eggs[j];
      if((e&b)||!shores.some(s=>((e&s)===e&&!(b&s))||((b&s)===b&&!(e&s)))){
        adj[i]|=1n<<BigInt(j);adj[j]|=1n<<BigInt(i);
      }
    }
    function search(p,x,c){
      if(c===goal)return true;
      let optimistic=c,bits=p;
      while(bits){const b=bits&-bits;bits^=b;optimistic|=covers[ei(b)];}
      if(optimistic!==goal||!p)return false;
      const union=p|x;let pivot=-1,best=-1;
      for(let i=0;i<eggs.length;i++)if(union&(1n<<BigInt(i))){
        const score=epc(p&adj[i]);if(score>best){best=score;pivot=i;}
      }
      let choices=p&~adj[pivot];
      while(choices){const b=choices&-choices;choices^=b;const v=ei(b);
        if(search(p&adj[v],x&adj[v],c|covers[v]))return true;
        p^=b;x|=b;
      }return false;
    }return search((1n<<BigInt(eggs.length))-1n,0n,0);
  };
  const layout=(n,f,lam)=>{
    const nodes=lam.concat([f]),parent=new Map(),home=[];
    for(const s of lam)parent.set(s,nodes.filter(t=>t!==s&&(s&t)===s).sort((a,b)=>pc(a)-pc(b))[0]);
    for(let v=0;v<n;v++)home[v]=nodes.filter(s=>s&(1<<v)).sort((a,b)=>pc(a)-pc(b))[0];
    const local=nodes.map(t=>{
      const branches=lam.filter(s=>parent.get(s)===t).map(s=>({mask:s,link:s}));
      if(parent.has(t))branches.push({mask:f^t,link:t});
      const all=branches.reduce((m,b)=>m|b.mask,0),bag=f^all;
      return {t,branches,bag};
    });
    return {nodes,parent,home,local};
  };
  const wireCheck=(n,edges,f,lam,L)=>{
    const routed=new Map(),target=new Set(),slots=new Set();
    const key=(a,b)=>a<b?a+"|"+b:b+"|"+a;
    const add=(a,b)=>{if(!routed.has(a))routed.set(a,new Set());if(!routed.has(b))routed.set(b,new Set());routed.get(a).add(b);routed.get(b).add(a);};
    for(let v=0;v<n;v++){const a="v"+v,b="t"+L.home[v];add(a,b);target.add(key(a,b));}
    for(const [s,t] of L.parent)for(const u of [s,t]){add("t"+u,"p"+s);target.add(key("t"+u,"p"+s));}
    for(const [u,v]of edges)target.add(key("v"+u,"v"+v));
    for(const {t,branches}of L.local){
      const image=(v,ei)=>{
        if(L.home[v]===t)return "v"+v;
        const b=branches.find(b=>b.mask&(1<<v)),s="s"+b.link+":"+ei;slots.add(s);return s;
      };
      edges.forEach(([u,v],ei)=>{
        const bu=branches.findIndex(b=>b.mask&(1<<u)),bv=branches.findIndex(b=>b.mask&(1<<v));
        if(bu>=0&&bu===bv)return;add(image(u,ei),image(v,ei));
      });
    }
    for(const s of slots){const ns=[...routed.get(s)];assert(ns.length===2,"wire degree");
      const [u,v]=ns;routed.delete(s);routed.get(u).delete(s);routed.get(v).delete(s);add(u,v);}
    const got=new Set();for(const [u,vs]of routed)for(const v of vs)got.add(key(u,v));
    assert(got.size===target.size&&[...got].every(x=>target.has(x)),"wire minor");
    assert(lam.length<=Math.max(0,2*n-3),"laminar count");inc("routed_slots",slots.size);
  };
  let rngState=461130;
  const rand=()=>{rngState^=rngState<<13;rngState^=rngState>>>17;rngState^=rngState<<5;return (rngState>>>0)/4294967296;};
  const graphs=[];
  for(let n=1;n<=5;n++){
    const possible=[];for(let u=0;u<n;u++)for(let v=0;v<u;v++)possible.push([u,v]);
    for(let em=0;em<2**possible.length;em++){
      const edges=possible.filter((_,i)=>em&(1<<i)),a=Array(n).fill(0);
      for(const [u,v]of edges){a[u]|=1<<v;a[v]|=1<<u;}
      if(connected(2**n-1,a))graphs.push({n,edges});
    }
  }
  const labeled=graphs.length;
  for(let i=0;i<150;i++){
    const n=3+Math.floor(rand()*4),edges=[];
    for(let v=1;v<n;v++)edges.push([v,Math.floor(rand()*v)]);
    for(let u=0;u<n;u++)for(let v=0;v<u;v++)if(rand()<.4){
      const m=1+Math.floor(rand()*3);for(let z=0;z<m;z++)edges.push([u,v]);
    }graphs.push({n,edges});
  }
  for(const w of [1,2]){const edges=[];for(let v=0;v<6;v++)for(let z=0;z<w;z++)edges.push([v,(v+1)%6]);graphs.push({n:6,edges});}
  for(const {n,edges}of graphs){
    const f=2**n-1,a=Array(n).fill(0);
    for(const [u,v]of edges){a[u]|=1<<v;a[v]|=1<<u;}
    const eggs=[];for(let s=1;s<=f;s++)if(connected(s,a))eggs.push(s);
    const capacity=s=>edges.filter(([u,v])=>!!(s&(1<<u))!==!!(s&(1<<v))).length;
    const bonds=eggs.filter(s=>!(s&1)&&connected(f^s,a)).map(s=>({s,c:capacity(s)}));
    for(let k=1;k<=n+1;k++){
      const shores=bonds.filter(b=>b.c<k).map(b=>b.s),cs=hComponents(n,k,f,a);
      const exact=clique(n,k,f,eggs,shores),ori=orientation(n,k,f,cs,shores);
      assert(exact===ori,"clique/orientation");inc("threshold_cases");inc(exact?"yes_cases":"no_cases");
      if(new Set(bonds.filter(b=>b.c<k).map(b=>b.c)).size>1)inc("mixed_capacity_cases");
      for(let small=0;small<=3;small++){
        const large=shores.filter(s=>Math.min(pc(s),n-pc(s))>small);
        const {lam,r}=del(large,f),L=layout(n,f,lam),rest=shores.filter(s=>!lam.includes(s));
        for(let i=0;i<lam.length;i++)for(let j=0;j<i;j++)assert(!cross(lam[i],lam[j],f),"compatibility");
        let sinkAnswer=k<=1;
        if(k>n)sinkAnswer=false;
        else if(k>1)for(const {bag,branches}of L.local){
          const base=c=>!!(c&bag)||branches.filter(b=>b.mask&c).length>=2;
          if(orientation(n,k,f,cs,rest,base)){sinkAnswer=true;break;}
        }
        assert(sinkAnswer===exact,"sink orientation");
        if(rest.length===0){
          let elementary=false;
          for(const {bag,branches}of L.local){
            const crossEdges=edges.filter(([u,v])=>!(bag&(1<<u))&&!(bag&(1<<v))&&
              branches.findIndex(b=>b.mask&(1<<u))!==branches.findIndex(b=>b.mask&(1<<v)));
            let tau=n;for(let h=0;h<=f;h++)if(crossEdges.every(([u,v])=>h&((1<<u)|(1<<v))))tau=Math.min(tau,pc(h));
            if(pc(bag)+tau>=k)elementary=true;
          }
          assert(elementary===exact,"vertex cover sink");inc("elementary_vertex_cover_checks");
        }
        wireCheck(n,edges,f,lam,L);inc("parameter_cases");if(r)inc("nonlaminar_large_cases");
        hist[small+","+r]=(hist[small+","+r]||0)+1;
        if(small){
          const D=small+k-2;let b=0;for(let j=0;j<=2*(small-1);j++)b+=Math.max(1,D)**j;
          const ss=eggs.filter(s=>pc(s)<=small&&connected(f^s,a)&&capacity(s)<k);
          for(let v=0;v<n;v++){assert(ss.filter(s=>s&(1<<v)).length<=b,"congestion");
            if(ss.some(s=>s&(1<<v)))assert(pc(a[v])<=D,"degree");}
        }
      }
    }
  }
  return {status:"PASS",seed:461130,rng:"xorshift32",labeled_connected_simple_orders_1_to_5:labeled,
    random_weighted_graphs_orders_3_to_6:150,extra_weighted_six_cycles:2,...count,r_s_histogram:hist,
    scope:"Exact independent clique/hitting versus cut orientations; all sink-local encodings; elementary vertex-cover corollary; wire contraction; small-shore congestion. Not the MSO algorithm."};
}
console.log(JSON.stringify(run(),null,2));
