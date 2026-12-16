// Agent 9 independent directed separator diagnostic. Run with Node.js.
function auditJoin(){
 const INF=1e9;
 function close(rows,s){let prev;do{prev=s;for(let i=0;i<rows.length;i++)if(s&(1<<i))s|=rows[i]}while(s!==prev);return s}
 function graph(n,mask){let bit=0;return Array.from({length:n},(_,i)=>{let r=1<<i;for(let j=0;j<n;j++)if(i!==j){if(mask&(1<<bit))r|=1<<j;bit++}return r})}
 function merge(a,b,k){const n=a.length+b.length-k;let r=Array.from({length:n},(_,i)=>1<<i);function add(g,offset){const mp=i=>i<k?i:i+offset;for(let i=0;i<g.length;i++)for(let j=0;j<g.length;j++)if(g[i]&(1<<j))r[mp(i)]|=1<<mp(j)}add(a,0);add(b,a.length-k);return r}
 function profile(g,k,w){const m=1<<k,A=m-1,I=((1<<g.length)-1)^A, f=Array.from({length:m},()=>Array(m).fill(INF));for(let s=0;s<(1<<(g.length-k));s++){let S=s<<k,p=close(g,S)&A,c=0;for(let j=k;j<g.length;j++)if(S&(1<<j))c+=w[j];for(let q=0;q<m;q++)if((close(g,S|q)&I)===I)f[p][q]=Math.min(f[p][q],c)}return f}
 function clip(f,k,cap){const beta=Math.min(...f.map(v=>v[(1<<k)-1]));return f.map(r=>r.map(c=>c<=beta+cap?c:INF))}
 function join(a,b,f,h,k){const m=1<<k,R=Array.from({length:k},(_,i)=>(close(a,1<<i)|close(b,1<<i))&(m-1));const j=Array.from({length:m},()=>Array(m).fill(INF));for(let p=0;p<m;p++)for(let u=0;u<m;u++)for(let q=0;q<m;q++){const p2=close(R,p|u),q2=close(R,p|u|q);if(f[p][q2]<INF&&h[u][q2]<INF)j[p2][q]=Math.min(j[p2][q],f[p][q2]+h[u][q2])}return j}
 function root(g,w){let ans=INF;for(let s=0;s<(1<<g.length);s++)if(close(g,s)===(1<<g.length)-1){let c=0;for(let i=0;i<w.length;i++)if(s&(1<<i))c+=w[i];ans=Math.min(ans,c)}return ans}
 function rootFrom(j,g,k,w){let ans=INF,m=1<<k,A=m-1;for(let q=0;q<m;q++){let c=0;for(let i=0;i<k;i++)if(q&(1<<i))c+=w[i];for(let p=0;p<m;p++)if((close(g,p|q)&A)===A)ans=Math.min(ans,j[p][q]+c)}return ans}
 let exact=0, random=0, clipped=0, cycle=0;const k=2, m=1<<k;
 for(let a=0;a<64;a++)for(let b=0;b<64;b++){const g=graph(3,a),h=graph(3,b),x=merge(g,h,k),f=profile(g,k,[1,1,1]),l=profile(h,k,[1,1,1]);const pred=join(g,h,f,l,k),actual=profile(x,k,[1,1,1,1]);if(JSON.stringify(pred)!==JSON.stringify(actual))throw Error("exact mismatch");exact++;if(pred[0][0]>=INF&&pred[0][1]<INF&&pred[0][2]<INF)cycle++}
 let state=777;function rnd(n){state=(Math.imul(state,1664525)+1013904223)>>>0;return state%n}
 for(let i=0;i<600;i++){
  const k=1+(rnd(11)%2),n=k+1+rnd(4),p=k+1+rnd(4);
  function rg(n){return Array.from({length:n},(_,i)=>{let r=1<<i;for(let j=0;j<n;j++)if(i!==j&&rnd(13)<4)r|=1<<j;return r})}
  const a=rg(n),b=rg(p),w=Array.from({length:n+p-k},()=>rnd(5)),x=merge(a,b,k),w1=w.slice(0,n),w2=w.slice(0,k).concat(w.slice(n)),cap=w.slice(0,k).reduce((x,y)=>x+y,0);
  const f=profile(a,k,w1),h=profile(b,k,w2),c=clip(f,k,cap),d=clip(h,k,cap);
  const j=join(a,b,c,d,k),full=join(a,b,f,h,k),truth=profile(x,k,w);
  if(JSON.stringify(full)!==JSON.stringify(truth))throw Error("random exact mismatch");
  const beta=z=>Math.min(...z.map(v=>v[(1<<k)-1]));
  if(beta(j)!==beta(truth))throw Error("baseline mismatch");
  if(rootFrom(j,x,k,w)!==root(x,w))throw Error("pruned root mismatch");
  if(JSON.stringify(c)!==JSON.stringify(f)||JSON.stringify(d)!==JSON.stringify(h))clipped++;
  random++;
 }
 return {exact,cycle,random,clipped};
}
console.log(JSON.stringify(auditJoin()));
