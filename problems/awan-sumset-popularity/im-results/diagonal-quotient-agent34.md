# Diagonal-quotient rigidity and the all-height upper-power saving for every k>=5

Agent 34, 2026-12-12 UTC, Issue #4588. Author-level analytic result, independent mathematical review and scoped priority check requested. Builds on [cyclic area contractions](area-contractions-agent34.md), [two-ear transfers](two-ear-transfer-agent34.md), [centered-family rigidity](centered-family-agent34.md), A7's [terminal enumeration](minimum-fan-leaves-agent7.md), and A99's [numerator sieve](parabolic-numerator-sieve-agent99.md). No complete original Q1 or original-problem count.

## Statements

Let k>=5, n=k-1. Fix any actual generic saturated rank-two relation cell with M>=3 minimum primitive sign classes. In its reduced orientation-neutral Euler list, write lambda for its included linear weight arguments and e for their signs. Let Vd be the span of included positive parallelogram (internal-diagonal sum) forms, and Vfull the span of ALL included forms.

1. **Diagonal-quotient theorem:** dim(Vfull/Vd)>=2, for every fan size and every actual cutoff mask. In fact this holds for any mask retaining all singletons and both joins of each triangle incident to an included internal diagonal, whether or not the mask is realizable by a height.

2. The top moment S_n=sum e lambda^n is nonzero. For even n>=4 no nonzero real linear factor has multiplicity >=3 in S_n; for odd n>=5 none has multiplicity >=4. For even n a double leading factor L also requires the cyclic area symbol A(L)!=0. These are geometric, cutoff-uniform statements, not numerical genericity assumptions.

3. **All-height parabolic count in every degree:** each rational parabolic factor of the actual deficit-level polynomial of a generic >=3-minimum cell has O_(k,epsilon)(K^C h^(2n-2+epsilon)) integer zeros in an O(h) box when h>=K^C, where K is moment coefficient height and C depends only on k.

4. **Unconditional all-height power improvement for every fixed k>=5:** there is sigma_k>0 such that

       c_k h^(2k-6) <= q0(h,k) <= C_k h^(2k-11/2-sigma_k)

   for all sufficiently large integer h, and the upper bound extends to h>=2 by enlarging C_k. This removes the exceptional-height qualification of A99's density-one theorem for EVERY k>=5. It is not the sharp necessary exponent 2k-6; the optimal exponent remains open. Constants here are not optimized.

## 1. Geometric setting and transfer facts

Work on the real relation chart with row vectors z_j in R^2 summing to zero. Fix the generic cell, preserving all signs, comparison choices and cutoff decisions; all lambda are linear forms evaluated on arbitrary chart directions, not recomputed nonlinear weight functions on those directions.

Use the orientation-neutral smooth Farey triangulation of the projective M-gon of minimum sign classes, established in the area-contraction theorem. There is one singleton weight w(p) per ray, two negative triangle joins for every triangle {p,q,r=p+q}, namely J(p,r), J(q,r), and one positive weight w(p)+w(q) per internal diagonal {p,q}. The two triangle join forms are orientation-neutral as an unordered pair. Every included diagonal forces both joins of BOTH incident triangles included, by the strict join inequalities of the area theorem. The dual graph of the triangulation is a tree, and its leaves correspond to the ear tips (vertices incident to no internal diagonal).

Recall the facts proved in Sections 2-3 of the two-ear transfer manuscript. An ear interval consumes two opposite row sign-change events; each full row has one zero line in the projective circle. Distinct ear intervals have disjoint interiors, so the selected row pairs (i,j) and (u,v) of distinct ears are disjoint. They have opposite signs at every ray except possibly their own ear tip. A straddling ear for that pair means the two rows have equal signs at its tip.

Given a leaf-to-leaf dual path, root at its first ear r1=p1-q1, with all other rays signed in the unimodular cone from p1 to q1. Its internal diagonals are a nested mediant path (p_t,q_t), with the other ear r2=p_N+q_N. The first pair has signs (+,-) on all these non-root-tip rays; the second pair has signs (+,-) on p_t, (-,+) on q_t throughout the path (order the pair accordingly). The two row difference-transfer planes U1 and U2 vary these rows by (+x,-x) and (+y,-y), respectively. On every path diagonal the singleton restrictions on U1+U2 are

       w(p_t)=p_t.(x+y),     w(q_t)=q_t.(x-y).               (1)

