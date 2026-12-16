// Exact integer diagnostics for the two-row-type theorem.
// node two_row_types_agent21.js [maxK=75]
function assert(ok,msg){if(!ok)throw new Error(msg)}

function ceilDiv(a,b){return Math.floor((a+b-1)/b)}

function plan(k,r,b,c,z){
  const s=k-1-r,g=3*r+2,h=3*s+1,n=3*k;
  assert(b+c+z===n&&((b-c-2)%3===0)&&c>=2*h+1,"domain");
  const delta=(c-2*h+2*z)/3,a=Math.floor(b/3);
  assert(Number.isInteger(delta)&&delta>0&&r>=s+1,"exception parameters");
  let type,L=0,V=0,S,Q,T,K;
  if(z===0){
    type=r<2*a?"S2":"S4";
    if(type==="S2")L=delta;
  }else if(s===0){
    if(z>c+4){type="S2";V=delta}
    else {type=z<=2?"S4-small":"S4-one";V=z}
  }else if(z>=2&&c<=h*(z+2+3*a)){
    type="S2";L=Math.max(0,delta-z*(s+1));V=delta-L
  }else if(b===0){
    type="S4-minus";L=Math.max(0,z*(s-1)-h*Math.floor(z/3))
  }else type="S4";
  if(type==="S2"){
    S=2;Q=2*k-1;
    T=[[b*r-L,c*(r+1),V],[L,c*s,z*(s+1)-V]];
    K=[[-1,1,1],[-1,-1,1]];
  }else{
    S=4;Q=2*k-2;
    const X=c*r-2*delta+(type==="S4-one"||type==="S4-small"?V:0)-(type==="S4-minus"?L:0);
    T=[[b*(r+2),X,type==="S4-minus"?L:V],[0,X+c*(s-r+1),z*(s-1)+(type==="S4-one"||type==="S4-small"?V:0)-(type==="S4-minus"?L:0)]];
    K=[[1,-1,type==="S4-minus"?-1:1],[1,1,-1]];
  }
  const A=S===2?[[1,-1,0],[0,1,-1]]:[[-1,1,0],[0,-1,1]];
  return {type,k,r,s,g,h,b,c,z,delta,L,V,S,Q,T,K,A};
}

function mass(v,d){return Math.max(0,-v-3*d)-Math.max(0,-v)}

function lineCheck(vals,sizes,tot,dirs,m,S,Q,round=true){
  if(!m)return;
  let p=0,q=0,base=0,div=0;
  for(let j=0;j<vals.length;j++){
    const v=vals[j];base+=sizes[j]*v;div+=dirs[j]*tot[j];
    if(v===1)p+=sizes[j];if(v===-1)q+=sizes[j];
    assert(Number.isInteger(tot[j])&&tot[j]>=0&&tot[j]<=sizes[j]*m,"block range");
  }
  assert(m*(S-base)===3*div,"line sum");
  if(!round)return;
  let good=0;
  for(let mask=0;mask<(1<<vals.length);mask++){
    let sum=base,neg=q;
    for(let j=0;j<vals.length;j++){
      const count=(mask>>j&1)?ceilDiv(tot[j],m):Math.floor(tot[j]/m);
      sum+=3*dirs[j]*count;neg+=mass(vals[j],dirs[j])*count;
    }
    if(sum===S){good++;assert(neg<=Q,`rounded negative mass ${neg}>${Q}`)}
  }
  assert(good>0,"local integral rounding");
}

function check(P){
  const {type,k,r,s,g,h,b,c,z,T,K,A,S,Q}=P,rs=[g,h],cs=[b,c,z];
  for(let i=0;i<2;i++)lineCheck(A[i],cs,T[i],K[i],rs[i],S,Q,!(type==="S4-small"&&i===0));
  for(let j=0;j<3;j++)lineCheck(A.map(x=>x[j]),rs,T.map(x=>x[j]),K.map(x=>x[j]),cs[j],S,Q);
  if(type==="S4-small"){
    const D=(c-b-4)/3,H=(c+2*z-2)/3,X=T[0][1],Y=T[0][0];
    assert(X===g*D+Y+z,"row identity");
    const lo=v=>Math.max(0,v+D),hi=v=>Math.min(c,b+v+D,H-v);
    assert(lo(0)<=hi(0)&&lo(1)<=hi(1),"row intervals");
    assert(X>=(g-z)*lo(0)+z*lo(1)&&X<=(g-z)*hi(0)+z*hi(1),"total interval");
    // Literal construction of the special cases with balanced column degrees.
    if(k<=20){
      let x=Array.from({length:g},(_,i)=>lo(i<z?1:0));
      let left=X-x.reduce((a,b)=>a+b,0);
      for(let i=0;i<g;i++){let d=Math.min(left,hi(i<z?1:0)-x[i]);x[i]+=d;left-=d}
      assert(left===0,"allocate");
      let y=x.map((u,i)=>u-(i<z?1:0)-D);
      function balanced(rows,cols,base,step){
        let t=0,M=rows.map(v=>Array(cols).fill(base));
        for(let i=0;i<rows.length;i++)for(let j=0;j<rows[i];j++){M[i][t%cols]+=step;t++}
        return M;
      }
      const n=3*k,t=(c-z+4)/3,Mx=balanced(x,c,1,-3),My=balanced(y,b,-1,3);
      let B=Array.from({length:g},(_,i)=>[...My[i],...Mx[i],...Array.from({length:z},(_,j)=>i===j?3:0)]);
      B.push([...Array(b).fill(0),...Array.from({length:c},(_,j)=>j<t?2:-1),...Array(z).fill(1)]);
      assert(B.length===n&&B.every(row=>row.length===n),"dimensions");
      for(let i=0;i<n;i++)for(const row of [B[i],B.map(x=>x[i])]){
        assert(row.reduce((u,v)=>u+v,0)===S,"literal sum");
        assert(row.reduce((u,v)=>u+Math.max(0,-v),0)<=Q,"literal mass");
      }
      for(let i=0;i<n;i++)for(let j=0;j<n;j++){
        const val=A[i<g?0:1][j<b?0:j<b+c?1:2];
        assert((B[i][j]-val)%3===0,"literal residue")
      }
    }
  }
}

function run(maxK){
  let counts={};for(let k=2;k<=maxK;k++)for(let r=0;r<k;r++){
    let h=3*(k-1-r)+1;
    for(let c=2*h+1;c<=3*k;c++)for(let z=0;z<=3*k-c;z++){
      const b=3*k-c-z;if((b-c-2)%3!==0)continue;
      let P=plan(k,r,b,c,z);
      try{check(P)}catch(e){throw new Error(JSON.stringify(P)+": "+String(e))}
      counts[P.type]=(counts[P.type]||0)+1;
    }
  }return counts;
}

console.log(JSON.stringify(run(Number(process.argv[2]||75))));
