// Exact exhaustive common-attachment C boundary-mode replay.
let cases=0,fallback=0,ordinary=0,free=0;
function assert(x,m){if(!x)throw Error(m)}
function compatible(type,label,target){return type===1||type===3||label===target}
for(let d=0;d<8;d++)for(let b=0;b<2;b++)for(let s=0;s<2;s++)for(let lt=0;lt<4;lt++)for(let rt=0;rt<4;rt++)for(let l=0;l<2;l++)for(let r=0;r<2;r++){
 const dm=d&1,dl=d>>1&1,dr=d>>2&1;
 let m,ext,paired,roots;
 if(!s){paired=1;m=l^1^dl;ext=0;roots=[0];free++}
 else{
  m=b^dm;const a=compatible(lt,m^1^dl,l),c=compatible(rt,m^1^dr,r);
  if(a||c){paired=a?1:0;ext=0;roots=[a?0:1];ordinary++}
  else{m^=1;paired=-1;ext=1;roots=[0,1];fallback++}
 }
 const atMiddle=m^dm;
 assert(!s&&!ext || s&&((atMiddle^b)===ext),"boundary");
 assert((paired>=0?1:0)+ext===1,"middle roots");
 for(const i of roots){let lab=m^1^(i?dr:dl);assert(compatible(i?rt:lt,lab,i?r:l),"reserved root incompatible")}
 assert(roots.length+(paired>=0?1:0)===2,"leaf roots");cases++;
}
console.log({cases,ordinary,fallback,free})
