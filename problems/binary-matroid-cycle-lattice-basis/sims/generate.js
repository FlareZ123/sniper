// Exact enumeration and witness generation. Run: node generate.js > basis_cert.txt
function pop32(x) {x=x-((x>>>1)&0x55555555);x=(x&0x33333333)+((x>>>2)&0x33333333);return (((x+(x>>>4))&0x0F0F0F0F)*0x01010101)>>>24;}

function bitIndex(x){return 31-Math.clz32(x&-x);}

function* permutations(a,k=0){if(k===a.length){yield a.slice();return;}for(let i=k;i<a.length;i++){[a[k],a[i]]=[a[i],a[k]];yield* permutations(a,k+1);[a[k],a[i]]=[a[i],a[k]];}}

function enumerate(r){
 const N=1<<r,extras=[],idx=new Int32Array(N).fill(-1);let unit=0;
 for(let a=1;a<N;a++){if(!(a&(a-1)))unit|=1<<a;else{idx[a]=extras.length;extras.push(a);}}
 const m=extras.length,kmax=N/2-1-r,split=m>>1,lim=2**m;
 const seen=new Uint32Array(Math.ceil(lim/32)),get=z=>!!(seen[z>>>5]&(1<<(z&31)));
 let count=0,orbit=0,bases=0;const mark=z=>{if(!get(z)){seen[z>>>5]|=1<<(z&31);++count;++orbit;}};
 const tables=[];
 for(const p of permutations(Array.from({length:r},(_,i)=>i))){
  const im=extras.map(a=>{let b=0;for(let j=0;j<r;j++)if(a&(1<<j))b|=1<<p[j];return 1<<idx[b];});
  const l=new Uint32Array(2**split),h=new Uint32Array(2**(m-split));
  for(let z=1;z<l.length;z++)l[z]=l[z&(z-1)]|im[bitIndex(z)];
  for(let z=1;z<h.length;z++)h[z]=h[z&(z-1)]|im[split+bitIndex(z)];
  tables.push([l,h]);
 }
 const out=[];let expected=0;
 for(let z=0;z<lim;z++){
  if(pop32(z)>kmax)continue;++expected;if(get(z))continue;
  let mask=unit;for(let x=z;x;x&=x-1)mask|=1<<extras[bitIndex(x)];
  mask>>>=0;const S=[];for(let x=mask;x;x&=x-1)S.push(bitIndex(x));
  const B=[];orbit=0;
  function dfs(start,span){
   if(B.length===r){
    ++bases;const inv=new Int32Array(N),coord=new Int32Array(N);
    for(let x=1;x<N;x++){inv[x]=inv[x&(x-1)]^B[bitIndex(x)];coord[inv[x]]=x;}
    let y=0;for(const a of S){const i=idx[coord[a]];if(i>=0)y|=1<<i;}
    if(!get(y)){const l=y&((1<<split)-1),h=y>>>split;for(const [a,b] of tables)mark(a[l]|b[h]);}
    return;
   }
   for(let j=start;j+r-B.length<=S.length;j++){
    const a=S[j];if(span&(1<<a))continue;let sp=span;
    for(let b=span;b;b&=b-1)sp|=1<<(a^bitIndex(b));
    B.push(a);dfs(j+1,sp);B.pop();
   }
  }
  dfs(0,1);if(!get(z))throw Error("orbit omitted its representative");out.push([r,mask,orbit]);
 }
 if(count!==expected)throw Error("incomplete cover");
 return {out,count,bases};
}

function v2(x){if(x<0n)x=-x;let k=0;while(!(x&1n)){x>>=1n;++k;}return k;}

function div(a,b){if(a%b)throw Error("nonexact elimination");return a/b;}

function choose(A,order){
 const D=order.map(i=>A[i].slice()),I=order.slice(),m=D.length,n=D[0].length;let prev=1n;
 for(let k=0;k<n;k++){
  let v=Infinity,pi=-1,pj=-1;
  for(let i=k;i<m;i++)for(let j=k;j<n;j++)if(D[i][j]){const w=v2(D[i][j]);if(w<v){v=w;pi=i;pj=j;}}
  if(pi<0)throw Error("rank deficiency");
  [D[k],D[pi]]=[D[pi],D[k]];[I[k],I[pi]]=[I[pi],I[k]];
  if(pj!==k)for(const row of D)[row[k],row[pj]]=[row[pj],row[k]];
  const p=D[k][k];for(let i=k+1;i<m;i++){const c=D[i][k];for(let j=k+1;j<n;j++)D[i][j]=div(p*D[i][j]-c*D[k][j],prev);D[i][k]=0n;}
  prev=p;
 }
 return I.slice(0,n);
}

function check(A,I){
 const n=A[0].length,m=A.length,D=Array.from({length:n},(_,j)=>[...I.map(i=>A[i][j]),...A.map(row=>row[j])]);let prev=1n;
 for(let k=0;k<n;k++){
  let pi=k;while(pi<n&&!D[pi][k])++pi;if(pi===n)return false;
  [D[k],D[pi]]=[D[pi],D[k]];const p=D[k][k];
  for(let i=0;i<n;i++)if(i!==k){const c=D[i][k];for(let j=0;j<n+m;j++)if(j!==k)D[i][j]=div(p*D[i][j]-c*D[k][j],prev);D[i][k]=0n;}
  prev=p;
 }
 for(let i=0;i<n;i++){if(!D[i][i])return false;for(let j=0;j<n;j++)if(i!==j&&D[i][j])return false;for(let j=n;j<n+m;j++)if(D[i][j]%D[i][i])return false;}
 return true;
}

function generate(){
 let lines=["# r column_mask orbit_size row_parameters (decimal)"],stats=[],attempts=0;
 for(let r=3;r<=5;r++){
  const {out,count,bases}=enumerate(r);stats.push({r,reps:out.length,normalized:count,bases});
  for(const [rr,mask,sz] of out){
   const S=[];for(let x=mask;x;x&=x-1)S.push(bitIndex(x));const A=Array.from({length:(1<<r)-1},(_,i)=>S.map(a=>BigInt(pop32((i+1)&a)&1)));
   let order=Array.from({length:A.length},(_,i)=>i),w=null;
   for(let t=0;t<A.length;t++){++attempts;const I=choose(A,order);if(check(A,I)){w=I.map(i=>i+1).sort((a,b)=>a-b);break;}order.push(order.shift());}
   if(!w)throw Error("no witness for "+mask);
   lines.push([rr,mask,sz,...w].join(" "));
  }
 }
 return {certificate:lines.join("\n")+"\n",stats,attempts};
}
const result=generate();
console.error(JSON.stringify({stats:result.stats,attempts:result.attempts}));
process.stdout.write(result.certificate);
