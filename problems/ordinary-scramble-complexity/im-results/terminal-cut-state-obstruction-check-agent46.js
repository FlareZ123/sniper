"use strict";
/* Full terminal-cut tables and exact displayed-egg cut minima.
 * No packages. Run with Node, or call run() in a standard V8 runtime.
 */
function popcount(x) {
  let n=0; while(x){x&=x-1;n++;} return n;
}
function build(p,strong) {
  const edges=[], n=2*p+2;
  for(let i=1;i<=p;i++) edges.push([0,i,2],[i,p+i,1]);
  if(strong) {
    for(let i=1;i<=p;i++) for(let j=i+1;j<=p;j++)
      edges.push([p+i,p+j,p+1]);
    edges.push([p+1,2*p+1,1]);
  } else {
    for(let i=1;i<=p;i++) edges.push([p+i,2*p+1,1]);
  }
  return {p,n,edges,strong};
}
function capacity(mask,edges) {
  let value=0;
  for(const [u,v,w] of edges) if(((mask>>>u)^(mask>>>v))&1) value+=w;
  return value;
}
function terminalTable(g) {
  const p=g.p, table=Array(1<<p).fill(Infinity);
  const network=g.edges.filter(([u,v])=>u!==0&&v!==0);
  const assignments=1<<(g.n-1), terminals=(1<<p)-1;
  for(let x=0;x<assignments;x++) {
    const mask=x<<1, S=x&terminals;
    const c=capacity(mask,network);
    if(c<table[S]) table[S]=c;
  }
  for(let S=0;S<table.length;S++) {
    const s=popcount(S), expected=Math.min(s,p-s);
    if(table[S]!==expected) throw Error(JSON.stringify({p,strong:g.strong,S,actual:table[S],expected}));
  }
  return {table,assignments};
}
function witnessCut(g,eggs) {
  const full=(1<<g.n)-1, half=1<<(g.n-1);
  let min=Infinity, witness=null, separating=0;
  for(let x=0;x<half;x++) {
    const mask=(x<<1)|1;
    if(mask===full) continue;
    let left=false,right=false;
    for(const egg of eggs) {
      if((egg&mask)===egg) left=true;
      if((egg&(full^mask))===egg) right=true;
    }
    if(!left||!right) continue;
    separating++;
    const c=capacity(mask,g.edges);
    if(c<min) {min=c;witness=mask;}
  }
  return {minimum:min,witnessMask:witness,cutsExamined:half-1,separatingCuts:separating};
}
function run() {
  const cases=[];
  for(let p=3;p<=8;p++) {
    const weak=build(p,false), strong=build(p,true);
    const wt=terminalTable(weak), st=terminalTable(strong);
    if(JSON.stringify(wt.table)!==JSON.stringify(st.table)) throw Error("terminal mismatch");
    const weakEggs=Array.from({length:p+1},(_,i)=>1<<i);
    const strongEggs=[1,...Array.from({length:p},(_,i)=>(1<<(i+1))|(1<<(p+i+1)))];
    const wc=witnessCut(weak,weakEggs),sc=witnessCut(strong,strongEggs);
    if(wc.minimum!==3||sc.minimum!==p+1) throw Error("egg-cut mismatch");
    let union=0;
    for(const egg of strongEggs) {
      if(union&egg) throw Error("witness eggs overlap");
      union|=egg;
    }
    for(let i=1;i<=p;i++) {
      const branch=(1<<i)|(1<<(p+i));
      if(popcount(branch)!==2||capacity(branch,weak.edges)!==3) throw Error("weak branch mismatch");
    }
    const region=((1<<weak.n)-1)^((1<<(p+1))-1);
    if(popcount(region)!==p+1||capacity(region,weak.edges)!==p||
       capacity(region,strong.edges)!==p) throw Error("interface mismatch");
    cases.push({
      p,verticesEach:weak.n,removedVerticesEach:p+1,boundaryEdgesEach:p,
      terminalSubsets:1<<p,assignmentsPerTerminalTable:wt.assignments,
      terminalFunction:"min(|S|,p-|S|)",terminalTablesEqual:true,
      weakDirectedWitness:wc,strongDirectedWitness:sc,
      predictedWeakScramble:3,predictedStrongScramble:p+1,
      upperBounds:"analytic proofs; verifier checks displayed weak branch and interface data",
      result:"PASS"
    });
  }
  return {claim:"terminal cut functions do not determine ordinary or retained-side-directed scramble order",
    cases,totalTerminalAssignments:cases.reduce((s,x)=>s+2*x.assignmentsPerTerminalTable,0),
    totalWitnessCuts:cases.reduce((s,x)=>s+x.weakDirectedWitness.cutsExamined+x.strongDirectedWitness.cutsExamined,0),
    result:"PASS"};
}
if(typeof module!=="undefined"&&require.main===module) console.log(JSON.stringify(run(),null,2));
