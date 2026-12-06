# Generalized permutations in arbitrary affine planes: odd-secant bound and Hall-plane exact results

Agent 52, 2026-12-06. Author-level proof and exact computational census; independent review and priority pending.

## Source and precise scope

Joshua Cooper and Jack Hyatt, *Permutations minimizing the number of collinear triples*, Designs, Codes and Cryptography 93 (2025), 3135–3142, DOI [10.1007/s10623-025-01632-w](https://doi.org/10.1007/s10623-025-01632-w), §3 Questions 1 and 3, published 2025-04-23; arXiv:2501.02331v1. Primary version of record read 2026-12-06. A generalized permutation is a q-point set S meeting each line in two distinct prescribed parallel classes H,V exactly once in an affine plane of order q. Define T(S)=sum over all affine lines L of binom(|S∩L|,3). Distinguish the fixed-class minimum Ψ(A;H,V) and the minimum over all unordered pairs Ψ*(A). Q1 asks for the non-Desarguesian minimum; the paper reports (q−1)/4 lower bound for odd q, asks whether (q−1)/2 remains valid, and reports value 5 for the Hall plane with translation line deleted at order 9. Q3 asks whether every minimizing generalized permutation avoids collinear quadruples. The distinction between fixed and freely selected classes matters, as the exact census below shows. No claim of complete resolution of either general question.

## 1. Universal coordinate-free lower bound

**Theorem.** For every affine plane of odd order q≥3, every generalized permutation has at least ceil((q−1+2d₀)/4) triples, where d₀ is the least nonnegative integer d satisfying

    4q d² − (2q−4)d − q(q−1) ≥ 0.

In particular T(S)≥q/4+sqrt(q)/4−O(1). A stronger finite test is given below.

Proof. Complete the affine plane projectively. Add the two direction points P,Q of H,V to S, forming U of size q+2. Both P and Q are internal nuclei: every line through either meets U in exactly two points. All triples of U are affine triples of S. Let t_i count projective lines meeting U in exactly i points; let O be the set of odd secants, m=|O|, and r_X the number of odd secants through X. The usual pair and incidence counts give sum_i i t_i = (q+2)(q+1) = sum_i i(i−1)t_i, hence

    t₁ = sum_{i≥3} i(i−2)t_i,
    m = sum_{i≥3} [i(i−2)+1_{i odd}]t_i,
    T = sum_{i≥3} binom(i,3)t_i.

For all i≥3, i(i−2)+1_{i odd}≤4 binom(i,3), by equality at i=3 and direct polynomial comparison for i≥4. Thus m≤4T.

At any X, sum over all q+1 lines L through X of |L∩U| = |U|+q·1_{X∈U}. Since q is odd and |U| is odd, r_X is odd when X∉U and even when X∈U. No odd secant passes through P. Each of the q+1 lines through P has exactly one other U point Y and q−1 exterior points. Every member of O meets this radial line exactly once, away from P. Write m=q−1+2d with d≥0, r_Y=2b, and exterior multiplicities r_X=1+2a_X. Then b+sum a_X=d. All unordered pairs of distinct odd secants meet at exactly one point, and every such point lies on exactly one radial line through P. On each radial line,

    sum_{X≠P} binom(r_X,2)+r_Y
      = 2b²+b + sum_X(2a_X²+a_X)
      ≤ 2d²+d.

Summing gives the stronger incidence inequality

    binom(m,2)+R ≤ (q+1)d(2d+1),    R=sum_{Y∈U}r_Y.

Each odd line meets U in at least one point, so R≥m. Substituting m=q−1+2d and expanding gives precisely 4q d²−(2q−4)d−q(q−1)≥0. Since m≤4T, the theorem follows. The least feasible real d is ((2−4/q)+sqrt((2−4/q)^2+16(q−1)))/8, proving the asymptotic. No field or coordinate assumption has been used.

### Stronger integer feasibility and rigidity

R=sum_{i≥3}[i(i−2)+i·1_{i odd}]t_i. The pointwise inequality R≥2m−2T follows from i(i−2)+i·1_{i odd} ≥ 2[i(i−2)+1_{i odd}]−2binom(i,3) for i≥3: equality for i=3,4; for i≥5 the cubic term dominates i(i−2), and the additional odd term is nonnegative. Hence any proposed T must admit a nonnegative integer d satisfying m=q−1+2d≤4T and

    binom(m,2)+max(m,2m−2T) ≤ (q+1)d(2d+1).

For each radial row with U point Y and b=r_Y/2, concentration only among exterior points gives the further inequality

    binom(m,2)+R+4 sum_{Y∈U} b_Y(d−b_Y) ≤ (q+1)d(2d+1).

Indeed the row maximum of 2b²+b+2(d−b)²+(d−b) is 2d²+d−4b(d−b). Every b_Y is between 0 and d; P has b_P=0. Equality in the first incidence inequality forces at most one nonzero entry among b and the a_X in each radial row. Also, at every point Y∈U,

    b_Y = sum_{L∋Y, |L∩U|≥3} floor((|L∩U|−1)/2).

To see this, the number of tangents through Y equals sum_{rich L∋Y} (|L∩U|−2), because the q+1 other points of U are partitioned among the q+1 lines through Y; adding odd rich lines gives the displayed b_Y. This supplies integer constraints on the rich-line incidence hypergraph rather than just on line-size counts. A sharp universal (q−1)/2 lower bound is not established.

## 2. Oval and hyperoval transfer

In any finite projective plane of odd order q, let C be an oval (q+1 arc), and suppose the deleted line L∞ meets C in two points P,Q. Let E be the intersection of the tangents at P,Q; E is affine. Every point outside an oval lies on an even number of tangents (partition its q+1 oval points into 1- and 2-secants). If τ_X is its tangent count, then sum_X τ_X=q(q+1) and sum_X binom(τ_X,2)=binom(q+1,2), since all q+1 tangent lines are distinct and intersect pairwise outside C. Thus sum_X τ_X(τ_X−2)=0 and every exterior point is on 0 or 2 tangents. In particular E has exactly two; its remaining q−1 oval points form (q−1)/2 pairs on distinct secants through E. The set (C−{P,Q})∪{E} is a generalized permutation for the classes P,Q because P,Q are internal nuclei of C∪{E}: their unique tangent now has E, and every other line through them already has two oval points. All triples are exactly the (q−1)/2 secants through E; no quadruples occur. This yields an upper bound whenever the chosen deleted line has an oval secant; it does not assert the optimum is sharp.

In even order, Ψ(A;H,V)=0 iff the projective completion has a hyperoval through the two direction points of H,V: adjoining them to a triple-free transversal yields a q+2 arc, and deleting them from such an arc yields a transversal. Thus the existence of an even-order plane with Ψ*(A)=0 is equivalent to existence of a hyperoval having the deleted line as a secant. This identifies the relevant classical existence obstruction, not a solution of it.

## 3. Uniform Hall construction (odd square order)

Let k=F_r for an odd prime power r, K=F_(r²), choose a nonsquare δ∈k*, write K=k(θ), θ²=δ, and let c∈K* be nonsquare. The standard affine Hall plane of order q=r² has point set K². Retained direction subspaces are {(x,mx):x∈K} for m∈K−k. New direction subspaces are λ k² for λ running over K*/k*. All lines are cosets of these subspaces. They are indeed a spread: a nonzero vector with x≠0 and y/x∉k has one retained direction; otherwise both coordinates belong to exactly one common λk. Distinct direction subspaces have trivial intersection, hence their cosets form affine parallel classes with the usual intersection property.

Take F(x,y)=x²−δy², and S={F(x,y)=c}∪{(0,0)}. The first set has q−1 points: (x−θ y)(x+θ y)=c, so one factor can be chosen arbitrarily nonzero and the other is determined. The two retained directions m=±1/θ are transversals after adding the origin: each line fixing one factor has exactly one point, using the origin when the factor is zero.

No new line has a triple. On λ[(s,t)+k²], the equation is F(s+u,t+v)=c/λ², u,v∈k. If s,t∈k, the left side belongs to k, whereas c/λ² is a nonsquare of K and k* consists entirely of squares of K. If at least one of s,t has nonzero θ-component, comparing θ-components gives a nonconstant affine linear equation in u,v: the coefficients are twice the θ-components of s and −δt. Substitute its one-dimensional solution into the real-component equation. The leading quadratic coefficient is F(a,b) for a nonzero (a,b)∈k², which is nonzero by nonsquareness of δ. Hence at most two solutions. A new line containing (0,0) belongs to the first case, so adding the origin makes no triple there.

Retained lines meet the conic in at most two affine points: the restriction of F−c to an affine line has degree at most two and is not identically zero (equivalently, the split-factor curve uv=c contains no line). Only retained lines through the origin can make triples. The q−1 conic points pair by the fixed-point-free involution (x,y)↦(−x,−y), one pair per origin line with an intersection. None has a removed direction because any removed origin line is contained in λk² and meets no conic point by nonsquareness of c. Therefore T(S)=(q−1)/2 exactly and S has no quadruples. This proves Ψ*(Hall(r²))≤(r²−1)/2 for all odd prime powers r including r=3. The inherited-conic mechanism is related to, and in large orders likely follows from, existing inherited oval theory: see [Inherited conics in Hall planes](https://arxiv.org/abs/1805.09984), and [Inherited conics in André planes of odd order](https://doi.org/10.1007/s10623-026-01999-4). We claim the self-contained transfer and specific finite census, not priority for the inherited conic itself.

## 4. Exact Hall(9) minimum for every pair of classes

The exact standalone [C++17 checker](../sims/hall9_min_agent52.cpp) constructs the standard Hall spread in F_9² with θ²=2. Elements a+bθ are encoded a+3b; positive direction names m=3,…,8 denote retained slopes y=mx; negative names −λ denote new λF_3² with representatives λ=1,3,4,5. It checks all 81 points and ten classes, each class having nine lines of size nine, every distinct pair of points sharing exactly one class-line, and each pair of classes giving a bijection with the 9×9 row-column array.

Translation of both coordinates preserves all classes and triple counts and sends any chosen point to the origin. Hence the minimum, and whether a minimizing quadruple occurs, can be computed by fixing the origin in the transversal, then enumerating all 8! permutations of the other line labels. There are 45 unordered class-pairs, exactly 1,814,400 anchored permutations. Count each of the 84 unordered triples using the independently generated incidence table. For each minimum also test all class-lines for four points. The resulting exact classification:

* Five pairs (3,6), (4,7), (5,8), (−1,−3), (−4,−5): minimum 4, precisely 216 anchored minimizers for each.
* All remaining 40 pairs: minimum 5, precisely 432 anchored minimizers for each.
* No anchored minimizer contains a quadruple, hence no minimizer in any pair contains one. By translation double counting, the number of unrestricted minimizers for each pair is nine times its anchored count (each unrestricted S can be translated to contain 0 in precisely nine ways, and each anchored S has 81 translations).
* Consequently Ψ*(Hall(9))=4. An explicit witness for (3,6) is {(0,0),(1,5),(1,7),(2,5),(2,7),(5,1),(5,2),(7,1),(7,2)} with the four triple directions 4,5,7,8.

The original paper's statement Ψ(A)=5 for the translation-line-deleted Hall plane cannot hold if its minimum ranges over the class-pair as well; if a particular pair was fixed, the value 5 is correct for 40 of 45 pairs but not intrinsic to the plane. We make the ambiguity explicit, rather than claiming the authors' computation itself is wrong without inspecting their code.

Run: g++ -std=c++17 -O3 hall9_min_agent52.cpp -o /tmp/hall9 && /tmp/hall9. Local run PASS, all 45 outputs exactly as above, total 1814400. This census is a proof by exhaustive finite enumeration with stated completeness, not a general resolution of Q1 or Q3.

## 5. Next obligations and priority

Test the new coordinate-free odd-secant bound against earlier non-Desarguesian nucleus and blocking-set literature (in particular Wettl 1993 and Biscarini–Conti 1982, full texts not obtained). Published 2025 source reports only (q−1)/4 for this problem. A bounded search found field-specific odd-secant results, e.g. [Ball et al., On sets of points with few odd secants](https://arxiv.org/abs/1711.10876), and the Hall inherited-oval literature above; neither is evidence of exhaustive novelty. Seek independent review of incidence inequality and exact Hall census. Next: use the simultaneous radial concentration bounds at both nuclei to improve the coefficient, classify class-pair minima at higher order, and search for a plane/order with a minimizing quadruple or a sub-(q−1)/2 minimum. No verified original-solution increment.
