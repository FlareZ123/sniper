// Exact rational witness replay for the A147 rank-three candidate.
// This diagnostic samples fixed rational masks/gauges; the polynomial-time
// deterministic conditional-expectations compiler is proved in the manuscript.
function maskedRankThreeDiagnostic() {
  // Independent exact finite-instance witness compiler. No floating-point arithmetic.
  const abs=x=>x<0n?-x:x;
  function gcd(a,b){a=abs(a);b=abs(b);while(b){let t=a%b;a=b;b=t;}return a||1n}
  function F(n,d=1n){n=BigInt(n);d=BigInt(d);if(!d)throw Error("zero denominator");if(d<0n){n=-n;d=-d}let g=gcd(n,d);return [n/g,d/g]}
  const add=(a,b)=>F(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),sub=(a,b)=>F(a[0]*b[1]-b[0]*a[1],a[1]*b[1]),mul=(a,b)=>F(a[0]*b[0],a[1]*b[1]),div=(a,b)=>F(a[0]*b[1],a[1]*b[0]),neg=a=>[-a[0],a[1]],eq=(a,b)=>a[0]===b[0]&&a[1]===b[1];
  const Z=F(0),ONE=F(1),TWO=F(2),L=409700n,M=100n*L,delta=F(1,L);
  function assert(x,msg){if(!x)throw Error(msg)}
  let state;
  function random(){state=(1664525n*state+1013904223n)&0xffffffffn;return F(1n+state,4294967297n)}
  const gauges=()=>add(ONE,random());
  function common(v){let d=v[0][1]*v[1][1]*v[2][1];return [v.map(x=>x[0]*(d/x[1])),d]}
  function dot(r,c){return [(r[0][0]*c[0][0]+r[0][1]*c[0][1]+r[0][2]*c[0][2])*M,r[1]*c[1]]}
  function floor(n,d){return n>=0n?n/d:-((-n+d-1n)/d)}
  function rawWitness(b){const a=F(1,2);return {a,b,c:add(a,b),d:mul(a,b),e:mul(b,b),f:add(b,b),zero:Z,one:ONE,two:TWO}}
  function build(raw,reference) {
    state=9713827n;
    const values=new Map(),adds=[],muls=[];let serial=0;
    function put(n,v){assert(!values.has(n),"duplicate "+n);values.set(n,v);return n}
    function fresh(v){return put("v"+(++serial),v)}
    function val(n){assert(values.has(n),"unknown "+n);return values.get(n)}
    function gate(op,x,y,z){const v=(op==="+"?add:mul)(val(x),val(y));if(z===undefined)z=fresh(v);else if(!reference)assert(eq(v,val(z)),"bad gate "+op+" "+x+" "+y+" "+z);(op==="+"?adds:muls).push([x,y,z]);return z}
    put("ONE",ONE);put("TWO",TWO);let H=put("C0",F(3,2));
    for(let i=0;i<7;i++){const twice=gate("+",H,H),squared=gate("*",H,H),target=gate("+",squared,"TWO"),e=sub(val(H),ONE),n=put("C"+(i+1),add(ONE,mul(e,e)));gate("+",n,twice,target);H=n}
    const eta=sub(val(H),ONE);
    for(const n of Object.keys(raw)){const q=add(F(10),random());put("Q"+n,q);put("P"+n,add(add(q,TWO),reference?Z:mul(eta,raw[n])))}
    const p=x=>"P"+x,q=x=>"Q"+x;
    function equality(left,right){const t=fresh(add(F(20),random())),u=fresh(add(F(20),random()));let x=gate("+",t,u);for(const n of left)x=gate("+",x,n);let y=t;for(const n of right)y=gate("+",y,n);gate("+",y,u,x)}
    function rawAdd(x,y,z){equality([p(x),p(y),q(z)],[p(z),q(x),q(y),"TWO"])}
    function rawMul(x,y,z){const product=(a,b)=>gate("*",a,b);
      equality([product(p(x),p(y)),product(q(x),q(y)),product("TWO",q(x)),product("TWO",q(y)),product("TWO","TWO"),product(H,q(z)),product(H,"TWO"),p(z)],[product(p(x),q(y)),product(q(x),p(y)),product("TWO",p(x)),product("TWO",p(y)),product(H,p(z)),q(z),"TWO"])}
    equality([p("a"),p("a"),"ONE"],[q("a"),q("a"),"TWO","TWO",H]);
    equality([p("zero")],[q("zero"),"TWO"]);
    equality([p("one"),"ONE"],[q("one"),"TWO",H]);
    equality([p("two"),"TWO"],[q("two"),"TWO",H,H]);
    rawAdd("a","b","c");rawAdd("b","b","f");rawMul("a","b","d");rawMul("b","b","e");
    for(const v of values.values())assert(v[0]*2n>=v[1]&&v[0]<=4096n*v[1],"scalar bounds");
    const rows=[],cols=[],observations=[],nonzero=[],reverse=[],rowNames=[],colNames=[];
    function row(name,v){let i=rows.length;rows.push(common(v));observations.push(new Map());nonzero.push(new Set());reverse.push(-1);rowNames.push(name);return i}
    function col(name,v){let j=cols.length;cols.push(common(v));colNames.push(name);return j}
    function observe(i,j,a=0n){let old=observations[i].get(j);assert(old===undefined||old===a*M,"inconsistent exact "+rowNames[i]+" "+colNames[j]);observations[i].set(j,a*M)}
    function nz(i,j){nonzero[i].add(j)}
    function point(name,x,y,z,fixed=false){let v=[x,add(y,z),z];if(!fixed){let g=gauges();v=v.map(t=>mul(t,g))}let i=row(name,v);if(fixed){v.forEach((t,j)=>{assert(t[1]===1n,"noninteger fixed");observe(i,j,t[0])})}else nz(i,2);return i}
    function line(name,a,b,c){let g=mul(delta,gauges());return col(name,[a,b,sub(c,b)].map(t=>mul(t,g)))}
    col("A1",[ONE,Z,Z]);col("A2",[Z,ONE,Z]);col("A3",[Z,Z,ONE]);
    const e1=point("e1",ONE,Z,Z,true),e2=point("e2",Z,ONE,Z,true);
    point("w",Z,neg(ONE),ONE,true);
    const Fp=point("F",ONE,neg(ONE),Z,true),O=point("O",Z,Z,ONE,true);
    const carrier=line("carrier",Z,neg(ONE),Z);observe(e1,carrier);observe(O,carrier);nz(e2,carrier);
    const U=new Map(),V=new Map(),S=new Map(),X=new Map(),Y=new Map(),D=new Map();
    for(const [name,v] of values){
      const fix=name==="ONE"||name==="TWO"||name==="C0";
      const i=fix?point("U"+name,F(v[0]),Z,F(v[1]),true):point("U"+name,v,Z,ONE);
      const k=point("V"+name,Z,v,ONE);U.set(name,i);V.set(name,k);
      observe(i,carrier);observe(k,0);
      const sj=line("S"+name,neg(ONE),neg(ONE),v),xj=line("X"+name,neg(ONE),Z,v),yj=line("Y"+name,Z,neg(ONE),v);
      S.set(name,sj);X.set(name,xj);Y.set(name,yj);
      for(const [a,b] of [[i,sj],[k,sj],[Fp,sj],[i,xj],[e2,xj],[k,yj],[e1,yj]])observe(a,b);
      for(const j of [sj,xj,yj])nz(O,j);
    }
    for(const [x,y,z] of adds){const i=point("ADD "+x+" "+y+" "+z,val(x),val(y),ONE);observe(i,X.get(x));observe(i,Y.get(y));observe(i,S.get(z))}
    for(const [x,y,z] of muls){
      if(!D.has(y)){const j=point("J"+y,ONE,val(y),ONE);observe(j,X.get("ONE"));observe(j,Y.get(y));const d=line("D"+y,val(y),neg(ONE),Z);D.set(y,d);observe(O,d);observe(j,d);nz(e2,d)}
      const i=point("MUL "+x+" "+y+" "+z,val(x),val(z),ONE);observe(i,X.get(x));observe(i,Y.get(z));observe(i,D.get(y));
    }
    const originalRows=rows.length;
    for(let j=0;j<cols.length;j++){
      const basis=j<3?[0,1,2]:[0,1,j];
      const [[a,b,c],den]=cols[j];const column=[F(a,den),F(b,den),F(c,den)];
      const target=[[2n,1n,L],[1n,2n,L],[1n,1n,2n*L],[4n,4n,4n*L]];
      target.forEach((t,k)=>{
        const v=t.map(n=>F(n));if(j>=3)v[2]=div(sub(sub(v[2],mul(v[0],column[0])),mul(v[1],column[1])),column[2]);
        const i=row("private "+j+" "+k,v);basis.forEach((b,h)=>observe(i,b,t[h]));if(k<3)reverse[i]=j;
      })
    }
    return {rows,cols,observations,nonzero,reverse,rowNames,colNames,originalRows,scalars:values.size,addGates:adds.length,mulGates:muls.length,eta};
  }
  const ref=build(rawWitness(Z),true),n=ref.rows.length,m=ref.cols.length;
  const lo=[];let largest=0n,exact=0,zeros=0,nonzeros=0;
  for(let i=0;i<n;i++){let line=[];for(let j=0;j<m;j++){const [a,b]=dot(ref.rows[i],ref.cols[j]);const obs=ref.observations[i].get(j);let k=obs===undefined?floor(a,b):obs;if(obs!==undefined)exact++;else if(a===0n)zeros++;if(ref.nonzero[i].has(j)){nonzeros++;assert(k>=1n||k+1n<=-1n,"zero admitted "+ref.rowNames[i]+" "+ref.colNames[j])}largest=abs(k)>largest?abs(k):largest;line.push(k)}lo.push(line)}
  let checked=0;
  for(const b of [F(-1),F(0),F(1),F(3,7)]){
    const act=build(rawWitness(b),false);assert(act.rows.length===n&&act.cols.length===m,"dimensions differ");
    for(let i=0;i<n;i++)for(let j=0;j<m;j++){
      const [a,d]=dot(act.rows[i],act.cols[j]),k=lo[i][j],obs=ref.observations[i].get(j);
      if(obs!==undefined){assert(a===k*d,"exact observation violated "+ref.rowNames[i]+" "+ref.colNames[j]);checked+=2;}
      else {assert(a>=k*d&&a<=(k+1n)*d,"interval failed "+ref.rowNames[i]+" "+ref.colNames[j]+" ref "+k+" actual "+floor(a,d));checked+=2;}
    }
  }
  return {status:"PASS",witnesses:4,rows:n,originalRows:ref.originalRows,originalCols:m,doubledCols:2*m,checkedLiteralEntries:checked,exactObservations:exact,zeroReferenceStars:zeros,nonzeroGuards:nonzeros,scalars:ref.scalars,addGates:ref.addGates,mulGates:ref.mulGates,maxAbsEndpoint:largest.toString(),etaDenominator:ref.eta[1].toString(),limitations:"Deterministic rational sample masks/gauges, not exhaustive all-instance grid algorithm or proof of soundness."};
}
console.log(JSON.stringify(maskedRankThreeDiagnostic(),null,2));
