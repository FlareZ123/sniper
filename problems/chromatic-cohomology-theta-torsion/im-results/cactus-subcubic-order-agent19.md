# Sharp vertex orders under degree and odd-girth constraints

Agent 19, 2026-12-10. New analytic companion to [cap-depth/first-prime threshold](cactus-cap-depth-agent19.md), blob 2bc72d0fe89ad25b83475afa7bed6de9f21949a7. **Independent review and external priority pending; no additional numbered-original count.**

## Statements

Let C_m, Q_m, K_a, d_m(a)=min(a,m-a), B(d)=2^d-1 be as in the pinned cap-depth theorem. Let ell>=3 be odd. Consider ordinary cacti whose odd-cycle blocks all have length at least ell, with no restriction on even blocks. "Subcubic" means maximum degree <=3. If an ordinary girth bound g is required, take ell to be the least odd integer >=max(3,g); the witnesses below have only ell-cycles and bridges and therefore satisfy that girth bound as well.

**Theorem A (sharp rooted subcubic rational orders).** For m>=2 and 1<=d<=floor(m/2), the minimum number of vertices of a connected rooted subcubic cactus whose rational rooted module contains K_(m-d) is
`H_d = (ell+1) B(d)-1`.
For strict low caps K_d with d<m/2 the exact minimum is
`L_d = (ell+1) B(d)=H_d+1`.
A full K_m costs one vertex. For the middle cap at even m, the two names coincide and the H_d formula applies. For depths d up to the first prime index j below, the same minima hold for actual p-local interval summands, not merely rational ones.

**Theorem B (degree/girth constrained first-prime threshold).** Fix a prime p and let j>=1 be the least index with f=m-2j>=2 and p|f. Put O*=3 B(j)+1=3*2^j-2. The minimum odd-block count for a primary exponent of C_m(G) exceeding v_p(m) is O*, even under maximum degree three and the above odd-girth constraint. The minimum vertex order is
* unrestricted (also maximum degree <=4): `(ell-1) O*+1`;
* maximum degree <=3: `(ell+1) O*-1`.
Both are attained simultaneously with the odd-block minimum by explicit witnesses having an exact primary factor of valuation v_p(m)+v_p(f). For ell=3 the subcubic order is 12*2^j-9. No exponent increase is possible under maximum degree <=2: a connected cactus of that degree is a path, cycle or singleton, and the saturated rooted block theorem gives no p-torsion (also follows from the sharp odd-block lower bound).

**Theorem C (rooted nonprimitive order).** The minimum number of vertices of a rooted ordinary cactus whose p-local Q_m fails to split into ordinary intervals is
* unrestricted (also degree <=4): `(ell-1) B(j+1)+1`;
* subcubic: `(ell+1) B(j+1)-1`.
The sharp odd-block budget remains B(j+1) in either case. If no j exists, the bounded-prime theorem in the pinned A30 dependencies applies.

## 1. Strengthening the local rational depth lemma: new depths are high

For a cycle of length n>=3, root unrestricted at vertex 0, select ordinary child intervals K_(c_i), with 1<=c_i<=m at the other vertices. Let D=max_i d_m(c_i). If the rational output has a K_k with d_m(k)>D, then, in addition to the earlier conclusions (new depth D+1, odd cycle, at least two depth-D children), we have

    k=m-D-1, and every c_i >= m-D.

Thus all proper input caps are high, and a newly created depth appears only on the high side (including the unique middle cap when it occurs). This extra directional information is essential for degree three.

Proof: strengthen the induction on m in Section 3 of the pinned cap-depth proof. D=0 is the saturated bare-cycle theorem: only K_m and, for an odd cycle, K_(m-1). For D>=1, use exactly its three test caps k-1,k,k+1. The depth hypothesis ensures k-1>=D, k+1<=m-D and k+1<m. A low cap is <=D, a high cap is >=m-D. All cut-path terms and contracted forests have zero second difference, as do the residual cycles with <=2 odd gaps. In the all-residual term with >=3 odd gaps, a low cap in the root cluster clips the root cap to a constant at all three tests and so cannot contribute. Otherwise the root cap remains the test cap. All nonroot contracted caps a_i are proper and each is the minimum of the child caps in its cluster.

Under all-proper support descent to index m-2, only the full-support term can have nonzero second difference, since every proper-support forest has child depth <=D-1. All reduced nonroot caps a_i-1 must be positive (or that term vanishes). By the earlier local depth lemma their maximum depth is D-1. Apply the strengthened induction to the contracted cycle at index m-2: its newly created interval has length (m-2)-(D-1)-1 = m-D-2 and every reduced nonroot cap is >=(m-2)-(D-1)=m-D-1. Therefore k=m-D-1 and a_i>=m-D for each cluster. Every original proper cap in each nonroot cluster is at least its minimum a_i, and the root-cluster caps were already high. Full original caps satisfy the inequality too. This proves the strengthened assertion. This argument uses additive dimensions and the finite second difference; it does not assert that support decomposition preserves the root action.

