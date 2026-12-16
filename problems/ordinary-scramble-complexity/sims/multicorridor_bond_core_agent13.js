function main(){
 let seed=0x13c0ffee; const rand=n=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;seed>>>=0;return seed%n}; 
 const pc=x=>{let k=0;while(x){x&=x-1;k++}return k};
 const mk=(n,edges)=>{let adj=Array(n).fill(0);for(const [u,v] of edges){adj[u]|=1<<v;adj[v]|=1<<u}return {n,edges,adj,full:(1<<n)-1}};
 const flood=(g,mask,start)=>{let seen=start;while(true){let old=seen;for(let i=0;i<g.n;i++)if(seen>>i&1)seen|=g.adj[i]&mask;if(seen===old)return seen}};
 const conn=(g,m)=>m!==0&&flood(g,m,m&-m)===m;
 const components=(g,m)=>{let out=[];while(m){let c=flood(g,m,m&-m);out.push(c);m^=c}return out};
 const cap=(g,m)=>g.edges.reduce((s,[u,v,w])=>s+(((m>>u&1)!==(m>>v&1))?w:0),0);
 const cuts=(g,r)=>{let a=[];for(let q=1;q<g.full;q+=2)if(cap(g,q)<r)a.push(q);return a};
 const hit=(es,ds)=>ds.every(d=>es.some(e=>(e&d)===0));
 const compatible=(e,f,qs,g)=>!qs.some(q=>((e&q)===0&&(f&(g.full^q))===0)||((f&q)===0&&(e&(g.full^q))===0));
 const del=(g,h)=>{let ds=[];for(let d=0;d<=g.full;d++)if(pc(d)===h-1)ds.push(d);return ds};
 let counts={unitCases:0,bondTraceChecks:0,prune:0,edge:0,triangle:0,directionalCases:0,yes:0,oneActiveBonds:0,multiActiveBonds:0,forcedCases:0,conflictingCases:0,chargeRejects:0,traceGuesses:0,treeCases:0,neighborChecks:0};
 function direct(g,A,h,r){
  const qs=cuts(g,r), ds=del(g,h);
  const domains=ds.map(d=>components(g,g.full^d).filter(e=>e&A));
  function rec(chosen){let best=null;
   for(const dom of domains){
    if(dom.some(e=>chosen.includes(e)))continue;
    let ok=dom.filter(e=>chosen.every(f=>compatible(e,f,qs,g)));
    if(!ok.length)return false;
    if(best===null||ok.length<best.length)best=ok;
   }
   if(best===null)return true;
   return best.some(e=>rec([...chosen,e]));
  }
  return rec([]);
 }
 function certificate(g,A,modules,h,r){
  const ds=del(g,h), fullCuts=cuts(g,r),qs=fullCuts.filter(q=>conn(g,q)&&conn(g,g.full^q)&&(q&A)&&((g.full^q)&A));
  const all=[];for(let e=1;e<=g.full;e++)if((e&A)&&conn(g,e))all.push(e);
  const traces=[...new Set(all.map(e=>e&A))];
  const info=qs.map(q=>{const B=q&A;const active=modules.filter(T=>(T&B)&&(T&(A^B)));if(active.length===1)counts.oneActiveBonds++;if(active.length>=2)counts.multiActiveBonds++;
   const cA=g.edges.reduce((s,[u,v,w])=>s+(((A>>u&1)&&(A>>v&1)&&((q>>u&1)!==(q>>v&1)))?w:0),0);return {q,B,active,cA}
  });
  function orient(es,vs){
   if(!hit(es,ds))return false;
   let q=vs.find(q=>es.some(e=>(e&q)===0)&&es.some(e=>(e&(g.full^q))===0));
   if(q===undefined){if(es.some(e=>es.some(f=>!compatible(e,f,fullCuts,g))))throw Error("bond sufficiency failure");return true}
   return orient(es.filter(e=>e&q),vs.filter(v=>v!==q))||orient(es.filter(e=>e&(g.full^q)),vs.filter(v=>v!==q));
  }
  for(let fm=1;fm<(1<<traces.length);fm++){
   const F=traces.filter((_,i)=>fm>>i&1);let es=all.filter(e=>F.includes(e&A));counts.traceGuesses++;
   let bad=false,vs=[];
   for(const {q,B,active,cA} of info){
    if(active.length!==1){vs.push(q);continue}
    const T=active[0],fl=F.some(z=>!(z&T)&&!(z&(A^B))),fr=F.some(z=>!(z&T)&&!(z&B));
    if(fl&&fr){counts.conflictingCases++;bad=true;break}
    if(fl||fr){counts.forcedCases++;es=es.filter(e=>e&(fl?q:g.full^q));continue}
    if(pc(T)+cA<h){counts.chargeRejects++;if(hit(es,ds))throw Error("charge is not a hitter");bad=true;break}
    if(cap(g,q)-cA>=4)throw Error("single-active low capacity charge failed");
    vs.push(q);
   }
   if(!bad&&orient(es,vs))return true;
  }
  return false;
 }
 function minimumBonds(g,a){const A=(1<<a)-1, m=new Map();for(let q=1;q<g.full;q+=2)if((q&A)!==A&&conn(g,q)&&conn(g,g.full^q)){const B=q&A,c=cap(g,q);m.set(B,Math.min(m.get(B)??Infinity,c));}return m}
 for(let trial=0;trial<800;trial++){
  const a=2+rand(4),nD=1+rand(4),n=a+nD,ext=[],inside=[];
  for(let u=0;u<a;u++)for(let v=u+1;v<a;v++)if(rand(4)<2)ext.push([u,v,1+rand(3)]);
  for(let u=1;u<nD;u++)inside.push([a+u,a+rand(u),1+rand(3)]);
  for(let u=0;u<nD;u++)for(let v=u+1;v<nD;v++)if(!inside.some(e=>e[0]===a+u&&e[1]===a+v||e[0]===a+v&&e[1]===a+u)&&rand(5)===0)inside.push([a+u,a+v,1+rand(3)]);
  const x=rand(a),y=rand(a),b1=a+rand(nD),b2=a+rand(nD),two=rand(4)!==0,attachments=[[x,b1,1]];if(two)attachments.push([y,b2,1]);
  const g=mk(n,[...ext,...inside,...attachments]);if(!conn(g,g.full))continue;
  let reduced;
  if(!two||x===y){reduced=mk(a,ext);counts.prune++}
  else{
   const iG=mk(nD,inside.map(([u,v,w])=>[u-a,v-a,w]));
   const br=inside.filter((e,i)=>e[2]===1&&!conn(mk(nD,inside.filter((_,j)=>j!==i).map(([u,v,w])=>[u-a,v-a,w])),iG.full));
   const bG=mk(nD,br.map(([u,v,w])=>[u-a,v-a,w]));
   const isBridgePath=!!(flood(bG,bG.full,1<<(b1-a))&(1<<(b2-a)));
   if(isBridgePath){reduced=mk(a,[...ext,[x,y,1]]);counts.edge++}
   else{reduced=mk(a+3,[...ext,[x,a,1],[y,a+1,1],[a,a+1,1],[a,a+2,1],[a+1,a+2,1]]);counts.triangle++}
  }
  if(!conn(reduced,reduced.full))throw Error("replacement disconnected");
  const old=minimumBonds(g,a),neu=minimumBonds(reduced,a);
  for(let B=1;B<(1<<a)-1;B+=2){counts.bondTraceChecks++;if((old.get(B)??Infinity)!==(neu.get(B)??Infinity))throw Error("bond trace mismatch "+JSON.stringify({a,ext,inside,attachments,B,old:[...old],neu:[...neu]}))}
  counts.unitCases++;
 }
 for(let trial=0;trial<260;trial++){
  const a=trial<240?2+rand(2):4,n=a+1+rand(5),A=(1<<a)-1,edges=[],tm=[];
  for(let u=0;u<a;u++)for(let v=u+1;v<a;v++)if(rand(4)<2)edges.push([u,v,1+rand(3)]);
  for(let v=a;v<n;v++){let T=1+rand(A);tm.push(T);for(let u=0;u<a;u++)if(T>>u&1)edges.push([u,v,1+rand(3)])}
  for(let u=a;u<n;u++)for(let v=u+1;v<n;v++)if(tm[u-a]===tm[v-a]&&rand(5)===0)edges.push([u,v,1+rand(2)]);
  const g=mk(n,edges);if(!conn(g,g.full))continue;
  const modules=[...new Set(tm)];
  for(let h=2;h<=Math.min(a,4);h++)for(let r=1;r<=h;r++){
   const d=direct(g,A,h,r),c=certificate(g,A,modules,h,r);counts.directionalCases++;if(d)counts.yes++;if(d!==c)throw Error("certificate mismatch "+JSON.stringify({n,edges,A,h,r,d,c}));
  }
 }
 // Planted single-active cut: one terminal-pair corridor, two exterior-only
 // vertices on opposite shores. Forces/conflicts and charge reject occur.
 for(const [a,edges,modules] of [
  [4,[[0,2,4],[1,3,4],[0,4,1],[1,4,1]],[3]],
  [4,[[0,2,1],[1,3,1],[0,4,1],[1,4,1],[0,3,1]],[3]],
  [4,[[0,2,3],[1,3,3],[0,4,1],[1,4,1],[2,5,1],[3,5,1]],[3,12]],
 ]){
  const n=1+Math.max(...edges.flatMap(e=>e.slice(0,2))),g=mk(n,edges),A=(1<<a)-1;
  for(let h=2;h<=a;h++)for(let r=1;r<=h;r++){const d=direct(g,A,h,r),c=certificate(g,A,modules,h,r);counts.directionalCases++;if(d)counts.yes++;if(d!==c)throw Error("planted mismatch");}
 }
 for(let trial=0;trial<1000;trial++){
  const nt=2+rand(10),parent=[-1],bags=[[0,1,2]],ta=Array.from({length:nt},()=>[]);let nv=3,edges=[];
  for(let t=1;t<nt;t++){let p=rand(t);parent.push(p);ta[p].push(t);ta[t].push(p);let pool=[...bags[p]],b=[],sz=1+rand(2);for(let k=0;k<sz&&pool.length;k++)b.push(pool.splice(rand(pool.length),1)[0]);let fresh=1+rand(2);for(let k=0;k<fresh;k++)b.push(nv++);bags.push(b);}
  for(const bag of bags)for(let i=0;i<bag.length;i++)for(let j=i+1;j<bag.length;j++)edges.push([bag[i],bag[j]]);
  const mark=new Set;for(let t=0;t<nt;t++)if(rand(3)===0)mark.add(t);if(!mark.size)mark.add(rand(nt));const orig=[...mark];
  const alive=new Set(Array.from({length:nt},(_,i)=>i));let change=true;while(change){change=false;for(const t of [...alive])if(!mark.has(t)&&ta[t].filter(u=>alive.has(u)).length<=1){alive.delete(t);change=true}}
  for(const t of alive)if(ta[t].filter(u=>alive.has(u)).length>=3)mark.add(t);
  if(mark.size>Math.max(1,2*orig.length-2))throw Error("Steiner mark bound");
  const A=new Set([...mark].flatMap(t=>bags[t])),adj=Array.from({length:nv},()=>new Set);for(const [u,v] of edges){adj[u].add(v);adj[v].add(u)}
  const rem=new Set(Array.from({length:nv},(_,i)=>i).filter(v=>!A.has(v)));
  while(rem.size){let first=rem.values().next().value,stack=[first],neigh=new Set;rem.delete(first);
   while(stack.length){let u=stack.pop();for(const v of adj[u]){if(A.has(v))neigh.add(v);else if(rem.has(v)){rem.delete(v);stack.push(v)}}}
   counts.neighborChecks++;if(neigh.size>4)throw Error("four-neighbor violation");
  }
  counts.treeCases++;
 }
 return counts;
}
console.log(JSON.stringify(main(), null, 2));
