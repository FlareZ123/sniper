// Exact degree-four low-principal-merger exhaustion. Node >= 16; no dependencies, solver, timeout or cutoff.
function lowGradeCensus(sigma) {
  const j=3-sigma;
  const partitions=n=>{let a=[[0]];for(let i=1;i<n;i++)a=a.flatMap(p=>Array.from({length:Math.max(...p)+2},(_,q)=>[...p,q]));return a};
  const pairs=[];for(let i=1;i<=4;i++)for(let k=i;k<=4;k++)pairs.push([i,k]);
  const id=(a,b)=>pairs.findIndex(p=>p[0]===a&&p[1]===b),p12=id(1,2),p23=id(2,3);
  const signature=(p,a)=>a.map(i=>p[i-1]).sort().join("");
  const refines=(p,q)=>p.every((x,i)=>p.every((y,k)=>x!==y||q[i]===q[k]));
  // All present types with >=3 classes are inert. Enumerate the remaining types,
  // permitting a family even when its actual inert present extension is impossible.
  const types=partitions(4).filter(p=>Math.max(...p)>0).map(p=>{
    const roles=[];
    if(Math.max(...p)===1)roles.push("P");
    if(signature(p,[2,3])===signature(p,[j,sigma])&&
       (sigma===1||p[0]===p[1])&&(p[0]===p[1]||p[2]===p[sigma-1]))roles.push("A");
    return{part:p,name:p.join(""),roles};
  }).filter(x=>x.roles.length);
  // Undivided integer row elimination on four columns: initial |entry|<=2,
  // successive bounds 8,128,32768,2^31, hence exact JS safe integers.
  const rank=rows=>{
    let a=rows.map(v=>v.slice()),r=0;
    for(let c=0;c<4;c++){
      let t=a.findIndex((v,i)=>i>=r&&v[c]!==0);if(t<0)continue;
      [a[r],a[t]]=[a[t],a[r]];
      const q=a[r][c];
      for(let i=r+1;i<a.length;i++){let p=a[i][c];if(p)for(let k=c;k<4;k++)a[i][k]=q*a[i][k]-p*a[r][k];}
      r++;
    }
    return r;
  };
  const diff=(a,b)=>{let r=[0,0,0,0];for(let i of pairs[a])r[i-1]++;for(let i of pairs[b])r[i-1]--;return r};
  const forbidden=[];
  for(let i=0;i<4;i++)for(let k=i+1;k<4;k++){let r=[0,0,0,0];r[i]=1;r[k]=-1;forbidden.push(r);}
  const out={sigma,j,types:types.map(t=>[t.name,t.roles]),families:0,solutions:0,solved:0,visits:0,byWidth:{},terminalCounts:[0,0,0,0]};
  function family(fs){
    const n=fs.length;if(n<2)return;out.families++;
    const size=1<<n,all=size-1;
    const abs=fs.reduce((m,t,i)=>m+(t.role==="A"?1<<i:0),0);
    const sep=fs.reduce((m,t,i)=>m+(t.role==="P"&&t.part[0]!==t.part[1]?1<<i:0),0);
    const st=Array(size).fill(-1);st[0]=p12;
    for(let i=0;i<n;i++)st[1<<i]=fs[i].role==="P"?p12:p23;
    // Numeric order is a topological order for proper subsets.
    const order=Array.from({length:size},(_,i)=>i).filter(i=>i>0&&(i&(i-1))!==0);
    const sig=fs.map(t=>pairs.map(p=>signature(t.part,p)));
    const refine=fs.map(t=>fs.reduce((m,u,i)=>m+(t!==u&&refines(t.part,u.part)?1<<i:0),0));
    let vis=0,sol=0;
    function terminal(){
      out.terminalCounts[0]++;
      // Every absent type belongs to a first mask. Omitted inert P types
      // cannot affect its unordered pair. No all-present firstness assumption.
      if(abs){let covered=0;for(let m=1;m<size;m++)if((m&abs)&&st[m]===p12)covered|=m&abs;if(covered!==abs)return false;}
      // Unit-slab class multiset must vary, or actual trace is constant mod p.
      for(let t=0;t<n;t++){
        const bit=1<<t,sg=sig[t][st[bit]];
        let vary=false;
        for(let m=bit;m<size;m++)if((m&bit)&&sig[t][st[m]]!==sg){vary=true;break;}
        if(!vary)return false;
      }
      out.terminalCounts[1]++;
      // If q switches preserve the p-class multiset on the whole p slab,
      // the ternary digit lemma gives exact trace equality at every such edge.
      const eq=new Map;
      for(let p=0;p<n;p++)for(let q=0;q<n;q++)if(p!==q){
        const a=1<<p,b=1<<q;let allMatch=true;
        for(let m=1;m<size;m++)if((m&a)&&!(m&b)&&sig[p][st[m]]!==sig[p][st[m|b]]){allMatch=false;break;}
        if(allMatch)for(let m=1;m<size;m++)if((m&a)&&!(m&b)&&st[m]!==st[m|b]){
          const u=st[m],v=st[m|b];eq.set(Math.min(u,v)+","+Math.max(u,v),diff(u,v));
        }
      }
      const rows=[...eq.values()];
      if(rows.length){
        const r=rank(rows),bad=forbidden.slice();
        if(abs){
          bad.push(diff(id(1,1),id(2,3)),diff(id(1,2),id(3,3)),diff(id(1,3),id(2,2)));
          if(sigma===1&&fs.some(t=>t.role==="A"&&t.part[0]!==t.part[1]))bad.push(diff(id(1,2),id(3,4)));
        }
        if(bad.some(x=>rank([...rows,x])===r))return false;
      }
      out.terminalCounts[2]++;
      // Same-orbit first products. All subset targets are realized by two
      // frequencies in the same actual odd CRT representative orbit.
      for(let s=1;s<size;s++)if(pairs[st[s]][0]===1){
        for(let u=s;u;u=(u-1)&s)if(pairs[st[u]][0]>2)return false;
        // Only certainly mixed first masks are used for injective shifts.
        const mixed=(s&abs)!==0||pairs[st[s]][1]===1||((s&(s-1))===0&&(s&sep)!==0);
        if(!mixed)continue;
        for(let t=1;t<size;t++){
          const lo=s^t,inter=s&t;
          for(let z=inter;;z=(z-1)&inter){
            const u=lo|z;
            if(u&&(Math.abs(pairs[st[u]][0]-pairs[st[t]][0])>1||
                   Math.abs(pairs[st[u]][1]-pairs[st[t]][1])>1))return false;
            if(!z)break;
          }
        }
      }
      out.terminalCounts[3]++;
      return true;
    }
    function rec(k){
      vis++;
      if(k===order.length){if(terminal())sol++;return;}
      const m=order[k];
      for(let p=0;p<pairs.length;p++){
        const [l,h]=pairs[p];
        if((m&abs)&&l===1&&h!==2)continue;
        if(abs&&m===all&&l===1)continue;
        let ok=true;
        for(let t=0;t<n&&ok;t++)if(m&(1<<t)){
          const lo=m^(1<<t),q=st[lo];
          if(sig[t][p]!==sig[t][q])ok=false;
          if(lo&&(lo&refine[t])&&p!==q)ok=false;
          if(lo){
            const b=(sep&(1<<t))?1:2;
            if(Math.abs(l-pairs[q][0])>b||Math.abs(h-pairs[q][1])>b)ok=false;
          }
        }
        if(ok){st[m]=p;rec(k+1);st[m]=-1;}
      }
    }
    rec(0);
    out.visits+=vis;
    const w=out.byWidth[n]??={families:0,solved:0,solutions:0,visits:0};
    w.families++;w.visits+=vis;w.solutions+=sol;
    if(sol){out.solved++;w.solved++;out.solutions+=sol;}
  }
  function gen(k,fs){
    if(k===types.length){family(fs);return;}
    gen(k+1,fs);
    for(const role of types[k].roles)gen(k+1,[...fs,{...types[k],role}]);
  }
  gen(0,[]);
  return out;
}
const result=[lowGradeCensus(1),lowGradeCensus(2)];
console.log(JSON.stringify(result,null,2));
if(result[0].families!==852||result[1].families!==183||result.some(x=>x.solutions!==0))process.exitCode=1;
