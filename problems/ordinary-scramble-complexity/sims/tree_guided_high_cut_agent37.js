// Agent37: verify tree order, low trace/high generator composition, and biconnected separation.
function check() {
 let seed=381237;function rng(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}function ok(x,m){if(!x)throw Error(m)}
 const pop=x=>{let z=0;while(x){x&=x-1;z++}return z};
 const cross=(a,b,F)=>!!((a&b)&&(a&~b)&&(b&~a)&&(F&~(a|b)));
 function clique(rows,F){let best=0;function rec(a,k){if(k+a.length<=best)return;while(a.length){if(k+a.length<=best)return;let v=a.shift();rec(a.filter(u=>cross(u,v,F)),k+1);best=Math.max(best,k+1)}}rec(rows.slice(),0);return best}
 function conn(S,n,A){if(!S)return false;let seen=S&-S,prev=0;while(seen!==prev){prev=seen;for(let i=0;i<n;i++)if(seen&(1<<i))seen|=A[i]&S}return seen===S}
 function circ(S,o){let d=0;for(let j=0;j<o.length;j++)d+=+(!!(S&o[j])!==!!(S&o[(j+1)%o.length]));return d<=2}
 let graphs=0,thresholds=0,orderPairs=0,bondCuts=0,orientations=0,feasible=0,lowCases=0,hardPairs=0,markerCases=0,highCerts=0,highForces=0,windowPairs=0;
 for(let n=4;n<=7;n++)for(let trial=0;trial<55;trial++){
  const F=(1<<n)-1,A=Array(n).fill(0),T=Array.from({length:n},()=>[]),edges=[];
  function add(i,j,w,tree=false){edges.push([i,j,w]);A[i]|=1<<j;A[j]|=1<<i;if(tree){T[i].push(j);T[j].push(i)}}
  for(let i=1;i<n;i++)add(i,rng(i),1+rng(3),true);for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(!(A[i]&(1<<j))&&rng(4)===0)add(i,j,1+rng(2));
  let root=rng(n),par=Array(n).fill(-1),rank=Array(n).fill(-1),order=[];
  function dfs(v,p){par[v]=p;order.push(v);let ch=T[v].filter(u=>u!==p);for(let i=ch.length-1;i>0;i--){let j=rng(i+1);[ch[i],ch[j]]=[ch[j],ch[i]]}ch.forEach((u,j)=>{rank[u]=j;dfs(u,v)})}dfs(root,-1);
  function anc(x,y){for(let z=y;z!==-1;z=par[z])if(x===z)return true;return false}
  function prec(x,y){if(x===y)return false;if(anc(x,y))return true;if(anc(y,x))return false;for(let u=0;u<n;u++)for(let c of T[u].filter(v=>par[v]===u))for(let d of T[u].filter(v=>par[v]===u))if(anc(c,x)&&anc(d,y)&&rank[c]<rank[d])return true;return false}
  for(let x=0;x<n;x++)for(let y=0;y<n;y++){ok(prec(x,y)===(order.indexOf(x)<order.indexOf(y)),"preorder formula");orderPairs++}
  let o=order.map(v=>1<<v);
  for(let S=0;S<=F;S++){let alt=false;for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)for(let c=b+1;c<n;c++)for(let d=c+1;d<n;d++)if(!!(S&o[a])===!!(S&o[c])&&!!(S&o[b])===!!(S&o[d])&&!!(S&o[a])!==!!(S&o[b]))alt=true;ok(alt===!circ(S,o),"alternation formula")}
  const cost=Array.from({length:F+1},(_,s)=>edges.reduce((t,[i,j,w])=>t+((!!(s&(1<<i))!==!!(s&(1<<j)))?w:0),0));
  const all=Array.from({length:F+1},(_,s)=>s);
  const bySize=all.slice().sort((x,y)=>pop(x)-pop(y));
  const coverCache=new Map();
  function cover(I,X){let ids=[I,X,F^(I|X)].sort((a,b)=>a-b),key=ids.join(",");if(coverCache.has(key))return coverCache.get(key);
   let ce=edges.filter(([u,v])=>ids.some(s=>!!(s&(1<<u))!==!!(s&(1<<v)))).map(([u,v])=>(1<<u)|(1<<v));
   let tau=pop(bySize.find(H=>ce.every(e=>H&e)));coverCache.set(key,tau);return tau;
  }
  graphs++;
  for(let r=2;r<=Math.min(n,6);r++){
   let rows=all.filter(s=>s&&s!==F&&!(s&1)&&cost[s]<r&&conn(s,n,A)&&conn(F^s,n,A));if(rows.length>17)continue;bondCuts+=rows.length;
   let cheap=all.filter(s=>cost[s]<r);
   let configs=[];
   for(let h=r;h<=Math.min(n,r+1);h++){
    let dels=all.filter(H=>pop(H)===h-1),comp=dels.map(H=>{let rest=F^H,res=[];while(rest){let c=rest&-rest,old=0;while(c!==old){old=c;for(let i=0;i<n;i++)if(c&(1<<i))c|=A[i]&rest}res.push(c);rest^=c}return res});
    let hard=Array.from({length:r},()=>[]);for(let i=0;i<cheap.length;i++)for(let j=i+1;j<cheap.length;j++){let S=cheap[i],U=cheap[j],a=cost[S],I=S&U;if(cost[U]!==a||cost[I]>a)continue;let X=S^I,Y=U^I;if(cover(I,X)>=h&&cover(I,Y)>=h){hard[a].push(S^U);hardPairs++;ok(3*a>=2*h,"hard capacity bound")}}
    let Zs=[];for(let t=0;t<r;t++){let diffs=hard.slice(0,t+1).flat(),Z=bySize.find(z=>diffs.every(d=>z&d));ok(Z!==undefined,"Z exists");Zs.push(Z);if(3*t<2*h)ok(Z===0,"slack free")}
    configs.push({h,comp,Zs});thresholds++;
   }
   function visit(i,sel){if(i<rows.length){for(let S of [rows[i],F^rows[i]])if(sel.every(U=>S&U))visit(i+1,[...sel,S]);return}
    orientations++;
    for(let {h,comp,Zs} of configs){
     let eligible=comp.map(cs=>cs.filter(E=>sel.every(S=>E&S)));if(eligible.some(cs=>!cs.length))continue;feasible++;
     let eggs=eligible.flat(),allow=new Map();
     for(let S of cheap){let a=eggs.some(E=>(S&E)===E),b=eggs.some(E=>((F^S)&E)===E);ok(a!==b,"unique orientation all cuts");allow.set(S,a)}
     for(let t=0;t<r;t++){
      let Z=Zs[t],low=cheap.filter(S=>cost[S]<=t),W=Z;
      function refine(cs,depth){let as=cs.filter(S=>allow.get(S)),bs=cs.filter(S=>!allow.get(S));if(!as.length||!bs.length)return;ok(depth<=2*t,"refinement depth");let a=Math.min(...as.map(S=>cost[S])),b=Math.min(...bs.map(S=>cost[S]));let A=as.filter(S=>cost[S]===a).reduce((x,y)=>x&y,F),B=bs.filter(S=>cost[S]===b).reduce((x,y)=>x|y,0);ok(cost[A]===a&&allow.get(A)===true&&cost[B]===b&&allow.get(B)===false,"min lattice");let v=A&~B;ok(v,"distinguishing vertex");v&=-v;W|=v;markerCases++;refine(cs.filter(S=>S&v),depth+1);refine(cs.filter(S=>!(S&v)),depth+1)}
      let groups=new Map();for(let S of low){let p=S&Z;if(!groups.has(p))groups.set(p,[]);groups.get(p).push(S)}for(let g of groups.values())refine(g,0);
      ok(pop(W)<=pop(Z)+(2**pop(Z))*(2**(2*t+1)-1),"marker count");let dec=new Map();for(let S of low){let p=S&W;if(dec.has(p))ok(dec.get(p)===allow.get(S),"trace decider");else dec.set(p,allow.get(S))}lowCases++;
      let ell=(h+t)%2,high=rows.filter(S=>cost[S]>t&&Math.min(pop(S),pop(F^S))>ell),X=high.filter(S=>!circ(S,o)),D=high.filter(S=>circ(S,o)),d=clique(X,F);
      if(!D.length){let rooted=high.filter(S=>allow.get(S)),gen=rooted.filter(S=>!rooted.some(U=>U!==S&&(U&S)===U));ok(gen.length<=d,"rooted generators");for(let S of high)ok(gen.some(U=>(U&S)===U)===allow.get(S),"rooted orientation");continue}
      let ret=D.map(S=>allow.get(S)?S:F^S),I=ret.find(S=>!ret.some(U=>U!==S&&(U&S)===U)),a=o.find((v,j)=>(I&v)&&!(I&o[(j+n-1)%n])),b=o.find((v,j)=>(I&v)&&!(I&o[(j+1)%n]));
      ok(a&&b,"anchors");let ex=X.map(S=>allow.get(S)?S:F^S),groups2=[ex.filter(S=>!(S&(a|b))),ex.filter(S=>(S&a)&&!(S&b)),ex.filter(S=>(S&b)&&!(S&a))];
      let gen=groups2.flatMap(g=>g.filter(S=>!g.some(U=>U!==S&&(U&S)===U)));ok(gen.length<=3*d,"high generator bound");
      let variable=[];for(let S of high){let U=F^S,v=gen.some(g=>(g&S)===g),w=gen.some(g=>(g&U)===g);if(v||w){ok(v!==w&&v===allow.get(S),"high forced");highForces++;continue}if(!!(S&a)===!!(S&b)){ok(!!(S&a)===allow.get(S),"same anchor");continue}ok(D.includes(S),"high variable circular");let P=S&a?S:U;variable.push([P,allow.get(P)])}
      for(let [S,p] of variable)for(let [U,u] of variable)if(p&&(S&U)===S){ok(u,"monotone");windowPairs++}highCerts++;
     }
    }
   }visit(0,[]);
  }
 }
 // Biconnected two-terminal theta attached to the crossed-chord cycle.
 let family=0,familyCuts=0,highCuts=0,lowCuts=0,obstructionCuts=0,mixedChecks=0;
 for(let m=2;m<=6;m++){
  let q=m,L=2*m+1,n=4*q*L,N=n+2+3*m,s=n,t=n+1,root=n-1-m,light=new Set([root]),E=[],adj=Array.from({length:N},()=>[]),chords=[];
  function add(u,v,w){E.push([u,v,w]);adj[u].push(v);adj[v].push(u)}
  for(let i=0;i<q;i++){let a=4*i*L;for(let j=0;j<3;j++)light.add(a+j*L+m);chords.push([a,a+2*L],[a+L+m-m,a+3*L])}
  for(let i=0;i<n;i++)add(i,(i+1)%n,light.has(i)?2:4);for(let [u,v] of chords)add(u,v,2);
  let paths=[];for(let j=0;j<3;j++){let P=[s,...Array.from({length:m},(_,i)=>n+2+j*m+i),t];paths.push(P);for(let i=0;i+1<P.length;i++)add(P[i],P[i+1],1)}
  add(0,s,1);add(n-1,t,1);
  function cap(S){return E.reduce((a,[u,v,w])=>a+(S[u]!==S[v]?w:0),0)}
  function con(S,v){let a=S.indexOf(v);if(a<0)return false;let seen=new Set([a]),Q=[a];for(let i=0;i<Q.length;i++)for(let w of adj[Q[i]])if(S[w]===v&&!seen.has(w)){seen.add(w);Q.push(w)}return seen.size===S.filter(x=>x===v).length}
  function bond(S){return con(S,true)&&con(S,false)}
  function shore(gaps){let S=Array(n).fill(false),g=new Set(gaps);for(let i=1;i<n;i++)S[i]=S[i-1]!==g.has(i-1);return S}
  const order=[...Array.from({length:n},(_,i)=>i),s,...paths[0].slice(1,-1),t,...paths[1].slice(1,-1),...paths[2].slice(1,-1)];
  function trans(S){let d=0;for(let i=0;i<N;i++)d+=+(S[order[i]]!==S[order[(i+1)%N]]);return d}
  let ex=[],gaps=[...light].sort((a,b)=>a-b),HE=E.filter(([u,v])=>u<n&&v<n);
  function process(gs){let U=shore(gs);let c=HE.reduce((a,[u,v,w])=>a+(U[u]!==U[v]?w:0),0);ok(c>=6,"H mincut");if(c>=9)return;
   for(let v of [false,true]){let S=U.concat(Array(N-n).fill(v));if(cap(S)>=9||!bond(S))continue;ok(cap(S)>=6,"high layer");highCuts++;if(trans(S)>2)ex.push(S)}
   if(m===2){for(let z=1;z<(1<<(N-n))-1;z++){let S=U.concat(Array.from({length:N-n},(_,i)=>!!(z&(1<<i))));ok(cap(S)>=9||!bond(S),"mixed theta high bond");mixedChecks++}}
   familyCuts++;
  }
  for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)process([a,b]);
  for(let a=0;a<gaps.length;a++)for(let b=a+1;b<gaps.length;b++)for(let c=b+1;c<gaps.length;c++)for(let d=c+1;d<gaps.length;d++)process([gaps[a],gaps[b],gaps[c],gaps[d]]);
  ok(ex.length===q,"nested exceptions retained");for(let i=0;i<ex.length;i++)for(let j=i+1;j<ex.length;j++)ok(new Set(ex[i].map((x,z)=>2*(+x)+(+ex[j][z]))).size<4,"exception clique one");
  let B=Array(N).fill(false);for(let v=n;v<N;v++)B[v]=true;ok(bond(B)&&cap(B)===2,"theta whole");lowCuts++;
  for(let j=0;j<3;j++)for(let a=1;a<=m;a++)for(let b=a;b<=m;b++){let S=Array(N).fill(false);for(let i=a;i<=b;i++)S[paths[j][i]]=true;ok(bond(S)&&cap(S)===2,"theta interval");lowCuts++}
  for(let u of [s,t])for(let a=0;a<=m;a++)for(let b=0;b<=m;b++)for(let c=0;c<=m;c++){let S=Array(N).fill(false);S[u]=true;[a,b,c].forEach((z,j)=>{for(let i=1;i<=z;i++)S[paths[j][u===s?i:m+1-i]]=true});ok(bond(S)&&cap(S)===4,"theta terminal bond");lowCuts++;if(u===s&&a+b+c===m)obstructionCuts++}
  family++;
 }
 return {graphs,thresholds,orderPairs,bondCuts,orientations,feasible,lowCases,hardPairs,markerCases,highCerts,highForces,windowPairs,family,familyCuts,highCuts,lowCuts,obstructionCuts,mixedChecks};
}

