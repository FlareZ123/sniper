// Deterministic checks: exception generators, separator rigidity, sharpness, and long-cycle separation.
function check() {
 let seed=81237;function rng(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}function ok(x,m){if(!x)throw Error(m)}
 const pop=x=>{let z=0;while(x){x&=x-1;z++}return z};
 const cross=(a,b,F)=>!!((a&b)&&(a&~b)&&(b&~a)&&(F&~(a|b)));
 function clique(rows,F){let best=0;function rec(a,k){if(k+a.length<=best)return;while(a.length){if(k+a.length<=best)return;let v=a.shift();rec(a.filter(u=>cross(u,v,F)),k+1);best=Math.max(best,k+1)}}rec(rows.slice(),0);return best}
 function conn(S,n,A){if(!S)return false;let seen=S&-S,prev=0;while(seen!==prev){prev=seen;for(let i=0;i<n;i++)if(seen&(1<<i))seen|=A[i]&S}return seen===S}
 function circ(S,o){let d=0;for(let j=0;j<o.length;j++)d+=+(!!(S&o[j])!==!!(S&o[(j+1)%o.length]));return d<=2}
 let graphs=0,thresholds=0,bags=0,rigidity=0,crossing=0,widthCases=0,orientations=0,certificates=0,forces=0,variablePairs=0;
 for(let n=4;n<=8;n++)for(let trial=0;trial<85;trial++){
  const F=(1<<n)-1,A=Array(n).fill(0),edges=[];let add=(i,j,w)=>{edges.push([i,j,w]);A[i]|=1<<j;A[j]|=1<<i};
  for(let i=1;i<n;i++)add(i,rng(i),1+rng(3));for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(!(A[i]&(1<<j))&&rng(5)===0)add(i,j,1+rng(3));
  const cost=Array.from({length:1<<n},(_,s)=>edges.reduce((t,[i,j,w])=>t+((!!(s&(1<<i))!==!!(s&(1<<j)))?w:0),0));graphs++;
  for(let r=2;r<=7;r++){
   thresholds++;let cheap=[];for(let s=0;s<F;s++)if(!(s&1)&&cost[s]<r)cheap.push(s);
   let classes=new Map();for(let i=0;i<n;i++){let sig=cheap.map(s=>+(!!(s&(1<<i)))).join("");classes.set(sig,(classes.get(sig)||0)|(1<<i))}let cls=[...classes.values()];
   for(let B=1;B<F;B++){
    bags++;let rest=F^B,C=[];while(rest){let c=rest&-rest,old=0;while(c!==old){old=c;for(let i=0;i<n;i++)if(c&(1<<i))c|=A[i]&rest}C.push(c);rest^=c}
    let hit=cls.filter(k=>k&B).length,xc=cls.filter(k=>!(k&B)&&C.filter(c=>c&k).length>1);ok(xc.length<=Math.max(0,hit-2),"separator crossing count");
    crossing+=xc.length;
    for(let k of xc){let mp=new Map();for(let s=0;s<=F;s++)if(cost[s]<r){let p=s&B,v=!!(s&k);if(mp.has(p))ok(mp.get(p)===v,"trace rigidity");else mp.set(p,v);rigidity++}}
   }
   let rows=cheap.filter(s=>s&&conn(s,n,A)&&conn(F^s,n,A));if(rows.length>18)continue;
   for(let rep=0;rep<2;rep++){
    let order=Array.from({length:n},(_,i)=>1<<i);for(let i=n-1;i>0;i--){let j=rng(i+1);[order[i],order[j]]=[order[j],order[i]]}
    let X=rows.filter(s=>!circ(s,order)),w=0;for(let v of order)w=Math.max(w,clique(X.filter(s=>s&v),F));let d=clique(X,F);
    ok(w<=d&&d<=(w?1+(r-1)*(w-1):0),"clique width bound");widthCases++;
    let D=rows.filter(s=>circ(s,order));function visit(i,sel){if(i<rows.length){for(let S of [rows[i],F^rows[i]])if(sel.every(T=>S&T))visit(i+1,[...sel,S]);return}
      orientations++;if(!D.length)return;let ret=D.map(s=>sel[rows.indexOf(s)]),I=ret.find(s=>!ret.some(t=>t!==s&&(t&s)===t));
      let a=order.find((v,j)=>(v&I)&&!(order[(j+order.length-1)%n]&I)),b=order.find((v,j)=>(v&I)&&!(order[(j+1)%n]&I));ok(a&&b,"endpoints");
      let ex=X.map(s=>sel[rows.indexOf(s)]),groups=[ex.filter(s=>!(s&(a|b))),ex.filter(s=>(s&a)&&!(s&b)),ex.filter(s=>(s&b)&&!(s&a))];
      let gen=groups.flatMap(g=>g.filter(s=>!g.some(t=>s!==t&&(s&t)===t)));ok(gen.length<=3*d,"generator count");
      let variable=[];for(let j=0;j<rows.length;j++){let S=rows[j],T=F^S,chosen=sel[j];let gS=gen.some(g=>(g&S)===g),gT=gen.some(g=>(g&T)===g);
       if(gS||gT){ok(gS!==gT&&chosen===(gS?S:T),"safe forced side");forces++;continue}
       if(!!(S&a)===!!(S&b)){ok(chosen===(S&a?S:T),"default same-side");continue}
       ok(D.includes(S),"unforced exceptional split");let U=S&a?S:T;variable.push([U,U===chosen]);
      }
      for(let [S,p] of variable)for(let [T,q] of variable)if(p&&(S&T)===S){ok(q,"monotone variables");variablePairs++}
      certificates++;
    }visit(0,[]);
   }
  }
 }
 // Sharpness of the separator theorem: duplicate the internal tree of a full
 // binary/cubic leaf-labelled tree, sharing only its b leaves.
 let sharp=0;
 for(let b=3;b<=18;b++){let p=b-2,n=2*p+b,edges=[];
  if(p===1){for(let j=0;j<3;j++){edges.push([0,2+j],[1,2+j])}}
  else {for(let j=0;j<p-1;j++){edges.push([j,j+1],[p+j,p+j+1])}let next=2*p;for(let j=0;j<p;j++)for(let k=0;k<((j===0||j===p-1)?2:1);k++){edges.push([j,next],[p+j,next]);next++}ok(next===n,"leaf count")}
  // Test local pair connectivity via an integral maxflow on this small graph.
  function flow(s,t){let c=Array.from({length:n},()=>Array(n).fill(0));for(let [u,v] of edges){c[u][v]++;c[v][u]++}let f=0;while(true){let prev=Array(n).fill(-1),q=[s];prev[s]=s;for(let i=0;i<q.length&&prev[t]<0;i++)for(let v=0;v<n;v++)if(c[q[i]][v]>0&&prev[v]<0){prev[v]=q[i];q.push(v)}if(prev[t]<0)return f;for(let v=t;v!==s;v=prev[v]){c[prev[v]][v]--;c[v][prev[v]]++}f++}}
  for(let i=0;i<p;i++){ok(flow(i,p+i)>=3,"sharp pair");for(let j=i+1;j<p;j++)ok(flow(i,j)<3,"distinct sharp classes")}sharp++;
 }
 // Long cycle of crossed-chord gadgets; exactly q noninterval bonds.
 let family=0,familyCuts=0,triples=0;
 for(let q=2;q<=12;q++)for(let m of [2,3,5,9]){
  let t=2,L=2*m+1,n=4*q*L,light=new Set([n-1-Math.floor(L/2)]),chords=[],anchors=[];
  for(let i=0;i<q;i++){let a=4*i*L;anchors.push([a,a+L,a+2*L,a+3*L]);for(let j=0;j<3;j++)light.add(a+j*L+m);chords.push([a,a+2*L],[a+L,a+3*L])}
  let l=[...light].sort((a,b)=>a-b),weight=i=>light.has(i)?t:2*t;
  function shore(gaps){let s=Array(n).fill(false),g=new Set(gaps);for(let i=1;i<n;i++)s[i]=s[i-1]!==g.has(i-1);return s}
  function cap(s){let c=0;for(let i=0;i<n;i++)if(s[i]!==s[(i+1)%n])c+=weight(i);for(let [u,v] of chords)if(s[u]!==s[v])c+=t;return c}
  let adj=Array.from({length:n},(_,i)=>[(i+n-1)%n,(i+1)%n]);for(let [u,v] of chords){adj[u].push(v);adj[v].push(u)}
  function connected(s,val){let a=s.indexOf(val);if(a<0)return false;let seen=new Set([a]),queue=[a];for(let i=0;i<queue.length;i++)for(let v of adj[queue[i]])if(!seen.has(v)&&s[v]===val){seen.add(v);queue.push(v)}return seen.size===s.filter(x=>x===val).length}
  function inc(s,u){return new Set(s.map((x,j)=>2*(+x)+(+u[j]))).size===4}
  let root=n-1-m,exceptions=[];
  for(let i=0;i<q;i++){let a=4*i*L,g=[a+m,a+L+m,a+2*L+m],X=shore([...g,root]),Y=shore([g[0],g[2]]),Z=shore([g[1],root]);for(let s of [X,Y,Z])ok(cap(s)===4*t&&connected(s,true)&&connected(s,false),"triple bond");ok(inc(X,Y)&&inc(X,Z)&&inc(Y,Z),"obstruction");ok([X,Y,Z].every(s=>Math.min(s.filter(Boolean).length,s.filter(x=>!x).length)>m),"large triples");exceptions.push(X);triples++;
    if(i>0){let a0=4*(i-1)*L,C=shore([a0+m,g[2]]);ok(cap(C)===4*t&&inc(C,exceptions[i-1])&&inc(C,X),"bridge split")}
  }
  for(let i=0;i<q;i++)for(let j=i+1;j<q;j++)ok(!inc(exceptions[i],exceptions[j]),"nested exceptions");
  let found=0;for(let a=0;a<l.length;a++)for(let b=a+1;b<l.length;b++)for(let c=b+1;c<l.length;c++)for(let d=c+1;d<l.length;d++){
   let s=shore([l[a],l[b],l[c],l[d]]);if(cap(s)<4*t+1&&connected(s,true)&&connected(s,false)){ok(exceptions.some(x=>x.every((v,i)=>v===s[i])),"unexpected noninterval bond");found++;familyCuts++}
  }ok(found===q,"missing exception");family++;
 }
 return {graphs,thresholds,bags,crossing,rigidity,widthCases,orientations,certificates,forces,variablePairs,sharp,family,familyCuts,triples}
}
console.log(JSON.stringify(check()));
