function run() {
  const assert=(x,m)=>{if(!x)throw Error(m)};
  const pc=x=>{let s=0;while(x){x&=x-1;s++}return s};
  const bits=x=>{const a=[];while(x){const b=x&-x;a.push(31-Math.clz32(b));x^=b}return a};
  const rev=m=>m.map((x,i)=>((1<<m.length)-1)^x^(1<<i));
  const tr=n=>Array.from({length:n},(_,i)=>((1<<n)-1)^((1<<(i+1))-1));
  const cyc=r=>Array.from({length:2*r+1},(_,i)=>Array.from({length:r},(_,j)=>1<<((i+j+1)%(2*r+1))).reduce((a,b)=>a|b,0));
  const ac=(m,s)=>{let d=0;for(const i of bits(s)){const b=1<<pc(m[i]&s);if(d&b)return false;d|=b}return true};
  function tournament(n,b) {const m=Array(n).fill(0);let t=0;for(let i=0;i<n;i++)for(let j=i+1;j<n;j++,t++)if(b&(1<<t))m[i]|=1<<j;else m[j]|=1<<i;return m}
  let seed=180314;const rng=()=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return seed>>>0};
  function randomT(n){const m=Array(n).fill(0);for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(rng()&1)m[i]|=1<<j;else m[j]|=1<<i;return m}
  function sub(q,ch){const st=[0];for(const m of ch)st.push(st.at(-1)+m.length);return ch.flatMap((m,i)=>m.map(x=>{let y=x<<st[i];for(const j of bits(q[i]))y|=((1<<ch[j].length)-1)<<st[j];return y}))}
  const badchild=k=>sub(cyc(1),[tr(1),tr(2),tr(k-2)]);
  function byrank(m,triangle=false){let bad=[];if(triangle)for(let i=0;i<m.length;i++)for(let j=i+1;j<m.length;j++)for(let k=j+1;k<m.length;k++){if(((m[i]>>j&1)&&(m[j]>>k&1)&&(m[k]>>i&1))||((m[i]>>k&1)&&(m[k]>>j&1)&&(m[j]>>i&1)))bad.push((1<<i)|(1<<j)|(1<<k))}const by=Array.from({length:m.length+1},()=>[]);for(let s=0;s<(1<<m.length);s++)if(triangle?!bad.some(t=>(t&s)===t):ac(m,s))by[pc(s)].push(s);while(!by.at(-1).length)by.pop();return by}
  function sadj(m,S){const a=new Map(S.map(s=>[s,[]]));for(const s of S)for(const i of bits(s))for(const j of bits(m[i]&~s)){const t=s^(1<<i)^(1<<j);if(a.has(t))a.get(s).push(t)}return a}
  function reverse(a){const b=new Map([...a.keys()].map(x=>[x,[]]));for(const [x,ls] of a)for(const y of ls)b.get(y).push(x);return b}
  function reach(a,seeds){const S=new Set(seeds),st=[...S];while(st.length)for(const y of a.get(st.pop()))if(!S.has(y)){S.add(y);st.push(y)}return S}
  function strong(a){if(!a.size)return false;const x=a.keys().next().value;return reach(a,[x]).size===a.size&&reach(reverse(a),[x]).size===a.size}
  function scc(a){let seen=new Set(),ord=[];function dfs(x){seen.add(x);for(const y of a.get(x))if(!seen.has(y))dfs(y);ord.push(x)}for(const x of a.keys())if(!seen.has(x))dfs(x);const b=reverse(a);seen=new Set();let out=[];for(const x of ord.reverse())if(!seen.has(x)){const C=new Set([x]),st=[x];seen.add(x);while(st.length)for(const y of b.get(st.pop()))if(!seen.has(y)){seen.add(y);C.add(y);st.push(y)}out.push(C)}return out}
  const ind=(a,V)=>new Map([...V].map(x=>[x,a.get(x).filter(y=>V.has(y))]));
  function count(q,caps,k){const v=[];function gen(i,left,c,s){if(i===q.length){if(left===0&&ac(q,s))v.push(c);return}for(let a=0;a<=Math.min(left,caps[i]);a++)gen(i+1,left-a,[...c,a],s|(a?1<<i:0))}gen(0,k,[],0);const idx=new Map(v.map((x,i)=>[x.join(","),i])),a=new Map(v.map((_,i)=>[i,[]]));for(let z=0;z<v.length;z++)for(let i=0;i<q.length;i++)if(v[z][i])for(const j of bits(q[i])){const w=[...v[z]];w[i]--;w[j]++;const y=idx.get(w.join(","));if(y!==undefined)a.get(z).push(y)}return {v,a}}
  function local(m){const by=byrank(m),ad=by.map(S=>sadj(m,S)),ex=by.map((S,r)=>new Map(S.map(s=>[s,(by[r+1]||[]).filter(t=>(s&t)===s)])));return {by,ad,ex,base:1<<m.length}}
  function fiber(v,G,i,L){const {by,ad,ex,base}=L,F=new Map();for(const c of G.keys())for(const s of by[v[c][i]])F.set(c*base+s,[]);for(const [z,E] of F){const c=Math.floor(z/base),s=z%base,r=v[c][i];for(const t of ad[r].get(s))E.push(c*base+t);for(const d of G.get(c)){const dr=v[d][i]-r;if(dr===0)E.push(d*base+s);else if(dr===1)for(const t of ex[r].get(s))E.push(d*base+t);else if(dr===-1)for(const t of by[r-1]){if((s&t)===t)E.push(d*base+t)}else throw Error("nonunit")}}return F}
  function anchors(v,G,i,L){const u=Math.max(...[...G.keys()].map(c=>v[c][i])),F=fiber(v,G,i,L),A=[...F.keys()].filter(z=>L.by[u].some(t=>(t&(z%L.base))===z%L.base));const R=reach(F,[A[0]]),R2=reach(reverse(F),[A[0]]);return A.every(z=>R.has(z)&&R2.has(z))}
  function blocked(v,H,C,i,b,L){const P=[...C].filter(c=>H.get(c).some(d=>!C.has(d)&&v[d][i]===b+1));assert(P.length&&Math.max(...[...C].map(c=>v[c][i]))===b,"port max");const F=fiber(v,ind(H,C),i,L),seeds=P.flatMap(c=>L.by[b].filter(s=>L.ex[b].get(s).length).map(s=>c*L.base+s)),R=reach(reverse(F),seeds);return L.by[b].some(s=>!R.has(P[0]*L.base+s))}
  const stats={pairLevels:0,pairStates:0,literalLevels:0,literalStrong:0,literalStates:0,lowAnchors:0,highFibers:0,profiles:0,sinkProfiles:0,lowPorts:0,highPorts:0,obstructions:0,obstructionSizes:{}};
  function checkPairs(m){const L=local(m);for(let u=3;u<L.by.length;u++){const G=new Map([...L.ad[2]].map(([s,ls])=>[s,[...ls]]));for(const W of L.by[u]){const P=L.by[2].filter(s=>(s&W)===s);for(const s of P)G.get(s).push(...P)}assert(strong(G),"floor-two exchange graph failure");stats.pairLevels++;stats.pairStates+=G.size}}
  for(let n=3;n<=5;n++)for(let x=0;x<(1<<(n*(n-1)/2));x++)checkPairs(tournament(n,x));
  for(let n=6;n<=10;n++)for(let t=0;t<100;t++)checkPairs(randomT(n));
  function pred(q,ch,k,check=true){let L=ch.map(local),caps=L.map(x=>x.by.length-1);const {v,a}=count(q,caps,k);let H=a;if(!H.size)return null;if(!strong(H))return false;
    for(let i=0;i<q.length;i++){const l=Math.min(...v.map(c=>c[i]));if(l>=3){stats.highFibers++;if(!strong(fiber(v,H,i,L[i])))return false}else if(check){stats.lowAnchors++;assert(anchors(v,H,i,L[i]),"low-floor anchor failure")}}
    for(let direction=0;direction<2;direction++){
      const B=[],bs=[];let fail=false;
      function profile(){const V=new Set([...H.keys()].filter(c=>B.every((i,j)=>v[c][i]<=bs[j])));if(!V.size||V.size===H.size)return;const G=ind(H,V);stats.profiles++;for(const C of scc(G)){if([...C].some(c=>G.get(c).some(d=>!C.has(d))))continue;stats.sinkProfiles++;const ports=B.map((i,j)=>[i,bs[j]]).filter(([i,b])=>[...C].some(c=>H.get(c).some(d=>!C.has(d)&&v[d][i]===b+1)));assert(ports.length,"proper sink without port");let all=true;for(const [i,b] of ports){const l=Math.min(...[...C].map(c=>v[c][i]));if(l<=2){stats.lowPorts++;if(check)assert(!blocked(v,H,C,i,b,L[i]),"low-floor blocked port");all=false}else{stats.highPorts++;if(!blocked(v,H,C,i,b,L[i]))all=false}}if(all){stats.obstructions++;stats.obstructionSizes[ports.length]=(stats.obstructionSizes[ports.length]||0)+1;fail=true;return}}}
      function gen(i){if(fail)return;if(B.length)profile();if(fail||B.length>=Math.floor((k-1)/3))return;for(let j=i;j<q.length;j++)for(let b=3;b<Math.min(k,caps[j]);b++){B.push(j);bs.push(b);gen(j+1);B.pop();bs.pop();if(fail)return}}
      if(k>=4)gen(0);if(fail)return false;H=reverse(H);L=L.map(x=>({...x,ad:x.ad.map(reverse)}))
    }return true
  }
  function literal(q,ch,limit=8){const T=sub(q,ch),by=byrank(T,true);for(let k=1;k<=Math.min(limit,by.length-1);k++){const p=pred(q,ch,k),e=strong(sadj(T,by[k]));assert(p===e,"literal mismatch "+JSON.stringify({q,ch,k,p,e}));stats.literalLevels++;stats.literalStrong+=+e;stats.literalStates+=by[k].length}}
  for(let t=0;t<400;t++){const n=2+rng()%4,q=randomT(n),ns=Array.from({length:n},()=>1+rng()%5);if(ns.reduce((a,b)=>a+b)>15)continue;literal(q,ns.map(randomT))}
  const bad5=[24,1,3,6,14];
  for(let t=0;t<100;t++){const q=t%2?cyc(1):cyc(2),ch=q.map(()=>{const z=rng()%5;return z===0?bad5:z===1?rev(bad5):tr(1+rng()%4)});if(ch.reduce((a,m)=>a+m.length,0)<=15)literal(q,ch)}
  literal(cyc(1),[tr(3),tr(3),bad5]);literal(cyc(1),[tr(4),badchild(4),tr(4)]);
  const qnf=[20,13,8,17,6],chnf=[4,1,1,2,2].map(tr);literal(qnf,chnf);
  const N=count(qnf,[4,1,1,2,2],6),G=ind(N.a,new Set([...N.a.keys()].filter(c=>N.v[c][0]<=3)));
  assert(strong(N.a)&&Math.min(...N.v.map(c=>c[0]))===2&&Math.max(...N.v.map(c=>c[0]))===4,"nonflat control");
  assert(!scc(G).some(C=>new Set([...C].map(c=>N.v[c][0])).size===2),"unexpected flat excursion");
  assert(pred(cyc(2),Array.from({length:5},(_,i)=>[0,1].includes(i)?badchild(7):tr(7)),7,false)===false,"adjacent two-blocker");
  assert(pred(cyc(2),Array.from({length:5},(_,i)=>[0,2].includes(i)?badchild(7):tr(7)),7,false)===true,"nonadjacent two-blocker");
  return stats
}
console.log(JSON.stringify(run()));
