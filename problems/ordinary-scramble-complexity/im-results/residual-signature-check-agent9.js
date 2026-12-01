// Exact finite regression for residual-signature cut lattices and bridge projection.
// Node.js, no dependencies.
function residualCheck(){
 const assert=(x,m)=>{if(!x)throw Error(m)};
 const pc=x=>{let n=0;while(x){x&=x-1;n++}return n};
 let seed=91012026;function rand(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
 const stats={graphs:0,terminalPartitions:0,signatureLattices:0,cuts:0,nonminimumLattices:0,pairChecks:0,freeClasses:0,bridgeScrambles:0,bridgeOrientationChecks:0};
 function reach(n,edges,allowed,skip=-1){
   if(!allowed)return 0;let seen=allowed&-allowed;
   for(;;){let s=seen;for(let i=0;i<edges.length;i++)if(i!==skip){const [u,v]=edges[i],a=1<<u,b=1<<v;if((allowed&a)&&(allowed&b)&&(seen&(a|b)))seen|=a|b}if(seen===s)return seen}
 }
 function capacity(edges,s){return edges.reduce((a,[u,v])=>a+Number(Boolean(s&(1<<u))!==Boolean(s&(1<<v))),0)}
 function paths(n,edges,A,B){
   const f=Array(edges.length).fill(0);
   function bfs(mode){
     const prev=Array(n).fill(null),q=[];
     for(let v=0;v<n;v++)if(A&(1<<v)){prev[v]=[-1,-1,0];q.push(v)}
     let dest=-1;
     for(let h=0;h<q.length&&dest<0;h++){
       const u=q[h];if(B&(1<<u)){dest=u;break}
       for(let e=0;e<edges.length;e++){const [x,y]=edges[e];let v,sign;if(x===u){v=y;sign=1}else if(y===u){v=x;sign=-1}else continue;
         if(prev[v]!==null)continue;
         if(mode==="augment"?sign*f[e]>=1:sign*f[e]!==1)continue;
         prev[v]=[u,e,sign];q.push(v)
       }
     }
     if(dest<0)return null;
     const rev=[];let v=dest;
     while(prev[v][0]>=0){const [u,e,sign]=prev[v];rev.push({u,v,e,sign});v=u}
     return rev.reverse()
   }
   let val=0;
   for(;;){const p=bfs("augment");if(!p)break;for(const e of p)f[e.e]+=e.sign;val++}
   const result=[];
   for(let i=0;i<val;i++){const p=bfs("decompose");assert(p,"flow decomposition");for(const e of p)f[e.e]-=e.sign;result.push(p)}
   return result
 }
 function process(n,edges,A,B,k){
   const all=(1<<n)-1;
   const shores=Array.from({length:1<<n},(_,s)=>s).filter(s=>(s&A)===A&&!(s&B));
   const lam=Math.min(...shores.map(s=>capacity(edges,s)));
   const P=paths(n,edges,A,B);assert(P.length===lam,"max flow/mincut");stats.terminalPartitions++;
   if(lam>=k)return;
   const used=new Map();for(let i=0;i<P.length;i++)for(const e of P[i]){assert(!used.has(e.e),"disjoint paths");used.set(e.e,{i,...e})}
   const groups=new Map();
   for(const s of shores){const c=capacity(edges,s);if(c>=k)continue;const R=[];let u=0,b=0;
     for(let e=0;e<edges.length;e++){const [x,y]=edges[e],sx=Boolean(s&(1<<x)),sy=Boolean(s&(1<<y));if(sx===sy)continue;
       if(!used.has(e)){u++;R.push([e,sx?1:-1,"u"])}
       else {const p=used.get(e);if(!(s&(1<<p.u))){b++;R.push([e,-p.sign,"b"])}}
     }
     assert(c===lam+u+2*b,"residual slack");
     const key=JSON.stringify(R);
     if(!groups.has(key))groups.set(key,{R,u,b,c,shores:[]});
     groups.get(key).shores.push(s);stats.cuts++
   }
   for(const g of groups.values()){
     stats.signatureLattices++;if(g.c>lam)stats.nonminimumLattices++;
     const rs=new Set(g.R.filter(x=>x[2]==="b").map(x=>x[0])),segments=[];
     for(const p of P){let seg=[p[0].u];for(const e of p){if(rs.has(e.e)){segments.push(seg);seg=[e.v]}else seg.push(e.v)}segments.push(seg)}
     assert(segments.length===lam+g.b,"segment count");
     const M=g.shores,mem=new Set(M),coord=new Map(),seen=new Set();
     for(const s of M){
       const x=segments.map(p=>{let j=0;while(j<p.length&&(s&(1<<p[j])))j++;assert(j>0&&j<p.length&&p.slice(j).every(v=>!(s&(1<<v))),"segment prefix");return j});
       const key=JSON.stringify(x);assert(!seen.has(key),"injective coordinates");seen.add(key);coord.set(s,x);
     }
     // Exact independent signature constraint check against all terminal shores.
     for(const s of shores){
       let valid=true;
       for(let e=0;e<edges.length;e++){
         const [x,y]=edges[e],sx=Boolean(s&(1<<x)),sy=Boolean(s&(1<<y)),entry=g.R.find(t=>t[0]===e);
         if(entry){if(!(entry[1]===1?sx&&!sy:sy&&!sx))valid=false}
         else if(!used.has(e)){if(sx!==sy)valid=false}
         else {const p=used.get(e);if(!(s&(1<<p.u))&&(s&(1<<p.v)))valid=false}
       }
       assert(valid===mem.has(s),"implication lattice exactness");
     }
     for(const s of M)for(const t of M){
       assert(mem.has(s|t)&&mem.has(s&t),"lattice closure");
       const xs=coord.get(s),xt=coord.get(t);
       const e=edges.reduce((a,[x,y])=>a+Number(Boolean(s&(1<<x))&&Boolean((t&~s)&(1<<y))||Boolean(s&(1<<y))&&Boolean((t&~s)&(1<<x))),0);
       assert(e===xs.filter((x,i)=>x<xt[i]).length,"directional partition count");stats.pairChecks++
     }
     const free=new Map();
     for(let v=0;v<n;v++){const signature=M.map(s=>Number(Boolean(s&(1<<v))));if(signature.every(x=>x===signature[0]))continue;
       const key=signature.join("");if(!free.has(key))free.set(key,{sig:signature,vertices:[]});free.get(key).vertices.push(v)
     }
     const F=[...free.values()];stats.freeClasses+=F.length;
     for(const p of F){p.mask=segments.reduce((z,path,i)=>path.some(v=>p.vertices.includes(v))?z|(1<<i):z,0);assert(p.mask,"free class mask")}
     const le=(p,q)=>p.sig.every((x,i)=>x>=q.sig[i]);
     for(let i=0;i<F.length;i++)for(let j=0;j<i;j++)if(!le(F[i],F[j])&&!le(F[j],F[i]))assert(!(F[i].mask&F[j].mask),"incomparable masks")
     // Every qualifying nonprincipal orientation must factor through heavy classes.
     // Test all monotone functions for small lattices, and seeded up-sets otherwise.
     const ordered=M.slice().sort((a,b)=>pc(a)-pc(b)||a-b),d=k-g.c;
     const index=new Map(ordered.map((s,i)=>[s,i]));
     function check(f){
       for(let i=0;i<ordered.length;i++)for(let j=0;j<i;j++){
         const s=ordered[i],t=ordered[j];
         if((!f[i]&&!f[j]&&f[index.get(s|t)])||(f[i]&&f[j]&&!f[index.get(s&t)])){
           const x=coord.get(s),y=coord.get(t);if(x.filter((v,h)=>v>y[h]).length<d||x.filter((v,h)=>v<y[h]).length<d)return;
         }
       }
       if(f.every(x=>x===f[0])||F.some(p=>ordered.every((s,i)=>f[i]===Number(Boolean(s&(1<<p.vertices[0]))))))return;
       const H=F.filter(p=>pc(p.mask)>=d),byTrace=new Map();
       for(let i=0;i<ordered.length;i++){const tr=H.map(p=>Number(Boolean(ordered[i]&(1<<p.vertices[0])))).join("");assert(!byTrace.has(tr)||byTrace.get(tr)===f[i],"heavy projection");byTrace.set(tr,f[i])}
     }
     function enumerate(f,i){if(i===ordered.length){check(f);return}const force=ordered.slice(0,i).some((s,j)=>f[j]&&(s&ordered[i])===s);if(!force){f.push(0);enumerate(f,i+1);f.pop()}f.push(1);enumerate(f,i+1);f.pop()}
     if(ordered.length<=10)enumerate([],0);
     else for(let h=0;h<10;h++){const f=[];for(let i=0;i<ordered.length;i++)f.push(Number(ordered.slice(0,i).some((s,j)=>f[j]&&(s&ordered[i])===s)||rand(4)===0));check(f)}
   }
 }
 function bridgeTest(n,edges){
   const all=(1<<n)-1,sub=Array.from({length:all},(_,i)=>i+1).filter(s=>reach(n,edges,s)===s);
   const caps=Array.from({length:1<<n},(_,s)=>capacity(edges,s));
   const bridges=[];
   for(let i=0;i<edges.length;i++){const S=reach(n,edges,all,i);if(S!==all)bridges.push({i,S})}
   if(!bridges.length)return;
   for(let rep=0;rep<12;rep++){
     const eggs=Array.from({length:2+rand(7)},()=>sub[rand(sub.length)]);
     let h=n;for(let s=1;s<=all;s++)if(pc(s)<h&&eggs.every(e=>e&s))h=pc(s);
     let k=h;
     for(let s=1;s<all;s++)if(caps[s]<k&&eggs.some(e=>(e&s)===e)&&eggs.some(e=>(e&~s)===e))k=caps[s];
     if(k<2)continue;
     stats.bridgeScrambles++;
     let C=all;
     for(const {S} of bridges){const allowed=eggs.some(e=>(e&S)===e)?S:all^S;assert(eggs.some(e=>(e&allowed)===e),"bridge allowed");C&=allowed}
     assert(C&&reach(n,edges,C)===C,"sink block");
     const proj=eggs.map(e=>e&C);assert(proj.every(e=>e&&reach(n,edges,e)===e),"connected projected eggs");
     const E=edges.filter(([u,v])=>(C&(1<<u))&&(C&(1<<v)));
     for(let s=0;s<=all;s++){
       if((s&C)===s&&pc(s)<k)assert(proj.some(e=>!(e&s)),"projected hitting");
       if(caps[s]<k){
         const t=s&C,allowed=eggs.some(e=>(e&s)===e),p=proj.some(e=>(e&t)===e),q=proj.some(e=>(e&~t)===e);
         assert(p!==q&&p===allowed,"bridge projection orientation");stats.bridgeOrientationChecks++;
       }
       if((s&C)===s&&capacity(E,s)<k)assert(!(proj.some(e=>(e&s)===e)&&proj.some(e=>(e&~s)===e)),"projected cut");
     }
   }
 }
 for(let z=0;z<330;z++){
   const n=3+rand(5),edges=[];
   for(let i=1;i<n;i++)edges.push([i,rand(i)]);
   for(let i=0;i<n;i++)for(let j=0;j<i;j++)if(rand(5)===0){const c=1+rand(3);for(let t=0;t<c;t++)edges.push([i,j])}
   stats.graphs++;const all=(1<<n)-1;
   for(let t=0;t<6;t++){
     let A=0,B=0;for(let i=0;i<n;i++){const a=rand(3);if(a===1)A|=1<<i;else if(a===2)B|=1<<i}
     if(!A||!B)continue;process(n,edges,A,B,2+rand(Math.min(7,n)))
   }
   bridgeTest(n,edges);
 }
 return stats
}
console.log(JSON.stringify(residualCheck(),null,2));
