// Exact F2 horizontal-cube vs fixed-locus comparison; run node on this file.
function diagnostic() {
  const pop=x=>{let k=0;while(x){x&=x-1;k++}return k};
  const bits=x=>{let a=[];while(x){let b=x&-x;a.push(b);x^=b}return a};
  const sub=(a,b)=>(a&b)===a;
  function high(x){return x.toString(2).length-1}
  function rank(xs){const p=new Map();for(let x of xs){while(x){const h=high(x);if(p.has(h))x^=p.get(h);else{p.set(h,x);break}}}return p.size}
  function space(c,l,u,boundary){
    let idx=new Map(c.map((x,i)=>[x,i])),li=new Map(l.map((x,i)=>[x,i]));
    const bvec=(x,ix)=>boundary(x).reduce((v,z)=>ix.has(z)?v^(1n<<BigInt(ix.get(z))):v,0n);
    let pivot=new Map(),cycles=[];
    c.forEach((x,i)=>{let v=bvec(x,li),r=1n<<BigInt(i);while(v){let h=high(v);if(pivot.has(h)){let p=pivot.get(h);v^=p[0];r^=p[1]}else{pivot.set(h,[v,r]);break}}if(!v)cycles.push(r)});
    let q=new Map(),reps=[];
    function reduce(v){let z=0n;while(v){let h=high(v);if(!q.has(h))return [v,z];let p=q.get(h);v^=p[0];z^=p[1]}return [v,z]}
    for(const x of u){let [v]=reduce(bvec(x,idx));if(v)q.set(high(v),[v,0n])}
    for(const x of cycles){let [v,z]=reduce(x);if(v){let b=1n<<BigInt(reps.length);q.set(high(v),[v,z^b]);reps.push(x)}}
    return {c,idx,reps,project(v){let [a,b]=reduce(v);if(a)throw Error("noncycle");return b}};
  }
  function cube(U,make,map){
    let sets=[];for(let s=U;;s=(s-1)&U){sets.push(s);if(!s)break}
    const N=pop(U),levels=Array.from({length:N+1},()=>[]),H=new Map();
    for(const s of sets){let h=make(s);levels[pop(s)].push(s);H.set(s,h)}
    let dims=[],offset=new Map();
    for(const lev of levels){let o=0;for(const s of lev){offset.set(s,o);o+=H.get(s).reps.length}dims.push(o)}
    let ranks=[];
    for(const lev of levels){let cols=[];for(const s of lev){let h=H.get(s);for(let z of h.reps){let out=0n;for(let b of bits(U^s)){let t=s|b,k=H.get(t),v=0n;h.c.forEach((a,i)=>{if((z>>BigInt(i))&1n){let x=map(a,b);if(k.idx.has(x))v^=1n<<BigInt(k.idx.get(x))}});out^=k.project(v)<<BigInt(offset.get(t))}cols.push(out)}}ranks.push(rank(cols))}
    return dims.map((d,j)=>d-(ranks[j]||0)-(ranks[j-1]||0));
  }
  let complexes=0,comparisons=0,signs=0,examples={};
  for(let n=1;n<=4;n++){
    let V=(1<<n)-1,opts=Array.from({length:V+1},(_,x)=>x).filter(x=>pop(x)>1);
    for(let k=0;k<1<<opts.length;k++){
      let F=[0,...bits(V),...opts.filter((x,i)=>(k>>i)&1)],fs=new Set(F);
      if(F.some(x=>bits(x).some(b=>!fs.has(x^b))))continue;
      complexes++;
      function direct(w,i){return cube(V,s=>{
        let c=d=>F.filter(a=>a&&pop(a)===d+1&&pop(a&~s)===w);
        return space(c(i),c(i-1),c(i+1),a=>bits(a&s).map(b=>a^b).filter(Boolean))
      },(a,b)=>(a&b)?-1:a)}
      function fixed(W,q){let U=V^W,L=F.filter(a=>sub(W,a)).map(a=>a^W);return cube(U,s=>{
        let c=d=>L.filter(a=>sub(a,s)&&pop(a)===d+1);
        return space(c(q),c(q-1),c(q+1),a=>bits(a).map(b=>a^b))
      },a=>a)}
      for(let w=1;w<=n;w++)for(let i=0;i<n;i++){
        let d=direct(w,i),p=Array(n+1).fill(0);
        for(let W of F.filter(x=>pop(x)===w))fixed(W,i-w).forEach((v,j)=>p[j]+=v);
        if(d.join()!=p.join())throw Error("positive mismatch "+[n,k,w,i,d,p]);comparisons++;
      }
      for(let i=0;i<n;i++){
        let d=direct(0,i),p=fixed(0,i);
        if(i===0){let complete=opts.filter(x=>pop(x)===2).every(x=>fs.has(x));if(complete)p[1]=(p[1]||0)+1;else p[2]--}
        if(d.join()!=p.join())throw Error("zero mismatch "+[n,k,i,d,p]);comparisons++;
      }
      if(n===4&&F.length===8){let deg=bits(V).map(b=>F.filter(x=>pop(x)===2&&(x&b)).length).sort();if(deg.join()==="1,1,2,2"||deg.join()==="1,1,1,3")examples[deg.join()]={universal:direct(1,0)[0],reduced:fixed(0,0)}}
    }
    for(let I=0;I<=V;I++)for(let A=0;A<=V;A++)if(sub(A,I)){
      let B=I^A,epsilon=(a,i)=>bits(a).reduce((s,b)=>s+pop(i&(b-1)),0);
      for(let b of bits(A)){let x=pop(B&(b-1))+epsilon(A^b,I)-epsilon(A,I);if((x-pop(A&(b-1)))%2)throw Error("boundary sign");signs++}
      for(let b of bits(V^I)){let x=pop(B&(b-1))+epsilon(A,I|b)-epsilon(A,I);if((x-pop(I&(b-1))-pop(A))%2)throw Error("rotation sign");signs++}
    }
  }
  return {complexes,comparisons,integralSignIdentities:signs,examples};
}
console.log(JSON.stringify(diagnostic(), null, 2));
