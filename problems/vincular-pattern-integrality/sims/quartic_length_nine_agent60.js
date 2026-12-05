// Agent60 length-nine quartic diagnostic; run with Node.js. All span arithmetic is doubled integer arithmetic.
function diagnostic() {
  const assert=(p,msg)=>{if(!p)throw Error(msg)};
  const edges=[[0,1],[1,2],[2,3],[3,4],[4,8],[8,0],[2,5],[5,6],[6,7],[7,0]];
  const states={"0,0":0,"0,1":1,"1,1":2,"1,2":3,"2,2":4,"1,3":5,"3,3":6,"0,3":7,"0,2":8};
  const paths=Array.from({length:9},(_,s)=>{const a=Array(9).fill(null);a[s]=[];const q=[s];for(let z=0;z<q.length;z++){const u=q[z];edges.forEach(([v,w],e)=>{if(v===u&&a[w]===null){a[w]=a[u].concat(e);q.push(w)}})}assert(a.every(x=>x!==null),"connected");return a});
  const viol=(i,j,b,c)=>Math.floor(i/2)===Math.floor(j/2)&&((i%2===1&&j%2===1)?b===c:b!==c);
  const K=(x,y)=>{let v=0;for(let i=0;i<4;i++)for(let j=0;j<4;j++)v+=+viol(i,j,x[i],y[j]);return v/2};
  const bits=Array.from({length:16},(_,m)=>Array.from({length:4},(_,i)=>(m>>i)&1));
  let bool=0;for(const x of bits)for(const y of bits){assert(Number.isInteger(K(x,y))&&K(x,y)>=1&&K(x,y)<=3,"boolean parity");bool++}
  function cats(w){const t=[w[0],w[1],w.at(-1)];return w.map((v,i)=>i===1||i===w.length-1||i===0?-1:t.filter(a=>a<v).length)}
  function pair(a,b){return a<0||b<0?0:states[[a,b].sort((a,b)=>a-b).join(",")]??0}
  function event(w,c,i){
    const a=c[i],b=c[i+1],d=c[i+2];
    let bit=0;if(a>=0&&a===b)bit=+(w[i]>w[i+1]);else if(b>=0&&b===d)bit=+(w[i+1]>w[i+2]);
    return [paths[pair(a,b)][pair(b,d)],bit];
  }
  function dot(l,r){let out=0;for(let i=0;i<4;i++)for(let j=0;j<4;j++)for(let b=0;b<2;b++)for(let c=0;c<2;c++)if(viol(i,j,b,c))out+=l[i][b]*r[j][c];return out}
  function arrays(){return Array.from({length:4},()=>[0,0])}
  function counts(w){let l=arrays(),r=arrays();if(w.length<3||!(w[0]<w[1]&&w[1]<w.at(-1)))return [l,r];const c=cats(w);
    for(let i=1;i+2<w.length;i++){const [es,b]=event(w,c,i);for(const e of es){if(e>=2&&e<6)l[e-2][b]++;if(e>=6)r[e-6][b]++}}
    for(const a of [l,r])assert(a.every(z=>z[0]+z[1]===a[0][0]+a[0][1]),"conservation");
    return [l,r]
  }
  const span=w=>dot(...counts(w));
  function period(a,H) {
    const v=Array(H).fill(0),sw=[];
    for(let k=0;k<H-1;k++)v.push(1,0);v.push(1);
    v.push(...Array(H).fill(1));sw.push([v.length-2,v.length-1]);
    for(let k=0;k<H-1;k++)v.push(a,1);v.push(a);
    sw.push([v.length-1,v.length]);v.push(...Array(H).fill(a));sw.push([v.length-2,v.length-1]);
    for(let k=0;k<H-1;k++)v.push(0,a);v.push(0);
    sw.push([v.length-1,v.length]);v.push(...Array(H).fill(0));
    return {v,sw}
  }
  function make(x,y,m,n,H){const v=Array(H).fill(0),swap=[];for(const [a,b,t] of [[2,x,m],[3,y,n]])for(let k=0;k<t;k++){const p=period(a,H);p.sw.forEach(([i,j],z)=>{if(b[z])swap.push([i+v.length,j+v.length])});v.push(...p.v)}v.push(...Array(H).fill(0));const scale=v.length+1,seen=[0,0,0,0];const w=v.map(c=>c*scale+(++seen[c]));for(const [i,j] of swap)[w[i],w[j]]=[w[j],w[i]];return [scale,2*scale,...w,3*scale]}
  let special=0;for(const x of bits)for(const y of bits)for(const [m,n] of [[0,0],[1,0],[0,1],[1,1],[2,1],[1,2],[2,2]]){const w=make(x,y,m,n,5);const [l,r]=counts(w);for(let i=0;i<4;i++){assert(l[i][x[i]]===m&&l[i][1-x[i]]===0,"left fixture");assert(r[i][y[i]]===n&&r[i][1-y[i]]===0,"right fixture")}assert(span(w)===2*m*n*K(x,y),"special span");special++}
  const configs=[];for(let q=3;q<=9;q++)for(let i=1;i+2<q;i++)for(let j=1;j+2<q;j++){
    const sel=new Set([0,1,q-1,i,i+1,i+2,j,j+1,j+2]);if(sel.size!==q)continue;
    configs.push({q,i,j,adj:[...new Set([0,i,i+1,j,j+1])]})
  }
  function literal(w){if(w.length<3)return 0;let total=0;for(const {q,i,j,adj} of configs){if(q>w.length)continue;
    const pos=[0,1];function loop(next){if(pos.length===q-1){pos.push(w.length-1);if(adj.every(k=>pos[k+1]===pos[k]+1)){
      const a=pos.map(k=>w[k]);if(a[0]<a[1]&&a[1]<a.at(-1)){const c=cats(a);const [es,b]=event(a,c,i),[fs,d]=event(a,c,j);for(const e of es)for(const f of fs)if(e>=2&&e<6&&f>=6&&viol(e-2,f-6,b,d))total++}
    }pos.pop();return}
    const need=q-1-pos.length;for(let k=next;k<=w.length-1-need;k++){pos.push(k);loop(k+1);pos.pop()}}
    loop(2)
  }return total}
  let seed=1059383;function rand(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
  let literalChecks=0,positive=0;for(let n=3;n<=15;n++)for(let z=0;z<40;z++){const w=Array.from({length:n},(_,i)=>i);for(let i=n-1;i>0;i--){const j=rand(i+1);[w[i],w[j]]=[w[j],w[i]]}if(z%2===0){const x=[w[0],w[1],w.at(-1)].sort((a,b)=>a-b);w[0]=x[0];w[1]=x[1];w[n-1]=x[2]}
    const a=span(w);assert(a%2===0,"arbitrary integrality");assert(a===literal(w),"literal slot equivalence");literalChecks++;if(a>0)positive++}
  function localType(p,x,start,k){const v=Array.from({length:k},(_,i)=>p.v[(start+i)%p.v.length]);const ranks=v.map((c,i)=>c*k+i);for(let b=0;b<4;b++)if(x[b]){
    const [a,d]=p.sw[b];for(let i=0;i+1<k;i++)if((start+i)%p.v.length===a&&(start+i+1)%p.v.length===d)[ranks[i],ranks[i+1]]=[ranks[i+1],ranks[i]]
  }return v.join("")+":"+ranks.map(r=>ranks.filter(s=>s<r).length).join(",")}
  let windowChecks=0;for(const a of [2,3]){const p=period(a,8);for(let k=1;k<=6;k++)for(let s=0;s<p.v.length;s++){const base=localType(p,bits[0],s,k);const changed=[0,1,2,3].filter(i=>localType(p,bits[1<<i],s,k)!==base);assert(changed.length<=1,"multiple bits in window");for(const b of bits){const want=changed.length?localType(p,bits[b[changed[0]]<<changed[0]],s,k):base;assert(localType(p,b,s,k)===want,"window decomposition");windowChecks++}}}
  return {booleanAssignments:bool,specialSpans:special,unionConfigurations:configs.length,maximumSlots:Math.max(...configs.map(c=>c.q)),literalChecks,positiveLiteral:positive,windowChecks};
}
console.log(JSON.stringify(diagnostic()));
