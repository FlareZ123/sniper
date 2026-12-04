// Agent7: literal three-expression sink-DAG diagnostics. No dependencies.
function barrier(q) {
  let nv=0; const R=new Set(), expected=new Map(), sp=[];
  const vertex=(resource=true)=>{const v=nv++;if(resource)R.add(v);return v};
  const t=vertex(false);
  const leaf=(v,l)=>({op:"leaf",cs:[0,1,2].map(i=>i===l?[v]:[]),ch:[]});
  const union=(a,b)=>({op:"union",cs:a.cs.map((s,i)=>s.concat(b.cs[i])),ch:[a,b]});
  const rename=(a,i,j)=>{const cs=a.cs.map(s=>s.slice());cs[j].push(...cs[i]);cs[i]=[];return {op:"rename",cs,ch:[a],i,j}};
  const join=(a,i,j)=>({op:"join",cs:a.cs,ch:[a],i,j});
  const pack=(vs,l)=>vs.map(v=>leaf(v,l)).reduce((a,b)=>union(a,b));
  const split=(a,b)=>sp.push({op:"rename",i:b,j:a});
  const drop=(vs,l)=>{if(vs.length)sp.push({op:"union",side:pack(vs,l)})};
  const J=(i,j)=>sp.push({op:"join",i,j});
  let steps=0;
  for(let p=0;p<q-1;p++){
    const d=q-p,m=q-p-1;
    const B=Array.from({length:m},()=>vertex()), C=Array.from({length:m},()=>vertex());
    const groups=[];
    for(let n=q-1;n>0;n=Math.floor(n/2)){
      const x=vertex(), fillers=Array.from({length:Math.ceil(n/2)-1},()=>vertex());
      groups.push({x,fillers});expected.set(x,d);steps++;
    }
    const dummy=groups.slice(1).map(()=>vertex(false));
    split(0,1);split(0,2);J(1,2);drop(C,2);split(0,2);J(2,1);drop(B,1);
    for(let j=0;j<groups.length;j++){
      if(j){split(2,1);J(2,1);drop([dummy[j-1]],1)}
      split(2,1);for(const v of groups[j].fillers)drop([v],1);
      J(1,0);drop([groups[j].x],1);
    }
  }
  const sink=Array.from({length:q},()=>vertex());drop(sink,0);
  let root=leaf(t,0);
  for(const z of sp.slice().reverse())root=z.op==="rename"?rename(root,z.i,z.j):z.op==="join"?join(root,z.i,z.j):union(root,z.side);
  return {root,R,nv,t,expected};
}