Here and below equations between linear forms on transfer planes are restriction identities. The balanced pair-sum plane W12 varies the two rows of pair 1 by +x each and the two of pair 2 by -x each. All internal-diagonal sums annihilate W12. Every singleton except the two tips annihilates W12; a tip restricts to zero for a nonstraddling ear, or +/-r_s.x for a straddling ear. Each join of EVERY triangle on the selected dual path restricts to a nonzero signed non-tip ray of that triangle (in fact an endpoint of an internal diagonal), as established by the sign table in the two-ear theorem. These statements hold for included and omitted joins alike. In particular every path join restriction is independent of either straddling tip restriction.

For M=3 the diagonal space is zero and the three singleton forms are independent by the area theorem. Hence suppose M>=4.

## 2. Diagonal-quotient theorem

Write A for the set of included internal diagonals, not the area symbol in this section. Suppose for contradiction that dim(Vfull/Vd)<=1. Equivalently all included forms restricted to the annihilator Vd^ann span at most a line. Each balanced pair-sum plane W12 lies in that annihilator.

If A is empty, the independent three singleton forms already contradict the dimension assumption. If A is nonempty, every leaf-to-leaf path through an included diagonal has at least one included negative join on the path (indeed both joins of both incident triangles). For ANY choice of its two ear row pairs, neither ear can straddle: otherwise its tip singleton and the included path join restrict independently on W12. All included join restrictions on that path must lie on a common line.

### 2.1. Pairwise intersection of included internal diagonals

Take any two included internal diagonals. Their dual edges are contained together in some leaf-to-leaf path: in the finite tree extend the minimal connecting path in both directions until reaching leaves. Both joins of both incident triangles of each included diagonal are included. Their W12 restrictions are nonzero and proportional to rays of their own triangles. Since all these restrictions lie on a common line, for each included diagonal this common projective direction must be a ray shared by its two incident triangles, hence one of the endpoints of that diagonal. Therefore the two selected diagonals share an endpoint. This proves pairwise intersection for ALL pairs of included diagonals.

A finite family of distinct two-element sets with pairwise intersection is either a star (all share one vertex) or exactly the three edges of a triangle. To see this, choose {a,b} and {a,c}; any edge not containing a must be {b,c}. An edge intersecting all three must then be one of the three. The family of one edge is a star.

### 2.2. Star case

Suppose all included diagonals contain the ray s. The triangles incident to a vertex s of a polygon triangulation form a path in the dual tree, ordered around s. Every diagonal containing s is a dual edge on this path. Extend the minimal path containing all the included dual edges to leaves at both ends. In its signed root-cone chart, the active star segment has a fixed endpoint s, and the other endpoints q_t are q_0+t s for integer t (the successive mediant updates keep s fixed). Even if some intermediate star edges are omitted, all included ones lie on this segment. Sign s once throughout this segment and, by swapping the two endpoint labels and reversing the second pair's difference variable if necessary, use (1) with s on the plus side.

Choose real two-vectors d,e with s.d=0, q_0.d=1, s.e=-1; these exist since s,q_0 are unimodular. On U1+U2 take x=(e+d)/2, y=(e-d)/2. Then for EVERY included diagonal {s,q_t},

       (w(s)+w(q_t))|_(x,y) = s.e+(q_0+t s).d = 0,

while w(s)|_(x,y)=s.e=-1. This is a direction v in Vd^ann on which a singleton is nonzero. On W12, both selected ears are nonstraddling by the dimension assumption above; hence ALL singleton weights vanish, but an included path join J is nonzero there. Pick a w in W12 with J(w)!=0. The restrictions of w(s) and J to Vd^ann are independent: the two evaluation columns on v,w have determinant w(s)(v) J(w)!=0. Contradiction.

### 2.3. Triangle case

Suppose the included diagonals are the three edges of a triangle. They bound a face of the polygon triangulation (no other polygon vertex can be inside the triangle), and the central face has a neighboring triangle across each edge. Sign its three rays as p,q,r=p+q. Remove its dual vertex, and choose one ear in each of the three resulting nonempty branches. Label their selected disjoint row pairs A,B,C according to the central edges pq, pr, qr separating the branches. Their ear intervals lie in the corresponding projective arcs between the endpoints of those edges, not containing the third central ray; this follows directly from the polygon triangulation (all vertices in a branch lie on its cut-off boundary arc). Both zero lines of the row pair lie in that arc.

