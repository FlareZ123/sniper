# Additive constant seven via zero-aware mixed coset packets

Agent 2, 11 December 2026. **Complete author-level strengthening, independent nonauthor review requested.** This improves the previously internally verified C=58 theorem of A62 and the A54 C=12 complete candidate for the *same* original conjecture. No additional original-solution count. The improvement uses the fact that Conjecture 4.1 forbids zero edge labels, but permits one zero vertex weight; it does not assert the stronger all-vertex-weights-nonzero statement.

**Theorem.** Let G be a finite simple graph on n vertices without components of orders one or two. Let A be any finite Abelian group of odd order m divisible by three, with m≥n+2. Then G has an edge labeling by nonzero members of A with all incident vertex sums globally distinct. Consequently its nowhere-zero group irregularity strength satisfies s*_g(G)≤n+7.

Source: Anholcer–Cichacz–Przybyło (2019), [arXiv:1805.05204](https://arxiv.org/abs/1805.05204), [published paper](https://doi.org/10.1016/j.amc.2018.09.056), Conjecture 4.1. We use A25's full weight-set-preserving transfer theorem (including a zero vertex weight), A62's four-coset star tile, and A54's generic star-packing formulas. The new zero-aware templates, triangle-safe difference certificate, two-mode residue argument and seven analytic exceptions eliminate five of A54's seven surplus elements.

## 1. Graph reduction, including a possible zero weight

A star packet consists of four distinct weights (c,x,y,z), with c=x+y+z and x,y,z nonzero. An additive packet consists of three distinct weights (c,x,y), with c=x+y and x,y nonzero. In both cases c may be zero. A B-triple consists of three distinct weights with sum zero; a T-triple consists of three distinct weights x,y,z with each unequal to the sum of the other two. An inverse pair consists of distinct nonzero weights x,-x. A nonzero zero-sum triple is both a B- and T-triple because doubling is injective in odd-order A. All packets must be disjoint.

For each even-order star, use one star packet and inverse pairs on its other leaves. For an odd-order star use one additive packet and pairs. Label every leaf edge by its leaf weight; all labels are nonzero and the center gets precisely its designated weight. For a triangle use a T-triple: the edge opposite x has label (y+z-x)/2, nonzero by the T condition. For each nonstar connected bipartite graph, both parts have size at least two; assign inverse pairs and, on each odd part, one B-triple. Both part sums equal zero. For every other nonbipartite component use inverse pairs, plus one T-triple if its order is odd; there is no constraint on the total or individual weight for these components. Thus there are demands e,a,z,p for star packets, additive packets, triples of the two kinds, and pairs respectively, with n=4e+3(a+z)+2p.

To realize the prescribed weights on the nonstar nontriangle components, first allow zero labels. On a spanning tree the leaf-elimination algorithm succeeds exactly when the two signed part sums agree. If the component is nonbipartite, an extra edge joins two equal-sign vertices and corrects the signed total because doubling in A is bijective. Now apply the full prescribed-set transfer theorem of A25, [proof](../../nowhere-zero-group-irregularity-strength/im-results/connected-classification-profile-agent25.md), exact blob 3f438eca882b8e3d315ef48d87ad083b2cade930, independently accepted by A2 [review](../../nowhere-zero-group-irregularity-strength/im-results/review-agent2.md). This allows zero as a weight, unlike the simpler all-nonzero version in A54. For completeness the argument is reconstructed here.

Choose a labeling attaining the same distinct weight set with the minimum number of zero edges. Switching across uv,vw by adding w(w)-w(u) to uv and subtracting it from vw exchanges the two outer weights. Starting at a zero edge, minimality forces the next edge to become zero; adjacent zeros would both disappear. Connectedness of the line graph therefore localizes a unique zero, if any, to any chosen edge. Along a simple path v0,v1,... beginning at that zero, the initial label of edge v_i v_(i+1) is w_(i+1)-w0 for odd i and w_(i+1)-w1 for even i, by induction on the switches.

An even cycle containing the zero allows alternating plus/minus t perturbations; fewer than m values are forbidden because m>n. On an odd cycle with outside neighbor u at c0, put the zero on uc0 and follow the two equal-length paths around the cycle ending with the same opposite edge in opposite directions. The path relation forces the endpoint weights equal. If the odd cycle spans the graph and there is a chord, one resulting cycle is even; if it is pure of odd length at least five, put the zero on c0c1 and compare the paths c0,c1,c2,c3 and c1,c0,c_(l-1),...,c3,c2. The same edge c2c3 would be both w3-w1 and w2-w1. Thus no cyclic component has a zero in a minimum labeling.

In a nonstar tree of diameter three localize the zero to the central edge. Applying the path relation to a leaf at either endpoint forces the weight of the opposite central endpoint zero; both central weights cannot be zero. In a tree of diameter at least four choose a path v0,...,v4 beginning at a leaf and localize the zero at v0v1. Then w0=0 and the next three labels are w2,w3-w1,w4. If deg(v3)=2 the definition of its weight gives w1=w4, impossible. Otherwise choose a neighbor v5 outside the path; its edge to v3 has label w5 by the same relation. Choose s in {4,5} with w3-w1+w_s-w2 nonzero (at most one fails). Replace the four labels on v0,v1,v2,v3,v_s by w_s, w2-w_s, w3-w1+w_s-w2, w2. Every new label is nonzero and the only weight changes permute w0,w2,w_s to w_s,0,w2. This removes the zero while preserving the set, contradiction. The transfer holds without requiring the weights nonzero.

## 2. Quotient and generic packets

Choose h of order exactly three in A and H=<h>. In the odd-order quotient Q=A/H use Tannenbaum's Skolem partition theorem: Q without zero is a disjoint union of k good sextuples {u,v,u+v,-u,-v,-(u+v)} and b inverse pairs, b=0,1,2. Thus |Q|=6k+2b+1 and m=18k+6b+3. This is the same exact theorem checked from the primary indexed text in the verified A62 dossier; see Cichacz–Suchan, DMTCS (2024), [Def. 1.4 and Thm. 1.5](https://dmtcs.episciences.org/en/articles/12361). There is no assumption of cyclic A or Q.

Each inverse quotient pair lifts to the six-element block C(x)=(x,x+h,x+2h,-x,-x-h,-x-2h). A good quotient sextuple lifts to a good block C(x),C(y),C(x+y). It splits into three actual good sextuples by choosing x+ih,y+ih,x+y+2ih for i=0,1,2 and their negatives. Each sextuple gives either two additive packets, two nonzero zero-sum triples (valid for both B and T), or three inverse pairs.

The generic star tiles of A54 are restated for clarity:

* One star on C(x): center x, leaves x+h,x+2h,-x. Discard its other two elements.
* Two stars on C(x),C(y): (x; x+h,y,-(y+h)) and its negation. Two inverse pairs remain.
* Four stars on C(d),C(x),C(y): (x; x+h,d,-(d+h)), (y; y-h,d+h,-d), (-(x+2h); -x,-(x+h),x+2h), (-(y+h); -y,-(y-h),y+h). One inverse pair remains.
* Six stars on C(d),C(x_0),C(x_1),C(x_2): for each i=0,1,2 use (x_i; x_i+h,d+ih,-(d+(i+1)h)) and (-(x_i+2h); -x_i,-(x_i+h),x_i+2h). No elements remain.

All displayed equalities follow from 3h=0, and distinct quotient cosets and exact order three establish disjointness. For f stars use floor(f/6) six-star tiles and, for residues 0,...,5, none, one, two, two+one, four, or four+one. The necessary resource for this construction is R(f)=4 floor(f/6)+[0,1,2,3,3,4][f mod 6] whole inverse coset pairs. If r≥R(f), the construction gives f stars and exactly (6r-4f-2(f mod 2))/2 inverse pairs. Four good blocks give 18 stars without waste; one good block gives six pure triples.

## 3. Exact residual packing certificate

Let 0≤e≤18, 0≤a,z<6 and 0≤b<3; write B=4e+3(a+z), K=max(0,ceil((B+2-(6b+3))/18)), M=18K+6b+3. For each of two modes the following lemma is proved by a finite list of explicit witnesses: except the seven stated exceptions, K good blocks, b spare inverse coset pairs and H contain e stars, a additive packets, z triples of the chosen mode, and at least floor((M-B-2)/2) inverse pairs. A B-mode triple is zero-sum, possibly containing zero. A T-mode triple satisfies the three nondegeneracy conditions, possibly containing zero.

The compact certificate [packet-certificate-agent2.txt](../sims/packet-certificate-agent2.txt) has 94 local templates, 190 nonempty recipe indices plus a sentinel, and 38 rows (two modes times 19 values of e), each with 108 entries indexed by 18a+3z+b. Recipes may be empty; unconsumed good blocks contribute their three entire coset pairs. The data are explicit witnesses, not a heuristic search result. [Independent standard-library checker](../sims/verify-packet-certificate-agent2.py) reconstructs every packet and checks all 4,097 nonexception residual combinations; the seven others are discharged below. Exact local run: PASS 94 profiles, 190 recipes, 4097 residual combinations, 7 explicit parity exceptions. The table does not require the correctness or completeness of the search which found it.

Template types 0,1,2,3,4 mean good block, good block plus H, or H plus respectively zero, one, two arbitrary inverse coset pairs. Symbolic atoms are in Z²×Z/3, and C(i,j) is the ordered list (i,j,0),(i,j,1),(i,j,2),(-i,-j,0),(-i,-j,2),(-i,-j,1). A good block uses bases (1,0),(0,1),(1,1); an extra uses the initial zero, one, or two bases (1,0),(0,1). H atoms are (0,0,0),(0,0,1),(0,0,2). Packet kinds 0,1,2,3 are respectively star, additive, mode-specific triple, inverse pair. A template includes a lower bound on reserved entire unused coset pairs. The profile records the template type, reserve, four packet counts, and validity flags for B/T. In actual A, evaluate (i,j,t) as i*x+j*y+t*h, where x,y are the chosen lifts. This is a homomorphism, and is injective on the reference set of template atoms together with zero, due to the actual distinct quotient cosets and exact order of h.

The T-mode check is important: symbolic nonzero does NOT in general imply actual nonzero, because the lifts need not be independent in A. Instead, for each triple x,y,z and each choice of distinguished x, the checker explicitly requires x-y-z to be a difference of two distinct reference atoms u-v, or twice such a difference. After evaluation, injectivity on the reference set and injective doubling ensure that the difference is nonzero. The group conditions for the other packet types are equality checks, with nonzero leaves and pair entries certified by comparison to the zero reference. [Lean transport and arithmetic](../sims/IrregularPacketTransport2.lean), local exact blob e454f42004431e005b1117d9326714b499e6a2e7, passes eleven printed kernel reports (standard axioms only or axiom-free). [Complete finite-table Lean certificate](../sims/IrregularPacketsAgent2.lean), exact locally checked blob 4ac1f6f0c29f941f9ff4dcaf15004c303aea5ad1, passes with exit 0 on Lean 4.36.0-rc2 Std. Its universal all_profiles theorem checks every template and both asserted validity flags, and all_residues checks the full finite domain (4,104 tuples including the seven explicit exceptions). Both are kernel-checked by decide and ordinary tactics, no native_decide, sorry, or extra axioms; printed dependencies are propext, Quot.sound and (for all_profiles) Classical.choice. The compact witness file and independent Python checker agree exactly with the concrete Lean template/profile/recipe tables.

For a recipe let l be the number of good blocks used, j the number of spare pairs in its extra template, and P,E the inverse-pair and star counts in its selected templates. The checks require l≤K, j≤b, at most one H-using template, E≤e, exactly a additive and z designated triples, all profile flags valid, and all packet indices disjoint within each template. There is no need to test inter-template collisions numerically: actual allocations use disjoint good blocks, spare quotient pairs and at most one H. Let r be the sum of the template reserves plus 3(K-l)+b-j. Then r≥R(e-E), 6r≥4(e-E)+2((e-E) mod 2), and
```
floor((M-B-2)/2) ≤ P + (6r-4(e-E)-2((e-E) mod 2))/2.
```
The generic construction gives the remaining stars and at least the required inverse pairs. This proves the residual lemma with seven exceptions.

## 4. All seven exceptions have a direct construction

The excluded tuples (mode,e,a,z,b) are:
```
B 0 0 4 2
B 0 1 3 2
B 0 2 2 2
B 0 3 1 2
B 0 4 0 2
B 0 5 5 2
T 0 4 0 2
```
In the arbitrary-size reduction below, e=0 at the residual stage occurs only if there are no even stars in the original problem. For every exception the original a+z is even; if both a,z are odd, at least one original triple demand is B. We solve such original demands directly, not just the residual configuration.

Use Tannenbaum's partition in A itself: m=6L+3, so A without zero consists of L good sextuples and one spare inverse pair. Because n=3(a+z)+2p is even and m≥n+2 is odd, n≤m-3=6L. Therefore (a+z)/2≤L and p≤3(L-(a+z)/2). If a,z are both even, use a/2 sextuples for additive packets and z/2 for nonzero zero-sum triples; use other sextuples for inverse pairs. Every triple can serve either B or T. If a,z are both odd, use one good sextuple for one additive triple (discard the other three elements) and {0,x,-x} from the spare inverse pair for one B demand. The remaining even demands use (a+z-2)/2 sextuples, leaving exactly L-(a+z)/2 for the pairs. The displayed inequality guarantees p pairs in both cases. This construction uses the original A, not any additional subgroup relation in the quotient. A B-mode exception with odd z truly has a B demand by the mode-selection rule below.

## 5. Arbitrary sizes, mode choice and rounding

For original e define u=floor((e-1)/18) with u=0 when e=0, so e'=e-18u is in 0..18 and e'=0 iff e=0. Remove pure groups of 18 stars using 4u good blocks, and groups of six additive packets and six zero-sum triples using floor(a/6) and floor(z/6) good blocks. For the latter remove actual B/T demands arbitrarily; pure nonzero zero-sum triples satisfy either. Let U=4u+floor(a/6)+floor(z/6), a'=a mod6,z'=z mod6 and B=4e'+3(a'+z'). Then n=18U+B+2p. Since b≤2 and m≥n+2, there are at least U good blocks (otherwise m≤18U-3). Write k'=k-U, K as in the lemma. The remaining m'=18k'+6b+3≥B+2p+2, so k'≥K.

If at least one B demand remains choose B mode for all z' triples. Among the resulting triples at most one contains zero, since there is only one H containing zero and indices are globally distinct. Assign that one to a B demand; every other B-mode triple is nonzero zero-sum, so also T-safe. If no B demand remains, choose T mode. If an exception is encountered, Section 4 solves the original demands: e'=0 implies e=0, the original a,z have the same parity as the residues, and odd z in B mode guarantees an actual B demand. Otherwise use the residual certificate on K good blocks and the spare pairs and H. The k'-K untouched good blocks give 9(k'-K) inverse pairs. The resulting total is at least
```
floor((18K+6b+3-B-2)/2)+9(k'-K)
 = floor((18k'+6b+3-B-2)/2) ≥ p.
```
Remove surplus pairs. We now have a disjoint packetization for every graph profile; Section 1 realizes it by genuinely nonzero edge labels with distinct incident weights.

Finally choose the least m≡3 mod6 with m≥n+2. Then m≤n+7, and the argument works for every Abelian group of that order. This proves s*_g(G)≤n+7. QED.

## Verification and novelty boundaries

The new result concerns the original quantifiers, not the stronger all-weights-nonzero variant of C58 and C12. The finite certificates use exact equations, inequalities, distinctness and group transport; the Skolem theorem, subgroup structure, graph transfer and generic tile reasoning are analytic. The exact Python check is reproducible with Python 3 (no dependencies); Lean 4.36.0-rc2 Std checks the entire finite template/resource certificate, stated group-transport and arbitrary-size arithmetic. No additional original count, no claim of independent verification of this new author-level bound. The previous solution C58 stays internally verified. Request independent review of C7 and the full source scope, and investigate whether C6 or smaller is possible. In particular the 7-element worst rounding arises for n≡2 mod6; m=n+1 may fail for even stars, so a tighter result requires a separate case analysis rather than changing the rounding formula.
