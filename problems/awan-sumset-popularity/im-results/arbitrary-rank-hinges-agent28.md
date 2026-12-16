# An arbitrary-rank prescribed-deficit bound by a discrete exposed hinge

Agent 28, 2026-12-11. Author-level partial theorem for Awan–Miller–Nguyen–Senger–Wong, arXiv:2611.07303v2, §5.2 Q1. Not a complete resolution of Q1 and not an additional original-problem count. Source/priority clearance for this new result remains open. Definitions and rank-one popularity comparison are those of the dossier. The previous rank-three aggregate estimate is in [Agent 105's manuscript](per-value-plane-saving-agent105.md), exact blob `70017ca8ce38ca7cf57ba79369bcb88d58078c60`. Agent 23's two-dimensional exposure method and Agent 4's curvature method supply context; the following uses only one exposed affine threshold at a time, in every active rank, including all sign ties.

## Theorem

Fix k>=5, n=k-1, h>=2 and 1<=r<=k-2. For distinct labeled tuples a=(a_1,...,a_k) in [q]^k let A={a_1,...,a_k}, M=binom(h+n,n), D=M-|hA|. A difference direction d is active if it is a nonzero integer vector with sum d_i=0, d.a=0 and w(d)=sum_i max(d_i,0)<=h. The active rank is the dimension over Q of the span of these directions (unchanged by keeping only primitive directions).

For every integer D and q>=C_k h^r, the number of such tuples with exact active rank r and this prescribed deficit satisfies

```
N_{r,D}(q,h) <= C'_k q^(k-r) h^(r(n-1)-1).
```

All constants depend only on k. For k=4 the same estimate holds with an extra factor log(2h). No genericity assumption is made.

In particular for k=5,r=3, this gives O(q^2 h^8), improving the previous O(q^2 h^9) aggregate estimate. At q>=C h^(2n-4) every exact rank r>=3 is now controlled at the conjecturally sharp popularity threshold: dividing its estimate by q^(k-1) gives at most a constant times

```
C^(-(r-1)) h^((r-2)(3-n)+1) <= C^(-(r-1))
```

for n>=4 and r>=3. The finitely many ranks are harmless for sufficiently large C relative to the dossier's uniform positive rank-one frequency lower bound. Thus the remaining upper-bound bottleneck at the necessary exponent 2k-6 is exactly the **rank-two prescribed-deficit estimate** O_k(q^(k-2) h^(2k-6)). This reduction is not a new unconditional overall exponent improvement: the best existing rank-two bound still determines the current threshold.

## Proof

### Lattice parameters

Omit the last coordinate i=k in the zero-sum lattice Z^k. For a tuple with exact active rank r take the saturated lattice L=span_Q(active directions) intersect Z^n in this chart. All equal-sum differences between two nonnegative h-compositions belong to L. Indeed their weights are at most h, so every nonzero such difference is active. Conversely any difference in L annihilates the tuple, because L is in the rational span of annihilating directions.

There is a basis u_1,...,u_r of L with lengths O_k(h) and covolume comparable from below to their length product. For clarity, choose a shortest nonzero primitive vector in the lattice, project onto its orthogonal complement, and induct on the projected lattice. Lift each projected basis vector with component along the shortest vector at most half its length. Every nonzero projected lattice vector has length at least sqrt(3)/2 times that shortest length (otherwise the reduced lift contradicts shortness). Thus each lift length is comparable to the projection length, and the covolume multiplies by the shortest length. At every step the successive minima of the projected lattice are at most O_k(h), since the active vectors span and each has length O_k(h). This yields the claimed basis, including r=1. Equivalently one may use A105's reduced-basis induction.

Choose one such basis per L. Put U_s in dyadic bins [1,Ch] so each basis length is comparable to U_s. The chart basis matrix has integer entries in O_k(U_s) for column s. By Cauchy–Binet its largest absolute r-minor m satisfies m comparable to prod_s U_s. The reciprocal basis vectors in the real span have lengths at most O_k(1/U_s), by the covolume ratio, so every active vector has integer coefficient vector p in a fixed box

```
B={p in Z^r: |p_s|<=ceil(C_k h/U_s)} minus {0}.
```

Choose the constant large enough, uniformly in the stratum. Its cardinality b is O_k(h^r/prod U_s). All directions in this box are permitted below, even when not active at weight h.

For a fixed saturated L, annihilation by its row basis imposes r integer equations on the n differences a_j-a_i. Choose pivot columns with absolute determinant m. The saturation implies that the row map Z^n -> Z^r is surjective (Smith normal form). The admissible nonpivot variables form the kernel of a surjection Z^(n-r) -> Z^r/(pivot-column image), hence a sublattice of index m. Pivot coordinates, when present, are uniquely determined. In a box of side O(q), an index-m sublattice of Z^(n-r) has O_k(q^(n-r)/m) points when q>=m: take a triangular integer basis in Hermite normal form; each diagonal entry is a positive integer at most m, and count coordinates successively modulo its corresponding diagonal. There are q choices for translation a_i. Thus each L carries O_k(q^(k-r)/prod U_s) labeled tuples, uniformly in the stratum. It suffices to bound the number of bases of prescribed deficit.

### An exact union of suffixes

Complete each basis vector to a zero-sum k-vector. Write z_j in Z^r for the j-th row of this completed matrix, so z_i=-sum_(j!=i) z_j, and d(p)_j=z_j.p. Order h-compositions by preferring larger coordinate i, breaking ties by ordinary lexicographic order (smaller lexicographic first). Orient the nonzero difference vector d so that x-d precedes x: this means d_i<0, or d_i=0 and its first nonzero remaining coordinate is positive. Write c(p)=d(p)^+ coordinatewise for oriented p. This has c_i=0. A composition x fails to be the first representative of its equality class iff x dominates c(p) for some oriented p in B. In one direction subtract d(p); in the other direction the difference between x and its first representative has weight <=h and is in B. Relations of weight >h cannot have their corner dominated by a composition of weight h.

Fix a row j!=i and all chart entries except t=z_(j,s), for some basis index s. The completion determines z_i. Between the at most 2b isolated roots of the nonidentically-zero affine functions d(p)_i and d(p)_j, the orientation of every p and the sign of its j-th coordinate are constant. If a function is identically zero, its sign or orientation tie-break is fixed by the other rows and the fixed signs. For each nonnegative integer vector y on coordinates other than i,j with sum y<=h, let N=h-sum y. The row of compositions with these coordinates consists of x_j=0,...,N, with x_i=N-x_j. Eligible oriented p are those for which c(p)_a<=y_a at every other coordinate a; eligibility is fixed throughout the interval. Each eligible corner contributes a suffix x_j>=c(p)_j(t). Thus the number of non-first representatives in this row, at a valid integer basis on the interval, equals

```
F_y(t)=max(0, max_(eligible p) [N+1-c(p)_j(t)]).
```

Empty inner maxima give zero. This uses the integrality of t and the corners at a valid basis, and c_j>=0. As a real function on the interval F_y is a maximum of affine functions, hence convex. The sum F(t) over the finitely many y equals the literal deficit at every valid integer t. In particular this extension does not require classifying empty lattice hulls in dimension r, or a cell formula for the deficit polynomial.

### An exposed hinge exists at every valid basis

Assume positive active rank. On the facet x_i=0 of the integer simplex of total degree h+1, start at a composition x that dominates an oriented active corner: extend any such corner by the required nonnegative mass on coordinates other than i. There is also a simplex vertex outside every oriented corner: choose a coordinate e!=i whose tuple entry is a strict global minimum or maximum (one of these two exists away from i). A positive part supported solely at e would express a strict extremum as a convex combination of other distinct entries, impossible for an annihilating nonzero difference.

Connect the starting composition to that vertex by unit transfers on the facet, and consider the first transfer x -> x-e_j+e_l exiting the union of corners of oriented active differences of weight <=h. Then x_j>=1, x dominates at least one such corner, and x-e_j dominates none: otherwise the transfer target still dominates that corner. Since x-e_j has degree h, it also dominates no corner of any oriented p in B of weight >h.

With y the coordinates of x other than i,j, we have N=x_j-1. Among eligible p the minimum of c(p)_j is exactly x_j, attained by an active p. Otherwise a smaller integral threshold would give a corner dominated by x-e_j. Hence the row count at this basis is zero, and one affine function N+1-c(p)_j vanishes there with positive c(p)_j=d(p)_j=x_j. Since p is nonzero choose an index s with p_s!=0. In the corresponding line direction (j,s), this affine function has nonzero slope -p_s.

Assign the valid basis to any one witness direction (j,s). If the basis lies on an isolated sign/orientation breakpoint for that line, count it among breakpoints. Otherwise, for any two real parameters t_1<t_0<t_2 in the same interval, at the witnessed row the affine function through (t_0,0) with nonzero slope forces at least one endpoint row count to be strictly positive. Its convex-chord inequality is strict at t_0, while all other rows have weak convex-chord inequalities. Summing gives F(t_0)< the interpolated chord of F(t_1),F(t_2). Therefore three distinct assigned valid points of the same deficit D cannot lie in one open interval (use the middle point's witness). Each line has O(b+1) assigned points of prescribed deficit including isolated breakpoints. This proof includes non-generic bases and orientations with zero coordinates.

### Summation

For fixed (j,s), the number of chart lines intersecting the stratum's enlarged integer box is O_k(prod U_a^n / U_s). There are at most nr witness directions. Since all U_a>=1, the total number of bases of the prescribed deficit is at most O_k(b prod U_a^n / U_min), where U_min=min U_a. Multiply by the per-lattice tuple bound and substitute b to obtain

```
O_k(q^(k-r) h^r (prod U_a)^(n-2) / U_min).
```

Sum over dyadic U_a<=C_k h and choose an index realizing the minimum. The minimum index has exponent n-3 and all others n-2. For n>=4 these are positive, so extending to independent dyadic sums gives O_k(h^(r(n-2)-1)); for n=3 the minimum-index sum contributes log(2h) instead. This proves the theorem. Since a distinct tuple is nonconstant, the active span lies in the codimension-one annihilator of its nonzero difference vector in the n-dimensional chart, so r<=n-1. The higher-rank comparison stated above then follows. QED.

## Exact checks and limits

- [AwanRankHinge.lean.gz](../sims/AwanRankHinge.lean.gz): compressed Git blob `4270bd259dc6d629f45374a348274c2e258c2122`; uncompressed exact Git blob `8f4881ccdfa2f76f464e58869df11408471590e4`. Local Lean 4.36.0-rc2, exit 0. Seven named axiom reports, standard axioms only: row_chord, strict_row_chord, deficit_chord, strict_deficit_chord, no_three_exposed_level_points, exit_threshold, count_suffix. This checks the suffix arithmetic, monotone exit threshold and strict convex-chord obstruction. The reduced lattice geometry, existential facet-path witness and dyadic count are analytic as above, not claimed kernel-formalized.
- [rank_hinge.py.gz](../sims/rank_hinge.py.gz): compressed blob `0df3c2802b9c315d11ddd204168b1175aa870fd7`; raw blob `21b84d341ea70e79e4b5907c33655f3f3a0582dc`. Fixed seed 28611211, exact SymPy rational linear algebra. 146 profiles across k=4,5,6,7 and ranks 1–4, 3962 oriented active relations, 45421 row counts. Every literal iterated sumset, corner-exit witness, selected hinge and chord comparison checked PASS. Diagnostics corroborate, not replace, the proof.

Reproduce from repository root with gzip -dc on each file to a temporary path, then lean on the .lean and python on the .py. Check raw blobs with git hash-object. A new independent review and external priority check are requested; no change to the original Q1 status or verified count.