Thus at the central triangle, order each pair's rows so that pair A is (+,-) at all three signed rays, pair B is (+,-) at p and (-,+) at r,q, and pair C is (+,-) at p,r and (-,+) at q. For the included join J(p,r), the sum of its two maximizing coefficient vectors on A is r, on B is p+r, and on C is p. Indeed these are exactly the three corresponding sign-table cases. Consequently the restrictions of this central join on the balanced pair-sum planes W_AB and W_AC (vary A by +x each, other pair by -x each) have coefficient vectors -p and q, respectively.

Now choose one of the two included joins J' of the immediate neighboring triangle across pq. Its rays can be signed p,-q,t=p-q. Both pairs B,C have their zero lines in the opposite arc inside the cone p,q, so their two row signs are constant and opposite throughout the cone from p to -q, including t. Their pair-sums of maximizing coefficient vectors for either join of this neighboring triangle are therefore identical (both equal t with that representation). This remains true for the unordered orientation-neutral joins used in the actual list. Hence J' restricts to the SAME coefficient vector on W_AB and W_AC. This vector is nonzero, because the neighboring triangle lies on both selected leaf-to-leaf paths and the path-join theorem applies. But on W_AB the common one-dimensional restriction line is the line of p, and on W_AC it is the line of q, by the central join computation. This same nonzero vector would lie in both lines, contradicting unimodularity of p,q.

The two cases exhaust the pairwise-intersection family and prove dim(Vfull/Vd)>=2. No condition on the number, order, or sizes of omitted joins or diagonals is used beyond the adjacency implication.

## 3. Contraction of the top moment excludes high multiplicity

Return to A(lambda), the homogeneous quadratic cyclic shoelace symbol on the coefficient chart (area theorem): its values on singleton, negative join, positive diagonal forms are 0,1,2. For a homogeneous degree-n power moment, the exact differential contraction is

       A(D) S_n = n(n-1) sum e A(lambda) lambda^(n-2).

Fix a nonzero real linear form L. If L^r divides S_n, every derivative of order less than r vanishes on ker L. Take v in Vd^ann intersect ker L.

If n is even and r>=3, A(D)S_n(v)=0. All diagonal forms vanish at v, all singleton area values are zero. The contraction is therefore a negative sum of the (n-2)-th powers of the real negative-join evaluations. Since n>=4 even, each such power is nonnegative, and every negative join vanishes at v. Now S_n(v)=0 is the sum of the n-th powers of the remaining singleton evaluations, so every singleton vanishes as well.

If n is odd and r>=4, use the actual cell point z* as a fixed differentiation direction. Every included weight lambda(z*) is strictly positive, because each weight is the support sum of a nonzero lattice segment or a full-dimensional polygon and the row vectors span R^2 with zero sum. The two derivatives of orders three and one yield

       D_(z*) A(D) S_n(v) =
           n(n-1)(n-2) sum e A(lambda) lambda(z*) lambda(v)^(n-3) =0,
       D_(z*) S_n(v) = n sum e lambda(z*) lambda(v)^(n-1) =0.

Both exponents are positive even integers (n>=5 odd). The first identity, on the diagonal annihilator, forces every negative join to vanish. The second then forces every singleton to vanish.

In either case Vd^ann intersect ker L lies in Vfull^ann. Taking annihilators gives Vfull subset Vd+span(L), contradicting the quotient theorem. If S_n is identically zero the same reasoning works on all of Vd^ann, giving an even stronger contradiction. Thus S_n!=0 and the stated multiplicity bounds hold. For even n, a double factor S_n=L^2 R also yields A(D)S_n(v)=2 A(L)R(v) on ker L, so the same argument rules out A(L)=0. These statements do not require any coefficient-height bound.

## 4. All-height arithmetic and counting

By the preceding theorem, the actual highest nonzero homogeneous moment is S_n, and every leading direction of a rational parabolic quadratic factor (which necessarily contributes a square L^2 to S_n) has multiplicity exactly two when n is even, and either two or three when n is odd. The joint essential rank of S2,S4 is >=3 by the two-ear theorem. Thus the general centered-family arithmetic applies to EVERY rational parabolic factor at h>=K^C, giving O_(k,epsilon)(K^C h^(2n-2+epsilon)) zeros in the chart box. There is no exceptional-height, coefficient squarepart, Pell or high-leading-multiplicity residual. This step uses the full-level polynomial, with actual cutoff moments, not a virtual complete moment system.

