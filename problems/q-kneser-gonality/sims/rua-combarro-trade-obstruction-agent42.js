"use strict";
/* Exact finite obstruction, Agent42. Run with Node.js; no dependencies.
Source matrices: Rúa–Combarro, arXiv:2504.03033v1, Section2, pp2–3.
Each array is a matrix encoded as seven 7-bit columns, least significant coordinate first. */
const BASE=[[1,2,4,8,16,32,64],[2,4,3,24,8,120,40],[4,3,6,112,56,96,32],[8,32,48,99,71,50,108],[16,64,88,68,35,110,90],[32,16,112,91,54,121,81],[64,24,56,53,107,80,41]];

function app(cols,x){let y=0;for(let j=0;j<cols.length;j++)if((x>>j)&1)y^=cols[j];return y}
function transpose(cols){return cols.map((_,j)=>cols.reduce((a,c,i)=>a|(((c>>j)&1)<<i),0))}
function basis(vectors){const p=Array(7).fill(0);for(let v of vectors){for(let i=6;i>=0;i--)if(v&(1<<i)){if(p[i])v^=p[i];else{p[i]=v;break}}}for(let i=0;i<7;i++)if(p[i])for(let j=i+1;j<7;j++)if(p[j]&(1<<i))p[j]^=p[i];return p.filter(Boolean)}
function inv(cols){const aug=cols.map((c,i)=>c|(1<<(7+i)));const b=Array(7).fill(0);for(let v of aug){for(let i=6;i>=0;i--)if(v&(1<<i)){if(b[i])v^=b[i];else{b[i]=v;break}}}if(b.some(x=>!x))return null;for(let i=0;i<7;i++)for(let j=i+1;j<7;j++)if(b[j]&(1<<i))b[j]^=b[i];return b.map(x=>x>>7)}
function linSpace(base){return Array.from({length:128},(_,a)=>base[0].map((_,j)=>base.reduce((x,b,i)=>x^(((a>>i)&1)?b[j]:0),0)))}


function encode(b){return b.reduce((x,v,i)=>x|(v<<(7*i)),0)}
function decode(key,r){return Array.from({length:r},(_,i)=>(key>>(7*i))&127)}
function span(b){const s=[0];for(const x of b){const n=s.length;for(let i=0;i<n;i++)s.push(s[i]^x)}return s}
function spaces(r){const out=[];function piv(a,last){if(a.length===r){const free=[];for(let i=0;i<r;i++)for(let j=0;j<a[i];j++)if(!a.includes(j))free.push([i,j]);for(let m=0;m<(1<<free.length);m++){const b=a.map(p=>1<<p);for(let t=0;t<free.length;t++)if((m>>t)&1)b[free[t][0]]|=1<<free[t][1];out.push(b)}return}for(let p=last+1;p<7;p++)piv(a.concat(p),p)}piv([],-1);return out}
function superTable(f,three){const table=new Map();for(const b of three){const w=span(b),seen=new Uint8Array(128);for(const x of w)seen[x]=1;const four=[];for(let v=1;v<128;v++)if(!seen[v]){four.push(encode(f.basis([...b,v])));for(const x of w)seen[v^x]=1}if(four.length!==15)throw Error("bad super count");table.set(encode(b),four)}return table}
function starSearch(f,base,three,supers){
 const mats=f.linSpace(base),evaluation=mats.map(m=>Array.from({length:128},(_,x)=>f.app(m,x)));
 if(mats.slice(1).some(m=>!f.inv(m)))throw Error("not division");
 const found=[];let max=0;
 for(const C of three){const counts=new Map();for(let a=1;a<128;a++){const img=f.basis(C.map(x=>evaluation[a][x]));if(img.length!==3)throw Error("image rank");
  for(const key of supers.get(encode(img))){const v=(counts.get(key)||0)+1;counts.set(key,v);if(v>max)max=v;if(v>15)throw Error("dimension bound");if(v===15)found.push({C:C.slice(),A0:decode(key,4)});}
 }}
 for(const s of found){const aset=new Set(span(s.A0)),params=[];for(let a=1;a<128;a++)if(s.C.every(c=>aset.has(evaluation[a][c])))params.push(a);s.P0=f.basis(params);if(params.length!==15||s.P0.length!==4)throw Error("P0 not dimension4");}
 return {starCount:found.length,max,stars:found};
}


