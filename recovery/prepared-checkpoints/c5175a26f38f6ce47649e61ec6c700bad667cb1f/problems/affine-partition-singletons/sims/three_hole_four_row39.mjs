import {createHash} from 'node:crypto';
/* Exact e=3 four-row moment/Fourier certificate, Agent39.
 * See three-hole-four-row-agent39.md for the complete reduction.
 */
const p=17,q=100267,zeta=17939;
const mod=(a,m=p)=>((a%m)+m)%m;
function pow(a,n,m=q){let r=1;for(;n;n=Math.floor(n/2),a=a*a%m)if(n%2)r=r*a%m;return r;}
const inv=a=>pow(mod(a),15,17), frac=(a,b)=>mod(a*inv(b));
const z=Array.from({length:17},(_,i)=>pow(zeta,i)),iq17=pow(17,q-2);
function assert(a,s){if(!a)throw Error(s);}
function prime(n){for(let d=2;d*d<=n;d++)if(n%d===0)return false;return true;}
assert(prime(q)&&pow(zeta,17)===1&&zeta!==1,'exact Fourier field');
function* subsets(a,r,start=0,acc=[]){if(!r){yield acc.slice();return;}for(let i=start;i<=a.length-r;i++){acc.push(a[i]);yield*subsets(a,r-1,i+1,acc);acc.pop();}}
function key(a){return a.map(x=>String(x).padStart(2,'0')).join(',');}
function solve(rows,rhs){
 const a=rows.map((r,i)=>[...r,rhs[i]]);let rank=0;
 for(let c=0;c<4;c++){let t=rank;while(t<a.length&&!a[t][c])t++;if(t===a.length)continue;
 [a[t],a[rank]]=[a[rank],a[t]];const iv=pow(a[rank][c],q-2);for(let j=c;j<=4;j++)a[rank][j]=a[rank][j]*iv%q;
 for(let i=0;i<a.length;i++)if(i!==rank&&a[i][c]){const v=a[i][c];for(let j=c;j<=4;j++)a[i][j]=mod(a[i][j]-v*a[rank][j],q);}rank++;}
 for(let i=rank;i<a.length;i++)if(a[i].slice(0,4).every(x=>!x)&&a[i][4])return{inconsistent:true};
 return rank===4?{solution:a.slice(0,4).map(r=>r[4])}:{rank};
}
const residues=Array.from({length:17},(_,i)=>i), triples=new Map(),distinct=[];
for(let a=0;a<17;a++)for(let b=a;b<17;b++)for(let c=b;c<17;c++)if((a+b+c)%17===0){
 const B=[a,b,c],m2=mod(a*a+b*b+c*c),m3=mod(a*a*a+b*b*b+c*c*c),k=`${m2},${m3}`;
 assert(!triples.has(k),'Newton uniqueness');triples.set(k,B);if(a<b&&b<c)distinct.push(B);
}
const Breps=[];
for(const B of distinct){const orbit=residues.slice(1).map(s=>B.map(b=>b*s%17).sort((a,b)=>a-b));if(key(B)===orbit.map(key).sort()[0])Breps.push(B);}
assert(Breps.length===3,'three distinct-base orbits');Breps.push([1,1,15]);
const digest=createHash('sha256');
const out={baseProfiles:Breps,supports:0,signatures:0,atomic:0,fewerThanSix:0,systems:0,inconsistent:{},rankDeficient:0,badCoefficients:0,badInteger:0,feasible:[]};
for(const B of Breps){
 const uniq=[...new Set(B)],a=mod(B.reduce((s,x)=>s+x*x,0)),d=mod(B.reduce((s,x)=>s+x*x*x,0));
 assert(a!==0,'nonconstant beta covariance');
 const atomic=new Set();
 for(let x=0;x<17;x++)for(let y=0;y<17;y++){const K=[x,y,mod(-x-y)];if(mod(K.reduce((s,k,i)=>s+k*B[i],0)))continue;
 const e=mod(K.reduce((s,k,i)=>s+k*B[i]*B[i],0));
 const c=mod(K.reduce((s,k)=>s+k*k,0)),f=mod(K.reduce((s,k,i)=>s+k*k*B[i],0)),g=mod(K.reduce((s,k)=>s+k*k*k,0));atomic.add(`${e},${c},${f},${g}`);}
 for(const extra of subsets(residues.filter(x=>!uniq.includes(x)),4-uniq.length)){
  const A=[...uniq,...extra].sort((a,b)=>a-b);out.supports++;
  let P=[1];for(const beta of A){const n=Array(P.length+1).fill(0);for(let i=0;i<P.length;i++){n[i]=mod(n[i]-beta*P[i]);n[i+1]=mod(n[i+1]+P[i]);}P=n;}
  const s1=mod(-P[3]),s2=P[2],s3=mod(-P[1]),s4=P[0];
  const C1=mod(frac(a,2)+s2),C2=mod(frac(d,3)-frac(s1*a,2)-s3);
  const Cc=mod(frac(a*a,20)-frac(s1*d,12)+frac(s2*a,6)+s4),Cf=mod(frac(2*d,15)-frac(s1*a,4)-s3);
  const signatures=[];
  for(const e of (C1===0&&C2===0?[0,1]:[0])){
   for(let c=0;c<17;c++)for(let f=0;f<17;f++){
    if(mod(Cc*c+Cf*f+frac(e*e,5)))continue;
    if(!e){const canon=residues.slice(1).map(s=>key([c*s*s%17,f*s*s%17])).sort()[0];if(key([c,f])!==canon)continue;}
    for(const g of (!e&&!c&&!f?[0,1]:residues))signatures.push({e,c,f,g});
   }
  }
  for(const sig of signatures){
   const{e,c,f,g}=sig;out.signatures++;
   if(atomic.has(`${e},${c},${f},${g}`)){out.atomic++;continue;}
   const allowed=[],target=new Map();for(let u=0;u<17;u++){
    const m2=mod(a*u*u+c),m3=mod(d*u*u*u+3*e*u*u+3*f*u+g),T=triples.get(`${m2},${m3}`);
    if(T){allowed.push(u);target.set(u,T);}
   }
   if(allowed.length<6){out.fewerThanSix++;continue;}
   for(const U of subsets(allowed,6)){
    out.systems++;const W=Array.from({length:4},()=>Array(17).fill(0));for(let i=0;i<4;i++)W[i][0]=B.filter(b=>b===A[i]).length;
    let reject='';
    for(let eta=1;eta<17;eta++){
     const rows=U.map(u=>A.map(beta=>z[eta*u*beta%17])),rhs=U.map(u=>target.get(u).reduce((s,r)=>(s+z[eta*r%17])%q,0));
     const res=solve(rows,rhs);if(res.inconsistent){out.inconsistent[eta]=(out.inconsistent[eta]??0)+1;reject=`inconsistent:${eta}`;break;}
     if(!res.solution){out.rankDeficient++;reject=`rank:${eta}:${res.rank}`;break;}for(let i=0;i<4;i++)W[i][eta]=res.solution[i];
    }
    let F;
    if(!reject){F=W.map(row=>residues.map(s=>{let v=0;for(let eta=0;eta<17;eta++)v=(v+row[eta]*z[mod(-eta*s)])%q;v=v*iq17%q;return v>q/2?v-q:v;}));
     if(F.some(row=>row.some(v=>v< -3||v>1))){out.badCoefficients++;reject='coefficient';}}
    if(!reject){for(const u of U){const actual=Array(17).fill(0),T=Array(17).fill(0);for(let i=0;i<4;i++)for(let s=0;s<17;s++)actual[(s+u*A[i])%17]+=F[i][s];for(const r of target.get(u))T[r]++;if(actual.some((v,i)=>v!==T[i])){out.badInteger++;reject='integer';break;}}}
    if(!reject)out.feasible.push({B,A,sig,U,F});
    digest.update(JSON.stringify([B,A,sig,U,reject||F])+'\n');
   }
  }
 }
 console.log(JSON.stringify({profile:B,signatures:out.signatures,systems:out.systems,feasible:out.feasible.length}));
}
out.sha256=digest.digest('hex');
assert(out.supports===147&&out.signatures===20898&&out.atomic===294&&out.fewerThanSix===19214,'moment coverage');
assert(out.systems===20713&&out.inconsistent[1]===20713&&out.rankDeficient===0&&out.feasible.length===0,'non-atomic exclusion');
console.log(JSON.stringify(out,null,2));
