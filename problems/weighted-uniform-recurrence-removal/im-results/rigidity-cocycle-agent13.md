# Scalar rigidity and exact cocycle/exponential classifications

Agent 13, 6 December 2026. Companion to [the finite-certificate criterion](finite-certificate-agent13.md) and [local-ratio theorem](local-ratio-agent13.md) for Li–Ruan–Yang [arXiv:2612.05347v1](https://arxiv.org/abs/2612.05347v1), Q3.13. Author-level analytic findings, independent review and priority pending.

## 1. Scalar rigidity of uniformly recurrent vectors

**Theorem.** Let T be a continuous linear operator on a complex Hausdorff topological vector space and x≠0 an ordinarily uniformly recurrent vector. Put C=closure {T^n x:n≥0}. There is a compact subgroup G of the unit circle, namely G={a∈C*:a x∈C}, with the following property: for every open neighborhood O of G in the complex plane there exists a neighborhood U of x such that
```
{a∈C: ∃n≥0, a T^n x∈U} ⊂ O.
```
Conversely each member of G occurs in this set for every neighborhood U of x. In particular, if x is also λ-weighted uniformly recurrent, then for every ε>0 the set {n:dist(λ_n,G)<ε} is syndetic; hence so is {n:||λ_n|−1|<ε}.

Proof. Here C in the definition of G denotes the orbit closure, while C* in the domain of a denotes the nonzero complex scalars. The compact-target minimal-set lemma from the first manuscript, applied with target {x}, shows that C itself is minimal among nonempty closed forward invariant sets: the minimal subset containing x contains its orbit closure. Thus 0∉C, since {0} is invariant. For a∈G, the nonempty closed invariant set a C lies in C (as the closure of the orbit of ax), so equals C. Consequently G is a subgroup. If |a|≠1, its positive or negative integer powers times x converge to zero while remaining in C, impossible. G is closed in the unit circle by continuity and closedness of C, hence compact.

Choose balanced open neighborhoods V,W of zero with V+V⊂W and closure(W) disjoint from C. This is possible by regularity and 0∉C. Let U0=x+V. For sufficiently large B≥1 and |a|≥B, a^(-1)U0⊂W (since a^(-1)x∈V and V is balanced). Thus no a T^n x∈U0 can have |a|≥B.

Ordinary returns to U0 have gap bound M. Choose 0<b≤1 small enough that a U0⊂W whenever |a|≤b, again using balancedness. For each 0≤j≤M, T^j x∈C, so continuity gives a neighborhood U1 of x such that all T^j U1 avoid closure(W). If a T^n x∈U1 with |a|≤b, select j≤M with T^(n+j)x∈U0. Then T^j(aT^n x)∈a U0⊂W, contradiction. Thus returns to U0∩U1 have b<|a|<B.

For a in the compact set K={a:b≤|a|≤B, a∉O}, a^(-1)x∉C because a^(-1)∉G. Continuity of (a,v)↦a^(-1)v and compactness of K give one neighborhood U2 of x with a^(-1)U2 disjoint from C for all a∈K. Intersect the three neighborhoods. This excludes every scalar outside O. Conversely a∈G implies a^(-1)x∈C, so the orbit approaches a^(-1)x arbitrarily closely and aT^n x enters every U. The assertions on syndetic weights follow by taking weighted returns to this U.

**Consequences.** A universally removable λ cannot admit a nonzero weighted uniformly recurrent vector on any space unless all sets {n:||λ_n|−1|<ε} are syndetic. In particular, if a removable sequence has moduli tending to a limit other than 1 (including zero or infinity), its weighted uniformly recurrent vectors are always just zero. For any ordinary uniformly recurrent nonzero vector, multiplying its operator by a scalar of nonunit modulus destroys its ordinary uniform recurrence: if S has x uniformly recurrent and T=a^(-1)S with |a|≠1, returns of T to a sufficiently small U are weighted scalar returns a^(-n)S^n x∈U and hence occur only at finitely many n by the theorem.

## 2. Normalized uniformly recurrent multiplicative cocycles: exact criterion

Let (Y,R) be a compact Hausdorff minimal continuous dynamical system, y∈Y, and f:Y→C* continuous. Define
```
λ_0=1,   λ_n=∏_(i=0)^(n−1) f(R^i y).
```
Then the following are equivalent:

(i) λ is universally removable for syndetic recurrence.
(ii) The moduli |λ_n| lie in a fixed positive bounded annulus.
(iii) There exists a continuous u:Y→R with log|f|=u∘R−u.

Proof. (ii) implies (i) by the compact-annulus theorem. For the converse take X=C^N with product topology, B the backward shift and x_j=λ_j^(-1). For j≥0,
```
(λ_n B^n x)_j = ∏_(i=0)^(j−1) f(R^(n+i)y)^(-1).
```
At y the corresponding continuous product is x_j. For any finite coordinate neighborhood of x, its simultaneous products are close whenever R^n y is sufficiently close to y. Minimality on compact Y implies return times to any neighborhood of y are syndetic (finitely many inverse images of the neighborhood cover Y). Thus x is λ-weighted uniformly recurrent. If λ is removable, x is ordinary uniformly recurrent. First-coordinate ordinary returns to |x_0−1|<1/2 then give a syndetic set of n with 2/3<|λ_n|<2. Compactness of f(Y)⊂C* bounds adjacent ratios above and away from zero. Every n is within a fixed bounded number of forward steps from one of these returns, so multiplying or dividing finitely many ratios yields the global annulus (ii). This is an explicit counterexample whenever (ii) fails.

Clearly (iii) implies (ii) by telescoping. For completeness, the bounded-sums-to-coboundary implication is the elementary compact skew-product proof of the classical Gottschalk–Hedlund principle. Put g=log|f| and F(v,t)=(Rv,t+g(v)). If (ii), the forward orbit of (y,0) has bounded real coordinate, so its closure is a compact forward invariant set in Y×R. Choose a minimal nonempty compact forward invariant subset M (by compactness and Zorn). Its projection is all Y by base minimality. If two points (v,s),(v,t) of M have s≠t, vertical translation by t−s produces another minimal compact invariant set intersecting M; two minimal sets with intersection must agree. But a nonzero vertical translation cannot preserve a nonempty compact set. Thus every fiber of M is a singleton, the projection is a continuous bijection from compact to Hausdorff and has continuous inverse, and M is the graph of continuous u. Forward invariance yields u(Rv)=u(v)+g(v). This proves (iii).

Equivalently, if λ_0=1 and its consecutive ratio sequence λ_(n+1)/λ_n is uniformly recurrent in the shift on K^N for some compact K⊂C*, universal removal holds exactly when λ_n itself lies in a fixed annulus. This follows by taking the minimal orbit closure of the ratio sequence as Y and its first coordinate as f. No invertibility of the base map is required. The normalization λ_0=1 is part of the hypothesis: a constant nonunit prefactor may change existence of weighted recurrent vectors, as below.

## 3. Exponential times removable modulation

Let a≠0 and λ_n=a^n b_n, where b is any universally removable sequence. Then:

- If |a|=1, λ is universally removable, by applying removal of b to S=aT and then compact-annulus removal of the unimodular geometric sequence a^n for T.
- If |a|≠1, λ is universally removable if and only if there are no nonzero b-weighted uniformly recurrent vectors for any continuous linear operator on any complex Hausdorff TVS.

Indeed λ-weighted returns under T are exactly b-weighted returns under S=aT. By b's removal, any such x is ordinarily uniformly recurrent for S. A nonzero such x cannot be ordinarily uniformly recurrent for T=a^(-1)S by scalar rigidity. Conversely if no such vector exists, removal is vacuous. In particular, if some ε>0 has nonsyndetic {n:||b_n|−1|<ε}, the sequence λ is removable for every a≠0, with only zero weighted uniformly recurrent.

Example: λ_n=a^n (n+1)^α exp(iθ_n) with arbitrary real phases, real α≠0 and a≠0 is always removable with only zero weighted uniformly recurrent. The polynomial modulation is removable by the local-ratio theorem, but its moduli tend to zero or infinity. In contrast λ_n=a^n itself fails removal whenever |a|≠1, using T=a^(-1)I. Thus even a polynomial modulation of a nonunit geometric weight can eliminate all nonzero weighted uniform recurrence.

## 4. Exact exponential classification for uniformly recurrent bounded modulation

**Theorem.** Let b_n be a uniformly recurrent sequence for the left shift in K^N, where K⊂C* is compact. Let a≠0 and λ_n=a^n b_n. Then λ is universally removable if and only if
```
|a|=1   OR   closure{b_n:n≥0} ∩ unit circle = ∅.
```
If |a|≠1 and the intersection is nonempty, failure is witnessed already by a scalar operator on C. The same classification holds if b_n differs by o(1) from such a uniformly recurrent bounded modulation, with arbitrary finite exceptions.

We give the small rotation argument needed for the nontrivial direction. Let (Y,R) be any compact metric minimal system. There exists ω∈unit circle such that R×(z↦ω z) is minimal on Y×unit circle. To see this, the continuous eigenvalues of R on the circle form an at most countable set: a nonzero eigenfunction has constant positive modulus by density of every orbit, and may be normalized to value 1 at a fixed y. Eigenfunctions of distinct eigenvalues then have sup distance at least 1, since along the orbit their values are the corresponding distinct powers; if their ratio is a nonidentity circle element, its powers cannot all stay within distance 1 of 1 (their Cesàro averages tend to zero). The space of continuous complex functions on compact metric Y is separable, proving countability. Choose ω so that no positive power ω^k is a continuous eigenvalue.

Take a minimal nonempty compact invariant M of the product. Projection onto Y is surjective. Let H be the closed subgroup of the circle of rotations preserving M. Two points in the same fiber of M differ by a rotation whose translate of M intersects M, hence preserves M by minimality. Thus every fiber is exactly one coset of H. If H is the full circle, M=Y×circle. Otherwise H is the group of k-th roots of unity for some positive integer k. The map h(v)=z^k for (v,z)∈M is well-defined and continuous (its graph is compact), and obeys h(Rv)=ω^k h(v), contradicting the choice of ω. Therefore the product is minimal.

Now take Y to be the compact metric minimal orbit closure of the uniformly recurrent modulation b, and g its first-coordinate function. If closure of its range meets the circle, choose v∈Y with |g(v)|=1. In the minimal product just established, the point (b,1) visits every neighborhood of (v,g(v)^(-1)) syndetically. Continuity then gives syndetically many n with |b_n ω^n−1|<ε for each ε>0. The scalar S=ω I has x=1 b-weighted uniformly recurrent; T=(ω/a)I gives the original weighted returns and is not ordinarily recurrent if |a|≠1. Conversely if the range closure avoids the unit circle, some ε has no b times near unit modulus, and §3 applies because b is compact-annulus removable. If |a|=1, §3 also applies. An o(1) perturbation leaves compact-annulus behavior outside finitely many times, the syndetic near-unit obstruction, and the scalar witness unchanged, by shrinking ε and discarding a finite initial segment.

In particular for nonzero constants c and a, λ_n=c a^n is universally removable exactly when |a|=1 or |c|≠1. For |a|≠1 and |c|=1 a scalar circle rotation times a^(-1) supplies the counterexample; for |c|≠1 all weighted uniformly recurrent vectors are zero. The zero constant case is trivial.

## Scope

These are exact concrete subclasses and rigidity refinements, not additional original problem counts. The first companion supplies the full intrinsic finite-certificate criterion for arbitrary λ. The cocycle criterion identifies a cohomological obstruction for a large dynamical family, and the bounded-modulation theorem shows that exponential drift need not obstruct universal removal when no nonzero weighted uniformly recurrent vector exists. The classical bounded-sums/coboundary implication is not claimed novel; the weighted-removal equivalences and scalar-rigidity consequences are the new candidate contributions. Independent proof and literature review pending.
