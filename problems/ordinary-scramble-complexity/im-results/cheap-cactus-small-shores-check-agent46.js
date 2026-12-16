// Regression for small-shore extensions of supplied cheap cactus quotients.
// Node.js >=18, no packages. The MSO automaton itself is not implemented.
"use strict";
function run() {
  const count={},maxima={};const inc=(k,n=1)=>count[k]=(count[k]||0)+n;
  const max=(k,n)=>maxima[k]=Math.max(maxima[k]||0,n);
  const assert=(x,m)=>{if(!x)throw Error(m||"assert");};
  const pc=x=>{let n=0;for(x>>>=0;x;x&=x-1)n++;return n;};
  const connected=(s,a)=>{if(!s)return false;let seen=s&-s,todo=seen;
    while(todo){const b=todo&-todo;todo^=b;const v=31-Math.clz32(b),q=a[v]&s&~seen;seen|=q;todo|=q;}return seen===s;};
  let state=461131;const rand=()=>{state^=state<<13;state^=state>>>17;state^=state<<5;return(state>>>0)/4294967296;};
  const choose=(n,r)=>{let x=1;for(let i=1;i<=r;i++)x=x*(n-r+i)/i;return Math.round(x);};
  // Every monotone cross-arm orientation is exactly one shuffle.
  for(let ell=3;ell<=8;ell++)for(let a=1;a<ell;a++){
    const b=ell-a,generated=new Set();
    function sh(i,j,mask){
      if(i===a&&j===b){generated.add(mask);return;}
      if(i<a){let next=mask;for(let q=b-j;q<b;q++)next|=1<<(i*b+q);sh(i+1,j,next);}
      if(j<b)sh(i,j+1,mask);
    }sh(0,0,0);
    const monotone=new Set();
    for(let mask=0;mask<2**(a*b);mask++){
      let ok=true;for(let i=0;i<a&&ok;i++)for(let j=0;j<b&&ok;j++)if(mask&(1<<(i*b+j))){
        if(i+1<a&&!(mask&(1<<((i+1)*b+j))))ok=false;
        if(j+1<b&&!(mask&(1<<(i*b+j+1))))ok=false;
      }if(ok)monotone.add(mask);
    }
    assert(generated.size===choose(ell,a),"shuffle count");
    assert(generated.size===monotone.size&&[...generated].every(x=>monotone.has(x)),"shuffle exactness");
    inc("shuffle_shapes");inc("monotone_matrices",generated.size);
  }
  // Small-shore node identity and frontier checks on nonuniform cycle beads.
  for(let sample=0;sample<160;sample++){
    const ell=3+Math.floor(rand()*5),k=3+Math.floor(rand()*6),s=1+Math.floor(rand()*3);
    const beads=[],owner=[],edges=[];let n=0;
    for(let i=0;i<ell;i++){
      const size=1+Math.floor(rand()*3),vs=[];for(let z=0;z<size;z++){vs.push(n);owner[n]=i;n++;}
      beads.push(vs);for(let z=1;z<size;z++)edges.push([vs[z],vs[Math.floor(rand()*z)]]);
      for(let x=0;x<size;x++)for(let y=0;y<x;y++)if(rand()<.4){
        const m=1+Math.floor(rand()*k);for(let z=0;z<m;z++)edges.push([vs[x],vs[y]]);
      }
    }
    const weights=[],cap=Math.floor((k-1)/2);
    for(let i=0;i<ell;i++){
      const j=(i+1)%ell,w=1+Math.floor(rand()*cap);weights.push(w);
      for(let z=0;z<w;z++)edges.push([beads[i][Math.floor(rand()*beads[i].length)],beads[j][Math.floor(rand()*beads[j].length)]]);
    }
    assert(n<31,"mask range");
    const full=2**n-1,adj=Array(n).fill(0);
    for(const [u,v]of edges){adj[u]|=1<<v;adj[v]|=1<<u;}
    const beadMask=beads.map(vs=>vs.reduce((m,v)=>m|(1<<v),0));
    const boundary=beads.map((vs,i)=>vs.filter(v=>edges.some(([x,y])=>(x===v&&owner[y]!==i)||(y===v&&owner[x]!==i))).reduce((m,v)=>m|(1<<v),0));
    const shores=[];
    function sets(start,left,mask){
      if(mask&&connected(mask,adj)&&connected(full^mask,adj)){
        const capacity=edges.filter(([u,v])=>!!(mask&(1<<u))!==!!(mask&(1<<v))).length;
        if(capacity<k)shores.push(mask);
      }
      if(!left)return;for(let v=start;v<n;v++)sets(v+1,left-1,mask|(1<<v));
    }sets(0,s,0);
    assert(new Set(shores).size===shores.length,"set enumeration");
    const D=s+k-2;let b=0;for(let j=0;j<=2*(s-1);j++)b+=Math.max(1,D)**j;
    const footprint=shores.map(S=>beadMask.reduce((m,B,i)=>m|((S&B)?1<<i:0),0));
    const crossMarkers=beads.map((_,i)=>shores.map((S,h)=>({S,h})).filter(({h})=>(footprint[h]&(1<<i))&&pc(footprint[h])>1).map(x=>x.h));
    for(let i=0;i<ell;i++){
      assert(pc(boundary[i])<=k-1,"bead boundary");
      assert(crossMarkers[i].length<=pc(boundary[i])*b,"bead marker bound");
      for(const h of crossMarkers[i])assert(shores[h]&boundary[i],"cross marker boundary witness");
    }
    for(let p=0;p<ell;p++)for(let q=p+1;q<ell;q++){
      const a=q-p,bb=ell-a,anchor=(1<<p)|(1<<q);
      const permanent=new Set(footprint.map((F,h)=>({F,h})).filter(({F})=>(F&anchor)&&pc(F)>1).map(x=>x.h));
      assert(permanent.size<=2*(k-1)*b,"permanent marker bound");
      for(let i=0;i<=a;i++)for(let j=0;j<=bb;j++){
        let P=anchor;for(let z=1;z<=i;z++)P|=1<<((p+z)%ell);for(let z=1;z<=j;z++)P|=1<<((q+z)%ell);
        const U=beadMask.reduce((m,B,h)=>m|((P&(1<<h))?B:0),0);
        const active=footprint.map((F,h)=>({F,h})).filter(({F})=>(F&P)&&(F&~P)).map(x=>x.h);
        let frontier=0,linkCount=0;
        for(let h=0;h<ell;h++)if(!!(P&(1<<h))!==!!(P&(1<<((h+1)%ell))))linkCount++;
        for(const [u,v]of edges)if(!!(U&(1<<u))!==!!(U&(1<<v)))frontier|=U&(1<<u)?1<<u:1<<v;
        assert(linkCount<=4,"four frontier links");
        assert(pc(frontier)<=4*(k-1),"frontier endpoints");
        for(const h of active)assert(shores[h]&frontier,"active marker frontier witness");
        assert(active.length<=pc(frontier)*b,"global active marker bound");
        const kept=new Set([...active,...permanent]);
        max("active_small_markers",active.length);max("kept_small_markers",kept.size);
        for(const next of [i<a?(p+i+1)%ell:-1,j<bb?(q+j+1)%ell:-1])if(next>=0&&!(P&(1<<next))){
          for(const h of crossMarkers[next])if(footprint[h]&P)assert(kept.has(h),"shared identity lost");
          assert(kept.size+crossMarkers[next].length<=7*(k-1)*b,"transient marker bound");
          inc("stream_transitions");
        }
        inc("grid_states");
      }
      // One complete representative stream replays actual membership gluing.
      const sequence=[p,q];for(let z=1;z<a;z++)sequence.push(p+z);
      for(let z=1;z<bb;z++)sequence.push((q+z)%ell);
      assert(new Set(sequence).size===ell,"bead sequence");
      const membership=shores.map(()=>0);
      for(const bead of sequence)for(let h=0;h<shores.length;h++)membership[h]|=shores[h]&beadMask[bead];
      assert(membership.every((M,h)=>M===shores[h]),"marker membership gluing");
      inc("anchor_pairs");
    }
    inc("random_cycle_bead_graphs");inc("small_shore_markers",shores.length);
  }
  // Prism classification: every <=4 cut splitting a rung column has a <=2 shore.
  for(let m=5;m<=8;m++){
    const f=2**m-1;
    const transitions=a=>pc(a^(((a<<1)&f)|(a>>>(m-1))));
    let mixed=0,pure=0;
    for(let a=0;a<=f;a++)for(let b=0;b<=f;b++){
      const ones=pc(a)+pc(b);if(ones===0||ones===2*m)continue;
      const cut=transitions(a)+transitions(b)+pc(a^b);
      if(cut>4)continue;
      if(a!==b){assert(Math.min(ones,2*m-ones)<=2,"prism small shore");mixed++;}
      else {assert(transitions(a)===2,"prism interval");pure++;}
    }
    assert(mixed===8*m,"prism mixed count");assert(pure===m*(m-1),"prism pure count");
    inc("prism_mixed_oriented_cuts",mixed);inc("prism_pure_oriented_cuts",pure);inc("prism_orders");
  }
  return {status:"PASS",seed:461131,rng:"xorshift32",...count,...maxima,
    scope:"Exact shuffle matrices, shared small-cut marker identity/frontier/gluing, and prism cut classification. Does not implement Courcelle or claim independent review."};
}
console.log(JSON.stringify(run(),null,2));
