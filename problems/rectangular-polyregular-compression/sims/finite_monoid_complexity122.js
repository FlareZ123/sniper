"use strict";
// Deterministic exact replay of the bounded-kernel PSPACE reduction.
function diagnostics(){
  let seed=8122331;
  function rng(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
  function check(x,msg){if(!x)throw Error(msg)}
  function wrapper(a,invert){ // valid codes 110(00|01)*; invert=true gives complement of valid-code language
    let N=a.n,dead=3+2*N,size=dead+1;
    let trans=Array.from({length:2},()=>Array(size).fill(dead));
    trans[1][0]=1;trans[1][1]=2;trans[0][2]=3+2*a.start;
    for(let q=0;q<N;q++){
      trans[0][3+2*q]=4+2*q;
      for(let x=0;x<2;x++)trans[x][4+2*q]=3+2*a.trans[x][q];
    }
    let final=Array(size).fill(false);
    if(invert){final.fill(true);for(let q=0;q<N;q++)final[3+2*q]=false}
    else for(let q=0;q<N;q++)final[3+2*q]=!a.final[q];
    return {n:size,start:0,trans,final};
  }
  function directIntersection(a){
    let states=[a.map(x=>x.start)],seen=new Set(states.map(x=>x.join(",")));
    for(let i=0;i<states.length;i++){
      if(states[i].every((q,j)=>a[j].final[q]))return true;
      for(let x=0;x<2;x++){
        let y=states[i].map((q,j)=>a[j].trans[x][q]),k=y.join(",");
        if(!seen.has(k)){seen.add(k);states.push(y)}
      }
    }return false;
  }
  const stat={instances:0,empty:0,nonempty:0,monoidElements:0,outerInversePairs:0,mutualInversePairs:0,nonregularSpecial:0,wordChecks:0,maxMonoid:0};
  const all2=[];
  for(let t=0;t<16;t++)for(let f=0;f<4;f++){
    all2.push({n:2,start:0,trans:[[t&1,(t>>1)&1],[(t>>2)&1,(t>>3)&1]],final:[!!(f&1),!!(f&2)]})
  }
  const cases=all2.map(a=>[a]);
  for(let j=0;j<90;j++)cases.push(Array.from({length:2+(j%3===0?1:0)},()=>all2[rng(all2.length)]));
  // Three-state cases with diverse transitions.
  for(let j=0;j<20;j++)cases.push(Array.from({length:2},()=>({n:3,start:rng(3),trans:Array.from({length:2},()=>Array.from({length:3},()=>rng(3))),final:Array.from({length:3},()=>!!rng(2))})));
  for(let a of cases){
    let nonempty=directIntersection(a);
    stat.instances++;stat[nonempty?"nonempty":"empty"]++;
    let aa=[wrapper({n:1,start:0,trans:[[0],[0]],final:[true]},true),...a.map(x=>wrapper(x,false))];
    let offsets=[],N=0;for(let x of aa){offsets.push(N);N+=x.n}
    let gens=Array.from({length:2},(_,s)=>aa.flatMap((x,k)=>x.trans[s].map(q=>q+offsets[k])));
    let starts=aa.map((x,k)=>offsets[k]+x.start),final=aa.flatMap(x=>x.final);
    let mul=(x,y)=>x.map(q=>y[q]),key=x=>x.join(","),id=Array.from({length:N},(_,i)=>i);
    let M=[id],seen=new Map([[key(id),0]]);
    for(let i=0;i<M.length;i++)for(let g of gens){let v=mul(M[i],g),k=key(v);if(!seen.has(k)){seen.set(k,M.length);M.push(v)}}
    let h=M.map(m=>starts.reduce((r,s)=>r+Number(final[m[s]]),0)),special=M.map(m=>!final[m[starts[0]]]);
    let tab=M.map(m=>M.map(n=>seen.get(key(mul(m,n)))));
    let E=true,R=true;
    stat.monoidElements+=M.length;stat.maxMonoid=Math.max(stat.maxMonoid,M.length);
    for(let m=0;m<M.length;m++){
      let any=false,regular=false;
      for(let n=0;n<M.length;n++)if(tab[tab[n][m]][n]===n){
        any=true;stat.outerInversePairs++;
        let f=tab[tab[m][n]][m];
        check(h[f]===1,"sandwich regular baseline");
        if(h[m]<h[f])E=false;
        if(f===m){regular=true;stat.mutualInversePairs++;if(h[m]!==h[n])R=false}
      }
      check(any,"outer inverse exists");
      if(special[m]){check(!regular,"special nonregular");stat.nonregularSpecial++}
    }
    check(R && E===!nonempty,"PSPACE reduction equivalence");
    for(let k=0;k<110;k++){
      let word=k<55?Array.from({length:k%14},()=>String(rng(2))).join(""):"110"+Array.from({length:k%8},()=>rng(2)?"01":"00").join("");
      let m=id;for(let b of word)m=mul(m,gens[Number(b)]);
      let want=1;
      if(/^110(?:0[01])*$/.test(word)){
        let decoded=word.slice(3).match(/../g)||[];
        want=a.reduce((n,x)=>{let q=x.start;for(let c of decoded)q=x.trans[Number(c[1])][q];return n+Number(!x.final[q]);},0)
      }
      check(starts.reduce((r,s)=>r+Number(final[m[s]]),0)===want,"compiled kernel");
      stat.wordChecks++;
    }
  }
  return stat;
}
console.log(JSON.stringify(diagnostics(),null,2));
