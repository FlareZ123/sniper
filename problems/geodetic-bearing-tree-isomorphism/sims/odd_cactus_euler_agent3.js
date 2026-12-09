// Exact deterministic BFS regression of Euler active-set theorem R.
function check() {
  let s=413103, rnd=n=>{s=(Math.imul(s,1664525)+1013904223)>>>0;return s%n};
  let cases=0,active=0,nested=0,disjoint=0,markedOn=0,shared=0,maxRank=0;
  function verify(g,cy,p) {
    const n=g.length,par=Array(n).fill(-1),dep=Array(n).fill(-1);
    function bfs(r){let a=Array(n).fill(-1),d=Array(n).fill(-1),q=[r];d[r]=0;
      for(let i=0;i<q.length;i++){let v=q[i];for(let w of g[v])if(d[w]<0){d[w]=d[v]+1;a[w]=v;q.push(w)}}
      return [a,d]}
    let [h,d]=bfs(p);let inH=(x,y)=>h[x]===y||h[y]===x;
    let sets=[],entries=[];
    for(let C of cy){
      let q=C.reduce((x,y)=>d[x]<d[y]?x:y),ch=C.filter(x=>h[x]===q);
      if(ch.length!==2)throw Error("ports");
      let set=new Set();for(let x=0;x<n;x++){let v=x;while(v>=0&&!ch.includes(v))v=h[v];if(v>=0)set.add(x)}
      sets.push(set);entries.push(q);
    }
    const S=new Set(sets.flatMap(a=>[...a]));
    let m=sets.filter((a,i)=>!sets.some((b,j)=>i!==j&&a.size<b.size&&[...a].every(x=>b.has(x)))).length;
    for(let i=0;i<sets.length;i++)for(let j=i+1;j<sets.length;j++){
      let a=sets[i],b=sets[j],inter=[...a].some(x=>b.has(x));
      if(inter&&![...a].every(x=>b.has(x))&&![...b].every(x=>a.has(x)))throw Error("not laminar");
    }
    let sum=0,degreeDrop=false;
    for(let r=0;r<n;r++){
      let [a]=bfs(r);let changed=a.some((v,x)=>v>=0&&!inH(v,x));
      if(changed!==S.has(r))throw Error("active");
      let degp=a.filter(v=>v===p).length+(a[p]>=0?1:0);degreeDrop ||=degp<g[p].length;
      if(changed){sum+=2-g[r].length;active++;}
    }
    if(2*m!==2*cy.length+sum)throw Error("Euler");
    if(degreeDrop!==cy.some(C=>C.includes(p)))throw Error("marker");
    if(degreeDrop)markedOn++;
    if(new Set(entries).size<entries.length)shared++;
    if(m<cy.length)nested++;else disjoint++;
    cases++;maxRank=Math.max(maxRank,cy.length);
  }
  for(let trial=0;trial<1000;trial++){
    let g=[[]],cy=[];
    function v(){g.push([]);return g.length-1}
    function e(a,b){g[a].push(b);g[b].push(a)}
    let steps=2+rnd(12);
    for(let t=0;t<steps;t++){let q=rnd(g.length);if(rnd(4)===0){e(q,v());continue;}
      let C=[q],len=3+2*rnd(3);
      for(let j=1;j<len;j++){let w=v();e(C.at(-1),w);C.push(w)}
      e(C.at(-1),q);cy.push(C);
    }
    for(let p=0;p<g.length;p++)verify(g,cy,p)
  }
  return {cases,active,nested,disjoint,markedOn,shared,maxRank};
}
console.log(JSON.stringify(check()));
