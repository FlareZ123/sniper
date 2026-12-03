// Agent46: exact integer-coordinate geometry, finite colouring diagnostics.
// Node.js, no dependencies. Multiplicity-labelled graph vertices are expanded only in the sponsor bins.
'use strict';

function assert(x,msg){if(!x)throw Error(msg)}

function rng(seed){let s=seed>>>0;return ()=>{s^=s<<13;s^=s>>>17;s^=s<<5;return (s>>>0)/4294967296}}

function within(p,q,r2){let dx=p.x-q.x,dy=p.y-q.y;return dx*dx+dy*dy<=r2}

function uniqueRanges(rs){let s=new Set(),a=[];for(let r of rs){let key=r.join(",");if(!s.has(key)){s.add(key);a.push(r)}}return a}

function checkABA(ranges,n){
  for(let i=0;i<ranges.length;i++)for(let j=i+1;j<ranges.length;j++){
    const a=new Set(ranges[i]),b=new Set(ranges[j]);let last=0,switches=0;
    for(let v=0;v<n;v++){let x=a.has(v)?(b.has(v)?0:1):(b.has(v)?2:0);if(x){if(last&&last!==x)switches++;last=x}}
    assert(switches<=1,"ABA violation");
  }
}

function colourOrdered(n,ranges,k,verifyShallowness=true){
  // Points are already in the order perpendicular to the separating direction.
  let cs=Array(n).fill(-1),rs=uniqueRanges(ranges.map(a=>[...a].sort((a,b)=>a-b)));
  for(let c=0;c<k-1;c++){
    rs=uniqueRanges(rs);
    const sets=rs.map(a=>new Set(a));
    rs=rs.filter((a,i)=>!rs.some((b,j)=>i!==j&&b.length<a.length&&b.every(v=>sets[i].has(v))));
    const skip=Array(n).fill(false),inc=Array.from({length:n},()=>[]);
    for(let j=0;j<rs.length;j++){
      const a=rs[j],s=new Set(a);
      assert(a.length>=2*(k-c)-1,"range too small after extraction");
      for(let v=a[0]+1;v<a[a.length-1];v++)if(cs[v]<0&&!s.has(v))skip[v]=true;
      for(let v of a)inc[v].push(j)
    }
    const count=rs.map(a=>a.reduce((z,v)=>z+(!skip[v]&&cs[v]<0?1:0),0));
    assert(count.every(x=>x>0),"non-skipped points fail to hit range");
    // Start with all non-skipped points; discard a point whenever all ranges it hits survive.
    for(let v=0;v<n;v++)if(cs[v]<0&&!skip[v]&&inc[v].length){
      if(inc[v].every(j=>count[j]>1)){for(let j of inc[v])count[j]--}
      else cs[v]=c;
    }
    if(verifyShallowness)assert(count.every(x=>x===1||x===2),"not 2-shallow");
    rs=rs.map(a=>a.filter(v=>cs[v]<0))
  }
  for(let v=0;v<n;v++)if(cs[v]<0)cs[v]=k-1;
  for(let a of ranges)assert(new Set(a.map(v=>cs[v])).size===k,"not polychromatic");
  return cs;
}

function oneSide(points,queries,k,r2){
  let P=points.map((p,i)=>({...p,i})).sort((a,b)=>a.x-b.x||a.i-b.i);
  const ranges=uniqueRanges(queries.map(q=>P.map((p,i)=>within(p,q,r2)?i:-1).filter(i=>i>=0)).filter(a=>a.length>=2*k-1));
  checkABA(ranges,P.length);
  const cs=colourOrdered(P.length,ranges,k);
  return {ranges:ranges.length,cs}
}