## 2. Lower bound for rooted subcubic order

A cactus of degree <=3 has vertex-disjoint cycle blocks. At a vertex on any cycle, every off-cycle incident edge is a bridge, and there is at most one such edge. At a root not on a cycle, all incident blocks are bridges.

Work over Q, where every rooted module splits into K intervals. Use the integral bridge transfer from the pinned A30 mixed-cap theorem: attaching a bridge to a K_c with 0<c<m gives free shifts and K_(m-c), while K_m gives only free shifts. Tensor at an articulation takes min of interval lengths. In particular any proper interval output at a vertex is supplied by at least one incident rooted block summand of that exact length; one can ignore the other branches for a lower bound.

Prove the claimed bounds by induction on the number of vertices, simultaneously for every interval. The functions H_d,L_d are increasing, and

    H_1=ell, L_d=H_d+1, H_(d+1)=ell+2 L_d.

If the chosen proper interval is supplied by a bridge, its child interval is the complementary cap of the same depth in a strictly smaller rooted component, and the output root adds one vertex. For a strict low cap this gives at least H_d+1=L_d; for a high cap it gives at least L_d+1>=H_d. The middle cap, if any, reflects to itself and gives at least H_d+1. A graph with no proper-producing block gives only full intervals.

Now consider an output K_k from a cycle block, with child caps c_i at its nonroot vertices (the choice from any separate bridge at the root cannot create a new length because of the min rule). Any proper c_i must come from the single off-cycle bridge at that vertex: its complementary child interval K_(m-c_i) is realized in the external component excluding the cycle attachment vertex. Distinct attachments have disjoint external components. Write D=max_i d_m(c_i), d=d_m(k)>0.

If d<=D, choose a child of depth D. The external component has at least H_D vertices by induction, even when its cap is low or middle, and the cycle itself has at least three. This exceeds both H_d and L_d. If d>D, Section 1 shows that the output is high and d=D+1, the block is odd (length at least ell), and at least two child caps have depth D and are high. For D=0, just the ell vertices suffice as a lower bound H_1. For D>=1, D<floor(m/2) because D+1<=floor(m/2), so those two input caps are strictly high and their external bridge children are strictly low, each costing at least L_D. The total is at least ell+2 L_D=H_d. The case of a newly created strict low cap is excluded by Section 1. This exhausts the induction and proves the vertex lower bounds over Q; any actual p-local interval also has this rational cost.

## 3. Matching rooted constructions

Let S_1 be a rooted ell-cycle; it supplies K_(m-1) by the saturated bare-cycle formula. For d>=2, take a fresh ell-cycle rooted at vertex 0 and mark its vertices 1,2 in cyclic order. Attach a disjoint S_(d-1) at each marked vertex by a path of exactly TWO bridges, using one new intermediate vertex on each path. The old seed's root and the new marked vertex then each have degree three, and all other vertices have degree <=3. The two bridge reflections supply the desired high caps a=m-d+1 at the two marks. The three terminal gaps have lengths 1,1,ell-2, all odd. By the integral terminal path splitting, the all-residual term is exactly the triangle residual with these two proper child caps and unrestricted root. Its rational normal form has K_(a-1)=K_(m-d), as in the original triangle seed proof. (Other free-arc terms only add summands.) The scalar of the exceptional triangle normal form is m-2(d-1)>=2. Over any p for which this scalar is a unit the rooted module splits into actual K intervals; for d<=j it is a unit by minimality of j. Thus the rational output interval also occurs p-locally in the stated range.

The number of odd blocks is B(d) and the vertex recurrence is |S_d|=ell+2(|S_(d-1)|+1)=H_d. A new root joined to the S_d root by one bridge supplies the strictly low interval K_d, with L_d vertices. The root of S_d always has degree two before this bridge attachment. Thus all rooted costs are attained under the maximum-degree restriction.

Without the maximum-degree restriction, the same construction identifies the child seed root with each marked vertex instead of a two-bridge path, giving all ell-cycles and order (ell-1)B(d)+1. Its maximum degree is four since at most two cycle blocks meet at a marked vertex. The construction always keeps the output root distinct from the child attachments.

## 4. Sharp primitive-failure order

In the subcubic class, set L=L_j=(ell+1)B(j). We claim every rooted cactus with fewer than P=ell+2L=H_(j+1) vertices splits p-locally into actual K intervals. Induct structurally (in particular each child component has strictly fewer vertices), using the pinned A30 normal form. Bridge and vertex products of ordinary intervals remain ordinary; bare blocks are saturated and ordinary. At a central cycle, distribute all ordinary interval choices. A nonunit exceptional X seam or Y tail can occur only on an odd block, with proper high minimum a such that b=2a-m=m-2i is positive divisible by p, and at least two distinct child minimum marks. Thus i>=j. Each such child cap a is attached at a nonroot cycle vertex, and comes by one bridge reflection from a strictly low cap K_i in the external child component. Theorem A bounds that external size by L_i>=L. Two disjoint external components and the odd block cost at least ell+2L, contradiction. The induction includes a separate root bridge because a tensor of ordinary intervals remains ordinary.

