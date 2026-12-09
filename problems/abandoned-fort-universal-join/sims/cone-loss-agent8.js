// Agent 8, 2026-12-02. Standalone exact regression; run node cone-loss-agent8.js.
function runChecks(){
  function pop(x){let k=0;while(x){x&=x-1;k++}return k}
  function graph(n,mask){let N=Array(n).fill(0),j=0;for(let a=0;a<n;a++)for(let b=a+1;b<n;b++,j++)if(Math.floor(mask/2**j)%2){N[a]|=1<<b;N[b]|=1<<a}return N}
  function cone(N){let n=N.length,V=(1<<n)-1;return [...N.map(x=>x|1<<n),V]}
  function comp(N){let V=(1<<N.length)-1;return N.map((x,i)=>V^(x|1<<i))}
  function components(N){let rem=(1<<N.length)-1,out=[];while(rem){let m=rem&-rem,old;do{old=m;for(let i=0;i<N.length;i++)if(m>>i&1)m|=N[i]}while(old!==m);out.push(m);rem^=m}return out}
  function sub(N,m){let v=[];for(let i=0;i<N.length;i++)if(m>>i&1)v.push(i);return v.map(i=>v.reduce((a,j,k)=>a|((N[i]>>j&1)<<k),0))}
  function stats(N){let n=N.length,V=(1<<n)-1,C=new Int32Array(V+1),q=-1,q0=-1,aband=false,gamma=n;for(let s=V;s>=0;s--){let w=V^s,f=0,dom=true;for(let i=0;i<n;i++){if(s>>i&1){let a=N[i]&w;if(a&&!(a&(a-1))){f=a;break}}}C[s]=f?C[s|f]:s;for(let i=0;i<n;i++)if(!(s>>i&1)&&!(N[i]&s)){dom=false;break}if(dom)gamma=Math.min(gamma,pop(s))}
  for(let s=0;s<=V;s++){let k=pop(s),omits=n===0||!(s>>(n-1)&1);if(k<q&&(!omits||k<=q0))continue;let ok=true;for(let i=0;i<n;i++)if((s>>i&1)&&(C[s^(1<<i)]>>i&1)){ok=false;break}if(ok){if(omits)q0=Math.max(q0,k);if(k>=q){if(k>q){q=k;aband=false}aband||=C[s]!==V}}}
  return {q,q0,aband,gamma}}
  function types(C){return components(C).map(m=>{let A=sub(C,m),n=A.length,V=(1<<n)-1;let clique=A.every(x=>pop(x)===n-1),biclique=false;if(n>=2){let R=A[0],L=V^R;biclique=R!==0&&A.every((x,i)=>x===((L>>i&1)?R:L))}let centers=A.map((x,i)=>pop(x)>1?i:-1).filter(i=>i>=0);let ds=centers.length===2&&!!(A[centers[0]]>>centers[1]&1)&&A.every(x=>pop(x)>=1)&&A.reduce((s,x)=>s+pop(x),0)===2*(n-1);return {n,clique,biclique,ds}})}
  let tally={defectTwo:0,gammaTwo:0,gammaOne:0,isolated:0,disconnected:0};
  function verify(N){let n=N.length,V=(1<<n)-1,h=stats(N),j=stats(cone(N)),loss=h.aband&&!j.aband;let s=N.filter(x=>x===0).length;if(s){tally.isolated++;let m=V;for(let i=0;i<n;i++)if(!N[i])m^=1<<i;let G=sub(N,m),a=stats(G),b=stats(cone(G));if(s===1){if(j.q!==b.q||j.aband!==b.aband||loss!==(a.aband&&!b.aband))throw Error("single isolate "+JSON.stringify({N,h,j,a,b}))}else{let q=Math.max(b.q0,a.q+1,a.q+s-1+(a.aband?1:0));if(j.q!==q||j.aband!==(G.length>0||s===2)||loss)throw Error("multiple isolates "+JSON.stringify({N,h,j,a,b,q}))}return}
  if(n===0)return;
  let C=comp(N),t=types(C),good=t.filter(x=>x.clique||x.biclique),b=t.some(x=>x.biclique),d=t.some(x=>x.ds);
  if(!t.every(x=>x.n===1)){tally.defectTwo++;if((h.q===n-2)!==(good.length>=2||b||d))throw Error("defect two "+JSON.stringify({N,h,t}))}
  if(h.gamma===1){tally.gammaOne++;if(loss)throw Error("gamma1 "+JSON.stringify(N))}
  if(h.gamma===2){tally.gammaTwo++;let pred=good.length===1&&good[0].clique&&good[0].n>=3&&!d;if(loss!==pred)throw Error("gamma2 "+JSON.stringify({N,h,j,t,pred}))}
  let cs=components(N);if(cs.length>=2){tally.disconnected++;let z=cs.map(m=>{let G=sub(N,m),a=stats(G),b=stats(cone(G));return {sat:a.q===G.length-a.gamma,aband:a.aband,loss:a.aband&&!b.aband}});let pred=z.filter(a=>!a.sat).length===1&&z.every(a=>a.sat?!a.aband:a.loss);if(loss!==pred)throw Error("disconnected "+JSON.stringify({N,h,j,z,pred}))}}
  let count=0;for(let n=0;n<=6;n++)for(let mask=0;mask<2**(n*(n-1)/2);mask++){verify(graph(n,mask));count++}
  let seed=123456789;function rnd(){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed}
  for(let n of [7,8,9])for(let i=0;i<1000;i++){let N=Array(n).fill(0);for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)if((rnd()>>>24) < [40,80,128,176,220][i%5]){N[a]|=1<<b;N[b]|=1<<a}verify(N)}
  // Witness review: direct local private-fort search, independent of closure DP.
  let E=[[0,1],[0,3],[0,4],[1,2],[2,3],[2,4],[3,6],[4,5],[5,6]],H=Array(7).fill(0);
  for(let [a,b] of E){H[a]|=1<<b;H[b]|=1<<a}
  let wit=[];
  for(let N of [H,cone(H)]){let n=N.length,V=(1<<n)-1,Z=[],priv={};
    function privateFort(s,i){let t=V^s,u=t;for(;;){let f=u|1<<i,ok=true;for(let j=0;j<n;j++)if(!(f>>j&1)&&pop(N[j]&f)===1){ok=false;break}if(ok)return f;if(!u)return 0;u=(u-1)&t}}
    for(let s=0;s<=V;s++){let p=[];for(let i=0;i<n;i++)if(s>>i&1)p.push(privateFort(s,i));if(p.every(Boolean)){Z.push(s);priv[s]=p}}
    let set=new Set(Z),hist=Array(n+1).fill(0),maximal=Z.filter(s=>!N.some((_,i)=>!(s>>i&1)&&set.has(s|1<<i))),q=Math.max(...Z.map(pop));for(let s of Z)hist[pop(s)]++;
    function forcing(s){for(;;){let t=s;for(let i=0;i<n;i++)if(s>>i&1){let a=N[i]&(V^s);if(a&&!(a&(a-1)))s|=a}if(t===s)return s===V}}
    let counts=Array.from({length:n+1},(_,k)=>[maximal.filter(s=>pop(s)===k).length,maximal.filter(s=>pop(s)===k&&forcing(s)).length]);
    wit.push({n,hist,counts,upper:Z.filter(s=>pop(s)===q),privateFortExample:priv[n===7?26:103]});
  }
  if(JSON.stringify(wit[0].hist)!=="[1,7,21,30,0,0,0,0]"||JSON.stringify(wit[1].hist)!=="[1,8,28,56,64,1,0,0,0]"||JSON.stringify(wit[1].upper)!=="[103]"||wit[0].counts[3][0]!==30||wit[0].counts[3][1]!==14||wit[1].counts[4][0]!==59||wit[1].counts[4][1]!==24||wit[1].counts[5][1]!==1)throw Error("witness mismatch");
  return {exhaustive:count,random:3000,tally,witness:wit}
}
console.log(JSON.stringify(runChecks(),null,2));
