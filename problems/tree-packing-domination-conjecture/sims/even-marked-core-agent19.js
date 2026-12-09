// Node.js, no dependencies. Deterministic regression of the even-p core extension.
function regression(){
  let seed=0x791ac34d; const rnd=n=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)%n};
  function assert(v,m){if(!v)throw Error(m)}
  let tests=0,additions=0,maxAdded=0,weightTests=0;
  for(let B=2;B<=8;B++)for(let d=2*B;d<=2*B+8;d++)for(let it=0;it<32;it++){
    const p=2*B,Q=d-B+1,N0=1+rnd(110);
    const par=[-1],dep=[0];
    const add=a=>{par.push(a);dep.push(dep[a]+1);return par.length-1};
    for(let i=1;i<N0;i++)add(it%4===0?i-1:it%4===1?(rnd(3)?i-1:rnd(i)):rnd(i));
    const H=[0];for(let v=1;v<N0;v++)if(rnd(it%3===0?13:5)===0)H.push(v);
    const hubSet=new Set(H),legs=new Map();
    for(const h of H){let ll=[];for(let j=0,s=1+rnd(5);j<s;j++){let a=h,l=[];for(let i=0;i<Q;i++){a=add(a);l.push(a)}ll.push(l)}legs.set(h,ll)}
    function dist(a,b){let r=0;while(dep[a]>dep[b]){a=par[a];r++}while(dep[b]>dep[a]){b=par[b];r++}while(a!==b){a=par[a];b=par[b];r+=2}return r}
    const near=(v,X)=>{let r=Infinity;for(const x of X)r=Math.min(r,dist(v,x));return r};
    const candidates=[];for(let v=0;v<par.length;v++)if(near(v,H)<=B-1)candidates.push(v);
    for(let i=candidates.length-1;i>0;i--){let j=rnd(i+1);[candidates[i],candidates[j]]=[candidates[j],candidates[i]]}
    const X=[];if(it%7!==0)for(const v of candidates)if(rnd(3)===0&&near(v,X)>p)X.push(v);
    if(B===2){ // independently construct Agent 37's weighted coloring choice.
      let M=0,best=0;const w=h=>legs.get(h).length-1;const S=H.reduce((t,h)=>t+w(h),0);
      for(let v=0;v<N0;v++)M=Math.max(M,H.filter(h=>dist(h,v)<=1).reduce((t,h)=>t+w(h),0));
      if(M){const cols=new Map(),value=Array(M).fill(0);
        for(const h of [...H].sort((a,b)=>dep[a]-dep[b]||a-b)){
          const used=new Set();for(const [g,c] of cols)if(dist(g,h)<=2)for(const q of c)used.add(q);
          const list=[];for(let c=0;c<M&&list.length<w(h);c++)if(!used.has(c)){list.push(c);value[c]+=w(h)}
          assert(list.length===w(h),"coloring");cols.set(h,list)
        }
        best=Math.max(M,...value);assert(best*best*H.length>=S*S,"weighted estimate");
        weightTests++;
      }
    }
    const hit=H.filter(h=>near(h,X)<=B-1),hitSet=new Set(hit);
    const W=hit.reduce((t,h)=>t+legs.get(h).length-1,0),L=H.reduce((t,h)=>t+legs.get(h).length,0);
    const pack=[...X];
    for(const h of H)if(!hitSet.has(h)){
      const ll=legs.get(h),r=near(h,X),depth=r===B?B+1:B;
      for(let j=0;j<ll.length;j++)pack.push(ll[j][(j===0?depth:Q)-1]);
    }
    assert(pack.length<=L-W,"initial cost");
    for(let i=0;i<pack.length;i++)for(let j=0;j<i;j++)assert(dist(pack[i],pack[j])>p,"initial packing");
    for(let v=N0;v<par.length;v++)assert(near(v,pack)<=d,"leg domination");
    for(let v=0;v<N0;v++)if(near(v,H)<=d-B)assert(near(v,pack)<=d,"marked neighborhood");
    const active=Array(N0).fill(true),charged=new Set();
    function ancestor(a,b){while(dep[b]>dep[a])b=par[b];return a===b}
    let added=0;
    for(;;){let v=-1;for(let u=0;u<N0;u++)if(active[u]&&near(u,pack)>d&&(v<0||dep[u]>dep[v]))v=u;if(v<0)break;
      assert(dep[v]>=d-B+1,"root depth");let a=v,chain=[v];for(let j=0;j<d-B;j++){a=par[a];chain.push(a)}
      assert(chain.length===Q,"charge length");for(const u of chain){assert(active[u]&&!hubSet.has(u)&&!charged.has(u),"disjoint unmarked charge");charged.add(u)}
      const z=chain[d-2*B];assert(near(z,pack)>p,"added packing");pack.push(z);added++;
      for(let u=0;u<N0;u++)if(active[u]&&ancestor(a,u)){assert(near(u,pack)<=d,"removed subtree domination");active[u]=false}
    }
    assert(Q*added<=N0-H.length,"charge budget");
    for(let v=0;v<par.length;v++)assert(near(v,pack)<=d,"final domination");
    assert(par.length-Q*pack.length>=H.length+Q*W,"final deficit");
    tests++;additions+=added;maxAdded=Math.max(maxAdded,added)
  }
  return {tests,additions,maxAdded,weightTests,seed:(seed>>>0)}
}
console.log(JSON.stringify(regression()));
