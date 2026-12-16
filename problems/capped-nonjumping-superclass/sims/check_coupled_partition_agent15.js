#!/usr/bin/env node
function main(){
 "use strict";
 let state=0x9e3779b9;
 function rng(){state^=state<<13;state^=state>>>17;state^=state<<5;return (state>>>0)/4294967296;}
 const assert=(b,msg)=>{if(!b)throw Error(msg)};
 const range=n=>Array.from({length:n},(_,i)=>i);
 const key=s=>[...s].sort((a,b)=>a-b).join(",");
 const transpose=M=>range(M[0].length).map(j=>M.map(row=>row[j]));
 const valid=M=>{for(let a=0;a<M.length;a++)for(let b=a+1;b<M.length;b++)for(let i=0;i<M[0].length;i++)for(let j=i+1;j<M[0].length;j++)if(M[a][i]===1&&M[b][i]===0&&M[a][j]===0&&M[b][j]===1)return false;return true};
 // Exact allowable sequence. Slab e is after e adjacent swaps.
 function wiring(M){
   const q=M[0].length,p=M.length,perm=range(q),slabs=[perm.slice()],events=[],marks=[];
   function swap(i){const a=perm[i],b=perm[i+1];assert(a<b,"pair reverses twice");events.push([a,b]);[perm[i],perm[i+1]]=[b,a];slabs.push(perm.slice());}
   for(const bits of M){
     for(let i=0;i<q-1;){if(bits[perm[i]]>bits[perm[i+1]]){swap(i);i=Math.max(0,i-1);}else i++;}
     marks.push({slab:events.length,z:bits.filter(b=>!b).length});
   }
   for(let i=0;i<q-1;){if(perm[i]<perm[i+1]){swap(i);i=Math.max(0,i-1);}else i++;}
   assert(events.length===q*(q-1)/2,"not reduced");
   return {p,q,slabs,events,marks};
 }
 // Vertical decomposition in exact slab/gap coordinates.
 // samples are nested sets. Retaining all walls means use the earliest
 // sample containing a crossing's two wires to determine its wall reach.
 function decomp(A,samples,persistent=true){
   const S=samples[samples.length-1]||new Set(),s=S.size;
   const cells=[],active=[],map=[],markCell=Array(A.p).fill(-1);
   const order0=A.slabs[0].filter(l=>S.has(l));
   function newCell(g,e,ord){const id=cells.length;cells.push({id,b:g?ord[g-1]:-1,t:g<s?ord[g]:-1,left:e,right:A.events.length,X:new Set(),marks:[]});return id;}
   for(let g=0;g<=s;g++)active[g]=newCell(g,-1,order0);
   const marksAt=Array.from({length:A.slabs.length},()=>[]);
   A.marks.forEach((m,x)=>marksAt[m.slab].push(x));
   for(let e=0;e<A.slabs.length;e++){
     const perm=A.slabs[e];map[e]=active.slice();
     let g=0;for(const l of perm){if(S.has(l))g++;else cells[active[g]].X.add(l);}
     for(const x of marksAt[e]){const z=A.marks[x].z;let g=0;for(let i=0;i<z;i++)g+=+S.has(perm[i]);markCell[x]=active[g];cells[active[g]].marks.push(x);}
     if(e===A.events.length)break;
     const [a,b]=A.events[e];if(!S.has(a)||!S.has(b))continue;
     const old=persistent?samples.find(H=>H.has(a)&&H.has(b)):S;
     const ord=perm.filter(l=>S.has(l)),oldOrd=perm.filter(l=>old.has(l)),i=oldOrd.indexOf(a);
     assert(oldOrd[i+1]===b,"sample crossing not adjacent");
     const lo=i?ord.indexOf(oldOrd[i-1]):-1,hi=i+2<oldOrd.length?ord.indexOf(oldOrd[i+2]):s;
     const next=A.slabs[e+1].filter(l=>S.has(l));
     for(let g=lo+1;g<=hi;g++){cells[active[g]].right=e;active[g]=newCell(g,e,next);}
   }
   assert(markCell.every(x=>x>=0),"lost mark");
   return {S,cells,map,markCell};
 }
 const cellKey=c=>[c.b,c.t,c.left,c.right].join("/");
 function locate(A,D,e,z){let g=0;for(let i=0;i<z;i++)g+=+D.S.has(A.slabs[e][i]);return D.map[e][g];}
 function parentMap(A,C,P){
   return C.cells.map(c=>{let par=-1;
     for(let e=c.left+1;e<=c.right;e++){
       const z=c.b<0?0:A.slabs[e].indexOf(c.b)+1;
       const now=locate(A,P,e,z);
       if(par<0)par=now;else assert(now===par,"non-nested persistent cells");
     }
     assert(par>=0,"empty cell");return par;
   });
 }
 function signFaces(A,S){
   const faces=[],ids=new Map(),markFace=Array(A.p).fill(-1),marksAt=Array.from({length:A.slabs.length},()=>[]);
   A.marks.forEach((m,x)=>marksAt[m.slab].push(x));
   function get(below){const k=key(below);let id=ids.get(k);if(id===undefined){id=faces.length;ids.set(k,id);faces.push({id,below:new Set(below),X:new Set()});}return id;}
   for(let e=0;e<A.slabs.length;e++){
     const perm=A.slabs[e],below=[];get(below);
     for(const l of perm){if(S.has(l)){below.push(l);get(below);}else faces[get(below)].X.add(l);}
     for(const x of marksAt[e])markFace[x]=get(perm.slice(0,A.marks[x].z).filter(l=>S.has(l)));
   }
   return {S,faces,ids,markFace};
 }
 function faceParent(F,P,id){const k=key([...F.faces[id].below].filter(l=>P.S.has(l)));const h=P.ids.get(k);assert(h!==undefined,"face parent absent");return h;}
 let canonicalCells=0,canonicalEvents=0;
 function canonical(A){
   const q=A.q;assert(q<=8,"canonical test too large");
   const Ds=range(1<<q).map(m=>decomp(A,[new Set(range(q).filter(i=>(m>>>i)&1))],false));
   const candidates=new Map(),occ=Ds.map(D=>new Set(D.cells.map(cellKey)));
   for(const D of Ds)for(const c of D.cells){
     const k=cellKey(c),X=key(c.X);if(candidates.has(k)){assert(candidates.get(k).X===X,"same cell different conflict");continue;}
     const defs=new Set();if(c.b>=0)defs.add(c.b);if(c.t>=0)defs.add(c.t);
     if(c.left>=0)A.events[c.left].forEach(x=>defs.add(x));
     if(c.right<A.events.length)A.events[c.right].forEach(x=>defs.add(x));
     assert(defs.size<=6,"too many definers");
     const dm=[...defs].reduce((a,b)=>a|(1<<b),0),xm=[...c.X].reduce((a,b)=>a|(1<<b),0);
     assert(!(dm&xm),"definer conflicts");
     candidates.set(k,{dm,xm,X});canonicalCells++;
   }
   for(const [k,{dm,xm}] of candidates)for(let m=0;m<Ds.length;m++){
     assert(occ[m].has(k)===((m&dm)===dm&&!(m&xm)),"canonical event mismatch");canonicalEvents++;
   }
 }
 let transitionCases=0,maxTransitionRatio=0,oldWallCharges=0,oldWallExtraCases=0,maxOldWallExtra=0;
 // Deterministic bound underlying the old-wall moment proof. We use 4
 // times (1+b)^2 as a conservative elementary bound for ordinary pieces.
 function transition(A,samples,k,D,P){
   if(k<1)return;
   const S=samples[k-1],T=samples[k],O=decomp(A,[S],false),OT=decomp(A,[T],false),par=parentMap(A,D,P),ordPar=parentMap(A,D,O),ordChild=parentMap(A,D,OT);
   for(let l=0;l<A.q;l++){
     const actual=par.reduce((s,j)=>s+ +P.cells[j].X.has(l),0);let base=0,gap=0;
     for(const tau of O.cells)if(tau.X.has(l)){
       const b=[...tau.X].filter(w=>T.has(w)).length;base+=4*(1+b)*(1+b);
     }
     if(!S.has(l))for(let j=0;j<=k-2;j++){
       const R=samples[j];
       for(let e=0;e<A.events.length;e++){
         const [a,b]=A.events[e];if(!R.has(a)||!R.has(b))continue;
         const perm=A.slabs[e],i=perm.indexOf(a),L=perm.indexOf(l);
         let lo=i-1,hi=i+2;while(lo>=0&&!R.has(perm[lo]))lo--;while(hi<perm.length&&!R.has(perm[hi]))hi++;
         if(!(lo<L&&L<hi)||L===i||L===i+1)continue;
         let slo=L-1,shi=L+1;while(slo>=0&&!S.has(perm[slo]))slo--;while(shi<perm.length&&!S.has(perm[shi]))shi++;
         gap+=1+perm.slice(slo+1,shi).filter(w=>T.has(w)).length;
       }
     }
     const clipped=new Set();
     for(let id=0;id<par.length;id++)if(P.cells[par[id]].X.has(l))clipped.add(ordPar[id]+"/"+ordChild[id]);
     assert(clipped.size<=base,"ordinary pieces bound failed");
     assert(actual<=clipped.size+gap,"old-wall correction failed");
     oldWallCharges+=gap;
     if(actual>clipped.size){oldWallExtraCases++;maxOldWallExtra=Math.max(maxOldWallExtra,actual-clipped.size);}
     assert(actual<=base+gap,"persistent transition bound failed");
     maxTransitionRatio=Math.max(maxTransitionRatio,(base+gap)?actual/(base+gap):0);transitionCases++;
   }
 }
 function randomMatrix(p,q){
   const perm=range(q),M=[];
   for(let x=0;x<p;x++){
     const count=Math.floor(rng()*(q+1));
     for(let j=0;j<count;j++){
       const poss=range(q-1).filter(i=>perm[i]<perm[i+1]);if(!poss.length)break;
       const i=poss[Math.floor(rng()*poss.length)];[perm[i],perm[i+1]]=[perm[i+1],perm[i]];
     }
     const z=Math.floor(rng()*(q+1)),bits=Array(q).fill(1);for(let i=0;i<z;i++)bits[perm[i]]=0;M.push(bits);
   }
   assert(valid(M),"random generator invalid");return M;
 }
 let tested=0,pairs=0,rectangles=0,maxCostRatio=0;
 function partition(M,weighted){
   if(M.length>M[0].length)M=transpose(M);
   const a=M.length,b=M[0].length,A=wiring(M),B=wiring(transpose(M));
   const u=range(a).map(()=>weighted?2**Math.floor(rng()*16):1),w=range(b).map(()=>weighted?2**Math.floor(rng()*16):1);
   const Pmass=u.reduce((s,x)=>s+x,0),Qmass=w.reduce((s,x)=>s+x,0);
   const pu=range(b).map(()=>rng()),du=range(a).map(()=>rng()),rs=[1];
   while(rs[rs.length-1]**3<a)rs.push(rs[rs.length-1]*2);
   const samples=rs.map(r=>new Set(range(b).filter(l=>pu[l]<=Math.min(1,r*w[l]/Qmass))));
   const Ds=samples.map((_,k)=>decomp(A,samples.slice(0,k+1),true));
   const root=decomp(A,[new Set()],true),parents=Ds.map((D,k)=>parentMap(A,D,k?Ds[k-1]:root));
   for(let k=1;k<Ds.length;k++)transition(A,samples,k,Ds[k],Ds[k-1]);
   // Exact signs are constant over any marks of a cell outside its conflicts.
   for(const D of Ds)for(const c of D.cells)if(c.marks.length)for(let l=0;l<b;l++)if(!c.X.has(l))assert(c.marks.every(x=>M[x][l]===M[c.marks[0]][l]),"primal sign nonconstant");
   // DFS occupied-cell tree, then index bins.
   const order=[];
   function dfs(k,id){const c=Ds[k].cells[id];if(!c.marks.length)return;if(k===Ds.length-1){order.push(...c.marks);return;}
     for(const d of Ds[k+1].cells)if(parents[k+1][d.id]===id&&d.marks.length)dfs(k+1,d.id);
   }
   for(const c of Ds[0].cells)dfs(0,c.id);assert(order.length===a&&new Set(order).size===a,"DFS not permutation");
   const idx=Array(a);order.forEach((x,i)=>idx[x]=i);
   let N=1;while(N<a)N*=4;
   const emptyFace=signFaces(B,new Set()),rootGroup={P:range(a),X:new Set(range(b)),sample:new Set(),F:emptyFace};
   let previous=[rootGroup],prevOf=Array(a).fill(0),out=[];
   function emit(X,Y){if(X.length&&Y.length)out.push([X,Y]);}
   for(let k=0;k<rs.length;k++){
     const cap=N/rs[k]**2,beta=Math.min(1,rs[k]**3/a),groups=[],byKey=new Map(),of=Array(a);
     assert(Number.isInteger(cap)&&cap>=1,"bad cap");
     for(const x of order){const c=Ds[k].markCell[x],bin=Math.floor(idx[x]/cap),key=c+"/"+bin;let V=byKey.get(key);
       if(V===undefined){V=groups.length;byKey.set(key,V);groups.push({P:[],X:Ds[k].cells[c].X,parent:prevOf[x]});}
       groups[V].P.push(x);of[x]=V;assert(groups[V].parent===prevOf[x],"group not nested");
     }
     for(const V of groups){
       assert(V.P.length<=cap,"cap exceeded");const H=previous[V.parent];
       V.sample=new Set([...H.sample,...V.P.filter(x=>du[x]<=beta)]);V.F=signFaces(B,V.sample);
       for(const l of V.X)assert(H.X.has(l),"non-nested conflict");
       for(const h of H.F.faces){
         const X=V.P.filter(x=>h.X.has(x));
         const Y=[...H.X].filter(l=>H.F.markFace[l]===h.id&&!V.X.has(l)&&M[V.P[0]][l]===1);
         emit(X,Y);
       }
       for(const g of V.F.faces){
         const h=H.F.faces[faceParent(V.F,H.F,g.id)];
         const Y=[...V.X].filter(l=>V.F.markFace[l]===g.id);
         if(!Y.length)continue;
         for(let x=0;x<a;x++)if(!g.X.has(x))assert(Y.every(l=>M[x][l]===M[x][Y[0]]),"dual sign nonconstant");
         const X=V.P.filter(x=>h.X.has(x)&&!g.X.has(x)&&M[x][Y[0]]===1);
         emit(X,Y);
       }
       if(k===rs.length-1)assert(V.P.every(x=>V.sample.has(x)),"terminal not sampled");
     }
     previous=groups;prevOf=of;
   }
   const coverage=Array.from({length:a},()=>Array(b).fill(0));let cost=0;
   for(const [X,Y] of out){assert(new Set(X).size===X.length&&new Set(Y).size===Y.length,"duplicated label");
     cost+=X.reduce((s,x)=>s+u[x],0)+Y.reduce((s,l)=>s+w[l],0);
     for(const x of X)for(const l of Y)coverage[x][l]++;
   }
   for(let x=0;x<a;x++)for(let l=0;l<b;l++)assert(coverage[x][l]===M[x][l],"literal partition mismatch");
   tested++;pairs+=a*b;rectangles+=out.length;maxCostRatio=Math.max(maxCostRatio,cost/((Pmass+Qmass)*a**(1/3)));
 }
 // Exhaustive small diagonal-free matrices, including empty/complete,
 // repeated types, transposes, and all single-label cases.
 for(let p=1;p<=3;p++)for(let q=1;q<=4;q++){
   for(let mask=0;mask<2**(p*q);mask++){const M=range(p).map(i=>range(q).map(j=>(mask>>>(i*q+j))&1));if(valid(M))partition(M,!!(mask&1));}
 }
 // Exhaustive canonical sample events on independent random wirings.
 for(let i=0;i<24;i++)canonical(wiring(randomMatrix(3+i%5,2+i%5)));
 // Deeper persistent hierarchies and highly skewed weights.
 for(let i=0;i<120;i++){const p=9+Math.floor(rng()*32),q=9+Math.floor(rng()*32);partition(randomMatrix(p,q),true);}
 // Dense old samples deliberately stress the old-wall gap correction,
 // independently of the probabilistic schedule used by the partition.
 for(let i=0;i<80;i++){
   const q=10+Math.floor(rng()*23),A=wiring(randomMatrix(7,q));
   const categories=range(q).map(()=>Math.floor(rng()*4));
   const H=range(3).map(k=>new Set(range(q).filter(l=>categories[l]<=k)));
   const D=H.map((_,k)=>decomp(A,H.slice(0,k+1),true));
   for(let k=1;k<D.length;k++)transition(A,H,k,D[k],D[k-1]);
 }
 return {tested,pairs,rectangles,canonicalCells,canonicalEvents,transitionCases,oldWallCharges,oldWallExtraCases,maxOldWallExtra,maxTransitionRatio,maxCostRatio,seed:"0x9e3779b9",status:"PASS"};
}
console.log(JSON.stringify(main(),null,2));