function unitDiskColour(sites,S,rand){
  const n=sites.length,r2=2*S*S,cell=p=>[Math.floor(p.x/S),Math.floor(p.y/S)],key=a=>a.join(",");
  const adj=sites.map(p=>sites.map((q,j)=>within(p,q,r2)?j:-1).filter(j=>j>=0)),deg=adj.map(a=>a.reduce((z,j)=>z+sites[j].count,0)-1);
  const delta=Math.min(...deg),h=Math.ceil((delta+1)/21);
  assert(h>=320,"test did not reach nontrivial theorem threshold: "+h);
  const eps=Math.sqrt(8*Math.log(40*h)/h),k=Math.floor((1-eps)*h/8),t=2*k;
  const cells=new Map();let siteCell=sites.map((p,i)=>{let ij=cell(p),ky=key(ij);
    if(!cells.has(ky))cells.set(ky,{ij,ids:[],count:0,groups:[[],[],[],[]]});
    let c=cells.get(ky);c.ids.push(i);c.count+=p.count;return c;
  });
  const dirCounts=[0,0,0,0,0],out=sites.map(()=>Array(k).fill(0));
  for(let i=0;i<n;i++)if(siteCell[i].count<h){
    let m=new Map();for(let j of adj[i])m.set(siteCell[j],(m.get(siteCell[j])||0)+sites[j].count);
    let sponsors=[...m.entries()].filter(([c,z])=>z>=h).sort((a,b)=>b[1]-a[1]);assert(sponsors.length,"no sponsor");
    let [c,z]=sponsors[0];assert(c!==siteCell[i]&&c.count>=h,"bad sponsor");
    let [x,y]=siteCell[i].ij,[a,b]=c.ij,d=y>b?0:y<b?1:x>a?2:3;
    c.groups[d].push(i)
  }
  let tries=0;
  for(let c of cells.values())if(c.count>=h){
    const active=c.groups.map((g,i)=>g.length?i:-1).filter(i=>i>=0);dirCounts[active.length]++;
    let Q=c.groups.flat();assert(Q.reduce((z,i)=>z+sites[i].count,0)<=20*(h-1),"too many requests");
    let P=c.ids.flatMap(i=>Array.from({length:sites[i].count},()=>i));
    if(active.length===0){assert(P.length>=2*k,"not enough clique resources");P.forEach((i,j)=>out[i][j%(k)]++);continue}
    const binsN=Math.max(2,active.length);
    let bins;
    for(let a=0;;a++){
      assert(a<50,"allocation trials unexpectedly failed");
      tries++;bins=Array.from({length:binsN},()=>[]);
      for(let i of P)bins[Math.floor(rand()*binsN)].push(i);
      if(active.every((d,b)=>c.groups[d].every(q=>bins[b].reduce((z,i)=>z+(within(sites[i],sites[q],r2)?1:0),0)>=t))&&(active.length!==1||bins[1].length>=k))break
    }
    for(let b=0;b<active.length;b++){
      let d=active[b];
      // N/S: horizontal ordering; E/W: vertical ordering.
      bins[b].sort((i,j)=>(d<2?sites[i].x-sites[j].x:sites[i].y-sites[j].y)||i-j);
      let rs=c.groups[d].map(q=>bins[b].map((i,j)=>within(sites[i],sites[q],r2)?j:-1).filter(j=>j>=0));
      let cs=colourOrdered(bins[b].length,rs,k);
      for(let j=0;j<cs.length;j++)out[bins[b][j]][cs[j]]++
    }
    if(active.length===1)bins[1].forEach((i,j)=>out[i][j%k]++)
  }
  for(let i=0;i<n;i++)if(siteCell[i].count<h)out[i][0]=sites[i].count;
  for(let i=0;i<n;i++){
    assert(out[i].reduce((a,b)=>a+b,0)===sites[i].count,"uncoloured vertices");
    for(let c=0;c<k;c++){
      let z=adj[i].reduce((z,j)=>z+out[j][c],0);
      assert(z>=(out[i][c]>0?2:1),"open-neighbourhood colour absent")
    }
  }
  return {delta,h,k,dirCounts,tries,sites:n,vertices:sites.reduce((z,p)=>z+p.count,0)}
}

function main(){
 let p0=[];for(let x=-2;x<=2;x++)for(let y=-1;y<=0;y++)p0.push({x,y});let q0=[];for(let x=-3;x<=3;x++)for(let y=0;y<=2;y++)q0.push({x,y});
 let small=0,smallRanges=0,random=0,randomRanges=0;
 for(let mask=1;mask<(1<<p0.length);mask++){
   let P=p0.filter((_,i)=>mask>>i&1);
   for(let k=1;k<=Math.floor((P.length+1)/2);k++){
     let a=oneSide(P,q0,k,5);if(a.ranges){small++;smallRanges+=a.ranges}
   }
 }
 let rand=rng(0x46c0ffee),int=(a,b)=>a+Math.floor(rand()*(b-a+1));
 for(let it=0;it<1000;it++){
   let P=Array.from({length:int(10,100)},()=>({x:int(-20,20),y:int(-12,0)})),Q=Array.from({length:int(5,45)},()=>({x:int(-25,25),y:int(0,15)}));
   let k=int(1,8),a=oneSide(P,Q,k,144);if(a.ranges){random++;randomRanges+=a.ranges}
 }
 let graphs=[],directions=[0,0,0,0,0];
 for(let it=0;it<30;it++){
   let S=100,sites=Array.from({length:9},(_,i)=>({x:10+(i%3)*40,y:10+Math.floor(i/3)*40,count:int(1300,1600)}));
   let dCount=it%5;
   for(let d=0;d<dCount;d++)for(let j=0;j<5;j++){
     let q=d===0?{x:int(5,95),y:int(100,145)}:d===1?{x:int(5,95),y:int(-45,-1)}:d===2?{x:int(100,145),y:int(5,95)}:{x:int(-45,-1),y:int(5,95)};
     if(sites.slice(0,9).reduce((z,p)=>z+(within(p,q,20000)?p.count:0),0)>=7000)sites.push({...q,count:int(1,10)});
   }
   let a=unitDiskColour(sites,S,rand);graphs.push(a);a.dirCounts.forEach((z,i)=>directions[i]+=z)
 }
 assert(directions.every(x=>x>0),"did not exercise all direction counts");
 return {small,smallRanges,random,randomRanges,graphs:graphs.length,vertices:graphs.reduce((z,a)=>z+a.vertices,0),minDelta:Math.min(...graphs.map(a=>a.delta)),maxDelta:Math.max(...graphs.map(a=>a.delta)),minK:Math.min(...graphs.map(a=>a.k)),maxK:Math.max(...graphs.map(a=>a.k)),directions,tries:graphs.reduce((z,a)=>z+a.tries,0),seed:"0x46c0ffee",status:"PASS"}
}

if (require.main === module) console.log(JSON.stringify(main()));
module.exports={colourOrdered,oneSide,unitDiskColour,main};
