// Exact integer first-moment compensation, pivot covariance and modular rank checks.
// Node.js, no dependencies. Modular full rank certifies rational full rank in these cases.
function checkPairwisePalette(){
 const assert=(x,msg)=>{if(!x)throw Error(msg)};
 const P=1000003,mod=x=>((x%P)+P)%P;
 function pow(a,e){let x=1;while(e){if(e%2)x=mod(x*a);a=mod(a*a);e=Math.floor(e/2)}return x}
 const inv=a=>{assert(a!==0,"mod denominator");return pow(a,P-2)};
 const pop=x=>{let c=0;while(x){x&=x-1;c++}return c};
 const subs=x=>{let s=x,out=[];while(s){out.push(s);s=(s-1)&x}return out};
 const sign=(s,i)=>(s&(1<<i))?1:-1;
 function run(m){
  const n=1<<m,all=n-1,k=Math.ceil(Math.log2(m+1)),q=1<<k,J=m*(m+1)/2,deg=m-1;
  const singles=Array.from({length:m},(_,i)=>1<<i);
  const base=Array(n).fill(0);
  for(let u=0;u<q;u++){
   let s=0;for(let i=0;i<m;i++)if(pop(u&(i+1))%2)s|=1<<i;
   base[s]+=2;
  }
  assert(base.filter(x=>x>0).length===q,"distinct base support");
  const zeta=w=>{let a=w.slice();for(let i=0;i<m;i++)for(let s=0;s<n;s++)if(!(s&(1<<i)))a[s]+=a[s|1<<i];return a};
  function moments(w,D,pairs){
   const b=zeta(w);
   assert(b[0]===2*D,"mass");
   for(const s of singles)assert(b[s]===D,"single");
   if(pairs)for(let i=0;i<m;i++)for(let j=i+1;j<m;j++)assert(2*b[singles[i]|singles[j]]===D,"pair");
   return b;
  }
  moments(base,q,true);
  const dim=(m+1)*(m+1),ix=(x,l)=>x*(m+1)+l,mon=Array.from({length:dim},(_,i)=>i).filter(i=>Math.floor(i/(m+1))+(i%(m+1))<=deg);
  assert(mon.length===J,"monomial count");
  function polys(w,D){
   const B=zeta(w),di=inv(mod(D));
   const R=Array.from({length:n},()=>Array(dim).fill(0));R[0][0]=1;
   const A=B.map(v=>mod(mod(v)*di-1));
   for(let u=1;u<n;u++){
    const bit=u&-u;
    for(const c of subs(u))if(c&bit){
     const h=pop(c);let mu=1;for(let i=1;i<h;i++)mu=mod(-mu*i);
     const min=31-Math.clz32(c&-c),t=(h===1?min+1:0);
     const f=[[0,0,min],[1,0,1],[0,1,t],[0,2,A[c]]],prev=R[u^c],out=R[u];
     for(let a=0;a<dim;a++)if(prev[a]){
      const x=Math.floor(a/(m+1)),l=a%(m+1);
      for(const [dx,dl,v] of f)if(v&&x+dx+l+dl<=m)out[ix(x+dx,l+dl)]=mod(out[ix(x+dx,l+dl)]+mod(mu*v)*prev[a]);
     }
    }
   }
   const G=Array.from({length:n},()=>Array(J).fill(0));
   for(let s=1;s<n;s++)for(const t of subs(s)){
    const h=pop(t);let mu=1;for(let i=1;i<=h;i++)mu=mod(-mu*i);
    for(let i=0;i<J;i++)G[s][i]=mod(G[s][i]+mu*R[all^t][mon[i]]);
   }
   return G;
  }
  function select(G,order){
   const basis=[],ids=[];
   for(const s of order){
    const v=G[s].slice();
    for(const [p,b] of basis)if(v[p]){const k=v[p];for(let j=p;j<J;j++)v[j]=mod(v[j]-k*b[j])}
    const p=v.findIndex(a=>a!==0);if(p<0)continue;
    const k=inv(v[p]);for(let j=p;j<J;j++)v[j]=mod(v[j]*k);
    basis.push([p,v]);basis.sort((a,b)=>a[0]-b[0]);ids.push(s);if(ids.length===J)break;
   }
   return ids;
  }
  const order=[...singles,...Array.from({length:n-1},(_,i)=>i+1).filter(s=>!singles.includes(s))];
  const chosen=select(polys(base,q),order);
  assert(chosen.length===J&&singles.every(s=>chosen.includes(s)),"initial full rank");
  const reserve=new Set(chosen);reserve.add(0);for(let i=1;i<m;i++)reserve.add(all^((1<<i)-1));
  const missing=[...reserve].filter(s=>!base[s]);
  let final=null;
  for(let a=0;a<30;a++){
   const Q=1000*(J+m+1)*(m+1)+a,D=q*Q;
   assert(Number.isSafeInteger(D*2),"integer range");
   if(D%P===0)continue;
   const w=base.map((v,s)=>{
    if(!v)return 0;
    let c=0;for(const t of missing){c++;for(let i=0;i<m;i++)c+=sign(s,i)*sign(t,i)}
    return v*Q-c; // every active base numerator is exactly 2.
   });
   for(const t of missing)w[t]=q;
   assert(w.every(v=>Number.isSafeInteger(v)&&v>=0)&&[...reserve].every(s=>w[s]>0),"perturbation positivity");
   moments(w,D,false);
   const C=Array.from({length:m},(_,i)=>Array.from({length:m},(_,j)=>w.reduce((a,v,s)=>a+v*sign(s,i)*sign(s,j),0)));
   for(let i=0;i<m;i++)assert(C[i][i]===2*D&&C[i].reduce((a,v,j)=>a+(i===j?0:Math.abs(v)),0)<2*D,"covariance positive definite");
   // Exact pivot split test for theta_i=1/(8m). Denominator 8mD.
   const h=8*m;
   const yes=w.map((v,s)=>v*(h/2+Array.from({length:m},(_,i)=>sign(s,i)).reduce((a,b)=>a+b,0)));
   assert(yes.every((v,s)=>w[s]===0?v===0:v>0&&v<h*w[s]),"positive pivot split");
   assert(yes.reduce((a,b)=>a+b,0)===h*D,"pivot mass");
   for(let i=0;i<m;i++){
    const b=yes.reduce((a,v,s)=>a+((s&singles[i])?v:0),0);
    assert(2*b===h*D+C[i].reduce((a,b)=>a+b,0),"pivot covariance identity");
   }
   if(select(polys(w,D),chosen).length===J){final=w;break}
  }
  assert(final!==null,"perturbation rank");
  const count=final.filter(v=>v>0).length;
  assert(count<=q+J+m-1,"support bound");
  return {d:m+1,baseSupport:q,rank:J,insertedTypes:missing.length,nonpivotSupport:count,largeCliqueTypes:2*count,bound:Math.min(2**(m+1),2*(q+J+m-1))};
 }
 const out=[];for(let m=1;m<=9;m++)out.push(run(m));return out;
}
console.log(JSON.stringify(checkPairwisePalette(),null,2));