function planted(){
 const n=8,F=255,edges=[],eggs=[(1<<7)|1|2|4,8|16,32|64];
 for(let i=0;i<4;i++){edges.push([2*i,2*i+1,3],[2*i+1,2*((i+1)%4),1])}
 const cost=S=>edges.reduce((a,[u,v,w])=>a+(!!(S&(1<<u))!==!!(S&(1<<v))?w:0),0),allow=S=>eggs.some(E=>(S&E)===E);
 const cuts=Array.from({length:256},(_,s)=>s).filter(s=>cost(s)<3),rows=cuts.filter(s=>s&&s!==F&&!(s&1));
 const pop=S=>{let n=0;while(S){S&=S-1;n++}return n};
 function ok(x,m){if(!x)throw Error(m)}
 for(let S of cuts)ok(allow(S)!==allow(F^S),"planted orientation");
 function cov(I,X){let a=[I,X,F^(I|X)],E=edges.filter(([u,v])=>a.some(S=>!!(S&(1<<u))!==!!(S&(1<<v))));return Math.min(...Array.from({length:256},(_,s)=>s).filter(H=>E.every(([u,v])=>H&((1<<u)|(1<<v)))).map(pop))}
 let hard=[];for(let S of cuts)for(let T of cuts)if(S<T&&cost(S)===cost(T)&&cost(S&T)<=cost(S)&&cov(S&T,S&~T)>=3&&cov(S&T,T&~S)>=3)hard.push(S^T);
 ok(hard.length>0,"planted hard pairs");
 let Z=Array.from({length:256},(_,s)=>s).sort((a,b)=>pop(a)-pop(b)).find(z=>hard.every(d=>z&d));ok(pop(Z)>0,"planted hard transversal");
 let W=Z,refines=0;
 function refine(cs){let a=cs.filter(allow),b=cs.filter(S=>!allow(S));if(!a.length||!b.length)return;let ca=Math.min(...a.map(cost)),cb=Math.min(...b.map(cost)),A=a.filter(S=>cost(S)===ca).reduce((x,y)=>x&y,F),B=b.filter(S=>cost(S)===cb).reduce((x,y)=>x|y,0);ok(allow(A)&&cost(A)===ca&&!allow(B)&&cost(B)===cb,"planted lattices");let v=A&~B;ok(v,"planted marker");v&=-v;W|=v;refines++;refine(cs.filter(S=>S&v));refine(cs.filter(S=>!(S&v)))}
 for(let z=0;z<=F;z++)if((z&Z)===z)refine(cuts.filter(S=>(S&Z)===z));
 for(let S of cuts)for(let T of cuts)if((S&W)===(T&W))ok(allow(S)===allow(T),"planted trace");
 function circ(S,o){let d=0;for(let i=0;i<n;i++)d+=+(!!(S&(1<<o[i]))!==!!(S&(1<<o[(i+1)%n])));return d<=2}
 let tested=0,forced=0;
 function perm(o,rest){if(rest.length){for(let v of rest)perm([...o,v],rest.filter(u=>u!==v));return}
  let D=rows.filter(S=>circ(S,o)),X=rows.filter(S=>!circ(S,o));if(!D.length||!X.length)return;
  let ret=D.map(S=>allow(S)?S:F^S),I=ret.find(S=>!ret.some(T=>T!==S&&(S&T)===T));
  let a=1<<o.find((v,i)=>(I&(1<<v))&&!(I&(1<<o[(i+n-1)%n]))),b=1<<o.find((v,i)=>(I&(1<<v))&&!(I&(1<<o[(i+1)%n])));
  let ex=X.map(S=>allow(S)?S:F^S),groups=[ex.filter(S=>!(S&(a|b))),ex.filter(S=>(S&a)&&!(S&b)),ex.filter(S=>(S&b)&&!(S&a))],gen=groups.flatMap(g=>g.filter(S=>!g.some(T=>T!==S&&(S&T)===T)));
  for(let S of rows){let U=F^S,v=gen.some(T=>(T&S)===T),w=gen.some(T=>(T&U)===T);if(v||w){ok(v!==w&&v===allow(S),"planted generator");forced++}else if(!!(S&a)===!!(S&b))ok(!!(S&a)===allow(S),"planted same anchor");else ok(D.includes(S),"planted residual")}
  tested++;
 }perm([0],[1,2,3,4,5,6,7]);ok(forced>0,"planted generator cases");
 return {hardPairs:hard.length,Zsize:pop(Z),refines,orders:tested,generatorForces:forced};
}
console.log(JSON.stringify({randomAndFamily:check(),planted:planted()}));
