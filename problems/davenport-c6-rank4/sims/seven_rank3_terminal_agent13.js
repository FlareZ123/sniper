"use strict";
/*
Agent13, 2026-12-14. Seven residual rank-three-AB terminal certificate.
Run: node seven_rank3_terminal_agent13.js
This is a finite premise/scalar certificate for the accompanying proof.
It does not replay the 134-tuple initial census, the 490 common-C-space
terminal, or the unique-C-rank4 terminal. Those are explicit upstream inputs.
All replacement domains retain every vector of F5^4 and every singleton span.
No cubic rank assumption, pair DFS, root-realizability search, or replacement
closure from A32 is imported.
*/
const P=5,inverse=[0,1,3,2,4];
const mod=x=>((x%5)+5)%5;
const dec=(d,n)=>Array.from({length:d},()=>{const r=n%5;n=Math.floor(n/5);return r;});

class Linear {
  constructor(n){this.n=n;this.p=Array(n);this.rank=0;this.ok=true;}
  add(a){
    if(!this.ok)return false;
    for(let j=0;j<this.n;j++)if(a[j]){
      if(!this.p[j]){
        const v=inverse[a[j]];
        for(let k=j;k<=this.n;k++)a[k]=mod(a[k]*v);
        this.p[j]=a;this.rank++;return true;
      }
      const v=a[j],b=this.p[j];
      for(let k=j;k<=this.n;k++)a[k]=mod(a[k]-v*b[k]);
    }
    return this.ok=a[this.n]===0;
  }
}
function rref(m,ncols=m[0].length){
  m=m.map(r=>r.slice());let rank=0;
  for(let col=0;col<ncols&&rank<m.length;col++){
    let p=rank;while(p<m.length&&!m[p][col])p++;
    if(p===m.length)continue;
    [m[p],m[rank]]=[m[rank],m[p]];
    const s=inverse[m[rank][col]];m[rank]=m[rank].map(v=>mod(v*s));
    for(let i=0;i<m.length;i++)if(i!==rank&&m[i][col]){
      const t=m[i][col];m[i]=m[i].map((v,j)=>mod(v-t*m[rank][j]));
    }rank++;
  }return {m,rank};
}

function cubicSlots(d){
  let out=[],idx=Array.from({length:d},()=>Array.from({length:d},()=>Array(d)));
  for(let i=0;i<d;i++)for(let j=i;j<d;j++)for(let k=j;k<d;k++){
    const n=out.length;out.push([i,j,k]);
    for(const a of [[i,j,k],[i,k,j],[j,i,k],[j,k,i],[k,i,j],[k,j,i]])idx[a[0]][a[1]][a[2]]=n;
  }return {out,idx};
}

function physicalMoment(slots){
 const labels=slots.length===8?[slots[0],slots[0],slots[1],slots[1],slots[2],slots[2],slots[3],slots[3],...slots.slice(4)]:slots.flatMap(x=>[x,x]);
 const c=Array(4).fill(0);for(const y of labels)for(let k=0;k<4;k++)c[k]=mod(c[k]+3*y[k]);
 const {out}=cubicSlots(4),s=new Linear(24);
 for(let mask=0;mask<4096;mask++){
  let xor=0;for(let j=0;j<12;j++)if(mask>>j&1)xor^=j+4;if(xor)continue;
  const x=c.slice();for(let j=0;j<12;j++)if(mask>>j&1)for(let k=0;k<4;k++)x[k]=mod(x[k]-labels[j][k]);
  const a=Array(25).fill(0);out.forEach(([i,j,k],t)=>a[t]=mod((i===k?1:i===j||j===k?3:6)*x[i]*x[j]*x[k]));
  for(let k=0;k<4;k++)a[20+k]=x[k];a[24]=mask===0?1:mask===4095?4:0;
  if(!s.add(a))throw Error("physical centered system inconsistent");
 }return s;
}

