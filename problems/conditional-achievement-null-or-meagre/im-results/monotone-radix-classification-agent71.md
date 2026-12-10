# Monotone-slope nested-radix classification — Agent 71, 2026-12-10

**Partial result for Głąb–Marchwicki (2018), Problem 4.5, not a resolution of the unrestricted question.** A complete analytic characterization of full versus meagre achievement sets for the parallel paired-level model used in several examples. New proof companion; independent review and literature priority pending.

## Statement

Let R_k≥2 be integers, a_0=1, a_k=a_(k−1)/R_k, and let b_k>0 tend to zero. Write r_k=a_k/b_k and suppose r_k is nonincreasing with r_k→0. Let M_k be positive integers satisfying M_k a_k≥1. Concatenate, at increasing levels k, M_k adjacent pairs (a_k,b_k), (−a_k,−b_k). Write A for its original-order convergent subsums, A_abs for absolutely convergent subsums, and SR for convergent rearrangement sums.

**Theorem.** SR=R² always, and exactly one of the following occurs:

* If R_k b_k→0, then A=R².
* Otherwise the horizontal projection of A is meagre in R, hence A is meagre in R².

Thus the original P4.5 has an affirmative answer throughout this model, and the criterion is sharp. The model includes arbitrarily irregular radix growth, nonmonotone b_k, and arbitrarily large finite multiplicities; monotonicity of the *ratio* r_k is essential to the proof below, not assumed for the original question.

The full ordered series converges to zero because each pair cancels and the norms of its terms tend to zero. Its absolute horizontal mass is at least 2 per level. For any functional (u,v)↦αu+βv, if β=0 and α≠0 the absolute mass diverges; otherwise |αa_k+βb_k|≥|β|b_k/2 eventually because r_k→0, and M_k b_k≥1/r_k→∞. Thus the convergence functional space is zero and Lévy–Steinitz gives SR=R². Exactly the two vertical unit directions are Lévy vectors.

## Necessary condition for nonmeagreness

For an arbitrary convergent selector, its block increments are (r_k v_k,v_k), with v_k=m_k b_k, m_k integer, |m_k|≤M_k. Fix epsilon>0. Convergence gives some K such that for every k≥K and l≥k, the vertical tail partial sums V_l=sum_(j=k)^l v_j satisfy |V_l|≤epsilon. Abel summation gives

```
sum_(j=k)^l r_j v_j = r_l V_l + sum_(j=k)^(l−1) (r_j−r_(j+1)) V_j.
```

All weights on the right are nonnegative and sum to r_k; consequently the absolute horizontal tail limit is ≤epsilon r_k. Every horizontal endpoint before level k is an integer multiple of a_(k−1), by nested integer radices. Thus any horizontal achievement x obeys dist(x,a_(k−1)Z)≤epsilon r_k for all k≥K.

If R_k b_k does not tend to zero, choose delta>0 and infinitely many k with R_k b_k≥delta, and choose epsilon=delta/4. Since epsilon r_k/a_(k−1)=epsilon/(R_k b_k)≤1/4 at these k, the horizontal projection lies in the union over K of the intersections over those k≥K of the closed sets

```
{ x : dist(x,a_(k−1)Z) ≤ a_(k−1)/4 }.
```

Each intersection is closed nowhere dense: every open interval contains a complementary lattice gap at sufficiently fine scales a_(k−1)→0. Hence the projection, and therefore its product with R containing A, is meagre. In particular A is proper. No descriptive-set-theoretic regularity hypothesis on A is required.

## Sufficient condition: constructive simultaneous horizontal and vertical convergence

Suppose p_k=R_k b_k→0. Let an arbitrary target be (x,y). We first make a finite selection whose horizontal sum differs from x by <1/8. Indeed, each level has enough copies of either sign to achieve ±1 exactly because 1/a_k is an integer. Use finitely many distinct levels to attain an integer nearest x. At one later fine level round the remaining horizontal residual to the nearest multiple of a_k (magnitude <1, so multiplicity is sufficient); choose its scale <1/4. This yields a finite selection with residual (x',y'), |x'|<1/8, and y' any finite real.

