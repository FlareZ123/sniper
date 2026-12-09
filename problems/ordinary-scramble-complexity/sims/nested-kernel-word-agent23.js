// Exact general bounded-kernel series/graph oracle regression; Node.js, no dependencies.
function run() {
 let seed=2308091;const rand=n=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)%n};
 const bits=m=>{let a=[];while(m){let z=m&-m;a.push(31-Math.clz32(z));m^=z}return a};
 function choose(n,h,fn){function rec(i,h,m){if(!h){fn(m);return}for(let j=i;j<=n-h;j++)rec(j+1,h-1,m|(1<<j))}if(n>=h)rec(0,h,0)}
 function solve(clauses){let arr=[...clauses.values()],memo=new Set();function f(p,q){let key=p+":"+q;if(memo.has(key))return false;let best=null;for(let cs of arr){if(cs.some(c=>(p&c[0])===c[0]&&(q&c[1])===c[1]))continue;let av=cs.filter(c=>!(q&c[0])&&!(p&c[1]));if(!av.length){memo.add(key);return false}if(best===null||av.length<best.length)best=av;if(best.length===1)break}if(!best)return true;for(let c of best)if(f(p|c[0],q|c[1]))return true;memo.add(key);return false}return f(0n,0n)}
 function collector(cuts,all){const clauses=new Map(),cache=new Map();function cube(m){if(cache.has(m))return cache.get(m);let p=0n,q=0n;for(let i=0;i<cuts.length;i++){if(!(m&cuts[i]))q|=1n<<BigInt(i);else if(!(m&(all^cuts[i])))p|=1n<<BigInt(i)}let c=[p,q];cache.set(m,c);return c}
 return {clauses,add(ms){let cs=ms.map(cube);if(cs.some(c=>!c[0]&&!c[1]))return true;if(!cs.length)return false;cs=cs.filter((c,i)=>!cs.some((d,j)=>j!==i&&(d[0]&c[0])===d[0]&&(d[1]&c[1])===d[1]&&(d[0]!==c[0]||d[1]!==c[1]||j<i)));cs.sort((a,b)=>a[0]<b[0]?-1:a[0]>b[0]?1:a[1]<b[1]?-1:a[1]>b[1]?1:0);clauses.set(cs.map(c=>c.join(":")).join(","),cs);return true}}}
 // A cell has a finite multigraph kernel; terminals are local labels 0 and 1.
 // Each kernel edge is replaced by a nonempty path of link records.
 function realize(C,W){
  let a=C.root.length,n=a,tag=a,links=[],end=[],modules=[];
  for(let M of W){
   let P={L:M.L,R:M.R,cells:[],nodes:[]},s=M.cells.length;
   let art=[-1];for(let j=1;j<s;j++){art.push(n);P.nodes.push(n++)}art.push(-2);
   for(let j=0;j<s;j++){let K=M.cells[j],kv=[art[j],art[j+1]];
    for(let v=2;v<K.h;v++){kv.push(n);P.nodes.push(n++)}
    let cell={kv,paths:[]};
    for(let path of K.paths){
     let vs=[kv[path.u]],arm=path.es;for(let u=1;u<arm.length;u++){vs.push(n);P.nodes.push(n++)}vs.push(kv[path.v]);
     let A={vs,es:[],u:path.u,v:path.v};
     for(let u=0;u<arm.length;u++){
      let E=arm[u],v=vs[u],w=vs[u+1],item={v,w,c:E.c,b:E.b,id:-1};
      if(E.E){if(v>=0&&w>=0||v<0&&w<0)throw Error("bad boundary");let g=v<0?w:v;
       for(let port of E.E){let id=tag++;for(let [t,c] of port)end.push({t,c,id,g})}
       item.c=E.E.reduce((s,p)=>s+p.reduce((q,x)=>q+x[1],0),0);
      }else{if(v<0||w<0)throw Error("missing boundary");item.id=links.length;links.push(item)}
      A.es.push(item);
     }cell.paths.push(A)
    }P.cells.push(cell)
   }modules.push(P)
  }
  return {a,n,tag,links,end,modules}
 }
 function graph(C,W){
  let D=realize(C,W),a=D.a,group=C.root.slice(),edges=C.edges.map(e=>e.slice()),gmap=new Map(),next=1+Math.max(...group),V=Array.from({length:D.n},()=>[]);
  for(let j=a;j<D.n;j++)gmap.set(j,next++);
  function add(j){let v=group.length;group.push(gmap.get(j));V[j].push(v);return v}
  let ids=new Map();for(let E of D.end){if(!ids.has(E.id))ids.set(E.id,add(E.g));edges.push([E.t,ids.get(E.id),E.c])}
  for(let E of D.links)for(let j=0;j<E.b;j++)edges.push([add(E.v),add(E.w),j===0?E.c-E.b+1:1]);
  for(let j=a;j<D.n;j++)for(let u=0;u<V[j].length;u++)for(let v=u+1;v<V[j].length;v++)edges.push([V[j][u],V[j][v],C.k]);
  return {a,group,edges,ng:next,n:group.length}
 }
 function graphOracle(C,W){
  let G=graph(C,W),n=G.n;if(n<C.k)return false;if(n>24||G.ng>24)throw Error("too big");
  const all=(1<<n)-1,R=(1<<G.a)-1,gb=Array(G.ng).fill(0),nb=Array(n).fill(0);G.group.forEach((g,v)=>gb[g]|=1<<v);
  for(let [u,v,c] of G.edges){nb[u]|=1<<v;nb[v]|=1<<u}let cuts=[];
  for(let s=1;s<(1<<(G.ng-1));s++){let m=0;for(let i=0;i<G.ng;i++)if(s&(1<<i))m|=gb[i];let c=0;for(let [u,v,w] of G.edges)if(((m>>>u)^(m>>>v))&1)c+=w;if(c<C.k)cuts.push(m)}
  const co=collector(cuts,all);let fail=false;
  choose(n,C.k-1,H=>{if(fail)return;let rem=all^H,ms=[];while(rem){let m=rem&-rem,q=m;rem^=m;while(q){let u=31-Math.clz32(q&-q);q&=q-1;let add=nb[u]&rem;rem^=add;q|=add;m|=add}if(m&R)ms.push(m)}if(!co.add(ms))fail=true});
  return !fail&&solve(co.clauses)
 }
 function nestedOracle(C,W){
  let D=realize(C,W),{a,n,tag,links,end,modules}=D;if(n>24||tag>24||links.length>24)throw Error("too big nested");
  const all=(1<<n)-1,R=(1<<a)-1,ng=1+Math.max(...C.root),cuts=[];
  const rootMask=Array(ng).fill(0);C.root.forEach((g,v)=>rootMask[g]|=1<<v);
  function options(P,cl,cr){
   let full=P.nodes.reduce((s,v)=>s|(1<<v),0);if(cl===cr)return [[cl?full:0,0]];
   let res=[],cells=P.cells;
   for(let j=0;j<cells.length;j++){
    let m=0;for(let t=0;t<cells.length;t++)if(t!==j){let col=t<j?cl:cr;if(col)for(let A of cells[t].paths)for(let v of A.vs)if(v>=0)m|=1<<v}
    let Q=cells[j];
    for(let z=0;z<(1<<(Q.kv.length-2));z++){let color=[cl,cr,...Array.from({length:Q.kv.length-2},(_,i)=>(z>>>i)&1)],start=m;
     for(let v=0;v<Q.kv.length;v++)if(Q.kv[v]>=0&&color[v])start|=1<<Q.kv[v];
     function rec(i,mask,cap){
      if(cap>=C.k)return;
      if(i===Q.paths.length){res.push([mask,cap]);return}
      let A=Q.paths[i],l=color[A.u],r=color[A.v];
      if(l===r){let z=mask;if(l)for(let v=1;v<A.vs.length-1;v++)z|=1<<A.vs[v];rec(i+1,z,cap);return}
      for(let t=0;t<A.es.length;t++){let z=mask;for(let v=1;v<A.vs.length-1;v++)if(v<=t?l:r)z|=1<<A.vs[v];rec(i+1,z,cap+A.es[t].c)}
     }rec(0,start,0)
    }
   }return res
  }
  function cutRec(i,m,cap,root){if(cap>=C.k)return;if(i===modules.length){if(m&&m!==all)cuts.push(m);return}let P=modules[i],cl=(root>>>P.L)&1,cr=(root>>>P.R)&1;for(let [z,c] of options(P,cl,cr))cutRec(i+1,m|z,cap+c,root)}
  for(let z=0;z<(1<<(ng-1));z++){let m=0;for(let j=0;j<ng;j++)if(z&(1<<j))m|=rootMask[j];let cap=0;for(let [u,v,c] of C.edges)if(((m>>>u)^(m>>>v))&1)cap+=c;cutRec(0,m,cap,z)}
  const co=collector(cuts,all);
  function pattern(D0,J){
   let nb=Array(n).fill(0),ms=[];function join(u,v){nb[u]|=1<<v;nb[v]|=1<<u}
   for(let [u,v] of C.edges)join(u,v);for(let E of end)if(!(D0&(1<<E.id)))join(E.t,E.g);for(let E of links)if(!(J&(1<<E.id)))join(E.v,E.w);
   for(let X=1;X<=R;X++)if(!(X&D0)){let allowed=(all^R)|X,m=X&-X,q=m;while(q){let u=31-Math.clz32(q&-q);q&=q-1;let add=nb[u]&allowed&~m;q|=add;m|=add}if((m&R)===X)ms.push(m)}
   return co.add(ms)
  }
  function rec(D0,i,J,budget){if(i===links.length)return pattern(D0,J);if(!rec(D0,i+1,J,budget))return false;if(links[i].b<=budget&&!rec(D0,i+1,J|(1<<i),budget-links[i].b))return false;return true}
  let fail=false;for(let h=0;h<C.k;h++)choose(tag,h,D0=>{if(!fail&&!rec(D0,0,0,C.k-1-h))fail=true});
  return !fail&&solve(co.clauses)
 }
 const kernels=[
  {h:2,es:[[0,1]]},
  {h:2,es:[[0,1],[0,1]]},
  {h:2,es:[[0,1],[0,1],[0,1]]},
  {h:3,es:[[0,1],[0,2],[2,1]]},
  {h:4,es:[[0,1],[0,2],[0,3],[2,1],[3,1],[2,3]]},
  {h:4,es:[[0,2],[0,3],[2,1],[3,1],[2,3]]}
 ];
 function gen(z){
  let k=3+rand(3),ng=2+rand(2),root=[],vs=[];for(let j=0;j<ng;j++){let a=[];for(let u=0;u<1+rand(2);u++){a.push(root.length);root.push(j)}vs.push(a)}
  let edges=[];for(let i=0;i<root.length;i++)for(let j=i+1;j<root.length;j++){if(root[i]===root[j])edges.push([i,j,k]);else if(rand(5)===0)edges.push([i,j,1+rand(k)])}
  let C={k,root,edges},W=[],ns=1+rand(2);
  function internal(){let c=1+rand(k-1);return {c,b:rand(3)?1:1+rand(c)}}
  function boundary(g){let p=[];for(let j=0;j<1+rand(2);j++){let e=[[vs[g][rand(vs[g].length)],1+rand(k-1)]];if(rand(4)===0)e.push([vs[g][rand(vs[g].length)],1]);p.push(e)}return {E:p}}
  for(let i=0;i<ns;i++){
   let L=rand(ng),R=rand(ng-1);if(R>=L)R++;let s=1+rand(3),cells=[];
   if(z%5===0){ns=1;s=3}
   for(let j=0;j<s;j++){
    let t=s===1?0:(z%5===0&&j===1?4+rand(2):rand(kernels.length));let K=kernels[t],paths=[];
    for(let [u,v] of K.es){let es=[],l=j===0&&u===0,r=j===s-1&&v===1;
     if(l)es.push(boundary(L));
     let q=l||r?rand(2):1+rand(2);if(K.es.length>3&&rand(3))q=l||r?0:1;
     for(let x=0;x<q;x++)es.push(internal());if(r)es.push(boundary(R));
     paths.push({u,v,es});
    }cells.push({h:K.h,paths,t})
   }W.push({L,R,cells})
  }return {C,W}
 }
 function sub(W){return W.map(P=>({L:P.L,R:P.R,cells:P.cells.filter((C,j)=>j===0||j===P.cells.length-1||rand(2)).map(K=>({...K,paths:K.paths.map(A=>({...A,es:A.es.filter((E,t)=>E.E||(!A.es.some(z=>z.E)&&t===0)||rand(2))}))}))}))}
 let comparisons=0,yes=0,no=0,subchecks=0,subyes=0,noncycle=0,branchKernel=0,k4=0,multicell=0,multi=0,maxN=0,removedCell=0,removedLink=0;
 for(let z=0;z<5000&&comparisons<260;z++){
  let {C,W}=gen(z),G=graph(C,W),D=realize(C,W);if(G.n>22||D.n>22||D.tag>22||D.links.length>22)continue;
  let p=graphOracle(C,W),q=nestedOracle(C,W);if(p!==q)throw Error("mismatch "+JSON.stringify({C,W,p,q}));
  comparisons++;if(p)yes++;else no++;maxN=Math.max(maxN,G.n);if(W.some(P=>P.cells.some(B=>[2,4,5].includes(B.t))))noncycle++;if(W.some(P=>P.cells.some(B=>B.h>2)))branchKernel++;if(W.some(P=>P.cells.some(B=>B.t===4)))k4++;if(W.some(P=>P.cells.length>=3))multicell++;if(W.length>1)multi++;
  for(let i=0;i<4;i++){let U=sub(W),d0=realize(C,U),v=nestedOracle(C,U);if(p&&!v)throw Error("nonhereditary "+JSON.stringify({C,W,U,p,v}));if(v)subyes++;subchecks++;if(U.some((P,j)=>P.cells.length<W[j].cells.length))removedCell++;if(d0.links.length<D.links.length)removedLink++}
 }
 if(!yes||!no||!noncycle||!k4||!multicell||!removedCell||!removedLink)throw Error("missing diversity");
 return {seed:2308091,comparisons,yes,no,noncycle,branchKernel,k4,multicell,multi,maxN,subchecks,subyes,removedCell,removedLink}
}
console.log(JSON.stringify(run(), null, 2));
