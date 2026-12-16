'use strict';

/**
 * Reference implementation for the shared-row Poisson limit of rooted extensions.
 * No graph simulation or numerical proof is claimed. Density comparisons and
 * critical-set detection are exact for rational p. The finite-window PPP sampler
 * uses floating point, and the general Gaussian bridge factor may be estimated
 * by Monte Carlo. Intended for small fixed root counts.
 */

/** @param {number} mask */
function popcount(mask) {
  let count = 0;
  while (mask) { mask &= mask - 1; count++; }
  return count;
}

/** @param {number} mask */
function bits(mask) {
  const out = [];
  for (let i = 0; mask; i++, mask >>>= 1) if (mask & 1) out.push(i);
  return out;
}

/** @param {number} mask */
function* subsets(mask) {
  for (let s = mask; s; s = (s - 1) & mask) yield s;
}

/** @param {bigint} a @param {bigint} b */
function gcd(a, b) {
  while (b) [a, b] = [b, a % b];
  return a;
}

/** @param {number[]} xs */
function* permutations(xs) {
  if (!xs.length) { yield []; return; }
  for (let i = 0; i < xs.length; i++) {
    for (const tail of permutations(xs.slice(0, i).concat(xs.slice(i + 1)))) {
      yield [xs[i], ...tail];
    }
  }
}

/**
 * Canonical anchored key and all new-role orientations realizing it.
 * Multiplicity arrays are normalized by their gcd. At fixed p this is exactly
 * proportionality of the real weights M_T theta^|T|, because feature cardinality
 * is preserved by the relabeling. Anchor labels are held fixed.
 * @param {{roles:number[],terms:{mask:number,m:bigint}[]}} component
 * @param {number[]} parent - actual label of each fixed root role
 */
function canonicalRow(component, parent) {
  const roleSet = new Set(component.roles);
  const divisor = component.terms.reduce((g, term) => gcd(g, term.m), 0n);
  let key = null;
  let orientations = [];
  for (const perm of permutations(component.roles)) {
    const slot = new Map(perm.map((r, i) => [r, i]));
    const entries = component.terms.map(term => {
      const anchors = bits(term.mask).filter(r => !roleSet.has(r))
        .map(r => parent[r]).sort((a, b) => a - b);
      if (anchors.some(v => v === undefined || v < 0)) throw Error('Unassigned active anchor');
      const fresh = bits(term.mask).filter(r => roleSet.has(r))
        .map(r => slot.get(r)).sort((a, b) => a - b);
      return JSON.stringify([anchors, fresh, (term.m / divisor).toString()]);
    }).sort();
    const candidate = JSON.stringify([component.roles.length, entries]);
    if (key === null || candidate < key) {
      key = candidate;
      orientations = [perm];
    } else if (candidate === key) orientations.push(perm);
  }
  return { key, orientations };
}

/**
 * Build the exact greedy partition for a fully grounded rooted pattern.
 * @param {number} k - number of roots (roles 0 through k-1)
 * @param {Record<string,number|bigint>} multiplicities - mask of exact root-neighbor set -> count
 * @param {bigint|number} numerator - rational p numerator
 * @param {bigint|number} denominator - rational p denominator
 */
