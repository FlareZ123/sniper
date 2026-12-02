"use strict";
function multipartiteReplay(){
  function construct(parts){
    const a=parts.filter(t=>t===1).length,b=parts.filter(t=>t===2).length,c=parts.filter(t=>t>=3).length;
    const s=Math.min(b,Math.floor((a+2*b)/3)),n=parts.reduce((x,y)=>x+y,0);
    const blocks=[],cls=[];let off=0;
    for(let i=0;i<parts.length;i++){blocks.push(Array.from({length:parts[i]},(_,j)=>off+j));cls.push(...Array(parts[i]).fill(i));off+=parts[i];}
    const all=Array.from({length:n},(_,i)=>i),S=Array(n).fill(null),orders=[];
    const sponsors=blocks.filter(B=>B.length===2).slice(0,s),sp=new Set(sponsors.flat());
    const targets=blocks.filter(B=>B.length<=2&&!B.some(v=>sp.has(v))).flat().slice(0,s);
    if(targets.length!==s)throw Error("insufficient external targets");
    const ext=new Set(targets);
    function add(last){const z=new Set(last),row=[...all.filter(v=>!z.has(v)),...last];const rank=new Int32Array(n);row.forEach((v,i)=>rank[v]=i);orders.push(rank);return orders.length-1;}
    for(let j=0;j<s;j++){const [x,y]=sponsors[j],v=targets[j],i=add([v,x]),h=add([v,y]);S[x]=[i];S[y]=[h];S[v]=[i,h];}
    for(const B of blocks){
      if(B.some(v=>sp.has(v)))continue;
      if(B.length<=2){for(const v of B)if(!ext.has(v))S[v]=[add([v])];}
      else{const i=add(B),j=add(B.slice().reverse());for(const v of B)S[v]=[i,j];}
    }
    const K=a+2*b+2*c-s;
    if(orders.length!==K||S.some(x=>x===null))throw Error("wrong number of orders");
    let pairChecks=0,edgeChecks=0;
    for(let v=0;v<n;v++){
      const full=(1<<S[v].length)-1,A=all.map(w=>S[v].reduce((z,i,j)=>z|(orders[i][w]>orders[i][v]?1<<j:0),0));
      for(let w=0;w<n;w++)if(w!==v){if(A[w]===full)throw Error("lower vertex not excluded");pairChecks++;}
      for(let u=0;u<n;u++)for(let w=u+1;w<n;w++)if(u!==v&&w!==v&&cls[u]!==cls[w]){
        if((A[u]|A[w])===full)throw Error("edge not excluded "+JSON.stringify({parts,v,u,w}));edgeChecks++;
      }
    }
    return {K,pairChecks,edgeChecks};
  }
  let cases=0,pairs=0,edges=0;
  function go(rem,min,P){if(!rem){const z=construct(P);cases++;pairs+=z.pairChecks;edges+=z.edgeChecks;return;}
    for(let t=min;t<=rem;t++)go(rem-t,t,P.concat(t));}
  for(let n=1;n<=20;n++)go(n,1,[]);
  // Check both local accounting inequalities on all numerical possibilities
  // admitted by the terminal-block bounds, for small parameters.
  let localChecks=0;
  for(let t=1;t<=20;t++)for(let k=0;k<=20;k++)for(let x=0;x<=Math.floor(k/2);x++){
    if(t===1&&x>0)continue;
    let ymax=k===0?0:k===1?1:k===2&&x===1?Math.min(2,t):t;
    ymax=Math.min(ymax,t);
    for(let y=0;y<=ymax;y++){
      const d=t-y,s=Math.min(t,2)-k,b=t===2?1:0,w=t<=2?t:0;
      if(s>b+d-x||3*s>w+2*(d-x))throw Error("accounting violation "+JSON.stringify({t,k,x,y,d,s}));
      localChecks++;
    }
  }
  return {status:"PASS",cases,lowerPairChecks:pairs,nonincidentEdgeChecks:edges,localChecks};
}
console.log(JSON.stringify(multipartiteReplay(),null,2));
