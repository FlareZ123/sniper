#!/usr/bin/env node
"use strict";

// Exact direct checks of Agent 42's heterogeneous-corona theorem.
// Run with Node.js. No dependencies or numeric approximations are used.
function runHeterogeneousCoronaChecks() {
  function pc(x) { let c=0; for(;x;x&=x-1)c++; return c; }
  function graph(n, edges) {
    const a=Array(n).fill(0);
    for(const [u,v] of edges){ a[u]|=1<<v; a[v]|=1<<u; }
    return a;
  }
  function complete(n) {
    return Array.from({length:n},(_,v)=>((1<<n)-1)^(1<<v));
  }
  const types=[
    graph(1,[]),graph(2,[]),complete(2),graph(3,[]),
    graph(3,[[0,1]]),graph(3,[[0,1],[1,2]]),complete(3)
  ];
  function build(base, hs) {
    const n=base.length, a=base.concat(Array(hs.reduce((s,h)=>s+h.length,0)).fill(0));
    const offsets=[]; let offset=n;
    for(let v=0;v<n;v++){
      offsets.push(offset);
      for(let j=0;j<hs[v].length;j++){
        a[offset+j]=(hs[v][j]<<offset)|(1<<v);
        a[v]|=1<<(offset+j);
      }
      offset+=hs[v].length;
    }
    if(a.length>=31)throw Error("Bit-mask order limit exceeded");
    return {a, offsets};
  }
  function parameters(base, hs) {
    const m=hs.map(h=>h.length), q=Math.min(...m), d=base.map(pc);
    const universal=hs.map(h=>h.map((row,i)=>pc(row)===h.length-1?i:-1).filter(i=>i>=0));
    let U=Infinity;
    for(let v=0;v<base.length;v++)
      if(universal[v].length<m[v]) U=Math.min(U,universal[v].length+1);
    const qualifies=base.map((row,v)=>base.some((_,w)=>(row&(1<<w))&&d[w]+m[w]>=d[v]));
    const epsilon=base.some((_,v)=>m[v]===q&&qualifies[v])?0:1;
    return {m,q,d,universal,U,qualifies,epsilon,s:Math.min(U,q+epsilon)};
  }
  function combos(n,k,callback) {
    function rec(start,left,mask) {
      if(left===0)return callback(mask);
      for(let v=start;v<=n-left;v++)
        if(rec(v+1,left-1,mask|(1<<v)))return true;
      return false;
    }
    return rec(0,k,0);
  }
  // Returns -1, 0, or 1 according as the actual gamma is below, equal
  // to, or above k. This does not use any corona structure.
  function compareGamma(a,remain,k) {
    const vertices=[], deg=a.map(row=>pc(row&remain));
    for(let v=0;v<a.length;v++)if(remain&(1<<v))vertices.push(v);
    const coverSet=new Set();
    for(const v of vertices){
      let cover=1<<v;
      for(const w of vertices)
        if((a[v]&(1<<w))&&deg[v]>=deg[w])cover|=1<<w;
      coverSet.add(cover);
    }
    const covers=[...coverSet];
    const byVertex=Array(a.length).fill(null).map(()=>[]);
    for(const c of covers)for(const v of vertices)if(c&(1<<v))byVertex[v].push(c);
    const memo=new Map();
    function hasDom(uncovered,budget) {
      if(uncovered===0)return true;
      if(budget===0)return false;
      const key=uncovered+":"+budget;
      if(memo.has(key))return memo.get(key);
      let v=-1;
      for(const w of vertices)if((uncovered&(1<<w))&&(v<0||byVertex[w].length<byVertex[v].length))v=w;
      const options=byVertex[v].slice().sort((x,y)=>pc(y&uncovered)-pc(x&uncovered));
      for(const cover of options)if(hasDom(uncovered&~cover,budget-1)){memo.set(key,true);return true;}
      memo.set(key,false);return false;
    }
    if(k>0&&hasDom(remain,k-1))return -1;
    return hasDom(remain,k)?0:1;
  }
  function predictedCritical(base, hs, offsets, p) {
    const expected=new Map(), n=base.length;
    const privateMask=v=>((1<<p.m[v])-1)<<offsets[v];
    for(let v=0;v<n;v++){
      // Every upward minimum set deletes a base and its original universals.
      if(p.universal[v].length<p.m[v]&&p.universal[v].length+1===p.s){
        let mask=1<<v;
        for(const j of p.universal[v])mask|=1<<(offsets[v]+j);
        expected.set(mask,1);
      }
      if(p.s===p.q&&p.m[v]===p.q&&p.qualifies[v])
        expected.set(privateMask(v),-1);
      if(p.s!==p.q+1)continue;
      if(p.m[v]===p.q+1&&p.qualifies[v])
        expected.set(privateMask(v),-1);
      if(p.m[v]!==p.q)continue;
      expected.set(privateMask(v)|(1<<v),-1);
      for(let w=0;w<n;w++)if(base[v]&(1<<w)){
        let witness=false;
        for(let y=0;y<n;y++)
          if(y!==w&&(base[v]&(1<<y))&&!(base[w]&(1<<y))&&p.d[y]+p.m[y]===p.d[v]-1)witness=true;
        if(witness)expected.set(privateMask(v)|(1<<w),-1);
      }
    }
    return expected;
  }
  const result={graphs_checked:0,deletions_checked:0,classified_minimum_sets:0,
    maximum_graph_order:0,stability_histogram:{},targeted_cases:[],result:"PASS"};
  function check(base,hs,label) {
    const n=base.length,{a,offsets}=build(base,hs),p=parameters(base,hs);
    const full=(1<<a.length)-1, expected=predictedCritical(base,hs,offsets,p);
    if(compareGamma(a,full,n)!==0)throw Error("Initial gamma failed: "+label);
    let count=0;
    for(let size=1;size<=p.s;size++)
      combos(a.length,size,removed=>{
        const actual=compareGamma(a,full^removed,n);
        result.deletions_checked++;
        const prediction=size===p.s?(expected.get(removed)||0):0;
        if(actual!==prediction)throw Error(JSON.stringify({label,size,removed,actual,prediction,p}));
        if(actual!==0)count++;
        return false;
      });
    if(count!==expected.size||count===0)throw Error("Minimum-set count failed: "+label);
    result.graphs_checked++;result.classified_minimum_sets+=count;
    result.maximum_graph_order=Math.max(result.maximum_graph_order,a.length);
    result.stability_histogram[p.s]=(result.stability_histogram[p.s]||0)+1;
    return {label,order:a.length,stability:p.s,minimum_critical_sets:count};
  }
  // Every labeled base of order 1..3 and every tuple of private
  // isomorphism types of orders 1..3 (all seven types).
  for(let n=1;n<=3;n++){
    const pairs=[];for(let u=0;u<n;u++)for(let v=u+1;v<n;v++)pairs.push([u,v]);
    for(let em=0;em<(1<<pairs.length);em++){
      const base=graph(n,pairs.filter((_,i)=>em&(1<<i)));
      for(let code=0;code<7**n;code++){
        let t=code;const hs=[];
        for(let v=0;v<n;v++){hs.push(types[t%7]);t=Math.floor(t/7);}
        check(base,hs,"base"+n+"-"+em+"-private"+code);
      }
    }
  }
  // High-degree minimum modules exercise epsilon=1 and the
  // degree-drop critical sets, absent from the smallest bases.
  for(const q of [1,2])for(const r of [q+2,q+3,q+4]){
    const base=graph(r+1,Array.from({length:r},(_,i)=>[0,i+1]));
    const hs=[complete(q),...Array.from({length:r},()=>complete(q+1))];
    result.targeted_cases.push(check(base,hs,"star-q"+q+"-r"+r));
  }
  return result;
}
console.log(JSON.stringify(runHeterogeneousCoronaChecks(), null, 2));
