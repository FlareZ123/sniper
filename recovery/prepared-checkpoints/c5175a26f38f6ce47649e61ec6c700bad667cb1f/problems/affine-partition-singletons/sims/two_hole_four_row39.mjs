import { createHash } from 'node:crypto';
/* Agent39, F17 two-hole/four-row Fourier certificate.
 * Exact modular obstructions; no numerical arithmetic or search cutoff.
 * The outer geometric reduction is documented in the companion manuscript.
 */
const p = 17, q = 100267, zeta = 17939;
const mod = (x, m = q) => ((x % m) + m) % m;
function pow(x, n, m = q) {
  let a = 1;
  for (; n; n = Math.floor(n / 2), x = x * x % m) if (n % 2) a = a * x % m;
  return a;
}
function assert(ok, message) { if (!ok) throw Error(message); }
function prime(n) { for (let d=2;d*d<=n;d++) if(n%d===0)return false; return true; }
assert(prime(q) && pow(zeta, 17) === 1 && zeta !== 1, 'field/root setup');
const z = Array.from({length:17}, (_, i) => pow(zeta,i));
const inv17 = pow(17,q-2);
function* subsets(a, r, start=0, acc=[]) {
  if (!r) { yield acc.slice(); return; }
  for (let i=start;i<=a.length-r;i++) { acc.push(a[i]); yield* subsets(a,r-1,i+1,acc); acc.pop(); }
}
function solve(rows, rhs) {
  const a = rows.map((r,i) => [...r,rhs[i]]);
  let rank=0;
  for(let col=0;col<4;col++) {
    let pivot=rank; while(pivot<a.length && !a[pivot][col])pivot++;
    if(pivot===a.length)continue;
    [a[pivot],a[rank]]=[a[rank],a[pivot]];
    const inverse=pow(a[rank][col],q-2);
    for(let j=col;j<=4;j++)a[rank][j]=a[rank][j]*inverse%q;
    for(let i=0;i<a.length;i++) if(i!==rank && a[i][col]) {
      const multiple=a[i][col];
      for(let j=col;j<=4;j++)a[i][j]=mod(a[i][j]-multiple*a[rank][j]);
    }
    rank++;
  }
  for(let i=rank;i<a.length;i++)if(a[i].slice(0,4).every(x=>x===0)&&a[i][4])return {inconsistent:true};
  if(rank<4)return {rank};
  return {solution:a.slice(0,4).map(r=>r[4])};
}
const roots = new Map();
for(let r=0;r<17;r++)if(!roots.has(r*r%17))roots.set(r*r%17,r);
const extra = Array.from({length:17},(_,i)=>i).filter(i=>i!==1&&i!==16);
const digest=createHash('sha256');
const summary={prime:q,zeta,geometries:0,inconsistentByFrequency:{},outOfRange:0,wrongIntegerProjection:0,rankDeficient:0,feasible:[]};
for(const kappa of [1,3]) {
  const allowed=Array.from({length:17},(_,u)=>u).filter(u=>roots.has((u*u+kappa)%17));
  const local={kappa,allowed,geometries:0};
  for(const [b,c] of subsets(extra,2)) {
    const beta=[1,16,b,c];
    for(const directions of subsets(allowed,5)) {
      summary.geometries++;local.geometries++;
      const W=Array.from({length:4},(_,i)=>Array(17).fill(0));
      W[0][0]=W[1][0]=1;
      let reject='';
      for(let eta=1;eta<17;eta++) {
        const rows=directions.map(u=>beta.map(a=>z[eta*u*a%17]));
        const rhs=directions.map(u=>{const r=roots.get((u*u+kappa)%17);return (z[eta*r%17]+z[mod(-eta*r,17)])%q;});
        const result=solve(rows,rhs);
        if(result.inconsistent) {
          summary.inconsistentByFrequency[eta]=(summary.inconsistentByFrequency[eta]??0)+1;
          reject=`inconsistent:${eta}`;break;
        }
        if(!result.solution) {summary.rankDeficient++;reject=`rank:${eta}:${result.rank}`;break;}
        for(let i=0;i<4;i++)W[i][eta]=result.solution[i];
      }
      let f;
      if(!reject) {
        f=W.map(row=>Array.from({length:17},(_,s)=>{
          let value=0;for(let eta=0;eta<17;eta++)value=(value+row[eta]*z[mod(-eta*s,17)])%q;
          value=value*inv17%q;return value>q/2?value-q:value;
        }));
        if(f.some(row=>row.some(value=>value< -3 || value>1))) {summary.outOfRange++;reject='coefficient';}
      }
      if(!reject) {
        for(const u of directions) {
          const actual=Array(17).fill(0);
          for(let i=0;i<4;i++)for(let s=0;s<17;s++)actual[(s+u*beta[i])%17]+=f[i][s];
          const target=Array(17).fill(0),r=roots.get((u*u+kappa)%17);target[r]++;target[mod(-r,17)]++;
          if(actual.some((x,i)=>x!==target[i])) {summary.wrongIntegerProjection++;reject='integer-projection';break;}
        }
      }
      if(!reject)summary.feasible.push({kappa,beta,directions,f});
      digest.update(JSON.stringify([kappa,beta,directions,reject||f])+'\n');
    }
  }
  console.log(JSON.stringify(local));
}
summary.sha256=digest.digest('hex');
assert(summary.geometries===19110,'coverage count');
assert(summary.rankDeficient===0,'unresolved Fourier systems');
assert(summary.inconsistentByFrequency[1]===19110 && summary.feasible.length===0,'rank-two exclusion');
console.log(JSON.stringify(summary,null,2));
