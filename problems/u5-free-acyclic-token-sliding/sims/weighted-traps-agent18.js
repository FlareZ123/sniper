function run(){
  const A=(x,m)=>{if(!x)throw Error(m)};
  const pc=x=>{let n=0;while(x){x&=x-1;n++}return n};
  const bits=x=>{const a=[];while(x){const b=x&-x;a.push(31-Math.clz32(b));x^=b}return a};
  const arc=(q,i,j)=>!!(q[i]&(1<<j));
  const ac=(q,s)=>{let d=0;for(const i of bits(s)){const b=1<<pc(q[i]&s);if(d&b)return false;d|=b}return true};
  const rev=q=>q.map((x,i)=>((1<<q.length)-1)^x^(1<<i));
  const tr=n=>Array.from({length:n},(_,i)=>((1<<n)-1)^((1<<(i+1))-1));
  const cyc=r=>Array.from({length:2*r+1},(_,i)=>Array.from({length:r},(_,j)=>1<<((i+j+1)%(2*r+1))).reduce((a,b)=>a|b,0));
  let seed=181022;const rnd=()=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return seed>>>0};
  const weights=n=>Array.from({length:n},()=>1+rnd()%17);
  function randomT(n){const q=Array(n).fill(0);for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(rnd()&1)q[i]|=1<<j;else q[j]|=1<<i;return q}
  function sub(q,ch){const st=[0];for(const m of ch)st.push(st.at(-1)+m.length);return ch.flatMap((m,i)=>m.map(x=>{let y=x<<st[i];for(const j of bits(q[i]))y|=((1<<ch[j].length)-1)<<st[j];return y}))}
  const ind=(q,I)=>I.map(i=>I.reduce((s,j,k)=>s|(arc(q,i,j)?1<<k:0),0));
  const wt=(w,s)=>bits(s).reduce((a,i)=>a+w[i],0);
  function reach(q,s,allowed=(1<<q.length)-1){let seen=s,front=s;while(front){let n=0;for(const i of bits(front))n|=q[i];front=n&allowed&~seen;seen|=front}return seen}
  function components(q,mask=(1<<q.length)-1){const r=rev(q),C=[];while(mask){const x=mask&-mask,S=reach(q,x,mask)&reach(r,x,mask);C.push(S);mask^=S}return C}
  const strong=q=>q.length>0&&components(q).length===1;
  function triangles(q){let a=[];for(let i=0;i<q.length;i++)for(let j=i+1;j<q.length;j++)for(let k=j+1;k<q.length;k++)if((arc(q,i,j)&&arc(q,j,k)&&arc(q,k,i))||(arc(q,j,i)&&arc(q,k,j)&&arc(q,i,k)))a.push([i,j,k]);return a}
  function brute(q,w){const n=q.length,F=(1<<n)-1,tri=triangles(q).map(t=>t.reduce((s,i)=>s|1<<i,0)),ok=s=>!tri.some(t=>(t&s)===t);
    let m=Infinity,t=Infinity,nt=0,mt=0;for(let s=0;s<=F;s++)if(ok(s)){let comp=0,up=0;for(const x of bits(F^s))if(ok(s|1<<x)){comp|=1<<x;if((q[x]&s)===s)up|=1<<x}if(!comp){m=Math.min(m,wt(w,s));mt++}if(s&&up&&bits(up).some(x=>(reach(q,1<<x,comp)&(comp^up))===0)){t=Math.min(t,wt(w,s));nt++}}
    return {m,t,nt,mt}
  }
  function isTrap(q,s){if(!s||!ac(q,s))return false;let C=0,U=0;for(const x of bits(((1<<q.length)-1)^s))if(ac(q,s|1<<x)){C|=1<<x;if((q[x]&s)===s)U|=1<<x}return bits(U).some(x=>(reach(q,1<<x,C)&(C^U))===0)}
  function maximal(q,s){return ac(q,s)&&bits(((1<<q.length)-1)^s).every(x=>!ac(q,s|1<<x))}
  function maxDP(q,G,w,subset=(1<<q.length)-1){G=G.map(g=>g.filter(x=>subset&(1<<x)));const len=G.map(g=>g.length),memo=new Map();
    function gap(p,n){for(let j=0;j<3;j++)for(let i=p[j]+1;i<n[j];i++){const y=G[j][i];if([0,1,2].every(t=>t===j||p[t]<0||arc(q,G[t][p[t]],y))&&[0,1,2].every(t=>t===j||n[t]===len[t]||arc(q,y,G[t][n[t]])))return false}return true}
    function rec(p,n){const key=p.join(",")+":"+n.join(",");if(memo.has(key))return memo.get(key);let best=Infinity;if(gap(p,n)){if(n.every((x,j)=>x===len[j]))best=0;else for(let j=0;j<3;j++)if(n[j]<len[j]){const v=G[j][n[j]];if(![0,1,2].every(t=>t===j||p[t]<0||arc(q,G[t][p[t]],v)))continue;if(![0,1,2].every(t=>t===j||n[t]===len[t]||arc(q,v,G[t][n[t]])))continue;const pp=[...p];pp[j]=n[j];for(let z=n[j]+1;z<=len[j];z++){const nn=[...n];nn[j]=z;best=Math.min(best,w[v]+rec(pp,nn))}}}memo.set(key,best);return best}
    let best=Infinity;for(let i=0;i<=len[0];i++)for(let j=0;j<=len[1];j++)for(let k=0;k<=len[2];k++)best=Math.min(best,rec([-1,-1,-1],[i,j,k]));return best
  }
  function chains(q){const tri=triangles(q);for(const seed of tri){let c=Array(q.length).fill(-1);seed.forEach((v,i)=>c[v]=i);let progress=true,bad=false;while(progress&&!bad){progress=false;for(const T of tri){const C=T.map(v=>c[v]),known=C.filter(x=>x>=0);if(new Set(known).size!==known.length){bad=true;break}if(known.length===2){c[T[C.indexOf(-1)]]=3-known[0]-known[1];progress=true}}}if(!bad&&c.every(x=>x>=0)&&tri.every(T=>new Set(T.map(v=>c[v])).size===3))return [0,1,2].map(j=>c.map((x,i)=>x===j?i:-1).filter(x=>x>=0).sort((a,b)=>arc(q,a,b)?-1:1))}return null}
  function cyclicOrder(q){const n=q.length,r=(n-1)/2;if(n<3||n%2===0||q.some(x=>pc(x)!==r))return null;const out=bits(q[0]),inn=bits(((1<<n)-1)^q[0]^1),sort=I=>I.sort((a,b)=>arc(q,a,b)?-1:1),O=[0,...sort(out),...sort(inn)];return O.every((x,i)=>O.every((y,j)=>i===j||arc(q,x,y)===((j-i+n)%n<=r)))?O:null}
  const stats={arbitrarySubstitutions:0,classifiedLiteralTraps:0,weightedThreeChainCases:0,threeChainDPs:0,recursiveU5FreeCases:0,primeColorRecoveries:0,multiTerminalTraps:0,nonminimalMultiTerminal:0};
  function base(q,w){const n=q.length,F=(1<<n)-1;if(!n)return {m:0,t:Infinity,out:[]};if(ac(q,F)){const s=bits(F).find(i=>q[i]===0);return {m:w.reduce((a,b)=>a+b,0),t:n>1?w[s]:Infinity,out:q.map(x=>wt(w,x))}}
    const O=cyclicOrder(q);if(O){const r=(n-1)/2,out=q.map(x=>wt(w,x));return {m:Math.min(...O.map((x,i)=>Array.from({length:r+1},(_,j)=>w[O[(i+j)%n]]).reduce((a,b)=>a+b,0))),t:Math.min(...out),out}}
    const G=chains(q);A(G&&strong(q),"not a recognized strong U5-free prime quotient");stats.primeColorRecoveries++;const m=maxDP(q,G,w),out=q.map(x=>maxDP(q,G,w,x));stats.threeChainDPs+=q.length+1;return {m,t:Math.min(...out),out}
  }
  function split(q){const n=q.length,F=(1<<n)-1,C=components(q);if(C.length>1)return C.map(bits);const parent=Array.from({length:n},(_,i)=>i),find=i=>{while(parent[i]!==i)i=parent[i];return i};for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){let M=(1<<i)|(1<<j),change=true;while(change&&M!==F){change=false;for(const x of bits(F^M)){const a=q[x]&M;if(a&&a!==M){M|=1<<x;change=true}}}if(M!==F)parent[find(i)]=find(j)}const groups=new Map();for(let i=0;i<n;i++){const j=find(i);if(!groups.has(j))groups.set(j,[]);groups.get(j).push(i)}return [...groups.values()]}
  function recursive(q,w){if(q.length<=2)return base(q,w);const G=split(q);if(G.every(g=>g.length===1))return base(q,w);A(G.length>1,"bad module split");const Q=ind(q,G.map(g=>g[0])),r=G.map(g=>recursive(ind(q,g),g.map(i=>w[i]))),m=r.map(x=>x.m),b=base(Q,m);return {m:b.m,t:Math.min(b.t,...r.map((x,i)=>x.t+b.out[i]))}}
  function chainT(s){const G=[],q=Array(s.reduce((a,b)=>a+b,0)).fill(0);let j=0;for(const n of s)G.push(Array.from({length:n},()=>j++));for(const g of G)for(let i=0;i<g.length;i++)for(let j=i+1;j<g.length;j++)q[g[i]]|=1<<g[j];for(let a=0;a<3;a++)for(let b=a+1;b<3;b++){const X=G[a],Y=G[b],L=[];let i=0,j=0;while(i<X.length||j<Y.length){if(i===X.length)L.push(Y[j++]);else if(j===Y.length)L.push(X[i++]);else if(rnd()&1)L.push(X[i++]);else L.push(Y[j++])}for(let i=0;i<L.length;i++)for(let j=i+1;j<L.length;j++)if(X.includes(L[i])!==X.includes(L[j]))q[L[i]]|=1<<L[j]}return {q,G}}
  function testChain(q,G,w){const b=brute(q,w);A(maxDP(q,G,w)===b.m,"maximal DP mismatch");stats.threeChainDPs++;if(strong(q)){const out=q.map(x=>maxDP(q,G,w,x));stats.threeChainDPs+=q.length;A(Math.min(...out)===b.t,"weighted trap DP mismatch");const H=chains(q);A(H&&triangles(q).every(T=>T.every(x=>H.some(g=>g.includes(x)))),"color recovery failed");stats.primeColorRecoveries++;let masks=[];for(let s=1;s<(1<<q.length);s++)if(isTrap(q,s))masks.push(s);for(const s of masks){let C=0,U=0;for(const x of bits(((1<<q.length)-1)^s))if(ac(q,s|1<<x)){C|=1<<x;if((q[x]&s)===s)U|=1<<x}const term=components(q,C).find(S=>bits(S).every(x=>(q[x]&C&~S)===0));if(pc(term)>1){stats.multiTerminalTraps++;A(C===U,"multi-terminal compatible nonupstream");A(masks.some(t=>t!==s&&(t&s)===t),"multi-terminal minimal trap");stats.nonminimalMultiTerminal++}}}stats.weightedThreeChainCases++}
  for(let n=3;n<=11;n++)for(let t=0;t<100;t++){const s=[1,1,1];for(let i=3;i<n;i++)s[rnd()%3]++;const {q,G}=chainT(s);testChain(q,G,weights(n))}
  const qspecial=[50,32,43,3,46,8];testChain(qspecial,[[0,1],[2,3],[4,5]],weights(6));
  for(let t=0;t<300;t++){const n=2+rnd()%4,q=randomT(n),ns=Array.from({length:n},()=>1+rnd()%4);if(ns.reduce((a,b)=>a+b,0)>12)continue;const ch=ns.map(randomT),ws=ns.map(weights),T=sub(q,ch),W=ws.flat(),R=ch.map((x,i)=>brute(x,ws[i])),m=R.map(x=>x.m),b=brute(q,m);let pred=b.t;for(let i=0;i<n;i++){const I=bits(q[i]);pred=Math.min(pred,R[i].t+brute(ind(q,I),I.map(j=>m[j])).m)}const lit=brute(T,W);A(b.m===lit.m&&pred===lit.t,"arbitrary substitution recurrence mismatch");stats.arbitrarySubstitutions++;
    const st=[0];for(const z of ns)st.push(st.at(-1)+z);for(let S=1;S<(1<<T.length);S++)if(ac(T,S)){const X=ns.map((z,i)=>(S>>st[i])&((1<<z)-1)),I=X.reduce((a,x,i)=>a|(x?1<<i:0),0),open=bits(I).filter(i=>!maximal(ch[i],X[i]));let t0;if(!open.length)t0=isTrap(q,I);else if(open.length===1){const f=open[0],J=I^(1<<f),N=bits(q[f]);t0=(q[f]&J)===J&&isTrap(ch[f],X[f])&&maximal(ind(q,N),N.reduce((a,j,k)=>a|((J>>j&1)<<k),0))}else t0=false;A(t0===isTrap(T,S),"literal trap category mismatch");if(t0)stats.classifiedLiteralTraps++}
  }
  function U(n){if(n<=2)return tr(n);let q;if(n%2&&rnd()%3===0)q=cyc((n-1)/2);else if(rnd()%3===0)q=tr(n);else{const s=[1,1,1];for(let i=3;i<n;i++)s[rnd()%3]++;q=chainT(s).q}return q}
  for(let t=0;t<500;t++){const n=2+rnd()%5,q=U(n),ns=Array.from({length:n},()=>1+rnd()%4);if(ns.reduce((a,b)=>a+b,0)>13)continue;const T=sub(q,ns.map(U)),W=weights(T.length),p=recursive(T,W),b=brute(T,W);A(p.m===b.m&&p.t===b.t,"U5-free recursive mismatch");stats.recursiveU5FreeCases++}
  return stats
}
console.log(JSON.stringify(run()));
