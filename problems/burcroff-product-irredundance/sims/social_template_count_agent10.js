function assert(ok,msg){if(!ok)throw Error(msg)}

function factorial(n){let a=1n;for(let i=2;i<=n;i++)a*=BigInt(i);return a}

function product(a){return a.reduce((x,y)=>x*y,1n)}

function tuples(lists,visit,cur=[],i=0){if(i===lists.length)return visit(cur.slice());for(const x of lists[i]){cur.push(x);const stop=tuples(lists,visit,cur,i+1);cur.pop();if(stop===true)return true}return false}

function subsets(a,k){if(k===0)return [[]];if(a.length<k)return [];return subsets(a.slice(1),k-1).map(s=>[a[0],...s]).concat(subsets(a.slice(1),k))}

function weightAssignment(w,exponent,status){
  const m=exponent.length-1,goal=(1n<<BigInt(m))-1n;let dp=new Map([[0n,1n]]);
  for(let l=1;l<w.length;l++){const z=w[l],next=new Map(dp);for(const [mask,v] of dp)for(let c=1;c<=m;c++){const bit=1n<<BigInt(c-1);if(!(mask&bit)&&(z>1n)===status[c]){
    let k=mask|bit;next.set(k,(next.get(k)||0n)+v*z**BigInt(exponent[c]));
  }}dp=next}
  return (dp.get(goal)||0n)*w[0]**BigInt(exponent[0])
}

function coordinatePatterns(w,s){
  const counts=[w.slice(1).filter(z=>z===1n).length,w.slice(1).filter(z=>z>1n).length],out=[];
  function go(labels,max){
    if(labels.length<s){for(let c=0;c<=Math.min(max+1,w.length-1);c++)go([...labels,c],Math.max(c,max));return}
    const e=Array(max+1).fill(0);for(const c of labels)e[c]++;
    function statuses(status,used){
      if(status.length<=max){for(let b=0;b<=1;b++)if(used[b]<counts[b]){const next=used.slice();next[b]++;statuses([...status,Boolean(b)],next)}return}
      let factor=weightAssignment(w,e,status);if(!factor)return;
      const candidates=status.map((v,id)=>({id,twin:v}));
      for(let b=0;b<=1;b++)if(used[b]<counts[b])candidates.push({id:max+1+b,twin:Boolean(b)});
      out.push({labels,status,factor,candidates});
    }
    statuses([w[0]>1n],[0,0]);
  }
  go([],0);return out
}

function support(v){let s=0n;for(let i=0;i<v.length;i++)if(v[i]!==0)s|=1n<<BigInt(i);return s}

function equal(a,b){return a.length===b.length&&a.every((x,i)=>x===b[i])}

function adjacent(a,b,paired){return (!paired||a.side!==b.side)&&a.v.every((x,i)=>x!==b.v[i])}

function allowedType(C,side,v){return C.allowed[side].has(support(v))}

function validCenters(C,S){return S.every((x,i)=>allowedType(C,x.side,x.v)&&!S.some((y,j)=>j!==i&&x.side===y.side&&equal(x.v,y.v))&&S.some(y=>adjacent(x,y,C.paired)))}

function symbolicCount(C,nL,nR=0){
  const s=nL+nR,side=Array.from({length:s},(_,i)=>+(i>=nL)),patterns=C.weights.map(w=>coordinatePatterns(w,s));let total=0n;
  tuples(patterns,ps=>{
    const S=side.map((a,j)=>({side:a,v:ps.map(p=>p.labels[j])}));if(!validCenters(C,S))return;
    const witnessChoices=ps.map(p=>p.candidates);
    for(let i=0;i<S.length;i++){
      const ws=C.paired?1-S[i].side:0;
      const ok=tuples(witnessChoices,choices=>{
        const w={side:ws,v:choices.map(x=>x.id)};
        if(!allowedType(C,ws,w.v)||!adjacent(w,S[i],C.paired)||S.some((x,j)=>j!==i&&adjacent(w,x,C.paired)))return false;
        return C.constants[ws]>1n||choices.some(x=>x.twin)||!S.some(x=>x.side===ws&&equal(x.v,w.v));
      });if(!ok)return;
    }
    total+=product(ps.map(p=>p.factor))*C.constants[0]**BigInt(nL)*C.constants[1]**BigInt(nR);
  });
  const denom=factorial(nL)*factorial(nR);assert(total%denom===0n,"nonintegral count");return total/denom
}

function bruteCount(C,nL,nR=0){
  const types=[[],[]],choices=C.weights.map(w=>w.map((_,i)=>i));
  tuples(choices,v=>{for(let side=0;side<(C.paired?2:1);side++)if(allowedType(C,side,v))types[side].push({side,v,cap:C.constants[side]*product(v.map((l,i)=>C.weights[i][l]))})});
  let total=0n;
  for(const A of subsets(types[0],nL))for(const B of subsets(types[1],nR)){
    const S=A.concat(B);if(!validCenters(C,S))continue;
    if(S.every((x,i)=>types[C.paired?1-x.side:0].some(w=>(w.cap>1n||!S.includes(w))&&adjacent(w,x,C.paired)&&S.every((y,j)=>j===i||!adjacent(w,y,C.paired)))))total+=product(S.map(x=>x.cap));
  }
  return total
}

function component(paired,allowed,constants,weights){return{paired,allowed:allowed.map(x=>new Set(x.map(BigInt))),constants:constants.map(BigInt),weights:weights.map(w=>w.map(BigInt))}}

function tests(){
  const examples=[];let checks=0;
  function check(C,l,r,label){const a=symbolicCount(C,l,r),b=bruteCount(C,l,r);assert(a===b,label+" symbolic "+a+" brute "+b);checks++;if(examples.length<12)examples.push({label,l,r,count:String(a)})}
  for(const cl of [1,2])for(const cr of [1,2])check(component(true,[[0],[0]],[cl,cr],[]),1,1,"single gap "+cl+cr);
  for(const w of [[1,1,1],[1,2,1],[2,1,3],[1,1,2,3],[2,2,1,3,1]])for(const c of [[1,1],[2,1],[1,2],[2,2]]){
    const C=component(true,[[0,1],[0,1]],c,[w]);for(const [l,r] of [[1,1],[1,2],[2,1],[2,2]])check(C,l,r,"crown "+w.join("")+" "+c.join(""));
  }
  for(const ws of [[[1,1,1],[1,1,1]],[[2,1,1],[1,1,2]],[[1,2,1],[1,3,2]]])for(const c of [[1,1],[2,1],[1,2]]){
    const C=component(true,[[0,1,2],[1,2,3]],c,ws);for(const [l,r] of [[2,2],[2,3],[3,2],[3,3]])check(C,l,r,"V "+ws.map(w=>w.join("")).join("-")+" "+c.join(""));
  }
  for(const ws of [[[1,1,1],[1,1,1]],[[2,1,2],[1,2,3]]]){const C=component(false,[[0,1,2,3],[]],[1,1],ws);for(const n of [2,3,4])check(C,n,0,"self "+ws.map(w=>w.join("")).join("-"))}
  return{checks,examples}
}

if(typeof module!=='undefined')module.exports={component,symbolicCount,bruteCount};
if(typeof require!=='undefined'&&require.main===module)console.log(JSON.stringify(tests(),null,2));
