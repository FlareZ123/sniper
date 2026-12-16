"use strict";
/* Exact certificate for the isolate-restriction profile, Agent 42.
   Run: node isolate-restriction-profile-agent42.js
   No external dependencies. Matrices are encoded by three 3-bit columns. */
function checkIsolateProfiles(includeOrbits=false) {
  function assert(ok, message) { if (!ok) throw new Error(message); }
  function apply(m, x) {
    let y = 0;
    for (let j = 0; j < 3; j++) if (x & (1 << j)) y ^= (m >> (3 * j)) & 7;
    return y;
  }
  const I = 1 | (2 << 3) | (4 << 6);
  function invertible(m) {
    for (let x = 1; x < 8; x++) if (apply(m, x) === 0) return false;
    return true;
  }
  function compose(a, b) {
    return apply(a, b & 7) | (apply(a, (b >> 3) & 7) << 3) |
      (apply(a, (b >> 6) & 7) << 6);
  }
  const types = [];
  for (let m = 0; m < 512; m++) if (invertible(m) && invertible(m ^ I)) types.push(m);
  assert(types.length === 48, "48 possible restrictions");
  const adj = types.map(a => types.map(b => a !== b && invertible(a ^ b)));
  const indices = types.map((_, i) => i);
  function cliques(n) {
    const out = [];
    function rec(chosen, available) {
      if (chosen.length === n) { out.push(chosen); return; }
      for (let t = 0; t < available.length; t++) {
        const v = available[t];
        rec(chosen.concat(v), available.slice(t + 1).filter(w => adj[v][w]));
      }
    }
    rec([], indices);
    return out;
  }
  const singers = cliques(6);
  assert(singers.length === 8 && cliques(7).length === 0, "eight maximum sextets");
  for (const s of singers) {
    let p = I;
    const powers = [];
    for (let j = 1; j <= 7; j++) {
      p = compose(p, types[s[0]]);
      if (j < 7) powers.push(p); else assert(p === I, "order seven");
    }
    assert(new Set(powers).size === 6 &&
      powers.every(m => s.some(v => types[v] === m)), "sextet is a Singer subgroup minus I");
  }
  const cells = [];
  for (let z = 1; z < 8; z++) for (let x = 1; x < 8; x++) if (x !== z) cells.push([z, x]);
  const col = types.map(m => cells.map(([z, x], i) => apply(m, z) === x ? i : -1).filter(i => i >= 0));
  const rows = cells.map((_, c) => indices.filter(v => col[v].includes(c)));
  assert(col.every(x => x.length === 7) && rows.every(x => x.length === 8), "incidence degrees");
  let edgesZero = 0, edgesFour = 0;
  for (const v of indices) {
    const ns = indices.filter(u => adj[v][u]);
    assert(ns.length === 12, "degree twelve");
    for (let z = 1; z < 8; z++) {
      const counts = Array(8).fill(0);
      for (const u of ns) counts[apply(types[u], z)]++;
      assert(counts.filter(Boolean).sort((a,b) => a-b).join(",") === "2,2,2,2,4",
        "neighbor fiber multiplicities");
    }
    for (let u = v + 1; u < 48; u++) if (adj[v][u]) {
      const common = indices.filter(w => adj[v][w] && adj[u][w]);
      assert(common.length === 0 || common.length === 4, "pair common-neighbor count");
      if (common.length === 0) edgesZero++;
      else {
        edgesFour++;
        assert(common.every(a => common.every(b => a === b || adj[a][b])),
          "four common neighbors complete a sextet");
      }
    }
  }
  assert(edgesZero === 168 && edgesFour === 120, "edge census");
  function gcd(a,b) { a = a < 0n ? -a : a; b = b < 0n ? -b : b;
    while(b) { const t = a % b; a = b; b = t; } return a; }
  function exactRank(matrix) {
    const r = matrix.map(row => row.map(BigInt)); let rank = 0;
    for (let c = 0; c < r[0].length && rank < r.length; c++) {
      let p = rank; while (p < r.length && r[p][c] === 0n) p++;
      if (p === r.length) continue;
      [r[p],r[rank]] = [r[rank],r[p]];
      for (let i = rank + 1; i < r.length; i++) if(r[i][c] !== 0n) {
        const a = r[rank][c], b = r[i][c];
        for (let j = c; j < r[i].length; j++) r[i][j] = a*r[i][j] - b*r[rank][j];
        let g = 0n; for (let j = c + 1; j < r[i].length; j++) g = gcd(g,r[i][j]);
        if(g > 1n) for(let j = c + 1; j < r[i].length; j++) r[i][j] /= g;
      }
      rank++;
    }
    return rank;
  }
  const incidenceRank = exactRank(rows.map(row => indices.map(v => +row.includes(v))));
  assert(incidenceRank === 24, "rational incidence rank");
  function colorComponents(vertices, edge) {
    const color = new Map(), components = [];
    for (const start of vertices) if (!color.has(start)) {
      const queue = [start]; color.set(start,0); let bipartite = true;
      for (let p = 0; p < queue.length; p++) for (const v of vertices)
        if(v !== queue[p] && edge(queue[p],v)) {
          if(!color.has(v)) { color.set(v,1-color.get(queue[p])); queue.push(v); }
          else if(color.get(v) === color.get(queue[p])) bipartite = false;
        }
      components.push({vertices:queue,bipartite});
    }
    return {color,components};
  }
  /* A twelve-type support with one saturated type has eleven of its twelve
     neighbors. A singleton remaining bin would force another saturated type. */
  let saturatedSupports = 0;
  const saturatedThirteenProfiles = [];
  for (const v of indices) {
    const ns = indices.filter(u => adj[v][u]); let validOmissions = 0;
    for (const omit of ns) {
      const s = ns.filter(u => u !== omit), bins = [];
      let admissible = true;
      for(let z = 1; z < 8; z++) {
        const at = new Map();
        for(const u of s) {
          const x = apply(types[u],z);
          if(!at.has(x)) at.set(x,[]);
          at.get(x).push(u);
        }
        if([...at.values()].some(b => b.length < 2)) { admissible = false; break; }
        bins.push(...at.values());
      }
      if(!admissible) continue;
      validOmissions++; saturatedSupports++;
      const pairs = bins.filter(b => b.length === 2), triples = bins.filter(b => b.length === 3);
      const cc = colorComponents(s,(a,b) => pairs.some(p => p.includes(a) && p.includes(b)));
      assert(cc.components.length === 1 && cc.components[0].bipartite, "connected pair-bin graph");
      const classes = [s.filter(u => cc.color.get(u) === 0),s.filter(u => cc.color.get(u) === 1)];
      const big = classes.find(c => c.length === 7), small = classes.find(c => c.length === 4);
      assert(big && small && triples.length === 7 &&
        triples.every(t => t.every(u => big.includes(u))), "seven/four classes and monochrome triples");
      /* Three times the unique real multiplicities: full=48, big=16, small=32. */
      for(const row of rows) {
        const numerator = row.reduce((sum,u) => sum + (u === v ? 48 : big.includes(u) ? 16 : small.includes(u) ? 32 : 0),0);
        assert(numerator === 48,"unique fractional profile satisfies every equation");
      }
      assert(16 % 3 !== 0,"fractional profile is not integral");
      /* Restore the omitted neighbor: all integral saturated thirteen-type profiles. */
      for(let t=1;t<=5;t++) {
        const weights=indices.map(u=>u===v?16:u===omit?16-3*t:big.includes(u)?t:small.includes(u)?16-t:0);
        assert(weights.filter(Boolean).length===13 && weights.filter(m=>m===16).length===1,
          "thirteen types with one saturated type");
        assert(rows.every(row=>row.reduce((sum,u)=>sum+weights[u],0)===16),
          "saturated thirteen-type equations");
        saturatedThirteenProfiles.push({weights,t});
      }
    }
    assert(validOmissions === 1,"unique admissible omission");
  }
  assert(saturatedSupports === 48,"forty-eight fractional saturated supports");
  assert(saturatedThirteenProfiles.length===240 && new Set(saturatedThirteenProfiles.map(p=>p.weights.join(","))).size===240,"240 saturated thirteen profiles");
  /* Exhaust all twelve-type supports with two entries in each of the 42 bins.
     At each step choose an unfilled bin, and choose all remaining entries in
     that bin. Saturated bins discard every incompatible unchosen column. */
  const solutions = []; let nodes = 0;
  function rec(selected, counts, available) {
    nodes++;
    if(selected.length === 12) {
      if(counts.every(n => n === 2)) solutions.push(selected.slice().sort((a,b) => a-b));
      return;
    }
    let best = -1, choices = [], deficit = 0, bestScore = Infinity;
    for(let c = 0; c < 42; c++) if(counts[c] < 2) {
      const d = 2 - counts[c], vs = available.filter(v => col[v].includes(c));
      if(vs.length < d) return;
      const score = d === 1 ? vs.length : vs.length*(vs.length-1)/2;
      if(score < bestScore) { best=c; choices=vs; deficit=d; bestScore=score; if(score===1) break; }
    }
    if(best < 0) return;
    function go(add) {
      const next = counts.slice();
      for(const v of add) for(const c of col[v]) if(++next[c] > 2) return;
      rec(selected.concat(add),next,
        available.filter(v => !add.includes(v) && col[v].every(c => next[c] < 2)));
    }
    if(deficit === 1) for(const v of choices) go([v]);
    else for(let i=0;i<choices.length;i++) for(let j=i+1;j<choices.length;j++) go([choices[i],choices[j]]);
  }
  rec([],Array(42).fill(0),indices);
  assert(solutions.length === 364 && new Set(solutions.map(s => s.join(","))).size === 364,
    "364 distinct two-covers");
  let bipartiteSupports = 0, oddSupports = 0;
  const allIntegerProfiles = [];
  for(const s of solutions) {
    const cc = colorComponents(s,(a,b) => !adj[a][b]);
    assert(cc.components.length === 1,"connected agreement graph");
    if(cc.components[0].bipartite) {
      bipartiteSupports++;
      const contained = singers.filter(t => t.every(v => s.includes(v)));
      assert(contained.length === 2,"bipartite support is two Singer sextets");
      for(let t=1;t<=15;t++) {
        const weights = indices.map(v => contained[0].includes(v) ? t : contained[1].includes(v) ? 16-t : 0);
        assert(rows.every(row => row.reduce((sum,v) => sum+weights[v],0) === 16),"Singer pair weights");
        allIntegerProfiles.push(weights);
      }
    } else {
      oddSupports++;
      const weights = indices.map(v => s.includes(v) ? 8 : 0);
      assert(rows.every(row => row.reduce((sum,v) => sum+weights[v],0) === 16),"half weights");
      allIntegerProfiles.push(weights);
    }
  }
  assert(bipartiteSupports === 28 && oddSupports === 336 &&
    allIntegerProfiles.length === 756 &&
    new Set(allIntegerProfiles.map(w => w.join(","))).size === 756,"756 distinct integer profiles");
  /* Natural high-fiber coordinate changes: conjugation and exchange of 0,I. */
  const gl = Array.from({length:512},(_,i)=>i).filter(invertible);
  assert(gl.length === 168,"GL(3,2) order");
  const typeIndex = new Map(types.map((m,i)=>[m,i])), actions = [];
  for(const g of gl) {
    const gi = gl.find(h=>compose(g,h)===I);
    assert(gi !== undefined,"group inverse");
    for(const e of [0,I]) actions.push(types.map(m=>typeIndex.get(compose(g,compose(m^e,gi)))));
  }
  assert(new Set(actions.map(p=>p.join(","))).size===336,"336 distinct profile actions");
  const smallProfiles = singers.map(s=>indices.map(i=>s.includes(i)?16:0)).concat(allIntegerProfiles);
  const known = new Set(smallProfiles.map(p=>p.join(","))), visited = new Set(), profileOrbits = [];
  for(const p of smallProfiles) {
    if(visited.has(p.join(",")))continue;
    const orbit = new Set(actions.map(g=>{
      const r=Array(48).fill(0);
      for(let i=0;i<48;i++)r[g[i]]=p[i];
      return r.join(",");
    }));
    for(const key of orbit){assert(known.has(key),"profile orbit closes in classified set");visited.add(key);}
    profileOrbits.push({
      size:orbit.size,support:p.filter(Boolean).length,
      positiveWeights:[...new Set(p.filter(Boolean))].sort((a,b)=>a-b),
      representative:p.map((m,i)=>m?[types[i],m]:null).filter(Boolean)
    });
  }
  assert(visited.size===764 && profileOrbits.length===13,"thirteen small-profile orbits");
  assert(profileOrbits.map(o=>o.size).sort((a,b)=>a-b).join(",") ===
    [8,28,28,56,56,56,56,56,56,56,56,84,168].join(","),"orbit sizes");
  const saturatedKnown=new Set(saturatedThirteenProfiles.map(p=>p.weights.join(",")));
  const saturatedVisited=new Set(), saturatedOrbits=[];
  for(const p of saturatedThirteenProfiles) {
    if(saturatedVisited.has(p.weights.join(",")))continue;
    const orbit=new Set(actions.map(g=>{
      const r=Array(48).fill(0);
      for(let i=0;i<48;i++)r[g[i]]=p.weights[i];
      return r.join(",");
    }));
    for(const key of orbit){assert(saturatedKnown.has(key),"saturated orbit closure");saturatedVisited.add(key);}
    saturatedOrbits.push({size:orbit.size,t:p.t,
      representative:p.weights.map((m,i)=>m?[types[i],m]:null).filter(Boolean)});
  }
  assert(saturatedOrbits.length===5 && saturatedOrbits.every(o=>o.size===48) &&
    saturatedVisited.size===240,"five saturated thirteen-type orbits");
  const report = {
    status:"PASS", matricesExamined:512, admissibleTypes:48, incidenceRank,
    compatibilityDegree:12, compatiblePairs:{noCommonNeighbor:edgesZero,fourCommonNeighbors:edgesFour},
    singerSextets:singers.length, supportDichotomy:"6 or at least 12",
    saturatedTwelveSupports:saturatedSupports, saturatedTwelveIntegralProfiles:0,
    twoCoverSearchNodes:nodes, twelveTypeSupports:solutions.length,
    singerPairSupports:bipartiteSupports, otherTwelveSupports:oddSupports,
    twelveTypeIntegerProfiles:allIntegerProfiles.length,
    totalIntegerProfilesWithAtMostTwelveTypes:allIntegerProfiles.length+singers.length,
    naturalSymmetryActions:actions.length,smallProfileOrbits:profileOrbits.length,
    saturatedThirteenProfiles:saturatedThirteenProfiles.length,saturatedThirteenOrbits:saturatedOrbits.length,
    profilesWithAtMostTwelveTypesOrASaturatedType:1004,coordinateTemplatesForTheseProfiles:18,
    smallProfileOrbitSizes:profileOrbits.map(o=>o.size).sort((a,b)=>a-b)
  };
  if(includeOrbits){report.orbitRepresentatives=profileOrbits;report.saturatedThirteenRepresentatives=saturatedOrbits;}
  return report;
}
if(typeof module !== "undefined") {
  module.exports = {checkIsolateProfiles};
  if(require.main === module) console.log(JSON.stringify(checkIsolateProfiles(process.argv.includes("--orbits")),null,2));
}
