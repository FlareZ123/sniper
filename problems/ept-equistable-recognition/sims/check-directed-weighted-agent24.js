// Independent small-instance exact replay. Production algorithm uses weighted matching, not exhaustive local search.
function runDirectedEPTRegression(){
  let seed=0x9e3779b9;const rand=n=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;seed>>>=0;return seed%n};
  const bits=function*(x){while(x){const b=x&-x;yield 31-Math.clz32(b);x^=b}};
  const pc=x=>{let n=0;while(x){x&=x-1;n++}return n},bit=i=>1<<i;
  function comp(edges,n,x,removed){let vs=bit(x),changed=true;while(changed){changed=false;for(let i=0;i<edges.length;i++)if(!(removed&bit(i))){let [a,b]=edges[i],u=bit(a)|bit(b);if((vs&u)&&((vs&u)!==u)){vs|=u;changed=true}}}let em=0;for(let i=0;i<edges.length;i++){let [a,b]=edges[i];if(!(removed&bit(i))&&(vs&bit(a))&&(vs&bit(b)))em|=bit(i)}return{vs,em}}
  function gen(n){
    let edges=Array.from({length:n-1},(_,i)=>[i+1,rand(i+1)]);
    if(rand(3)===0)edges=Array.from({length:n-1},(_,i)=>[i+1,0]);
    const ps=[];for(let a=0;a<n;a++)for(let b=a+1;b<n;b++){let p=0;for(let i=0;i<edges.length;i++)if(!(comp(edges,n,a,bit(i)).vs&bit(b)))p|=bit(i);ps.push(p)}
    const count=Math.min(15,3+rand(Math.max(1,Math.min(15,ps.length+5)-2)));let paths=Array.from({length:count},()=>ps[rand(ps.length)]);
    return reduce({n,edges,paths});
  }
  function reduce({n,edges,paths}){
    let K=edges.map((_,i)=>paths.reduce((m,p,j)=>m|((p&bit(i))?bit(j):0),0));
    const keep=edges.map((_,i)=>K[i]!==0&&!K.some((x,j)=>j!==i&&(K[i]&x)===K[i]&&(K[i]!==x||j<i)));
    const par=Array.from({length:n},(_,i)=>i),find=x=>par[x]===x?x:(par[x]=find(par[x]));
    edges.forEach(([a,b],i)=>{if(!keep[i])par[find(a)]=find(b)});
    const roots=[...new Set(par.map((_,i)=>find(i)))],map=new Map(roots.map((x,i)=>[x,i])),es=edges.filter((_,i)=>keep[i]).map(([a,b])=>[map.get(find(a)),map.get(find(b))]);
    paths=paths.map(p=>[...keep.keys()].filter(i=>keep[i]).reduce((o,i,j)=>o|((p&bit(i))?bit(j):0),0));
    return {n:roots.length,edges:es,paths};
  }
  function fixture(k,optional){
    // P uses near spokes a,b. Each pendant f has two crossing paths,
    // a far bridge R, and optionally two far singleton alternatives.
    let edges=[[0,1],[0,2]],paths=[3,1,2],n=3;
    for(let i=0;i<k;i++){let z=n++,c=n++,d=n++,f=edges.length;edges.push([0,z],[z,c],[z,d]);let F=bit(f),C=bit(f+1),D=bit(f+2);paths.push(1|F|C,2|F|D,C|D);if(optional&bit(i))paths.push(C,D)}
    return reduce({n,edges,paths});
  }
  function model({n,edges,paths}){
    const m=edges.length,l=paths.length,all=(1<<l)-1,full=(1<<m)-1;
    const inc=Array(n).fill(0);edges.forEach(([a,b],i)=>{inc[a]|=bit(i);inc[b]|=bit(i)});
    const K=edges.map((_,i)=>paths.reduce((s,p,j)=>s|((p&bit(i))?bit(j):0),0));
    const D=paths.map(p=>edges.reduce((s,_,i)=>s|(([...bits(K[i])].every(j=>p&paths[j]))?bit(i):0),0));
    const bridge=Array.from({length:n},()=>Array(m).fill(0));
    edges.forEach(([a,b],f)=>{for(const x of [a,b]){
      const feet=[...bits(K[f])].map(j=>(paths[j]&inc[x])^bit(f));
      if(feet.every(g=>g!==0)){let g=feet.reduce((a,b)=>a|b,0);if(pc(g)===2)bridge[x][f]=g}
    }});
    for(let i=0;i<l;i++){let d=paths[i];for(let x=0;x<n;x++)for(let f of bits(inc[x]))if(bridge[x][f]&&(paths[i]&bridge[x][f])===bridge[x][f])d|=bit(f);if(d!==D[i])throw Error("bridge formula")}
    const packings=[];function dfs(i,used,S,dom){if(i===l){packings.push({S,used,dom});return}dfs(i+1,used,S,dom);if(!(paths[i]&used))dfs(i+1,used|paths[i],S|bit(i),dom|D[i])}dfs(0,0,0,0);
    function brute(W,A,F,ws){
      let best=-Infinity;
      for(const {S,dom} of packings)if((S&A)===S&&(S&F)===F&&(dom&W)===W){let val=[...bits(S)].reduce((s,j)=>s+ws[j],0);best=Math.max(best,val)}return best;
    }
    function oracle(W,A,F,ws){
      const cache=new Map(),unavail=-Infinity;
      function at(x,parent=-1,state=-1,local=[]){
        // state >=0 uses a label; -1=U, -2=C, -3=N. Local constraints [edge,label/-1].
        let key=x+","+parent+","+state;
        if(!local.length&&cache.has(key))return cache.get(key);
        let best=unavail;
        const cand=[...bits(A)].filter(j=>paths[j]&inc[x]);
        const forced=[...bits(F)].filter(j=>paths[j]&inc[x]);
        let localChecks=local.slice();if(parent>=0)localChecks.push([parent,state>=0?state:-1]);
        const ch=[...bits(inc[x])].filter(f=>f!==parent);
        function rec(i,used,S,types){
          if(i===cand.length){
            if(forced.some(j=>!(S&bit(j))))return;
            for(const [f,j] of localChecks){if(j<0){if(used&bit(f))return}else if(!(S&bit(j))||!(paths[j]&bit(f)))return}
            const bridged=f=>bridge[x][f]!==0&&types.includes(bridge[x][f]);
            if(parent>=0&&state===-2&&!bridged(parent))return;
            if(parent>=0&&state===-3&&bridged(parent))return;
            let val=0;
            for(const j of bits(S))if(parent<0||!(paths[j]&bit(parent)))val+=ws[j];
            for(const f of ch){
              const [a,b]=edges[f],y=a===x?b:a;
              let j=-1;if(used&bit(f)){j=[...bits(S)].find(j=>paths[j]&bit(f));if(j===undefined)throw Error("missing label")}
              else if((W&bit(f))&&!bridged(f))j=-2;
              const v=at(y,f,j);if(v===unavail)return;val+=v;
            }
            best=Math.max(best,val);return;
          }
          const j=cand[i],foot=paths[j]&inc[x];
          rec(i+1,used,S,types);
          if(!(foot&used))rec(i+1,used|foot,S|bit(j),[...types,foot]);
        }
        // Local matching exhaustive only for this small-instance regression.
        // The polynomial implementation uses weighted blossom with the stated additive bonuses.
        rec(0,0,0,[]);
        if(!local.length)cache.set(key,best);
        return best;
      }
      return {at,solve:()=>at(0)};
    }
    return {n,edges,paths,m,l,all,full,inc,K,D,bridge,packings,brute,oracle};
  }
  function solveUniversal(M,A,F,stats,fullScan=false){
    const {n,edges,paths,m,l,full,inc,D,bridge,packings,oracle}=M;
    const zero=Array(l).fill(0),msg=oracle(full,A,F,zero),good=packings.filter(p=>(p.S&A)===p.S&&(p.S&F)===F&&p.dom===full);
    if(msg.solve()===-Infinity){if(good.length)throw Error("root message");return false}
    const forcedUsed=[...bits(F)].reduce((s,j)=>s|paths[j],0);let answer=true;
    for(let x=0;x<n;x++){
      const reps=new Map();
      for(const q of bits(A&~F))if(!(paths[q]&forcedUsed)&&(paths[q]&inc[x]))reps.set(paths[q]&inc[x],q);
      for(const [foot,q] of reps){
        const {em:side}=comp(edges,n,x,foot);
        const fs=[...bits(foot)],states=fs.map(f=>[-1,...bits(A& M.K[f])]);
        function check(s){
          const local=fs.map((f,i)=>[f,s[i]]);
          const feasible=msg.at(x,-1,-1,local)>-Infinity;
          const old=good.filter(p=>local.every(([f,j])=>j<0?!(p.used&bit(f)):!!(p.S&bit(j))));
          if(feasible!==!!old.length)throw Error("local feasibility");
          if(!feasible)return true;stats.classes++;
          let R=0;for(const j of s)if(j>=0)R|=bit(j);
          let C=0,B=0;for(const j of bits(R)){C|=D[j]&side;B|=paths[j]&side}
          let bodyVs=bit(x);for(const f of bits(B)){let [a,b]=edges[f];bodyVs|=bit(a)|bit(b)}
          let W=B,opts=0;
          for(const f of bits(C&~B)){
            const [a,b]=edges[f];let far=(bodyVs&bit(a))?b:a;
            if(bodyVs&bit(far))throw Error("not pendant");
            if(msg.at(far,f,-3)>-Infinity){W|=bit(f);stats.optional++;opts++}else stats.unavoidable++;
          }
          stats.maxOptional=Math.max(stats.maxOptional,opts);
          let realized=false;
          for(const p of old){
            let retained=0,Ractual=0;for(const j of bits(p.S)){if(paths[j]&paths[q])Ractual|=D[j];else retained|=D[j]}
            if((Ractual&side)!==C)throw Error("freed region locality");
            const lack=C&~retained;
            if(lack&~W)throw Error("not worst bound");
            if(lack===W)realized=true;
          }
          if(!realized)throw Error("worst profile not realized");
          const allowed=[...bits(A)].reduce((s,j)=>s|((paths[j]&C)===paths[j]?bit(j):0),0);
          const repair=oracle(W&~D[q],allowed,0,zero).solve()>-Infinity;
          stats.repairs++;
          if(repair!==(M.brute(W&~D[q],allowed,0,zero)>-Infinity))throw Error("repair oracle");
          return repair;
        }
        for(const a of states[0]){if(states.length===1){if(!check([a])){answer=false;if(!fullScan)return false}}else for(const b of states[1])if(!check([a,b])){answer=false;if(!fullScan)return false}}
      }
    }
    return answer;
  }
  const stats={instances:0,weightedQueries:0,universalQueries:0,classes:0,optional:0,unavoidable:0,repairs:0,negative:0,positive:0,maxLabels:0,maxDegree:0,maxOptional:0,fixtures:0};
  for(let trial=0;trial<508;trial++){
    const isFixture=trial>=500, M=model(isFixture?fixture(3,trial-500):gen(3+rand(7))),{l,all,full,packings,paths,edges,n}=M;stats.instances++;if(isFixture)stats.fixtures++;stats.maxLabels=Math.max(stats.maxLabels,l);stats.maxDegree=Math.max(stats.maxDegree,...M.inc.map(pc));
    for(let q=0;q<5;q++){
      const A=rand(all+1),forcedOptions=packings.filter(p=>(p.S&A)===p.S),F=forcedOptions[rand(forcedOptions.length)].S,W=rand(full+1),ws=Array.from({length:l},()=>rand(29)-14);
      let actual=M.oracle(W,A,F,ws).solve(),expect=M.brute(W,A,F,ws);if(actual!==expect)throw Error("weighted DP "+JSON.stringify({trial,A,F,W,ws,actual,expect}));stats.weightedQueries++;
    }
    for(let q=0;q<3;q++){
      let A=q===0?all:rand(all+1);const opts=packings.filter(p=>(p.S&A)===p.S),F=q===0?0:opts[rand(opts.length)].S;
      const maximal=opts.filter(p=>(p.S&F)===F&&![...bits(A&~p.S)].some(j=>!(paths[j]&p.used)));
      let expected=maximal.every(p=>p.dom===full);
      if(q===0){
        const gt=maximal.every(p=>{for(let i of bits(all&~p.S))for(let j of bits(all&~p.S))if(i<j&&(paths[i]&paths[j])&&![...bits(p.S)].some(k=>(paths[k]&paths[i])&&(paths[k]&paths[j])))return false;return true});
        if(gt!==expected)throw Error("triangle vs domination");
      }
      let actual=solveUniversal(M,A,F,stats,isFixture);if(actual!==expected)throw Error("relative universal "+JSON.stringify({trial,A,F,actual,expected,edges,paths}));stats.universalQueries++;stats[actual?"positive":"negative"]++;
    }
  }
  if(stats.maxOptional<3||stats.unavoidable<3)throw Error("fixtures failed to exercise pendant cases");
  return stats;
}
console.log(JSON.stringify(runDirectedEPTRegression(),null,2));
