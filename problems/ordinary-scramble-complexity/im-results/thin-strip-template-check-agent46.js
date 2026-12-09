"use strict";
/* Exact finite check of the thin-strip template lemma.
 * Standard JavaScript, runnable with Node. No packages.
 * Exhaust each small Cartesian strip coloring; independently check that every
 * monochromatic component reaches an end. For internal cuts below threshold,
 * assert the at-most-one-transition/mixed-run classification.
 */
function popcount(x) {
  let n=0;
  while(x){x &= x-1; n++;}
  return n;
}
function graphFor(r,m,edges) {
  const n=r*m, adj=Array(n).fill(0);
  for(let i=0;i<m;i++) for(const [u,v] of edges) {
    const a=i*r+u,b=i*r+v; adj[a]|=1<<b; adj[b]|=1<<a;
  }
  for(let i=0;i<m-1;i++) for(let u=0;u<r;u++) {
    const a=i*r+u,b=(i+1)*r+u; adj[a]|=1<<b; adj[b]|=1<<a;
  }
  return {adj,full:(1<<n)-1,end:((1<<r)-1)|(((1<<r)-1)<<((m-1)*r))};
}
function endRooted(word,r,g) {
  let ones=0;
  for(let i=0;i<word.length;i++) ones |= word[i]<<(i*r);
  for(const color of [ones,g.full^ones]) {
    let left=color;
    while(left) {
      let frontier=left&-left, component=0;
      while(frontier) {
        const bit=frontier&-frontier;frontier^=bit;
        if(component&bit) continue;
        component|=bit;
        const v=31-Math.clz32(bit);
        frontier |= g.adj[v]&left&~component;
      }
      if(!(component&g.end)) return false;
      left ^= component;
    }
  }
  return true;
}
function shape(word,r,k) {
  const all=(1<<r)-1, pure=[];
  let mixed=0;
  for(let i=0;i<word.length;i++) {
    if(word[i]===0||word[i]===all) pure.push(i); else mixed++;
  }
  if(mixed>=k) return false;
  if(!pure.length) return word.length<k;
  let changes=0;
  for(let i=1;i<pure.length;i++) {
    const a=pure[i-1],b=pure[i];
    if(word[a]!==word[b]) changes++;
    else if(b>a+1) return false;
  }
  return changes<=1;
}
function checkCase(name,r,edges,maxM,thresholds) {
  const q=1<<r;
  const weight=Array.from({length:q},(_,s)=>edges.reduce(
    (v,[a,b,w])=>v+((((s>>a)^(s>>b))&1)?w:0),0));
  for(let s=1;s<q-1;s++) if(weight[s]<1) throw Error("disconnected layer");
  let words=0,cheapWords=0,endRootedWords=0,thresholdChecks=0;
  for(let m=2;m<=maxM;m++) {
    const g=graphFor(r,m,edges);
    for(let id=0;id<q**m;id++) {
      words++;
      let z=id,cut=0;
      const word=[];
      for(let i=0;i<m;i++) {const s=z%q;z=Math.floor(z/q);word.push(s);cut+=weight[s];}
      for(let i=1;i<m;i++) cut+=popcount(word[i]^word[i-1]);
      const relevant=thresholds.filter(k=>cut<k);
      if(!relevant.length) continue;
      cheapWords++;
      if(!endRooted(word,r,g)) continue;
      endRootedWords++;
      for(const k of relevant) {
        if(!shape(word,r,k)) throw Error(JSON.stringify({name,m,k,word,cut}));
        thresholdChecks++;
      }
    }
  }
  return {name,r,maxM,thresholds,words,cheapWords,endRootedWords,thresholdChecks,result:"PASS"};
}
function run() {
  const cases=[
    ["single-vertex",1,[],12,[3,4,5]],
    ["K2",2,[[0,1,1]],9,[5,6,7]],
    ["P3",3,[[0,1,1],[1,2,1]],6,[7,8,9]],
    ["K3",3,[[0,1,1],[1,2,1],[0,2,1]],6,[7,8,9]],
    ["weighted-P3",3,[[0,1,2],[1,2,3]],5,[7,8,9]]
  ].map(args=>checkCase(...args));
  return {claim:"cheap end-rooted strip words have one free position",
    cases,totalWords:cases.reduce((s,x)=>s+x.words,0),
    totalThresholdChecks:cases.reduce((s,x)=>s+x.thresholdChecks,0),result:"PASS"};
}
if(typeof module!=="undefined"&&require.main===module) console.log(JSON.stringify(run(),null,2));