function forcedCubic(s,y){
 const {out}=cubicSlots(4),a=Array(25).fill(0);
 out.forEach(([i,j,k],t)=>a[t]=mod((i===k?1:i===j||j===k?3:6)*y[i]*y[j]*y[k]));
 for(let i=0;i<24;i++)if(a[i]&&s.p[i]){
  const z=a[i];for(let j=i;j<25;j++)a[j]=mod(a[j]-z*s.p[i][j]);
 }
 return a.slice(0,24).some(x=>x)?null:mod(-a[24]);
}

function monomialsTo(degree){
 const ex=[];for(let a=0;a<=degree;a++)for(let b=0;b<=degree-a;b++)for(let c=0;c<=degree-a-b;c++)for(let d=0;d<=degree-a-b-c;d++)ex.push([a,b,c,d]);
 return ex;
}

function parameterize(s){
 const free=[];for(let i=0;i<s.n;i++)if(!s.p[i])free.push(i);
 const f=free.length,forms=Array(s.n);
 for(let i=s.n-1;i>=0;i--){
  const v=Array(f+1).fill(0);
  if(!s.p[i])v[free.indexOf(i)]=1;
  else{v[f]=s.p[i][s.n];for(let j=i+1;j<s.n;j++)if(s.p[i][j])for(let k=0;k<=f;k++)v[k]=mod(v[k]-s.p[i][j]*forms[j][k]);}
  forms[i]=v;
 }return {f,forms};
}

function punctureDomain(tuple,g){
 const slots=tuple.map(z=>dec(4,z)),labels=[slots[0],slots[0],slots[1],slots[1],slots[2],slots[2],slots[3],slots[3],...slots.slice(4)];
 const ex=monomialsTo(3),idx=new Map(ex.map((a,i)=>[a.join(),i])),base=new Linear(ex.length),sum=Array(4).fill(0);
 const value=(e,v)=>e.reduce((s,d,i)=>mod(s*v[i]**d),1);
 for(let i=0;i<12;i++)if(i!==g)for(let k=0;k<4;k++)sum[k]=mod(sum[k]+labels[i][k]);
 for(let mask=0;mask<4096;mask++){
  if(mask>>g&1)continue;let xor=0;for(let j=0;j<12;j++)if(mask>>j&1)xor^=j+4;if(xor)continue;
  const point=Array(4).fill(0);for(let j=0;j<12;j++)if(mask>>j&1)for(let k=0;k<4;k++)point[k]=mod(point[k]-labels[j][k]);
  const row=ex.map(e=>value(e,point));row.push(mask===0?1:0);if(!base.add(row))throw Error("absent system inconsistent");
 }
 const {f,forms}=parameterize(base),result=[];
 const reduced=coeff=>{
  const r=Array(f+1).fill(0);
  for(let i=0;i<35;i++)if(coeff[i])for(let j=0;j<=f;j++)r[j]=mod(r[j]+coeff[i]*forms[i][j]);
  r[f]=mod(-r[f]);return r;
 };
 for(let z=0;z<625;z++){
  const zz=dec(4,z),center=sum.map((v,i)=>mod(-3*(v+zz[i]))),s=new Linear(f);let okay=true;
  for(let j=0;j<35;j++)if(ex[j].reduce((a,b)=>a+b,0)===2){
   const coeff=Array(35).fill(0);coeff[j]=1;
   for(let i=0;i<4;i++){const e=ex[j].slice();e[i]++;coeff[idx.get(e.join())]=mod(coeff[idx.get(e.join())]+e[i]*center[i]);}
   if(!s.add(reduced(coeff))){okay=false;break;}
  }
  if(okay&&s.add(reduced(ex.map(e=>value(e,center)))))result.push(z);
 }
 return {g,baseRank:base.rank,free:f,domain:result};
}

