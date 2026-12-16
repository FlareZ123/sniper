#!/usr/bin/env node
'use strict';

// Exact weighted quadratic certificate for the coplanar H=4 residual.
// The accompanying proof derives K=18 or19 and class weights <=3.
// The already-published four-centered-triple census supplies the common
// nineteen-point balanced-ternary template. This script does not repeat it.
// No external packages, numerical solver, randomized choices or tolerances.

const crypto = require('node:crypto');
const mod = x => ((x % 17) + 17) % 17;
const assert = (ok, message) => { if (!ok) throw new Error(message); };
const transcript = crypto.createHash('sha256');
const Z = [];
for (let a=-1;a<=1;++a) for(let b=-1;b<=1;++b) for(let c=-1;c<=1;++c) {
  const d=-a-b-c;
  if(d>=-1 && d<=1) Z.push([a,b,c,d]);
}
assert(Z.length===19,'balanced-ternary template size');
const incidence=Z.map(z=>z.map((v,j)=>3*j+v+1));
const minimum=Array.from({length:12},(_,i)=>i%3===1?4:1);

function balancedPairCount(k,c) {
  const a=Math.floor(k/c),b=k%c;
  return ((c-b)*a*(a-1)+b*a*(a+1))/2;
}

function scalarChecks() {
  const rows=[];
  for(let k=12;k<=19;++k) {
    const b3=balancedPairCount(k,3),b4=balancedPairCount(k,4);
    assert(2*b4>=b3,'large-class local inequality');
    const lower=Math.ceil((34*b3-2*k*(k-1))/b3);
    assert(lower>=20,'large-class total defect bound');
    const remaining=k*(k-1)-4*b3;
    const parallelMaximum=Math.floor(remaining/b4);
    assert((k<13 || parallelMaximum<=4) && (k<18 || parallelMaximum<=3),
      'ordinary parallel-time bound');
    rows.push({k,b3,b4,largeClassDefectLowerBound:lower,
      remainingCollisions:remaining,parallelMaximum});
  }
  for(let c=3;c<=11;++c) {
    const f=Math.min(c,Math.ceil(47/c))-3;
    assert(6*f+balancedPairCount(11,c)>=12,'K=11 scalar exclusion');
  }
  return rows;
}

function enumerateWeights(total) {
  assert(total===50 || total===51,'unsupported total');
  const excess=51-total,deficit=57-total;
  const caps=minimum.map(x=>x+excess);
  const used=Array(12).fill(0),d=Array(19).fill(0),weights=[];
  let nodes=0;
  function visit(index,left,zeroClasses) {
    ++nodes;
    if(index===19) {
      if(left!==0 || !used.every((x,k)=>x>=minimum[k]))return;
      const m=d.map(x=>3-x);
      assert(m.reduce((s,x)=>s+x,0)===total,'weight mass');
      assert(m.filter(x=>x===0).length<=1,'support below eighteen');
      for(let coordinate=0;coordinate<4;++coordinate) {
        const rows=[0,0,0];
        for(let i=0;i<19;++i) rows[Z[i][coordinate]+1]+=m[i];
        assert(rows.every(x=>x<=17 && x>=total-34),'high-row capacity');
      }
      weights.push(m);
      return;
    }
    const maximum=Math.min(3,left,...incidence[index].map(k=>caps[k]-used[k]));
    for(let x=0;x<=maximum;++x) {
      const zeros=zeroClasses+(x===3?1:0);
      if(zeros>1)continue;
      d[index]=x;
      for(const k of incidence[index]) used[k]+=x;
      visit(index+1,left-x,zeros);
      for(const k of incidence[index]) used[k]-=x;
    }
  }
  visit(0,deficit,0);
  assert(weights.length===(total===51?21:657),'weight enumeration coverage');
  weights.forEach((m,index)=>transcript.update(JSON.stringify(['weight',total,index,m])+'\n'));
  return {weights,nodes};
}

function quadraticCoefficients(u,v) {
  const times=[0,1,u,v];
  return Z.map(z=> {
    const q=[0,0,0];
    for(let i=0;i<3;++i) {
      const other=[0,1,2].filter(j=>j!==i),j=other[0],k=other[1];
      const a=z[i]*(times[i]-times[3]);
      q[0]+=a*times[j]*times[k];
      q[1]-=a*(times[j]+times[k]);
      q[2]+=a;
    }
    return q.map(mod);
  });
}

function audit(total) {
  const {weights,nodes}=enumerateWeights(total);
  let timeSets=0,cases=0,best=null;
  const histogram={};
  for(let u=2;u<17;++u) for(let v=u+1;v<17;++v) {
    ++timeSets;
    const times=[0,1,u,v],qs=quadraticCoefficients(u,v);
    assert(new Set(qs.map(q=>q.join(','))).size===19,'quadratic interpolation injection');
    const values=Array.from({length:17},(_,t)=>qs.map(q=>mod(q[0]+q[1]*t+q[2]*t*t)));
    // Verify the exact four interpolation scalings rather than trusting the
    // coefficient-construction formula alone.
    for(let i=0;i<4;++i) {
      let scale=1;
      for(let j=0;j<4;++j) if(i!==j) scale=mod(scale*(times[i]-times[j]));
      assert(scale!==0,'distinct high times');
      for(let point=0;point<19;++point)
        assert(values[times[i]][point]===mod(scale*Z[point][i]),'high evaluation identity');
    }
    for(let index=0;index<weights.length;++index) {
      ++cases;
      const m=weights[index],defects=[];
      for(let t=0;t<17;++t) {
        const rows=Array(17).fill(0);
        for(let i=0;i<19;++i) rows[values[t][i]]+=m[i];
        let occupied=0,largest=0;
        for(const count of rows) { if(count>0)++occupied; largest=Math.max(largest,count); }
        assert(occupied>=3,'fewer than three occupied moving rows');
        defects.push(Math.max(0,Math.min(occupied,largest)-3));
      }
      const lower=defects.reduce((s,x)=>s+x,0);
      assert(times.every(t=>defects[t]===0),'unexpected positive high-slice bound');
      assert(lower>14,'unexcluded weighted quadratic configuration');
      histogram[lower]=(histogram[lower]||0)+1;
      if(best===null || lower<best.defectLowerBound)
        best={defectLowerBound:lower,highTimes:times,weightIndex:index,
          weights:m,perTimeDefects:defects};
      transcript.update(JSON.stringify(['case',total,u,v,index,defects])+'\n');
    }
  }
  assert(timeSets===105,'high-time coverage');
  assert(cases===(total===51?2205:68985),'weighted-case coverage');
  assert(best.defectLowerBound===(total===51?38:37),'minimum-defect regression');
  return {total,weightVectors:weights.length,enumerationNodes:nodes,timeSets,cases,
    minimum:best,histogram};
}

const scalar=scalarChecks();
const results=[audit(51),audit(50)];
console.log(JSON.stringify({version:1,field:17,template:Z,scalar,results,
  transcriptSHA256:transcript.digest('hex'),
  verdict:'PASS: no coplanar four-high configuration with T=50 or51 and D<=14'},null,2));
