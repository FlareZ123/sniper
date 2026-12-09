"use strict";
// Exact integer geometric oracle, compressed slope-sweep diagnostic.
function roleCliqueDiagnostic(){
  "use strict";
  const S=x=>x<0n?-1:x>0n?1:0, min=(a,b)=>a<b?a:b,max=(a,b)=>a>b?a:b;
  const eqp=(p,q)=>p[0]===q[0]&&p[1]===q[1];
  const det=(p,q,r)=>(q[0]-p[0])*(r[1]-p[1])-(q[1]-p[1])*(r[0]-p[0]);
  const on=(p,q,r)=>det(p,q,r)===0n&&min(p[0],q[0])<=r[0]&&r[0]<=max(p[0],q[0])&&min(p[1],q[1])<=r[1]&&r[1]<=max(p[1],q[1]);
  function intersects(s,t){
    const [p,q]=s,[r,u]=t,a=det(p,q,r),b=det(p,q,u),c=det(r,u,p),d=det(r,u,q);
    return (a===0n&&on(p,q,r))||(b===0n&&on(p,q,u))||(c===0n&&on(r,u,p))||(d===0n&&on(r,u,q))||(S(a)*S(b)<0&&S(c)*S(d)<0);
  }
  function oracle(ss){
    const n=ss.length, v=Array(1<<n).fill(-Infinity),adj=Array(n).fill(0);
    for(let i=0;i<n;i++)for(let j=0;j<i;j++)if(intersects(ss[i],ss[j])){adj[i]|=1<<j;adj[j]|=1<<i}
    let best=0;v[0]=0;
    for(let mask=1;mask<v.length;mask++){
      const b=mask&-mask,i=31-Math.clz32(b),p=mask^b;
      if((p&~adj[i])===0&&v[p]!==-Infinity)v[mask]=v[p]+ss[i][2];
      if(v[mask]>best)best=v[mask];
    }
    return best;
  }
  const stat={instances:0,weighted:0,states:0,coalescences:0,phaseDrops:0,bothRole:0,coverTests:0,noncoverTests:0,pointCases:0};
  function solve(raw,rawCover){
    let best=0; const ss=raw.filter(s=>!eqp(s[0],s[1]));
    for(const [p,q] of raw)if(eqp(p,q)){stat.pointCases++;best=max(best,raw.reduce((z,s)=>z+(s[2]>0&&on(s[0],s[1],p)?s[2]:0),0))}
    let shear=0n;
    for(;;shear++)if([...ss,...rawCover].every(([p,q])=>q[1]-p[1]+shear*(q[0]-p[0])!==0n))break;
    const transform=p=>[p[0],p[1]+shear*p[0]];
    const cmpM=(s,t)=>S(s.dx*t.dy-t.dx*s.dy);
    const cmpA=(s,t)=>S(s.a*t.dy-t.a*s.dy);
    const same=(s,t)=>cmpM(s,t)===0&&cmpA(s,t)===0;
    const sign=(s,p)=>S(p[0]*s.dy-s.a-s.dx*p[1]);
    const line=(p,q,w=0)=>{p=transform(p);q=transform(q);if(p[1]>q[1])[p,q]=[q,p];const dx=q[0]-p[0],dy=q[1]-p[1];return {p,q,dx,dy,a:p[0]*dy-dx*p[1],w}};
    const cover=[];for(const [p,q] of rawCover){const l=line(p,q);if(!cover.some(t=>same(l,t)))cover.push(l)}
    const segs=ss.map(([p,q,w])=>line(p,q,w)).sort((s,t)=>cmpM(s,t)||cmpA(s,t));
    const k=cover.length,points=Array.from({length:k},()=>[]);
    for(const s of segs){
      s.cover=cover.findIndex(j=>same(s,j));
      s.l=s.cover<0?cover.findIndex(j=>sign(j,s.p)===0):s.cover;
      s.u=s.cover<0?cover.findIndex(j=>sign(j,s.q)===0):s.cover;
      if(s.l<0||s.u<0)throw Error("bad cover");
      points[s.l].push(s.p);points[s.u].push(s.q);
    }
    for(let j=0;j<k;j++){points[j].sort((p,q)=>S(p[1]-q[1]));points[j]=points[j].filter((p,i,a)=>i===0||!eqp(p,a[i-1]))}
    const cut=(s,j,sg)=>{let l=-1,u=-1;for(let i=0;i<points[j].length;i++)if(sg*sign(s,points[j][i])>=0){if(l<0)l=i;u=i}return l<0?null:[l,u]};
    for(const s of segs){s.li=points[s.l].findIndex(p=>eqp(p,s.p));s.ui=points[s.u].findIndex(p=>eqp(p,s.q));s.cuts=cover.map((_,j)=>[cut(s,j,-1),cut(s,j,1)])}
    const extend=(r,i)=>r===null?[i,i]:[min(r[0],i),max(r[1],i)];
    const meet=(a,b)=>!a||!b||max(a[0],b[0])>min(a[1],b[1])?null:[max(a[0],b[0]),min(a[1],b[1])];
    const contains=(a,i)=>a!==null&&a[0]<=i&&i<=a[1];
    const clone=a=>a.map(x=>x.map(r=>r===null?null:r.slice()));
    const key=(a,ov)=>JSON.stringify([a,ov?ov.map(x=>x.toString()):null]);
    let map=new Map(),initial=points.map(ps=>[null,null,ps.length?[0,ps.length-1]:null,ps.length?[0,ps.length-1]:null]);
    map.set(key(initial,null),{a:initial,ov:null,w:0,chosen:[]});
    let prev=null,late=Array(k).fill(false);
    function put(m,a,ov,w,chosen){const ky=key(a,ov),old=m.get(ky);if(old){stat.coalescences++;if(old.w>=w)return}m.set(ky,{a,ov,w,chosen})}
    for(const s of segs){
      const newBlock=prev===null||!same(s,prev),nextLate=cover.map(j=>cmpM(j,s)<=0);
      if(newBlock||nextLate.some((v,j)=>v&&!late[j])){
        const projected=new Map();
        for(const z of map.values()){
          const a=clone(z.a);
          for(let j=0;j<k;j++)if(nextLate[j]&&!late[j]){stat.phaseDrops++;if(a[j][0])a[j][0]=[a[j][0][1],a[j][0][1]];if(a[j][1])a[j][1]=[a[j][1][0],a[j][1][0]]}
          put(projected,a,newBlock?null:z.ov,z.w,z.chosen);
        }
        map=projected;
      }
      late=nextLate;prev=s;
      const next=new Map(map);
      for(const z of map.values()){
        stat.states++;const a=z.a;
        let ok=contains(a[s.l][2],s.li)&&contains(a[s.u][3],s.ui);
        for(let j=0;j<k&&ok;j++){
          for(const [r,sg] of [[a[j][0],1],[a[j][1],-1]])if(r&&(sg*sign(s,points[j][r[0]])<0||sg*sign(s,points[j][r[1]])<0)){ok=false;break}
        }
        if(ok&&s.cover>=0){stat.coverTests++;const [L,U]=a[s.cover];if(L&&points[s.cover][L[1]][1]>s.q[1]||U&&points[s.cover][U[0]][1]<s.p[1])ok=false}
        if(ok&&s.cover<0&&z.ov){stat.noncoverTests++;if(z.ov[0]>s.q[1]||z.ov[1]<s.p[1])ok=false}
        // Direct determinant oracle for the transition, not just the final score.
        const literal=z.chosen.every(t=>intersects([s.p,s.q],[t.p,t.q]));
        if(ok!==literal)throw Error("signature extension mismatch");
        if(!ok)continue;
        const b=clone(a);
        b[s.l][0]=extend(b[s.l][0],s.li);b[s.u][1]=extend(b[s.u][1],s.ui);
        for(let j=0;j<k;j++){
          if(late[j]){if(b[j][0])b[j][0]=[b[j][0][1],b[j][0][1]];if(b[j][1])b[j][1]=[b[j][1][0],b[j][1][0]]}
          else if(b[j][0]&&b[j][1]){stat.bothRole++;const p=b[j][0][0];if([...b[j][0],...b[j][1]].some(i=>i!==p))throw Error("prephase opposite roles")}
          b[j][2]=meet(b[j][2],s.cuts[j][0]);b[j][3]=meet(b[j][3],s.cuts[j][1]);
          // Exact structural check of paired allowed intervals on the finite point set.
          const [,,A,B]=b[j],N=points[j].length;
          if(A&&B&&!((A[0]===0&&B[1]===N-1)||(B[0]===0&&A[1]===N-1)||(A[0]===A[1]&&A[0]===B[0]&&B[0]===B[1])))throw Error("paired signs");
        }
        const ov=s.cover>=0?null:z.ov?[max(z.ov[0],s.p[1]),min(z.ov[1],s.q[1])]:[s.p[1],s.q[1]];
        put(next,b,ov,z.w+s.w,[...z.chosen,s]);
      }
      map=next;
    }
    for(const z of map.values())best=max(best,z.w);
    return best;
  }
  let seed=501206;const rnd=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n},ri=n=>BigInt(rnd(2*n+1)-n);
  function check(ss,cover){
    for(const weighted of [false,true]){
      const a=ss.map(s=>[s[0],s[1],weighted?s[2]:1]),got=solve(a,cover),want=oracle(a);
      if(got!==want)throw Error(`oracle mismatch ${got} ${want}`);
      stat.weighted++;
    }
    stat.instances++;
  }
  check([[[0n,0n],[0n,3n],2],[[-2n,-2n],[0n,0n],3],[[0n,0n],[1n,3n],4]],
    [[[0n,0n],[2n,1n]],[[0n,3n],[1n,3n]],[[-2n,-2n],[-1n,-2n]]]);
  for(let trial=0;trial<1000;trial++){
    const k=1+rnd(5),cover=[],pool=[];
    let common=[ri(3),ri(3)],parallel=[ri(3),ri(3)];if(eqp(parallel,[0n,0n]))parallel=[1n,0n];
    for(let j=0;j<k;j++){
      const p=trial%3===0?common:[ri(4),ri(4)];let d=trial%3===1?parallel:[ri(3),ri(3)];if(eqp(d,[0n,0n]))d=[0n,1n];
      const q=[p[0]+d[0],p[1]+d[1]];cover.push([p,q]);
      for(let h=-3;h<=3;h++)pool.push([p[0]+BigInt(h)*d[0],p[1]+BigInt(h)*d[1]]);
    }
    const n=1+rnd(12),ss=[];for(let i=0;i<n;i++)ss.push([pool[rnd(pool.length)],pool[rnd(pool.length)],rnd(13)-4]);check(ss,cover);
  }
  return stat;
}
console.log(JSON.stringify(roleCliqueDiagnostic()));
