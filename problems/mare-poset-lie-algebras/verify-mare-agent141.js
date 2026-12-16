// Independent exact arithmetic replay of Mare MO 502047, frozen A51 proof.
// Run with Node.js. Uses BigInt sparse matrices; E6 modular elimination has bounded exact integer products.
function verifyMare() {
  // All integer matrix operations are exact BigInt; the sole modular step
  // is a lower-rank certificate for the 27-dimensional E6 construction.
  const key=a=>a.join(",");
  const unit=(n,i)=>Array.from({length:n},(_,j)=>+(i===j));
  const addv=(a,b,k=1)=>a.map((v,i)=>v+k*b[i]);
  const dot=(a,b)=>a.reduce((s,v,i)=>s+v*b[i],0);
  const lex=(a,b)=>{for(let i=0;i<a.length;i++)if(a[i]!==b[i])return a[i]-b[i];return 0;};
  const check=(x,msg)=>{if(!x)throw Error(msg);};
  class Mat {
    constructor(n){this.n=n;this.a=new Map();}
    put(i,j,v){v=BigInt(v);if(v)this.a.set(i*this.n+j,v);else this.a.delete(i*this.n+j);return this;}
    get(i,j){return this.a.get(i*this.n+j)||0n;}
    plus(B,k=1n){const C=new Mat(this.n);C.a=new Map(this.a);for(const [p,v] of B.a){const t=(C.a.get(p)||0n)+k*v;if(t)C.a.set(p,t);else C.a.delete(p);}return C;}
    scale(k){const B=new Mat(this.n);for(const [p,v] of this.a)if(v*k)B.a.set(p,v*k);return B;}
    tr(){const B=new Mat(this.n);for(const [p,v] of this.a)B.put(p%this.n,Math.floor(p/this.n),v);return B;}
    mul(B){const n=this.n,C=new Mat(n),rows=Array.from({length:n},()=>[]);for(const [p,v] of B.a)rows[Math.floor(p/n)].push([p%n,v]);for(const [p,u] of this.a){const i=Math.floor(p/n);for(const [j,v] of rows[p%n])C.put(i,j,C.get(i,j)+u*v);}return C;}
    br(B){return this.mul(B).plus(B.mul(this),-1n);}
    eq(B){return this.plus(B,-1n).a.size===0;}
  }
  const graph=(n,edges)=>{const A=new Mat(n);for(const [i,j] of edges)A.put(j,i,1);return A;};
  function cartan(arms) {
    const n=1+arms.reduce((a,b)=>a+b,0),C=Array.from({length:n},(_,i)=>unit(n,i).map(x=>2*x));
    let j=1;for(const m of arms){let p=0;for(let k=0;k<m;k++,j++){C[p][j]=C[j][p]=-1;p=j;}}
    return C;
  }
  function serre(E,F,H,C,label) {
    const n=E.length,Z=new Mat(E[0].n);
    for(let i=0;i<n;i++)for(let j=0;j<n;j++){
      check(H[i].br(H[j]).eq(Z),label+" HH");
      check(H[i].br(E[j]).eq(E[j].scale(BigInt(C[i][j]))),label+" HE");
      check(H[i].br(F[j]).eq(F[j].scale(BigInt(-C[i][j]))),label+" HF");
      check(E[i].br(F[j]).eq(i===j?H[i]:Z),label+" EF");
      if(i!==j)for(const M of [E,F]){let V=M[j];for(let q=0;q<1-C[i][j];q++)V=M[i].br(V);check(V.eq(Z),label+" Serre");}
    }
    return true;
  }
  function simpleChecks(E,C,label) {
    const F=E.map(A=>A.tr()),H=E.map((A,i)=>A.br(F[i]));
    serre(E,F,H,C,label);
    return H;
  }
  const G2=[graph(8,[[0,1],[2,3],[2,4],[3,5],[4,5],[6,7]]),graph(8,[[1,2],[5,6]])];
  simpleChecks(G2,[[2,-3],[-1,2]],"G2");
  function weightOrbit(C,tip) {
    const n=C.length,S=new Map(),W=[unit(n,tip)];S.set(key(W[0]),W[0]);
    for(let k=0;k<W.length;k++)for(let i=0;i<n;i++){
      const b=addv(W[k],C.map(r=>r[i]),-W[k][i]);
      if(!S.has(key(b))){S.set(key(b),b);W.push(b);}
    }
    W.sort(lex);const idx=new Map(W.map((a,i)=>[key(a),i]));
    const E=Array.from({length:n},(_,i)=>{const A=new Mat(W.length);W.forEach((a,j)=>{if(a[i]===-1){const p=idx.get(key(addv(a,C.map(r=>r[i]))));check(p!==undefined,"weight orbit");A.put(p,j,1);}});return A;});
    return {W,E};
  }
  const c6=cartan([2,2,1]),c7=cartan([3,2,1]);
  const w6=weightOrbit(c6,2),w7=weightOrbit(c7,3);
  check(w6.W.length===27&&w7.W.length===56,"weight sizes");
  simpleChecks(w6.E,c6,"E6");simpleChecks(w7.E,c7,"E7");
  const e=w6.E,fold=[e[2].plus(e[4]),e[1].plus(e[3]),e[0],e[5]];
  simpleChecks(fold,[[2,-1,0,0],[-1,2,-2,0],[0,-1,2,-1],[0,0,-1,2]],"F4");
  function signedE6() {
    const E=[e[5],e[4],e[3],e[2],e[1],e[2].br(e[1].br(e[0]))],mask=2435149n,sgn=i=>((mask>>BigInt(i))&1n)?-1n:1n;
    let U=new Mat(27);
    E.forEach((A,i)=>{const B=new Mat(27);for(const [p,v] of A.a)B.a.set(p,v*sgn(i+27)*sgn(Math.floor(p/27))*sgn(p%27));U=U.plus(B);});
    check([...U.a.values()].every(v=>v===1n),"E6 signed nonnegative");
    const edges=[[11,0],[12,1],[15,1],[3,2],[16,2],[6,3],[18,3],[5,4],[7,4],[8,5],[20,5],[21,6],[8,7],[9,7],[10,8],[23,8],[10,9],[24,10],[13,11],[14,12],[25,12],[26,14],[25,15],[0,16],[18,16],[1,17],[19,17],[21,18],[22,19],[3,20],[23,20],[6,23],[24,23],[9,25],[26,25],[10,26]];
    check(U.eq(graph(27,edges)),"E6 literal poset");
    // All operations are integer exact; prime p=65521 verified by trial division.
    const p=65521;for(let d=2;d*d<=p;d++)check(p%d!==0,"prime");
    const mod=x=>((x%p)+p)%p;
    const inv=x=>{let y=1,b=x,n=p-2;while(n){if(n%2)y=mod(y*b);b=mod(b*b);n=Math.floor(n/2);}return y;};
    const toVec=A=>{const v=new Array(729).fill(0);for(const [k,x] of A.a)v[k]=Number(x%BigInt(p));return v.map(mod);};
    const pivots=new Map(),Q=[];
    function append(v){for(let k=0;k<v.length;k++){v[k]=mod(v[k]);if(v[k]===0)continue;const b=pivots.get(k);if(b){const a=v[k];for(let j=k;j<v.length;j++)v[j]=mod(v[j]-a*b[j]);}else{const c=inv(v[k]);for(let j=k;j<v.length;j++)v[j]=mod(v[j]*c);pivots.set(k,v);Q.push(v);return;}}}
    const D=U.tr();
    append(toVec(U));append(toVec(D));
    for(let q=0;q<Q.length&&Q.length<78;q++){const A=new Mat(27);Q[q].forEach((v,k)=>{if(v)A.a.set(k,BigInt(v));});for(const X of [U,D])append(toVec(A.br(X)));}
    check(pivots.size>=78,"E6 rank");
    return pivots.size;
  }
  const rank6=signedE6();
  const C=cartan([4,2,1]),units=Array.from({length:8},(_,i)=>unit(8,i)),roots=units.map(a=>a.slice()),seen=new Set(roots.map(key));
  for(let k=0;k<roots.length;k++)for(let i=0;i<8;i++){
    const a=roots[k],b=addv(a,units[i],-dot(C[i],a)),s=key(b);
    if(!seen.has(s)){seen.add(s);roots.push(b);}
    check(roots.length<=240,"root orbit");
  }
  roots.sort(lex);check(roots.length===240,"E8 root count");
  const idx=new Map(roots.map((a,i)=>[key(a),i]));
  const eps=(a,b)=>{let d=0;for(let i=0;i<8;i++){let t=b[i];for(let j=0;j<i;j++)t+=C[i][j]*b[j];d+=a[i]*t;}return d%2===0?1:-1;};
  const E=[],F=[],H=[],Gram=new Mat(248);
  for(let j=0;j<240;j++)Gram.put(j,j,1);
  for(let i=0;i<8;i++)for(let j=0;j<8;j++)Gram.put(240+i,240+j,C[i][j]);
  for(let i=0;i<8;i++){
    const a=units[i],m=a.map(x=>-x),X=new Mat(248),Y=new Mat(248),Z=new Mat(248);
    roots.forEach((b,j)=>{
      Z.put(j,j,dot(C[i],b));
      const b1=idx.get(key(addv(b,a))),b2=idx.get(key(addv(b,m)));
      if(key(b)===key(m))X.put(240+i,j,-1);else if(b1!==undefined)X.put(b1,j,eps(a,b));
      if(key(b)===key(a))Y.put(240+i,j,-1);else if(b2!==undefined)Y.put(b2,j,-eps(m,b));
    });
    for(let j=0;j<8;j++){X.put(idx.get(key(a)),240+j,-C[i][j]);Y.put(idx.get(key(m)),240+j,-C[i][j]);}
    check(X.tr().mul(Gram).eq(Gram.mul(Y)),"E8 Gram adjoint");
    E.push(X);F.push(Y);H.push(Z);
  }
  serre(E,F,H,C,"E8");
  const mask=36330007770707533922038131104067746549920721067367324840797083399393674n;
  const s=a=>((mask>>BigInt(idx.get(key(a))))&1n)?-1:1;
  const t=i=>((mask>>BigInt(240+i))&1n)?-1:1;
  for(let i=0;i<8;i++){
    const a=units[i];
    for(const b of roots){const d=addv(a,b);if(idx.has(key(d)))check(s(b)*s(d)*t(i)*eps(a,b)===1,"E8 root sign");}
    check(s(a)===s(a.map(x=>-x)),"E8 opposite root signs");
    for(let j=0;j<8;j++)check(t(i)*s(a)*t(j)*s(units[j])*C[i][j]>=0,"E8 Cartan sign");
  }
  const c=[6,5,4,3,2,4,2,3],Cc=C.map(row=>dot(row,c)),rows=[];
  check(key(Cc)==="0,0,0,0,1,0,0,0","E8 Cc");
  for(let i=0;i<8;i++){
    for(let j=0;j<i;j++)if(C[i][j]<0)for(let k=0;k<c[i]*c[j];k++)rows.push(addv(units[i],units[j]));
    for(let k=0;k<c[i]*Cc[i];k++)rows.push(units[i]);
  }
  check(rows.length===120,"E8 zero layer");
  for(let i=0;i<8;i++)for(let j=0;j<8;j++)check(rows.reduce((z,row)=>z+row[i]*row[j],0)===t(i)*s(units[i])*t(j)*s(units[j])*c[i]*c[j]*C[i][j],"E8 indicator Gram");
  const weights=C.map(row=>dot(row,c.map(x=>x*x)));
  check(key(weights)==="22,-2,-2,-2,-1,-8,-8,-18","E8 color isolation");
  return {G2:"exact Serre",E6:"exact Serre and independent rank "+rank6,F4:"exact folded Serre",E7:"exact Serre",E8:{roots:roots.length,zeroLayer:rows.length,Serre:"exact BigInt",adjoint:"exact BigInt",weights}};
}
if (typeof module !== "undefined") module.exports = verifyMare;
if (typeof require !== "undefined" && require.main === module) console.log(JSON.stringify(verifyMare(),null,2));
