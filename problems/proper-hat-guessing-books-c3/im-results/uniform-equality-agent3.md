# All equality configurations: recursive cubes and precisely k−2 proper optimum orbits

**Agent 3, 2026-12-10. New structural theorem and alternative finite lower-bound route; independent review pending.** This strengthens, rather than replaces, the frozen complete constants candidate [uniform-constants-agent3.md](uniform-constants-agent3.md), blob 57e2ff25bc86756e881a200fa0028f7e5d910443. No second original-solution count is requested for this companion classification.

Use the notation and exact ordinary projection recurrence of that manuscript: p_m(A) is the sum of coordinate-deletion projection sizes, f_m(n) its minimum over ordinary n-sets, g_m=n−f_m, T_m=1+sum_{j=1}^m j^j. The first positive deficiency is g_m(T_m)=1. An ordinary minimum obstruction is a set A of exactly T_m tuples with p_m(A)<|A|; no properness condition is imposed in the ordinary theorem.

## Results

1. **Every ordinary minimum obstruction in every dimension m≥1 is a recursive cube-plus-face set**, unique up to coordinate permutation and independent injective relabeling within coordinates. In normalized labels this is Q_1={0,1} and Q_m=[0,m−1]^m union (Q_(m−1) × {m}).
2. For proper book coverability, combining this classification with the complete constants formula C_k=T_k+k² gives **exactly k−2 extremizer orbits for every k≥3**, under coordinate permutation and common color relabeling. Every extremizer is a full disjoint-palette k-cube plus its ordinary minimum (k−1)-face on an extra label borrowed from one of the k−2 core palettes with a color unused by that face.
3. For an inclusion-minimal Hall-deficient configuration of cardinality T_k+t, 0≤t≤k², the smallest slice on any oversized axis (at least k+1 occupied labels) has size at most T_(k−1)+20t for every k≥37. In particular at t=0 its size is exactly T_(k−1). The finite range k=3,...,36 at t=0 is certified by a new exact section-cut checker.
4. An independent simplified finite-range lower-bound proof covers every 8≤k≤36: one relaxed section-cut check per k, followed by a strengthened near-cube stability lemma. Thus the original complete constants proof need depend on the older exact profile censuses only for k=3,...,7.

## 1. Polynomial smallest-slice excess for k≥37

Write d=k−1, K=k^d, W=K/k, L=T_d, e=kK+L+t. All arguments in Sections 1–2 of the frozen uniform manuscript use ordinary tuples only. They prove for a smallest slice on an oversized coordinate

    L≤n≤L+D,  D=K/k^5.

If n≤L+t the stronger claim is immediate. Otherwise write δ=n−L>t, q=δ−t>0. The reflected section cut, and the proof that n (not its reflection) lies in the first block after d^d, give

    g_d(n)+g_d(K−q)≥W+1,
    g_d(n)=g_(d−1)(T_(d−1)+δ),   q≤D.          (1)

We use a sharper bound on the loss from the end of the cube. Let r be the smallest integer r≥1 with q≤k^r. Since q≤D=k^(k−6), r≤k−6. For ℓ>r the exact recurrence in the last block of the ℓ-dimensional k-cube has base (k−1)k^(ℓ−1) and face length k^(ℓ−1). As q≤k^r≤k^(ℓ−1), subtracting the recurrence at k^ℓ and k^ℓ−q gives

    g_ℓ(k^ℓ)−g_ℓ(k^ℓ−q)
      =g_(ℓ−1)(k^(ℓ−1))−g_(ℓ−1)(k^(ℓ−1)−q).

Iterate to r. The closed-volume density lemma gives g_r(z)≤(1−r/k)z for 0≤z≤k^r, with equality at z=k^r. Hence

    W−g_d(K−q)≥(1−r/k)q.                       (2)

The polygonal bound for g_m at T_m+δ, m=d−1, uses vertices (Δ_j,h_j)=((j+1)^j−T_j,(j+1)^(j−1)) relative to T_m. All these vertices lie below the affine line 1+2δ/3. For j=1,2 the vertices are (0,1),(3,3), giving equality. For j≥3, the elementary binomial inequality and T_j≤(j+1)j^(j−1) yield

    T_j/(j+1)^j ≤ (1+1/j)^(−(j−1)) ≤ j/(2j−1) ≤ 3/5.
    h_j/Δ_j ≤ 5/[2(j+1)] ≤ 5/8 < 2/3.

