// Independent literal-vs-factorized audit for #6491; Node.js, no dependencies.
function audit56() {
  const stats={instances:0,levels:0,literalStates:0,strong:0,profiles:0,fullProfileSCCs:0,anchorPairs:0,sccProjections:0,portProfiles:0,properSinkChecks:0,oneSidedSinkCounts:0,anchorlessWitness:null,portNecessaryWitness:null};
  const assert=(x,msg)=>{if(!x)throw Error(msg)};
  const pc=m=>{let s=0;while(m){m&=m-1;s++}return s};
  const bits=m=>{let a=[];while(m){const b=m&-m;a.push(31-Math.clz32(b));m^=b}return a};
  const rng=(()=>{let s=5606491;return n=>{s^=s<<13;s^=s>>>17;s^=s<<5;return (s>>>0)%n}})();
  const fromBits=(n,x)=>{let t=Array(n).fill(0),j=0;for(let u=0;u<n;u++)for(let v=u+1;v<n;v++,j++){if(x&(1<<j))t[u]|=1<<v;else t[v]|=1<<u}return t};
  const randT=n=>fromBits(n,rng(1<<(n*(n-1)/2)));
  const trans=n=>Array.from({length:n},(_,i)=>((1<<n)-1)^((1<<(i+1))-1));
  const rev=g=>{let r=g.map(()=>[]);g.forEach((v,i)=>v.forEach(j=>r[j].push(i)));return r};
  const reverseT=t=>t.map((m,i)=>(((1<<t.length)-1)^m)^(1<<i));
  const reach=(g,seeds,allowed=null)=>{const seen=new Set(seeds);const stack=[...seen];while(stack.length){let u=stack.pop();for(const v of g[u])if((!allowed||allowed.has(v))&&!seen.has(v)){seen.add(v);stack.push(v)}}return seen};
  const scc=(g,allowed=null)=>{
    let a=allowed||new Set(g.keys()),order=[],seen=new Set(),r=rev(g);
    for(const v of a)if(!seen.has(v)){seen.add(v);let st=[[v,0]];while(st.length){let [u,j]=st[st.length-1];if(j===g[u].length){order.push(u);st.pop();continue}st[st.length-1][1]++;let w=g[u][j];if(a.has(w)&&!seen.has(w)){seen.add(w);st.push([w,0])}}}
    const groups=[],label=Array(g.length).fill(-1);
    for(const v of order.reverse())if(label[v]<0){let idx=groups.length,group=[],st=[v];label[v]=idx;while(st.length){let u=st.pop();group.push(u);for(const w of r[u])if(a.has(w)&&label[w]<0){label[w]=idx;st.push(w)}}groups.push(group)}
    return {groups,label};
  };
  const closure=(g,s)=>{
    const dag=s.groups.map(()=>new Set());g.forEach((adj,u)=>{const a=s.label[u];if(a>=0)for(const v of adj){let b=s.label[v];if(b>=0&&a!==b)dag[a].add(b)}});
    const arr=dag.map(x=>[...x]);return arr.map((_,i)=>reach(arr,[i]));
  };
  // Child/count test: a tournament is transitive iff its outdegrees are distinct.
  const transitive=(t,m)=>{let ds=new Set();for(const i of bits(m)){let d=pc(t[i]&m);if(ds.has(d))return false;ds.add(d)}return true};
  // Separate literal oracle: explicitly enumerate directed 3-cycles.
  const triMask=t=>{let a=[];for(let i=0;i<t.length;i++)for(let j=i+1;j<t.length;j++)for(let k=j+1;k<t.length;k++){let m=(1<<i)|(1<<j)|(1<<k);if(pc(t[i]&m)===1&&pc(t[j]&m)===1&&pc(t[k]&m)===1)a.push(m)}return a};
  const setsBySize=t=>{let a=Array.from({length:t.length+1},()=>[]);for(let m=0;m<1<<t.length;m++)if(transitive(t,m))a[pc(m)].push(m);return a.filter(x=>x.length)};
  const literalGraph=(t,ss)=>{
    const id=new Map(ss.map((m,i)=>[m,i]));return ss.map(m=>{let out=[];for(const u of bits(m))for(const v of bits(t[u]&~m)){let z=id.get((m^(1<<u))|(1<<v));if(z!==undefined)out.push(z)}return out});
  };
  const enumerate=(caps,k)=>{let rows=[];function go(i,c,r){if(i===caps.length){if(!r)rows.push(c);return}for(let a=0;a<=Math.min(caps[i],r);a++)go(i+1,[...c,a],r-a)}go(0,[],k);return rows};
  const countGraph=(q,alpha,k)=>{
    const C=enumerate(alpha,k).filter(c=>transitive(q,c.reduce((m,x,i)=>m|(x?1<<i:0),0))),id=new Map(C.map((c,i)=>[c.join(","),i]));
    const g=C.map(c=>{let out=[];for(let i=0;i<q.length;i++)if(c[i])for(const j of bits(q[i]))if(c[j]<alpha[j]){let d=c.slice();d[i]--;d[j]++;let v=id.get(d.join(","));if(v!==undefined)out.push(v)}return out});
    return {C,id,g};
  };
  const fiber=(H,S,t,local,i)=>{
    const V=[],id=new Map();for(const c of S)for(const m of local[H.C[c][i]]){id.set(c+"/"+m,V.length);V.push([c,m])}
    const allowed=new Set(S);
    const g=V.map(([c,m])=>{let out=[];for(const u of bits(m))for(const v of bits(t[u]&~m)){let j=id.get(c+"/"+((m^(1<<u))|(1<<v)));if(j!==undefined)out.push(j)}
      for(const d of H.g[c])if(allowed.has(d)){
        let delta=H.C[d][i]-H.C[c][i];
        let ms=delta===0?[m]:delta===1?bits(((1<<t.length)-1)&~m).map(v=>m|(1<<v)):bits(m).map(v=>m^(1<<v));
        for(const z of ms){let j=id.get(d+"/"+z);if(j!==undefined)out.push(j)}
      }return out});
    return {V,id,g};
  };
  const maxima=(H,S)=>H.C[0].map((_,i)=>Math.max(...S.map(c=>H.C[c][i])));
  const sameSet=(a,b)=>a.size===b.size&&[...a].every(x=>b.has(x));
  const sink=(g,S,allowed)=>{let a=new Set(S);return S.every(u=>g[u].every(v=>!allowed.has(v)||a.has(v)))};
  function* enumerateCaps(a,i=0,b=[]){if(i===a.length){yield b;return}for(let x=0;x<=a[i];x++)yield* enumerateCaps(a,i+1,[...b,x])}
  function inspect(q,children,tag,ks=null,deep=false) {
    stats.instances++;
    let offs=[],n=0;for(const t of children){offs.push(n);n+=t.length}
    const masks=children.map(t=>(1<<t.length)-1),t=Array(n).fill(0);
    for(let i=0;i<q.length;i++)for(let u=0;u<children[i].length;u++){let m=children[i][u]<<offs[i];for(const j of bits(q[i]))m|=masks[j]<<offs[j];t[offs[i]+u]=m}
    const tris=triMask(t),L=children.map(setsBySize),alpha=L.map(a=>a.length-1),literal=Array.from({length:n+1},()=>[]);
    for(let m=0;m<1<<n;m++)if(tris.every(z=>(z&m)!==z))literal[pc(m)].push(m);
    for(let k=0;k<=n;k++){if(!literal[k].length||(ks&&!ks.includes(k)))continue;stats.levels++;
      const H=countGraph(q,alpha,k),G=literalGraph(t,literal[k]),s=scc(G),h=scc(H.g),loc=m=>offs.map((o,i)=>(m>>>o)&masks[i]);
      const restrictions=literal[k].map(loc),count=restrictions.map(r=>H.id.get(r.map(pc).join(",")));stats.literalStates+=G.length;
      assert(count.every(x=>x!==undefined),tag+" projection");
      if(s.groups.length===1)stats.strong++;
      // All literal SCCs, including transient ones, project to an SCC at their own maxima.
      const cache=new Map();
      for(const D of s.groups){const P=new Set(D.map(v=>count[v])),b=maxima(H,[...P]),key=b.join(",");
        let sh=cache.get(key);if(!sh){const allowed=new Set(H.C.map((_,i)=>i).filter(i=>H.C[i].every((x,j)=>x<=b[j])));sh=scc(H.g,allowed);cache.set(key,sh)}
        assert(sameSet(P,new Set(sh.groups[sh.label[count[D[0]]]])),tag+" projection SCC "+k);stats.sccProjections++;
      }
      // Check every full count SCC; in deep cases check all distinct SCCs under all caps.
      const profiles=new Map();const add=S=>profiles.set(S.slice().sort((a,b)=>a-b).join(","),S);
      h.groups.forEach(add);
      if(deep){for(let b of enumerateCaps(alpha)){let allowed=new Set(H.C.map((_,i)=>i).filter(i=>H.C[i].every((x,j)=>x<=b[j])));scc(H.g,allowed).groups.forEach(add)}}
      for(const C of profiles.values()){
        stats.profiles++;const setC=new Set(C),b=maxima(H,C),allowed=new Set(count.map((_,i)=>i).filter(i=>setC.has(count[i]))),sl=scc(G,allowed),cl=closure(G,sl);
        const F=children.map((t,i)=>fiber(H,C,t,L[i],i)),sf=F.map(f=>scc(f.g)),cf=F.map((f,i)=>closure(f.g,sf[i]));
        const maxClasses=F.map((f,i)=>new Set(f.V.map(([c,m],j)=>pc(m)===b[i]?sf[i].label[j]:-1).filter(x=>x>=0)));
        const expected=maxClasses.reduce((a,x)=>a*x.size,1),actual=sl.groups.filter(D=>new Set(D.map(v=>count[v])).size===C.length);
        assert(expected===actual.length,tag+" multiplicity k="+k+" b="+b+" expected "+expected+" actual "+actual.length);stats.fullProfileSCCs+=actual.length;
        const anchors=[...allowed].filter(v=>restrictions[v].every((m,i)=>L[i][b[i]].some(M=>(m&M)===m)));
        const fids=anchors.map(v=>restrictions[v].map((m,i)=>sf[i].label[F[i].id.get(count[v]+"/"+m)]));
        for(let x=0;x<anchors.length;x++)for(let y=0;y<anchors.length;y++){
          const predicted=fids[x].every((a,i)=>cf[i][a].has(fids[y][i])),observed=cl[sl.label[anchors[x]]].has(sl.label[anchors[y]]);
          assert(predicted===observed,tag+" anchor pair "+k);stats.anchorPairs++;
        }
      }
      // Independently check all proper blocked sink profiles in both orientations,
      // including when A or B already fails; compare each directional obstruction.
      let pred=h.groups.length===1;
      if(pred){
        const full=children.map((t,i)=>fiber(H,h.groups[0],t,L[i],i));
        const strongFibers=full.every(f=>scc(f.g).groups.length===1);
        let badEither=false;
        for(const reverse of [false,true]){
          let K=reverse?{...H,g:rev(H.g)}:H,gg=reverse?rev(G):G;
          const tt=reverse?children.map(reverseT):children,seen=new Set(),all=new Set(G.keys());
          const sinks=s.groups.filter(D=>sink(gg,D,all));
          const properSinks=sinks.filter(D=>new Set(D.map(v=>count[v])).size<H.C.length);
          let found=false;
          outer:for(const cap of enumerateCaps(alpha)){
            const allowed=new Set(K.C.map((_,i)=>i).filter(i=>K.C[i].every((x,j)=>x<=cap[j])));
            for(const C of scc(K.g,allowed).groups){
              if(C.length===K.C.length||!sink(K.g,C,allowed))continue;
              let key=C.slice().sort((a,b)=>a-b).join(",");if(seen.has(key))continue;seen.add(key);stats.portProfiles++;
              let setC=new Set(C),b=maxima(K,C),allBlocked=true;
              for(let i=0;i<q.length;i++){
                let P=new Set(C.filter(c=>K.g[c].some(d=>!setC.has(d)&&K.C[d][i]===b[i]+1)));
                if(!P.size)continue;
                let f=fiber(K,C,tt[i],L[i],i);
                let enabling=f.V.map(([c,m],v)=>P.has(c)&&L[i][b[i]+1]?.some(M=>(m&M)===m)?v:-1).filter(v=>v>=0);
                let can=reach(rev(f.g),enabling);
                let blocked=f.V.some(([c,m],v)=>pc(m)===b[i]&&!can.has(v));
                if(!blocked){allBlocked=false;break}
              }
              if(allBlocked){found=true;break outer}
            }
          }
          assert(found===(properSinks.length>0),tag+" proper sink criterion "+k+" reverse="+reverse);stats.properSinkChecks++;
          if(!found){
            const fs=full.map(f=>reverse?rev(f.g):f.g);
            const product=fs.reduce((a,g)=>a*scc(g).groups.filter(D=>sink(g,D,new Set(g.keys()))).length,1);
            assert(product===sinks.length,tag+" one-sided sink product "+k);stats.oneSidedSinkCounts++;
          }
          badEither ||= found;
        }
        pred=strongFibers&&!badEither;
        if(strongFibers&&badEither&&!stats.portNecessaryWitness)stats.portNecessaryWitness={q,children,k};
      }
      assert(pred===(s.groups.length===1),tag+" original criterion k="+k);
      if(tag==="anchorless"&&k===3){assert(G.length===116&&s.groups.length===1,"anchorless literal witness");stats.anchorlessWitness={states:G.length,arcs:G.reduce((a,g)=>a+g.length,0),sccs:s.groups.length}}
    }
  }
  const cyc=[2,4,1],w=[24,1,3,6,14],p=[2,12,9,1]; // C3[1,1,2]
  inspect(cyc,[trans(3),trans(3),w],"anchorless",[3],true);
  inspect(reverseT(cyc),[trans(3),trans(3),reverseT(w)],"reversed-anchorless",[3,4],true);
  inspect([20,13,8,17,6],[trans(4),trans(1),trans(1),trans(2),trans(2)],"nonflat",[6],true);
  for(let mask=0;mask<8;mask++){
    inspect(fromBits(3,mask),[p,trans(2),trans(2)],"nonpure-"+mask,null,true);
    inspect(fromBits(3,mask),[reverseT(w),trans(1),p],"anchorless-mixed-"+mask,null,false);
  }
  for(let trial=0;trial<100;trial++){
    const qn=2+rng(4),sizes=Array(qn).fill(1);let n=qn;while(n<Math.min(11,qn+5)){let i=rng(qn);if(sizes[i]<4){sizes[i]++;n++}}
    inspect(randT(qn),sizes.map(randT),"seeded-"+trial,null,trial<20);
  }
  return stats;
}
console.log(JSON.stringify(audit56(),null,2));
