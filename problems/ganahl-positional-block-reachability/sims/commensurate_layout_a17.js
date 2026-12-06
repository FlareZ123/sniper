// Exact diagnostic, no external dependencies. Run node commensurate_layout_a17.js.
function main(){
  // Exact integer diagnostic for the quadratic common-layout construction.
  let seed=17061206; const rnd=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}, sum=a=>a.reduce((x,y)=>x+y,0), assert=(x,msg="assertion")=>{if(!x)throw Error(msg)};
  const ds=(n,C)=>{const a=[],c=BigInt(C);while(n){a.push(Number(n%c));n/=c}return a};
  const lanes=(n,C,k)=>{let a=Array.from({length:k},()=>[]);ds(n,C).forEach((d,i)=>{if(d)a[i%k].push(d)});return a};
  class Lit{
    constructor(n,C,k){this.n=n;this.C=C;this.k=k;this.p=[1n];this.M=this.cp(k);this.steps=0;this.H=ds(n,C).length;this.peak=this.H}
    cp(i){while(this.p.length<=i)this.p.push(this.p.at(-1)*BigInt(this.C));return this.p[i]}
    d(i){return Number(this.n/this.cp(i)%BigInt(this.C))}
    move(i,l,up){assert(i>=0&&l>0);const z=this.cp(i),d=this.n/z%this.cp(l);assert(up||d%this.M===0n);this.n+=((up?d*this.M:d/this.M)-d)*z;assert(this.n>0n);this.steps++;while(this.n>=this.cp(this.H))this.H++;while(this.H>1&&this.n<this.cp(this.H-1))this.H--;this.peak=Math.max(this.peak,this.H)}
    pre(i,up){this.move(i,Math.max(1,this.H-i),up)}
    down(i){const k=this.k,d=this.d(i+k),old=this.n;assert(!this.d(i)&&d);this.pre(i+k+1,true);if(k>1)this.move(i+1,k-1,true);this.move(i,2*k,false);this.pre(i+k+1,false);assert(this.n===old-BigInt(d)*(this.cp(i+k)-this.cp(i)))}
    relocate(i,j){const k=this.k,d=this.d(i);assert(d&&(i-j)%k===0);while(i<j){assert(!this.d(i+k));this.move(i,1,true);i+=k}while(i>j){assert(!this.d(i-k));this.down(i-k);i-=k}assert(this.d(j)===d)}
  }
  const group=(w,t)=>({w:[...w],t,f:0,I:0,home:0,size:0});
  function certificate(w,p,z,C,k){
    const G=z.map(row=>row.length?row.map(d=>group([d],d)):[group([],0)]);
    const find=(row,i,cut)=>{for(const g of row){if(cut?i<=g.w.length:i<g.w.length)return[g,i];i-=g.w.length}throw Error("cut")};
    for(const [r,i,a,b,j] of [...p].reverse()){
      const q=+(a+b>=C),d=(a+b)%C;
      if(q){const[g,l]=find(G[(r+1)%k],j,false);assert(g.w[l]===1);g.w.splice(l,1);g.I++}
      const[g,l]=find(G[r],i,!d);if(d)assert(g.w[l]===d);g.w.splice(l,+!!d,a,b);g.f+=q;
    }
    assert(JSON.stringify(G.map(row=>row.flatMap(g=>g.w)))===JSON.stringify(w));
    G.forEach((row,r)=>{row.forEach(g=>assert(sum(g.w)+g.I===C*g.f+g.t));assert(sum(row.map(g=>g.f))===sum(G[(r+1)%k].map(g=>g.I)))});
    return G
  }
  function matched(G){const k=G.length,E=[];G.forEach((row,r)=>{const a=row.flatMap((g,i)=>Array(g.f).fill(i)),b=G[(r+1)%k].flatMap((g,i)=>Array(g.I).fill(i));assert(a.length===b.length);a.forEach((i,j)=>E.push([r,i,(r+1)%k,b[j]]))});return E}
  function order(G,E){const key=(r,i)=>r+":"+i,adj=new Map(),deg=new Map();G.forEach((row,r)=>{for(let i=0;i<=row.length;i++){adj.set(key(r,i),new Set());deg.set(key(r,i),0)}});const add=(a,b)=>{if(!adj.get(a).has(b)){adj.get(a).add(b);deg.set(b,deg.get(b)+1)}};G.forEach((row,r)=>row.forEach((g,i)=>add(key(r,i),key(r,i+1))));E.forEach(([r,i,s,j])=>{add(key(r,i),key(s,j+1));add(key(s,j),key(r,i+1))});const q=[...deg.keys()].filter(a=>!deg.get(a));for(let i=0;i<q.length;i++)for(const b of adj.get(q[i])){deg.set(b,deg.get(b)-1);if(!deg.get(b))q.push(b)}return q.length===deg.size?q:null}
  function obstructed(G,E){const k=G.length,by=G.map((_,r)=>E.filter(e=>e[0]===r)),cuts=[];function go(r){if(r===k)return [true,false].some(high=>by.every((a,r)=>a.some(([,i,s,j])=>high?i>=cuts[r]&&j<cuts[s]:i<cuts[r]&&j>=cuts[s])));for(let i=0;i<=G[r].length;i++){cuts[r]=i;if(go(r+1))return true}return false}return go(0)}
  function execute(G,E,C){const k=G.length,o=order(G,E);if(!o)return null;const rank=new Map(o.map((x,i)=>[x,i])),homes=o.map(()=>[]),cols=o.map(()=>[]),key=(r,i)=>r+":"+i;G.forEach((row,r)=>row.forEach((g,i)=>homes[rank.get(key(r,i))].push([r,i])));E.forEach(([r,i,s,j],e)=>{const p=Math.max(rank.get(key(r,i)),rank.get(key(s,j)));assert(p<Math.min(rank.get(key(r,i+1)),rank.get(key(s,j+1))));cols[p].push(e)});let pos=0,n=0n;const col=[],c=BigInt(C);for(let p=0;p<o.length;p++){for(const[r,i]of homes[p]){const g=G[r][i];g.home=pos+r;g.size=g.w.length;g.w.forEach((d,j)=>n+=BigInt(d)*c**BigInt(g.home+j*k));pos+=k*(sum(g.w)+g.I+1)}for(const e of cols[p]){col[e]=pos+k+E[e][0];pos+=3*k}}const L=new Lit(n,C,k),mass=g=>sum(Array.from({length:g.size},(_,j)=>L.d(g.home+j*k))),merge=g=>{const i=g.home+(g.size-2)*k,a=L.d(i),b=L.d(i+k);assert(a&&b&&a+b<C);L.move(i,1,true);L.down(i);g.size--},rem=new Set(E.map((_,i)=>i));
    while(rem.size){const e=[...rem].find(e=>{const[r,i]=E[e];return mass(G[r][i])>=C});assert(e!==undefined,"deadlock");const[r,i,s,j]=E[e],g=G[r][i],h=G[s][j];assert(g.f&&h.I);let a,b,p;for(;;){assert(g.size>=2);p=g.home+(g.size-2)*k;a=L.d(p);b=L.d(p+k);if(a+b>=C)break;merge(g)}const x=col[e];L.relocate(p+k,x);L.relocate(p,x-k);assert(!L.d(x+1));L.move(x-k,1,true);g.size-=2;if(a+b>C){L.relocate(x,g.home+g.size*k);g.size++}L.relocate(x+1,h.home+h.size*k);h.size++;g.f--;h.I--;rem.delete(e);G.flat().forEach(g=>assert(mass(g)+g.I===C*g.f+g.t))}
    const out=G.map(row=>row.flatMap(g=>{while(g.size>1)merge(g);assert(g.size===+!!g.t);if(g.t)assert(L.d(g.home)===g.t);return g.t?[g.t]:[]}));assert(JSON.stringify(lanes(L.n,C,k))===JSON.stringify(out));assert(L.peak<=pos+2*k);return{out,steps:L.steps,peak:L.peak}
  }
  function path(w,C,k){let a=w.map(x=>[...x]),p=[];for(let t=rnd(2*sum(w.map(x=>x.length)))+1;t>0;t--){const choices=a.flatMap((row,r)=>row.slice(1).map((_,i)=>[r,i]));if(!choices.length)break;const[r,i]=choices[rnd(choices.length)],[x,y]=a[r].slice(i,i+2),d=(x+y)%C;a[r].splice(i,2,...(d?[d]:[]));let j=0;if(x+y>=C){const s=(r+1)%k;j=rnd(a[s].length+1);a[s].splice(j,0,1)}p.push([r,i,x,y,j])}return[p,a]}
  let down=0,cases=0,aligned=0,bad=0,zero=0,moves=0,peak=0,graphs=0,graphbad=0,internalcases=0;
  for(let C=2;C<=7;C++)for(let k=1;k<=6;k++)for(let t=0;t<50;t++){const i=rnd(12),a=Array.from({length:i+2*k+8},()=>rnd(C));a[i]=0;a[i+k]=rnd(C-1)+1;const n=a.reduce((n,d,j)=>n+BigInt(d)*BigInt(C)**BigInt(j),0n),L=new Lit(n,C,k);L.down(i);assert(L.steps<=4);down++}
  for(let C=2;C<=6;C++)for(let k=2;k<=5;k++)for(let t=0;t<100;t++){const w=Array.from({length:k},()=>Array.from({length:rnd(5)},()=>rnd(C-1)+1));if(!w.some(a=>a.length))continue;const[p,z]=path(w,C,k),G=certificate(w,p,z,C,k),E=matched(G),o=order(G,E);assert(!o===obstructed(G,E));if(G.some((_,r)=>!E.some(e=>e[0]===r))){assert(o);zero++}const res=execute(G,E,C);cases++;if(!res)bad++;else{aligned++;moves+=res.steps;peak=Math.max(peak,res.peak);assert(JSON.stringify(res.out)===JSON.stringify(z))}}
  {const G=Array.from({length:2},()=>[{...group([],1),I:1},{...group([2,2],1),f:1}]);assert(!order(G,matched(G))&&obstructed(G,matched(G)))}
  for(let k=2;k<=6;k++)for(let t=0;t<200;t++){const G=Array.from({length:k},()=>Array.from({length:rnd(4)+1},()=>group([],0)));G.forEach((row,r)=>{for(let j=rnd(6);j>0;j--){row[rnd(row.length)].f++;const b=G[(r+1)%k];b[rnd(b.length)].I++}});const E=matched(G),o=order(G,E);assert(!o===obstructed(G,E));graphs++;graphbad+=+!o;const adj=new Map(),key=(r,i)=>r+":"+i;E.forEach(([r,i,s,j])=>{const a=key(r,i),b=key(s,j);if(!adj.has(a))adj.set(a,new Set());adj.get(a).add(b)});const reaches=(a,b)=>{const q=[a],seen=new Set(q);for(let i=0;i<q.length;i++)for(const x of adj.get(q[i])||[])if(!seen.has(x)){seen.add(x);q.push(x)}return seen.has(b)};const inside=E.filter(([r,i,s,j])=>reaches(key(s,j),key(r,i)));assert(order(G,inside));internalcases+=+!!inside.length}
  return {down,cases,aligned,bad,zero,moves,peak,graphs,graphbad,internalcases}
}
console.log(main());
