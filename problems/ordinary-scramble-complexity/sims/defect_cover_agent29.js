"use strict";
// Exact finite regression, not an implementation of the MSO solver.
function check() {
  let seed=2912026;
  function rand(n){seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)%n;}
  function pop(x){let n=0;while(x){x&=x-1;n++;}return n;}
  function allPairs(n){let out=[];for(let u=0;u<n;u++)for(let v=u+1;v<n;v++)out.push([u,v]);return out;}
  function tau(n,edges){
    const bits=edges.map(([u,v])=>(1<<u)|(1<<v));let best=n;
    for(let m=0;m<(1<<n);m++){const k=pop(m);if(k>=best)continue;if(bits.every(e=>m&e))best=k;}
    return best;
  }
  function cut(E,S){return E.filter(([u,v])=>((S>>u)^(S>>v))&1);}
  function partition(E,I,X,Y,swap){
    const cell=v=>(I>>v)&1?0:((swap?Y:X)>>v)&1?1:2;
    return E.filter(([u,v])=>cell(u)!==cell(v));
  }
  let graphs=0,halfCuts=0,corners=0,positive=0,exactEquality=0;
  for(let trial=0;trial<500;trial++){
    const n=3+rand(5),N=1<<n,H=[],R=[],pairs=allPairs(n),Z=rand(N),b=pop(Z);
    const blocks=rand(7);
    for(let j=0;j<blocks;j++){
      const C=rand(N);if(pop(C)>=3)for(const e of pairs)if(e.every(v=>(C>>v)&1))H.push(e);
    }
    for(const e of pairs){if(rand(5)===0)H.push(e,e);if(e.some(v=>(Z>>v)&1)&&rand(3)===0)R.push(e);}
    const E=H.concat(R),c=[];
    for(let S=0;S<N;S++){
      const ch=cut(H,S);c[S]=cut(E,S).length;
      if(2*tau(n,ch)>ch.length)throw Error("half-cover");
      halfCuts++;
    }
    for(let S=0;S<N;S++)for(let T=S+1;T<N;T++){
      if(((S^T)&Z)||c[S]!==c[T]||c[S&T]>c[S])continue;
      const I=S&T,X=S&~T,Y=T&~S,a=c[S];
      if(!I||!X||!Y)continue;
      const p=tau(n,partition(E,I,X,Y,false)),q=tau(n,partition(E,I,X,Y,true));
      const k=Math.min(p,q);
      if(k>a+Math.floor(b/3)||3*(p+q-2*a)>2*b)throw Error("defect bound");
      if(k>a)positive++;
      if(k>a&&k===a+Math.floor(b/3))exactEquality++;
      corners++;
    }
    graphs++;
  }
  let sharp=0,bagCuts=0,eggPairs=0;
  for(let m=1;m<=12;m++)for(let t=0;t<=12;t++){
    const I=0,X=1,Y=2,O=3,edges=[],eggs=[],Z=new Set(),labels=[];
    function v(B){labels.push(B);return labels.length-1;}
    function edge(u,w){edges.push([u,w]);return [u,w];}
    for(let j=0;j<t;j++){
      const i=v(I),x=v(X),y=v(Y);
      eggs.push(edge(i,x),edge(i,y),edge(x,y));
    }
    for(let j=0;j<m;j++){
      const i=v(I),ii=v(I),o=v(O),x=v(X),xx=v(X),y=v(Y),yy=v(Y);
      Z.add(i);Z.add(ii);Z.add(o);
      eggs.push(edge(i,x),edge(ii,y));edge(o,xx);edge(o,yy);eggs.push([xx,o,yy]);
    }
    const cap=mask=>edges.filter(([u,w])=>((mask>>labels[u])^(mask>>labels[w]))&1).length;
    const a=2*t+2*m,h=2*t+3*m,r=a+1;
    if(cap(1)!==a||cap(3)!==a||cap(5)!==a||Z.size!==3*m||h-r!==m-1)throw Error("sharp capacities");
    const masks=eggs.map(egg=>egg.reduce((mask,u)=>mask|(1<<labels[u]),0));
    for(let i=0;i<eggs.length;i++)for(let j=i+1;j<eggs.length;j++){
      if(!(masks[i]&masks[j]))throw Error("egg projection");eggPairs++;
    }
    for(let mask=0;mask<16;mask++){
      if(cap(mask)<r&&masks.some(e=>(e&~mask)===0)&&masks.some(e=>(e&mask)===0))throw Error("egg cut");
      bagCuts++;
    }
    for(const swap of [false,true]){
      const cell=u=>labels[u]===I?0:labels[u]===(swap?Y:X)?1:2;
      let cover=0;
      for(let j=0;j<t;j++)cover+=tau(3,edges.slice(3*j,3*j+3).filter(([u,w])=>cell(u)!==cell(w)).map(([u,w])=>[u-3*j,w-3*j]));
      for(let j=0;j<m;j++){
        const off=3*t+7*j;
        const block=edges.slice(3*t+4*j,3*t+4*j+4).filter(([u,w])=>cell(u)!==cell(w)).map(([u,w])=>[u-off,w-off]);
        cover+=tau(7,block);
      }
      if(cover!==h)throw Error("sharp exact cover");
    }
    sharp++;
  }
  return {graphs,halfCuts,corners,positive,exactEquality,sharp,bagCuts,eggPairs,pass:true};
}
console.log(JSON.stringify(check()));