function checkRuaCombarroTrades(includeStars=false) {
 const f={app,transpose,basis,inv,linSpace},g={encode,decode,span,spaces,superTable,starSearch};
 function assert(ok,msg){if(!ok)throw Error(msg)}
 function perp(b){
  return basis(Array.from({length:128},(_,x)=>x).filter(x=>b.every(y=>{
   let z=x&y,p=0;while(z){p^=1;z&=z-1}return !p;
  })));
 }
 const three=spaces(3);
 assert(three.length===11811 && new Set(three.map(encode)).size===11811,"all three-spaces");
 const supers=superTable(f,three);
 const opposite=BASE[0].map((_,i)=>BASE.map(m=>m[i]));
 const dual=BASE[0].map((_,i)=>BASE.map(m=>transpose(m)[i]));
 const stats=[],starCertificates=[];
 for(const [name,base] of [["original",BASE],["opposite",opposite],["dual",dual]]){
  const census=starSearch(f,base,three,supers);
  assert(census.starCount===8,"eight sharp-star triples for "+name);
  for(const tr of [false,true]){
   const ms=linSpace(tr?base.map(transpose):base);
   const inverse=ms.map((m,i)=>i?inv(m):null);
   assert(inverse.slice(1).every(Boolean),"all nonzero combinations nonsingular");
   for(let a=1;a<128;a++)for(let j=0;j<7;j++)
    assert(app(ms[a],app(inverse[a],1<<j))===(1<<j),"inverse identity");
   let cases=0;const histogram={};
   const stars=census.stars.map(s=>({
    C:tr?perp(s.A0):s.C,
    A0:tr?perp(s.C):s.A0,
    P0:s.P0
   }));
   for(const s of stars){
    const C=s.C,A0=s.A0,P0=span(s.P0),pset=new Set(P0),aset=new Set(span(A0));
    assert(C.length===3 && A0.length===4 && s.P0.length===4,"triple dimensions");
    assert(P0.every(z=>C.every(c=>aset.has(app(ms[z],c)))),"zero tensor restriction");
    /* Directly confirm this P0 is the full parameter subspace for C,A0. */
    const exact=[];
    for(let a=0;a<128;a++)if(C.every(c=>aset.has(app(ms[a],c))))exact.push(a);
    assert(exact.length===16 && exact.every(a=>pset.has(a)),"complete parameter subspace");
    for(let p=1;p<128;p++)if(!pset.has(p)){
     const vectors=[];
     for(const z of P0)if(z)for(const c of C)
      vectors.push(app(inverse[z],app(ms[p],c))^c);
     const W=basis(vectors),rank=W.length,intersection=rank+3-basis(W.concat(C)).length;
     const key=rank+"/"+intersection;histogram[key]=(histogram[key]||0)+1;
     assert(rank===7 && intersection===3,"trade not excluded");
     cases++;
    }
   }
   assert(cases===896,"all outside parameters");
   stats.push({space:name,transpose:tr,sharpStarTriples:stars.length,parameterCases:cases,
    WrankAndIntersectionHistogram:histogram});
   if(includeStars)starCertificates.push({space:name,transpose:tr,stars});
  }
 }
 assert(stats.reduce((s,x)=>s+x.parameterCases,0)===5376,"total trade cases");
 const answer={status:"PASS",threeSpacesExaminedPerPlacement:three.length,
  tensorPlacements:6,sharpStarTriplesPerPlacement:8,totalParameterCases:5376,
  successfulTrades:0,allWdimensions:7,stats};
 if(includeStars)answer.starCertificates=starCertificates;
 return answer;
}
if(typeof module !== "undefined"){
 module.exports={checkRuaCombarroTrades};
 if(require.main===module)
  console.log(JSON.stringify(checkRuaCombarroTrades(process.argv.includes("--stars")),null,2));
}
