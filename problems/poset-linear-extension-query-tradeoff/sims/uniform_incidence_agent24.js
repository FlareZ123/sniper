"use strict";
// Polynomial constructions and two-terminal construction for complete uniform incidence.
function insist(x,m){if(!x)throw Error(m)}
function combinations(n,q){const out=[];function go(a,start){if(a.length===q){out.push(a);return}for(let i=start;i<=n-(q-a.length);i++)go([...a,i],i+1)}go([],0);return out}
function pop(x){let z=0;while(x){z+=x&1;x>>>=1}return z}
function lex(a,b){for(let i=0;i<a.length;i++){if(a[i]!==b[i])return a[i]-b[i]}return 0}
function polys(q,L,cubic){
 const s=cubic?2*q:q+1, d=cubic?4:3, p=[];
 function rec(a){if(a.length===d)p.push(a);else for(let i=0;i<L;i++)rec([...a,i])}rec([]);
 const val=(a,t)=>a.reduce((z,x)=>z*t+x,0), der=(a,t)=>a.slice(0,-1).reduce((z,x,i)=>z*t+x*(d-1-i),0);
 const orders=[], S=p.map(()=>[]);
 for(let t=0;t<s;t++){
   const vs=[...new Set(p.map(a=>val(a,t)))].sort((a,b)=>a-b);
   for(const y of vs){const id=orders.length;
     const order=p.map((_,i)=>i).sort((i,j)=>{
       const a=p[i],b=p[j], ma=val(a,t)===y,mb=val(b,t)===y;
       if(ma!==mb)return ma?1:-1;if(!ma)return i-j;
       if(!cubic)return der(a,t)-der(b,t)||lex(a,b);
       return t===0?-lex(a,b):(t**3*(a[0]-b[0])+a[3]-b[3])||lex(a,b)
     });
     orders.push(order);p.forEach((a,i)=>{if(val(a,t)===y)S[i].push(id)})
   }
 }
 return {orders,S,s};
}
function ranks(orders,n){return orders.map(o=>{const r=[];insist(o.length===n,"length");o.forEach((v,i)=>{r[v]=i});return r})}
function masks(orders,S){const n=S.length,rank=ranks(orders,n);return S.map((ss,v)=>Array.from({length:n},(_,w)=>ss.reduce((a,i,j)=>a|(rank[i][w]>rank[i][v]?1<<j:0),0)))}
function restrict(orders,S,n){return {orders:orders.map(o=>o.filter(v=>v<n)),S:S.slice(0,n)}}
function verify(q,orders,S,terminalMode=false){
 const n=S.length, rank=ranks(orders,n), E=combinations(n,q), M=masks(orders,S);
 const lookup=new Map(E.map((e,i)=>[e.join(","),i]));
 const F=orders.map((order,i)=>{
   const groups=Array.from({length:n},()=>[]);
   for(let j=0;j<E.length;j++){let v=E[j].reduce((v,w)=>rank[i][w]>rank[i][v]?w:v);groups[v].push(j)}
   const out=[];
   for(const v of order){
      out.push(v);
      const ix=S[v].indexOf(i);
      if(terminalMode){
        groups[v].sort((a,b)=>{
          const x=E[a],y=E[b],type=e=>v===e[0]?1:v===e[q-1]?2:0;
          return type(x)-type(y)||(type(x)===2?b-a:a-b)
        });
      }else if(ix>=0&&S[v].length>=2){
        const mask=j=>E[j].reduce((a,w)=>a|M[v][w],0);
        groups[v].sort((a,b)=>{
          const x=mask(a),y=mask(b);
          if(x!==y)return pop(y)-pop(x)||x-y;
          const free=S[v].map((_,k)=>k).filter(k=>!(x&(1<<k)));
          insist(free.length>=2,"two free orders");
          return ix===free[1]?b-a:a-b;
        });
      }
      out.push(...groups[v].map(j=>n+j));
   }return out
 });
 const R=ranks(F,n+E.length);
 let checks=0;
 for(let v=0;v<n;v++)for(let w=0;w<n+E.length;w++){
   const want=w===v||(w>=n&&E[w-n].includes(v));
   insist(S[v].every(i=>R[i][v]<=R[i][w])===want,"lower mismatch");checks++;
 }
 for(let j=0;j<E.length;j++){
    const e=E[j];let v=e.find(v=>S[v].length>=2);
    const T=terminalMode?[S[e[0]][0],S[e[q-1]][0]]:v!==undefined?S[v]:e.map(v=>S[v][0]);
    for(let w=0;w<n+E.length;w++){insist(T.every(i=>R[i][n+j]<=R[i][w])===(w===n+j),"upper mismatch");checks++}
 }
 return {n,K:orders.length,edges:E.length,checks}
}
let pairs=0;const runs=[];
for(let q=2;q<=8;q++)for(let L=2;L<=4;L++)for(const cubic of [false,true]){
 const {orders,S}=polys(q,L,cubic), M=masks(orders,S);
 for(let v=0;v<S.length;v++)for(let w=0;w<S.length;w++)if(v!==w){
   const a=M[v][w];insist(cubic?(!(a&1)?pop(a)<=2:a===1):pop(a)<=1,"pair mask");pairs++
 }
 if(L===2&&q<=6){const {orders:O,S:T}=restrict(orders,S,Math.min(S.length,q+3));runs.push({q,cubic,...verify(q,O,T)})}
}
for(let q=2;q<=8;q++){const n=q+3, orders=Array.from({length:n},(_,v)=>[...Array.from({length:n},(_,w)=>w).filter(w=>w!==v),v]);runs.push({q,terminal:true,...verify(q,orders,Array.from({length:n},(_,v)=>[v]),true)})}
console.log(JSON.stringify({pairs,runs,fullChecks:runs.reduce((a,r)=>a+r.checks,0)},null,2));
