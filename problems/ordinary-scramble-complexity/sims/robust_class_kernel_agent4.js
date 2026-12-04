#!/usr/bin/env node
// Agent 4: exact finite diagnostic for robust-class virtual mask compression.
function robustKernelDiagnostic(opts={}) {
  const seed=opts.seed??404154, ncases=opts.cases??90;
  let rng=seed>>>0;
  const rand=()=>{rng^=rng<<13;rng^=rng>>>17;rng^=rng<<5;return (rng>>>0)/4294967296};
  const ri=(a,b)=>a+Math.floor(rand()*(b-a+1));
  const assert=(x,msg)=>{if(!x)throw Error(typeof msg==="string"?msg:JSON.stringify(msg))};
  const INF=1e6;
  const bit=i=>1n<<BigInt(i);
  const has=(m,i)=>(m&bit(i))!==0n;
  const union=(xs)=>xs.reduce((a,b)=>a|b,0n);
  const stats={seed,cases_requested:ncases,generated:0,promise_accepted:0,sm_rejected:0,robust_rejected:0,yes:0,no:0,full_bond_grid:0,partial_grid:0,shared_anchor:0,nonmatching:0,strict_intervals:0,strict_compressions:0,full_cuts:0,retained_cuts:0,full_patterns:0,virtual_patterns:0,strict_patterns:0,multisynthetic_patterns:0,robust_inseparable_active_pairs:0,corner_compatible_inseparable_pairs:0,down_mask_checks:0,cover_brute_checks:0,lift_checks:0,restriction_checks:0,direct_deletion_instances:0,direct_vertex_deletions:0,all_cut_direct_instances:0,planted_noncommon_peak:0,planted_full_bond_not_total:0};
  function connectedKernel(b,edges,mask) {
    if(mask===0)return false;
    let u=0;while(!(mask&(1<<u)))u++;
    let reach=1<<u, old=0;
    while(old!==reach){old=reach;for(const [a,z] of edges){if((mask&(1<<a))&&(mask&(1<<z))&&((reach&(1<<a))||(reach&(1<<z))))reach|=(1<<a)|(1<<z)}}
    return reach===mask;
  }
  function bonds(g) {
    const all=(1<<g.b)-1, out=[];
    for(let s=2;s<all;s+=2)if(connectedKernel(g.b,g.edges,s)&&connectedKernel(g.b,g.edges,all^s)){
      const split=g.edges.map(([a,b],i)=>(((s>>a)^(s>>b))&1)?i:-1).filter(i=>i>=0);
      out.push({s,split});
    }
    return out;
  }
  function gen(b,edges,W,h,r,{rootSizes=null,nested=false,matching=false,shared=true,arbitraryRoots=false,portPlan=null}={}) {
    let nv=0;
    const bags=[], paths=[], links=[];
    const makeBag=n=>{const a=Array.from({length:n},()=>nv++);bags.push(a);return bags.length-1};
    const endpointMax=Array(b).fill(1);
    for(let i=0;i<edges.length;i++){
      const [a,z]=edges[i],w=W[i];endpointMax[a]=Math.max(endpointMax[a],w[0]);endpointMax[z]=Math.max(endpointMax[z],w.at(-1))
    }
    for(let i=0;i<b;i++)makeBag(rootSizes?.[i]??(matching?Math.min(h-1,endpointMax[i]):ri(1,Math.min(3,h-1))));
    let rs=bags.slice(0,b).flat();
    if(rs.length<h){let i=0;while(rs.length<h){if(bags[i%b].length<h-1){bags[i%b].push(nv);rs.push(nv++);}i++}}
    const roots=arbitraryRoots?rs.filter((x,i)=>i<h||rand()<0.5):rs;
    const off=Array(b).fill(0);
    for(let i=0;i<edges.length;i++){
      const [a,z]=edges[i],w=W[i],p=[a];
      for(let j=1;j<w.length;j++){
        const s=matching?(nested?Math.max(w[j-1],w[j]):ri(Math.max(w[j-1],w[j]),w[j-1]+w[j])):ri(1,3);
        p.push(makeBag(s));
      }
      p.push(z);paths.push(p);
      const row=[];
      for(let j=0;j<w.length;j++){
        const L=bags[p[j]],R=bags[p[j+1]],d=w[j],e=[];
        if(matching){
          assert(L.length>=d&&R.length>=d,["insufficient matching ports",i,j,d,L.length,R.length]);
          let l=L.slice(),rr=R.slice();
          if(!nested){for(let q=l.length-1;q>0;q--){const t=ri(0,q);[l[q],l[t]]=[l[t],l[q]]}for(let q=rr.length-1;q>0;q--){const t=ri(0,q);[rr[q],rr[t]]=[rr[t],rr[q]]}}
          if(portPlan){[l,rr]=portPlan(i,j,L,R,l,rr)}
          for(let q=0;q<d;q++)e.push([l[q],rr[q]]);
        }else for(let q=0;q<d;q++)e.push([L[ri(0,L.length-1)],R[ri(0,R.length-1)]]);
        row.push(e)
      }
      links.push(row);
    }
    return {b,edges,W,h,r,bags,paths,links,roots,nv};
  }
  function cover(branch, inds, D, A, brute=false) {
    const edges=[];
    for(const i of inds)for(const [a,b] of branch[i])if(!D.has(a)&&!D.has(b))edges.push([i,a,b]);
    const forced=new Set(),adj=new Map();
    for(const [,a,b] of edges){
      if(A.has(a)&&A.has(b))return INF;
      if(A.has(a))forced.add(b);if(A.has(b))forced.add(a);
    }
    for(let [i,a,b] of edges)if(!forced.has(a)&&!forced.has(b)){
      assert(!A.has(a)&&!A.has(b),"unforced anchor");
      if(i%2)[a,b]=[b,a];if(!adj.has(a))adj.set(a,new Set());adj.get(a).add(b);
    }
    const match=new Map();
    function aug(a,seen){for(const b of adj.get(a)??[]){if(seen.has(b))continue;seen.add(b);if(!match.has(b)||aug(match.get(b),seen)){match.set(b,a);return true}}return false}
    let ans=forced.size;
    for(const a of adj.keys())ans+=+aug(a,new Set());
    if(brute){
      const U=[...new Set(edges.flatMap(([,a,b])=>[a,b]).filter(x=>!A.has(x)))];
      if(U.length<=12){let best=INF;for(let s=0;s<(1<<U.length);s++){let c=0;for(let x=s;x;x&=x-1)c++;if(c>=best)continue;const H=new Set(U.filter((_,j)=>s&(1<<j)));if(edges.every(([,a,b])=>H.has(a)||H.has(b)))best=c}assert(ans===best,["cover",ans,best]);stats.cover_brute_checks++}
    }
    return ans;
  }
  function recs(g,D,brute=false){
    const A=new Set(g.bags.slice(0,g.b).flat());
    return g.links.map(row=>({c:row.map((_,j)=>cover(row,[j],D,A,brute)),e:row.slice(1).map((_,j)=>cover(row,[j,j+1],D,A,brute))}));
  }
  function compress(g,B) {
    const R=recs(g,new Set()),mins=g.W.map(w=>Math.min(...w)),maxs=g.W.map(w=>Math.max(...w));
    const relevant=g.W.map(()=>false);
    for(const q of B)if(q.split.reduce((s,i)=>s+mins[i],0)<g.r&&q.split.reduce((s,i)=>s+maxs[i],0)>=g.r)for(const i of q.split)relevant[i]=true;
    const modules=[];
    for(let i=0;i<g.W.length;i++){
      const w=g.W[i],{c,e}=R[i],n=w.length,pi=w.map((_,u)=>u),ret=new Set([0,n-1]),rev=new Map();
      if(relevant[i])for(let a=1;a<n-1;a++)for(let b=a;b<n-1;b++){
        const cw=Math.min(...w.slice(a,b+1)),cc=Math.min(...c.slice(a,b+1));
        if(!w.slice(a,b+1).some((z,j)=>z===cw&&c[a+j]===cc))return {fail:"SM"};
      }
      function go(a,b){
        if(a>b)return;
        const mc=Math.min(...c.slice(a,b+1)),mw=Math.min(...w.slice(a,b+1));
        const hits=[];for(let j=a;j<=b;j++)if(c[j]===mc&&(!relevant[i]||w[j]===mw))hits.push(j);
        assert(hits.length>0,"minimum missing");
        const p=hits[0],q=hits.at(-1);ret.add(p);ret.add(q);
        if(p<q){
          let t=p;for(let j=p+1;j<q;j++)if(e[j]>e[t])t=j;
          const E=e[t],H=Math.max(...w.slice(p,q+1));
          rev.set(`${p},${q}`,{p,q,t,E,H});
          for(let j=p;j<=q;j++)pi[j]=j<=t?p:q;
        }
        go(a,p-1);go(q+1,b);
      }
      go(1,n-2);
      const reps=[...ret].sort((a,b)=>a-b);
      for(let u=0;u<n;u++){assert(ret.has(pi[u])&&(!u||pi[u]>=pi[u-1]),"bad monotone map");if(u>0&&u<n-1)assert(c[pi[u]]<=c[u]&&(!relevant[i]||w[pi[u]]<=w[u]),"bad local costs")}
      assert(reps.length<=2+2*(2**(2*g.r)-1),"rep bound");
      modules.push({reps,pi,rev,relevant:relevant[i]});
    }
    return {modules,mins,maxs,variable:relevant.some(Boolean)};
  }
  function cutMask(g,s,positions){
    let out=0n;
    for(let j=0;j<g.b;j++)if(s&(1<<j))out|=bit(j);
    for(let i=0;i<g.edges.length;i++){
      const [a,b]=g.edges[i],la=(s>>a)&1,lb=(s>>b)&1,p=g.paths[i],u=positions[i];
      for(let j=1;j<p.length-1;j++)if(la===lb?la:(j<=u?la:lb))out|=bit(p[j]);
    }
    return out;
  }
  function cuts(g,B,M=null){
    const Q=[];
    for(const {s,split} of B){
      let pos=Array(g.edges.length).fill(-1);
      function rec(j,cap){
        if(j===split.length){Q.push({s,pos:pos.slice(),mask:cutMask(g,s,pos),cap});return}
        const i=split[j],w=g.W[i];
        for(const u of M?M[i].reps:w.map((_,u)=>u))if(cap+w[u]<g.r){pos[i]=u;rec(j+1,cap+w[u])}
      }
      rec(0,0);
    }
    return Q;
  }
  function masks(R,M=null){
    const pos=M?M.reps:R.c.map((_,u)=>u),out=[];
    if(R.c.every(c=>c>0))out.push({p:-1,q:-1,cost:0,strict:false});
    for(const p of pos)out.push({p,q:p,cost:R.c[p],strict:false});
    for(const p of pos)for(const q of pos)if(p<q){
      const actual=q===p+1?R.e[p]:R.c[p]+R.c[q],z=M?.rev.get(`${p},${q}`);
      const cost=Math.min(actual,z?.E??INF);
      out.push({p,q,cost,strict:cost<actual,peak:z?.H});
    }
    return out;
  }
  function tagSets(g,cb){
    const R=new Set(g.roots),A=new Set(g.bags.slice(0,g.b).flat()),P=new Set(g.roots);
    for(const row of g.links)for(const e of row)for(const [a,b] of e){if(A.has(a))P.add(a);if(A.has(b))P.add(b)}
    const arr=[...P],D=new Set();
    function rec(i){if(i===arr.length){cb(new Set(D));return}rec(i+1);if(D.size<g.h-1){D.add(arr[i]);rec(i+1);D.delete(arr[i])}}
    rec(0);
  }
  function compInfo(g,D,pat){
    const parent=Array.from({length:g.b},(_,i)=>i),find=a=>parent[a]===a?a:(parent[a]=find(parent[a]));
    for(let i=0;i<pat.length;i++)if(pat[i].p<0){const[a,b]=g.edges[i];parent[find(a)]=find(b)}
    const labels=parent.map((_,i)=>find(i)),active=new Set(),R=new Set(g.roots);
    for(let i=0;i<g.b;i++)if(g.bags[i].some(v=>R.has(v)&&!D.has(v)))active.add(labels[i]);
    return {labels,active:[...active]};
  }
  function traces(g,pat,C){
    return C.active.map(J=>{
      let t=0n;
      for(let j=0;j<g.b;j++)if(C.labels[j]===J)t|=bit(j);
      for(let i=0;i<pat.length;i++){
        const [a,b]=g.edges[i],p=g.paths[i],m=pat[i];
        const left=C.labels[a]===J,right=C.labels[b]===J;
        if(m.p<0){if(left||right)for(const z of p)t|=bit(z);continue}
        if(left)for(let j=0;j<=m.p;j++)t|=bit(p[j]);
        if(right)for(let j=m.q+1;j<p.length;j++)t|=bit(p[j]);
      }
      return {J,t};
    });
  }
  function robust(g,B,pat,C){
    const rho=pat.map((m,i)=>m.p<0?g.r:m.strict?m.peak:Math.min(g.W[i][m.p],g.W[i][m.q]));
    const separate=new Set();
    for(const q of B)if(q.split.reduce((s,i)=>s+rho[i],0)<g.r){
      for(const a of C.active)for(const b of C.active)if(((q.s>>a)^(q.s>>b))&1)separate.add(`${a},${b}`);
    }
    for(const a of C.active)for(const b of C.active)if(a<b&&!separate.has(`${a},${b}`))stats.robust_inseparable_active_pairs++;
    for(let i=0;i<pat.length;i++)if(pat[i].strict){
      const [a,b]=g.edges[i].map(u=>C.labels[u]);
      if(a!==b&&C.active.includes(a)&&C.active.includes(b)&&!separate.has(`${a},${b}`))return false;
    }
    for(const a of C.active)for(const b of C.active)if(a<b&&!separate.has(`${a},${b}`))stats.corner_compatible_inseparable_pairs++;
    return true;
  }
  function sig(t,Q){
    let p=0n,n=0n;
    for(let j=0;j<Q.length;j++){const v=t&Q[j].mask;if(v===t)p|=bit(j);else if(v===0n)n|=bit(j)}
    return {p,n};
  }
  function domain(T,Q){
    const Z=[];
    for(const t of T){const s=sig(t.t??t,Q);if((s.p|s.n)===0n)return null;if(!Z.some(x=>x.p===s.p&&x.n===s.n))Z.push(s)}
    return Z.filter((z,i)=>!Z.some((x,j)=>i!==j&&(x.p&z.p)===x.p&&(x.n&z.n)===x.n));
  }
  function solve(domains){
    const list=[...new Map(domains.filter(x=>x!==null).map(d=>[d.map(x=>`${x.p}:${x.n}`).sort().join(";"),d])).values()];
    const seen=new Set();
    function go(p,n){
      const key=`${p},${n}`;if(seen.has(key))return null;seen.add(key);
      let best=null;
      for(const d of list){
        if(d.some(x=>(x.p&p)===x.p&&(x.n&n)===x.n))continue;
        const live=d.filter(x=>(x.p&n)===0n&&(x.n&p)===0n);
        if(!live.length)return null;
        if(best===null||live.length<best.length)best=live;
      }
      if(best===null)return {p,n};
      for(const x of best){const z=go(p|x.p,n|x.n);if(z!==null)return z}
      return null;
    }
    return go(0n,0n);
  }
  function satisfies(domains,p,Q){
    const all=(1n<<BigInt(Q.length))-1n,n=all^p;
    return domains.every(d=>d===null||d.some(x=>(x.p&p)===x.p&&(x.n&n)===x.n))
  }
  function direct(g,Q,allCuts=false){
    const adj=Array.from({length:g.nv},()=>new Set());
    const vidBag=Array(g.nv);
    for(let j=0;j<g.bags.length;j++)for(const a of g.bags[j]){vidBag[a]=j;for(const b of g.bags[j])if(a!==b)adj[a].add(b)}
    for(const row of g.links)for(const e of row)for(const[a,b]of e){adj[a].add(b);adj[b].add(a)}
    if(allCuts){
      Q=[];const all=(1<<g.bags.length)-1;
      for(let s=2;s<all;s+=2){let cap=0;for(let i=0;i<g.links.length;i++)for(let j=0;j<g.links[i].length;j++)if(((s>>g.paths[i][j])^(s>>g.paths[i][j+1]))&1)cap+=g.W[i][j];if(cap<g.r)Q.push({mask:BigInt(s)})}
    }
    const D=new Set(),domains=[],R=new Set(g.roots);
    function each(i){
      if(i<g.nv){each(i+1);if(D.size<g.h-1){D.add(i);each(i+1);D.delete(i)}return}
      stats.direct_vertex_deletions++;
      const seen=new Set(D),T=[];
      for(let u=0;u<g.nv;u++)if(!seen.has(u)){
        let q=[u],root=false,t=0n;seen.add(u);
        for(let j=0;j<q.length;j++){const a=q[j];root||=R.has(a);t|=bit(vidBag[a]);for(const b of adj[a])if(!seen.has(b)){seen.add(b);q.push(b)}}
        if(root)T.push(t)
      }
      domains.push(domain(T,Q));
    }
    each(0);
    return solve(domains);
  }
  function one(g,doDirect=false){
    stats.generated++;
    assert(g.roots.length>=g.h&&g.bags.slice(0,g.b).every(B=>B.filter(v=>g.roots.includes(v)).length<g.h),"nontrivial roots");
    const B=bonds(g),C=compress(g,B);
    if(C.fail){stats.sm_rejected++;return "SM"}
    const M=C.modules,Q=cuts(g,B),V=cuts(g,B,M);
    const vindex=new Map(V.map((q,i)=>[q.mask.toString(),i])),qindex=new Map(Q.map((q,i)=>[q.mask.toString(),i]));
    const mapcut=Q.map(q=>{const pos=q.pos.map((u,i)=>u<0?-1:M[i].pi[u]);const m=cutMask(g,q.s,pos);assert(vindex.has(m.toString()),"cheap cut lift");return vindex.get(m.toString())});
    const full=[],virt=[];let good=true;
    tagSets(g,D=>{
      const R=recs(g,D,stats.generated<=8),F=R.map(r=>masks(r)),S=R.map((r,i)=>masks(r,M[i]));
      for(let i=0;i<R.length;i++){
        const table=new Map(S[i].map(x=>[`${x.p},${x.q}`,x]));
        for(const x of F[i]){const p=x.p<0?-1:M[i].pi[x.p],q=x.q<0?-1:M[i].pi[x.q];assert(table.get(`${p},${q}`).cost<=x.cost,"down-mask cost");stats.down_mask_checks++}
      }
      function enumerate(words,compressed){
        const pat=[];
        function go(i,b){
          if(i===words.length){
            const ci=compInfo(g,D,pat),T=traces(g,pat,ci);
            if(compressed){
              stats.virtual_patterns++;
              const sn=pat.filter(x=>x.strict).length;
              if(sn){stats.strict_patterns++;if(sn>1)stats.multisynthetic_patterns++;if(!robust(g,B,pat,ci))good=false}
              virt.push(domain(T,V));
            }else{stats.full_patterns++;full.push(domain(T,Q))}
            return;
          }
          for(const m of words[i])if(m.cost<=b){pat.push(m);go(i+1,b-m.cost);pat.pop()}
        }
        go(0,g.h-1-D.size)
      }
      enumerate(F,false);enumerate(S,true);
    });
    const F=solve(full),S=solve(virt);
    if(!good){stats.robust_rejected++;assert(S===null||F!==null,"lift must hold even outside promise");return "ROBUST"}
    stats.promise_accepted++;
    if(C.variable)stats.partial_grid++;else stats.full_bond_grid++;
    if(Q.length>V.length)stats.strict_compressions++;
    stats.strict_intervals+=M.reduce((s,x)=>s+[...x.rev.values()].filter(z=>z.q>z.p+1).length,0);
    stats.full_cuts+=Q.length;stats.retained_cuts+=V.length;
    const A=new Set(g.bags.slice(0,g.b).flat()),uses=new Map();
    for(let i=0;i<g.links.length;i++)for(const row of g.links[i])for(const e of row)for(const v of e)if(A.has(v)){if(!uses.has(v))uses.set(v,new Set());uses.get(v).add(i)}
    if([...uses.values()].some(s=>s.size>1))stats.shared_anchor++;
    if(g.links.some(row=>row.some(e=>new Set(e.map(x=>x[0])).size<e.length||new Set(e.map(x=>x[1])).size<e.length)))stats.nonmatching++;
    assert((F!==null)===(S!==null),["decision mismatch",g.W,g.h,g.r,g.edges,F!==null,S!==null]);
    if(F){stats.yes++;let r=0n;for(let i=0;i<V.length;i++)if(has(F.p,qindex.get(V[i].mask.toString())))r|=bit(i);assert(satisfies(virt,r,V),"restriction");stats.restriction_checks++}
    else stats.no++;
    if(S){let p=0n;for(let i=0;i<Q.length;i++)if(has(S.p,mapcut[i]))p|=bit(i);assert(satisfies(full,p,Q),"lift");stats.lift_checks++}
    if(doDirect){const d=direct(g,Q);assert((d!==null)===(F!==null),"direct deletion mismatch");stats.direct_deletion_instances++;if(g.bags.length<=12){const f=direct(g,Q,true);assert((f!==null)===(F!==null),"all cut direct mismatch");stats.all_cut_direct_instances++}}
    return F!==null?"YES":"NO";
  }
  // Focused full-grid nonmatching, arbitrary overlapping ports; long low-cover runs.
  const fixtures=[
    gen(2,[[0,1],[0,1]],[[1,1,1,1,1],[1,1,1,1]],4,4,{rootSizes:[2,2],matching:true,nested:true}),
    gen(3,[[0,1],[1,2],[0,2]],[[1,1,1,1],[1,1,1],[1,1,1]],4,4,{rootSizes:[2,1,1],matching:true,nested:true}),
    gen(3,[[0,1],[1,2],[0,2]],[[2,2,2,2,2],[1,1,1],[1,1,1]],5,5,{rootSizes:[2,2,1]}),
    gen(3,[[0,1],[1,2],[0,2]],[[1,2,1,2,1],[1,1,1],[1,1,1]],5,4,{rootSizes:[2,2,1],matching:true,nested:true}),
    gen(2,[[0,1],[0,1]],[[1,1,1,1,1,1],[2,2,2]],4,4,{rootSizes:[2,2]}),
    gen(3,[[0,1],[1,2]],[[2,2,2,2,2],[2,2,2,2,2]],4,4,{rootSizes:[2,1,1]}),
  ];
  for(const g of fixtures)one(g,g.nv<=16);
  // A robust class contains two simultaneously eligible active components.
  // Two doubled direct A-B links share a0, so A and B are inseparable at r=4
  // even when a0 has been deleted. A-C is a long unit matching path.
  const compat=gen(3,[[0,1],[0,1],[0,2]],[[2,2],[2,2],[1,1,1,1,1,1]],4,4,{rootSizes:[2,2,1],nested:true});
  for(let i=0;i<2;i++)for(let j=0;j<2;j++)compat.links[i][j]=Array.from({length:2},()=>[compat.bags[compat.paths[i][j]][0],compat.bags[compat.paths[i][j+1]][0]]);
  for(let j=0;j<compat.links[2].length;j++)compat.links[2][j]=[[compat.bags[compat.paths[2][j]][0],compat.bags[compat.paths[2][j+1]][0]]];
  assert(one(compat,true)==="YES","compatible-class positive fixture");
  assert(stats.corner_compatible_inseparable_pairs>0,"no accepted nonsingleton robust class");
  // Random bounded kernels with both full and partial grids, arbitrary supports,
  // overlapping port sets, asymmetry, and varying numbers of roots.
  for(let t=0;t<ncases;t++){
    const r=ri(3,5),h=r+ri(0,1),b=ri(2,3),edges=[];
    for(let j=1;j<b;j++)edges.push([ri(0,j-1),j]);
    if(rand()<.75){let a=ri(0,b-2),z=ri(a+1,b-1);edges.push([a,z])}
    if(rand()<.25)edges.push([0,b-1]);
    const W=edges.map(()=>{const n=ri(1,5),lim=t%3===0?1:t%3===1?Math.max(1,Math.floor((r-1)/2)):r-1;return Array.from({length:n},()=>ri(1,lim))});
    const g=gen(b,edges,W,h,r,{arbitraryRoots:t%4===0});
    one(g,g.nv<=13&&t%2===0);
  }
  // A full-bond grid not a full total-sum grid, arbitrary cap/cover mismatch.
  const K4=[];for(let a=0;a<4;a++)for(let b=a+1;b<4;b++)K4.push([a,b]);
  const full=gen(4,K4,K4.map(()=>[2,3,2,3,2]),13,13,{rootSizes:[4,3,3,3]});
  const BC=bonds(full),CC=compress(full,BC);
  assert(!CC.fail&&!CC.variable&&CC.maxs.reduce((a,b)=>a+b,0)>=full.r&&BC.every(q=>q.split.reduce((s,i)=>s+CC.maxs[i],0)<full.r),"planted full-bond");
  stats.planted_full_bond_not_total++;
  // Strict non-CP matching example, shared anchor ports, genuinely partial grid.
  // Width 3/3 junction uses one shared endpoint (joint cover 5); all 3/4
  // junctions nested (joint cover 4). Peak width 5 occurs only outside collapse.
  const w=[3,5,3,3,4,3,3,4,3,5,3];
  const planted=gen(2,[[0,1],[0,1],[0,1]],[w,w,w],15,15,{rootSizes:[8,7],matching:true,nested:true});
  // Enlarge 3/3 interior bags and use distinct ports except one.
  for(let i=0;i<3;i++)for(let j=1;j<w.length;j++)if(w[j-1]===3&&w[j]===3){
    const bag=planted.bags[planted.paths[i][j]];
    bag.push(planted.nv++,planted.nv++);
    for(let z=0;z<3;z++)planted.links[i][j][z][0]=[bag[0],bag[3],bag[4]][z];
  }
  const BP=bonds(planted),CP=compress(planted,BP),RP=recs(planted,new Set());
  assert(!CP.fail&&CP.variable,"planted partial grid");
  for(let i=0;i<3;i++){
    const strict=[...CP.modules[i].rev.values()].filter(z=>z.q>z.p+1&&z.E<RP[i].c[z.p]+RP[i].c[z.q]);
    assert(strict.length===1,"planted strict interval count");
    const z=strict[0];
    assert(z.E===5&&z.H===4&&Math.max(w[z.t],w[z.t+1])===3&&z.H+10<15,"planted non-CP");
    assert(Array.from({length:z.q-z.p},(_,j)=>z.p+j).every(j=>RP[i].e[j]!==z.E||Math.max(w[j],w[j+1])<z.H),"common peak unexpectedly exists");
    stats.planted_noncommon_peak++;
  }
  return stats;
}
const args=process.argv.slice(2); const get=(s,d)=>args.includes(s)?Number(args[args.indexOf(s)+1]):d;
console.log(JSON.stringify(robustKernelDiagnostic({seed:get('--seed',404154),cases:get('--cases',90)}),null,2));
