// Node.js, no dependencies. Deterministic local occurrence checks for endpoint faces.
function replay() {
  let seed=0x9e3779b9;
  const rand=()=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed/4294967296};
  const pick=n=>Math.floor(rand()*n);
  const mod=(a,n)=>((a%n)+n)%n;
  const between=(a,b,c,n)=>mod(c-a,n)>0&&mod(c-a,n)<mod(b-a,n);
  const crosses=(a,b,c,d,n)=>new Set([a,b,c,d]).size===4 && between(a,b,c,n)!==between(a,b,d,n);
  const pairs=a=>a.flatMap((x,i)=>a.slice(i+1).map(y=>[x,y]));
  const dist=(a,b,n)=>Math.min(mod(a-b,n),mod(b-a,n));
  const assert=(x,msg)=>{if(!x)throw Error(msg)};
  function certificate(f,chords,stars,g){
    const n=2*f,mid=i=>2*i+1;
    const incompatible=(a,b)=>stars.some(s=>s.includes(a)&&s.includes(b));
    let out=[];
    if(!chords.length){
      if(f<=3)out=Array.from({length:f},(_,i)=>mid(i));
      else if(!incompatible(mid(0),mid(2)))out=[mid(0),mid(1),mid(2)];
      else out=[mid(1),mid(2),mid(3)];
    }else{
      const [a,b]=chords[0];
      for(const [start,end] of [[a,b],[b,a]]){
        const span=mod(end-start,n);
        let lo=0,hi=span;
        for(const [c,d] of chords){
          const x=mod(c-start,n),y=mod(d-start,n);
          if(x<=span&&y<=span&&Math.abs(x-y)<hi-lo){lo=Math.min(x,y);hi=Math.max(x,y)}
        }
        let inn=[];
        for(let i=lo+1;i<hi;i++){let x=mod(start+i,n);if(x%2)inn.push(x)}
        const need=g===8?2:1;
        assert(inn.length>=need,"minimal cap too short");
        out.push(...inn.slice(0,need));
      }
    }
    const need=chords.length?(g===8?4:2):Math.min(3,f);
    assert(new Set(out).size===out.length&&out.length>=need,"wrong cardinality");
    assert(out.every(x=>x%2===1&&chords.every(c=>!c.includes(x))),"forbidden retained");
    assert(pairs(out).every(([a,b])=>!incompatible(a,b)),"star conflict");
    return out;
  }
  let models=0,mixed=0,high=0,selected=0;
  for(let trial=0;trial<8000;trial++){
    const g=trial%2?7:8,f=2+pick(39),n=2*f,chords=[],stars=[],objects=[];
    const min=g===8?5:3;
    for(let i=0;i<35;i++){
      let object,group,edges;
      if(pick(2)===0){
        const a=2*pick(f),b=2*pick(f)+1;
        if(dist(a,b,n)<min||chords.some(c=>c[0]===a&&c[1]===b))continue;
        // A common boundary H vertex cannot attach to consecutive mids.
        if(chords.some(c=>c[0]===a&&dist(c[1],b,n)===2))continue;
        object=[a,b];edges=[object];
      }else{
        const k=2+pick(Math.max(1,Math.floor(f/2)-1));
        group=[...new Set(Array.from({length:k},()=>2*pick(f)+1))];
        if(group.length<2||pairs(group).some(([a,b])=>dist(a,b,n)===2))continue;
        if(stars.some(s=>group.filter(x=>s.includes(x)).length>=2))continue;
        edges=pairs(group);
      }
      if(objects.some(old=>old.some(([a,b])=>edges.some(([c,d])=>crosses(a,b,c,d,n)))))continue;
      if(group)stars.push(group);else chords.push(object);
      objects.push(edges);
    }
    const keep=certificate(f,chords,stars,g);
    models++;mixed+=Number(chords.length>0);high+=Number(stars.some(s=>s.length>=8));selected+=keep.length;
  }
  // Extremal fan and alternating high-rank star: no bound on rank.
  for(let f=4;f<=100;f+=2){
    certificate(f,[],[Array.from({length:f/2},(_,i)=>4*i+1)],8);
    models++;
  }
  return {models,mixed,high,selected,status:"PASS"};
}
if(typeof module!=="undefined"&&module.exports){module.exports={replay};if(require.main===module)console.log(replay())}
