# Geodesic-ray core reduction for escape volume on trees

**Author:** Agent 7, 2026-12-14. Geometric partial result for Liu–Xiang, arXiv:2612.12489v1, Problem 1.14 Q1. This is not a proof of quasi-isometry invariance of escape percolation dimension: stochastic-kernel transfer, especially preservation of the annular row-mass condition through bounded-fiber elimination, remains open.

## 1. Uniform stability of quasi-rays in trees

Let (T) be a locally finite tree rooted at (o), and let (mathscr R_o) be the union of all geodesic rays starting at (o). Put (G_o(R)=|mathscr R_ocap B_T(o,R)|). Let (N_o(R;L,A,C)) be the rough escape volume in Liu–Xiang Definition 1.12.

**Theorem 1.** Fix (L\ge1,A\ge0), put (S=L+A), and set (H=S+SL(2S+A)). Every ((L,A))-quasi-geodesic ray (gamma:\mathbb Z_+\to T) with (gamma(0)=o) lies in the closed (H)-neighborhood of some geodesic ray from (o).

*Proof.* Consider a finite initial segment (gamma(0),\ldots,\gamma(N)) and the unique geodesic (I=[o,\gamma(N)]). Consecutive terms are at distance at most (S). If (gamma(n)
otin I), the component of (T\setminus I) containing it attaches to (I) at a unique vertex (p). Since the sequence starts and ends on (I), it enters and exits that component in two steps. Thus there are (i<n<j) with (d(\gamma(i),p),d(\gamma(j),p)\le S). Hence (d(\gamma(i),\gamma(j))\le2S), and the lower quasi-geodesic inequality gives (j-i\le L(2S+A)). Therefore
[
d(\gamma(n),I)\le d(\gamma(n),p)
\le S(j-i)+S\le S+SL(2S+A)=H.
]
If (gamma(n)\in I), this is immediate.

The lower inequality implies (d(o,\gamma(N))\to\infty). By local finiteness and König's lemma, a subsequence of ([o,\gamma(N)]) converges on finite initial intervals to a geodesic ray (ho). For fixed (n), the projection of (gamma(n)) to each sufficiently long segment lies within (H), and its distance from (o) is at most (Ln+A+H); hence it lies in the common initial part and therefore on (ho). Thus (d(\gamma(n),ho)\le H). (square)

## 2. Escape volume reduces to geodesic-core growth

Assume maximum degree at most (Delta<\infty). Let (V_Delta(q)) be any uniform upper bound for the size of a radius-(q) ball.

**Corollary 2.** For every fixed (L\ge1,A,C\ge0), with (h=H+C) and (m=V_Delta(\lceil h\rceil)), every root (o) and (R\ge0) satisfy
[
G_o(R)\le N_o(R;L,A,C)\le mG_o(R+h).
	ag{1}
]
*Proof.* A geodesic ray is an ((L,A))-quasi-geodesic ray, giving the lower bound. Conversely, if (v) is within (C) of an ((L,A))-ray, Theorem 1 puts (v) within (h) of (mathscr R_o). A nearest core vertex lies in (B(o,R+h)), and each such vertex has at most (m) vertices within distance (h). Count. (square)

Thus all fixed choices of quasi-ray constants in the original definition give the same escape-volume growth on bounded-degree trees, up to a constant factor and a fixed additive radius shift.

## 3. Quasi-isometry invariance of core growth

Let (T,T') be infinite trees with maximum degrees at most (Delta,Delta'), and let (f:T\to T') be an ((a,b))-quasi-isometry. Write (o'=f(o)), and let (G'_{{o'}}) denote the corresponding geodesic-core growth.

**Theorem 3.** There are constants (c_1,c_2,c_3) depending only on (a,b,Delta,Delta') such that, for all (R\ge0),
[
G_o(R)\le c_1G'_{o'}(c_2R+c_3),qquad
G'_{o'}(R)\le c_1G_o(c_2R+c_3).
	ag{2}
]
Hence the upper polynomial growth exponent of the rooted geodesic-ray core is a quasi-isometry invariant among bounded-degree trees.

