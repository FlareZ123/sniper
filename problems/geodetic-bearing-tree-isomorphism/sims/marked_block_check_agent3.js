'use strict';
// Exact small-order checker for the marked block-deck word inverse.
// H is an ordinary rooted tree; independently partition each child set.
// This enumerates every marked block graph, possibly with duplicate placements.
function run(maxN=10, randomTrials=200) {
 const assert=(x,m='assertion')=>{if(!x)throw Error(m)};
 const eq=(a,b)=>JSON.stringify(a)===JSON.stringify(b);
 const key=x=>JSON.stringify(x), sorted=a=>[...a].sort((a,b)=>a-b);
 const trees=[[],['()']];
 const size=t=>t.length/2;
 for(let n=2;n<=maxN;n++){
  const pool=trees.slice(1).flat().sort((a,b)=>size(a)-size(b)||a.localeCompare(b));
  const out=[]; function rec(rem,start,buf){if(!rem){out.push('('+buf+')');return}for(let j=start;j<pool.length;j++){let s=size(pool[j]);if(s>rem)break;rec(rem-s,j,buf+pool[j])}}
  rec(n-1,0,'');trees[n]=out;assert(new Set(out).size===out.length,'tree generator');
 }
 const partCache=new Map();
 function partitions(n){if(partCache.has(n))return partCache.get(n);let out=[];function rec(i,groups){if(i===n){out.push(groups.map(a=>[...a]));return}for(let j=0;j<groups.length;j++){groups[j].push(i);rec(i+1,groups);groups[j].pop()}groups.push([i]);rec(i+1,groups);groups.pop()}rec(0,[]);partCache.set(n,out);return out}
 function parse(t){let pos=0, ch=[],par=[],depth=[];function rec(p,d){assert(t[pos++]==='(');let v=ch.length;ch.push([]);par.push(p);depth.push(d);while(t[pos]==='(')ch[v].push(rec(v,d+1));assert(t[pos++]===')');return v}rec(-1,0);assert(pos===t.length);return {ch,par,depth}}
 const add=(m,k,x=1)=>m.set(k,(m.get(k)||0)+x);
 const counts=a=>{let m=new Map();for(let x of a)add(m,x);return m};
 function minus(a,b){let m=counts(a);for(let x of b){assert((m.get(x)||0)>0,'negative subtraction');add(m,x,-1)}return [...m].flatMap(([x,c])=>Array(c).fill(x)).sort((a,b)=>a-b)}
 function permutations(a){if(a.length===0)return [[]];return a.flatMap((x,i)=>permutations(a.filter((_,j)=>i!==j)).map(t=>[x,...t]))}
 let checked=0,cards=0,types=0,entryPairs=0,totalNested=0,randomCards=0; const table=[];
 function process(H,allParts,record){
  let {ch,par,depth}=H,n=ch.length;
  const typeMap=new Map(), typeChildren=[];
  function intern(a){let b=sorted(a),k=key(b);if(!typeMap.has(k)){typeMap.set(k,typeChildren.length);typeChildren.push(b)}return typeMap.get(k)}
  let ht=Array(n);for(let i=n-1;i>=0;i--)ht[i]=intern(ch[i].map(j=>ht[j]));
  const path=Array.from({length:n},(_,i)=>{let a=[];while(i>=0){a.push(i);i=par[i]}return a.reverse()});
  const lca=(i,j)=>{let a=path[i],b=path[j],d=0;while(d+1<a.length&&d+1<b.length&&a[d+1]===b[d+1])d++;return d};
  let deckSig=new Map(),sigDeck=new Map(),entryIso=new Map(),isoEntry=new Map(),fiber=new Map();
  for(const parts of allParts){
   checked++;let adj=ch.map((a,i)=>par[i]<0?[...a]:[par[i],...a]);let groupOf=Array(n).fill(null),groupType=Array(n).fill(null),groups=[];
   for(let q=0;q<n;q++)for(let inds of parts[q]){
    const vs=inds.map(i=>ch[q][i]),S=sorted(vs.map(v=>ht[v]));let id=vs.length>=2?groups.length:-1;
    if(id>=0)groups.push({q,S,vs,id});
    for(let v of vs){groupOf[v]=id;groupType[v]=S;for(let u of vs)if(u!==v)adj[v].push(u)}
   }
   const words=Array(n);words[0]=[];for(let i=1;i<n;i++)words[i]=[...words[par[i]],[ht[i],groupType[i]]];
   let direct=new Map();for(let g of groups){g.color=key([words[g.q],g.S]);add(direct,g.color)}
   let g=groups.length;if(groups.some(b=>words[b.q].some(l=>l[1].length>=2)))totalNested++;
   let deck=[],hist=new Map();
   for(let r=0;r<n;r++){
    cards++;if(!record)randomCards++;
    let dist=Array(n).fill(-1),bp=Array(n).fill(-1),queue=[r];dist[r]=0;
    for(let u of queue)for(let v of adj[u]){if(dist[v]<0){dist[v]=dist[u]+1;bp[v]=u;queue.push(v)}else if(dist[v]===dist[u]+1)assert(bp[v]===u,'not geodetic')}
    assert(queue.length===n,'connected');assert(dist[0]===depth[r],'marker BFS distance');
    let tc=Array.from({length:n},()=>[]);for(let v=0;v<n;v++)if(bp[v]>=0){tc[v].push(bp[v]);tc[bp[v]].push(v)}
    let pp=Array(n).fill(-2),q=[0];pp[0]=-1;for(let u of q)for(let v of tc[u])if(pp[v]===-2){pp[v]=u;q.push(v)}
    let cp=Array.from({length:n},()=>[]);for(let v=1;v<n;v++)cp[pp[v]].push(v);
    let tt=Array(n);for(let i=n-1;i>=0;i--){let v=q[i];tt[v]=intern(cp[v].map(w=>tt[w]))}
    let rp=[];for(let v=r;v>=0;v=pp[v])rp.push(v);rp.reverse();assert(eq(rp,path[r]),'unique marker-root path');
    let P=rp.map((v,i)=>sorted(cp[v].filter(w=>w!==rp[i+1]).map(w=>tt[w])));
    deck.push(key(P));
    // Decode using only H root type and the anonymous card's off-path rooted types.
    let tau=ht[0],I=[],w=[];
    for(let i=0;i<rp.length;i++){
     let R=minus(typeChildren[tau],minus(P[i],I));
     if(i===rp.length-1){assert(R.length===0,'terminal condition');break}
     assert(R.length>0,'empty outgoing group');let a=counts(R),b=counts(P[i+1]);
     let missing=[...a].filter(([x,c])=>(b.get(x)||0)<c);
     assert(missing.length===1&&missing[0][1]-(b.get(missing[0][0])||0)===1,'unique continuation deficit');
     let A=missing[0][0];w.push([A,R]);I=minus(R,[A]);tau=A;
    }
    assert(eq(w,words[r]),'decoded word differs');add(hist,key(w));
   }
   // Recover the exact nontrivial block signature multiset from complete word counts.
   let rec=new Map();
   for(let [s,c] of hist){let w=JSON.parse(s);if(!w.length)continue;let [A,S]=w.pop();if(S.length<2)continue;
    let m=S.filter(x=>x===A).length;assert(c%m===0,'nonintegral group count');let k=key([w,S]),v=c/m;if(rec.has(k))assert(rec.get(k)===v,'inconsistent group count');rec.set(k,v);
   }
   const canonMap=m=>key([...m].sort((a,b)=>a[0].localeCompare(b[0])));
   const sig=canonMap(direct);assert(sig===canonMap(rec),'signature recovery');
   const dkey=key(deck.sort());
   if(deckSig.has(dkey))assert(deckSig.get(dkey)===sig,'same deck different signature');else deckSig.set(dkey,sig);
   if(sigDeck.has(sig))assert(sigDeck.get(sig)===dkey,'same signature different deck');else sigDeck.set(sig,dkey);
   // Canonical marked graph isomorphism: recursively sort child decorated types within groups, then groups.
   let iso=Array(n);for(let q=n-1;q>=0;q--)iso[q]='('+parts[q].map(a=>'['+a.map(i=>iso[ch[q][i]]).sort().join('')+']').sort().join('')+')';
   let ik=iso[0];
   // Entry-matrix plus special child assignments. Minimize over permutations of equal signatures only.
   let colorGroups=new Map();for(let b of groups){if(!colorGroups.has(b.color))colorGroups.set(b.color,[]);colorGroups.get(b.color).push(b)}
   let blocks=[...colorGroups].sort((a,b)=>a[0].localeCompare(b[0])).map(x=>permutations(x[1]));let ek=null;
   function label(i,order){if(i<blocks.length){for(let perm of blocks[i])label(i+1,[...order,...perm]);return}
    const index=new Map(order.map((b,j)=>[b.id,j]));let L=[],A=[];
    for(let a=0;a<order.length;a++)for(let b=0;b<order.length;b++){
     let q=order[a].q,v=order[b].q,d=lca(q,v);L.push(d);
     if(depth[v]>depth[q]&&d===depth[q]){let c=path[v][depth[q]+1],h=groupOf[c];A.push(h<0?-1:index.get(h))}else A.push(-2);
    }
    let k=key([sig,L,A]);if(ek===null||k<ek)ek=k;
   }
   label(0,[]);entryPairs++;
   if(entryIso.has(ek))assert(entryIso.get(ek)===ik,'entry key noninjective');else entryIso.set(ek,ik);
   if(isoEntry.has(ik))assert(isoEntry.get(ik)===ek,'entry key not invariant');else isoEntry.set(ik,ek);
   if(!fiber.has(sig))fiber.set(sig,{g,iso:new Set()});fiber.get(sig).iso.add(ik);
  }
  types+=isoEntry.size;
  if(record){let M=table[n-1];for(let x of fiber.values())M[x.g]=Math.max(M[x.g]||0,x.iso.size)}
 }
 for(let n=1;n<=maxN;n++){
  table.push({});for(let t of trees[n]){let H=parse(t);let pp=H.ch.map(a=>partitions(a.length));function* prod(i,a){if(i===n){yield a;return}for(let p of pp[i])yield* prod(i+1,[...a,p])}process(H,prod(0,[]),true)}
  if(n>=5){let upper=1+Math.floor(Math.log2((n+1)/6));assert(table[n-1][2]===upper,'two-block sharp max')}
  console.log('order',n,'trees',trees[n].length,'cumulative placements',checked,'max by blocks',JSON.stringify(table[n-1]));
 }
 let seed=0x5EED1234;function rng(m){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%m}
 for(let z=0;z<randomTrials;z++){
  let n=12+rng(49),ch=Array.from({length:n},()=>[]),par=[-1],depth=[0];for(let v=1;v<n;v++){let p=rng(v);ch[p].push(v);par.push(p);depth.push(depth[p]+1)}
  // Avoid enumerating huge local Bell numbers: random restricted-growth partition.
  let parts=ch.map(a=>{let b=[];for(let i=0;i<a.length;i++){let j=rng(b.length+1);if(j===b.length)b.push([]);b[j].push(i)}return b});
  process({ch,par,depth},[parts],false);
 }
 console.log(JSON.stringify({checked,cards,types,entryPairs,totalNested,randomCards,maxN,randomTrials}));
}
run(Number(process.argv[2]||10),Number(process.argv[3]||200));
