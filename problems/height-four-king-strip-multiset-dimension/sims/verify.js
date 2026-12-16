function certificate(){
 const assert=(x,msg)=>{if(!x)throw Error(msg)};
 const V=65536,INF=1000000,pc=Array.from({length:16},(_,m)=>m.toString(2).replace(/0/g,'').length);
 const H=Array.from({length:3},(_,k)=>Array.from({length:16},(_,m)=>Array.from({length:4},(_,y)=>{
  let v=0;for(let z=0;z<4;z++)if(m&(1<<z))v+=1<<(5*Math.max(k,Math.abs(y-z)));return v;
 })));
 const good=new Uint8Array(16*V);let edges=0;
 for(let u=0;u<V;u++){
  let a=u>>12,b=u>>8&15,c=u>>4&15,d=u&15;
  let p=H[2][a].map((x,y)=>x+H[1][b][y]+H[0][c][y]+H[1][d][y]);
  for(let e=0;e<16;e++){
   const q=p.map((x,y)=>x+H[2][e][y]);
   if(new Set(q).size===4){good[u*16+e]=1;edges++;}
  }
 }
 assert(edges===844416,'transition count');
 const accept=u=>good[16*u]&&good[16*((u<<4)&65535)];
 let d=new Int32Array(V).fill(INF),c=new Uint8Array(V),c1=new Uint8Array(V);
 for(let a=0;a<16;a++)for(let b=0;b<16;b++){d[16*a+b]=pc[a]+pc[b];c[16*a+b]=1;}
 let snap,rows=[];
 for(let n=2;n<=12;n++){
  let best=INF;for(let u=0;u<V;u++)if(accept(u))best=Math.min(best,d[u]);
  let z=0,z1=0;
  for(let u=0;u<V;u++)if(accept(u)){
   if(d[u]===best){z=Math.min(3,z+c[u]);z1=Math.min(3,z1+c1[u]);}
   else if(d[u]===best+1)z1=Math.min(3,z1+c[u]);
  }
  rows.push([n,best,z,z1]);
  if(n===9)snap=[d.slice(),c.slice(),c1.slice()];
  if(n===12){
   for(let u=0;u<V;u++){
    assert(d[u]===(snap[0][u]===INF?INF:snap[0][u]+1),'period min '+u);
    assert(c[u]===snap[1][u]&&c1[u]===snap[2][u],'period count '+u);
   }
   break;
  }
  const nd=new Int32Array(V).fill(INF),nc=new Uint8Array(V),nc1=new Uint8Array(V);
  for(let u=0;u<V;u++)if(d[u]<INF){
   let v0=(u<<4)&65535;
   for(let e=0;e<16;e++)if(good[16*u+e]){
    let v=v0|e;nd[v]=Math.min(nd[v],d[u]+pc[e]);
   }
  }
  for(let u=0;u<V;u++)if(d[u]<INF){
   let v0=(u<<4)&65535;
   for(let e=0;e<16;e++)if(good[16*u+e]){
    let v=v0|e,delta=d[u]+pc[e]-nd[v];
    if(delta===0){nc[v]=Math.min(3,nc[v]+c[u]);nc1[v]=Math.min(3,nc1[v]+c1[u]);}
    else if(delta===1)nc1[v]=Math.min(3,nc1[v]+c[u]);
   }
  }
  d=nd;c=nc;c1=nc1;
 }
 assert(JSON.stringify(rows.slice(2))===JSON.stringify([[4,2,2,0],[5,3,3,3],[6,4,3,3],[7,3,2,0],[8,4,3,3],[9,5,3,3],[10,4,2,0],[11,5,3,3],[12,6,3,3]]),'terminal rows');
 const Sfrom=w=>w.flatMap((m,x)=>Array.from({length:4},(_,y)=>y).filter(y=>m&(1<<y)).map(y=>[x,y]));
 function global(n,S){
  const set=new Set();
  for(let x=0;x<n;x++)for(let y=0;y<4;y++){
   let p=S.map(([a,b])=>Math.max(Math.abs(x-a),Math.abs(y-b))).sort((a,b)=>a-b).join(',');
   if(set.has(p))return false;set.add(p);
  }return true;
 }
 function pattern(n){
  let k=Math.floor(n/3),r=n%3,w=Array(n).fill(0);
  if(r===1){
   w[1]=1;w[2]=9;
   for(let j=1;j<=k;j++)w[3*j]=j%2?1:8;
  }else{
   let jmax=r===0?k-1:k;
   for(let j=0;j<=jmax;j++)w[3*j]=j%2?8:1;
   let q=3*jmax;w[q+1]=jmax%2?2:1;
   if(r===0)w[q+2]=1;
  }
  return w;
 }
 for(let n=9;n<=100;n++){
  let w=pattern(n),S=Sfrom(w);
  assert(S.length===Math.floor(n/3)+2+(n%3===1?1:0),'size '+n);
  assert(global(n,S),'upper '+n);
 }
 // Complete small cases via exact base-8 encoded histograms, valid since
 // k<=6 and distances <=7. Enumerate all subsets of each smaller size.
 const small=[];
 for(let n=4;n<=8;n++){
  const N=4*n,W=Array.from({length:N},(_,s)=>Array.from({length:N},(_,v)=>1<<(3*Math.max(Math.abs((s>>2)-(v>>2)),Math.abs((s&3)-(v&3))))));
  const h=new Int32Array(N);let witness=[];
  function dfs(start,left,selected){
   if(!left){if(new Set(h).size!==N)return false;witness=selected.slice();return true;}
   for(let s=start;s<=N-left;s++){
    for(let v=0;v<N;v++)h[v]+=W[s][v];
    selected.push(s);
    if(dfs(s+1,left-1,selected))return true;
    selected.pop();for(let v=0;v<N;v++)h[v]-=W[s][v];
   }return false;
  }
  let min;
  for(let k=1;k<=6;k++){h.fill(0);if(dfs(0,k,[])){min=k;break;}}
  assert(min===(n===4?6:5),'small '+n);
  assert(global(n,witness.map(s=>[s>>2,s&3])),'small witness');
  small.push([n,min,witness.map(s=>[s>>2,s&3])]);
 }
 return {edges,rows,period:'state n=12 is n=9 plus one cost, same saturated counts',small,upperSanity:'n=9..100'};
}
console.log(JSON.stringify(certificate(),null,2));