function supportRectangles(record){
 const left=record.domains[0].domain,right=record.domains[1].domain,[li,ri]=record.variable;
 const edge=left.map(()=>right.map(()=>false));
 for(let i=0;i<left.length;i++)for(let j=0;j<right.length;j++){
  const t=record.tuple.slice();t[4+li]=left[i];t[4+ri]=right[j];
  try{physicalMoment(t.map(z=>dec(4,z)));edge[i][j]=true;}catch(e){if(!String(e).includes("inconsistent"))throw e;}
 }
 const initLeft=left.indexOf(record.tuple[4+li]),initRight=right.indexOf(record.tuple[4+ri]),sets=new Map();
 for(let mask=0;mask<2**left.length;mask++)if(mask>>initLeft&1){
  const rids=right.map((_,j)=>j).filter(j=>left.every((_,i)=>!(mask>>i&1)||edge[i][j]));
  if(!rids.includes(initRight))continue;
  const lids=left.map((_,i)=>i).filter(i=>rids.every(j=>edge[i][j]));
  const key=lids.join()+"/"+rids.join();if(sets.has(key))continue;
  const l=lids.map(i=>left[i]),r=rids.map(i=>right[i]),points=[record.tuple[4+record.fixed[0]],...l,...r].map(z=>dec(4,z));
  sets.set(key,{left:l,right:r,rank:rref(points).rank});
 }
 return {tuple:record.tuple,k:record.k,fixed:record.fixed,variable:record.variable,edges:edge.reduce((s,r)=>s+r.filter(x=>x).length,0),rectangles:[...sets.values()]};
}

