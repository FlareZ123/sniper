"use strict";
// Exact finite regression of A3 parallel-entry theorem. Run with node.
function parallelFiberCheck() {
  const assert=(x,msg)=>{if(!x)throw Error(msg)};
  const K=3;
  const counters={trees:0,placements:0,deckClasses:0,orbitClasses:0,dpCoefficients:0,labeledMatrices:0};
  const trees=[];
  function fullSite(d,arms) {
    const p=[-1];let level=[0];
    for(let i=0;i<d;i++){const next=[];for(const v of level)for(let j=0;j<2;j++){next.push(p.length);p.push(v)}level=next}
    for(const v of level)for(let j=0;j<2;j++){let w=v;for(let i=0;i<arms;i++){p.push(w);w=p.length-1}}
    return p;
  }
  trees.push(fullSite(1,1),fullSite(1,2),fullSite(2,1),fullSite(2,2),fullSite(3,1),fullSite(2,3));
  trees.push([-1,0,0,0,1,1,2,2,3,3]);
  let seed=731942;
  function rng(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
  for(let z=0;z<80;z++){
    const p=[-1], c=[0], n=11+rng(13);
    for(let i=1;i<n;i++){const avail=c.flatMap((v,j)=>v<(j===0?3:2)?[j]:[]);const v=avail[rng(avail.length)];c[v]++;p.push(v);c.push(0)}
    trees.push(p)
  }
  function test(p) {
    const n=p.length, ch=Array.from({length:n},()=>[]), depth=Array(n).fill(0);
    for(let i=1;i<n;i++){ch[p[i]].push(i);depth[i]=depth[p[i]]+1}
    function lca(a,b){while(depth[a]>depth[b])a=p[a];while(depth[b]>depth[a])b=p[b];while(a!==b){a=p[a];b=p[b]}return a}
    function shape(v,marks){return "("+(marks[v]??"")+ch[v].map(w=>shape(w,marks)).sort().join("")+")"}
    const chords=[];
    for(let a=1;a<n;a++)for(let b=a+1;b<n;b++)if(depth[a]===depth[b]&&ch[a].length<=1&&ch[b].length<=1){const q=lca(a,b);if(q!==0&&q!==a&&q!==b){const marks={};marks[a]="E";marks[b]="E";chords.push({a,b,q,orbit:shape(0,marks)})}}
    const keys=[...new Set(chords.map(x=>x.orbit))].sort();
    for(const e of chords)e.c=keys.indexOf(e.orbit);
    const available=ch.map(()=>new Set());
    for(const e of chords)available[e.q].add(e.c);
    const shapeKeys=ch.map((_,v)=>shape(v,{}));
    function encodeSet(es){
      const m={};for(const e of es){m[e.a]="E"+e.c+":";m[e.b]="E"+e.c+":";m[e.q]="Q"+e.c+":"}
      return shape(0,m);
    }
    function matrixKey(es){
      const sorted=es.slice().sort((a,b)=>a.c-b.c);let best=null;
      function rec(order,rest){if(!rest.length){const a=[];for(let i=0;i<order.length;i++)for(let j=i+1;j<order.length;j++)a.push(depth[lca(order[i].q,order[j].q)]);const s=a.join(",");if(best===null||s<best)best=s;return}
        const color=rest[0].c;for(let i=0;i<rest.length&&rest[i].c===color;i++)rec([...order,rest[i]],[...rest.slice(0,i),...rest.slice(i+1)])
      }rec([],sorted);return best;
    }
    function deck(es){
      const adj=Array.from({length:n},()=>[]);
      const edge=(a,b)=>{adj[a].push(b);adj[b].push(a)};
      for(let i=1;i<n;i++)edge(i,p[i]);for(const e of es)edge(e.a,e.b);
      const cards=[];
      for(let r=0;r<n;r++){
        const d=Array(n).fill(-1), ways=Array(n).fill(0), children=Array.from({length:n},()=>[]), queue=[r];d[r]=0;ways[r]=1;
        for(let z=0;z<queue.length;z++){const v=queue[z];for(const w of adj[v]){if(d[w]<0){d[w]=d[v]+1;queue.push(w);children[v].push(w)}if(d[w]===d[v]+1)ways[w]+=ways[v]}}
        assert(queue.length===n&&ways.every(x=>x===1),"not geodetic");
        function card(v){return "("+(v===0?"P":"")+children[v].map(card).sort().join("")+")"}cards.push(card(r));
      }
      return cards.sort().join("|");
    }
    const pack=a=>a.slice().sort((x,y)=>x-y).join(",");
    const unpack=s=>s===""?[]:s.split(",").map(Number);
    const plus=(a,b)=>{const c=new Map(a);for(const [x,v] of b)c.set(x,(c.get(x)??0n)+v);return c};
    function times(a,b){const c=new Map();for(const [x,v] of a)for(const [y,w] of b){const z=[...unpack(x),...unpack(y)];if(z.length>K)continue;const s=pack(z);c.set(s,(c.get(s)??0n)+v*w)}return c}
    function scale(a,m){return new Map([...a].map(([x,v])=>[x,v*BigInt(m)]))}
    function subst(a,m){const b=new Map();for(const [s,v] of a){const t=unpack(s);if(t.length*m<=K)b.set(pack(t.flatMap(x=>Array(m).fill(x))),v)}return b}
    function div(a,m){m=BigInt(m);return new Map([...a].map(([x,v])=>{assert(v%m===0n,"Burnside nonintegral");return [x,v/m]}))}
    function dp(v){
      let f=new Map([["",1n]]);const groups=new Map();
      for(const w of ch[v]){const key=shapeKeys[w];if(!groups.has(key))groups.set(key,[]);groups.get(key).push(w)}
      for(const ws of groups.values()){
        const a=dp(ws[0]),m=ws.length;let g=a;
        if(m===2)g=div(plus(times(a,a),subst(a,2)),2);
        if(m===3)g=div(plus(plus(times(times(a,a),a),scale(times(a,subst(a,2)),3)),scale(subst(a,3),2)),6);
        f=times(f,g)
      }
      for(const c of available[v])f.set(String(c),(f.get(String(c))??0n)+1n);
      return f;
    }
    const byColor=new Map(), byDeck=new Map(), knownGraphDeck=new Map(), pairKeys=new Map();
    function examine(es){
      const col=pack(es.map(e=>e.c)), iso=encodeSet(es), mat=matrixKey(es), key=col+";"+mat;
      if(pairKeys.has(key))assert(pairKeys.get(key)===iso,"matrix did not classify orbit");else pairKeys.set(key,iso);
      if(!byColor.has(col))byColor.set(col,new Set());byColor.get(col).add(iso);
      if(!knownGraphDeck.has(iso))knownGraphDeck.set(iso,deck(es));
      const dk=knownGraphDeck.get(iso);
      if(byDeck.has(dk))assert(byDeck.get(dk)===col,"different chord multiset, same deck");else byDeck.set(dk,col);
      counters.placements++;
    }
    function visit(start,es){
      examine(es);if(es.length===K)return;
      for(let i=start;i<chords.length;i++){const e=chords[i];if(es.some(f=>{const a=lca(e.q,f.q);return a===e.q||a===f.q}))continue;visit(i+1,[...es,e])}
    }
    visit(0,[]);
    const countDP=dp(0);
    for(const [col,s] of byColor)assert(countDP.get(col)===BigInt(s.size),"DP count mismatch");
    for(const [col,c] of countDP)assert(BigInt(byColor.get(col)?.size??0)===c,"extra DP coefficient");
    assert(byDeck.size===byColor.size,"same chord multiset gives multiple decks");
    assert(pairKeys.size===knownGraphDeck.size,"one orbit gives multiple matrix keys");
    counters.trees++;counters.deckClasses+=byDeck.size;counters.orbitClasses+=knownGraphDeck.size;counters.dpCoefficients+=countDP.size;counters.labeledMatrices+=pairKeys.size;
  }
  for(const p of trees)test(p);
  // All-distinct-depth ranked hierarchy count for k=2,...,5,
  // directly enumerating ordered injections into leaves of a full binary tree.
  const hierarchyCases=[];
  for(let k=2;k<=5;k++){
    const d=k===5?3:4, n=2**d;
    const mats=new Set();
    function depthLca(a,b){let v=a^b,h=0;while(v){h++;v>>=1}return d-h}
    function walk(a,used){
      if(a.length===k){const m=[],ds=new Set();for(let i=0;i<k;i++)for(let j=i+1;j<k;j++){const v=depthLca(a[i],a[j]);m.push(v);ds.add(v)}
        if(ds.size===k-1)mats.add(m.join(","));return}
      for(let i=0;i<n;i++)if(!(used&(1<<i)))walk([...a,i],used|(1<<i))
    }
    walk([],0);let r=1,choose=1;for(let j=2;j<=k;j++)r*=j*(j-1)/2;
    if(d<k-1)choose=0;else for(let j=1;j<=k-1;j++)choose=choose*(d-j+1)/j;
    assert(mats.size===r*choose,"ranked hierarchy count");hierarchyCases.push({k,d,observed:mats.size,expected:r*choose});
  }
  return {status:"PASS",...counters,hierarchyCases};
}
console.log(JSON.stringify(parallelFiberCheck(),null,2));