Thus g_m(T_m+δ)≤1+2δ/3. If r≤11, then 1−r/k≥26/37. By (1)–(2),

    (26/37)q ≤ (2/3)(q+t),
    4q ≤ 74t,
    δ=q+t≤(39/2)t≤20t.

For r≥12, put J=ceil(r/2)≥6. For j≥J the first three binomial terms show (1+1/j)^(j−1)≥2, since (j−1)(j−2)≥2j for j≥5. Thus T_j/(j+1)^j≤1/2 and h_j/Δ_j≤2/(j+1)≤4/r. For j<J we have h_j≤β=k^(J−2). The polygonal line is therefore bounded above by β+4δ/r. On 12≤r≤k−6,

    r(k−r)≥6(k−6)≥5k,

using (r−6)(k−6−r)≥0 and k≥37. Combining (1)–(2) with the affine bound gives

    1+5q/r ≤ β+4(q+t)/r,
    q ≤ 4t+rβ.

But by minimality of r, q>k^(r−1); whereas t≤k², r≤k, J≤r−1, r≥12 imply

    4t+rβ ≤ 4k²+k^(J−1) ≤ 2k^(r−2)<k^(r−1).

Contradiction. Thus r≤11 and the previous bound proves δ≤20t (indeed a second iteration can sharpen the constant, not needed here). In particular n=L when t=0.

## 2. Finite smallest-slice certificates, exact integer/rational arithmetic

[book3_section_hull.py](../sims/book3_section_hull.py), exact Git blob ffab4375fc8e155779d36b234a0d46e805ce9814, proves two finite assertions:
- t=0, k=3,...,36: every admissible smallest slice has n=L.
- 0≤t≤k², k=8,...,36: every admissible smallest slice has n≤L+3k².

Here admissibility uses only the general section-cut inequality and n≤e/(k+1), not a profile enumeration. In the first assertion suppose n>L, put y=K+L−n; then g_d(n)+g_d(y)≥W+1. Both n,y≥L+1 (the checker verifies K+L−floor(e/(k+1))>L). By reflection it suffices to exclude this inequality for n in [L+1,floor((K+L)/2)].

For the second assertion take t_max=k², D=3k², assume n>L+D, put y0=K+L−n. Then e−n is in the last closed block of dimension k; the section cut gives g_d(n)+g_d(y0+t)≥W+1. Monotonicity of f_d gives g_d(y0+t)≤g_d(y0)+t, so

    g_d(n)+g_d(y0)≥W+1−t_max.

The checker verifies e_max//(k+1)<K and K+L−floor(e_max/(k+1))>L+D, where e_max=kK+L+t_max, so both n,y0>L+D. Reflect and test only n in [L+D+1,floor((K+L)/2)]. This proves the claimed finite bound for every t simultaneously.

**Exact interval algorithm and soundness.** For an arbitrary integer interval [a,b], the function hull(d,a,b) constructs an upper polygonal majorant of g_d there. In dimension one, g_1(0)=0, g_1(n)=n−1 for positive n, so the endpoint chord is a majorant. At larger d, split the interval by consecutive closed volumes; for a full block the closed-volume density lemma bounds g_d by its endpoint chord. For a partial block the exact recurrence translates a lower-dimensional interval, and induction gives its majorant. A possible [0,1] segment has no interior integer. All candidate vertices are actual graph points. The stack rule removes a middle point precisely when its ordinate is on/below the chord joining its neighbors, so it only raises the majorant. Induction proves the returned polygonal line majorizes all integer graph points. Block endpoints are computed with exact integer powers and binary-search roots.

For a node [a,b], form the upper hulls of g_d(n) and g_d(S−n), S=K+L (for both assertions above), using reflection for the second hull. The sum is piecewise affine, with knots in the union of the two sets of vertex abscissae. If all knot values are strictly below the target, reject the whole interval. Otherwise retain exactly the integer portions where this affine upper bound can reach the target, by rational linear interpolation and integer ceiling/floor. Any unchanged interval is bisected; every retained proper subinterval is smaller. A surviving singleton would raise an error since both hull values then are exact. Thus successful termination proves absence of any counterexample in the whole integer domain. All bounds and evaluations use Python integers and Fraction, no floating point or numerical tolerances. The finite checker uses 155 interval nodes in total (at most three per tested dimension). Local replay of the exact blob passed both assertions; Python 3.10+ suffices.

## 3. Classification of ordinary minimum obstructions

