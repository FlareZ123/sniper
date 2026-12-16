function checkAnchoredFactorization() {
  const key = x => [...new Set(x)].sort().join(",");
  const arr = x => x ? x.split(",") : [];
  const inter = (a,b) => key(arr(a).filter(x=>b.has(x)));
  const sub = (a,b) => [...a].every(x=>b.has(x));
  const assert = (p,m) => {if(!p) throw Error(m)};
  const words = s => new Set(s.map(x=>key(x)));
  const eq = (a,b) => a.size===b.size&&sub(a,b);
  const reps = xs => {xs=[...new Set(xs)].sort((a,b)=>a-b);return [xs[0]-1,...xs.flatMap((x,i)=>i===0?[x]:[(x+xs[i-1])/2,x]),xs[xs.length-1]+1]};
  const base = new Set(), branch = new Set();
  for(const x of reps([-1,0,1,3,4,5])){
    base.add(key([["a",1,3],["b",-1,1],["c",3,4],["k",0,5]].filter(([v,l,u])=>x>=l&&x<=u).map(z=>z[0])));
  }
  assert(eq(base,words([[],["b"],["k"],["b","k"],["a","k"],["c","k"],["a","b","k"],["a","c","k"]])),"base labels");
  // Coordinates scaled by 10. Critical x includes all crossings of y=x
  // with horizontal lines, all vertical lines and all segment endpoints.
  const yr=[0,20,40,60,8,22,10,50,10,20];
  for(const x of reps([0,20,40,60,28,32,30,10,50,...yr])){
    for(const y of reps([...yr,x])){
      const labels=[];
      for(const [v,xl,xu,yl,yu] of [["b",0,20,0,20],["d",20,40,20,40],["f",40,60,40,60],["k",28,32,8,22],["c",30,30,10,20]]){
        if(x>=xl&&x<=xu&&y>=yl&&y<=yu)labels.push(v);
      }
      if(x===y&&x>=10&&x<=50)labels.push("e");
      branch.add(key(labels));
    }
  }
  const expected=words([[],["b"],["d"],["f"],["k"],["b","e"],["d","e"],["e","f"],["d","k"],["c","k"],["b","d","e"],["d","e","f"],["c","d","k"]]);
  assert(eq(branch,expected),"branch labels");
  function info(C,old=false){
    const W=[...C].map(arr),V=[...new Set(W.flat())].sort();
    const M=new Map(), F=new Set(), holes=[];
    for(const i of V)if(!C.has(i)){
      const wi=W.filter(w=>w.includes(i));
      const N=new Set(wi.flat().filter(j=>j!==i));
      const core=new Set(wi[0].filter(j=>wi.every(w=>w.includes(j))));
      const edge=wi.filter(w=>w.length===3).map(w=>w.filter(j=>j!==i));
      const reach=new Set([[...N][0]]);
      let changed=true;
      while(changed){changed=false;for(const [x,y] of edge){if(reach.has(x)&&!reach.has(y)){reach.add(y);changed=true}if(reach.has(y)&&!reach.has(x)){reach.add(x);changed=true}}}
      assert(N.size>0&&reach.size===N.size&&edge.length===N.size-1,"missing-singleton link not a tree");
      if(core.size>1)assert(C.has(key(core)),"missing anchored core");
      else assert(wi.filter(w=>w.length===2).length>=2,"unanchored pair lemma");
      const free=old||core.size===1;
      if(free)F.add(i);
      M.set(i,free?N:core);
    }
    const pairs=new Map();
    for(const w of W.filter(w=>w.length===3))for(let k=0;k<3;k++){
      const p=key(w.filter((_,l)=>k!==l));
      if(!pairs.has(p))pairs.set(p,[]);
      pairs.get(p).push(w[k]);
    }
    for(const [p,thirds] of pairs)if(!C.has(p)){
      assert(thirds.length===1,"nonunique missing pair");
      holes.push([...arr(p),thirds[0]]);
    }
    return {V,M,F,holes,W};
  }
  function blocks(C,old=false){
    const I=info(C,old);
    function close(S){
      let prev=-1;
      while(prev!==S.size){prev=S.size;
        for(const i of S)if(I.M.has(i))for(const j of I.M.get(i))S.add(j);
        for(const [i,j,k] of I.holes)if(S.has(i)&&S.has(j))S.add(k);
      }
      return S;
    }
    const L=[...new Map(I.W.filter(w=>w.length).map(w=>{const S=close(new Set(w));return [key(S),S]})).values()];
    let repeat=true;
    while(repeat){repeat=false;
      outer:for(let i=0;i<L.length;i++)for(let j=i+1;j<L.length;j++){
        if([...I.F].some(x=>L[i].has(x)&&L[j].has(x))){
          L[i]=close(new Set([...L[i],...L[j]]));L.splice(j,1);repeat=true;break outer;
        }
      }
    }
    return L.filter((S,i)=>!L.some((T,j)=>i!==j&&sub(S,T)&&(S.size<T.size||j<i)));
  }
  function project(C,S){return new Set([...C].map(w=>inter(w,S)))}
  function verify(C,L){
    let attainable=new Set();
    for(const S of L){
      const P=project(C,S);
      assert([...P].every(w=>C.has(w)),"projection not subcode");
      const N=new Set([...attainable,...P]);
      for(const a of attainable)for(const b of P)N.add(inter(a,new Set(arr(b))));
      assert([...N].every(w=>C.has(w)),"forbidden mixed label");
      attainable=N;
    }
    assert([...C].every(w=>attainable.has(w)),"uncovered codeword");
  }
  let branchTests=0;
  for(const q of [1,2,3,5,10,20,50,100]){
    const C=new Set(base);
    for(let i=0;i<q;i++)for(const w of branch)C.add(key(arr(w).map(v=>["d","e","f"].includes(v)?v+i:v)));
    const D=new Set([...C,"a,b"]);
    const L=blocks(D),old=blocks(D,true);
    verify(C,blocks(C));verify(D,L);
    const target=L.find(S=>S.has("a"));
    assert(target&&key(target)==="a,b,c,k","target block");
    assert(old.length===1&&old[0].size===4+3*q,"old full block");
    assert(L.length===2*q+1,"number of blocks: "+L.map(key).join(";"));
    branchTests++;
  }
  // Direct exhaustive search for any admissible projection cover which
  // avoids a calculated block: this searches alternatives without
  // assuming the closure rules. Small random locally-good codes only.
  let seed=217183;
  const rnd=()=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)/4294967296};
  let coverTests=0,nodes=0,randomCodes=0;
  for(let trial=0;trial<240;trial++){
    const n=4+trial%3,V=Array.from({length:n},(_,i)=>String(i));
    const triples=[], pairs=[];
    for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){
      pairs.push([V[i],V[j]]);
      for(let k=j+1;k<n;k++)if(rnd()<0.28)triples.push([V[i],V[j],V[k]]);
    }
    const C=words([[],...triples]);
    for(const p of pairs){
      const d=triples.filter(t=>p.every(x=>t.includes(x))).length;
      if(d>=2||(d===1&&rnd()<0.5)||(d===0&&rnd()<0.20))C.add(key(p));
    }
    for(const v of V){
      const W=[...C].map(arr).filter(w=>w.includes(v));
      const N=new Set(W.flat().filter(x=>x!==v)),E=W.filter(w=>w.length===3).map(w=>w.filter(x=>x!==v));
      const R=new Set([[...N][0]]);let more=true;
      while(more){more=false;for(const [x,y] of E){if(R.has(x)&&!R.has(y)){R.add(y);more=true}if(R.has(y)&&!R.has(x)){R.add(x);more=true}}}
      if(!N.size||R.size!==N.size||E.length!==N.size-1||rnd()<0.4)C.add(v);
    }
    const L=blocks(C);verify(C,L);randomCodes++;
    const req=[...C].filter(w=>w&&!([...C].some(v=>v!==w&&sub(new Set(arr(w)),new Set(arr(v))))));
    const candidates=[];
    for(let mask=1;mask<(1<<n);mask++){
      const S=new Set(V.filter((_,i)=>mask>>i&1)),P=project(C,S);
      if([...P].some(w=>!C.has(w)))continue;
      const covered=req.filter(w=>sub(new Set(arr(w)),S));
      if(covered.length)candidates.push({S,P,covered});
    }
    for(const B of L){
      const A=candidates.filter(z=>!sub(B,z.S));
      function search(todo,attain){
        nodes++;
        if(!todo.length)return true;
        const w=[...todo].sort((a,b)=>A.filter(z=>z.covered.includes(a)).length-A.filter(z=>z.covered.includes(b)).length)[0];
        for(const z of A.filter(t=>t.covered.includes(w))){
          const N=new Set([...attain,...z.P]);let bad=false;
          outer:for(const x of attain)for(const y of z.P){const s=inter(x,new Set(arr(y)));if(!C.has(s)){bad=true;break outer}N.add(s)}
          if(!bad&&search(todo.filter(x=>!z.covered.includes(x)),N))return true;
        }
        return false;
      }
      assert(!search(req,new Set()),"counterexample to finest cover");
      coverTests++;
    }
  }
  return {baseLabels:base.size,branchLabels:branch.size,branchTests,randomCodes,coverTests,searchNodes:nodes};
}
console.log(JSON.stringify(checkAnchoredFactorization()));
