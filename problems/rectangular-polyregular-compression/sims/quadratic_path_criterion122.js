// Agent122 exact diagnostics: run node quadratic_path_criterion122.js
function main(){
 let seed=0x122b17,stats={schemaChecks:0,regularTermChecks:0,markedMatrixChecks:0,pathChecks:0,cycleDecompositions:0,negativeComponentPumps:0,materializedPumps:0,monoids:[]};
 const rnd=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}, assert=(b,m)=>{if(!b)throw Error(m)};
 const cases=[[[0,1],[1,0],[0,0],[1,1]],[[0,1,2],[1,2,0],[1,0,2],[0,1,1]],[[0,1,2],[1,2,2]],[[0,1,2],[0,1,1],[0,0,2]]];
 for(let gens of cases){
  let n=gens[0].length, id=Array.from({length:n},(_,i)=>i), comp=(a,b)=>a.map(i=>b[i]), key=a=>a.join(","), els=[id],rep=[[]],index=new Map([[key(id),0]]);
  for(let i=0;i<els.length;i++)for(let s=0;s<gens.length;s++){let t=comp(els[i],gens[s]),k=key(t);if(!index.has(k)){index.set(k,els.length);els.push(t);rep.push([...rep[i],s])}}
  let M=els.length,A=gens.length,T=els.map(a=>els.map(b=>index.get(key(comp(a,b))))),letter=gens.map(g=>index.get(key(g))),prod=(...xs)=>xs.reduce((a,b)=>T[a][b],0),wordProd=w=>prod(...w.map(s=>letter[s])),idem=els.map((_,i)=>i).filter(i=>T[i][i]===i);
  stats.monoids.push(M);
  let pools=Array.from({length:M},()=>[]);for(let i=0;i<2500;i++){let w=Array.from({length:1+rnd(12)},()=>rnd(A));pools[wordProd(w)].push(w)}for(let i=0;i<M;i++){pools[i].push(rep[i]);if(rep[i].length===0)pools[i].push([0])}
  let choose=a=>a[rnd(a.length)],typ=w=>{let pre=[0],suf=Array(w.length+1).fill(0);for(let s of w)pre.push(T[pre.at(-1)][letter[s]]);for(let i=w.length-1;i>=0;i--)suf[i]=T[letter[w[i]]][suf[i+1]];return w.map((s,i)=>[pre[i],s,suf[i+1]])};
  const H=(p,s,g,t,q)=>{let x=(Math.imul(p+1,0x9e3779b1)^Math.imul(s+11,0x85ebca6b)^Math.imul(g+19,0xc2b2ae35)^Math.imul(t+7,0x27d4eb2f)^Math.imul(q+3,0x165667b1))>>>0;x^=x>>>15;return (x>>>0)%13};
  function sumPair(X,Y,f){let z=0;for(let x of typ(X))for(let y of typ(Y))z+=f(x,y);return z}
  function direct(w,h,regular){let pre=[0],suf=Array(w.length+1).fill(0);for(let s of w)pre.push(T[pre.at(-1)][letter[s]]);for(let i=w.length-1;i>=0;i--)suf[i]=T[letter[w[i]]][suf[i+1]];let z=regular?(pre.at(-1)%3):0;for(let i=0;i<w.length;i++){if(regular)z+=(3*pre[i]+w[i]+7*suf[i+1])%9;let g=0;for(let j=i+1;j<w.length;j++){z+=h(pre[i],w[i],g,w[j],suf[j+1]);g=T[g][letter[w[j]]]}}return z}
  const matrix=t=>t.map(v=>Array.from({length:n},(_,j)=>+(j===v))),mul=(a,b)=>a.map(row=>Array.from({length:n},(_,j)=>row.reduce((z,x,k)=>z+x*b[k][j],0))),mp=(...xs)=>xs.reduce(mul,matrix(id)),zero=()=>Array.from({length:n},()=>Array(n).fill(0)),add=(a,b)=>a.map((row,i)=>row.map((x,j)=>x+b[i][j]));
  let mats=els.map(matrix),mark1=gens.map(()=>Array.from({length:n},()=>rnd(n))),mark2=gens.map(()=>Array.from({length:n},()=>rnd(n))),m1=mark1.map(matrix),m2=mark2.map(matrix),final=Array.from({length:n},()=>rnd(2)),lambda=Array.from({length:n},()=>rnd(4)),ev=B=>B.reduce((z,row,i)=>z+lambda[i]*row.reduce((s,v,j)=>s+v*final[j],0),0);
  const HD=(p,s,g,t,q)=>ev(mp(mats[p],m1[s],mats[g],m2[t],mats[q]));
  function feat(w,m){return typ(w).reduce((z,[x,s,y])=>add(z,mp(mats[x],m[s],mats[y])),zero())}
  const graphs=new Map;
  function graph(a){
   if(graphs.has(a))return graphs.get(a);
   let v=[],ix=new Map;
   for(let x=0;x<M;x++)for(let y=0;y<M;y++)if(T[x][y]===a){ix.set(x+","+y,v.length);v.push([x,y])}
   let out=v.map(()=>[]),edges=[];
   for(let x=0;x<M;x++)for(let y=0;y<M;y++)for(let s=0;s<A;s++)if(prod(x,letter[s],y)===a){let f=ix.get(x+","+T[letter[s]][y]),t=ix.get(T[x][letter[s]]+","+y);let e={f,t,s,ty:[x,s,y],i:edges.length};edges.push(e);out[f].push(e)}
   let G={v,ix,out,edges,start:ix.get("0,"+a),end:ix.get(a+",0")};graphs.set(a,G);return G
  }
  function path(w,a){let G=graph(a),at=G.start,es=[];for(let [x,s,y] of typ(w)){let e=G.out[at].find(e=>e.s===s&&e.ty[0]===x&&e.ty[2]===y);assert(e,"missing word edge");es.push(e);at=e.t}assert(at===G.end,"path target");stats.pathChecks++;return es}
  function decomposition(es,G){
   let verts=[G.start],stack=[],cycs=[];
   for(let e of es){assert(verts.at(-1)===e.f,"broken walk");let k=verts.indexOf(e.t);if(k>=0){cycs.push({cycle:true,es:[...stack.slice(k),e],at:e.t});stack=stack.slice(0,k);verts=verts.slice(0,k+1)}else{stack.push(e);verts.push(e.t)}}
   assert(verts.at(-1)===G.end,"decomposition end");
   let parts=[{cycle:false,es:stack},...cycs],old=es.map(e=>e.i).sort((a,b)=>a-b).join(","),nw=parts.flatMap(c=>c.es.map(e=>e.i)).sort((a,b)=>a-b).join(",");assert(old===nw,"histogram decomposition");stats.cycleDecompositions++;return parts
  }
  function connector(G,from,to){let q=[from],seen=new Map([[from,[]]]);for(let i=0;i<q.length;i++){let x=q[i];if(x===to)return seen.get(x);for(let e of G.out[x])if(!seen.has(e.t)){seen.set(e.t,[...seen.get(x),e]);q.push(e.t)}}throw Error("unusable cycle")}
  function componentParts(c,G){if(!c.cycle)return {base:c.es,cycle:[],pre:[],post:[]};let pre=connector(G,G.start,c.at),post=connector(G,c.at,G.end);return {base:[...pre,...post],cycle:c.es,pre,post}}
  const edgeB=(es,fs,f)=>{let z=0;for(let e of es)for(let f0 of fs)z+=f(e.ty,f0.ty);return z};
  let successes=0;
  for(let attempt=0;attempt<40000&&successes<220;attempt++){
   let a=choose(idem),b=choose(idem),p=rnd(M),g=rnd(M),q=rnd(M),e=prod(p,a,g,b,q),l=rnd(M),r=rnd(M);
   if(T[e][e]!==e||prod(e,p,a)!==prod(e,p)||T[a][g]!==g||T[g][b]!==g||prod(b,q,e)!==prod(q,e))continue;
   let X=choose(pools[a]),Y=choose(pools[b]);if(!X.length||!Y.length)continue;successes++;
   const W=(h,x,y)=>h(prod(l,e,p,x[0]),x[1],prod(x[2],g,y[0]),y[1],prod(y[2],q,e,r));
   const K=(h,x,y)=>h(prod(l,e,p,x[0]),x[1],prod(x[2],g,b,q,e,p,a,g,y[0]),y[1],prod(y[2],q,e,r));
   const J=(h,x,y)=>h(prod(l,e,p,a,g,y[0]),y[1],prod(y[2],q,e,p,x[0]),x[1],prod(x[2],g,b,q,e,r));
   let Z=(i,j)=>[...rep[p],...Array.from({length:i},()=>X).flat(),...rep[g],...Array.from({length:j},()=>Y).flat(),...rep[q]];
   let surround=(...zs)=>[...rep[l],...rep[e],...zs.flat(),...rep[e],...rep[r]];
   const diff=f=>f(2,2)-f(2,1)-f(1,2)+f(1,1);
   let want=[sumPair(X,Y,(x,y)=>W(H,x,y)),sumPair(X,Y,(x,y)=>K(H,x,y)),sumPair(X,Y,(x,y)=>J(H,x,y))];
   for(let regular of [false,true]){
    let got=[diff((i,j)=>direct(surround(Z(i,j)),H,regular)),diff((i,j)=>direct(surround(Z(i,1),rep[e],Z(1,j)),H,regular)),diff((i,j)=>direct(surround(Z(1,j),rep[e],Z(i,1)),H,regular))];assert(got.every((v,i)=>v===want[i]),"schema mixed difference "+JSON.stringify({a,b,p,g,q,e,l,r,want,got,X,Y}));if(regular)stats.regularTermChecks+=3;else stats.schemaChecks+=3;
   }
   let AX=feat(X,m1),BX=feat(X,m2),AY=feat(Y,m1),BY=feat(Y,m2);
   let fm=[ev(mp(mats[prod(l,e,p)],AX,mats[g],BY,mats[prod(q,e,r)])),ev(mp(mats[prod(l,e,p)],AX,mats[prod(g,b,q,e,p,a,g)],BY,mats[prod(q,e,r)])),ev(mp(mats[prod(l,e,p,a,g)],AY,mats[prod(q,e,p)],BX,mats[prod(g,b,q,e,r)]))];
   let fd=[sumPair(X,Y,(x,y)=>W(HD,x,y)),sumPair(X,Y,(x,y)=>K(HD,x,y)),sumPair(X,Y,(x,y)=>J(HD,x,y))];assert(fm.every((x,i)=>x===fd[i]),"matrix feature contraction");stats.markedMatrixChecks+=3;
   let GX=graph(a),GY=graph(b),ex=path(X,a),ey=path(Y,b),px=decomposition(ex,GX),py=decomposition(ey,GY),F=(x,y)=>W(H,x,y)-K(H,x,y);
   assert(edgeB(ex,ey,F)===want[0]-want[1],"graph bilinear evaluation");
   let sum=0;for(let c of px)for(let d of py)sum+=edgeB(c.es,d.es,F);assert(sum===want[0]-want[1],"bilinear component decomposition");
   let neg=null;outer:for(let c of px)for(let d of py)if(edgeB(c.es,d.es,F)<0){neg=[c,d];break outer}
   if(neg){let [c,d]=neg,U=componentParts(c,GX),V=componentParts(d,GY),z=1,value;
    for(;z<=65536;z*=2){value=edgeB(U.base,V.base,F)+z*(edgeB(U.cycle,V.base,F)+edgeB(U.base,V.cycle,F))+z*z*edgeB(U.cycle,V.cycle,F);if(value<0)break}
    assert(value<0,"negative component did not pump");stats.negativeComponentPumps++;
    if(z<=32){let mk=(c,U)=>c.cycle?[...U.pre,...Array.from({length:z},()=>U.cycle).flat(),...U.post].map(e=>e.s):c.es.map(e=>e.s),xx=mk(c,U),yy=mk(d,V);assert(wordProd(xx)===a&&wordProd(yy)===b,"pump product");assert(sumPair(xx,yy,F)===value,"pumped negative word mismatch");stats.materializedPumps++}
   }
  }
  assert(successes>=100,"insufficient schema cases")
 }
 return stats
}
console.log(JSON.stringify(main(),null,2));
