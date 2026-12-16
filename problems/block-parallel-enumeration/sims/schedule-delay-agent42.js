// Agent42: small exact enumeration diagnostic. Uses Number only on n<=7 in check.
// Mathematical algorithm uses arbitrary-precision LCMs in general; this script is not a scalable implementation.
function* partitions(n, cap=n, prefix=[]) {
  if(n===0){yield prefix;return;}
  for(let j=Math.min(n,cap);j>=1;j--) yield* partitions(n-j,j,[...prefix,j]);
}

function gcd(a,b){while(b){[a,b]=[b,a%b]}return a}

function lcm(a,b){return a/gcd(a,b)*b}

function period(parts){return parts.reduce(lcm,1)}

function factors(L,n){let x=L,powers=[];for(let p=2;p<=n;p++){if(x%p!==0)continue;let q=1;while(x%p===0){x/=p;q*=p}powers.push(q)}return x===1?powers:null}

function* periodPartitions(n,L){
  const pp=factors(L,n);if(!pp)return;
  function* walk(s,c,b,pre){
    let missing=pp.filter(q=>b%q!==0);
    if(missing.some(q=>q>c)||missing.reduce((a,x)=>a+x,0)>s)return;
    if(s===0){if(b===L)yield pre;return}
    for(let d=Math.min(s,c);d>=1;d--)if(L%d===0)yield* walk(s-d,d,lcm(b,d),[...pre,d]);
  }
  yield* walk(n,n,1,[]);
}

function* choose(A,k,start=0,prefix=[]){
  if(k===0){yield prefix;return}
  for(let i=start;i<=A.length-k;i++)yield* choose(A,k-1,i+1,[...prefix,A[i]])
}

function* permutations(A,prefix=[]){
  if(!A.length){yield prefix;return}
  for(let i=0;i<A.length;i++)yield* permutations(A.filter((_,j)=>j!==i),[...prefix,A[i]])
}

function minus(A,B){let s=new Set(B);return A.filter(x=>!s.has(x))}

function groups(p){let m=new Map();for(let j of p)m.set(j,(m.get(j)||0)+1);return [...m].sort((a,b)=>b[0]-a[0])}

function* columns(A,j,m,pre=[]){
  if(j===0){yield pre;return}
  for(let C of choose(A,m))yield* columns(minus(A,C),j-1,m,[...pre,C])
}

function* matrices(A,j,m,kind,a){
  if(kind==="raw"){
    for(let C of choose(A,m))for(let P of permutations(minus(A,C))){
      yield C.map((x,r)=>[x,...P.slice(r*(j-1),(r+1)*(j-1))])
    }
  }else if(kind==="zero"){
    for(let C of columns(A,j,m))yield Array.from({length:m},(_,r)=>C.map(col=>col[r]))
  }else{
    let z=A[0],rest=A.slice(1);
    for(let h=0;h<a;h++)for(let B of choose(rest,m-1)){
      const D=[z,...B].sort((x,y)=>x-y);
      for(let C of columns(minus(A,D),j-1,m)){
        let cols=[...C.slice(0,h),D,...C.slice(h)];
        yield Array.from({length:m},(_,r)=>cols.map(col=>col[r]))
      }
    }
  }
}

function* enumerate(n,kind,L=null){
  for(let p of (L===null?partitions(n):periodPartitions(n,L))){
    let gs=groups(p),b=1;
    let hs=gs.map(([j,m])=>{let a=gcd(b,j);b=lcm(b,j);return [j,m,a]});
    function* walk(A,i,rows){
      if(i===hs.length){yield rows;return}
      let [j,m,a]=hs[i];
      for(let B of choose(A,j*m))for(let M of matrices(B,j,m,kind,a))yield* walk(minus(A,B),i+1,[...rows,...M])
    }
    yield* walk(Array.from({length:n},(_,i)=>i),0,[])
  }
}

function canonRaw(rows){return JSON.stringify(rows.slice().sort((a,b)=>b.length-a.length||a[0]-b[0]))}

function trace(rows){let L=period(rows.map(r=>r.length));return Array.from({length:L},(_,t)=>rows.map(r=>r[t%r.length]).sort((a,b)=>a-b).join(","))}

function key(rows,kind){
  if(kind==="raw")return canonRaw(rows);
  let t=trace(rows);
  if(kind==="zero")return JSON.stringify(t);
  let best=null;for(let h=0;h<t.length;h++){let s=JSON.stringify([...t.slice(h),...t.slice(0,h)]);if(best===null||s<best)best=s}return best;
}

function brute(n){
  let raw=new Map();
  for(let P of permutations(Array.from({length:n},(_,i)=>i)))for(let b=0;b<(1<<(n-1));b++){
    let rows=[],r=[];for(let i=0;i<n;i++){r.push(P[i]);if(i===n-1||(b>>i&1)){rows.push(r);r=[]}}
    raw.set(canonRaw(rows),rows);
  }return [...raw.values()];
}

function check(){
 let expected=[[1,1,1],[3,3,2],[13,13,6],[73,67,24],[501,471,120],[4051,3591,795],[37633,33573,5565]];
 let out=[];
 for(let n=1;n<=7;n++){
  let br=n<=6?brute(n):null;
  let counts=[];
  let allp=[...partitions(n)],Ls=new Set(allp.map(period));
  for(let L=1;L<=Math.max(...Ls)+3;L++){
    let want=allp.filter(p=>period(p)===L).map(JSON.stringify).sort();
    let got=[...periodPartitions(n,L)].map(JSON.stringify).sort();
    if(JSON.stringify(want)!==JSON.stringify(got))throw Error("period partitions "+n+" "+L)
  }
  for(let kind of ["raw","zero","star"]){
    let got=new Set(),by=new Map();
    for(let r of enumerate(n,kind)){let k=key(r,kind);if(got.has(k))throw Error("duplicate");got.add(k);let L=period(r.map(x=>x.length));if(!by.has(L))by.set(L,new Set());by.get(L).add(k)}
    if(br){let w=new Set(br.map(r=>key(r,kind)));if(w.size!==got.size||[...w].some(k=>!got.has(k)))throw Error("brute mismatch")}
    for(let L of Ls){let q=new Set();for(let r of enumerate(n,kind,L)){let k=key(r,kind);if(q.has(k)||!by.get(L).has(k))throw Error("filtered mismatch");q.add(k)}if(q.size!==by.get(L).size)throw Error("filtered count")}
    if([...enumerate(n,kind,Math.max(...Ls)+1)].length)throw Error("infeasible");
    counts.push(got.size)
  }
  if(JSON.stringify(counts)!==JSON.stringify(expected[n-1]))throw Error("count mismatch "+n);
  out.push([n,...counts])
 }
 return out;
}
console.log(JSON.stringify(check()));