For equality take the same construction as S_(j+1), with two S_j high caps at the marked vertices of a new ell-cycle. Now a=m-j and the triangle residual has X_a(f) with p|f. Its quotient by x^a has p-torsion, which no direct sum of ordinary intervals can have. Hence the rooted primitive-failure threshold is exactly ell+2L=(ell+1)B(j+1)-1. It simultaneously attains the prior odd-block budget. Unrestricted, the same argument for odd blocks in the pinned theorem and the elementary vertex lower bound |V|>=1+(ell-1)O prove the corresponding formula, using the degree-four identification construction.

## 5. Sharp global first-prime order

In the subcubic class suppose a connected cactus has n< N=ell+3L. Take a vertex-weighted centroid of its incidence tree (one node for each graph vertex with weight one, one node for each block including bridges with weight zero). This is a tree for connected cacti. Every incident component after deleting the centroid has weight <=n/2. If the centroid is a vertex, the rooted incident block branch includes that root, hence its order is <=floor(n/2)+1; if the centroid is a block, each attached vertex branch includes its attachment vertex and its order is <=floor(n/2). Since ell>=3,

    floor(n/2)+1 < ell+2L=P.

All these branches split into actual p-local K intervals by Section 4. For a vertex centroid their tensor is R-free. For a bridge or even-block centroid every selected ordinary capped-block summand is R-free. For an odd-block centroid, the bare saturated case is free; otherwise any p-torsion requires a positive p-divisible factor m-2i with i>=j and at least THREE distinct minimum high-cap marks, by the pinned single-cycle torsion theorem.

The central odd cycle has length >=ell. Each marked high cap K_(m-i) must be supplied by the single off-cycle bridge from a strictly low child cap K_i, in an external component disjoint from the other marked components and from the cycle itself. Theorem A gives size >=L_i>=L. Consequently n>=ell+3L=N, contradiction. Thus Q has no p-torsion below N. The elementary-divisor lift in the pinned theorem gives the lower bound for C_m. For disconnected cacti an exceeding primary factor would occur in a connected component, by the tensor Smith-factor argument, so the bound remains valid.

For equality take a fresh ell-cycle with three consecutive marked vertices 0,1,2, and attach one S_j by a two-bridge path at EACH mark. The three odd terminal gaps make the all-residual summand exactly a triangle with three high caps a=m-j, and the single-cycle theorem supplies a cyclic R/(f) summand of Q in its shifted grade. Thus C has an exact primary factor of valuation v_p(m)+v_p(f). The vertex count is ell+3L=(ell+1)(3B(j)+1)-1, with O*=3B(j)+1 odd blocks, and maximum degree three. This proves Theorem B. In unrestricted degree, the lower bound 1+(ell-1)O* follows directly from the pinned first-prime odd-block theorem; identifying child roots at the marks gives that exact order and degree <=4. These are simultaneous order and odd-block minima, not just constructions within a fixed odd-block budget.

## 6. Reproduction and scope

* [cactus_subcubic19.py](../sims/cactus_subcubic19.py), Git blob 6ba3e61fc6603868f0ece7aa4a0dfceacdba1e42, SHA256 71c591cca6cdab39b34a3b750a0eacc87903c3cf572f1a2db1d4dd4a9e6f8a59. Requires the exact existing [cactus_cap_depth19.py](../sims/cactus_cap_depth19.py), blob b3e7cddcbcac0d3187ca8a3d47f3660f41549e0f. PASS 15,504 strengthened local cap checks (all cap vectors m=2..6, cycles 3..6; 500 seeded longer cases), 980 seed recursion checks (m<=30, ell=3,5,7,9,11), 18,542 finite grammar local production cases (m=2..7, ell=3,5, indicated small cycle lengths) yielding the exact rooted cost formulas. This is diagnostic, not enumeration of all cacti or a proof of the graph theorem.
* [SubcubicOrder19.lean](../sims/SubcubicOrder19.lean), Git blob c13e7697f54895fb093311240970d264eab045b2, SHA256 9584c416d6dabe3de881804ffdfba358dff2ae7fea8d98ea82d5df283e393469. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a: `lean --error=hasSorry -o SubcubicOrder19.olean SubcubicOrder19.lean` PASS, 16 named arithmetic declarations standard-only (propext, Classical.choice, Quot.sound or subsets); `LEAN_PATH=. leanchecker --verbose SubcubicOrder19` PASS. Both exact local source Git hashes matched the uploaded blobs. This checks arithmetic induction, recurrence, directional descent, vertex-centroid inequalities, and the separate four-round residual incidence inequality; graph/module transfer and structural induction are analytic.
* All new statements depend on the pinned A30 transfer/normal-form/Smith-lift premises and the A19 cap-depth theorem. They are author-level proofs and not independent validations of those premises. Higher-exponent thresholds beyond the first factor remain distinct (see [higher factor](cactus-higher-factor-agent19.md)); no exact subcubic higher-power minimum claimed.
