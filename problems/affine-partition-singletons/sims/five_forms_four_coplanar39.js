#!/usr/bin/env node
'use strict';

// Exact certificate for the four-coplanar branch of five high forms over F17.
// No random choices, floating point approximations, external packages, or SAT
// solver. Every asserted graph upper bound is checked by twelve literal,
// vertex-disjoint forbidden pairs. See the accompanying mathematical note.

const crypto = require('node:crypto');
const P = 17;
const INV = [0,1,9,6,13,7,3,5,15,2,12,14,10,4,11,8,16];
const mod = x => ((x % P) + P) % P;
const assert = (ok, message) => { if (!ok) throw new Error(message); };
const transcript = crypto.createHash('sha256');
let matchingCertificates = 0;

function convolution(v, triple) {
  const out = Array(P).fill(0);
  for (let i=0; i<P; ++i) for (const a of triple) out[(i+a)%P] += v[i];
  return out;
}

function isCenteredAP(a) {
  return a.includes(0) && a.reduce((x,y)=>x+y,0)%P === 0;
}

function listRecoveryCensus() {
  const triples = [];
  for (let a=0; a<P; ++a) for (let b=a+1; b<P; ++b)
    for (let c=b+1; c<P; ++c) if ((a+b+c)%P === 0) triples.push([a,b,c]);
  assert(triples.length===40, 'centered triple count');
  const maximumHistogram = {};
  let multisets=0, nineteenLevels=0, sixteenLevels=0;
  for (let i=0; i<40; ++i) for (let j=i; j<40; ++j)
    for (let k=j; k<40; ++k) for (let l=k; l<40; ++l) {
      ++multisets;
      const ids=[i,j,k,l], sets=ids.map(t=>triples[t]);
      let v=Array(P).fill(0); v[0]=1;
      for (const a of sets) v=convolution(v,a);
      const maximum=Math.max(...v);
      maximumHistogram[maximum]=(maximumHistogram[maximum]||0)+1;
      for (let level=0; level<P; ++level) {
        const n=v[level];
        assert(n<=19, 'four-triple maximum exceeds nineteen');
        if (n>16) {
          assert(n===19 && level===0 && i===j && j===k && k===l &&
            isCenteredAP(sets[0]), 'unclassified large four-triple fibre');
          ++nineteenLevels;
        } else if (n===16) {
          ++sixteenLevels;
          const marginal=sets.map(()=>[0,0,0]);
          let found=0;
          for(let a=0;a<3;++a)for(let b=0;b<3;++b)
            for(let c=0;c<3;++c)for(let d=0;d<3;++d) {
              const js=[a,b,c,d];
              if(js.reduce((sum,z,t)=>sum+sets[t][z],0)%P!==level)continue;
              ++found;for(let t=0;t<4;++t)++marginal[t][js[t]];
            }
          assert(found===16 && Math.max(...marginal.flat())>=7,
            'sixteen-point fibre lacks seven-point marginal');
        }
      }
    }
  assert(multisets===123410 && nineteenLevels===8 && sixteenLevels===32,
    'list-recovery census coverage');
  return {centeredTriples:40,multisets,maximumHistogram,nineteenLevels,sixteenLevels};
}

function direction(v) {
  const first=v.find(x=>x!==0);
  assert(first!==undefined, 'zero difference');
  return v.map(x=>x*INV[first]%P);
}

function highValues(v) { return [...v,mod(v[0]+v[1]+v[2])]; }

function makeTemplate(c) {
  const points=[];
  for(let x=-1;x<=1;++x)for(let y=-1;y<=1;++y)for(let z=-1;z<=1;++z)
    if(Math.abs(x+y+z)<=1)for(const w of [0,1,c])points.push([mod(x),mod(y),mod(z),w]);
  assert(points.length===57, 'template size');
  const map=new Map();
  for(let i=0;i<57;++i)for(let j=i+1;j<57;++j) {
    const v=direction(points[j].map((x,k)=>mod(x-points[i][k]))),key=v.join(',');
    if(!map.has(key))map.set(key,{v,edges:[],zeros:highValues(v).filter(x=>x===0).length});
    map.get(key).edges.push([i,j]);
  }
  const dirs=[...map.values()];
  for(const d of dirs) {
    const adjacency=points.map(()=>[]);
    for(const [i,j] of d.edges){adjacency[i].push(j);adjacency[j].push(i);}
    const seen=Array(57).fill(false),pairs=[];
    for(let i=0;i<57;++i)if(!seen[i]) {
      const stack=[i],component=[];seen[i]=true;
      while(stack.length){const u=stack.pop();component.push(u);
        for(const v of adjacency[u])if(!seen[v]){seen[v]=true;stack.push(v);}}
      for(let j=0;j+1<component.length;j+=2)pairs.push([component[j],component[j+1]]);
    }
    // Components are intersections with affine lines and hence cliques;
    // check the actual selected pairs rather than relying on that assertion.
    for(const [i,j] of pairs)assert(direction(points[j].map((x,k)=>mod(x-points[i][k]))).join(',')===d.v.join(','),
      'line matching contains a nonedge');
    d.pairs=pairs;d.match=pairs.length;
  }
  return {c,points,dirs,good:dirs.filter(d=>d.zeros>=2&&d.match>=12)};
}

