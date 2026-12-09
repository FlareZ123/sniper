// Agent35: reproducible diagnostic for exact gap, cycle-rank DP, singleton mincut, and multicolored clique reduction.
// Node.js, no dependencies. Finite tests are not proof premises.
function parameterizedDiagnostic() {
  const states=s=>{let a=[];for(let r=-1;r<s;r++)for(let b=-1;b<s;b++)if(r<0||b<0||r!==b)a.push([r,b]);return a};
  const mask=(st,ns)=>(ns.includes(st[0])?1:0)|(ns.includes(st[1])?2:0);
  const score=(sizes,types,ss)=>ss.reduce((a,[r,b])=>a+(r>=0)+(b>=0)-1,0)-types.reduce((a,t)=>a+(t.reduce((m,[i,ns])=>m|mask(ss[i],ns),0)===3),0);
  function each(arr,fn,i=0,p=[]){if(i===arr.length){fn(p);return}for(let v of arr[i]){p.push(v);each(arr,fn,i+1,p);p.pop()}}
  function brute(sizes,types){let best=-Infinity;each(sizes.map(states),ss=>{best=Math.max(best,score(sizes,types,ss))});return best}
  function cycleDP(sizes,types){
    let n=sizes.length, S=sizes.map(states), p=Array.from({length:n},(_,i)=>i), find=i=>p[i]===i?i:(p[i]=find(p[i]));
    let adj=Array.from({length:n},()=>[]), extra=[], local=Array.from({length:n},()=>[]); 
    for(let t of types)if(t.length===1){local[t[0][0]].push(t[0][1])}else{let [[i,u],[j,v]]=t, x=find(i),y=find(j);if(x===y)extra.push(t);else{p[x]=y;adj[i].push([j,u,v]);adj[j].push([i,v,u])}}
    let best=-Infinity;
    each(extra.map(()=>[0,1,2]),modes=>{
      let constraints=Array.from({length:n},()=>[]), base=0;
      extra.forEach((t,k)=>{if(!modes[k])base--;else for(let [i,ns] of t)constraints[i].push([ns,modes[k]])});
      function visit(i,parent,nsParent){
        let kids=adj[i].filter(([j])=>j!==parent).map(([j,u,v])=>[u,visit(j,i,v)]);
        let out=[-Infinity,-Infinity,-Infinity,-Infinity];
        for(let st of S[i]){if(constraints[i].some(([ns,c])=>mask(st,ns)&(3^c)))continue;
          let z=(st[0]>=0)+(st[1]>=0)-1-local[i].filter(ns=>mask(st,ns)===3).length;
          for(let [u,a] of kids){let c=mask(st,u);z+=Math.max(...a.map((v,d)=>v-((c|d)===3)))}
          let c=nsParent?mask(st,nsParent):0;out[c]=Math.max(out[c],z);
        }return out;
      }
      best=Math.max(best,base+Math.max(...visit(0,-1,null)));
    });return best;
  }
  function flow(cap,s,t){
    let z=0,N=cap.length;
    for(;;){let p=Array(N).fill(-1),q=[s];p[s]=s;for(let i=0;i<q.length&&p[t]<0;i++)for(let j=0;j<N;j++)if(p[j]<0&&cap[q[i]][j]>0){p[j]=q[i];q.push(j)}
      if(p[t]<0)return z;let d=Infinity;for(let v=t;v!==s;v=p[v])d=Math.min(d,cap[p[v]][v]);for(let v=t;v!==s;v=p[v]){cap[p[v]][v]-=d;cap[v][p[v]]+=d}z+=d;
    }
  }
  function singletonCut(sizes,types){
    let fixed=[],single=[],S=sizes.map(states);
    sizes.forEach((s,i)=>(s===1?single:fixed).push(i));
    let idx=new Map(single.map((v,j)=>[v,2*j])), N=2*single.length+2, source=N-2,sink=N-1,M=1+single.length+types.length,best=-Infinity;
    each(fixed.map(i=>S[i]),chosen=>{
      let F=new Map(fixed.map((i,j)=>[i,chosen[j]])),cap=Array.from({length:N},()=>Array(N).fill(0)),add=(u,v,c=1)=>cap[u][v]+=c;
      let base=chosen.reduce((a,[r,b])=>a+(r>=0)+(b>=0)-1,0);
      for(let i of single){let x=idx.get(i);add(x,x+1);add(x+1,x,M)}
      for(let t of types){
        let c=0, ss=[];
        for(let [i,ns] of t){if(F.has(i))c|=mask(F.get(i),ns);else ss.push(idx.get(i))}
        if(c===3){base--;continue}
        if(ss.length===2){let [x,y]=ss;add(x+1,y);add(y+1,x)}
        else if(ss.length===1){let [x]=ss;if(c===1)add(x+1,sink);else if(c===2)add(source,x)}
      }
      best=Math.max(best,base-flow(cap,source,sink));
    });return best;
  }
  function buildClique(dom,edges){
    let k=dom.length,sizes=[2,...dom,...dom],types=[];
    for(let i=0;i<sizes.length;i++)for(let v=0;v<sizes[i];v++){types.push([[i,[v]]]);if(i>0)for(let w=0;w<v;w++)types.push([[i,[v,w]]])}
    const link=(i,x,j,y)=>types.push([[i,[x]],[j,[y]]]);
    for(let i=0;i<k;i++)for(let x=0;x<dom[i];x++){link(0,0,i+1,x);link(0,1,k+i+1,x);for(let y=0;y<dom[i];y++)if(x!==y)link(i+1,x,k+i+1,y)}
    for(let i=0;i<k;i++)for(let j=i+1;j<k;j++)for(let x=0;x<dom[i];x++)for(let y=0;y<dom[j];y++)if(!edges.has([i,x,j,y].join(",")))link(i+1,x,k+j+1,y);
    return [sizes,types];
  }
  let seed=217871,rand=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}, subset=s=>{let v=[];for(let i=0;i<s;i++)if(rand(2))v.push(i);if(!v.length)v.push(rand(s));return v}, checks=0, reduction=0;
  for(let trial=0;trial<150;trial++){
    let n=1+rand(4), sizes=Array.from({length:n},()=>1+rand(3)),types=[];
    for(let i=0;i<n;i++){for(let j=0;j<sizes[i];j++)types.push([[i,[j]]]);if(rand(2))types.push([[i,subset(sizes[i])]]);if(i>0){let j=rand(i);types.push([[i,subset(sizes[i])],[j,subset(sizes[j])]])}}
    if(n>1)for(let e=0;e<rand(4);e++){let i=rand(n),j=rand(n-1);if(j>=i)j++;types.push([[i,subset(sizes[i])],[j,subset(sizes[j])]])}
    let b=brute(sizes,types),c=cycleDP(sizes,types),d=singletonCut(sizes,types);if(b!==c||b!==d)throw Error(JSON.stringify({sizes,types,b,c,d}));checks++;
  }
  for(let dom of [[1],[2,2],[1,1,2]]){
    let pot=[];for(let i=0;i<dom.length;i++)for(let j=i+1;j<dom.length;j++)for(let x=0;x<dom[i];x++)for(let y=0;y<dom[j];y++)pot.push([i,x,j,y].join(","));
    for(let e=0;e<2**pot.length;e++){let edges=new Set(pot.filter((_,i)=>e&(1<<i))),expected=0;each(dom.map(s=>Array.from({length:s},(_,i)=>i)),vs=>{if(vs.every((x,i)=>vs.slice(i+1).every((y,j)=>edges.has([i,x,i+j+1,y].join(",")))))expected=1});
      let [sizes,types]=buildClique(dom,edges),actual=brute(sizes,types);if(actual!==expected)throw Error(JSON.stringify({dom,e,actual,expected}));reduction++;
    }
  }
  return {random_exact_score_crosschecks:checks,exhaustive_multicolored_clique_instances:reduction,seed:217871,status:"PASS"};
}
console.log(JSON.stringify(parameterizedDiagnostic(),null,2));
