#!/usr/bin/env node
// New two-clock partition diagnostic, using A15's exact slab/gap geometry.
// This checks finite literal partitions and both prefix boundaries, not the
// asymptotic expectation inequalities. The dependency is immutable by hash.
const fs=require('fs'), path=require('path'), crypto=require('crypto'), vm=require('vm');
const file=path.join(__dirname,'check_coupled_partition_agent15.js');
const src=fs.readFileSync(file);
const hash=crypto.createHash('sha1').update(Buffer.from('blob '+src.length+'\0')).update(src).digest('hex');
if(hash!=='6d5860c04fb072d8dab4a272fbc3af8e47a8c1ee')throw Error('wrong geometry dependency: '+hash);
const anchor=' let tested=0,pairs=0,rectangles=0,maxCostRatio=0;';
const code=src.toString('utf8');
if(code.split(anchor).length!==2)throw Error('wrong source anchor');
const newBody=String.raw`
 let tested=0,pairs=0,rectangles=0,primalPrefixes=0,dualPrefixes=0,
     primalPrefixSteps=0,dualPrefixSteps=0,primalResolved=0,dualResolved=0,
     bothClocks=0,rootOnly=0,mainSteps=0,mainPositive=0,maxU=0,maxV=0;
 function schedule(h){
   if(h<64)return [h];
   const out=[h];let j=1;
   for(;;j++){
     const d=2**(j-1)+j+1;
     out.push(h/2**d);
     if(d>=Math.log2(h)/2)break;
   }
   assert(out[out.length-1]>=1,'prefix overshoot');
   return out.reverse();
 }
 // Face-only first resolution, then exact ordinary-trapezoid boundary.
 function facePrefix(A,M,marks,wires,seq,emit){
   let P=signFaces(A,new Set()),before=new Set();
   for(const S of seq){
     assert([...before].every(l=>S.has(l)),'prefix not nested');
     const F=signFaces(A,S);
     for(const g of F.faces){
       const X=marks.filter(x=>F.markFace[x]===g.id);
       if(!X.length)continue;
       const h=P.faces[faceParent(F,P,g.id)];
       const Y=wires.filter(l=>h.X.has(l)&&!g.X.has(l)&&M[X[0]][l]);
       for(const l of wires)if(!g.X.has(l))
         assert(X.every(x=>M[x][l]===M[X[0]][l]),'prefix face sign');
       emit(X,Y);
     }
     P=F;before=S;
   }
   return P;
 }
 function partitionTwo(M,cap,R,S,weighted){
   const a=M.length,b=M[0].length,A=wiring(M),MT=transpose(M),B=wiring(MT);
   assert(cap>=a&&R>=1&&S>=1&&R*R*S<=cap,'invalid clock cap');
   const u=range(a).map(()=>weighted?2**Math.floor(rng()*16):1),w=range(b).map(()=>weighted?2**Math.floor(rng()*16):1);
   const Pmass=u.reduce((s,x)=>s+x,0),Qmass=w.reduce((s,x)=>s+x,0);
   const pu=range(b).map(()=>rng()),du=range(a).map(()=>rng()),rs=[R],ss=[S];
   while(rs[rs.length-1]**2*ss[ss.length-1]<cap){rs.push(rs[rs.length-1]*2);ss.push(ss[ss.length-1]*2);}
   const K=rs.length-1;
   assert(rs[K]**2*ss[K]>=cap&&rs[K]**2*ss[K]<8*cap,'clock stop');
   if(K===0)rootOnly++;if(R>1&&S>1)bothClocks++;
   const samples=rs.map(r=>new Set(range(b).filter(l=>pu[l]<=Math.min(1,r*w[l]/Qmass))));
   const Ds=samples.map((_,k)=>decomp(A,samples.slice(0,k+1),true));
   const root=decomp(A,[new Set()],true),parents=Ds.map((D,k)=>parentMap(A,D,k?Ds[k-1]:root));
   for(let k=1;k<Ds.length;k++)transition(A,samples,k,Ds[k],Ds[k-1]);
   let out=[],stage='primal';
   function emit(X,Y){if(X.length&&Y.length){out.push([X,Y]);const z=X.length*Y.length;if(stage==='primal')primalResolved+=z;else if(stage==='dual')dualResolved+=z;else mainPositive+=z;}}
   const pp=schedule(R).map(h=>new Set(range(b).filter(l=>pu[l]<=Math.min(1,R*w[l]/Qmass)*h/R)));
   assert(key(pp[pp.length-1])===key(samples[0]),'primal prefix end');
   if(pp.length>1)primalPrefixes++;primalPrefixSteps+=pp.length;
   const F0=facePrefix(A,M,range(a),range(b),pp,emit);
   for(const c of Ds[0].cells)if(c.marks.length){
     const h=F0.faces[F0.markFace[c.marks[0]]];
     assert(c.marks.every(x=>F0.markFace[x]===h.id),'trapezoid not in final prefix face');
     for(const l of c.X)assert(h.X.has(l),'trapezoid residual not subset');
     const Y=[...h.X].filter(l=>!c.X.has(l)&&M[c.marks[0]][l]);
     for(const l of h.X)if(!c.X.has(l))assert(c.marks.every(x=>M[x][l]===M[c.marks[0]][l]),'trapezoid sign');
     emit(c.marks,Y);
   }
   const order=[];
   function dfs(k,id){const c=Ds[k].cells[id];if(!c.marks.length)return;if(k===K){order.push(...c.marks);return;}
     for(const d of Ds[k+1].cells)if(parents[k+1][d.id]===id&&d.marks.length)dfs(k+1,d.id);}
   for(const c of Ds[0].cells)dfs(0,c.id);
   assert(order.length===a&&new Set(order).size===a,'bad DFS');
   const idx=Array(a);order.forEach((x,i)=>idx[x]=i);
   let N=1;while(N<cap)N*=4;
   let previous=[],prevOf=Array(a).fill(-1);
   for(let k=0;k<=K;k++){
     const A_k=N/rs[k]**2,beta=Math.min(1,rs[k]**2*ss[k]/cap),groups=[],byKey=new Map(),of=Array(a);
     assert(Number.isInteger(A_k)&&A_k>=1,'nonintegral cap');
     for(const x of order){const c=Ds[k].markCell[x],bin=Math.floor(idx[x]/A_k),z=c+'/'+bin;let V=byKey.get(z);
       if(V===undefined){V=groups.length;byKey.set(z,V);groups.push({P:[],X:Ds[k].cells[c].X,parent:prevOf[x]});}
       groups[V].P.push(x);of[x]=V;assert(groups[V].parent===prevOf[x],'group not nested');}
     for(const V of groups){
       assert(V.P.length<=A_k,'cap exceeded');
       if(k===0){
         stage='dual';const terminal=new Set(V.P.filter(x=>du[x]<=beta));
         const seq=schedule(4*S).map(h=>new Set(V.P.filter(x=>du[x]<=beta*h/(4*S))));
         assert(key(seq[seq.length-1])===key(terminal),'dual prefix end');
         if(seq.length>1)dualPrefixes++;dualPrefixSteps+=seq.length;
         V.sample=terminal;V.F=facePrefix(B,MT,[...V.X],V.P,seq,(Y,X)=>emit(X,Y));
       }else{
         stage='main';mainSteps++;const H=previous[V.parent];
         V.sample=new Set([...H.sample,...V.P.filter(x=>du[x]<=beta)]);V.F=signFaces(B,V.sample);
         for(const l of V.X)assert(H.X.has(l),'non-nested conflict');
         for(const h of H.F.faces){
           const X=V.P.filter(x=>h.X.has(x));
           const Y=[...H.X].filter(l=>H.F.markFace[l]===h.id&&!V.X.has(l)&&M[V.P[0]][l]);
           emit(X,Y);
         }
         for(const g of V.F.faces){
           const h=H.F.faces[faceParent(V.F,H.F,g.id)],Y=[...V.X].filter(l=>V.F.markFace[l]===g.id);
           if(!Y.length)continue;
           const X=V.P.filter(x=>h.X.has(x)&&!g.X.has(x)&&M[x][Y[0]]);
           for(const x of V.P)if(!g.X.has(x))assert(Y.every(l=>M[x][l]===M[x][Y[0]]),'dual sign');
           emit(X,Y);
         }
       }
       if(k===K)assert(V.P.every(x=>V.sample.has(x)),'terminal not sampled');
     }
     previous=groups;prevOf=of;
   }
   const coverage=Array.from({length:a},()=>Array(b).fill(0));let U=0,V=0;
   for(const [X,Y] of out){assert(new Set(X).size===X.length&&new Set(Y).size===Y.length,'duplicate label');
     U+=X.reduce((s,x)=>s+u[x],0);V+=Y.reduce((s,l)=>s+w[l],0);
     for(const x of X)for(const l of Y)coverage[x][l]++;}
   for(let x=0;x<a;x++)for(let l=0;l<b;l++)assert(coverage[x][l]===M[x][l],'two-clock literal mismatch');
   const L=x=>1+Math.log(1+Math.log(x+1));
   maxU=Math.max(maxU,U/(Pmass*(L(R)+ss[K])));maxV=Math.max(maxV,V/(Qmass*(rs[K]+R*L(S))));
   tested++;pairs+=a*b;rectangles+=out.length;
 }
 for(let p=1;p<=3;p++)for(let q=1;q<=4;q++){
   for(let mask=0;mask<2**(p*q);mask++){
     const M=range(p).map(i=>range(q).map(j=>(mask>>>(i*q+j))&1));
     if(!valid(M))continue;
     for(const S of [1,2])if(S<=p)partitionTwo(M,p,1,S,!!(mask&1));
   }
 }
 for(let i=0;i<200;i++){
   const p=6+Math.floor(rng()*26),q=4+Math.floor(rng()*24),M=randomMatrix(p,q);
   const R=2**Math.floor(rng()*4),S=2**Math.floor(rng()*4),cap=Math.max(p,R*R*S);
   partitionTwo(M,cap,R,S,true);
 }
 // Artificial caps are allowed by the theorem. They permit both real
 // multi-stage prefixes to be exercised without an enormous ambient wiring.
 for(let i=0;i<24;i++){
   const p=10+Math.floor(rng()*24),q=10+Math.floor(rng()*20),M=randomMatrix(p,q);
   const R=i%2?64:2,S=i%2?1:64,cap=R*R*S*(i%3?1:2);
   partitionTwo(M,cap,R,S,true);
 }
 assert(primalPrefixes>0&&dualPrefixes>0&&bothClocks>0&&rootOnly>0&&mainSteps>0,'unexercised phase');
 return {tested,pairs,rectangles,primalPrefixes,dualPrefixes,primalPrefixSteps,dualPrefixSteps,primalResolved,dualResolved,bothClocks,rootOnly,mainSteps,mainPositive,transitionCases,oldWallExtraCases,maxU,maxV,seed:'0x9e3779b9',status:'PASS'};
}
main();
`;
const result=vm.runInNewContext(code.slice(0,code.indexOf(anchor))+newBody,{}, {timeout:30000});
console.log(JSON.stringify(result,null,2));
