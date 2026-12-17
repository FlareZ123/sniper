// Agent18: independent constructive literal checks for the high-capacity blocker criterion.
function main(){
  const assert=(c,m)=>{if(!c)throw Error(JSON.stringify(m))};
  const pc=x=>{let n=0;while(x){x&=x-1;n++}return n};
  const bits=m=>{let a=[];while(m){let w=m&-m;m^=w;a.push(31-Math.clz32(w))}return a};
  const rev=a=>a.map((v,i)=>((1<<a.length)-1)^(1<<i)^v);
  const arc=(a,i,j)=>!!(a[i]&(1<<j));
  function ac(a,m){let z=0;for(let i of bits(m)){let d=1<<pc(a[i]&m);if(z&d)return false;z|=d}return true}
  function levels(a,k){let L=Array.from({length:k+1},()=>[]);for(let m=0;m<1<<a.length;m++){let j=pc(m);if(j<=k&&ac(a,m))L[j].push(m)}return L}
  const cyc=r=>Array.from({length:2*r+1},(_,i)=>Array.from({length:r},(_,j)=>1<<((i+j+1)%(2*r+1))).reduce((a,b)=>a|b,0));
  const tr=n=>Array.from({length:n},(_,i)=>((1<<n)-1)^((1<<(i+1))-1));
  function sub(q,ch){let s=[0];for(let a of ch)s.push(s.at(-1)+a.length);let out=[];for(let i=0;i<q.length;i++)for(let v=0;v<ch[i].length;v++){let x=ch[i][v]<<s[i];for(let j=0;j<q.length;j++)if(arc(q,i,j))x|=((1<<ch[j].length)-1)<<s[j];out.push(x)}return out}
  const bad=(k,r)=>sub(cyc(1),[tr(1),tr(r-1),tr(Math.max(r-1,k-r+1))]);
  let seed=180649907;const rnd=()=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed};const pick=a=>a[rnd()%a.length];
  function randT(n){let a=Array(n).fill(0);for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){if(rnd()>>>31)a[i]|=1<<j;else a[j]|=1<<i}return a}
  function reach(q,allowed,seeds){let seen=seeds&allowed,todo=bits(seen);while(todo.length){let u=todo.pop(),newv=q[u]&allowed&~seen;seen|=newv;todo.push(...bits(newv))}return seen}
  const strong=(q,m=(1<<q.length)-1)=>m!==0&&reach(q,m,m&-m)===m&&reach(rev(q),m,m&-m)===m;
  function compatible(q,B){let A=0,U=0;for(let x=0;x<q.length;x++)if(!(B>>x&1)&&ac(q,B|(1<<x))){A|=1<<x;if((q[x]&B)===B)U|=1<<x}return {A,U}}
  function traps(q,e,k){let ret=[],R=rev(q);for(let B=1;B<1<<q.length;B++){if(bits(B).reduce((s,i)=>s+e[i],0)>=k||!ac(q,B))continue;let {A,U}=compatible(q,B);if(!U)continue;let fail=U&~reach(R,A,A&~U);if(fail)ret.push({B,A,U,fail})}return ret}
  function profile(a,k){let L=levels(a,k),next=[],extension=[],e=k,badSets=[];assert(L[k].length,{bad:"capacity",a,k});for(let j=0;j<k;j++){let S=new Set(L[j]),M=new Map,N=new Map,todo=[];for(let s of S){for(let v=0;v<a.length;v++)if(!(s>>v&1)&&ac(a,s|(1<<v))){M.set(s,s);N.set(s,v);todo.push(s);break}}for(let p=0;p<todo.length;p++){let s=todo[p];for(let v of bits(s))for(let u=0;u<a.length;u++)if(!(s>>u&1)&&arc(a,u,v)){let t=s^(1<<u)^(1<<v);if(S.has(t)&&!M.has(t)){M.set(t,s);todo.push(t)}}}next.push(M);extension.push(N);badSets.push([...S].filter(s=>!M.has(s)));if(e===k&&M.size!==S.size)e=j}return {L,next,extension,e,badSets,anchor:L[k][0]}}
  function path(q,B,x){let {A,U}=compatible(q,B),P=new Map([[x,-1]]),todo=[x];for(let u of todo){if(!(U>>u&1)){let p=[u];while(P.get(p.at(-1))!==-1)p.push(P.get(p.at(-1)));return p.reverse()}for(let v of bits(q[u]&A))if(!P.has(v)){P.set(v,u);todo.push(v)}}return null}
  // Direct literal validation, independent of the outdegree-based transitivity test.
  function valid(q,ch,s,k){let v=[];for(let i=0;i<s.length;i++)for(let j of bits(s[i]))v.push([i,j]);if(v.length!==k)return false;const E=(x,y)=>x[0]===y[0]?arc(ch[x[0]],x[1],y[1]):arc(q,x[0],y[0]);for(let i=0;i<k;i++)for(let j=i+1;j<k;j++)for(let z=j+1;z<k;z++)if((E(v[i],v[j])&&E(v[j],v[z])&&E(v[z],v[i]))||(E(v[j],v[i])&&E(v[z],v[j])&&E(v[i],v[z])))return false;return true}
  let stats={orientationCases:0,positive:0,negative:0,randomStarts:0,canonicalStarts:0,literalMoves:0,greedyBlocks:0,evacuations:0,maxBlockers:0,trapStates:0,trapMoves:0,cyclicMasks:0};
  function solve(q,ch,p,k,s0){
    let s=s0.slice();assert(valid(q,ch,s,k),{bad:"initial literal",s,k});
    function move(i,u,j,v){assert((s[i]>>u&1)&&!(s[j]>>v&1)&&(i===j?arc(ch[i],u,v):arc(q,i,j)),{bad:"arc",i,u,j,v,s});s[i]^=1<<u;s[j]|=1<<v;assert(valid(q,ch,s,k),{bad:"literal move",i,u,j,v,s});stats.literalMoves++}
    function prepare(i){let j=pc(s[i]);if(!p[i].next[j].has(s[i]))return -1;while(p[i].next[j].get(s[i])!==s[i]){let t=p[i].next[j].get(s[i]);move(i,bits(s[i]&~t)[0],i,bits(t&~s[i])[0])}return p[i].extension[j].get(s[i])}
    let sup=s.reduce((m,x,i)=>x?m|(1<<i):m,0);
    let L=bits(sup).sort((a,b)=>pc(q[b]&sup)-pc(q[a]&sup)),B=[];
    while(L.length>1){let i=L.at(-1),j=L[0],v=prepare(i);if(v<0){B.unshift(L.pop());stats.greedyBlocks++;continue}move(j,bits(s[j])[0],i,v);if(!s[j])L.shift()}
    let x=L[0];stats.maxBlockers=Math.max(stats.maxBlockers,B.length);
    while(B.length){let bm=B.reduce((m,i)=>m|(1<<i),0);assert((q[x]&bm)===bm,{bad:"upstream invariant",q,B,x});let pp=path(q,bm,x);assert(pp&&pp.length>=2,{bad:"no evacuation",q,B,x,s});
      function drain(i,j){while(s[i]){let v=bits(p[j].anchor&~s[j])[0];assert(v!==undefined,{bad:"anchor full",i,j,s});move(i,bits(s[i])[0],j,v)}}
      for(let j of pp.slice(1)){assert(!s[j],{bad:"path occupied",j,s});drain(x,j);x=j}
      let before=B.filter(i=>arc(q,i,x));assert(before.length,{bad:"no eliminated blocker",B,x});for(let i of before)drain(i,x);B=B.filter(i=>!before.includes(i));stats.evacuations++
    }
    assert(pc(s[x])===k&&s.filter(Boolean).length===1,{bad:"not pure",s,k})
  }
  function checkTrap(q,ch,p,k,t){let B=bits(t.B),x=bits(t.fail)[0],R=reach(q,t.A,1<<x),fixed=Array(q.length).fill(0);for(let i of B)fixed[i]=p[i].badSets[p[i].e][0];let rem=k-B.reduce((s,i)=>s+p[i].e,0);assert(rem>0,{bad:"trap leftover",t,k});let tests=[];
    for(let i of bits(R))for(let a of p[i].L[rem].slice(0,12)){let s=fixed.slice();s[i]=a;tests.push(s)}
    function inTrap(s){for(let i of B){if(pc(s[i])!==p[i].e||p[i].next[p[i].e].has(s[i]))return false}for(let i=0;i<s.length;i++)if(s[i]&&!(t.B>>i&1)&&!(R>>i&1))return false;return true}
    for(let s of tests){assert(valid(q,ch,s,k)&&inTrap(s),{bad:"trap initial",s,t});stats.trapStates++;for(let i=0;i<q.length;i++)for(let u of bits(s[i]))for(let j=0;j<q.length;j++)for(let v=0;v<ch[j].length;v++)if(!(s[j]>>v&1)&&(i===j?arc(ch[i],u,v):arc(q,i,j))){let z=s.slice();z[i]^=1<<u;z[j]|=1<<v;if(valid(q,ch,z,k)){stats.trapMoves++;assert(inTrap(z),{bad:"trap escaped",s,z,t,k})}}}
  }
  function test(q,ch,k){for(let orient=0;orient<2;orient++){let qq=orient?rev(q):q,cc=orient?ch.map(rev):ch,p=cc.map(a=>profile(a,k)),e=p.map(x=>x.e),tt=traps(qq,e,k);stats.orientationCases++;if(tt.length){stats.negative++;checkTrap(qq,cc,p,k,tt[0]);continue}stats.positive++;
      let support=[];for(let m=1;m<1<<qq.length;m++)if(pc(m)<=k&&ac(qq,m))support.push(m);
      for(let z=0;z<12;z++){let I=bits(pick(support)),counts=I.map(()=>1);for(let t=I.length;t<k;t++)counts[rnd()%I.length]++;let s=Array(qq.length).fill(0);for(let j=0;j<I.length;j++)s[I[j]]=pick(p[I[j]].L[counts[j]]);solve(qq,cc,p,k,s);stats.randomStarts++}
      // Exercise genuine multi-block evacuation, rather than only random mostly anchored starts.
      for(let B=1;B<1<<qq.length;B++){if(!ac(qq,B))continue;let J=bits(B),rem=k-J.reduce((s,i)=>s+e[i],0);if(rem<=0)continue;let {U}=compatible(qq,B);if(!U)continue;let x=bits(U)[0],s=Array(qq.length).fill(0);for(let i of J)s[i]=p[i].badSets[e[i]][0];s[x]=p[x].L[rem][0];solve(qq,cc,p,k,s);stats.canonicalStarts++}
    }}
  for(let r=1;r<=7;r++){let q=cyc(r),n=q.length,e=q.map(()=>1),T=traps(q,e,n+1).map(x=>x.B).sort((a,b)=>a-b),target=q.map((_,i)=>Array.from({length:r},(_,j)=>1<<((i+j)%n)).reduce((a,b)=>a|b,0)).sort((a,b)=>a-b);assert(JSON.stringify(T)===JSON.stringify(target),{bad:"cyclic trap list",r,T,target});stats.cyclicMasks+=n}
  for(let r=1;r<=4;r++){let q=cyc(r);for(let k of [4,6,7,9,10]){let typ=[tr(k),bad(k,3),rev(bad(k,3)),bad(k,Math.min(4,k-1))];for(let z=0;z<3;z++)test(q,q.map(()=>pick(typ)),k);if(k<=9)test(q,q.map(()=>bad(k,3)),k)}}
  for(let z=0;z<45;z++){let n=3+rnd()%5,k=4+rnd()%7,q=randT(n);if(!strong(q))continue;let typ=[tr(k),bad(k,3),rev(bad(k,3)),bad(k,Math.min(k-1,4))];test(q,q.map(()=>pick(typ)),k)}
  let Q=[14,28,104,112,37,67,19],all=(1<<Q.length)-1;
  for(let m=0;m<=all;m++)if(pc(m)<=2)assert(strong(Q,all^m),{bad:"3-strong witness",m});
  let T=traps(Q,Q.map(()=>1),3);assert(T.some(x=>x.B===3&&(x.fail&(1<<5))),{bad:"pair trap witness",T});
  test(Q,Q.map((_,i)=>i<2?bad(7,3):tr(7)),7);
  return stats;
}
console.log(JSON.stringify(main(),null,2));