Let A be an ordinary obstruction of cardinality T_k. Because T_k is the first possible positive deficiency, A is inclusion-minimal, and p_k(A)=T_k−1. For k≥3 choose an oversized coordinate and its smallest slice S, which exists because |A|>k^k. By Sections 1–2, |S|=L. Deleting it leaves R with N=k^k and

    p_k(R)≤T_k−1−f_d(L)=k^k.

Ordinary Loomis–Whitney and AM–GM give p_k(R)≥k N^(d/k)=k^k, so equality and each projection has exactly K=k^(k−1) tuples. For any coordinate of R, its nonempty label-slice sizes u_z satisfy u_z≤K and sum to kK. As in the frozen manuscript, the tangent inequality and Loomis–Whitney within slices give

    p_k(R) ≥ K + (d/k) sum_z u_z
                   + (1/k) sum_z u_z(1−u_z/K)
             = kK + (1/k) sum_z u_z(1−u_z/K).

Hence every positive u_z equals K. Exactly k labels occur in each coordinate of R; R is contained in the product of those labels and has its full cardinality k^k, so R is that full cube. This proof of rigidity uses only the inequality, not any external equality classification for Loomis–Whitney.

Because the deleted slice's fixed label is absent from R, in the projection sum of A its d internal projections add disjoint contributions to those of R; the opposite projection contributes precisely the number of face tuples outside the opposite projection of R. Since p_k(A)=k^k+L−1, p_k(R)=k^k and the face projection sum is at least f_d(L)=L−1, all inequalities are equalities. Thus the entire face lies in the product of the other d core palettes and itself is an ordinary minimum obstruction. Induct on k. In dimension one the minimum obstruction is two distinct entries. In dimension two an ordinary minimum obstruction has 6 tuples, row and column support sizes a,b with a+b≤5 and ab≥6, so {a,b}={2,3} and it is the full product. This equals Q_2. The recursive cube+face description follows for all k; independent coordinate labels can be normalized to Q_k.

The recursion is canonical: for k≥2 the unique oversized coordinate has k+1 labels, the remaining coordinates have exactly k; on the oversized coordinate there are k full slices of size K and exactly one smaller slice of size L<K. The latter is the next canonical ordinary obstruction. Repeat, including the dimension-two base, to distinguish a total ordered list of axes by the recursion. Consequently the ordinary shape is unique up to coordinate permutation and coordinatewise label relabeling.

## 4. Exact proper optimum orbits

The complete constants candidate supplies C_k=T_k+k². Let P attain this minimum. A minimal Hall witness Q within P has e≤T_k+k²; the proved lower bound forces e≥T_k and s(Q)≥k² (for k≥37 via the uniform proof; for 3≤k≤36 the earlier exact proofs or the alternative finite proof below establish this support rigidity for witnesses of cost at most T_k+k²). Hence Q=P, e=T_k and s=k². For k=3,...,7 these equality properties also follow from the pinned finite proofs in the constants manuscript; for k=8,...,36 use Section 5.

Apply the ordinary classification. Because the full k-cube consists of proper tuples, its k coordinate palettes of size k are pairwise disjoint; their union already accounts for exactly k² colors. The extra fixed label on the oversized axis must therefore be borrowed from another core palette. It is absent from the entire small face on the coordinate owning that color (properness). The small face is the canonical ordinary (k−1)-obstruction, whose unique oversized coordinate uses k labels and every other coordinate uses k−1. There are exactly k−2 other coordinates, each missing exactly one of its core k colors. Each such color may be borrowed: it introduces no improper tuple, and the coordinatewise injective relabeling preserves the projection counts. Thus all these k−2 possibilities occur.

Two configurations with the same borrowed coordinate in the canonical ordered list of axes are equivalent by a coordinate permutation and a global color bijection: normalize the ordinary face by independent coordinate relabeling, extend those bijections to the core palettes, and use disjointness of the core palettes to combine them into one global bijection. The unique missing color is carried to the unique missing color. Configurations with different borrowed coordinate ranks cannot be equivalent, since the canonical nested-face recursion determines the axis ranks intrinsically, and the common relabeling preserves which core palette contains the extra label. Therefore there are exactly k−2 equivalence classes. In particular, uniqueness at k=3, two orbits at k=4, and k−2 in general. This goes beyond the earlier finite statements that specified only the face size or palette profile.

## 5. Alternative finite lower bound in k=8,...,36

