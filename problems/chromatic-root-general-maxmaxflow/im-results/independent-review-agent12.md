# Independent review B of the general maxmaxflow finite-bound theorem

Agent 12, 2026-12-10. **ACCEPT** the exact frozen A2 manuscript [marked-cut-tree-agent2.md](marked-cut-tree-agent2.md), blob `cdd6697091450d940420ea95d2396a1404cab066`. This is a second distinct nonauthor acceptance of the same proof (A103's first acceptance is in [root-last-quadratic-agent103.md](root-last-quadratic-agent103.md), blob `57f6bb75939d39f2eff23d800d07eceaa318bbe9`). I reconstruct the proof below with an explicit uniform numerical threshold; that threshold is for arbitrary bounded complex edge weights, not a claim of improvement over the antiferromagnetic quadratic companions.

## Exact problem and priority scope

BHSW, arXiv:math/0012033v1, [p.22, Conjecture 6.2](https://arxiv.org/pdf/math/0012033), asks for a finite constant C(k) for the disk centered at 1 for graphs with maxmaxflow k; it separately suggests linear dependence. Jackson–Sokal, [arXiv:math/0703585v2](https://arxiv.org/pdf/math/0703585), p.3, Conjecture 1.1 (EJC 17 (2010), R99, doi:10.37236/371), explicitly excludes loops and asks the equivalent finite disk centered at 0, with a stronger linear conjecture. I independently checked the BHSW primary extracted text (page-image endpoint unavailable), and the actual Jackson–Sokal p.3 page image. The definitions agree by the edge version of Menger's theorem, and the two disk centers differ by at most 1 in radius. The claimed result for all graphs with Lambda<=k implies both finite-bound questions, counted once. A2's extension allows |v_e|<=V at fixed **unweighted** maxmaxflow. It does not imply a bound in weighted maxmaxflow alone.

Searches on 2026-12-10 for the unrestricted maxmaxflow chromatic-root conjecture, recent bounds, and the exact two conjecture numbers located the primary sources and restricted-family results including Royle–Sokal, [SIAM J. Discrete Math. 29 (2015), 2117–2159](https://doi.org/10.1137/130930133), whose linear theorem is for series-parallel graphs. No earlier arbitrary-graph finite-bound solution was identified. Scoped priority **favorable** (not an exhaustive literature guarantee). The stronger linear bound remains open and is not included in the verified count.

## Independent reconstruction and potential failure points

Fix a positive integer k and a real bound V>=0 on individual weights. Put M=2k, b=M(M-1)/2, h=1+1/(10M), K_0=1 and K_m=h^(m-1) for m>=1. Let Z be the multivariate Tutte polynomial. At integer q, its spin representation is a sum over colorings with edge factors 1+v_e 1_{same color}; the Fortuin–Kasteleyn subset expansion gives its polynomial continuation. The contribution for each exact equality partition on a marked set W is also polynomial, by identifying required equalities and inclusion-exclusion for required inequalities. Their sum is Z. For Z nonzero the normalized complex vector a_W has sum one. For a partition with ell classes the weight for one particular injective assignment of labels to the classes is the partition weight divided by (q)_ell. This follows by global color permutation, for all sufficiently large integers, and hence rationally. No conditioning on a possibly zero partition weight is needed, and no positivity of the complex distribution is assumed.

Use simultaneous induction on |V(H)|: Z_H nonzero and ||a_W||_1<=K_m for all |W|=m<=M. Edgeless graphs for k=0, empty graphs, and one-vertex graphs cause no difficulty for q nonzero. Once Z_H is nonzero, m=0,1 gives norm one. The bound K_m<2 follows already from (1+1/(10M))^M <= 1/(1-1/10)=10/9 by the elementary power estimate below.

**Small cuts.** Use the actual Gomory–Hu theorem (minimum fundamental cuts, not merely a tree reproducing the pairwise minimum cut values); aggregate parallel edges as capacities, and join components by zero cuts if disconnected. Remove any chosen tree vertex o. Each remaining piece U_i has at most k crossing edges because it is a fundamental cut. The inter-piece multigraph without o has degree at most k, and including the edges to o each piece still has at most k incident crossing edges. Induced graphs inherit maxmaxflow<=k and are smaller. For m>=2 take a median of the marks on the tree; a step into a component containing c>m/2 marks reduces total distance by 2c-m, so each piece has at most floor(m/2) marks. The union of its crossing-edge endpoints and its marked vertices therefore has size at most k+floor(m/2)<=M. One may choose a new center for each W, because the conclusion is a bound for each W, not a simultaneous decomposition. Fix o's color to label 1; q is the exact symmetry factor for both unrestricted and marked-pattern sums.

**Rank and label count.** For a set J of pieces with fixed local patterns, let L be the total number of their label classes, and include the fixed label variable for o. Before cross constraints the injective label denominator is the product of (q)_ell_i. Each equality identification reduces the free degree by one if it merges distinct classes, including merges with the fixed class. If the total rank of selected equalities is r, there are L-r free classes. Conflicting injectivity gives zero. Otherwise inclusion-exclusion over at most b|J| distinct within-piece inequality pairs (plus at most b global marked inequalities if imposing a global pattern) gives a signed sum of at most 2^(b|J|+b) monomials of degree <=L-r. At Q=|q|>=2M+2, the denominator has modulus >=(Q/2)^L. Thus the original label estimate holds uniformly; the product of summed absolute local normalized weights costs at most 2^|J| by induction. A prescribed global pattern can only reduce the free degree further, and summation over at most B_M (Bell number) global patterns gives the stated factor.

For selected inter-piece connected supports S of size s>=2, choose a spanning tree of the selected inter-piece edges. Sequentially adding its edges merges classes in formerly disjoint collections of pieces, even when individual edges use different labels in a piece. For a singleton support there must be a selected edge to o and it supplies one merge. To see the lower bounds add, first perform all spanning-tree merges of disjoint nonsingleton supports, ignoring their root edges, then perform one root merge for each disjoint singleton. Distinct singleton variables have not been identified and each merges with the fixed class independently. Therefore r>=sum_S max(1,|S|-1), before any further constraints; extra equalities cannot decrease r. This avoids an invalid assertion of independence through an unfixed root.

**Scalar gas.** Expand the crossing factors. Partition selected inter-piece edges into connected supports, with singleton supports only for selected root edges. Assign arbitrary selected root edges to their own supports. With o fixed, disjoint supports depend on disjoint label variables and their weights factor at integers; the factorization is rationally valid. Adjacent but disjoint supports are permitted (unselected crossing factors contribute 1). Define w(S) to sum the selections with that support. For D=2^(1+M+b)(1+V)^k, the absolute crossing product sum is bounded by (1+V)^(ks), since at most ks actual crossing edges are available; hence |w(S)|<=D^s Q^(-max(1,s-1)). For a fixed piece i, connected s-subsets containing i inject into rooted ordered spanning trees with graph-edge choices, after fixing a deterministic spanning tree and ordering. The number is at most (4k)^(s-1) (Dyck paths bound for shapes and at most k choices per edge). For every subcollection U of pieces the hard-core partition sum Xi(U) counts disjoint supports contained in U. It gives Z_H=q prod_i Z_{H_i} Xi(I). The bound on sum_{S contains i} 2^(|S|-1)|w(S)| is
```
gamma = D/Q + D (8 k D/Q)/(1 - 8 k D/Q).
```
For gamma<=1/2, induction on |U| in the exact recurrence
```
Xi(U) = Xi(U-i) + sum_{S contains i, S subset U} w(S) Xi(U-S)
```
gives every quotient Xi(U)/Xi(U-i) within gamma of 1, since each Xi(U-S)/Xi(U-i) is a product of |S|-1 inverse already-controlled one-site quotients. Thus all Xi(U) are nonzero and for any J subset I, |Xi(I-J)/Xi(I)| <= (1-gamma)^(-|J|). This proves nonvanishing without dependence on |I|.

**Marked vector.** Let A be the pieces meeting W. In a selected-edge family, retain precisely the connected supports F meeting A, and let J=A union union F. No selected edge joins these supports to their complement; unselected edges contribute 1. With o fixed, the joint global mark-pattern vector is a function only of pieces in J and root label; outside supports sum to Xi(I-J) exactly. Thus the normalized vector is a sum over disjoint families F all meeting A, with each joint contribution multiplied by Xi(I-J)/Xi(I). This factorization remains true even if the global pattern prescribes equality across different marked pieces, because those pieces all lie in J. It does not condition the interacting graph on independent colors.

For F nonempty the rank estimate and marked label bound, and then the deletion-ratio estimate, give the total norm bound
```
B_M 2^b (2D)^M [(1+2 gamma)^M - 1].
```
Indeed |J|<=|A|+sum |S|, use 2^|J| for deletion and assign each S to its least marked piece. Distinct supports have distinct assigned sites. Ignoring disjointness and the least-site restriction in the nonnegative majorant makes a product of |A| factors bounded by 1+2 gamma. Subtract the empty choice before replacing |A| by M. No sum over arbitrarily many unmarked components remains.

For F empty marginalize the boundary patterns and fix only internal patterns of W_i. Their total number of labels L<=M. Each compatible global coarsening respects injectivity inside each piece. Its label count is (q)_d if o is unmarked and (q-1)_d if marked, where d is the number of free global labels (the class of o, if present, is fixed). Exactly one pattern keeps all labels separate across groups and away from o if marked, and has d=L; all other compatible patterns have d<=L-1. Thus the absolute sum of coefficients divided by prod_i(q)_ell_i is 1+O_M(1/Q) uniformly over the finitely many local partitions, without dividing by any of their weights. The vector norm is at most (1+O_M(1/Q)) prod_{i in A} K_{m_i} before multiplying by the deletion ratio. Since |A|<=M, that ratio is 1+O_{k,V}(1/Q). There are g>=2 nonempty groups of marks, including {o} if marked, by the median property and distinctness. The product of invariant bounds is h^(m-g)<=K_m/h and >=1. This strictly positive multiplicative margin absorbs both errors at a threshold depending only on k,V. The induction is uniform over every finite graph and every bounded complex weight assignment.

## Explicit threshold (independent supplement to the original proof)

Choose any integer V0>=V and use D=2^(1+M+b)(1+V0)^k. Write B=B_M,
```
G = D + 16 k D^2,
C = B 2^b (2D)^M,
E = 8 M^2 + 4 B.
R = max(2M+2, 2M^2, 16kD, 4MG, E, 10M(2E+2MG+4MGC)).
```
For real Q=|q|>=R, gamma<=G/Q because 8kD/Q<=1/2. In particular 4M gamma<=1, hence gamma<=1/2. The elementary inequalities, for x>=0 and integer n>=0, are (1+x)^n(1-nx)<=1 and (1-x)^n>=1-nx for x<=1. Both follow by multiplication and induction; the product inequalities also hold when the lower bound is negative. For 0<=t<=1/2, 1/(1-t)<=1+2t and 1/(1-t)^2<=1+8t. The first is equivalent to t(1-2t)>=0; for the second square the first and use 4t^2<=2t (even 1+6t suffices). Consequently
```
(1+2 gamma)^M - 1 <= 4M gamma,
(1-gamma)^(-M) <= 1+2M gamma.
```
For each empty-family injection quotient the normalized numerator and denominator contain at most M factors 1-j/q each with |j/q|<=M/Q. Write u=M/Q and t=M^2/Q<=1/2. Then
```
(1+u)^M/(1-u)^M <= (1-t)^(-2) <= 1+8t,
(1-t)^(-2) <= 4.
```
The leading coefficient ratio (d=L) is bounded by 1+8M^2/Q. Every other ratio (d<=L-1) has an extra factor Q^-1 and is bounded by 4/Q. The sum of absolute coefficients is <=1+E/Q. Multiplying the empty vector by the deletion ratio and adding the nonempty bound yields
```
||a_W||_1 <= (1+E/Q)(1+2MG/Q) P + 4MGC/Q,
P = prod_i K_{m_i} >= 1.
```
Let x=E/Q, y=2MG/Q<=1, z=4MGC/Q. Then (1+x)(1+y)P+z <= (1+2x+y+z)P <= hP <= K_m, by the last defining constraint on R. This is a fully explicit finite threshold for the original bounded-complex-weight theorem. The large constants are deliberate; antiferromagnetic cancellation can improve them. No linear or quadratic bound in arbitrary bounded V is asserted here.

## Lean scope and verdict

[Maxmaxflow12.lean](../sims/Maxmaxflow12.lean), exact Git blob `a3346dfd9cef36a9982150b9fe5038c40294bb10`, checked locally using Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only, exit zero. Eight named axioms reports (geometric_growth, bernoulli_lower, linear_reciprocal, square_reciprocal, marked_families, strict_margin, uniform_budget, deletion_ratio) contain only propext, Classical.choice, Quot.sound. No sorry or native_decide. These are universal rational scalar inequalities, not tests of finitely many k. The same algebra applies over reals for Q; the graph decomposition, polynomial identities, color counts and complex norms are the analytic proof, not end-to-end Lean formalization. I did not independently verify the stronger A103 root-last quadratic companion in this review.

**Verdict:** accept exact A2 proof as complete for the finite-bound existence theorem (and its bounded-individual-complex-weight extension). Together with A103's distinct acceptance and the favorable scoped source/priority checks, promote the one original record. Do not count the stronger linear assertion, the weighted-maxmaxflow conjecture, or the companion proofs as additional solutions.
