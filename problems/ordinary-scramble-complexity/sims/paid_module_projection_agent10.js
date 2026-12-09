// Exact small-instance diagnostic: paid terminal projections.
// Run with node paid_module_projection_agent10.js.
// No packages. Edges [u,v,capacity,module]; module -1 = exterior.
function check() {
  let seed=1040917;
  const rand=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return (seed>>>8)%n};
  const pc=x=>{let s=0;while(x){x&=x-1;s++}return s};
  const sub=(x,y)=>(x&~y)===0;
  let networks=0,thresholds=0,bonds=0,orientations=0,yes=0,paidNonempty=0,relations=0,hall=0,skips=0,strictCollapses=0;
  function one(n,a,terms,interiors,edges,R,h,r) {
    const all=(1<<n)-1,A=(1<<a)-1, m=terms.length, adj=Array(n).fill(0);
    for(const [u,v,c] of edges){adj[u]|=1<<v;adj[v]|=1<<u;}
    function comps(S) {
      let result=[];
      while(S){let x=S&-S, C=x;
        while(x){let b=x&-x;x^=b;let z=adj[31-Math.clz32(b)]&S&~C;C|=z;x|=z;}
        result.push(C);S^=C;
      }
      return result;
    }
    const erase=U=>interiors.reduce((s,I,i)=>sub(terms[i],U)?s|I:s,0);
    const cuts=[];
    for(let S=1;S<all;S+=2) {
      if(!(S&R)||!((all^S)&R)||comps(S).length!==1||comps(all^S).length!==1)continue;
      const costs=Array(m+1).fill(0);
      for(const [u,v,c,i] of edges)if(((S>>u)^(S>>v))&1)costs[i+1]+=c;
      const total=costs.reduce((x,y)=>x+y,0);if(total>=r)continue;
      let U=0, charge=total;
      for(let Q=1;Q<=A;Q++){
        let q=pc(Q)+costs[0];for(let i=0;i<m;i++)if(!sub(terms[i],Q))q+=costs[i+1];
        if(q<h&&(pc(Q)>pc(U)||(pc(Q)===pc(U)&&Q<U))){U=Q;charge=q;}
      }
      const unpaid=terms.map((T,i)=>!sub(T,U)?i:-1).filter(i=>i>=0);
      for(let J=1;J<(1<<unpaid.length);J++){
        let T=0,c=0;for(let j=0;j<unpaid.length;j++)if(J>>j&1){const i=unpaid[j];T|=terms[i];c+=costs[i+1];}
        if(!(c<pc(T&~U)-(h-1-charge)))throw Error("Hall");
        hall++;
      }
      cuts.push({S,B:S&A,U,P:S&~erase(U),costs});if(erase(U))paidNonempty++;
    }
    if(cuts.length>16){skips++;return;}
    thresholds++;bonds+=cuts.length;
    const groups=new Map(),vars=[];
    for(const cut of cuts){let k=[cut.B,cut.U,cut.P].join(",");if(!groups.has(k)){groups.set(k,vars.length);vars.push(cut);}cut.v=groups.get(k);}
    if(vars.length<cuts.length)strictCollapses++;
    const req=[];
    for(let i=0;i<vars.length;i++)for(let j=0;j<vars.length;j++)if(i!==j&&vars[i].B===vars[j].B&&vars[i].U===vars[j].U&&sub(vars[i].P,vars[j].P)){req.push([i,j]);relations++;}
    const domains=[];
    for(let D=0;D<=all;D++)if(pc(D)===h-1){
      let dom=[];
      for(let C of comps(all^D))if(C&R){
        let pos=0,neg=0;
        for(let i=0;i<cuts.length;i++){if(sub(C,cuts[i].S))pos|=1<<i;if(!(C&cuts[i].S))neg|=1<<i;}
        dom.push([pos,neg]);
      }
      domains.push(dom);
    }
    const feasible=x=>domains.every(d=>d.some(([p,q])=>!(p&~x)&&!(q&x)));
    let full=new Set(),reduced=new Set();
    for(let x=0;x<(1<<cuts.length);x++)if(feasible(x)){
      full.add(x);orientations++;
      for(let i=0;i<cuts.length;i++)for(let j=0;j<cuts.length;j++){
        const s=cuts[i],t=cuts[j];
        if(s.B===t.B&&s.U===t.U&&sub(s.P,t.P)&&(x>>i&1)&&!(x>>j&1))throw Error("projection monotonicity");
      }
    }
    for(let x=0;x<(1<<vars.length);x++)if(req.every(([i,j])=>!(x>>i&1)||(x>>j&1))){
      let y=0;for(let i=0;i<cuts.length;i++)if(x>>cuts[i].v&1)y|=1<<i;
      if(feasible(y))reduced.add(y);
    }
    if(full.size!==reduced.size||[...full].some(x=>!reduced.has(x)))throw Error("orientation mismatch");
    if(full.size)yes++;
  }
  for(let trial=0;trial<260;trial++){
    let a=3+rand(2),m=2+rand(2),n=a,terms=[],interiors=[],edges=[];
    for(let u=0;u<a-1;u++)edges.push([u,u+1,1+rand(4),-1]);
    for(let i=0;i<m;i++){
      let T=1+rand((1<<a)-1);terms.push(T);let len=1+rand(2),first=n;let I=0;
      for(let k=0;k<len;k++)I|=1<<n++;
      interiors.push(I);
      for(let k=first;k<n-1;k++)edges.push([k,k+1,1+rand(3),i]);
      for(let u=0;u<a;u++)if(T>>u&1)edges.push([u,first+rand(len),1+rand(4),i]);
    }
    networks++;
    const R=1+rand((1<<a)-1);
    for(let j=0;j<4;j++){let h=2+rand(Math.min(6,n)-1),r=2+rand(h-1);one(n,a,terms,interiors,edges,R,h,r);}
  }
  // Two parallel unit/2-capacity paths, common two-terminal exterior.
  for(let l=1;l<=3;l++)for(let c=1;c<=2;c++){
    const a=2,n=2+2*l,terms=[3,3],I=[],edges=[];
    for(let i=0;i<2;i++){let p=0,mask=0;for(let j=0;j<l;j++){let q=2+i*l+j;mask|=1<<q;edges.push([p,q,c,i]);p=q;}edges.push([p,1,c,i]);I.push(mask);}
    networks++;for(let h=2;h<=Math.min(n,6);h++)for(let r=2;r<=h;r++)one(n,a,terms,I,edges,3,h,r);
  }
  // Genuine paid/unpaid product: two independent terminal pairs.
  // Optional 4-vertex robust left group supplies a known YES instance.
  for(let extra=0;extra<=2;extra+=2)for(let l=1;l<=3;l++){
    const a=4+extra,n=a+2*l,terms=[1|(1<<(a-2)),2|(1<<(a-1))],I=[],edges=[];
    for(let i=0;i<a-3;i++)edges.push([i,i+1,4,-1]);
    edges.push([a-2,a-1,4,-1]);
    for(let i=0;i<2;i++){let p=i,mask=0;for(let j=0;j<l;j++){let q=a+i*l+j;mask|=1<<q;edges.push([p,q,2-i,i]);p=q;}edges.push([p,a-2+i,2-i,i]);I.push(mask);}
    networks++;one(n,a,terms,I,edges,(1<<a)-1,4,4);
  }
  // Product example from proof: N choices in each of 3 chains.
  let productChecks=0;
  for(let N=2;N<=12;N++){
    const all=(1<<12)-1, T=[15,240,3840], costs=[4,4,2];
    let best=0;
    for(let U=0;U<=all;U++){let c=pc(U);for(let i=0;i<3;i++)if(!sub(T[i],U))c+=costs[i];if(c<11&&(pc(U)>pc(best)||(pc(U)===pc(best)&&U<best)))best=U;}
    if(best!==255)throw Error("planted selector");
    const antichain=[];for(let x=0;x<N;x++)for(let y=0;y<N;y++)for(let z=0;z<N;z++)if(x+y+z===N-1)antichain.push([x,y,z]);
    if(antichain.length!==N*(N+1)/2)throw Error("antichain size");
    for(let i=0;i<antichain.length;i++)for(let j=i+1;j<antichain.length;j++)if(antichain[i].every((v,k)=>v<=antichain[j][k])||antichain[j].every((v,k)=>v<=antichain[i][k]))throw Error("antichain");
    productChecks++;
  }
  return {networks,thresholds,bonds,orientations,yes,paidNonempty,relations,hall,strictCollapses,skips,productChecks};
}
const result=check();
console.log(JSON.stringify(result));
