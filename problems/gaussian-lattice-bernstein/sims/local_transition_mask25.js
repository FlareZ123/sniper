/* Deterministic finite diagnostic for the discrete claims of local-transition-mask-agent25.md.
   Not a proof of the analytic estimate or of the universal combinatorial lemmas. */
function regression() {
  let seed=0x8dbbfa25;
  function rng(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
  function check(x,m){if(!x)throw Error(m);}
  function dist2(a,b){return a.reduce((s,x,i)=>s+(x-b[i])**2,0);}
  function key(x){return x.join(",");}
  function grids(d){let out=[[]];for(let i=0;i<d;i++)out=out.flatMap(g=>[0,1,2].map(j=>g.concat(j)));return out;}
  function cell(a,k,g){let t=2**k,sign=k%2===0?1:-1;return a.map((x,i)=>Math.floor((3*x-sign*g[i]*t)/(3*t)));}
  function same(a,b){return key(a)===key(b);}
  function branch(a,b,k,gs){
    let h=k+6;
    let g=gs.find(g=>same(cell(a,h,g),cell(b,h,g)));
    check(g!==undefined,"adjacent-grid covering");
    while(same(cell(a,h-1,g),cell(b,h-1,g)))h--;
    check(h>=k-5 && h<=k+6,"comparable branching scale");
    let c=cell(a,h,g);
    check(same(c,cell(b,h,g))&&!same(cell(a,h-1,g),cell(b,h-1,g)),"branch witness");
    return [key(g),h,key(c)];
  }
  function allComponents(points,birth,k){
    let t=2**k, active=points.map((_,i)=>i).filter(i=>birth[i]<=k);
    let adj=points.map(()=>[]);
    for(let i of active)for(let j of active)if(i!==j&&256*dist2(points[i],points[j])<=t*t)adj[i].push(j);
    let unseen=new Set(active),cs=[];
    while(unseen.size){let i=unseen.values().next().value, todo=[i],c=[];unseen.delete(i);
      for(let v of todo){c.push(v);for(let u of adj[v])if(unseen.delete(u))todo.push(u);}
      cs.push(c.sort((a,b)=>a-b));
    }
    return {cs,active,adj};
  }
  let totals={cases:0,levels:0,components:0,badCubes:0,branches:0,momentSequences:0,mediumWindows:0};
  for(let trial=0;trial<260;trial++){
    let d=1+rng(3), n=1+rng(38),gs=grids(d), points=[],birth=[];
    for(let i=0;i<n;i++){
      let m=rng(5),v=Array.from({length:d},()=> (rng(131)-65)*2**rng(15)+rng(7)-3);
      if(i&&m===0)v=points[rng(i)].slice();
      if(i&&m===1){let a=points[rng(i)];v=a.map(x=>x+rng(13)-6);}
      points.push(v);birth.push(rng(22)-3);
    }
    let uniq=new Set(points.map(key)).size, seen=new Map(), branches=new Map(), witnesses=0;
    for(let k=0;k<=27;k++){
      let t=2**k,{cs,active,adj}=allComponents(points,birth,k),bad=new Map(),good=[];
      totals.levels++;
      for(let C of cs){
        let s=key(C),old=seen.get(s);
        if(old)check(old.last===k-1,"component interval");else seen.set(s,{set:new Set(C),first:k});
        seen.get(s).last=k;
        let diam=0, ext=Infinity, pair=null, set=new Set(C);
        for(let i of C)for(let j of C)diam=Math.max(diam,dist2(points[i],points[j]));
        for(let i of C)for(let j of active)if(!set.has(j)){let z=dist2(points[i],points[j]);if(z<ext){ext=z;pair=[i,j];}}
        if(16*diam<=t*t && ext>64*t*t){good.push(C);continue;}
        for(let a of C){
          let pair2=pair;
          if(16*diam>t*t){
            let far=C.find(i=>64*dist2(points[a],points[i])>t*t);
            check(far!==undefined,"diameter witness");
            let parent=new Map([[a,-1]]),todo=[a];
            for(let v of todo)for(let u of adj[v])if(!parent.has(u)){parent.set(u,v);todo.push(u);}
            let path=[];for(let i=far;i!==-1;i=parent.get(i))path.push(i);path.reverse();
            let b=path.find(i=>64*dist2(points[a],points[i])>t*t);
            pair2=[a,b];check(256*dist2(points[a],points[b])<=9*t*t,"first exit upper bound");
          }
          check(pair2!==null,"bad component has comparable pair");
          let [i,j]=pair2, dd=dist2(points[i],points[j]);
          check(256*dd>t*t && dd<=64*t*t,"comparable pair");
          check(16*dist2(points[a],points[i])<=t*t,"near endpoint");
          let B=branch(points[i],points[j],k,gs),g=B[0];
          if(!branches.has(g))branches.set(g,new Set());
          branches.get(g).add(B.slice(1).join(":"));
          let base=points[a].map(x=>Math.floor(x/t));
          let offsets=[[]];for(let l=0;l<d;l++)offsets=offsets.flatMap(o=>[-1,0,1].map(e=>o.concat(e)));
          for(let o of offsets){let q=key(base.map((x,l)=>x+o[l]));if(!bad.has(q))bad.set(q,B.join(":"));}
        }
      }
      for(let i=0;i<good.length;i++)for(let j=0;j<i;j++)
        check(dist2(points[good[i][0]],points[good[j][0]])>64*t*t,"good witness separation");
      witnesses+=bad.size;
    }
    let fam=[...seen.values()].map(v=>v.set);
    check(fam.length<=2*n-1,"laminar count");
    for(let i=0;i<fam.length;i++)for(let j=0;j<i;j++){
      let a=fam[i],b=fam[j],z=[...a].filter(v=>b.has(v)).length;
      check(z===0||z===a.size||z===b.size,"laminarity");
    }
    let bcount=0;
    for(let [g,b] of branches){check(b.size<=uniq-1,"branch count per nested grid");bcount+=b.size;}
    check(witnesses<=12*72**d*bcount,"uniform charge multiplicity");
    totals.cases++;totals.components+=fam.length;totals.badCubes+=witnesses;totals.branches+=bcount;
  }
  for(let trial=0;trial<3000;trial++){
    let b=1+rng(300),a=1+rng(2*b),sgn=rng(2)?1:-1;
    let levels=Array.from({length:1+rng(150)},()=>rng(20000)-10000);
    levels=[...new Set(levels)].sort((u,v)=>sgn*(v-u));
    let m=Math.ceil(b/Math.min(a,b));
    for(let i=m;i<levels.length;i++){
      let block=Math.floor(i/m),j=i%m;
      check(sgn*a*(levels[i]-levels[j])<=-block*b,"sparse geometric blocks");
    }
    totals.momentSequences++;
  }
  for(let trial=0;trial<1000;trial++){
    let logL=1+rng(30),logQ=logL+1+rng(20),logw=rng(10000)-5000;
    let lo=Math.ceil(logw-logL/2),hi=logw+logQ;
    check(hi-lo+1<=logQ+Math.ceil(logL/2)+1,"medium window count");
    totals.mediumWindows++;
  }
  return totals;
}
console.log(JSON.stringify(regression()));