function inverse4(matrix) {
  const r=matrix.map((row,i)=>[...row,...Array.from({length:4},(_,j)=>i===j?1:0)]);
  let determinant=1;
  for(let i=0;i<4;++i) {
    let pivot=i;while(pivot<4&&r[pivot][i]===0)++pivot;
    if(pivot===4)return null;
    if(pivot!==i){[r[pivot],r[i]]=[r[i],r[pivot]];determinant=mod(-determinant);}
    const a=r[i][i];determinant=determinant*a%P;
    for(let j=i;j<8;++j)r[i][j]=r[i][j]*INV[a]%P;
    for(let k=0;k<4;++k)if(k!==i){const b=r[k][i];
      for(let j=i;j<8;++j)r[k][j]=mod(r[k][j]-b*r[i][j]);}
  }
  const inverse=r.map(row=>row.slice(4));
  for(let i=0;i<4;++i)for(let j=0;j<4;++j)
    assert(matrix[i].reduce((s,a,k)=>s+a*inverse[k][j],0)%P===(i===j?1:0),'inverse check');
  return {determinant,inverse};
}

function bilinear(v,w,b) {
  let out=0;for(let i=0;i<4;++i)for(let j=0;j<4;++j)out+=v[i]*b[i][j]*w[j];
  return out%P;
}
const quadratic=(v,b)=>bilinear(v,v,b);

function greedyMatching(n,edges,reverse) {
  const adjacency=Array.from({length:n},()=>new Set());
  for(const [u,v] of edges){adjacency[u].add(v);adjacency[v].add(u);}
  const pairs=[];
  while(true) {
    let x=-1;
    for(let i=0;i<n;++i)if(adjacency[i].size && (x<0 || adjacency[i].size<adjacency[x].size ||
      (adjacency[i].size===adjacency[x].size && (reverse?i>x:i<x))))x=i;
    if(x<0)break;
    let y=-1;
    for(const j of adjacency[x])if(y<0 || adjacency[j].size<adjacency[y].size ||
      (adjacency[j].size===adjacency[y].size && (reverse?j>y:j<y)))y=j;
    pairs.push([x,y]);
    for(const z of [x,y]){for(const t of adjacency[z])adjacency[t].delete(z);adjacency[z].clear();}
  }
  return pairs;
}

function betterMatching(edges) {
  const a=greedyMatching(57,edges,false),b=greedyMatching(57,edges,true);
  return b.length>a.length?b:a;
}

function inPlane(v,u) {
  const [a,b]=u;
  for(let i=0;i<4;++i)for(let j=i+1;j<4;++j) {
    const d=mod(a[i]*b[j]-a[j]*b[i]);
    if(d!==0) {
      const x=mod(v[i]*b[j]-v[j]*b[i])*INV[d]%P,
        y=mod(a[i]*v[j]-a[j]*v[i])*INV[d]%P;
      return v.every((z,k)=>mod(x*a[k]+y*b[k])===z);
    }
  }
  throw new Error('dependent plane basis');
}

function allowedInfinity(u) {
  const a=highValues(u[0]),b=highValues(u[1]);
  for(let i=0;i<5;++i)for(let j=i+1;j<5;++j)
    if(mod(a[i]*b[j]-a[j]*b[i])===0)return false;
  return true;
}

function planeKey(u) {
  const r=u.map(v=>v.slice());let row=0;
  for(let col=0;col<4&&row<2;++col) {
    let pivot=row;while(pivot<2&&r[pivot][col]===0)++pivot;if(pivot===2)continue;
    [r[row],r[pivot]]=[r[pivot],r[row]];const inverse=INV[r[row][col]];
    r[row]=r[row].map(x=>x*inverse%P);
    const other=1-row,scale=r[other][col];r[other]=r[other].map((x,j)=>mod(x-scale*r[row][j]));++row;
  }
  assert(row===2,'plane rank');return r.flat().join(',');
}