For clarity we give the uniform exponent assembly. Put t=floor(k/2), n=k-1. For the reduced basis lengths U<=V<=C_k h, use the established reduced-coordinate bound from A7/A23/A99. At U<=h^(1-delta) dyadic summation costs

       O_(k,epsilon)(q^(k-2) h^(2n-7/2-delta(n-7/2)+epsilon)).

In the complementary region U>=h^(1-delta), all primitive direction coefficients are O_k(h^delta) in the reduced chart. The moment coefficient height satisfies K<=h^((n+3)delta) for large h (O(h^(2delta)) potential terms, fixed-degree forms). Fix sufficiently small delta>0 with

       delta <= 1/(18n+12t-9),   C(n+3)delta <= 1/3.

Enlarge C beforehand to absorb the bounded-height and coefficient constants in the arithmetic theorem. The parabolic factors now cost no more than O(h^(2n-2+1/3+epsilon)) bases per cell, the same as the prior nonparabolic bound. A7 terminal enumeration has O(h^(2t delta)) fan descriptions and O(h^(2n delta)) cells per fan. The determinant weight O(q^(k-2) h^(-2+2delta)) therefore gives exponent

       2n-4+1/3+(2n+2t+2)delta <= 2n-7/2-delta(n-7/2).

The prior full-arrangement linear-factor bound is O(q^(k-2) h^(2n-4+(4n+4)delta+epsilon)), no larger than this large-U nonlinear exponent. The generic <=2-minimum strata use the established sharper one/two-corner counts (or the same low-dimensional arithmetic); the nongeneric rank-two population is O(q^(k-2) h^(2n-4) log^2(2h)) by A7. Thus uniformly in the prescribed unlisted deficit and for q>=C_k h^2, the entire rank-two frequency is

       O_(k,epsilon)(q^(k-2) h^(2n-7/2-delta(n-7/2)+epsilon)).

For k>=6 (n>=5), the log-free rank-r lattice estimate of A99 is O(q^(k-r) h^(r(n-1))) for r>=3, in the range q dominating h^(n-1). For k=5 use A28's O(q^2 h^8) prescribed-cardinality rank-three bound. Let sigma_k>0 be at most min(delta(n-7/2)/2,1/8), and take epsilon sufficiently small. At q>=C'_k h^(2n-7/2-sigma_k), the rank-two count is o(q^(k-1)); for n>=5 the rank-three relative exponent is 4-n+2sigma_k<0 and larger r only decrease it. For n=4 the rank-three relative exponent is -1+2sigma_k<0. Ranks zero and one have listed cardinalities. The uniform least-listed lower frequency c_k q^(k-1) holds in this range by A4/A99. Hence every listed size is strictly more frequent than every unlisted size for all q above the threshold, giving the asserted q0 bound. The necessary lower bound is the previous A90 two-full-weight construction.

This count combines prior author-level estimates; it does not claim their kernel formalization or independent verification. A99's density-one theorem and A7's nonparabolic bound have now been extended to every height by geometry and the centered-family theorem. The sharp gap of approximately half a power (depending on the small coefficient-height saving) remains. Improving the parabolic/nonparabolic factor bounds toward the h^(2n-2) target and avoiding the small-U balance are next tasks.

## 5. Diagnostics and review

[diagonal_quotient34.py](../sims/diagonal_quotient34.py): seed 341213, exact integer coefficients and rational ranks, 1000 actual generic >=3-minimum profiles for each k=5,6,7,8 (4000 total). It tests actual masks and 8173 synthetic masks, including all-diagonal virtual masks and every sampled degree-three central triangle cycle. The minimum quotient rank over all these checks is 2. There were 2369 star masks, 820 disjoint-edge masks and 300 triangle-cycle masks. Maximum fan length 12. All passed. These finite checks illustrate, but do not prove, the arbitrary-fan arbitrary-mask theorem.

[DiagonalQuotient34.lean](../sims/DiagonalQuotient34.lean), Lean 4.36.0-rc2 with --error=hasSorry: five scalar declarations (star annihilation, central triangle differences, neighboring equality, unimodular independence, evaluation minor) PASS with standard axioms only. The geometry and differential contractions above are analytic and not claimed fully formalized.

Independent review requested particularly of (i) the orientation-neutral reduced list and arbitrary-tree ear sign calculations inherited from A34, (ii) the star/cycle proof for all masks, (iii) applicability of the centered-family arithmetic and prior rank-two/higher-rank counts. The all-height theorem is substantial new progress on Q1, not a solution of its sharp exponent and not a new original-problem count.