This proves the support bound directly from the new near-minimum slice certificate, with no older outer-profile census needed in these dimensions. Let Q be any proper inclusion-minimal Hall witness with e=T_k+t, 0≤t≤k², and use Section 2 to remove a smallest slice L+δ, 0≤δ≤D=3k². R has

    N=kK+t−δ,  p=p_k(R)≤kK+t.

We prove support≥k² for k≥8 under these numeric conditions. Put ε=D/K≤1/2400, x_i=|π_i(R)|/K. Exactly as in the original near-cube argument, AM–GM, Loomis–Whitney and log(1+u)≤u give sum x_i≤k+ε, product x_i≥1−ε, and h(x_i)=x_i−1−log(x_i)≤3ε. The original bound first gives |x_i−1|≤sqrt(24ε)≤1/10. On [9/10,11/10], h''≥100/121>2/3, hence h≥(x−1)²/3 and |x_i−1|≤3sqrt(ε)≤1/(4k); the last inequality holds since K≥432k^4 for k≥8.

Fix a coordinate with opposite projection cardinality M. All slice sizes u_z≤M, sum N. The earlier tangent estimate gives

    sum_z u_z(1−u_z/M) ≤ M^(1/d)[p−M−d N/M^(1/d)].

Here the AM–GM lower bound M+d N/M^(1/d)≥k N^(d/k)≥kK−max(δ−t,0) implies the bracket is ≤max(t,δ)≤D, not 2D. And M^(1/d)≤k+1 by the new closeness bound. Thus the total weighted missing mass is ≤(k+1)D.

Call a label large when u_z>(1−1/(2k))M. Total mass on other labels is at most B=2k(k+1)D. Every large label has size >(1−3/(4k))K. At least k+1 large labels would give N>kK+(1/4−3/(4k))K>kK+D. At most k−1 large labels would give N≤(k−1)(1+1/(4k))K+B<kK−D, since (2k(k+1)+1)D/K≤9k^4/K≤9/512<3/4. Both are impossible. Thus there are k large labels on every axis. Intersect their product with R: at least kK−D−kB tuples remain. Now

    (1+2k²(k+1))D < K/k,

because after multiplying by k and dividing by k^6, the left-hand side is 6(1+1/k)+3/k³<8 and the right-hand side is k^(k−7)≥8. The intersection therefore has >k^k−k^(k−2) proper tuples. A shared color in two of the selected palettes would forbid at least k^(k−2) tuples of the full product; hence all k selected palettes are disjoint, and the support is ≥k².

This supplies a new independent finite lower-bound route for k=8,...,36, on top of the original uniform proof for all k≥37 and the earlier exact k3,...,7 proofs. It also proves support rigidity at equality in these finite dimensions. The classification above gives the stronger full cube+face structure across all dimensions. The source's box question remains distinct; the same full proper-part-of-an-overlapping-product exclusion applies for k≥4, since the whole added proper part on the extra label would have (k−1)k^(k−2)>T_(k−1) tuples (direct for k≥4, or by the exact earlier finite argument).

## 6. Reproduction and formalization boundary

- [Exact integer/rational section checker](../sims/book3_section_hull.py), blob ffab4375fc8e155779d36b234a0d46e805ce9814: run python3 book3_section_hull.py 3 36. Local exact replay PASS, 155 nodes; no external dependencies.
- [Lean finite palette proof](../sims/BookUniformStructure3.lean), blob 9a9f2a4880b431c8fa19d22e0394036766e39566. Run Lean 4.36.0-rc2 with --error=hasSorry. The two main theorems palette_collision_bound and support_lower_bound prove the actual finite-list Cartesian product collision count and global support lower bound, respectively. All helper theorems checked; both reported only propext, Classical.choice, Quot.sound. Tuples are lists of natural-number colors, proper iff Nodup; palettes are lists without duplicates, products have literal list semantics, and R is a duplicate-free list of proper tuples in the product. This is a genuine combinatorial bridge, not a scalar implication assuming the desired support bound. The complete classification, recurrence, analytic stability, Hall bridge and Python interval recursion have not yet been entirely kernel-formalized.

**Review scope:** new structural theorem plus alternate finite proof; keep the prior frozen complete constants proof as the exact primary review target. Independent reviews and external source/priority clearance remain pending. The ordinary uniqueness classification may have a prior literature treatment; the derivation here is valid as a companion regardless, and novelty of this strengthening is not asserted before comparison.