function isotropicPlanes(params,bmat) {
  const [b,d,e]=params,c=mod(-1-b),v=[0,1,b,d],w=[1,0,c,e];
  assert(quadratic(v,bmat)===0&&quadratic(w,bmat)===0&&bilinear(v,w,bmat)===1,'first hyperbolic pair');
  const roots=[];
  for(let t=0;t<P;++t)if(quadratic([0,0,1,t],bmat)===0)roots.push(t);
  assert(roots.length===2,'split complementary plane');
  const r=[0,0,1,roots[0]];let s=[0,0,1,roots[1]];
  const scale=INV[bilinear(r,s,bmat)];assert(scale!==0,'second hyperbolic pair');s=s.map(x=>x*scale%P);
  const out=[];
  for(let t=0;t<P;++t) {
    out.push([v.map((x,i)=>mod(x+t*r[i])),s.map((x,i)=>mod(x-t*w[i]))]);
    out.push([v.map((x,i)=>mod(x+t*s[i])),r.map((x,i)=>mod(x-t*w[i]))]);
  }
  out.push([r,w],[s,w]);
  for(const u of out)assert(quadratic(u[0],bmat)===0&&quadratic(u[1],bmat)===0&&
    bilinear(u[0],u[1],bmat)===0,'plane not totally isotropic');
  assert(new Set(out.map(planeKey)).size===36,'ruling coverage');
  const allowed=out.filter(allowedInfinity);assert(allowed.length===26,'allowed infinity count');
  return allowed;
}

function verifyCertificate(template,params,bmat,stage,u,pairs) {
  assert(pairs.length>=12,'insufficient matching');
  const used=new Set(),chosen=pairs.slice(0,12);
  for(const [i,j] of chosen) {
    assert(i!==j&&!used.has(i)&&!used.has(j),'matching repeats a vertex');used.add(i);used.add(j);
    const delta=template.points[j].map((x,k)=>mod(x-template.points[i][k]));
    assert(quadratic(delta,bmat)===0,'matching pair is not isotropic');
    if(stage<3)assert(highValues(delta).filter(x=>x===0).length>=2,'pair not uniformly forbidden');
    else assert(!inPlane(delta,u),'pair is allowed at infinity');
  }
  ++matchingCertificates;
  transcript.update(JSON.stringify([template.c,params,stage,u,chosen])+'\n');
}

function geometryCensus() {
  const templates=[2,3,4].map(makeTemplate),squares=new Set(Array.from({length:16},(_,i)=>(i+1)*(i+1)%P));
  const summaries=templates.map(g=>({outsideTriple:[0,1,g.c],templatePoints:57,projectiveDifferenceDirections:g.dirs.length,
    stages:[0,0,0],infinityCases:0,infinityMatchingHistogram:{},minimumCertifiedMatching:99}));
  let admissible=0,nonsingular=0,split=0;
  for(let b=1;b<16;++b)for(let d=1;d<P;++d)for(let e=1;e<P;++e)for(let f=1;f<P;++f) {
    if((d+e+f)%P===0)continue;++admissible;
    const c=mod(-1-b),params=[b,d,e,f],s=[[0,1,b,d],[1,0,c,e],[b,c,0,f],[d,e,f,0]],res=inverse4(s);
    if(res===null)continue;++nonsingular;if(!squares.has(res.determinant))continue;++split;
    const bmat=res.inverse;
    for(let index=0;index<templates.length;++index) {
      const g=templates[index],summary=summaries[index];
      const one=g.good.find(z=>quadratic(z.v,bmat)===0);
      if(one){++summary.stages[0];summary.minimumCertifiedMatching=Math.min(summary.minimumCertifiedMatching,one.match);
        verifyCertificate(g,params,bmat,1,null,one.pairs);continue;}
      const guaranteed=g.dirs.filter(z=>z.zeros>=2&&quadratic(z.v,bmat)===0);
      const pairs=betterMatching(guaranteed.flatMap(z=>z.edges));
      if(pairs.length>=12){++summary.stages[1];summary.minimumCertifiedMatching=Math.min(summary.minimumCertifiedMatching,pairs.length);
        verifyCertificate(g,params,bmat,2,null,pairs);continue;}
      ++summary.stages[2];
      const nulls=g.dirs.filter(z=>quadratic(z.v,bmat)===0);
      for(const u of isotropicPlanes(params,bmat)) {
        ++summary.infinityCases;
        const matches=betterMatching(nulls.filter(z=>!inPlane(z.v,u)).flatMap(z=>z.edges));
        summary.infinityMatchingHistogram[matches.length]=(summary.infinityMatchingHistogram[matches.length]||0)+1;
        summary.minimumCertifiedMatching=Math.min(summary.minimumCertifiedMatching,matches.length);
        verifyCertificate(g,params,bmat,3,u,matches);
      }
    }
  }
  assert(admissible===57840&&nonsingular===54480&&split===21840,'quadric census coverage');
  for(const s of summaries)assert(s.stages.reduce((a,b)=>a+b,0)===split,'template coverage');
  assert(matchingCertificates===69720,'matching certificate count');
  return {admissible,nonsingular,split,templates:summaries,matchingCertificates};
}

const lists=listRecoveryCensus();
const geometry=geometryCensus();
console.log(JSON.stringify({version:1,field:17,listRecovery:lists,geometry,
  transcriptSHA256:transcript.digest('hex'),verdict:'PASS: every remaining four-coplanar five-form template has at most 45 disjoint trajectories'},null,2));