Skip levels until N, which can be arbitrarily large. From level N onward, let H_(k−1), S_(k−1) be selected horizontal and vertical cumulative sums on that tail, both initially zero. Define
```
q_k = (x'−H_(k−1))/r_k − (y'−S_(k−1)),
z_k = S_k−y',
tau_k = r_k/r_(k+1)−1 ≥ 0.
```
At level k select m_k copies of the appropriate sign, i.e. v_k=m_k b_k, H_k=H_(k−1)+r_k v_k, S_k=S_(k−1)+v_k. Direct algebra yields the exact recurrence
```
q_(k+1) = q_k − tau_k (z_k−q_k).                 (1)
```
The allowed z values are the lattice (S_(k−1)−y')+b_k Z, subject to |m_k|≤M_k. For now round any desired value to this lattice with error ≤b_k/2, and verify multiplicities below.

Two scale facts:
```
sum tau_k = infinity,    tau_k b_k = R_(k+1)b_(k+1)−b_k → 0.    (2)
```
The first follows because the products of (1+tau_k) equal r_N/r_(n+1)→∞, whereas sum tau finite would bound them by exp(sum tau). The second is exact from a_k=R_(k+1)a_(k+1).

Choose positive gamma_k→0 with gamma_k≥b_k, gamma_k≤1 eventually, and sum tau_k gamma_k=infinity. For example partition sufficiently late levels into consecutive finite groups each with tau-sum at least 1, use gamma^0=1/j on the jth group, then gamma=max(gamma^0,b_k). Given q_k, choose the desired z* as follows (sign(0)=0):
```
z*_k = q_k + sign(q_k) min(gamma_k, |q_k|/tau_k)   if tau_k>0,
z*_k = q_k                                        if tau_k=0.
```
Round z* to the allowed lattice (initially disregarding multiplicity), obtaining z=z*+e, |e|≤b_k/2. Formula (1) gives
```
|q_(k+1)| ≤ max(|q_k|−tau_k gamma_k,0)+tau_k b_k/2.
```
In the nonsaturation case |q_k|≥tau_k gamma_k this is at most |q_k|−tau_k gamma_k/2. In the saturation case the new absolute residual is ≤tau_k b_k/2→0. In particular q_k is uniformly bounded, and q_k→0: for any positive delta, after the rounding bound is <delta, once |q|≤delta it stays there; if |q|>delta forever, either a saturation step makes it <delta or the nonsaturation decreases have divergent sum by (2), impossible. Also |z_k|≤|q_k|+gamma_k+b_k/2→0. Thus S_k→y', and the definition of q_(k+1) gives
```
x'−H_k = r_(k+1)(q_(k+1)−z_k) → 0.
```

### Multiplicity and intermediate-prefix checks

Choose N so large that gamma_k≤1, b_k≤1, tau_k b_k≤1 for k≥N, r_N<1/8, and r_N(|y'|+3)<1/8. The initial q_N=x'/r_N−y' has |q_N|<1/(4r_N)−3. The recurrence implies |q_k|≤Q=max(|q_N|,1/2) for all k≥N. In particular 2(Q+3/2)<1/r_N (if Q=1/2 use r_N<1/8). Since |z_k|≤Q+3/2, for k>N we have
```
|v_k|=|z_k−z_(k−1)|≤2(Q+3/2)<1/r_N≤1/r_k≤M_k b_k.
```
At k=N, z_N differs from q_N by at most gamma_N+b_N/2≤3/2, so |v_N|=|y'+z_N|≤|x'|/r_N+3/2<1/r_N≤M_Nb_N. Thus every rounded lattice value is in the actual multiplicity range; inductively the construction is legal. Selecting only the appropriate sign among adjacent pairs realizes each integer m_k and never overshoots that block's endpoint coordinatewise. Since v_k=z_k−z_(k−1)→0 and r_k→0, every intermediate selected prefix has vanishing displacement from its preceding block endpoint. The original-order selected series therefore converges to (x',y') on the tail, and with the finite selection to (x,y). QED.

## Quantitatively extreme distinction between A and A_abs

In this same monotone-slope parallel model take a_k=2^(−k), b_k=1/k, M_k=2^k. The criterion holds (2/k→0; r_k=k2^(−k) is nonincreasing). Therefore A=R². In contrast, the horizontal projection E of A_abs has Hausdorff dimension zero and is meagre, and A_abs=E×R has Hausdorff dimension exactly one.

For an absolutely convergent selector, let m_k be net multiplicity. Then sum |m_k|/k≤sum of absolute vertical terms<infinity. Consequently sum_(k≤n)|m_k|=o(n): split the weighted series at fixed N and bound the later unweighted terms by n times the weighted tail. For fixed bound C on total absolute vertical mass, its horizontal tail beyond n is at most C r_(n+1)=C(n+1)2^(−n−1), since r_k decreases. If sum_(k≤n)|m_k|≤eta n, the number of possible integer vectors (m_1,...,m_n) is at most
```
2^floor(eta n) * binom(n+floor(eta n), floor(eta n)).
```
This follows by counting nonnegative magnitude vectors of total ≤floor(eta n) by stars-and-bars and signing at most floor(eta n) nonzero entries. Its exponential rate in natural logarithms tends to zero as eta↓0, by the binomial entropy bound. For each s>0 choose eta so the rate <s log 2, and stratify selectors by integer C and the onset N of the prefix bound. The corresponding horizontal projection classes have covers for every n≥N by that many intervals of diameter at most C(n+1)2^(−n), whose total s-power tends to zero. Countable union gives dim_H E=0. Choosing eta with rate <log 2, the intersection over n≥N of these finite closed interval covers is closed of measure zero, hence nowhere dense. So E is meagre as well. E is dense because finite dyadic choices are possible.

To see A_abs=E×R, take any absolutely convergent selection representing (x,y0) with x∈E. Its total selected vertical absolute mass is bounded, so the number of terms used at level k is at most Ck for some C. In sufficiently late disjoint adjacent level pairs (k,k+1), k odd, at least two unused copies of each sign remain because M_k=2^k. A packet of one negative coarse term and two positive fine terms has horizontal sum zero and vertical sum
```
d_k=2/(k+1)−1/k=(k−1)/(k(k+1))>0,  k≥3.
```
The opposite packet gives −d_k. The d_k on odd k tend to zero and sum to infinity. A greedy nonovershooting choice of unused packets of the appropriate sign realizes y−y0. The total vertical absolute cost of each packet is 1/k+2/(k+1)≤5d_k for k≥3; horizontal absolute cost is bounded by the vertical cost since r_k≤1. Thus the additional subseries is absolutely convergent and disjoint from the initial selection. This proves E×R exactly. Its Hausdorff dimension is 1: the vertical axis is contained, and interval covers of E with arbitrarily small s-dimensional cost induce (s+1)-dimensional covers of E×[-L,L] with bounded cost proportional to L, then take L→infinity and s↓0.

The original GM paper already shows that full A need not imply full A_abs (Example 3.8, using a different packet model); no separate original count is claimed here. The present conclusion strengthens the contrast quantitatively in this pure parallel model.

## Source and formalization scope

P4.5 asks whether a proper A for a conditionally convergent planar series with SR=R² must be null or first category, [original author PDF p.9](https://im0.p.lodz.pl/~sglab/szymon/GMarch2017.pdf), also arXiv:1705.06472, JMAA 459 (2018), 476–489. Exact wording read directly; screenshot retrieval failed. The nested-radix model is a generalization of the homogeneous levels of BGM 2018 Example 3.13, not a claim that the model covers all conditional planar series. Search for the precise P4.5 and related later literature did not locate a definitive answer in this scope; priority on this new partial theorem is not independently cleared. The eight finite rational identities and inequalities in [MonotoneRadix71.lean](../sims/MonotoneRadix71.lean), exact blob `167bf4e04c6fe5b6c15328cff2f61d07643bbced`, were checked by Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. In particular the normalized recurrence, both signs of rounded descent, saturated error, scale identity, Abel step and budget propagation are kernel checked. The real rounding/lattice, sequence-limit, category, Hausdorff covering and Lévy–Steinitz arguments are the analytic proof, not fully Lean formalized.