function decompose(k, multiplicities, numerator, denominator) {
  if (!Number.isInteger(k) || k < 1 || k > 20) throw Error('Reference implementation requires 1 <= k <= 20');
  const pn = BigInt(numerator), pd = BigInt(denominator);
  if (pn <= 0n || pn >= pd) throw Error('Require 0 < p < 1');
  const full = (1 << k) - 1;
  const m = Array(full + 1).fill(0n);
  for (const [raw, value] of Object.entries(multiplicities)) {
    const mask = Number(raw);
    if (!Number.isInteger(mask) || mask < 0 || mask > full || BigInt(value) < 0n) {
      throw Error('Invalid multiplicity');
    }
    m[mask] += BigInt(value);
  }
  // Superset zeta transform: M_T=sum_{B superset T} m_B.
  const M = m.slice();
  for (let i = 0; i < k; i++) for (let mask = 0; mask <= full; mask++) {
    if (!(mask & (1 << i))) M[mask] += M[mask | (1 << i)];
  }
  for (let i = 0; i < k; i++) if (M[1 << i] === 0n) throw Error('Root without expansion neighbor');
  // Common-denominator scaling: W_T = pn^k * w_T^2, exact integer.
  const denominatorWeight = pn ** BigInt(k);
  const W = Array(full + 1).fill(0n);
  for (let mask = 1; mask <= full; mask++) {
    const s = BigInt(popcount(mask));
    W[mask] = M[mask] * M[mask] * (pd - pn) ** s * pn ** (BigInt(k) - s);
  }
  // Subset zeta transform for V(S).
  const V = W.slice();
  for (let i = 0; i < k; i++) for (let mask = 0; mask <= full; mask++) {
    if (mask & (1 << i)) V[mask] += V[mask ^ (1 << i)];
  }
  let A = 0;
  const levels = [], components = [];
  const p = Number(pn) / Number(pd);
  const floatWeight = value => Number(value) / Number(denominatorWeight);
  while (A !== full) {
    let B = 0, bestNumerator = 0n, bestDenominator = 1n;
    for (const s of subsets(full ^ A)) {
      const num = V[A | s] - V[A], den = BigInt(popcount(s));
      const cmp = num * bestDenominator - bestNumerator * den;
      if (cmp > 0n) { B = s; bestNumerator = num; bestDenominator = den; }
      else if (cmp === 0n) B |= s;
    }
    // Supermodularity implies the union of all maximizers is maximizing.
    const levelNumerator = V[A | B] - V[A], levelDenominator = BigInt(popcount(B));
    if (levelNumerator * bestDenominator !== bestNumerator * levelDenominator) {
      throw Error('Density union invariant failed');
    }
    const beta = Math.sqrt(floatWeight(levelNumerator) / Number(levelDenominator));
    if (levels.length && !(levels.at(-1).rhoNumerator * levelDenominator >
        levelNumerator * levels.at(-1).rhoDenominator)) throw Error('Density order invariant failed');

    // Residual support hypergraph connected components (new-role masks).
    const adjacency = Array(k).fill(0);
    for (const T of subsets(A | B)) if (M[T] > 0n && (T & B)) {
      const R = T & B;
      for (const i of bits(R)) adjacency[i] |= R;
    }
    let remaining = B;
    const group = [];
    while (remaining) {
      let E = remaining & -remaining, previous;
      do {
        previous = E;
        for (const i of bits(E)) E |= adjacency[i];
      } while (E !== previous);
      remaining ^= E;
      const ell = popcount(E), total = V[A | E] - V[A];
      if (total * levelDenominator !== levelNumerator * BigInt(ell)) {
        throw Error('Component density invariant failed');
      }
      const terms = [];
      for (const T of subsets(A | E)) if ((T & E) && M[T] > 0n) terms.push({ mask:T, m:M[T] });
      const moment = terms.reduce((s, t) => s + BigInt(popcount(t.mask)) * W[t.mask], 0n);
      const critical = [];
      for (const S of subsets(E)) if (S !== E) {
        const s = popcount(S), variance = V[A | S] - V[A];
        const cmp = variance * BigInt(ell) - total * BigInt(s);
        if (cmp > 0n) throw Error('Variance balance invariant failed');
        if (cmp === 0n) {
          const subsetMoment = terms.filter(t => !(t.mask & E & ~S))
            .reduce((sum, t) => sum + BigInt(popcount(t.mask)) * W[t.mask], 0n);
          const derivative = -(Number(subsetMoment) / Number(total) -
            (s / ell) * Number(moment) / Number(total)) / (p * (1 - p));
          critical.push({ mask:S, roles:bits(S), derivative });
        }
      }
      const comp = {
        id:components.length, level:levels.length, parentMask:A, mask:E,
        roles:bits(E), terms, ell, beta, sigma:Math.sqrt(floatWeight(total)), critical
      };
      comp.symmetry = canonicalRow(comp, Array.from({length:k}, (_, i) => i)).orientations.length;
      components.push(comp);
      group.push(comp);
    }
    levels.push({ mask:B, beta, rhoNumerator:levelNumerator, rhoDenominator:levelDenominator, components:group });
    A |= B;
  }
  return { k, p, M, W, V, denominatorWeight, levels, components };
}

/** @param {number} N */
function normalExtremeCenter(N) {
  const a = Math.sqrt(2 * Math.log(N));
  return a - (Math.log(Math.log(N)) + Math.log(4 * Math.PI)) / (2 * a);
}

/** @param {number} n @param {number} ell */
function falling(n, ell) {
  let out = 1;
  for (let i = 0; i < ell; i++) out *= n - i;
  return out;
}

/**
 * Projected-score center and leading coefficient. Multiply by K m^(t-1/2)
 * and add K m^t for the original extension-count center.
 * @param {ReturnType<typeof decompose>} model @param {number} n
 */
function projectedNormalization(model, n) {
  const center = model.components.reduce((sum, c) =>
    sum + c.sigma * normalExtremeCenter(falling(n, c.ell) / c.symmetry), 0);
  const leading = model.components.reduce((sum, c) => sum + c.ell * c.beta, 0);
  return { center, scale:1 / Math.sqrt(2 * Math.log(n)), leading };
}

/** @param {()=>number} rng */
function standardNormal(rng) {
  return Math.sqrt(-2 * Math.log(1 - rng())) * Math.cos(2 * Math.PI * rng());
}

/**
 * Gaussian bridge intensity (Monte Carlo except the trivial/no-drift single-cap cases).
 * The drift parameter is lambda=lim sqrt(2 log n)(p_n-p0).
 * @param {ReturnType<typeof decompose>['components'][number]} component
 * @param {{lambda?:number,trials?:number,rng?:()=>number}} [options]
 */
