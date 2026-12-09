// Agent36: deterministic diagnostic, Node.js; mathematical proof does not depend on test cases.
function replay(){
 let seed=3602644,rand=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}; 
 let cases=0,one=0,checks=0,missing=0,bigMax=0,smallMax=0,maxRatio=0,both=0,lateCharge=0;
 function trial(q,mode,zmode){
  let a=[],v=0; const add=(groups,children,edges=[])=>{const i=a.length;a.push({groups,children,edges,p:-1});for(let j of children)a[j].p=i;return i};
  const leaf=()=>{let gs=[[],[],[]];gs[rand(3)]=[v++];return add(gs,[])};
  const large=i=>a[i].groups.filter(g=>g.length>=q).length;
  function rel(i,x,y){if(x===y||!a[i].groups[x].length)return i;let g=a[i].groups.map(t=>t.slice());g[y].push(...g[x]);g[x]=[];return add(g,[i])}
  function join(i,x,y){if(x===y||!a[i].groups[x].length||!a[i].groups[y].length)return i;return add(a[i].groups,[i],[[x,y]])}
  function merge(i,j){let g=a[i].groups.map((x,k)=>x.concat(a[j].groups[k]));if(mode===1&&g.filter(x=>x.length>=q).length>1){
   for(let k=1;k<3;k++){i=rel(i,k,0);j=rel(j,k,0)}g=a[i].groups.map((x,k)=>x.concat(a[j].groups[k]));
  }return add(g,[i,j])}
  function actions(i,n){while(n--){let x=rand(3),y=(x+1+rand(2))%3;if(rand(3)===0)i=rel(i,x,y);else i=join(i,x,y)}return i}
  function build(n){if(n===1)return leaf();let k=mode===2?1:1+rand(n-1);return actions(merge(build(k),build(n-k)),1+rand(5))}
  let root=build(6+rand(55)); let sentinel=add([[],[],[]],[root]); 
  let E=Array(v).fill(sentinel),H=Array(v).fill(-1),N=Array.from({length:v},()=>new Set),S=Array.from({length:v},()=>new Set),B=Array.from({length:v},()=>new Set);
  let ancestor=(i,j)=>{while(j>=0){if(j===i)return true;j=a[j].p}return false};
  let largeClasses=[],isOne=true;
  for(let i=0;i<root+1;i++){
   let gs=a[i].groups,lg=large(i);if(lg>1)isOne=false;
   for(let g of gs)if(g.length>=q){largeClasses.push(g);for(let x of g)if(E[x]===sentinel)E[x]=i}
   for(let [j,k] of a[i].edges){let g=gs[j],h=gs[k],bg=g.length>=q,bh=h.length>=q;for(let x of g)for(let y of h){
    N[x].add(y);N[y].add(x);if(!bg&&!bh){S[x].add(y);S[y].add(x)}if(lg===1&&bg&&!bh){B[x].add(y);H[y]=i}if(lg===1&&bh&&!bg){B[y].add(x);H[x]=i}
   }}
  }
  let col=Array(v).fill(-1),reserved=new Set;
  if(zmode===1&&isOne){
   let sets=largeClasses.filter(g=>g.every(x=>E[x]===E[g[0]])&&a[E[g[0]]].groups.some(h=>h===g));
   for(let g of sets){if(g.some(x=>reserved.has(x)))continue;for(let k=0;k<q;k++){reserved.add(g[k]);col[g[k]]=k}}
   for(let g of largeClasses)if(new Set(g.filter(x=>reserved.has(x)).map(x=>col[x])).size!==q)throw Error("reserve");
  }else if(zmode===2)for(let x=0;x<v;x++)if(rand(5)===0){reserved.add(x);col[x]=rand(q)}
  let P=Array.from({length:a.length},()=>new Set),C=Array.from({length:v},()=>new Set),batch=Array.from({length:a.length},()=>[]);
  for(let x=0;x<v;x++)batch[E[x]].push(x);
  function visit(i,passed){
   let p=new Set(passed);for(let x=0;x<v;x++)if(!reserved.has(x)&&H[x]===i){if(col[x]<0)throw Error("uncolored H");p.add(col[x])}P[i]=p;
   for(let t of batch[i])C[t]=new Set(p);
   for(let x of batch[i])if(!reserved.has(x)){
    let eligible=[...S[x]].filter(t=>E[t]!==i&&ancestor(E[t],i));
    for(let t of eligible)if(!a[i].groups.some(g=>g.includes(t)&&g.length<q))throw Error("eligible not small");
    let incomplete=eligible.filter(t=>C[t].size<q),c=-1;
    for(let t of incomplete)for(let k=0;k<q;k++)if(!C[t].has(k)&&!p.has(k))c=k;
    if(c<0)for(let t of incomplete)for(let k=0;k<q;k++)if(!C[t].has(k))c=k;
    if(c<0){for(let k=0;k<q;k++)if(!p.has(k))c=k;if(c<0)c=0}
    col[x]=c;for(let t of eligible)C[t].add(c);
   }
   for(let j of a[i].children)visit(j,p);
  }
  visit(sentinel,new Set);
  let good=t=>new Set([...N[t]].map(x=>col[x])).size===q;
  for(let t=0;t<v;t++){
   let b=[...B[t]].filter(x=>!reserved.has(x)),s=[...S[t]].filter(x=>!reserved.has(x));
   let exact=Array.from({length:v},(_,x)=>x).filter(x=>!reserved.has(x)&&H[x]>=0&&ancestor(H[x],E[t]));
   if(b.length!==exact.length||exact.some(x=>!B[t].has(x)))throw Error("big trace mismatch");
   if(new Set(b.map(x=>col[x])).size!==P[E[t]].size||b.some(x=>!P[E[t]].has(col[x])))throw Error("palette mismatch");
   let late=s.filter(x=>E[x]!==E[t]&&ancestor(E[t],E[x]));
   let cExact=new Set([...b,...late].map(x=>col[x]));if(C[t].size!==cExact.size||[...C[t]].some(c=>!cExact.has(c)))throw Error("C mismatch");
   let L=new Set([...b,...s]),p=new Set([...L].map(x=>col[x]));
   checks++;
   if(p.size<q){
    missing++;bigMax=Math.max(bigMax,b.length);smallMax=Math.max(smallMax,s.length);
    if(b.length>4*(q-1)*P[E[t]].size)throw Error("big bound");
    if(s.length>(q+6)*(q-1))throw Error("small bound");
    if(L.size>(q-1)*(5*q+2))throw Error("selected bound");
    if(isOne&&zmode===1&&!good(t)){
      let z=[...N[t]].filter(x=>reserved.has(x));
      if(z.length>q-1)throw Error("reserve bound");
      if(N[t].size>(q-1)*(5*q+3))throw Error("full bound");
      if([...N[t]].some(x=>!reserved.has(x)&&!L.has(x)))throw Error("missed full trace");
    }
    maxRatio=Math.max(maxRatio,L.size/((q-1)*(5*q+2)));
   }
   if(a.some(n=>n.groups.filter(g=>g.length>=q).length>1))both++;
   lateCharge+=late.length;
  }
  cases++;if(isOne)one++;
 }
 for(let q=2;q<=7;q++)for(let mode=0;mode<3;mode++)for(let z=0;z<3;z++)for(let i=0;i<80;i++)trial(q,mode,z);
 return {cases,one,checks,missing,bigMax,smallMax,maxRatio,both,lateCharge,seed};
}
console.log(JSON.stringify(replay(),null,2));
