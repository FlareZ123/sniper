function check() {
  const V = Array.from({length:27},(_,i)=>[i%3,Math.floor(i/3)%3,Math.floor(i/9)]);
  const P = V.map((v,i)=>v.find(x=>x!==0)===1?i:-1).filter(i=>i>=0);
  const D=V.map(u=>V.map(l=>u.reduce((s,x,i)=>s+x*l[i],0)%3));
  const orth=(...ls)=>V.map((_,i)=>i).filter(i=>ls.every(l=>D[i][l]===0));
  const counts={}, byTriple=[];
  let total=0, triples=0, max=0;
  for(const l of orth(1).filter(i=>P.includes(i)))
    for(const m of orth(3).filter(i=>P.includes(i)&&i!==l))
      for(const n of orth(9).filter(i=>P.includes(i)&&i!==l&&i!==m)) {
        triples++;
        const A=orth(l,m), B=orth(l,n), C=orth(m,n), H=orth(l,m,n);
        if(A.length!==3||B.length!==3||C.length!==3||![1,3].includes(H.length)) throw Error("bad intersection");
        let num=0, local=0;
        for(const a12 of A)for(const a13 of B)for(const a21 of A)
          for(const a23 of C)for(const a31 of B)for(const a32 of C)for(const b of H){
            let left=0, right=0;
            for(const ui of P){
              const [x,y,z]=V[ui]; let degree=0, lone=0;
              for(let j=0;j<P.length;j++){
                const li=P[j], [r,s,t]=V[li];
                if(D[ui][li])continue;
                const p=D[a12][li],q=D[a13][li],a=D[a21][li],c=D[a23][li],d=D[a31][li],e=D[a32][li],h=D[b][li];
                if((y*p+z*q+x*r)%3 || (x*a+z*c+y*s)%3 || (x*d+y*e+z*t)%3 ||
                  (2*x*p+2*y*a+z*h)%3 || (2*x*q+2*z*d+y*h)%3 || (2*y*c+2*z*e+x*h)%3) continue;
                degree++; lone=1<<j;
              }
              if(degree>=2)left++;else if(degree===1)right|=lone;
            }
            let k=left;for(let mask=right;mask;mask&=mask-1)k++;
            if(k>6)throw Error("cover bound fails");
            local=Math.max(local,k);max=Math.max(max,k);num++;total++;counts[k]=(counts[k]||0)+1;
          }
        byTriple.push({normals:[V[l],V[m],V[n]],coefficients:num,maxCover:local});
      }
  if(triples!==52||total!==52488)throw Error("wrong enumeration cardinality");
  return {triples,total,max,counts,byTriple};
}
console.log(JSON.stringify(check(),null,2));
