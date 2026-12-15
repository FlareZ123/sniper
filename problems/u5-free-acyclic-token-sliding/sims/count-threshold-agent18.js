// Agent18: independent literal-vs-local/count regression. No external dependencies.
function main(){
  const assert=(cond,msg)=>{if(!cond)throw Error(JSON.stringify(msg));};
  function pop(x){let c=0;while(x){x&=x-1;c++}return c}
  function tournament(n,b){let a=Array(n).fill(0),p=0;for(let i=0;i<n;i++)for(let j=i+1;j<n;j++,p++){if((b>>>p)&1)a[i]|=1<<j;else a[j]|=1<<i}return a}
  function reverse(a){return a.map((v,i)=>((1<<a.length)-1)^(1<<i)^v)}
  function acyclic(a,s){for(let i=0;i<a.length;i++)if(s&(1<<i)){for(let j=i+1;j<a.length;j++)if(s&(1<<j)){for(let h=j+1;h<a.length;h++)if(s&(1<<h)){if(((a[i]>>j&1)&&(a[j]>>h&1)&&(a[h]>>i&1))||((a[j]>>i&1)&&(a[h]>>j&1)&&(a[i]>>h&1)))return false}}}return true}
  function sets(a,k){const ret=[];function dfs(i,j,s){if(!j){if(acyclic(a,s))ret.push(s);return}for(let p=i;p<=a.length-j;p++)dfs(p+1,j-1,s|(1<<p))}dfs(0,k,0);return ret}
  function cap(a){for(let k=a.length;k>=0;k--)if(sets(a,k).length)return k;throw Error("empty cap")}
  function subst(q,children){let off=[0];for(let a of children)off.push(off.at(-1)+a.length);let out=Array(off.at(-1)).fill(0);for(let i=0;i<q.length;i++)for(let v=0;v<children[i].length;v++){let x=children[i][v]<<off[i];for(let j=0;j<q.length;j++)if(q[i]>>j&1)x|=((1<<children[j].length)-1)<<off[j];out[off[i]+v]=x}return out}
  function adj(a,states){let S=new Set(states),g=new Map(states.map(s=>[s,[]]));for(let s of states)for(let i=0;i<a.length;i++)if(s&(1<<i)){let v=a[i]&~s;while(v){let w=v&-v;v^=w;let t=s^(1<<i)^w;if(S.has(t))g.get(s).push(t)}}return g}
  function reverseG(g){let h=new Map([...g.keys()].map(x=>[x,[]]));for(let [s,ts] of g)for(let t of ts)h.get(t).push(s);return h}
  function reach(g,seeds){let seen=new Set(seeds),todo=[...seen];while(todo.length)for(let t of g.get(todo.pop()))if(!seen.has(t)){seen.add(t);todo.push(t)}return seen}
  function strong(g){if(!g.size)return false;let s=g.keys().next().value;return reach(g,[s]).size===g.size&&reach(reverseG(g),[s]).size===g.size}
  function countG(q,cs,k){let nodes=[],v=Array(q.length).fill(0);function dfs(i,left,s){if(i===q.length){if(!left&&acyclic(q,s))nodes.push(v.slice());return}for(let a=0;a<=Math.min(cs[i],left);a++){v[i]=a;dfs(i+1,left-a,a?s|(1<<i):s)}}dfs(0,k,0);const key=a=>a.join(",");let g=new Map(nodes.map(a=>[key(a),[]]));for(let a of nodes)for(let i=0;i<q.length;i++)if(a[i])for(let j=0;j<q.length;j++)if(q[i]>>j&1){let b=a.slice();b[i]--;b[j]++;if(g.has(key(b)))g.get(key(a)).push(key(b))}return g}
  function grows(a,k){for(let j=2;j<k;j++){let A=sets(a,j),B=sets(a,j+1);let ex=A.filter(s=>B.some(t=>(s&t)===s));let g=adj(a,A);if(reach(g,ex).size!==g.size||reach(reverseG(g),ex).size!==g.size)return false}return true}
  function hybrid(a,k){let states=sets(a,k-1).concat(sets(a,k)),g=adj(a,states);for(let s of states)for(let t of states)if(pop(s^t)===1)g.get(s).push(t);return strong(g)}
  function pred(ch,k,cs){let big=cs.map((x,i)=>x>=k?i:-1).filter(i=>i>=0);if(big.length===3)return ch.every(a=>grows(a,k));if(big.length===1&&cs.every((c,i)=>i===big[0]||c===1))return hybrid(ch[big[0]],k);if(big.length)return false;let pairs=[];for(let i=0;i<3;i++)for(let j=i+1;j<3;j++)if(cs[i]+cs[j]>=k)pairs.push([i,j]);if(pairs.length!==1)return false;let [i,j]=pairs[0];return cs[i]+cs[j]===k&&strong(adj(ch[i],sets(ch[i],cs[i])))&&strong(adj(ch[j],sets(ch[j],cs[j])))}
  function perms(a){if(!a.length)return [[]];return a.flatMap((x,i)=>perms(a.filter((_,j)=>i!==j)).map(p=>[x,...p]))}
  function canon(a){return perms(a.map((_,i)=>i)).map(p=>p.map(i=>p.reduce((x,j,t)=>x|((a[i]>>j&1)<<t),0)).join(",")).sort()[0]}
  let reps=new Map;for(let n=1;n<=4;n++)for(let b=0;b<1<<(n*(n-1)/2);b++){let a=tournament(n,b);reps.set(canon(a),a)}reps=[...reps.values()];
  let local={tournaments:0,pairs:0,triples:0};for(let n=3;n<=5;n++)for(let b=0;b<1<<(n*(n-1)/2);b++){let a=tournament(n,b),T=sets(a,3);if(!T.length)continue;let P=sets(a,2),ext=P.filter(s=>T.some(t=>(s&t)===s)),g=adj(a,P);assert(reach(g,ext).size===P.length&&reach(reverseG(g),ext).size===P.length,{bad:"pair growth",a});let h=new Map(T.map(s=>[s,T.filter(t=>pop(s^t)===2)]));assert(strong(h),{bad:"triple exchanges",a});local.tournaments++;local.pairs+=P.length;local.triples+=T.length}
  let triangle={levels:0,states:0,strong:0};let cyc=[2,4,1];
  function checkTriangle(ch){let cs=ch.map(cap),a=subst(cyc,ch);for(let k=3;k<=cs.slice().sort((x,y)=>y-x).slice(0,2).reduce((x,y)=>x+y,0);k++){let S=sets(a,k),s=strong(adj(a,S)),p=pred(ch,k,cs);assert(s===p,{bad:"C3 classification",ch,cs,k,s,p});triangle.levels++;triangle.states+=S.length;triangle.strong+=+s}}
  for(let a of reps)for(let b of reps)for(let c of reps)checkTriangle([a,b,c]);
  let universal={instances:0,levels:0,states:0,strong:0};function check(q,ch){let cs=ch.map(cap),a=subst(q,ch);universal.instances++;for(let k=1;k<=3;k++){let S=sets(a,k),s=strong(adj(a,S)),p=strong(countG(q,cs,k));assert(s===p,{bad:"universal count-only",q,ch,k,s,p});universal.levels++;universal.states+=S.length;universal.strong+=+s}}
  for(let a of reps)for(let b of reps){check([2,0],[a,b]);for(let c of reps){check(cyc,[a,b,c]);check([6,4,0],[a,b,c])}}
  let seed=1806499;const rnd=()=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed};const between=(a,b)=>a+rnd()%(b-a+1);
  for(let z=0;z<1500;z++){let n=between(2,7),q=tournament(n,rnd()),ch=Array.from({length:n},()=>tournament(between(1,5),rnd()));if(ch.reduce((s,a)=>s+a.length,0)<=21)check(q,ch)}
  // Exact earlier anchorless witness, with the local rank-3 obstruction visible at k=4
  let W=[24,1,3,6,14],t=[6,4,0];checkTriangle([t,t,W]);let parent=subst(cyc,[t,t,W]),S=sets(parent,3),G=adj(parent,S);assert(S.length===116&&[...G.values()].reduce((s,a)=>s+a.length,0)===988&&strong(G),{bad:"116-state witness"});
  // Parametric negative witness through k=10; check every slide from one literal state, not the full parent graph.
  let sharp=[];for(let k=4;k<=10;k++){let T=n=>Array.from({length:n},(_,i)=>((1<<n)-1)^((1<<(i+1))-1));let A=T(k),B=subst(cyc,[[0],T(2),T(k-2)]),C=T(k);assert(cap(A)===k&&cap(B)===k&&cap(C)===k,{bad:"capacity",k});let a=subst(cyc,[A,B,C]);let s=((1<<k)-1)^7;s|=7<<k;assert(acyclic(a,s)&&pop(s)===k,{bad:"deadlock state",k});let moves=0;for(let i=0;i<a.length;i++)if(s&(1<<i))for(let j=0;j<a.length;j++)if(!(s&(1<<j))&&(a[i]&(1<<j))&&acyclic(a,s^(1<<i)^(1<<j)))moves++;assert(!moves,{bad:"deadlock outgoing",k,moves});assert(strong(countG(cyc,[k,k,k],k)),{bad:"count graph",k});sharp.push(k)}
  return {local,triangle,universal,sharp,anchorless:{states:S.length,arcs:[...G.values()].reduce((s,a)=>s+a.length,0)}}
}
console.log(JSON.stringify(main(),null,2));
