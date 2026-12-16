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

 // Exact conditional-expectation implementation for positive integer weights.
 // All probability numerators and objective coefficients are BigInt.
 const min=(a,b)=>a<b?a:b;
 const mass=(ls,w)=>[...ls].reduce((s,l)=>s+w[l],0n);
 const stats={matrices:0,pairs:0,rectangles:0,terms:0,choiceChecks:0,
              directObjectiveChecks:0,oldWallProductTerms:0,maxCostRatio:0};
 class Objective{
   constructor(probs){
     this.probs=probs;this.n=probs.length;this.L=probs[0].length;
     this.den=probs[0].reduce((s,x)=>s+x,0n);
     this.pre=probs.map(row=>{const p=[0n];for(const x of row)p.push(p[p.length-1]+x);assert(p[p.length-1]===this.den,"unequal denominator");return p;});
     this.pow=[1n];for(let i=0;i<this.n;i++)this.pow.push(this.pow[i]*this.den);
     this.terms=new Map();
   }
   add(coeff,req=[]){
     if(coeff===0n)return;assert(coeff>0n,"negative majorant term");
     const m=new Map();
     for(const [l,lo0,hi0] of req){
       const [p,q]=m.get(l)||[0,this.L-1],lo=Math.max(p,lo0),hi=Math.min(q,hi0);
       if(lo>hi)return;m.set(l,[lo,hi]);
     }
     const R=[];
     for(const [l,[lo,hi]] of [...m].sort((a,b)=>a[0]-b[0])){
       const z=this.pre[l][hi+1]-this.pre[l][lo];if(z===0n)return;
       if(lo!==0||hi!==this.L-1)R.push([l,lo,hi,z]);
     }
     const k=R.map(r=>r.slice(0,3).join(",")).join(";");
     const old=this.terms.get(k);if(old)old.c+=coeff;else this.terms.set(k,{c:coeff,R});
   }
   num(fixed){
     const nfree=fixed.reduce((s,c)=>s+ +(c<0),0);let total=0n;
     outer:for(const {c,R} of this.terms.values()){
       let value=c,m=0;
       for(const [l,lo,hi,z] of R){
         if(fixed[l]<0){value*=z;m++;}
         else if(fixed[l]<lo||fixed[l]>hi)continue outer;
       }
       total+=value*this.pow[nfree-m];
     }
     return total;
   }
   choose(){
     const f=Array(this.n).fill(-1),initial=this.num(f);let prev=initial;
     for(let l=0;l<this.n;l++){
       let best=null,bc=-1,avg=0n;
       for(let c=0;c<this.L;c++)if(this.probs[l][c]>0n){
         f[l]=c;const v=this.num(f);avg+=this.probs[l][c]*v;
         if(best===null||v<best){best=v;bc=c;}
       }
       assert(avg===prev,"conditional expectation average identity");
       assert(best*this.den<=prev,"greedy increased expectation");
       f[l]=bc;prev=best;stats.choiceChecks++;
     }
     stats.terms+=this.terms.size;
     return {f,score:prev,initial};
   }
   randomAssignment(){
     return this.probs.map(row=>{let v=rng()*Number(this.den);for(let c=0;c<row.length;c++){v-=Number(row[c]);if(v<0)return c;}return row.length-1;});
   }
 }
 function probsFromThresholds(thresholds,den){
   let last=0n;const ps=[];for(const x of thresholds){assert(x>=last&&x<=den,"nonmonotone rate");ps.push(x-last);last=x;}ps.push(den-last);return ps;
 }
 function rates(a){const rs=[1];while(rs[rs.length-1]**3<a)rs.push(rs[rs.length-1]*2);return rs;}
 function capN(a){let N=1;while(N<a)N*=4;return N;}
 function samples(f,rs){return rs.map((_,k)=>new Set(range(f.length).filter(l=>f[l]<=k)));}
 function candidates(A,w){
   const out=new Map(),q=A.q;
   function add(S){
     const D=decomp(A,[new Set(S)],false);
     for(const c of D.cells){
       const k=cellKey(c);if(out.has(k))continue;
       const defs=new Set();if(c.b>=0)defs.add(c.b);if(c.t>=0)defs.add(c.t);
       if(c.left>=0)A.events[c.left].forEach(l=>defs.add(l));
       if(c.right<A.events.length)A.events[c.right].forEach(l=>defs.add(l));
       const X=[...c.X],W=mass(X,w);
       out.set(k,{D:[...defs],X,W,m:c.marks.length});
     }
   }
   function visit(S,i){add(S);if(S.length===6)return;for(let l=i;l<q;l++)visit([...S,l],l+1);}
   visit([],0);return [...out.values()];
 }
 function buildPrimal(A,w,rs,N){
   const Q=mass(range(A.q),w),L=rs.length+1,K=rs.length-1;
   const ps=w.map(v=>probsFromThresholds(rs.map(r=>min(Q,BigInt(r)*v)),Q));
   const obj=new Objective(ps),nb=BigInt(N),cs=candidates(A,w);
   const inc=(l,k)=>[l,0,k],exc=(l,k)=>[l,k+1,L-1];
   const event=(c,k)=>[...c.D.map(l=>inc(l,k)),...c.X.map(l=>exc(l,k))];
   function square(c,ls,k,req){
     obj.add(c,req);for(const l of ls)obj.add(3n*c,[...req,inc(l,k)]);
     for(let i=0;i<ls.length;i++)for(let j=i+1;j<ls.length;j++)obj.add(2n*c,[...req,inc(ls[i],k),inc(ls[j],k)]);
   }
   for(let k=0;k<=K;k++){
     obj.add(nb*Q*BigInt(k+2));
     for(let j=0;j<=k;j++)for(let l=0;l<A.q;l++)obj.add(nb*Q,[inc(l,j)]);
     if(k===0)square(nb*Q,range(A.q),0,[]);
     else for(const c of cs)if(c.W)square(nb*c.W,c.X,k,event(c,k-1));
     const capFactor=BigInt(rs[k]**2);
     if(k===0)obj.add(capFactor*BigInt(A.p)*Q);
     for(const c of cs)if(c.m&&c.W){
       const coef=capFactor*BigInt(c.m)*c.W;
       obj.add(coef,event(c,k));if(k>0)obj.add(coef,event(c,k-1));
     }
     for(let j=0;j<=k-2;j++)for(let e=0;e<A.events.length;e++){
       const [a,b]=A.events[e],perm=A.slabs[e],i=perm.indexOf(a);
       for(let Lp=0;Lp<A.q;Lp++){
         if(Lp===i||Lp===i+1)continue;
         const l=perm[Lp],oldInterval=Lp<i?perm.slice(Lp,i):perm.slice(i+2,Lp+1);
         const req=[inc(a,j),inc(b,j),...oldInterval.map(y=>exc(y,j)),exc(l,k-1)];
         obj.add(nb*w[l],req);stats.oldWallProductTerms++;
         for(let hp=0;hp<A.q;hp++){
           const h=perm[hp],gap=perm.slice(Math.min(Lp,hp),Math.max(Lp,hp)+1);
           obj.add(nb*w[l],[...req,inc(h,k),...gap.map(y=>exc(y,k-1))]);stats.oldWallProductTerms++;
         }
       }
     }
   }
   return obj;
 }
 function directPhi(A,w,rs,N,f){
   const H=samples(f,rs),Os=H.map(S=>decomp(A,[S],false)),Q=mass(range(A.q),w),nb=BigInt(N);
   let lastF=BigInt(A.p)*Q,z=0n,sum=0n;
   for(let k=0;k<rs.length;k++){
     const T=H[k],S=k?H[k-1]:new Set();z+=BigInt(T.size+1);
     const Z=Q*(1n+z),F=Os[k].cells.reduce((s,c)=>s+BigInt(c.marks.length)*mass(c.X,w),0n);
     let B=k===0?Q*BigInt((1+T.size)**2):Os[k-1].cells.reduce((s,c)=>s+mass(c.X,w)*BigInt((1+[...c.X].filter(l=>T.has(l)).length)**2),0n);
     let G=0n;
     for(let j=0;j<=k-2;j++)for(let e=0;e<A.events.length;e++){
       const R=H[j],[a,b]=A.events[e];if(!R.has(a)||!R.has(b))continue;
       const perm=A.slabs[e],i=perm.indexOf(a);let lo=i-1,hi=i+2;
       while(lo>=0&&!R.has(perm[lo]))lo--;while(hi<A.q&&!R.has(perm[hi]))hi++;
       for(let lp=lo+1;lp<hi;lp++){const l=perm[lp];if(S.has(l))continue;
         let slo=lp-1,shi=lp+1;while(slo>=0&&!S.has(perm[slo]))slo--;while(shi<A.q&&!S.has(perm[shi]))shi++;
         G+=w[l]*BigInt(1+perm.slice(slo+1,shi).filter(h=>T.has(h)).length);
       }
     }
     sum+=nb*(Z+B+G)+BigInt(rs[k]**2)*(F+lastF);lastF=F;
   }
   return sum;
 }
 function makeTree(A,rs,N,f){
   const H=samples(f,rs),Ds=H.map((_,k)=>decomp(A,H.slice(0,k+1),true));
   const rootD=decomp(A,[new Set()],true),parents=Ds.map((D,k)=>parentMap(A,D,k?Ds[k-1]:rootD));
   const order=[];
   function dfs(k,id){const c=Ds[k].cells[id];if(!c.marks.length)return;if(k===Ds.length-1){order.push(...c.marks);return;}
     for(const d of Ds[k+1].cells)if(parents[k+1][d.id]===id&&d.marks.length)dfs(k+1,d.id);}
   for(const c of Ds[0].cells)dfs(0,c.id);
   assert(order.length===A.p&&new Set(order).size===A.p,"bad DFS");
   const idx=Array(A.p);order.forEach((x,i)=>idx[x]=i);
   const root={P:range(A.p),X:new Set(range(A.q)),h:Array(A.p).fill(-1),level:-1};
   let previous=[root],prevOf=Array(A.p).fill(0);const levels=[];
   for(let k=0;k<rs.length;k++){
     const cap=N/rs[k]**2,groups=[],byKey=new Map(),of=Array(A.p);
     for(const x of order){const c=Ds[k].markCell[x],bin=Math.floor(idx[x]/cap),key=c+"/"+bin;let V=byKey.get(key);
       if(V===undefined){V=groups.length;byKey.set(key,V);const par=previous[prevOf[x]];groups.push({P:[],X:Ds[k].cells[c].X,parent:par,h:par.h.slice(),level:k});}
       groups[V].P.push(x);of[x]=V;assert(groups[V].parent===previous[prevOf[x]],"non-nested bin");groups[V].h[x]=k;
     }
     for(const V of groups)assert(V.P.length<=cap&&[...V.X].every(l=>V.parent.X.has(l)),"bad group");
     levels.push(groups);previous=groups;prevOf=of;
   }
   return {root,levels};
 }
 function buildDual(B,u,rs,tree){
   const a=B.q,L=rs.length+1,den=BigInt(a),ps=range(a).map(()=>probsFromThresholds(rs.map(r=>min(den,BigInt(r**3))),den));
   const obj=new Objective(ps),cr=Array.from({length:a},()=>Array(a).fill(-1));
   B.events.forEach(([i,j],e)=>{cr[i][j]=cr[j][i]=e;});
   const inc=(l,h)=>[l,0,h],exc=(l,h)=>[l,h+1,L-1];
   for(const level of tree.levels)for(const V of level)for(const x of V.P){
     const S=V.parent.h,T=V.h,c=u[x];obj.add(5n*c);
     for(let y=0;y<a;y++){obj.add(c,[inc(y,S[y])]);obj.add(4n*c,[inc(y,T[y])]);}
     for(let e=0;e<B.events.length;e++){
       const [i,j]=B.events[e];if(i===x||j===x)continue;
       const pos=B.slabs[e].indexOf(i),lower=[],upper=[];
       for(let y=0;y<a;y++)if(y!==i&&y!==j&&y!==x){
         const want=B.slabs[e].indexOf(y)<pos,initial=y<x;
         (want===initial?upper:lower).push(y);
       }
       const base=[inc(i,T[i]),inc(j,T[j]),exc(x,S[x])];
       obj.add(4n*c,[...base,...lower.map(y=>exc(y,S[y]))]);
       for(const z of lower){
         const req=[...base,inc(z,S[z]),...lower.filter(y=>cr[x][y]>cr[x][z]).map(y=>exc(y,S[y])),
                    ...upper.filter(y=>cr[x][y]<=cr[x][z]).map(y=>exc(y,S[y]))];
         obj.add(4n*c,req);
       }
     }
   }
   return obj;
 }
 function setDual(B,tree,f){
   tree.root.sample=new Set();tree.root.F=signFaces(B,tree.root.sample);
   for(const level of tree.levels)for(const V of level){
     V.sample=new Set(range(B.q).filter(y=>f[y]<=V.h[y]));
     V.F=signFaces(B,V.sample);
   }
 }
 function directPsi(B,u,tree,f){
   setDual(B,tree,f);let total=0n;
   for(const level of tree.levels)for(const V of level)for(const x of V.P){
     const S=V.parent.sample,T=V.sample;let count=0;
     if(!S.has(x))for(let e=0;e<B.events.length;e++){
       const [i,j]=B.events[e];if(i===x||j===x||!T.has(i)||!T.has(j))continue;
       const pos=B.slabs[e].indexOf(i);
       const ev=V.parent.F.faces.some(F=>F.X.has(x)&&[...S].every(y=>y===i||y===j||F.below.has(y)===(B.slabs[e].indexOf(y)<pos)));
       if(ev)count++;
     }
     total+=u[x]*BigInt(1+S.size+4*(1+T.size+count));
   }
   return total;
 }
 function outputPartition(M,u,w,tree){
   const out=[];const emit=(X,Y)=>{if(X.length&&Y.length)out.push([X,Y]);};
   for(const level of tree.levels)for(const V of level){
     const H=V.parent;
     for(const h of H.F.faces){
       const X=V.P.filter(x=>h.X.has(x)),Y=[...H.X].filter(l=>H.F.markFace[l]===h.id&&!V.X.has(l)&&M[V.P[0]][l]===1);
       emit(X,Y);
     }
     for(const g of V.F.faces){
       const h=H.F.faces[faceParent(V.F,H.F,g.id)],Y=[...V.X].filter(l=>V.F.markFace[l]===g.id);
       if(Y.length)emit(V.P.filter(x=>h.X.has(x)&&!g.X.has(x)&&M[x][Y[0]]===1),Y);
     }
   }
   const coverage=Array.from({length:M.length},()=>Array(M[0].length).fill(0));let P=0n,Q=0n;
   for(const [X,Y] of out){P+=mass(X,u);Q+=mass(Y,w);for(const x of X)for(const y of Y)coverage[x][y]++;}
   for(let x=0;x<M.length;x++)for(let l=0;l<M[0].length;l++)assert(coverage[x][l]===M[x][l],"deterministic partition mismatch");
   return {P,Q,out};
 }
 function test(M,weighted){
   if(M.length>M[0].length)M=transpose(M);
   const A=wiring(M),B=wiring(transpose(M)),rs=rates(A.p),N=capN(A.p);
   const u=range(A.p).map(()=>weighted?1n<<BigInt(Math.floor(rng()*9)):1n),
         w=range(A.q).map(()=>weighted?1n<<BigInt(Math.floor(rng()*9)):1n);
   const primal=buildPrimal(A,w,rs,N);
   for(let i=0;i<2;i++){const f=primal.randomAssignment();assert(primal.num(f)===directPhi(A,w,rs,N,f),"primal product expansion mismatch");stats.directObjectiveChecks++;}
   const pc=primal.choose();assert(pc.score===directPhi(A,w,rs,N,pc.f),"selected primal mismatch");stats.directObjectiveChecks++;
   const tree=makeTree(A,rs,N,pc.f),dual=buildDual(B,u,rs,tree);
   for(let i=0;i<2;i++){const f=dual.randomAssignment();assert(dual.num(f)===directPsi(B,u,tree,f),"dual product expansion mismatch");stats.directObjectiveChecks++;}
   const dc=dual.choose();assert(dc.score===directPsi(B,u,tree,dc.f),"selected dual mismatch");stats.directObjectiveChecks++;
   const part=outputPartition(M,u,w,tree);
   assert(part.P<=dc.score,"point majorant failed");
   assert(part.Q*BigInt(N)<=32n*pc.score,"wire majorant failed");
   stats.matrices++;stats.pairs+=A.p*A.q;stats.rectangles+=part.out.length;
   stats.maxCostRatio=Math.max(stats.maxCostRatio,Number(part.P+part.Q)/(Number(mass(range(A.p),u)+mass(range(A.q),w))*A.p**(1/3)));
 }
 // All finite scores and conditional-average identities are exact BigInt.
 for(let mask=0;mask<16;mask++){const M=range(2).map(i=>range(2).map(j=>(mask>>>(2*i+j))&1));if(valid(M))test(M,!!(mask&1));}
 for(let i=0;i<14;i++)test(randomMatrix(3+i%3,3+i%4),true);
 // a>=9 activates the nontrivial old-wall product-event expansion.
 test(randomMatrix(9,9),false);test(randomMatrix(9,10),true);
 return {...stats,seed:"0x9e3779b9",status:"PASS"};
}
console.log(JSON.stringify(main(),null,2));
