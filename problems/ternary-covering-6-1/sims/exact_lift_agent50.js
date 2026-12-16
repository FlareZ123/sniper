// Agent 50. Exact ternary covering lift, no dependencies. Node >=18.
// A variable is the present color for m=1, missing color for m=2.
// UNSAT proof uses independently checked local color deletions and exhaustive branches.
function neighbors() {
  const P=[1,3,9,27,81]; return Array.from({length:243},(_,v)=>P.flatMap(p=>[0,1,2].filter(a=>a!==Math.floor(v/p)%3).map(a=>v+(a-Math.floor(v/p)%3)*p)));
}

function bitValues(d){return [0,1,2].filter(a=>d&(1<<a));}

function contribution(m,a){return m===1?1<<a:m===2?7^(1<<a):m===3?7:0;}

function activeConstraints(m,W,N){
  return W.filter(w=>m[w]===0&&!N[w].some(v=>m[v]===3)).map(w=>({w,vs:N[w].filter(v=>m[v]===1||m[v]===2)}));
}

function hasCover(vs,m,d,skip=-1,fixed=0){
  let r=1<<fixed;
  for(const v of vs)if(v!==skip){
    let t=0; for(let b=0;b<8;b++)if(r&(1<<b))for(const a of bitValues(d[v]))t|=1<<(b|contribution(m[v],a));
    r=t;if(!r)return false;
  }
  return !!(r&128);
}

function exactLift(m,W=Array.from({length:243},(_,i)=>i),limit=100000){
  if(m.length!==243||m.some(x=>!Number.isInteger(x)||x<0||x>3))throw Error("bad multiplicity");
  const N=neighbors(), C=activeConstraints(m,W,N), byV=Array.from({length:243},()=>[]);
  C.forEach((c,i)=>c.vs.forEach(v=>byV[v].push(i)));
  let nodes=0,stepsTotal=0;
  function dfs(d){
    if(++nodes>limit)return {status:"unknown"};
    const steps=[],q=C.map((_,i)=>i),inq=new Uint8Array(C.length).fill(1);
    for(let i=0;i<q.length;i++){
      const k=q[i],c=C[k];inq[k]=0;
      if(!hasCover(c.vs,m,d))return {status:"unsat",proof:{steps,conflict:c.w}};
      for(const v of c.vs)if((d[v]&(d[v]-1))!==0){
        for(const a of bitValues(d[v]))if(!hasCover(c.vs,m,d,v,contribution(m[v],a))){
          d[v]^=1<<a;steps.push([c.w,v,a]);stepsTotal++;
          if(!d[v])throw Error("domain unexpectedly empty");
          for(const j of byV[v])if(!inq[j]){q.push(j);inq[j]=1;}
        }
      }
    }
    const a=Array.from(d,x=>bitValues(x)[0]??0);
    const failed=C.filter(c=>c.vs.reduce((b,v)=>b|contribution(m[v],a[v]),0)!==7);
    if(!failed.length)return {status:"sat",masks:m.map((n,v)=>contribution(n,a[v]))};
    const candidates=[...new Set(failed.flatMap(c=>c.vs))].filter(v=>d[v]&(d[v]-1));
    if(!candidates.length)throw Error("propagation inconsistency");
    candidates.sort((v,u)=>bitValues(d[v]).length-bitValues(d[u]).length || byV[u].length-byV[v].length || v-u);
    const v=candidates[0],branches=[];
    for(const a of bitValues(d[v])){
      const next=d.slice();next[v]=1<<a;const res=dfs(next);
      if(res.status!=="unsat")return res;
      branches.push([a,res.proof]);
    }
    return {status:"unsat",proof:{steps,v,branches}};
  }
  const d=Uint8Array.from(m,x=>x===1||x===2?7:0);
  return {...dfs(d),nodes,stepsTotal};
}

function verifyUnsat(m,W,proof){
  const N=neighbors(),Ws=new Set(W);
  const domain=Array.from(m,x=>x===1||x===2?[0,1,2]:[]);
  let checked=0;
  function possible(w,d,v=-1,a=-1){
    if(!Number.isInteger(w)||w<0||w>=243||!Ws.has(w)||m[w]!==0)throw Error("invalid witness");
    if(N[w].some(u=>m[u]===3))return true;
    let unions=new Set([0]);
    for(const u of N[w])if(m[u]===1||m[u]===2){
      const vals=u===v?[a]:d[u],next=new Set();
      for(const b of unions)for(const x of vals)next.add(b|contribution(m[u],x));
      unions=next;
    }
    return unions.has(7);
  }
  function check(p,d){
    if(!Array.isArray(p.steps))throw Error("missing steps");
    for(const [w,v,a] of p.steps){
      if(!N[w]?.includes(v)||!d[v]?.includes(a)||possible(w,d,v,a))throw Error("unsupported deletion claim");
      d[v]=d[v].filter(x=>x!==a); if(!d[v].length)throw Error("empty domain without conflict");
      checked++;
    }
    if(Object.hasOwn(p,"conflict")){
      if(possible(p.conflict,d))throw Error("false conflict");return;
    }
    const v=p.v;
    if(!d[v]||d[v].length<2||p.branches.length!==d[v].length)throw Error("bad branching variable");
    const vals=p.branches.map(x=>x[0]).sort((a,b)=>a-b);
    if(vals.join(",")!==d[v].join(","))throw Error("incomplete branches");
    for(const [a,child] of p.branches){const next=d.map(x=>x.slice());next[v]=[a];check(child,next);}
  }
  check(proof,domain);return checked;
}

function verifySat(m,W,masks){
  const N=neighbors();
  if(masks.length!==243||masks.some((b,v)=>!Number.isInteger(b)||b<0||b>7||bitValues(b).length!==m[v]))return false;
  return W.every(w=>masks[w]!==0||N[w].reduce((b,v)=>b|masks[v],0)===7);
}

function usedWitnesses(p,s=new Set()){
  for(const [w] of p.steps)s.add(w);
  if(Object.hasOwn(p,"conflict"))s.add(p.conflict);
  else for(const [,q]of p.branches)usedWitnesses(q,s);
  return [...s].sort((a,b)=>a-b);
}

function capCut(m,proof){
  const N=neighbors(),W=usedWitnesses(proof),S=new Set(W.flatMap(w=>[w,...N[w]])),cap=m.map((x,v)=>S.has(v)?x:3);
  verifyUnsat(cap,W,proof);
  return {cap,W,proof,terms:cap.flatMap((c,v)=>c<3?[[v,c+1]]:[])};
}

function rejects(cut,m){return cut.terms.every(([v,j])=>m[v]<j);}

function parseFixtures(s){return s.trim().split(/\r?\n/).map(line=>{const [id,data]=line.split(":"),m=Array(243).fill(0);for(const v of data.split(",").map(Number))m[v]++;return {id,m};});}

module.exports={neighbors,bitValues,contribution,exactLift,verifyUnsat,verifySat,usedWitnesses,capCut,rejects,parseFixtures};
