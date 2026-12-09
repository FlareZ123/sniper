"use strict";
function diagnostics(){
  function compare(a,b){for(let i=0;i<Math.min(a.length,b.length);i++)if(a[i]!==b[i])return a[i]-b[i];return a.length-b.length;}
  function subsets(K,r){const result=[];function go(s,T){if(T.length===r){result.push(T);return;}for(let i=s;i<=K-(r-T.length);i++)go(i+1,T.concat(i));}go(0,[]);return result;}
  function check(K,r,multi){
    const labels=Array.from({length:K},(_,i)=>({T:[i],a:i,B:[],type:"terminal"}));
    for(const T of subsets(K,r))for(const j of (multi?[0,2,3]:[r-1])){const a=T[j],B=T.filter(x=>x!==a);labels.push({T,a,B,type:j===0?"low":"high"});}
    function key(v,i){
      const {T,a,B,type}=v;
      if(type==="terminal")return T.includes(i)?[3]:[0];
      if(!T.includes(i))return [0];
      if(!multi){
        const b=[B[B.length-1],...B];
        if(a===i)return [2,...b.map(x=>-x)];
        return [1,...b,i===B[0]?a:-a];
      }
      const [l,m,h]=B,H=type==="high";
      if(a===i)return [2,H?1:0,H?-m:m,l,-h];
      const k=H?B.filter(x=>x>i).length:B.filter(x=>x<i).length;
      if(k===1)return [1,k,H?-2*l:-(a+l),H?0:1,H?-a:a,h];
      return [1,k,H?0:1,H?m:-m,...(H?[-l,a,h]:[a,-l,h])];
    }
    const n=labels.length,rs=Array.from({length:K},(_,i)=>{
      const keys=labels.map(v=>key(v,i));
      const order=Array.from({length:n},(_,j)=>j).sort((a,b)=>compare(keys[a],keys[b])||a-b);
      const rank=new Int32Array(n);order.forEach((v,j)=>rank[v]=j);return rank;
    });
    let count=0;
    for(let v=0;v<n;v++)for(let w=0;w<n;w++)if(v!==w){
      const a=labels[v],A=a.T.filter(i=>rs[i][w]>rs[i][v]);
      if(a.type==="terminal"?A.length>0:(A.length===r-1&&A.every(i=>i!==a.a))||A.length>=r||(A.length>=2&&A.includes(a.a)))throw Error(JSON.stringify({K,r,multi,v:a,w:labels[w],A}));
      count++;
    }
    return {K,r,n,count};
  }
  const three=[],simple=[];
  for(let K=1;K<=14;K++)three.push(check(K,4,true));
  for(let r=3;r<=8;r++)for(let K=r;K<=10;K++)simple.push(check(K,r,false));
  return {three,simple,threeChecks:three.reduce((s,x)=>s+x.count,0),simpleChecks:simple.reduce((s,x)=>s+x.count,0),status:"PASS"};
}
console.log(JSON.stringify(diagnostics(),null,2));
