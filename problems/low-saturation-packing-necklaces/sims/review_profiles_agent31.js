/* Independent exact profile-relation certificate, Agent 31.
   Node.js 18+, no dependencies. All reachability operations are exact.
   Profile distances are capped at the corresponding packing radius. */
function verify() {
  const fail=(p,msg)=>{if(!p)throw Error(msg)};
  const key=a=>a.join(",");
  function build(s,ops,extra=[]) {
    const n=s.length, S=[], ids=new Map(), transitions={};
    const insert=x=>{let k=key(x);if(!ids.has(k)){ids.set(k,S.length);S.push(x)}return ids.get(k)};
    for(let i=0;i<n;i++)insert(s.map((a,j)=>j===i?0:a));
    for(let x of extra)insert(x);
    function successors(x,op) {
      // Introduce a whole edge/triangle/square piece from a single left port.
      // Enumerate all assignments to the new vertices, directly check their
      // distances within the piece and to previous occurrences of each color.
      const d=op==="E"?[1]:op==="T"?[1,1]:[1,1,2];
      const D=op==="E"?[[0]]:op==="T"?[[0,1],[1,0]]:[[0,2,1],[2,0,1],[1,1,0]];
      const r=d.length-1, L=[];
      function extend(a) {
        if(a.length===d.length){
          let y=s.map((cap,c)=>Math.min(cap,x[c]+d[r]));
          for(let j=0;j<a.length;j++)y[a[j]]=Math.min(y[a[j]],D[j][r]);
          L.push(y);return;
        }
        let j=a.length;
        for(let c=0;c<n;c++)if(x[c]+d[j]>s[c]&&a.every((b,i)=>b!==c||D[i][j]>s[c]))extend([...a,c]);
      }
      extend([]);return L;
    }
    for(let i=0;i<S.length;i++)for(let op of ops) {
      if(!transitions[op])transitions[op]=[];
      let row=0n;for(let y of successors(S[i],op))row|=1n<<BigInt(insert(y));
      transitions[op][i]=row;
    }
    const N=S.length, bits=Array.from({length:N},(_,i)=>1n<<BigInt(i));
    const rk=R=>R.map(x=>x.toString(36)).join(",");
    const image=(A,R)=>{let b=0n;for(let j=0;j<N;j++)if(A&bits[j])b|=R[j];return b};
    // Sparse set-bit implementation rather than multiplication of 0/1 matrices.
    const bitIndex=new Map(bits.map((b,i)=>[b,i]));
    const fastImage=(A,R)=>{let b=0n;while(A){let t=A&-A;b|=R[bitIndex.get(t)];A^=t}return b};
    const prod=(A,B)=>A.map(a=>fastImage(a,B));
    const diag=R=>R.some((row,j)=>Boolean(row&bits[j]));
    function power() {
      let P=bits.slice(), L=[], seen=new Map([[rk(P),0]]);
      for(let k=1;;k++){
        P=prod(P,transitions.E);
        const h=rk(P);
        if(seen.has(h))return {list:L,repeat:seen.get(h),next:k};
        seen.set(h,k);L.push({len:k,R:P});
      }
    }
    const powers=power();
    fail(powers.repeat>0,"unexpected repeat of identity");
    const choices=m=>powers.list.filter(x=>x.len>=m);
    fail(powers.repeat===powers.next-1,"edge powers not eventually constant; adjust lengths");
    const close=(seeds,gen,step,k)=>{let L=[],M=new Set();const add=x=>{let h=k(x);if(!M.has(h)){M.add(h);L.push(x)}};for(let x of seeds)add(x);
      for(let i=0;i<L.length;i++)for(let g of gen)add(step(L[i],g));return L;};
    return {S,ids,N,bits,transitions,prod,diag,powers,choices,close,rk,image:fastImage,mask:xs=>xs.reduce((a,j)=>a|bits[j],0n)};
  }
  function chains(s,kind) {
    const g=build(s,["E","T",...(kind==="Q"?["Q"]:[])]);
    const {S,N,transitions,prod,diag,powers,choices,close,rk,image,mask}=g;
    const G=choices(2).map(({len,R})=>({len,R:prod(transitions[kind],R)}));
    const singleBad=G.filter(x=>!diag(x.R)).map(x=>x.len);
    const pairs=[], badPairs=[];
    for(let a of G)for(let b of G){let R=prod(a.R,b.R);pairs.push(R);if(!diag(R))badPairs.push([a.len,b.len]);}
    let triples=[];for(let P of pairs)for(let x of G)triples.push(prod(P,x.R));
    const ge3=close(triples,G.map(x=>x.R),prod,rk);
    const semigroup=close(G.map(x=>x.R),G.map(x=>x.R),prod,rk);
    fail(ge3.every(diag),"a necklace of at least three blocks failed");
    if(kind==="T"){
      fail(singleBad.every(x=>x===2)&&badPairs.length===0,"triangle necklace failure");
    } else if(s.length===4) {
      fail(singleBad.length===0&&badPairs.length===0,"four-color square necklace failure");
    } else {
      fail(key(singleBad)==="2,3"&&JSON.stringify(badPairs)==="[[2,2]]","unexpected square exceptions");
    }
    let pathImages=0;
    if(kind==="Q"){
      // A triangle boundary has two mutually distinct adjacent colors
      // at distance 1 from its uniquely colored port.
      const I=mask(S.flatMap((x,i)=>x.filter(a=>a===1).length>=2&&x.filter((a,j)=>a<s[j]&&a!==0&&a!==1).length===0?
         [i]:[]));
      // Use EXACT start profiles, rather than a superset: derive every
      // terminal triangle state from a one-vertex seed via T.
      let Iexact=0n;
      for(let i=0;i<s.length;i++)Iexact|=transitions.T[i];
      const F=mask(S.flatMap((x,i)=>x.filter((a,j)=>a===s[j]).length>=2?[i]:[]));
      fail(Iexact!==0n&&F!==0n,"empty boundary set");
      const initial=choices(2).map(x=>image(Iexact,x.R));
      const L=close(initial,G.map(x=>x.R),image,x=>x.toString(36));
      fail(L.every(x=>Boolean(x&F)),"terminal-triangle path failed");
      pathImages=L.length;
    }
    return {radii:s,block:kind,states:N,edgePowers:powers.list.length,repeatAt:powers.next,singleBad,badPairs,semigroup:semigroup.length,atLeastThree:ge3.length,pathImages};
  }
  function branching(){
    const s=[2,2,2,2,3], q=p=>s.map((a,j)=>j===p?0:j<3?1:j===3?2:1);
    const g=build(s,["E","T"],[q(0),q(1),q(2)]);
    const {S,ids,N,bits,transitions,prod,diag,powers,choices,close,rk,image,mask}=g;
    const P=choices(1), H=choices(2);
    const G=P.map(x=>prod(transitions.T,x.R));
    const singles=G.map((R,j)=>!diag(R)?P[j].len:null).filter(x=>x!==null);
    const pair=[];for(let A of G)for(let B of G)pair.push(prod(A,B));
    const ge2=close(pair,G,prod,rk);
    fail(key(singles)==="1"&&ge2.every(diag),"branching cycle extension failed");
    const semigroup=close(G,G,prod,rk);
    const initial=[];
    for(let p=0;p<3;p++)for(let {R} of H)initial.push(image(bits[ids.get(key(q(p)))],prod(R,transitions.T)));
    const internal=P.map(x=>prod(x.R,transitions.T));
    const L=close(initial,internal,image,x=>x.toString(36));
    const accept=Array.from({length:3},(_,r)=>mask(S.flatMap((x,i)=>x[r]===0&&x[4]===3&&x.slice(0,3).every((a,j)=>j===r||a===2)?[i]:[])));
    let checks=0;for(let A of L)for(let {R} of H)for(let F of accept){fail(Boolean(image(A,R)&F),"branching path extension failed");checks++;}
    return {radii:s,states:N,powers:P.length,repeatAt:powers.next,semigroup:semigroup.length,atLeastTwo:ge2.length,initialSets:new Set(initial.map(x=>x.toString(36))).size,closureSets:L.length,pathChecks:checks};
  }
  function small(){
    const graph=(n,E)=>{
      let D=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>i===j?0:n+1));
      for(let [i,j] of E)D[i][j]=D[j][i]=1;
      for(let k=0;k<n;k++)for(let i=0;i<n;i++)for(let j=0;j<n;j++)D[i][j]=Math.min(D[i][j],D[i][k]+D[k][j]);
      return D;
    };
    const exact=(D,s)=>{
      let n=D.length,c=Array(n).fill(-1),nodes=0;
      const available=i=>s.flatMap((a,k)=>c.every((b,j)=>b!==k||D[i][j]>a)?[k]:[]);
      function rec(){
        nodes++;
        let i=-1,A=null;
        for(let v=0;v<n;v++)if(c[v]<0){let B=available(v);if(A===null||B.length<A.length){i=v;A=B}if(!B.length)break;}
        if(i<0)return c.slice();
        for(let a of A){c[i]=a;const w=rec();if(w)return w;c[i]=-1;}
        return null;
      }
      return {coloring:rec(),nodes};
    };
    const ring=(q,t,l)=>{
      // q blocks with two designated opposite square ports, or two triangle ports.
      let E=[],n=q*t;
      for(let i=0;i<q;i++)for(let j=0;j<t;j++)E.push([i*t+j,i*t+(j+1)%t]);
      for(let i=0;i<q;i++){
        let a=i*t+(t===4?2:1),b=((i+1)%q)*t;
        for(let j=1;j<l;j++){E.push([a,n]);a=n++;}E.push([a,b]);
      }
      return graph(n,E);
    };
    const D12=ring(3,3,2),D10=ring(2,4,2),D6=ring(1,4,3);
    const cases=[
      {name:"three triangle sharpness",D:D12,s:[1,2,3,4],want:false},
      {name:"three triangle positive",D:D12,s:[1,2,3,4,5],want:true},
      {name:"two square counterexample",D:D10,s:[2,2,2,2,4],want:false},
      {name:"six vertex counterexample",D:D6,s:[2,2,2,2,4],want:false},
      {name:"six vertex four-label sharpness",D:D6,s:[1,2,3],want:false}
    ];
    let R=[];for(let {name,D,s,want} of cases){const r=exact(D,s);fail(Boolean(r.coloring)===want,name);R.push({name,n:D.length,...r})}
    // Diamond insertions into W, two edge orbits.
    const W=[[0,1],[1,2],[2,0],[3,4],[4,5],[5,3],[0,3],[1,4],[2,6],[5,6]];
    const dW=graph(7,W);fail(dW.every(a=>a.every(x=>x<=2)),"W square not complete");
    for(let [a,b] of [[0,3],[2,6]]){
      const E=W.filter(([i,j])=>!(i===a&&j===b||j===a&&i===b)).concat([[a,7],[7,8],[7,9],[8,9],[8,10],[9,10],[10,b]]);
      const r=exact(graph(11,E),Array(6).fill(2));fail(Boolean(r.coloring),"diamond insertion");
      R.push({name:"W diamond insertion "+a+","+b,n:11,...r});
    }
    return R;
  }
  return {chains:[
    chains([1,2,3,3],"T"),chains([1,2,2,4],"T"),chains([2,2,2,2,4],"T"),chains([1,2,3,4,5],"T"),
    chains([1,2,3,4],"Q"),chains([2,2,2,2,4],"Q")
  ],branching:branching(),small:small()};
}
if(typeof require!=="undefined"&&typeof module!=="undefined"&&require.main===module)console.log(JSON.stringify(verify(),null,2));
