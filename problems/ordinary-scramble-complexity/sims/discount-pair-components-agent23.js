// Exact extreme-pair discount-component abstraction regression; Node.js, no dependencies.
function run() {
 const init=23120917;let seed=init;const rand=n=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return(seed>>>0)%n};
 const bits=m=>{let a=[];while(m){let z=m&-m;a.push(31-Math.clz32(z));m^=z}return a},pc=m=>bits(m).length;
 function choose(n,h,fn){function rec(i,h,m){if(!h){fn(m);return}for(let j=i;j<=n-h;j++)rec(j+1,h-1,m|(1<<j))}if(n>=h)rec(0,h,0)}
 function solve(clauses){let arr=[...clauses.values()],memo=new Set();function f(p,q){let key=p+":"+q;if(memo.has(key))return false;let best=null;for(let cs of arr){if(cs.some(c=>(p&c[0])===c[0]&&(q&c[1])===c[1]))continue;let av=cs.filter(c=>!(q&c[0])&&!(p&c[1]));if(!av.length){memo.add(key);return false}if(best===null||av.length<best.length)best=av;if(best.length===1)break}if(!best)return true;for(let c of best)if(f(p|c[0],q|c[1]))return true;memo.add(key);return false}return f(0n,0n)}
 function collector(cuts,all){const clauses=new Map(),cache=new Map();function cube(m){if(cache.has(m))return cache.get(m);let p=0n,q=0n;for(let i=0;i<cuts.length;i++){if(!(m&cuts[i]))q|=1n<<BigInt(i);else if(!(m&(all^cuts[i])))p|=1n<<BigInt(i)}let c=[p,q];cache.set(m,c);return c}
 return {clauses,add(ms){let cs=ms.map(cube);if(cs.some(c=>!c[0]&&!c[1]))return true;if(!cs.length)return false;cs=cs.filter((c,i)=>!cs.some((d,j)=>j!==i&&(d[0]&c[0])===d[0]&&(d[1]&c[1])===d[1]&&(d[0]!==c[0]||d[1]!==c[1]||j<i)));cs.sort((a,b)=>a[0]<b[0]?-1:a[0]>b[0]?1:a[1]<b[1]?-1:a[1]>b[1]?1:0);clauses.set(cs.map(c=>c.join(":")).join(","),cs);return true}}}
 function graphOracle(C,G){let n=G.groups.length,k=C.k;if(n<k)return false;let all=(1<<n)-1,gb=Array(G.ng).fill(0),nb=Array(n).fill(0);G.groups.forEach((g,v)=>gb[g]|=1<<v);for(let [u,v] of G.edges){nb[u]|=1<<v;nb[v]|=1<<u}let cuts=[];for(let s=1;s<(1<<(G.ng-1));s++){let m=0;for(let i=0;i<G.ng;i++)if(s&(1<<i))m|=gb[i];let c=0;for(let [u,v,w] of G.edges)if(((m>>>u)^(m>>>v))&1)c+=w;if(c<k)cuts.push(m)}let co=collector(cuts,all),R=(1<<C.a)-1,fail=false;choose(n,k-1,H=>{if(fail)return;let rem=all^H,ms=[];while(rem){let m=rem&-rem,q=m;rem^=m;while(q){let u=31-Math.clz32(q&-q);q&=q-1;let add=nb[u]&rem;rem^=add;q|=add;m|=add}if(m&R)ms.push(m)}if(!co.add(ms))fail=true});return !fail&&solve(co.clauses)}
 function cover(E,D,d){let best=d+1,mask=0;function f(H,c){if(c>=best)return;let e=E.find(([u,v])=>!((D|H)&(1<<u|1<<v)));if(!e){best=c;mask=H;return}f(H|1<<e[0],c+1);f(H|1<<e[1],c+1)}f(0,0);return {c:best,H:mask}}
 function make(z){
  let mode=z%6,k=mode===3?4+rand(2):3+rand(3),a=2+rand(3),s=mode===0?1+rand(2):1;
  let edges=[],groups=Array.from({length:a},(_,i)=>i),ng=a,modules=[];const V=g=>{let v=groups.length;groups.push(g);return v};
  for(let u=0;u<a;u++)for(let v=u+1;v<a;v++)if(rand(4)===0)edges.push([u,v,1+rand(k)]);
  let C={k,a,edges:edges.slice()};
  for(let m=0;m<s;m++){
   let len=mode===0?1+rand(5):mode===5?2+rand(4):6,bags=[];
   for(let j=0;j<len;j++){
    let B=[],size=mode===0||mode===5?1+rand(3):mode===3?3:2;
    for(let q=0;q<size;q++)B.push(V(ng));ng++;bags.push(B);
    for(let u=0;u<B.length;u++)for(let v=u+1;v<B.length;v++)edges.push([B[u],B[v],k])
   }
   let ls=[];
   for(let j=0;j<len-1;j++){
    let L=bags[j],R=bags[j+1],E=[];
    if(mode===1){E=[[L[0],R[0],1],[L[0],R[1],1]]}
    else if(mode===2){E=[[L[0],R[0],1]]}
    else if(mode===3){E=j%2?[[L[0],R[0],1],[L[0],R[1],2]]:[[L[0],R[0],1],[L[1],R[1],1]]}
    else if(mode===4){E=[[L[0],R[0],1+rand(k-1)]]}
    else{let c=1+rand(k-1);for(let t=0;t<c;t++)E.push([L[rand(L.length)],R[rand(R.length)],1])}
    ls.push(E);edges.push(...E)
   }
   let end=[];
   for(let side=0;side<2;side++){
    let B=bags[side?len-1:0],c=1+rand(k-1),by=new Map();
    for(let z=0;z<c;z++){
     let x=rand(a),y=mode===2?B[1]:mode===3?B[2]:B[rand(B.length)];if(mode===4)y=B[0];
     let old=by.get(x)||{x,side,N:0,c:0};old.N|=1<<y;old.c++;by.set(x,old);edges.push([x,y,1])
    }
    end.push(...by.values())
   }
   modules.push({bags,ls,end,mode})
  }return {C,G:{groups,edges,ng},modules}
 }
 let stats={graphs:0,yes:0,no:0,strictInactive:0,conditional:0,fixedBlocks:0,dominant:0,nonDominant:0,nonDominantLong:0,actualDeletionChecks:0,abstractRealizations:0,extraBlocks:0,extraEntries:0,subword:0,removed:0,twoModule:0,starLong:0};
 function moduleModel(M,d,check){
  let {ls,end,bags}=M,n=ls.length,cap=ls.map(E=>E.reduce((s,e)=>s+e[2],0)),b=ls.map(E=>cover(E,0,d).c),Ds=Array(1<<end.length).fill(0);
  for(let K=1;K<Ds.length;K++){let z=K&-K;Ds[K]=Ds[K^z]|end[31-Math.clz32(z)].N}
  let active=Array(Math.max(0,n-1)).fill(false),flag=Array(n).fill(false);
  for(let j=0;j+1<n;j++){let v=cover([...ls[j],...ls[j+1]],0,d).c;if(v<=d&&v<b[j]+b[j+1])active[j]=true}
  for(let K=1;K<Ds.length;K++){let D=Ds[K];if(pc(D)>d)continue;
   for(let i=0;i<n;i++)for(let j=i;j<=Math.min(i+1,n-1);j++){
    if(i>0&&j<n-1)continue;let E=ls.slice(i,j+1).flat(),x=cover(E,D,d).c,y=cover(E,0,d).c;
    if(pc(D)+x<=d&&x<y){if(!flag[i]||!flag[j])stats.conditional++;for(let t=i;t<=j;t++)flag[t]=true;if(i!==j)active[i]=true}
   }
  }
  let blocks=[];
  for(let l=0;l<n;){let rr=l;while(rr+1<n&&active[rr])rr++;let fixed=flag.slice(l,rr+1).some(Boolean),dom=-1;
   let c=Math.min(...cap.slice(l,rr+1)),v=Math.min(...b.slice(l,rr+1));if(!fixed)for(let j=l;j<=rr;j++)if(cap[j]===c&&b[j]===v){dom=j;break}
   let B={l,r:rr,fixed,dom,caps:dom>=0?[c]:cap.slice(l,rr+1)};blocks.push(B);if(fixed)stats.fixedBlocks++;else if(dom>=0&&rr>l)stats.dominant++;else if(dom<0){stats.nonDominant++;if(rr>l)stats.nonDominantLong++}
   B.table=(K,J)=>{if(!J.length)return {c:0,H:0};let E=B.dom>=0?ls[B.dom]:J.flatMap(t=>ls[B.l+t]);return cover(E,B.fixed?Ds[K]:0,d)};
   l=rr+1
  }
  for(let j=0;j+1<n;j++)if(!active[j]&&ls[j].some(e=>ls[j+1].some(f=>e[1]===f[0])))stats.strictInactive++;
  if(M.mode===1&&n>=4&&active.some(x=>!x))stats.starLong++;
  function killed(H){let K=0;end.forEach((e,i)=>{if((H&e.N)===e.N)K|=1<<i});return K}
  function blocked(H){let J=[];ls.forEach((E,i)=>{if(E.every(([u,v])=>H&(1<<u|1<<v)))J.push(i)});return J}
  let vert=bags.flat(),localMask=vert.reduce((s,v)=>s|1<<v,0);
  if(check)for(let h=0;h<=Math.min(d,vert.length);h++)choose(vert.length,h,m=>{
   let H=bits(m).reduce((s,i)=>s|1<<vert[i],0),K=killed(H),J=blocked(H);if(J.length>2)J=[J[0],J[J.length-1]];
   let cost=pc(Ds[K]);for(let B of blocks){let q=J.filter(t=>B.l<=t&&t<=B.r);let A=B.dom>=0?(q.length?[0]:[]):q.map(t=>t-B.l);cost+=B.table(K,A).c}
   if(cost>h)throw Error("down budget "+JSON.stringify({M,d,H,K,J,cost,h,blocks}));stats.actualDeletionChecks++
  });
  function patterns(use,check2){let newlinks=[],off=[],out=[];
   for(let B of use){off.push(newlinks.length);newlinks.push(...B.caps)}
   let selections=[[]];for(let i=0;i<newlinks.length;i++){selections.push([i]);for(let j=i+1;j<newlinks.length;j++)selections.push([i,j])}
   for(let K=0;K<Ds.length;K++){
    let D=Ds[K];if(pc(D)>d)continue;
    for(let J of selections){
     let cost=pc(D),H=D,required=[];
     for(let i=0;i<use.length;i++){let B=use[i],q=J.filter(t=>t>=off[i]&&t<off[i]+B.caps.length).map(t=>t-off[i]);let t=B.table(K,q);cost+=t.c;H|=t.H;for(let x of q)required.push(B.dom>=0?B.dom:B.l+x)}
     if(cost>d)continue;
     if(check2){
      let KK=killed(H),JJ=blocked(H);if(pc(H)>cost||(H&~localMask)!==0||(KK&K)!==K||required.some(t=>!JJ.includes(t)))throw Error("actualization");
      if(JJ.length>required.length)stats.extraBlocks++;if(KK!==K)stats.extraEntries++;stats.abstractRealizations++
     }
     out.push({K,J,cost})
    }
   }return{newlinks,out}
  }
  return{M,blocks,patterns}
 }
 function abstractOracle(C,models,select=null){
  let n=C.a,modules=[];for(let i=0;i<models.length;i++){
   let P=models[i],use=select?select[i]:P.blocks,{newlinks,out}=P.patterns(use,!select);
   modules.push({first:n,len:newlinks.length+1,cap:newlinks,end:P.M.end,out});n+=newlinks.length+1
  }
  let all=(1<<n)-1,R=(1<<C.a)-1,cuts=[];
  function cross(m,u,v){return((m>>>u)^(m>>>v))&1}
  function cutRec(i,m,cap){if(cap>=C.k)return;if(i===modules.length){if(m&&m!==all)cuts.push(m);return}
   let P=modules[i],bagMask=((1<<P.len)-1)<<P.first,options=[[0,0],[bagMask,0]];
   for(let j=1;j<P.len;j++){let L=((1<<j)-1)<<P.first,c=P.cap[j-1];options.push([L,c],[bagMask^L,c])}
   for(let [s,c] of options){let z=m|s,w=cap+c;for(let e of P.end)if(cross(z,e.x,P.first+(e.side?P.len-1:0)))w+=e.c;cutRec(i+1,z,w)}
  }
  for(let m=0;m<(1<<(C.a-1));m++){let c=0;for(let [u,v,w] of C.edges)if(cross(m,u,v))c+=w;cutRec(0,m,c)}
  let co=collector(cuts,all);
  function add(tag,pat){
   let nb=Array(n).fill(0);const join=(u,v)=>{nb[u]|=1<<v;nb[v]|=1<<u};for(let[u,v]of C.edges)join(u,v);
   for(let i=0;i<modules.length;i++){let P=modules[i],{K,J}=pat[i];P.end.forEach((e,j)=>{if(!(K>>j&1))join(e.x,P.first+(e.side?P.len-1:0))});for(let j=0;j<P.cap.length;j++)if(!J.includes(j))join(P.first+j,P.first+j+1)}
   let ms=[];for(let X=1;X<=R;X++)if(!(X&tag)){
    let allowed=(all^R)|X,m=X&-X,q=m;while(q){let u=31-Math.clz32(q&-q);q&=q-1;let z=nb[u]&allowed&~m;q|=z;m|=z}if((m&R)===X)ms.push(m)
   }return co.add(ms)
  }
  function rec(i,tag,left,pat){if(i===modules.length)return add(tag,pat);for(let P of modules[i].out)if(P.cost<=left){pat.push(P);if(!rec(i+1,tag,left-P.cost,pat))return false;pat.pop()}return true}
  for(let tag=0;tag<=R;tag++)if(pc(tag)<C.k&&!rec(0,tag,C.k-1-pc(tag),[]))return false;
  return solve(co.clauses)
 }
 for(let z=0;z<1000&&stats.graphs<180;z++){
  let {C,G,modules}=make(z);if(G.groups.length>22||G.groups.length<C.k)continue;let models=modules.map(M=>moduleModel(M,C.k-1,true));
  let p=graphOracle(C,G),q=abstractOracle(C,models);if(p!==q)throw Error("decision mismatch "+JSON.stringify({C,G,modules,p,q}));
  stats.graphs++;if(p)stats.yes++;else stats.no++;if(modules.length>1)stats.twoModule++;
  for(let j=0;j<3;j++){let sub=models.map(P=>P.blocks.filter(B=>B.fixed||rand(2)));let v=abstractOracle(C,models,sub);if(p&&!v)throw Error("subword heredity");stats.subword++;stats.removed+=models.reduce((n,P,i)=>n+P.blocks.length-sub[i].length,0)}
 }
 if(!stats.yes||!stats.no||!stats.dominant||!stats.nonDominantLong||!stats.conditional||!stats.strictInactive||!stats.twoModule||!stats.removed)throw Error("coverage "+JSON.stringify(stats));
 return {seed:init,...stats};
}
console.log(JSON.stringify(run(), null, 2));
