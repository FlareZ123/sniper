// Exact rational moment-compression and modular full-rank checks for the sparse palette theorem.
// Node.js, no dependencies. Modular full rank certifies rational full rank of the displayed cases.
function checkSparse(){
  const assert=(x,msg)=>{if(!x)throw Error(msg)};
  const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a};
  const q=(n,d=1n)=>{n=BigInt(n);d=BigInt(d);if(!d)throw Error("zero denominator");if(d<0n){n=-n;d=-d}const g=gcd(n,d);return[n/g,d/g]};
  const add=(a,b)=>q(a[0]*b[1]+b[0]*a[1],a[1]*b[1]);
  const neg=a=>[-a[0],a[1]],sub=(a,b)=>add(a,neg(b)),mul=(a,b)=>q(a[0]*b[0],a[1]*b[1]),div=(a,b)=>q(a[0]*b[1],a[1]*b[0]);
  const eq=(a,b)=>a[0]===b[0]&&a[1]===b[1],lt=(a,b)=>a[0]*b[1]<b[0]*a[1];
  const zero=q(0),one=q(1),half=q(1,2);
  const pop=x=>{let c=0;while(x){x&=x-1;c++}return c};
  const subs=x=>{let s=x,out=[];while(s){out.push(s);s=(s-1)&x}return out};
  const sum=a=>a.reduce(add,zero);
  // Rational elimination: choose one nonzero vector in the column kernel.
  function kernel(columns){
    const n=columns.length,k=columns[0].length;
    const A=Array.from({length:k},(_,i)=>columns.map(c=>q(c[i])));
    let row=0;const piv=[];
    for(let j=0;j<n&&row<k;j++){
      let i=row;while(i<k&&!A[i][j][0])i++;
      if(i===k)continue;
      [A[row],A[i]]=[A[i],A[row]];
      const p=A[row][j];for(let z=j;z<n;z++)A[row][z]=div(A[row][z],p);
      for(let r=0;r<k;r++)if(r!==row&&A[r][j][0]){
        const v=A[r][j];for(let z=j;z<n;z++)A[r][z]=sub(A[r][z],mul(v,A[row][z]));
      }
      piv.push(j);row++;
    }
    const free=Array.from({length:n},(_,i)=>i).find(i=>!piv.includes(i));
    assert(free!==undefined,"no free column");
    const x=Array(n).fill(zero);x[free]=one;
    for(let i=piv.length-1;i>=0;i--)x[piv[i]]=neg(A[i][free]);
    assert(Array.from({length:k},(_,i)=>sum(x.map((v,j)=>mul(v,q(columns[j][i]))))).every(v=>!v[0]),"not kernel");
    return x;
  }
  const P=1000003;
  const mod=x=>((x%P)+P)%P;
  function pow(a,e){let x=1;while(e){if(e%2)x=mod(x*a);a=mod(a*a);e=Math.floor(e/2)}return x}
  const inv=a=>{assert(a!==0,"mod denominator");return pow(a,P-2)};
  const qm=a=>mod(Number(a[0]%BigInt(P))*inv(mod(Number(a[1]%BigInt(P)))));
  function run(m){
    const n=1<<m,all=n-1,deg=m-1,J=m*(m+1)/2,K=J+1;
    const singles=Array.from({length:m},(_,i)=>1<<i);
    const small=Array.from({length:n},(_,i)=>i).filter(i=>pop(i)<=2);
    assert(small.length===K,"K");
    const fixed=new Set(small);
    for(let i=1;i<m;i++)fixed.add(all^((1<<i)-1));
    const cols=Array.from({length:n},(_,s)=>small.map(t=>Number((s&t)===t)));
    const unif=q(2,n),delta=div(unif,q(2));
    const w=Array.from({length:n},(_,s)=>fixed.has(s)?sub(unif,delta):unif);
    while(w.filter(a=>a[0]>0n).length>K){
      const ids=Array.from({length:n},(_,i)=>i).filter(i=>w[i][0]>0n).slice(0,K+1);
      const x=kernel(ids.map(i=>cols[i]));
      let step=null;
      for(let j=0;j<x.length;j++)if(x[j][0]>0n){let v=div(w[ids[j]],x[j]);if(step===null||lt(v,step))step=v}
      assert(step!==null,"nonpositive nullvector");
      for(let j=0;j<x.length;j++){let i=ids[j];w[i]=sub(w[i],mul(step,x[j]));assert(w[i][0]>=0n,"negative compression")}
    }
    for(const s of fixed)w[s]=add(w[s],delta);
    function moment(ws,t){return sum(ws.filter((a,s)=>(s&t)===t))}
    function verify(ws){assert(ws.every(a=>a[0]>=0n),"negative weight");for(const t of small)assert(eq(moment(ws,t),pop(t)===0?q(2):pop(t)===1?one:half),"wrong moment")}
    verify(w);const initial=w.filter(a=>a[0]>0n).length;assert(initial<=2*K+m-1,"initial bound");
    // All coefficients are reduced modulo a prime. Full rank is an exact
    // certificate of rational independence when denominators are invertible.
    const dim=(m+1)*(m+1),ix=(x,l)=>x*(m+1)+l,mon=Array.from({length:dim},(_,i)=>i).filter(i=>Math.floor(i/(m+1))+(i%(m+1))<=deg);
    assert(mon.length===J,"monomial count");
    function polys(ws){
      const R=Array.from({length:n},()=>Array(dim).fill(0));R[0][0]=1;
      const A=Array.from({length:n},(_,s)=>qm(sub(moment(ws,s),one)));
      for(let u=1;u<n;u++){
        const bit=u&-u;
        for(const c of subs(u))if(c&bit){
          const k=pop(c);let mu=1;for(let i=1;i<k;i++)mu=mod(-mu*i);
          const min=31-Math.clz32(c&-c),t=(k===1?min+1:0);
          const factors=[[0,0,min],[1,0,1],[0,1,t],[0,2,A[c]]];
          const prev=R[u^c],out=R[u];
          for(let a=0;a<dim;a++)if(prev[a]){
            const x=Math.floor(a/(m+1)),l=a%(m+1);
            for(const [dx,dl,v] of factors)if(v&&x+dx+l+dl<=m)out[ix(x+dx,l+dl)]=mod(out[ix(x+dx,l+dl)]+mod(mu*v)*prev[a]);
          }
        }
      }
      const G=Array.from({length:n},()=>Array(J).fill(0));
      for(let s=1;s<n;s++)for(const t of subs(s)){
        const k=pop(t);let mu=1;for(let i=1;i<=k;i++)mu=mod(-mu*i);
        for(let i=0;i<J;i++)G[s][i]=mod(G[s][i]+mu*R[all^t][mon[i]]);
      }
      return G;
    }
    function select(G,order){
      const basis=[];const ids=[];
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
    const chosen=select(polys(w),order);assert(chosen.length===J,"initial rank");assert(singles.every(s=>chosen.includes(s)),"singleton basis");
    const missing=chosen.filter(s=>w[s][0]===0n);
    let repaired=null;
    for(let attempt=0;attempt<30;attempt++){
      const ws=w.slice();const eps=div(delta,q(BigInt(1000*(J+1)*(m+1)*(m+1)+attempt)));
      for(const s of missing){
        const z=pop(s);assert(z>=3,"missing correction class");
        ws[s]=add(ws[s],eps);
        for(const t of small)if(t&&(s&t)===t){
          if(pop(t)===2)ws[t]=sub(ws[t],eps);
          else ws[t]=add(ws[t],mul(eps,q(z-2)));
        }
        ws[0]=sub(ws[0],mul(eps,q((z-1)*(z-2)/2)));
      }
      verify(ws);
      assert(chosen.every(s=>ws[s][0]>0n)&&[...fixed].every(s=>ws[s][0]>0n),"missing support");
      if(select(polys(ws),chosen).length===J){repaired=ws;break}
    }
    assert(repaired!==null,"perturbation rank");
    const final=repaired.filter(a=>a[0]>0n).length;
    assert(final<=3*J+1,"sparse support bound");
    // Exact nested-offset unimodular basis: lowest degree j coefficient 1.
    for(let j=0;j<m;j++){
      let coeff=[1n];for(let i=0;i<m;i++)if(i!==j){
        const earlier=i-(j<i?1:0),c=BigInt(i-earlier),b=Array(coeff.length+1).fill(0n);
        for(let k=0;k<coeff.length;k++){b[k]+=c*coeff[k];b[k+1]+=coeff[k]}
        coeff=b;
      }
      assert(coeff.slice(0,j).every(c=>c===0n)&&coeff[j]===1n,"nested triangular basis");
    }
    return {d:m+1,initialTypes:initial,addedTypes:missing.length,finalTypes:final,rationalRank:J,twinClassBound:2*final,theoreticalBound:6*J+2};
  }
  const rows=[];for(let m=1;m<=6;m++)rows.push(run(m));
  return rows;
}
console.log(JSON.stringify(checkSparse(),null,2));