function bridgeIntensity(component, { lambda=0, trials=100000, rng=Math.random }={}) {
  if (!component.critical.length) return {value:1, stderr:0, exact:true};
  if (component.critical.length === 1 && lambda === 0) return {value:0.5, stderr:0, exact:true};
  const indices = new Map(component.roles.map((role, i) => [role, i]));
  const constraints = component.critical.map(s => ({
    indices:s.roles.map(role => indices.get(role)),
    bound:-(component.ell * lambda / 2) * s.derivative
  }));
  let hits = 0;
  for (let i = 0; i < trials; i++) {
    const z = component.roles.map(() => standardNormal(rng));
    const mean = z.reduce((a,b) => a+b,0) / z.length;
    if (constraints.every(c => c.indices.reduce((sum,j) => sum + z[j]-mean,0) <= c.bound)) hits++;
  }
  const value = hits / trials;
  return {value, stderr:Math.sqrt(value * (1-value) / trials), exact:false, trials};
}

/**
 * Draw PPP marks in [-D,D]. The transform x=exp(-y) has constant intensity I
 * on [exp(-D),exp(D)]. Successive exponential spacings sample the PPP exactly
 * up to floating-point arithmetic.
 * @param {number} I @param {number} D @param {()=>number} rng
 */
function poissonWindow(I, D, rng) {
  const points = [];
  const upper = Math.exp(D);
  let x = Math.exp(-D);
  while (true) {
    x += -Math.log(1 - rng()) / I;
    if (x > upper) break;
    points.push(-Math.log(x));
  }
  return points;
}

/**
 * Finite-window sampler. A repeated normalized anchored key reuses exactly its
 * stored marks and labels. Every allowed role permutation is explored.
 * @param {ReturnType<typeof decompose>} model
 * @param {number} D
 * @param {{intensities?:number[],rng?:()=>number,maxStates?:number,
 *          pointFactory?:(key:string,I:number,D:number)=>number[]}} [options]
 */
function sampleWindow(model, D, {
  intensities=model.components.map(c => {
    const result = bridgeIntensity(c);
    if (!result.exact) throw Error('Supply bridge intensities for multiple critical subsets');
    return result.value;
  }),
  rng=Math.random, maxStates=1000000, pointFactory
}={}) {
  if (!(D > 0) || !Number.isFinite(D)) throw Error('Require finite positive D');
  if (intensities.length !== model.components.length ||
      intensities.some(I => !(I > 0 && I <= 1))) throw Error('Require one positive intensity <=1 per component');
  const cache = new Map();
  let nextLabel = 0, states = 0, best = -Infinity, complete = 0;

  function rowFor(comp, prefix) {
    const { key, orientations } = canonicalRow(comp, prefix);
    const I = intensities[comp.id];
    let row = cache.get(key);
    if (!row) {
      const marks = pointFactory ? pointFactory(key, I, D) : poissonWindow(I, D, rng);
      if (marks.some(y => !Number.isFinite(y) || y < -D || y > D)) throw Error('Invalid pointFactory mark');
      row = { I, points:marks.map(y => ({
        y, labels:Array.from({length:comp.ell}, () => nextLabel++)
      })) };
      cache.set(key, row);
    } else if (Math.abs(row.I - I) > 1e-12) {
      throw Error('Identical row keys must use identical bridge intensities');
    }
    return { row, orientations };
  }

  function visit(j, a, prefix, score) {
    if (++states > maxStates) throw Error('Finite-window exploration exceeded maxStates; reduce D or raise the explicit limit');
    if (j === model.levels.length) {
      complete++;
      if (score > best) best = score;
      return;
    }
    const level = model.levels[j];
    if (a === level.components.length) { visit(j+1, 0, prefix, score); return; }
    const comp = level.components[a];
    const { row, orientations } = rowFor(comp, prefix);
    const used = new Set(prefix.filter(v => v >= 0));
    for (const point of row.points) {
      if (point.labels.some(v => used.has(v))) continue;
      for (const roles of orientations) {
        const next = prefix.slice();
        for (let i = 0; i < roles.length; i++) next[roles[i]] = point.labels[i];
        visit(j, a+1, next, score + comp.beta * point.y);
      }
    }
  }
  visit(0,0,Array(model.k).fill(-1),0);
  return { best, rows:cache.size, labels:nextLabel, states, complete };
}

/** Seeded noncryptographic RNG for repeatable numerical demonstrations. @param {number} seed */
function seededRng(seed) {
  let a = seed >>> 0;
  return () => {
    a = (a + 0x6D2B79F5) | 0;
    let t = Math.imul(a ^ (a >>> 15), 1 | a);
    t ^= t + Math.imul(t ^ (t >>> 7), 61 | t);
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}

module.exports = { decompose, canonicalRow, projectedNormalization, bridgeIntensity,
  poissonWindow, sampleWindow, seededRng, popcount };