const EXPECTED_GRAPHS=[{"tuple":[1,5,25,31,125,552,30,30],"k":0,"fixed":[2,3],"variable":[0,1],"edges":33,"rectangles":[{"left":[26,125],"right":[26,125,307,354,453,489,552],"rank":4},{"left":[26,125,260,354,406,453,552],"right":[26,552],"rank":4},{"left":[26,125,354,453,552],"right":[26,125,354,453,552],"rank":3}]},{"tuple":[1,5,25,31,125,307,30,30],"k":0,"fixed":[2,3],"variable":[0,1],"edges":27,"rectangles":[{"left":[26,125],"right":[26,125,307,354,453,489,552],"rank":4},{"left":[26,125,244,307,395,541,588],"right":[26,307],"rank":4},{"left":[26,125,307],"right":[26,125,307],"rank":4},{"left":[26,125,541],"right":[26,307,489],"rank":4},{"left":[26,125,588],"right":[26,307,453],"rank":4}]},{"tuple":[1,5,25,31,125,453,30,30],"k":0,"fixed":[2,3],"variable":[0,1],"edges":34,"rectangles":[{"left":[26,125],"right":[26,125,307,354,453,489,552],"rank":4},{"left":[26,125,208,354,453,552,588],"right":[26,453],"rank":4},{"left":[26,125,354,453,552],"right":[26,125,354,453,552],"rank":3},{"left":[26,125,588],"right":[26,307,453],"rank":4}]}];
const EXPECTED_LARGE=[{"tuple":[1,5,25,31,125,26,30,30],"domains":[{"g":8,"size":501,"insideAB":[26],"outsideABcount":500},{"g":9,"size":7,"insideAB":[26],"outsideABcount":6},{"g":10,"size":14,"insideAB":[30],"outsideABcount":13},{"g":11,"size":14,"insideAB":[30],"outsideABcount":13}]},{"tuple":[1,5,25,106,125,101,105,105],"domains":[{"g":8,"size":501,"insideAB":[101],"outsideABcount":500},{"g":9,"size":9,"insideAB":[29,101],"outsideABcount":7},{"g":10,"size":12,"insideAB":[105],"outsideABcount":11},{"g":11,"size":12,"insideAB":[105],"outsideABcount":11}]},{"tuple":[1,5,25,46,125,26,105,105],"domains":[{"g":8,"size":501,"insideAB":[26],"outsideABcount":500},{"g":9,"size":7,"insideAB":[26],"outsideABcount":6},{"g":10,"size":7,"insideAB":[105],"outsideABcount":6},{"g":11,"size":7,"insideAB":[105],"outsideABcount":6}]},{"tuple":[1,5,25,46,26,26,125,105],"domains":[{"g":8,"size":7,"insideAB":[26],"outsideABcount":6},{"g":9,"size":7,"insideAB":[26],"outsideABcount":6},{"g":10,"size":501,"insideAB":[105],"outsideABcount":500},{"g":11,"size":9,"insideAB":[45,105],"outsideABcount":7}]}];
const SMALL=EXPECTED_GRAPHS.map(r=>r.tuple);
const LARGE=EXPECTED_LARGE.map(r=>r.tuple);
const EXPECTED_DIAG=[[4,4,4,3,1],[null,null,null,null,1],[null,null,null,null,1]];
function assert(ok,label){if(!ok)throw Error(label);}
function equal(a,b,label){assert(JSON.stringify(a)===JSON.stringify(b),label);}
function capacityPatterns(domain,marked){
  // The proof shows equality in the exterior deficit inequality forces these
  // literal multiplicities: seven in one projection class (all splits kept),
  // or two fourfold values plus one.
  const out=[],tMarked=Math.floor(marked/125);
  const same=domain.filter(z=>Math.floor(z/125)===tMarked);
  assert(tMarked>0&&same.length>=1&&same.length<=2,"marked nonzero projection class");
  if(same.length===1)out.push({m:3,counts:[[marked,7]]});
  else for(let n=0;n<=7;n++){
    const counts=[[same[0],n],[same[1],7-n]].filter(([,count])=>count>0);
    if(counts.some(([z])=>z===marked))out.push({m:3,counts});
  }
  for(let i=0;i<domain.length;i++)for(let j=i+1;j<domain.length;j++){
    const t=Math.floor(domain[i]/125);
    if(!t||t!==Math.floor(domain[j]/125))continue;
    for(const z of domain)if(Math.floor(z/125)!==t&&[domain[i],domain[j],z].includes(marked))
      out.push({m:4,counts:[[domain[i],4],[domain[j],4],[z,1]]});
  }return out;
}
function variableTotal(left,right){
  const out=[0,0,0,0];
  for(const [z,n] of [...left.counts,...right.counts]){
    const v=dec(4,z);for(let j=0;j<4;j++)out[j]=mod(out[j]+n*v[j]);
  }return out;
}
function constantProfiles(tuple,caps,ccap,left,right){
  const variable=variableTotal(left,right),out=[];
  for(let a=0;a<=caps[0];a++)for(let b=0;b<=caps[1];b++)
  for(let c=0;c<=caps[2];c++)for(let d=0;d<=caps[3];d++)for(let e=0;e<=ccap;e++){
    const ns=[a,b,c,d,e];if(a+b+c+d+e+left.m+right.m!==13)continue;
    const sum=variable.slice();
    for(let i=0;i<5;i++){
      const v=dec(4,i<4?tuple[i]:30);
      for(let j=0;j<4;j++)sum[j]=mod(sum[j]+2*(ns[i]+1)*v[j]);
    }
    if(sum.every(x=>x===0))out.push(ns);
  }return out;
}
function run(){
  const raw=[],smallReports=[],largeReports=[];let rankChecks=0,graphTests=0;
  for(let index=0;index<SMALL.length;index++){
    const tuple=SMALL[index],slots=tuple.map(z=>dec(4,z));
    const q=physicalMoment(slots),diagonal=[...tuple.slice(0,4),30].map(z=>forcedCubic(q,dec(4,z)));
    equal(diagonal,EXPECTED_DIAG[index],"forced constant diagonals");
    const domains=[8,9,10,11].map(g=>punctureDomain(tuple,g));raw.push({tuple,domains});
    const C=tuple.slice(4),W=C.map(z=>dec(4,z));
    const outside=domains.map(d=>d.domain.filter(z=>rref([...W,dec(4,z)]).rank>3));
    if(index===1){
      equal(domains[2].domain,[30],"307 C2 constant");equal(domains[3].domain,[30],"307 C3 constant");
    }else{
      equal(outside.slice(2),[[],[]],"repeated-pair domains stay in initial C space");
      for(let i=0;i<2;i++)for(const y of outside[i])for(let j=2;j<4;j++)for(const z of domains[j].domain)if(z!==30){
        const changed=C.slice();changed[i]=y;changed[j]=z;
        assert(rref(changed.map(v=>dec(4,v))).rank===4,"two changes force C rank four");rankChecks++;
      }
    }
    const graph=supportRectangles({tuple,k:0,fixed:[2,3],variable:[0,1],domains:domains.slice(0,2)});
    equal(graph,EXPECTED_GRAPHS[index],"complete maximal support rectangles");
    graphTests+=domains[0].domain.length*domains[1].domain.length;
    const caps=diagonal.slice(0,4).map(x=>x!==null&&x!==0?1:2),ccap=diagonal[4]?1:2;
    const branches=[];
    for(const rectangle of graph.rectangles)if(rectangle.rank===4){
      for(const D of [rectangle.left,rectangle.right])for(let t=1;t<5;t++)
        assert(D.filter(z=>Math.floor(z/125)===t).length<=2,"two labels per nonzero projection class");
      const lefts=capacityPatterns(rectangle.left,tuple[4]),rights=capacityPatterns(rectangle.right,tuple[5]);
      for(const left of lefts)for(const right of rights){
        const total=variableTotal(left,right);if(total[3])continue;
        const profiles=constantProfiles(tuple,caps,ccap,left,right);
        if(index===0)assert(profiles.length===0,"552 mass contradiction");
        for(const ns of profiles)equal(ns,[2,2,1,1,0],"unique constant-pool profile");
        branches.push({left,right,total,profiles});
      }
    }
    smallReports.push({tuple,diagonal,rectangles:graph.rectangles.length,branches});
  }
  equal(rankChecks,64,"rank-four geometric checks");equal(graphTests,147,"support graph tests");
  equal(smallReports.slice(1).map(r=>r.branches.length),[1,1],"307 and453 exterior-total patterns");
  for(let i=0;i<LARGE.length;i++){
    const tuple=LARGE[i],domains=[8,9,10,11].map(g=>punctureDomain(tuple,g));raw.push({tuple,domains});
    const report={tuple,domains:domains.map(d=>({g:d.g,size:d.domain.length,insideAB:d.domain.filter(z=>z<125),outsideABcount:d.domain.filter(z=>z>=125).length}))};
    equal(report,EXPECTED_LARGE[i],"large-domain AB slices");
    const inside=report.domains.flatMap(d=>d.insideAB).map(z=>dec(4,z));
    assert(rref(inside).rank===2,"inside C values span a plane in AB space");
    assert(tuple.slice(4).filter(z=>z>=125).length===1,"exactly one initial exterior singleton");
    largeReports.push(report);
  }
  // The common surviving pool profile contains this proper zero subset.
  const take=[6,4,4,4,2],labels=[1,5,25,31,30],sum=[0,0,0,0];
  for(let i=0;i<5;i++)for(let j=0;j<4;j++)sum[j]=mod(sum[j]+take[i]*dec(4,labels[i])[j]);
  equal(sum,[0,0,0,0],"twenty-term odd zero");
  equal(take.reduce((a,b)=>a+b,0),20,"proper subset length");
  for(let m=0;m<=2;m++){
    const counts=[2*m+1,2*(2-m)+1];
    let found=false;
    for(let a=0;a<=counts[0];a+=2)for(let b=0;b<=counts[1];b+=2)if(a+b===4)found=true;
    assert(found,"four even-selected copies of label5 under every original distribution");
  }
  equal((4^5)^(8^9)^(10^11)^(14^15),0,"four complete pools have binary zero");
  return {summary:{rawPunctures:28,smallSupportGraphTests:graphTests,smallMaximalRectangles:smallReports.reduce((n,r)=>n+r.rectangles,0),rankFourGeometryChecks:rankChecks,largeInsidePlanes:4,remainingConstantProfiles:smallReports.flatMap(r=>r.branches.flatMap(b=>b.profiles)).length,properZeroLength:20},smallReports,largeReports,raw};
}
const report=run();
if(typeof console==="object"&&console.log){
  const detailed=typeof process==="object"&&Array.isArray(process.argv)&&process.argv.includes("--emit-details");
  console.log(JSON.stringify(detailed?report:report.summary,null,2));
}