function randomFixture(n,rng){
  const R=new Set(), pool=[];
  for(let v=0;v<n;v++){if(rng(4)!==0)R.add(v);const l=rng(3);pool.push({op:"leaf",cs:[0,1,2].map(i=>i===l?[v]:[]),ch:[]})}
  function decorate(a){for(let k=rng(7);k>0;k--){const i=rng(3),j=(i+1+rng(2))%3;if(rng(3)===0){const cs=a.cs.map(s=>s.slice());cs[j].push(...cs[i]);cs[i]=[];a={op:"rename",cs,ch:[a],i,j}}else a={op:"join",cs:a.cs,ch:[a],i,j}}return a}
  while(pool.length>1){let a=pool.splice(rng(pool.length),1)[0],b=pool.splice(rng(pool.length),1)[0];pool.push(decorate({op:"union",cs:a.cs.map((s,i)=>s.concat(b.cs[i])),ch:[a,b]}))}
  return {root:decorate(pool[0]),R,nv:n};
}
function verify(fixture,q,K,reverse=false){
  const {root,R,nv}=fixture, nodes=[],joins=[],adj=Array.from({length:nv},()=>new Map()),col=new Map(),assign=new Map();
  let arcs=0,smallChoices=0,maxExternal=0,deficient=0,maxRatio=0,maxCombined=0,maxSame=0,maxOutside=0;
  function visit(z,anc){z.depth=anc.length;z.anc=anc;nodes.push(z);if(z.op==="join"){joins.push(z);for(const x of z.cs[z.i])for(const y of z.cs[z.j]){if(!adj[x].has(y)){adj[x].set(y,z);adj[y].set(x,z)}}}for(const c of z.ch)visit(c,anc.concat(z))}
  visit(root,[]);
  function upper(z,B){const u=new Set(),v=B[0];for(const a of z.anc.concat(z))if(a.op==="join"){const i=a.cs[a.i].includes(v)?a.j:a.cs[a.j].includes(v)?a.i:-1;if(i>=0)for(const w of a.cs[i])if(R.has(w))u.add(w)}return u}
  function core(z,A){let best=null,depth=-1;const allowed=new Set(A);function rec(c){for(const s of c.cs)if(s.length&&allowed.has(s[0])&&s.filter(v=>R.has(v)).length>=K&&c.depth>depth){best=s;depth=c.depth}for(const d of c.ch)rec(d)}rec(z);return best}
  function dag(z,A,C){const xs=A.filter(x=>R.has(x)),g=new Map(xs.map(x=>[x,new Set()]));
    for(const t of C){const hits=new Map();for(const w of joins){if(w.depth<=z.depth||w.anc[z.depth]!==z)continue;const l=w.cs[w.i].includes(t)?w.j:w.cs[w.j].includes(t)?w.i:-1;if(l<0)continue;for(const x of w.cs[l])if(g.has(x)&&!hits.has(x))hits.set(x,w.depth)}
      for(const [x,a] of hits)for(const [y,b] of hits)if(a<b)g.get(x).add(y)}
    const indeg=new Map(xs.map(x=>[x,0]));for(const ys of g.values())for(const y of ys){arcs++;indeg.set(y,indeg.get(y)+1)}
    const stack=xs.filter(x=>indeg.get(x)===0),order=[];while(stack.length){const x=stack.pop();order.push(x);for(const y of g.get(x)){indeg.set(y,indeg.get(y)-1);if(indeg.get(y)===0)stack.push(y)}}
    if(order.length!==xs.length)throw Error("cycle");return {g,order}
  }
  for(const z of joins){let dirs=[[z.i,z.j],[z.j,z.i]];if(reverse)dirs.reverse();for(const [a,b] of dirs){const A=z.cs[a],B=z.cs[b],C=z.cs[3-a-b];if(!A.length||!B.length)continue;
      const U=upper(z,B),large=A.filter(v=>R.has(v)).length>=K,H=large?core(z,A):A, D=large?null:dag(z,A,C);
      while(true){const used=new Set([...U].map(v=>col.get(v)));let d=1;while(d<=q&&used.has(d))d++;const free=H.filter(v=>R.has(v)&&!col.has(v));if(d>q||!free.length){if(large&&d<=q)throw Error("large saturation");break}
        const x=large?free[0]:D.order.findLast(v=>!col.has(v));if(!large){smallChoices++;if([...D.g.get(x)].some(y=>!col.has(y)))throw Error("not sink")}
        col.set(x,d);assign.set(x,{z,a,b});
      }
    }}
  for(const x of R)if(!col.has(x))col.set(x,1);
  for(let t=0;t<nv;t++){const N=[...adj[t].keys()].filter(x=>R.has(x));const colors=new Set(N.map(x=>col.get(x)));const r=colors.size;if(r===q)continue;deficient++;
    if(N.length>5*r+K-1)throw Error("sharper degree bound"); const E=nodes.filter(z=>z.cs.some(s=>s.includes(t)&&s.filter(x=>R.has(x)).length>=K)).sort((a,b)=>b.depth-a.depth)[0];let low=0;
    if(r)maxRatio=Math.max(maxRatio,N.length/r);
    for(const d of colors){const X=N.filter(x=>col.get(x)===d),W=X.map(x=>adj[t].get(x)).sort((a,b)=>a.depth-b.depth)[0],T=W.cs.find(s=>s.includes(t)),S=W.cs[W.cs[W.i]===T?W.j:W.i],D=W.cs.find(s=>s!==T&&s!==S);let ext=0;
      let same=0,earlyD=0,split=0,scharge=0;
      for(const x of X){const a=assign.get(x);if(!a||a.z.depth>adj[t].get(x).depth)throw Error("witness assignment");
        if(S.includes(x)){scharge++;if(a.z.depth>W.depth)throw Error("S not exhausted")}
        else if(D.includes(x)){if(a.z.depth>W.depth)ext++;else earlyD++}
        else if(T.includes(x)){if(a.z.cs[a.a].includes(t)){if(E&&a.z.depth<=E.depth)same++;else low++}else{if(a.z.depth<=W.depth)throw Error("early T split");split++}}
        else throw Error("not at W");
      }
      const outside=earlyD+ext+split;maxCombined=Math.max(maxCombined,same+outside);maxSame=Math.max(maxSame,same);maxOutside=Math.max(maxOutside,outside);
      if(scharge!==1||same>2||outside>3||same+outside>4)throw Error("refined charge "+JSON.stringify({scharge,same,outside,earlyD,ext,split,q,K}));
      maxExternal=Math.max(maxExternal,ext);if(ext>Math.min(K,3))throw Error("external charge");
    }if(low>K-1)throw Error('shared charge');
  }
  return {arcs,smallChoices,maxExternal,deficient,maxRatio,maxCombined,maxSame,maxOutside, distinguished:fixture.t===undefined?null:{degree:adj[fixture.t].size,colors:new Set([...adj[fixture.t].keys()].filter(x=>R.has(x)).map(x=>col.get(x))).size}};
}
let state=123456789;function rng(n){state^=state<<13;state^=state>>>17;state^=state<<5;return (state>>>0)%n}const total={cases:0,arcs:0,smallChoices:0,maxExternal:0,deficient:0,maxRatio:0,maxCombined:0,maxSame:0,maxOutside:0};function add(r){total.cases++;for(const k of ["arcs","smallChoices","deficient"])total[k]+=r[k];for(const k of ["maxExternal","maxRatio","maxCombined","maxSame","maxOutside"])total[k]=Math.max(total[k],r[k])}for(let i=0;i<12000;i++){const q=2+rng(7);add(verify(randomFixture(8+rng(75),rng),q,q+rng(4),!!rng(2)))}const barriers=[];for(let q=2;q<=16;q++){const f=barrier(q);const r=verify(f,q,q);add(r);barriers.push({q,...r.distinguished,maxExternal:r.maxExternal,arcs:r.arcs})}console.log(JSON.stringify({total,barriers}));

