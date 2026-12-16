// Agent 23, #5511. Exact finite support closure, no graph-order cutoff.
// Run: node PaletteLocal23.js
function paletteLocal23() {
  const assert=(b,m)=>{if(!b)throw Error(m)};
  const mass=v=>v.reduce((a,b)=>a+b,0);
  const vectors=(n,max)=>{let a=[[]];for(let j=0;j<n;j++)a=a.flatMap(v=>Array.from({length:max+1},(_,x)=>[...v,x]));return a};
  const results=[];
  function closure(mode) {
    const n=mode==="triple"?3:4, cut=mode==="cut4"?4:3;
    const es=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)es.push([i,j]);
    const key=v=>v.join("");
    const reps=vectors(n,3).filter(v=>v[0]<2&&mass(v)%2===0);
    const index=new Map(reps.map((v,i)=>[key(v),i]));
    const id=v=>{v=v.map(x=>(x+8)%4);if(v[0]>=2)v=v.map(x=>(x+2)%4);const i=index.get(key(v));assert(i!==undefined,"bad quotient element");return i};
    const zero=Array(n).fill(0), el=(i,j)=>{let v=[...zero];v[i]=2;if(j!==undefined)v[j]=2;return id(v)};
    const units=zero.map((_,i)=>el(i)), pairHigh=n===4?[1,2,3].map(i=>el(0,i)):[];
    const bit=reps.map((_,i)=>1n<<BigInt(i));
    const shift=reps.map(a=>reps.map(b=>bit[id(a.map((x,j)=>x+b[j]))]));
    const supportIndices=s=>{let a=[];for(let i=0;i<bit.length;i++)if(s&bit[i])a.push(i);return a};
    const translate=(s,i)=>{let r=0n;for(let j=0;j<bit.length;j++)if(s&bit[j])r|=shift[i][j];return r};
    const plus=(s,t)=>{let r=0n;for(const j of supportIndices(t))r|=translate(s,j);return r};
    const forbidden=s=>units.some(i=>translate(s,i)===s)||(n===4&&pairHigh.filter(i=>translate(s,i)===s).length>=2);
    const generators=es.flatMap(([i,j])=>[1,3].map(k=>{const v=[...zero];v[i]=1;v[j]=k;return id(v)}));
    const groups=[];
    for(const v of vectors(n,2))if(mass(v)>= (mode==="cut4"?4:3) && (mode!=="singleton"||mass(v)>=4||key(v)==="0111")){
      for(let p=0;p<2;p++){
        let s=0n;for(const r of vectors(n,2))if(r.every((x,i)=>x<=v[i])&&mass(r)%2===p){const a=[...r];a[0]-=p;s|=bit[id(a)]}
        assert(s!==0n,"empty group");groups.push({v,p,s});
      }
    }
    const ext=[],mul=Array(2*es.length).fill(0), stats={mode,groups:groups.length,extnodes:0,evenext:0,maxmass:0,maxgroups:0,terminal:0,bad:0,boundary:0,reserve:0,switches:0,repeated:0};
    const pairIndex=(i,j)=>2*es.findIndex(([a,b])=>a===Math.min(i,j)&&b===Math.max(i,j));
    const groupEq=want=>ext.map(g=>key(g.v)+":"+g.p).sort().join("|")===want.map(([v,p])=>key(v)+":"+p).sort().join("|");
    const exactlyPairs=want=>{let a=mul.map(()=>0);for(let [i,j] of want)a[pairIndex(i,j)]++;return a.every((x,i)=>x===mul[i])};
    const positive=(i,j)=>mul[pairIndex(i,j)];
    const negative=(i,j)=>mul[pairIndex(i,j)+1];
    const pairTotal=(i,j)=>positive(i,j)+negative(i,j);
    function inspect() {
      stats.terminal++;
      const deg=n===4?[3,1,1,1]:[0,0,0], e=zero.map(()=>0), a=n===4?[3,1,1,1]:[0,0,0];
      for(const g of ext)for(let i=0;i<n;i++){deg[i]+=g.v[i];e[i]+=g.v[i];if(n===3||i>0)a[i]+=g.v[i]}
      for(let k=0;k<es.length;k++){
        const [i,j]=es[k],m=mul[2*k]+mul[2*k+1];deg[i]+=m;deg[j]+=m;
        if(mul[2*k]>0&&(n===3||i>0)){a[i]++;a[j]++}
      }
      if(deg.some(d=>d%2===0||d<(mode==="cut4"?5:3))||a.some(d=>d<3))return;
      for(let mask=1;mask<(1<<n)-1;mask++){
        const inS=i=>(mask>>i)&1;
        let c=0;if(n===4)for(let j=1;j<4;j++)c+=inS(0)^inS(j);
        es.forEach(([i,j],k)=>{if(inS(i)!==inS(j))c+=mul[2*k]+mul[2*k+1]});
        for(const g of ext){let d=g.v.reduce((s,x,i)=>s+x*inS(i),0);c+=Math.min(d,mass(g.v)-d)}
        let req=cut;if(mode==="singleton"&&zero.reduce((s,_,i)=>s+inS(i),0)===2)req=4;
        if(c<req)return;
      }
      stats.bad++;
      assert(mode!=="triple","nonfull triple profile");
      if(mode==="cut4"){
        let z=ext[0]?.v.findIndex(x=>x===2)??-1;
        assert(ext.length===1&&ext[0].p===0&&ext[0].v[0]===0&&z>0&&[1,2,3].every(i=>ext[0].v[i]===(i===z?2:1)),"cut4 group");
        for(let [i,j] of es){
          assert(negative(i,j)===0,"cut4 negative");
          const m=positive(i,j);
          if(i===0&&j===z)assert(m>=2&&m%2===0,"cut4 center bundle");
          else if(i>0&&i!==z&&j!==z)assert(m>=3&&m%2===1,"cut4 leaf bundle");
          else assert(m===0,"cut4 extra pair");
        }
        return;
      }
      const leaves=[1,2,3];
      if(a.some(x=>x>3)){
        stats.boundary++;
        const h=a.findIndex(x=>x>3),[x,y]=leaves.filter(i=>i!==h);
        assert(a[h]===5&&deg[h]===5&&a.every((d,i)=>i===h||d===3&&deg[i]===3),"boundary degrees");
        let u=[0,0,0,0],v=[...u],w=[...u];u[h]=u[x]=2;v[h]=v[y]=2;w[h]=2;w[x]=w[y]=1;
        assert(groupEq([[u,1],[v,1]])&&exactlyPairs([])||groupEq([[w,1]])&&exactlyPairs([[h,x],[h,y]])||groupEq([[w,1],[w,1]])&&exactlyPairs([]),"boundary shapes");
      }
      if(e[0]){
        stats.reserve++;
        assert(deg.join("")==="5333"&&a.join("")==="3333","reserve degrees");
        assert(leaves.some(h=>{
          const [x,y]=leaves.filter(i=>i!==h);
          let u=[1,0,0,0],v=[...u],w=[2,1,1,1];u[h]=v[h]=1;u[x]=v[y]=2;w[h]=0;
          return groupEq([[u,0],[v,0]])&&exactlyPairs([])||groupEq([[w,1]])&&exactlyPairs([[h,x],[h,y]])
        }),"reserve shapes");
      }
      if(deg[0]===3)for(const i of leaves)for(const j of leaves)if(i!==j&&deg[i]===5&&deg[j]===3&&positive(i,j)===1&&negative(i,j)===0){
        const k=6-i-j;if(pairTotal(j,k)!==0)continue;
        stats.switches++;
        let w=[0,1,1,1];w[i]=2;
        assert(deg[k]===3&&groupEq([[w,1]])&&exactlyPairs([[i,j],[i,k]]),"outer switch");
      }
      if(leaves.some(i=>pairTotal(0,i)>0)){
        stats.repeated++;
        const z=leaves.filter(i=>pairTotal(0,i)>0);
        assert(z.length===1&&[2,4].includes(positive(0,z[0]))&&negative(0,z[0])===0&&leaves.some(i=>i!==z[0]&&pairTotal(i,z[0])===0),"repeated center bundle");
      }
    }
    function pairs(s,k) {
      if(k===generators.length){inspect();return}
      let cur=s;
      for(let m=0;m<=(n===3?2:5);m++){
        mul[k]=m;pairs(cur,k+1);
        cur|=translate(cur,generators[k]);if(forbidden(cur))break;
      }
      mul[k]=0;
    }
    function exterior(s,start,M){
      stats.extnodes++;stats.maxmass=Math.max(stats.maxmass,M);stats.maxgroups=Math.max(stats.maxgroups,ext.length);
      if(M>0&&M%2===n%2){stats.evenext++;pairs(s,0)}
      for(let i=start;i<groups.length;i++){
        const g=groups[i],t=plus(s,g.s);
        if(forbidden(t))continue;
        assert(supportIndices(t).length>supportIndices(s).length,"non-growing rich addition");
        ext.push(g);exterior(t,i,M+mass(g.v));ext.pop();
      }
    }
    let base=1n;if(n===4)for(let j=0;j<3;j++)base|=translate(base,generators[2*j]);
    // Triple: no pair added first. Four: the three distinguished star pairs.
    exterior(base,0,0);
    if(mode==="triple")assert(stats.extnodes===1091&&stats.terminal===2884&&stats.bad===0,"triple output");
    if(mode==="cut4")assert(stats.extnodes===241&&stats.evenext===198&&stats.terminal===7531&&stats.bad===12,"cut4 output");
    if(mode==="singleton")assert(stats.extnodes===314&&stats.evenext===213&&stats.terminal===7647&&stats.bad===69&&stats.boundary===9&&stats.reserve===6&&stats.switches===6&&stats.repeated===30,"singleton output");
    results.push(stats);
  }
  for(const mode of ["triple","cut4","singleton"])closure(mode);
  const parity=x=>{let p=0;while(x){p^=1;x&=x-1}return p};
  function small(name,n,edges){
    const records=[];
    for(let bits=0;bits<1<<edges.length;bits++){
      let d=Array(n).fill(0);edges.forEach(([i,j],k)=>{if((bits>>k)&1){d[i]++;d[j]++}});
      let low=0,hi=0;d.forEach((v,i)=>{low|=(v&1)<<i;hi|=((v>>1)&1)<<i});records.push([low,hi])
    }
    let types=0,single=0;
    const safe=(f,q)=>edges.every(([i,j])=>!(((f>>i)^(f>>j))&1)||!(((q>>i)^(q>>j))&1));
    for(let p=0;p<1<<n;p++)if(parity(p)){
      const rows=records.map(([low,hi])=>[low^p,hi]);
      const singles=rows.filter(([f])=>(f&(f-1))===0);
      for(let a=0;a<1<<n;a++)for(let b=0;b<1<<n;b++){
        types++;
        const ok=([f,h])=>safe(f,h^(a&~f)^(b&f));
        if(singles.some(ok)){single++;continue}
        assert(rows.some(ok),name+" uncovered type "+[p,a,b]);
      }
    }
    results.push({name,types,single,nonSingle:types-single});
  }
  small("K4",4,[[0,1],[0,2],[0,3],[1,2],[1,3],[2,3]]);
  small("K3,3",6,Array.from({length:3},(_,i)=>Array.from({length:3},(_,j)=>[i,j+3])).flat());
  small("W6",6,[...Array.from({length:5},(_,i)=>[0,i+1]),...Array.from({length:5},(_,i)=>[i+1,1+(i+1)%5])]);
  return results;
}
console.log(JSON.stringify(paletteLocal23(),null,2));