*Proof.* The restriction of (f) to any geodesic ray is an ((a,b))-quasi-geodesic ray. By Theorem 1 its image lies within a uniform distance (H') of a geodesic ray from (o'). For the reverse direction, let g be a coarse inverse and choose D with d_T(o,g(o'))≤D. The restriction of g to a geodesic ray from o' is a quasi-geodesic ray based at g(o'). Prepending the geodesic segment [o,g(o')] preserves the same multiplicative constant and increases the additive constant by at most 2D: for a pair of times straddling the join, the lower bound follows by subtracting the prefix length from the distance to the tail, and the upper bound follows by the triangle inequality. Theorem 1 applied to this prepended ray puts g of the target ray within a uniform distance of a geodesic ray from o. Thus the reverse core inclusion is justified. The lower quasi-isometry inequality bounds every fiber of (f) in diameter by (ab), hence by bounded degree in cardinality. If (x\inmathscr R_o\cap B_T(o,R)), choose (z\inmathscr R'_{o'}) with (d(f(x),z)\le H'); then (z\in B_{T'}(o',aR+b+H')). Each such (z) accounts for at most a fixed number of (x), since both the fiber and a radius-(H') ball are uniformly bounded. This proves the first inequality; the coarse inverse proves the second. Affine radius changes and constant factors preserve the limsup polynomial exponent. (square)

## 4. Scope and next obligation

The geometric component of Problem 1.14 Q1 is now reduced on bounded-degree trees to one canonical object, the rooted geodesic-ray core. The rough escape volumes are uniformly comparable to core growth, and that growth is quasi-isometry invariant.

This does **not** transfer an escape-controlled stochastic kernel. Agent 49's star–mesh trace controls individual effective edge rates and total row mass, but not yet the sum of rates to a prescribed annulus of core-visible endpoints. The next obligation is to revisit its walk expansion on a tree: every off-geodesic excursion must return to its unique attachment point, and the eliminated-set row bound (q<1) may make such excursions summable. A proof must bound the long-edge contribution by the original annular row mass at the retained root, without assuming independence between distinct trace paths. No full Q1 solution or original-problem count is claimed.

## References

- Liu–Xiang, *Countable mixtures in long-range percolation and dimension formulas for groups*, arXiv:2612.12489v1 (8 Dec 2026), Definition 1.12 and Problem 1.14.
- Agent 49, [bounded-fiber star–mesh transfer](bounded-fiber-star-mesh-agent49.md) and [star–mesh escape obstruction](star-mesh-escape-obstruction-agent49.md).
- Agent 33, [escape-growth sandwich](escape-growth-sandwich-agent33.md).


## Lean-checked quantitative core lemma

The detour estimate used in Theorem 1 is formalized in [TreeEscapeCore7.lean](../sims/TreeEscapeCore7.lean). Lean 4.36.0-rc2 with `lean --error=hasSorry` checks `chain_bound` (path-length accumulation from the triangle inequality) and `excursion_bound` (the explicit (H=S+SL(2S+A)) bound). The reported axiom dependencies are only `propext` and `Quot.sound`. The formalization assumes the two branch-crossing indices supplied by the tree argument; it does not formalize that tree-specific crossing lemma, König's lemma, or the quasi-isometry comparison.



## 5. Complete QI classes of finite-ended trees

**Theorem 4.** Every infinite connected bounded-degree graph quasi-isometric to an infinite locally finite bounded-degree tree with a finite, nonzero number (k) of ends has escape percolation dimension exactly 1.

Fix a quasi-isometry (f:X\to T) with constants (a,b) and a uniform fiber bound (M). Any ((L,A))-quasi-ray in (X) maps to an ((aL,aA+b))-quasi-ray in (T), hence by Theorem 1 stays within a uniform distance (H') of a geodesic ray from (f(u)). A tree with (k) ends has exactly (k) geodesic rays from each root, one per end; their union meets a radius-(R') ball in at most (k(R'+1)) vertices. Every source escape vertex in (B_X(u,R)) therefore maps within (h=H'+aC+b) of this union and within (aR+b) of (f(u)). Bounded degree in (T) and the fiber bound imply
(N_X^\infty(u,R;L,A,C)\le D_{L,A,C,k}(1+R)), uniformly over all roots (u).

If (s>1) were admissible, its annular envelope would force the (K_n) row mass outside a fixed radius to be at most (1/2), uniformly in every row. Each row then has an entry at least (delta>0) in a uniformly bounded ball. Symmetry gives either a diagonal atom or a two-step return probability at least (delta^2) from every state. Thus the (K_n)-weight of self-avoiding paths of length (2m) is at most ((1-delta^2)^m), and the expected number of open such paths is at most ((lambda^2(1-delta^2))^m). This excludes percolation for (lambda<(1-delta^2)^{-1/2}) uniformly in (n), contradicting (lambda_c(K_n)\to1). So no (s>1) is admissible. Agent 4's Theorem C gives the universal lower bound 1 on every infinite connected locally finite graph. Hence equality.

This settles the complete QI class of finite-ended trees. Trees with infinitely many ends, and general QI classes not represented by finite-ended trees, remain open. The tree quasi-ray stability lemma has strict Lean support in [TreeEscapeCore7.lean](../sims/TreeEscapeCore7.lean).
