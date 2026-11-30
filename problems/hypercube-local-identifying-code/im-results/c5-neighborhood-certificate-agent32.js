"use strict";

// Finite certificate for a diameter-four C5 plus a vertex v and its
// neighbors, when N[v] is covered by two balls through v and every ball
// contains at most four selected words.
// Every enumerated case has a four-ball cover or a safe four-set.
// Run with Node.js; no dependencies. Agent 32, 30 November 2026.

function run() {
  const assert = (condition, message) => {
    if (!condition) throw new Error(message);
  };
  const popcount = value => {
    let count = 0;
    for (; value; value &= value - 1) count++;
    return count;
  };
  const word = digits => digits === "0" ? 0 :
    [...digits].reduce((mask, digit) => mask | (1 << (+digit - 1)), 0);
  const cycle = ["0","15","1345","1234","23"].map(word);
  const base1 = [[1,4],[1,5],[2,3],[2,5],[3,4],
    ...[1,2,3,4,5].map(i => [i,6])];
  const base2 = [...[1,2,3,4,5].flatMap(i => [[i,6],[i,7]]),[6,7]];
  const key = edge => [...edge].sort((a,b) => a-b).join(",");
  function checkCatalog(v, n, catalog) {
    const actual = [];
    for (let a = 1; a <= n; a++) for (let b = a+1; b <= n; b++) {
      const u = v ^ (1 << (a-1)) ^ (1 << (b-1));
      if (cycle.every(c => popcount(u ^ c) <= 4)) actual.push(key([a,b]));
    }
    assert(JSON.stringify(actual.sort()) ===
      JSON.stringify(catalog.map(key).sort()), "neighbor-pair catalog");
  }
  checkCatalog(word("2456"),7,[...base1,[6,7]]);
  checkCatalog(word("1367"),8,[...base2,[6,8],[7,8]]);

  const blank = () => ({
    tested:0, maximum_degree_at_most_three:0,
    two_vertex_cover:0, maximum_ball_at_most_four:0,
    four_ball_cover:0, safe_four_set:0
  });
  const stats = {type1:blank(),type2:blank()};
  function evaluate(type,v,edges,n) {
    const counts=stats[type];
    counts.tested++;
    const degree=new Array(n+1).fill(0);
    for (const [a,b] of edges) {degree[a]++;degree[b]++;}
    if (Math.max(...degree)>3) return;
    counts.maximum_degree_at_most_three++;
    let twoCover=false;
    for (let a=1;a<=n && !twoCover;a++)
      for (let b=a;b<=n && !twoCover;b++)
        if (edges.every(edge=>edge.includes(a)||edge.includes(b))) twoCover=true;
    if (!twoCover) return;
    counts.two_vertex_cover++;
    const S=[...cycle,v,...edges.map(([a,b])=>
      v^(1<<(a-1))^(1<<(b-1)))];
    assert(new Set(S).size===S.length && S.length<=12, "vertex inventory");
    assert(S.every(x=>S.every(y=>popcount(x^y)<=4)), "diameter");
    const neighborhoods=new Map();
    S.forEach((s,i)=>{
      for (let a=0;a<n;a++) {
        const c=s^(1<<a);
        neighborhoods.set(c,(neighborhoods.get(c)||0)|(1<<i));
      }
    });
    const masks=[...new Set(neighborhoods.values())];
    if (Math.max(...masks.map(popcount))>4) return;
    counts.maximum_ball_at_most_four++;
    const options=S.map((s,i)=>masks.filter(mask=>mask&(1<<i)));
    const memo=new Set();
    function cover(remaining,budget) {
      if (!remaining) return true;
      if (!budget || popcount(remaining)>4*budget) return false;
      const state=5*remaining+budget;
      if (memo.has(state)) return false;
      let first=0;
      while (!(remaining&(1<<first))) first++;
      for (const mask of options[first])
        if (cover(remaining&~mask,budget-1)) return true;
      memo.add(state);
      return false;
    }
    if (cover((1<<S.length)-1,4)) {
      counts.four_ball_cover++;
      return;
    }
    const forbidden=masks.filter(mask=>popcount(mask)>=2 && popcount(mask)<=4);
    let safe=false;
    outer:
    for (let a=0;a<S.length-3;a++)
      for (let b=a+1;b<S.length-2;b++)
        for (let c=b+1;c<S.length-1;c++)
          for (let d=c+1;d<S.length;d++) {
            const R=(1<<a)|(1<<b)|(1<<c)|(1<<d);
            if (!forbidden.some(mask=>(mask&R)===mask)) {
              safe=true;
              break outer;
            }
          }
    assert(safe,"unresolved configuration: "+JSON.stringify({type,v,edges,S}));
    counts.safe_four_set++;
  }
  for (let mask=0;mask<1<<10;mask++)
    for (let leaves=0;leaves<=3;leaves++)
      evaluate("type1",word("2456"),[
        ...base1.filter((edge,i)=>mask&(1<<i)),
        ...Array.from({length:leaves},(_,i)=>[6,7+i])
      ],6+leaves);

  for (let mask=0;mask<1<<11;mask++)
    for (let left=0;left<=3;left++)
      for (let right=0;right<=3;right++)
        for (let both=0;both<=3-Math.max(left,right);both++) {
          let next=8;
          const extra=[];
          for (let i=0;i<left;i++) extra.push([6,next++]);
          for (let i=0;i<right;i++) extra.push([7,next++]);
          for (let i=0;i<both;i++) {
            extra.push([6,next],[7,next]);
            next++;
          }
          evaluate("type2",word("1367"),[
            ...base2.filter((edge,i)=>mask&(1<<i)),...extra
          ],next-1);
        }
  const expected={
    type1:[4096,1568,674,674,539,135],
    type2:[61440,3559,3559,3384,2414,970]
  };
  for (const type of ["type1","type2"]) {
    assert(JSON.stringify(Object.values(stats[type]))===
      JSON.stringify(expected[type]),"enumeration totals");
    const s=stats[type];
    assert(s.maximum_ball_at_most_four===s.four_ball_cover+s.safe_four_set,
      "every necessary configuration resolved");
  }
  return {configurations:stats,unresolved:0};
}
console.log(JSON.stringify(run(),null,2));
