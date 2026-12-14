"use strict";
// Exact contextual quadratic forest diagnostics. Proof is in the companion manuscript.
function diagnostics(){
  let seed=51127831;
  function rng(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
  function check(x,msg){if(!x)throw Error(msg)}
  function trans(n){
    let a=Array.from({length:n**n},(_,k)=>Array.from({length:n},(_,i)=>Math.floor(k/n**i)%n)),ix=new Map(a.map((f,i)=>[f.join(","),i]));
    return {name:"T"+n,tab:a.map(f=>a.map(g=>ix.get(f.map(j=>g[j]).join(",")))),one:ix.get(Array.from({length:n},(_,i)=>i).join(","))};
  }
  const monoids=[trans(2),trans(3),{name:"resetFlags",one:0,tab:Array.from({length:4},(_,i)=>Array.from({length:4},(_,j)=>i|j))},{name:"nilpotent3",one:0,tab:[[0,1,2],[1,2,2],[2,2,2]]}];
  let S={forests:0,letters:0,atoms:0,frontierChecks:0,dependentPairs:0,independentPairs:0,gapAbsorption:0,baselineCases:0,pumpSame:0,pumpFar:0,pumpReverse:0,positiveMax:0,cfpStop:0,signedFar:0,withinStrict:0,crossStrict:0,unionChecks:0,exclusionProducts:0,maxForbidden:0};
  for(let {name,tab,one} of monoids){
    let N=tab.length,mul=(...a)=>a.reduce((x,y)=>tab[x][y],one),act=s=>Math.floor(s/2),prod=w=>mul(...w.map(act));
    let dec=Array.from({length:N},(_,m)=>Array.from({length:N*N},(_,k)=>[Math.floor(k/N),k%N]).filter(([x,y])=>tab[x][y]===m));
    let idem=Array.from({length:N},(_,i)=>i).filter(e=>tab[e][e]===e);
    function randomWeight(p,s,m,t,q){let h=17;for(let x of [p,s,m,t,q])h=(Math.imul(h,73)+x*41+11)>>>0;return h%7}
    function symWeight(p,s,m,t,q){
      let a=[p,s,mul(m,act(t),q)].join(","),b=[mul(p,act(s),m),t,q].join(",");
      let z=a<=b?a+";"+b:b+";"+a,h=11;for(let c of z)h=(Math.imul(31,h)+c.charCodeAt(0))>>>0;return h%5;
    }
    function weight(p,s,m,t,q,kind){
      let h=symWeight(p,s,m,t,q);
      if(kind==="sym")return h;
      if(kind==="within")return (m&1)?0:h;
      if(kind==="cross")return (m&1)?h:0;
      return randomWeight(p,s,m,t,q);
    }
    function intervals(w){
      let n=w.length, a=Array.from({length:n+1},()=>Array(n+1).fill(one));
      for(let i=0;i<n;i++)for(let j=i+1;j<=n;j++)a[i][j]=tab[a[i][j-1]][act(w[j-1])];return a;
    }
    function total(w,kind){let a=intervals(w),ans=0;for(let i=0;i<w.length;i++)for(let j=i+1;j<w.length;j++)ans+=weight(a[0][i],w[i],a[i+1][j],w[j],a[j+1][w.length],kind);return ans}
    for(let trial=0;trial<100;trial++){
      let w=[],nodes=[],origins=[];
      function make(m,d,parent,index,force){
        let t={m,d,parent,index,l:w.length,r:0,ch:[],id:nodes.length};nodes.push(t);
        let mode=d>=4?0:force?2:rng(7)<3?0:rng(3)===0?2:1;
        if(mode===2&&tab[m][m]!==m)mode=1;
        if(mode===2){
          let k=3+rng(3);for(let i=0;i<k;i++)t.ch.push(make(m,d+1,t,i,false));
        }else if(mode===1){
          let [a,b]=dec[m][rng(dec[m].length)];t.ch=[make(a,d+1,t,0,false),make(b,d+1,t,1,false)];
        }else w.push(2*m+rng(2));
        t.r=w.length;return t;
      }
      let root=make(idem[rng(idem.length)],0,null,0,true),L=w.length,pr=intervals(w);
      check(prod(w)===root.m,"root product");
      function frontier(t){if(!t.ch.length)return [t.l];if(t.ch.length===1)return frontier(t.ch[0]);return [...frontier(t.ch[0]),...frontier(t.ch[t.ch.length-1])]}
      for(let t of nodes)if(!t.parent||(t.parent.ch.length>=3&&t.index>0&&t.index+1<t.parent.ch.length)){
        t.front=frontier(t);t.skel=t.front.map(i=>w[i]);t.rep=t.l;t.atom=origins.length;origins.push(t);
        check(prod(t.skel)===t.m,"skeleton product");
        check(t.front.length<=2**(4-t.d),"frontier bound");
        for(let k=0;k<t.front.length;k++){let i=t.front[k];check(prod(t.skel.slice(0,k))===pr[t.l][i]&&prod(t.skel.slice(k+1))===pr[i+1][t.r],"frontier prefix suffix");S.frontierChecks++}
      }
      let cover=origins.flatMap(t=>t.front).sort((a,b)=>a-b);
      check(cover.length===L&&cover.every((x,i)=>x===i),"frontier partition");
      check(new Set(origins.map(t=>t.rep)).size===origins.length,"representatives unique");
      S.forests++;S.letters+=L;S.atoms+=origins.length;
      function observes(a,b){
        for(let t=a;t;t=t.parent){
          if(t===b)return true;
          if(t.parent&&(t.parent.ch[t.index-1]===b||t.parent.ch[t.index+1]===b))return true;
        }
        return false;
      }
      function dep(a,b){return observes(a,b)||observes(b,a)}
      function child(c,a){return c.ch.findIndex(t=>t.l<=a.l&&a.r<=t.r)}
      function actual(a,b,kind){
        let z=0;for(let x of a.front)for(let y of b.front){let i=Math.min(x,y),j=Math.max(x,y);z+=weight(pr[0][i],w[i],pr[i+1][j],w[j],pr[j+1][L],kind)}return z;
      }
      function base(c,a,b,kind){
        let A=c.ch[child(c,a)],B=c.ch[child(c,b)],e=c.m,x=pr[0][c.l],y=pr[c.r][L],z=0;
        for(let i of a.front)for(let j of b.front){
          let qi=pr[A.l][i],pi=pr[i+1][A.r],qj=pr[B.l][j],pj=pr[j+1][B.r];
          check(mul(qi,act(w[i]),pi)===e&&mul(qj,act(w[j]),pj)===e,"child product type");
          z+=weight(mul(x,e,qi),w[i],mul(pi,e,qj),w[j],mul(pj,e,y),kind)
        }return z;
      }
      function replace(l,r,roles){
        let out=[],p=l;for(let [t,k] of roles){check(p<=t.l&&t.r<=r,"replacement range");out.push(...w.slice(p,t.l));for(let j=0;j<k;j++)out.push(...t.skel);p=t.r;}out.push(...w.slice(p,r));return out;
      }
      function mixed(build){return total(build(2,2),"random")-total(build(2,1),"random")-total(build(1,2),"random")+total(build(1,1),"random")}
      let kinds=name==="resetFlags"?["sym","within","cross"]:["sym"];
      for(let i=0;i<origins.length;i++)for(let j=i+1;j<origins.length;j++){
        let a=origins[i],b=origins[j];if(a.l>b.l)[a,b]=[b,a];
        if(dep(a,b)){S.dependentPairs++;continue}
        S.independentPairs++;check(a.r<=b.l,"independent disjoint");
        let g=pr[a.r][b.l];
        check(mul(a.m,g)===g&&mul(g,b.m)===g,"independent gap absorption");S.gapAbsorption++;
        let maxs=new Map(kinds.map(k=>[k,-Infinity])),stopped=false,seenLca=false;
        for(let c=root;c&&c.ch.length;){
          let ai=child(c,a),bi=child(c,b);check(ai>=0&&bi>=0,"both below common node");
          let mid=c.ch.length>=3&&ai>0&&bi<c.ch.length-1;
          if(mid){
            S.baselineCases++;
            for(let k of kinds){
              let h=actual(a,b,k),v=base(c,a,b,k),r=base(c,b,a,k);
              check(v===r,"promised symmetry");
              if(k==="sym")check(v===h,"CFP equality");
              if(k==="within"){check(v<=h,"positive within envelope");if(v<h)S.withinStrict++}
              if(k==="cross"&&v>h)S.crossStrict++;
              maxs.set(k,Math.max(maxs.get(k),v));
              if(!stopped&&k==="sym"){check(v===h,"stopped skeleton");S.cfpStop++}
            }
            stopped=true;
            if((S.baselineCases%53===1||S.pumpSame<40)&&L<75){
              let A=c.ch[ai],B=c.ch[bi],x=w.slice(0,c.l),y=w.slice(c.r),first=w.slice(c.ch[0].l,c.ch[0].r),last=w.slice(c.ch[c.ch.length-1].l,c.ch[c.ch.length-1].r);
              let z=(na,nb)=>[...x,...first,...replace(A.l,B.r,[[a,na],[b,nb]]),...last,...y];
              check(mixed(z)===actual(a,b,"random"),`same pump ${name}`);S.pumpSame++;
              let far=(na,nb)=>[...x,...first,...replace(A.l,A.r,[[a,na]]),...first,...replace(B.l,B.r,[[b,nb]]),...last,...y];
              let rev=(na,nb)=>[...x,...first,...replace(B.l,B.r,[[b,nb]]),...first,...replace(A.l,A.r,[[a,na]]),...last,...y];
              check(mixed(far)===base(c,a,b,"random"),`far pump ${name}`);S.pumpFar++;
              check(mixed(rev)===base(c,b,a,"random"),`reverse pump ${name}`);S.pumpReverse++;
            }
          }
          if(ai!==bi){
            seenLca=true;
            for(let k of kinds){
              let h=actual(a,b,k);
              if(mid&&bi>ai+1){check(base(c,a,b,k)===h,"far exact");S.signedFar++}
              else maxs.set(k,Math.max(maxs.get(k),h));
              if(!stopped&&k==="sym")S.cfpStop++;
            }
            break;
          }
          c=c.ch[ai];
        }
        check(seenLca,"LCA");
        for(let k of kinds)if(k!=="cross"){check(maxs.get(k)===actual(a,b,k),"positive maximum");S.positiveMax++}
      }
      // Exact independent-pair union counting via fixed shifts.
      if(origins.length>1){
        let part=Array.from({length:3},()=>{let z=[],l=0;for(let r=1;r<=L;r++)if(r===L||rng(4)===0){z.push([l,r]);l=r;}return z;});
        let all=part.flatMap((xs,p)=>xs.map(([l,r])=>({l,r,p})));
        let kept=all.filter(I=>!all.some(J=>J.l<=I.l&&I.r<=J.r&&(J.l<I.l||I.r<J.r||J.p<I.p)));
        let otype=t=>t.d+":"+String(w[t.rep]%2),types=[...new Set(origins.map(otype))];
        for(let x=0;x<types.length;x++)for(let y=x;y<types.length;y++){
          let A=types[x],B=types[y],want=0;
          for(let i=0;i<origins.length;i++)for(let j=i+1;j<origins.length;j++){
            let a=origins[i],b=origins[j],ta=otype(a),tb=otype(b);
            if(!((ta===A&&tb===B)||(ta===B&&tb===A))||dep(a,b))continue;
            if(all.some(I=>I.l<=a.rep&&a.rep<I.r&&I.l<=b.rep&&b.rep<I.r))want++;
          }
          let got=0;
          for(let I of kept){
            let groups=new Map;
            for(let t of origins)if(I.l<=t.rep&&t.rep<I.r&&(otype(t)===A||otype(t)===B)){
              let tags=[];
              for(let p=0;p<I.p;p++){
                let J=kept.find(K=>K.p===p&&K.l<=t.rep&&t.rep<K.r);
                tags.push(!J?0:J.l<I.l?1:2);
              }
              let ty=otype(t),key=ty+"|"+tags.join(",");
              if(!groups.has(key))groups.set(key,{ty,tags,arr:[]});groups.get(key).arr.push(t);
            }
            let gs=[...groups.values()];
            for(let i=0;i<gs.length;i++)for(let j=i;j<gs.length;j++){
              let a=gs[i],b=gs[j];
              if(!((a.ty===A&&b.ty===B)||(a.ty===B&&b.ty===A)))continue;
              if(a.tags.some((t,k)=>t!==0&&t===b.tags[k]))continue;
              if(a.arr[0].d>b.arr[0].d)[a,b]=[b,a];
              let sum=0;
              for(let t of b.arr){
                let r=a.arr.filter(u=>u!==t&&dep(t,u)).length;
                S.maxForbidden=Math.max(S.maxForbidden,r);check(r<=3*(t.d+1),"bounded forbidden");
                sum+=Math.max(0,a.arr.length-r-(i===j?1:0));
              }
              check(i!==j||sum%2===0,"ordered pair division");got+=i===j?sum/2:sum;S.exclusionProducts++;
            }
          }
          check(got===want,"independent interval union");S.unionChecks++;
        }
      }
    }
  }
  return S;
}
console.log(JSON.stringify(diagnostics(),null,2));
