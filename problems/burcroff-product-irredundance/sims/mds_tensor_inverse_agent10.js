// Exact finite-field diagnostics for the MDS tensor-grid inverse and circuit theorems.
// Run: node mds_tensor_inverse_agent10.js
"use strict";
const P=101;
const mod=x=>((x%P)+P)%P;
function inv(a){let x=1,b=mod(a),n=P-2;while(n){if(n&1)x=mod(x*b);b=mod(b*b);n>>=1;}return x;}
function assert(ok,msg){if(!ok)throw Error(msg);}
let seed=20261202;
function rng(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
function* cart(q){if(!q.length){yield [];return;}for(let i=0;i<q[0];i++)for(const x of cart(q.slice(1)))yield [i,...x];}
const key=x=>x.join(",");
const cap=(x,m)=>x.map((a,i)=>Math.min(a,m[i]-1));
const le=(x,y)=>x.every((v,i)=>v<=y[i]);
function vec(x,m){let v=[1];for(let i=0;i<x.length;i++){let p=[1];for(let j=1;j<m[i];j++)p.push(mod(p[j-1]*x[i]));v=v.flatMap(a=>p.map(b=>mod(a*b)));}return v;}
function rankCols(cols){if(!cols.length)return 0;let a=cols.map(x=>x.slice()),r=0;for(let j=0;j<a[0].length&&r<a.length;j++){let i=r;while(i<a.length&&!a[i][j])i++;if(i===a.length)continue;[a[r],a[i]]=[a[i],a[r]];const z=inv(a[r][j]);for(let k=j;k<a[0].length;k++)a[r][k]=mod(a[r][k]*z);for(i=r+1;i<a.length;i++){const c=a[i][j];if(c)for(let k=j;k<a[0].length;k++)a[i][k]=mod(a[i][k]-c*a[r][k]);}r++;}return r;}
function rank(X,m){return rankCols(X.map(x=>vec(x,m)));}
function compress(X,i){let M=new Map();for(const x of X){const y=x.slice();y.splice(i,1);const k=key(y);if(!M.has(k))M.set(k,[y,0]);M.get(k)[1]++;}return [...M.values()].flatMap(([y,s])=>Array.from({length:s},(_,j)=>{const x=y.slice();x.splice(i,0,j);return x;}));}
function mass(X,w){return X.reduce((s,x)=>s+x.reduce((a,b,i)=>a*w[i][b],1),0);}
function isDown(X){const S=new Set(X.map(key));return X.every(x=>x.every((a,i)=>!a||S.has(key(x.map((b,j)=>j===i?b-1:b)))));}
function fill(F,m,q){const S=new Set(F.map(key));return [...cart(q)].filter(x=>S.has(key(cap(x,m))));}
function choose(n,k){const v=Array.from({length:n},(_,i)=>i);for(let i=0;i<k;i++){let j=i+rng(n-i);[v[i],v[j]]=[v[j],v[i]];}return v.slice(0,k).sort((a,b)=>a-b);}
function same(a,b){return a.length===b.length&&a.every((v,i)=>v===b[i]);}
function incl(a,b){return a.every(v=>b.includes(v));}
function randomDown(m){const grid=[...cart(m)],S=new Set();for(const p of grid)if(rng(5)===0)for(const x of grid)if(le(x,p))S.add(key(x));return grid.filter(x=>S.has(key(x)));}
let compressionChecks=0,inverseChecks=0,equalChecks=0,strictChecks=0;
for(const [m,q] of [[[2,3],[3,4]],[[3,3],[4,4]],[[2,2,3],[3,3,4]],[[3,2,3],[3,3,4]],[[2,2],[2,4]]]){
  const grid=[...cart(q)],w=q.map(n=>Array.from({length:n},()=>1+rng(7)).sort((a,b)=>b-a));
  for(let trial=0;trial<100;trial++){
    let X=grid.filter(()=>rng(3)===0),r=rank(X,m),a=mass(X,w);
    for(let i=0;i<m.length;i++){X=compress(X,i);const rr=rank(X,m),aa=mass(X,w);assert(rr<=r&&aa>=a,"compression");r=rr;a=aa;compressionChecks++;}
    assert(isDown(X),"one-pass downset");
    const F=X.filter(x=>x.every((a,i)=>a<m[i]));assert(F.length===r,"truncated rank");
    const Y=fill(F,m,q);assert(rank(Y,m)===r&&mass(Y,w)>=a,"saturation");
  }
  for(let trial=0;trial<240;trial++){
    const F=randomDown(m),axis=rng(m.length),mb=m.filter((_,i)=>i!==axis),qb=q.filter((_,i)=>i!==axis);
    const FS=new Set(F.map(key)),rs=new Map(),sets=new Map(),base=[...cart(qb)],basis=[...cart(mb)];
    const getR=p=>{const a=p.slice();a.splice(axis,0,0);let r=0;for(let i=0;i<m[axis];i++){a[axis]=i;if(FS.has(key(a)))r++;}return r;};
    for(const p of basis)rs.set(key(p),getR(p));
    // Alternate deliberately compatible nested fibers with random inverse fibers.
    const shared=choose(q[axis],q[axis]); // sorted; deterministic compatible order
    let X=[];
    for(const y of base){const p=cap(y,mb),r=rs.get(key(p)),s=r===m[axis]?q[axis]:r;
      const A=trial%3===0?shared.slice(0,s):choose(q[axis],s);sets.set(key(y),A);
      for(const a of A){const x=y.slice();x.splice(axis,0,a);X.push(x);}
    }
    let expect=true,sumDefect=0,maxNestDefect=0;
    for(const p of basis){
      const A=sets.get(key(p)),r=rs.get(key(p)),sameCap=base.filter(y=>same(cap(y,mb),p)),U=new Set(sameCap.flatMap(y=>sets.get(key(y))));
      sumDefect+=Math.min(m[axis],U.size)-r;
      if(sameCap.some(y=>!same(A,sets.get(key(y)))))expect=false;
      const low=basis.filter(z=>z.every((a,i)=>p[i]===mb[i]-1&&qb[i]>mb[i]?a<=p[i]:a===p[i]));
      for(const z of low){
        const B=sets.get(key(z)),rr=rs.get(key(z));if(!incl(A,B))expect=false;
        // Exact dimension of span(A) intersect span(B) in an MDS factor.
        const u=Math.min(m[axis],new Set([...A,...B]).size);
        maxNestDefect=Math.max(maxNestDefect,u-rr);
      }
    }
    const defect=rank(X,m)-F.length;
    assert(defect>=0&&(defect===0)===expect,"inverse iff");
    assert(defect>=sumDefect&&defect>=maxNestDefect,"rank defect lower bounds");
    inverseChecks++;if(!defect)equalChecks++;else strictChecks++;
  }
}
function* subsets(a,k,start=0,p=[]){if(!k){yield p.slice();return;}for(let i=start;i<=a.length-k;i++){p.push(a[i]);yield* subsets(a,k-1,i+1,p);p.pop();}}
let equalityChecks=0;
for(const w of [[[4,4,1],[5,5,2,2]],[[1,1,1],[1,1,1,1]],[[7,4,1],[6,3,2,1]]]){
  const m=[2,3],q=[3,4],grid=[...cart(q)],B=[...cart(m)],U=Array(7).fill(-1),actual=Array(7).fill(-1);
  for(let mask=0;mask<1<<B.length;mask++){const F=B.filter((_,i)=>mask>>i&1);if(isDown(F))U[F.length]=Math.max(U[F.length],mass(fill(F,m,q),w));}
  for(let mask=0;mask<1<<grid.length;mask++){
    const X=grid.filter((_,i)=>mask>>i&1),k=rank(X,m),a=mass(X,w);
    actual[k]=Math.max(actual[k],a);
    const S=Array.from({length:q[1]},(_,y)=>X.filter(x=>x[1]===y).map(x=>x[0]).sort((a,b)=>a-b));
    const order=Array.from({length:q[1]},(_,i)=>i).sort((a,b)=>w[1][b]-w[1][a]||S[b].length-S[a].length);
    const T=order.map(y=>S[y]),rankSizes=T.map(A=>Math.min(m[0],A.length));
    const top=T.every(A=>A.reduce((s,i)=>s+w[0][i],0)===w[0].slice(0,A.length).reduce((a,b)=>a+b,0));
    const saturated=T.every(A=>A.length<m[0]||A.length===q[0]);
    const decreasing=rankSizes.every((a,i)=>!i||a<=rankSizes[i-1]);
    const tail=T.slice(m[1]-1).every(A=>same(A,T[m[1]-1]));
    const nesting=T.slice(0,m[1]).every(A=>incl(T[m[1]-1],A));
    const shapeRank=rankSizes.slice(0,m[1]).reduce((a,b)=>a+b,0);
    const expect=top&&saturated&&decreasing&&tail&&nesting&&shapeRank===k&&a===U[shapeRank];
    assert((a===U[k])===expect,"two-factor equality certificate");equalityChecks++;
  }
  assert(same(actual,U),"weighted value exact");
}
function axisCircuit(S,m,n){return S.some(x=>S.filter(y=>y[0]===x[0]).length>n||S.filter(y=>y[1]===x[1]).length>m);}
function projectiveMatch(S){const a=S.map(x=>x[0]),b=S.map(x=>x[1]);for(let i=3;i<S.length;i++){
    const cross=(x,i)=>mod((x[1]-x[0])*(x[i]-x[2])*inv(mod((x[2]-x[0])*(x[i]-x[1]))));
    if(cross(a,i)!==cross(b,i))return false;
  }return true;}
function shape(S,m,n){
  const rr=new Map(),cc=new Map();for(const [i,j] of S){rr.set(i,(rr.get(i)||0)+1);cc.set(j,(cc.get(j)||0)+1);}
  if(rr.size===S.length&&cc.size===S.length)return projectiveMatch(S)?"matching":"none";
  if([...rr.values()].filter(x=>x>1).length===1&&[...cc.values()].filter(x=>x>1).length===1){
    const row=[...rr].find(x=>x[1]>1),col=[...cc].find(x=>x[1]>1);
    if(row[1]===n&&col[1]===m&&!S.some(x=>x[0]===row[0]&&x[1]===col[0]))return "cross";
  }return "none";
}
let circuitChecks=0,crosses=0,matches=0;
for(const [m,n,q1,q2,sample] of [[2,2,4,4,0],[2,3,5,5,0],[3,3,5,5,12000]]){
  const G=[...cart([q1,q2])];
  for(let k=2;k<=m+n;k++){
    const all=sample&&k>=5?Array.from({length:sample},()=>choose(G.length,k).map(i=>G[i])):subsets(G,k);
    for(const S of all){if(axisCircuit(S,m,n))continue;const dep=rank(S,[m,n])<S.length;
      const typ=k===m+n?shape(S,m,n):"none";
      assert(dep===(typ!=="none"),"small circuit classification");
      if(dep){assert(S.every((_,i)=>rank(S.filter((_,j)=>j!==i),[m,n])===S.length-1),"minimality");if(typ==="cross")crosses++;else matches++;}
      circuitChecks++;
    }
  }
}
console.log(JSON.stringify({compressionChecks,inverseChecks,equalChecks,strictChecks,equalityChecks,circuitChecks,crosses,matches},null,2));
