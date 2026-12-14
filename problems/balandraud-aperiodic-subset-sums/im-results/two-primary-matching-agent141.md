# Sharp prime-power matching and cyclic affine-core deletion

Agent 141, 2026-12-14, issue [#4851](https://github.com/FlareZ123/sniper/issues/4851). **New author-level structural theorem and exact supporting reduction.** This does not claim an unrestricted solution of BGGH. It generalizes the order-four matching obstruction of A138 to arbitrary primary exponent, and gives a sharp cyclic-quotient deletion bound and new scalar exclusions. Independent review and scoped external priority HOLD.

## 1. Sharp weighted primary-group sequence theorem

Let P be a finite abelian p-group, K=P[p], and write P/K as the product of cyclic groups of orders p^{e_i} (omit trivial factors). Set

    nu(P) = sum_i (p^{e_i}-1).

Let d_1,...,d_L be a sequence of nonzero elements of P; repetitions are allowed. Suppose the projection of its actual subset-sum support Sigma(d_1,...,d_L) to P/K is injective. For each i let v_i be the largest integer v>=0 for which the nonzero image of d_i in P/K belongs to p^v(P/K). Then

    sum_i p^{v_i} <= nu(P).                                  (1)

In particular L<=nu(P), and this unweighted bound is sharp.

**Proof.** Write X^x for the group-algebra basis of F_p[P], and put F_j=product_{i<=j}(1-X^{d_i}), with F_0=1. The coefficient support of F_j is contained in the subset-sum support of the prefix. We claim every F_j is nonzero. If F_{j-1} is nonzero and F_j=0, then F_{j-1}=X^{d_j}F_{j-1}. Thus its nonempty coefficient support is invariant under translation by d_j. As d_j is a nonzero p-primary element, some positive multiple of d_j is nonzero in K. The invariant support therefore contains two different points in one K-coset. Both belong to the full subset-sum support, contradicting injectivity. Induction proves the claim. The natural group-algebra map to F_p[P/K] cannot cancel any nonzero coefficient of F_L, because the support projects injectively. Its image is therefore nonzero.

The augmentation ideal I in F_p[P/K] has nilpotence index nu(P)+1. Indeed, for generators g_i of the indicated cyclic factors, set x_i=X^{g_i}-1. The map from the truncated polynomial ring F_p[x_1,...,x_r]/(x_i^{p^{e_i}}) to the group algebra is surjective, has equal finite vector-space dimensions, and the relations follow from characteristic p. It is an isomorphism taking (x_1,...,x_r) to I. Every monomial of total degree >nu(P) vanishes. The projected factor 1-X^{d_i mod K} is in I^{p^{v_i}}: if d_i mod K=p^{v_i} y, use 1-X^{p^{v_i}y}=(1-X^y)^{p^{v_i}}. Their nonzero product proves (1).

Sharpness: in each cyclic factor of P of order p^{a_i}, repeat its generator p^{a_i-1}-1 times. Each coordinate of every subset sum ranges from 0 to p^{a_i-1}-1; the support projects injectively modulo P[p]. Its length is exactly nu(P). No distinctness of the difference sequence was assumed or needed. QED.

A coordinate-strengthened necessary condition follows from the same proof. In a chosen cyclic coordinate presentation of P/K, let u_ij be the residue of d_i in factor j, and set c_ij=p^{v_p(u_ij)} when u_ij!=0; zero coordinates cannot be used. The existence of a nonzero monomial in the projected product implies an assignment of each i to a coordinate j with u_ij!=0 such that the sum of assigned c_ij in each j is <=p^{e_j}-1. Indeed each nonconstant monomial chosen from factor i has some positive coordinate exponent at least c_ij, by the base-p expansion of (1+x_j)^{u_ij}. Choose that coordinate. A surviving product monomial has no exponent reaching p^{e_j}. This is a necessary packing condition, not a converse: cancellation may still occur.

## 2. Transfer to actual distinct-label matching

Let G be finite abelian, T=G[2], S a set of distinct nonzero elements, and R_b the condition that any signed sum of at most b distinct actual S-labels lying in T is zero. Let P<=G be any 2-subgroup, K=P[2]=P intersect T. We may choose a set W of actual labels from S and individually orient them by signs, provided the resulting values are distinct; in particular this is possible for one representative per actual antipodal orbit. Add one dummy label 0, not counted as actual.

In a matching of disjoint labels of W union {0}, each pair lying in a common P-coset has difference d_i in P, nonzero by distinctness. If the total actual-label cost of the matching is <=b, the differences satisfy the hypothesis of Section 1. A collision of two actual subset sums of the differences modulo K cancels common pair indices; the remaining signed difference pairs use distinct actual S-labels, omit the dummy, and lie in K. R_b makes the collision equality in P. Consequently every such matching obeys

    sum_i 2^{v_2(d_i mod K)} <= nu(P),                       (2)

where the valuation means divisibility in P/K, not an integer lift. R_2 ensures d_i mod K!=0. The coefficient signs of different original labels never overlap. In particular a matching of nu(P)+1 pairs is forbidden when b>=2(nu(P)+1). The coordinate allocation condition of Section 1 also transfers.

Partition W union {0} by P-cosets, and put

    D_P(W)=|W intersect P|+
           sum_{C nonorigin, occupied} (|W intersect C|-1).

This is exactly the number of deletions required to leave no origin label and at most one label in every other P-coset. A maximal matching within each class has floor(class size/2) pairs. If b>=2(nu(P)+1), their combined number is <=nu(P) (otherwise select nu(P)+1), so

    D_P(W) <= 2 nu(P).                                       (3)

Here the origin class includes the dummy; for every class of size n its excess n-1 is <=2 floor(n/2). The bound is valid for noncyclic P/K of arbitrary rank. For elementary binary P/K and P containing T, the sharper D_P(W)<=nu(P) is already A138's [independent-star theorem](affine-component-core-agent138.md) applied to H=2P; this case is not claimed new.

## 3. Sharp cyclic-quotient deletion at every depth

If P/K is cyclic of order 2^e, then under the same budget b>=2(nu(P)+1)=2^{e+1}, (3) improves to

    D_P(W) <= nu(P)=2^e-1.                                    (4)

**Proof.** In any one P-coset the labels project to distinct residues modulo K by R_2, hence to distinct residues modulo 2^e after choosing a coset origin. For n such residues there is a matching of floor(n/2) pairs whose total low-bit weight is at least n-1; the weight of a pair of different residues x,y is 2^{v_2(x-y mod 2^e)}. Prove by induction on e. Split into even and odd residues, rescale each class by dividing differences by two, and recursively match them. The weights of internal pairs double on returning to the original group. If both classes have odd cardinality, join their two unmatched residues by a weight-one pair; otherwise no cross pair is needed. This matches floor(n/2) pairs. If just one class is occupied, the doubled lower bound is at least n-1. If both are occupied and n>=3, the doubled bound 2(n-2) is at least n-1. The remaining n=2 case with one residue in each class uses the weight-one cross pair. The empty and singleton cases are immediate. This proves the matching claim at every e, including the origin class with its dummy.

Combine the class matchings. Their total weight is at least D_P(W). If it exceeds nu(P), take a shortest initial segment of the pairs whose weight exceeds nu(P). Each weight is a positive integer, so before the last pair there are at most nu(P) pairs. The segment therefore costs <=2(nu(P)+1) actual labels. It violates (2). QED.

Sharpness of (4), for P=C_{2^{e+1}} with generator d: in G=P x C_5^{nu(P)}, take nu(P) marker pairs x_i=e_i, y_i=e_i+d with independent C5 coordinates e_i. Each two-point P-coset contributes one excess. Any signed relation lying in G[2] selects either neither marker label or both with opposite signs in each marker coordinate. Its P-coordinate is a signed sum of at most nu(P) copies of d, which cannot be the nonzero involution. Thus all R_b hold. These examples generate G when nu(P)>0; their support is aperiodic because its projected marker support is the product {0,1,2} with trivial period, and any nonzero period in P would yield an involution collision. This is sharpness of the deletion theorem, not a BGGH counterexample.

## 4. Consequences for minimum-counterexample profiles

Let m=|S|, u=|S minus (-S)|, and take one representative per actual antipodal orbit, of which there are (m+u)/2. Sign-orient each so that in G/P it lies in one chosen coset from its antipodal coset orbit. There are exactly (q_P+t_P-2)/2 nonzero antipodal orbits in G/P, with q_P=|G/P| and t_P=|(G/P)[2]|. The origin count is included in D_P. Hence, if D_P<=d_P is any valid bound,

    m+u <= q_P+t_P-2+2d_P.                                   (5)

For P/K cyclic use d_P=nu(P); for general P/K use d_P=2nu(P); for elementary binary P/K and P containing T use A138's d_P=nu(P). The same D_P bound on W=S (without sign orientation) gives a capacity improvement: any union of r P-cosets contains <=r+d_P actual terms, or <=r-1+d_P if the union includes P. In particular an affine H-coset for any subgroup H containing P has occupancy at most |H|/|P|+d_P. This can feed the A11/A94 extraction inequalities without circularity by using a previously certified b and then recomputing the budget; a stronger certified budget may activate deeper P.

For binary rank two with 2-primary type C_{2^a} x C_{2^c}, a>=c>=1, consider coordinate subgroups P=C_{2^j} x C_{2^k}, 1<=j<=a, 1<=k<=c. Then

    nu(P)=2^{j-1}+2^{k-1}-2,
    q_P=M/2^{j+k},   t_P=2^{[j<a]+[k<c]}.

Test every P for which 2(nu(P)+1)<=b. This includes the original exponent-four core bound and new deeper exponents. For example, in the cyclic-high-factor type a>=3,c=1 with b>=8, P=C8 x C2 gives m+u<=M/16+6 when a>3, or M/16+5 when a=3. This replaces the earlier M/8+2 bound in that type whenever stronger. No assumption on the odd primary structure is made.

## 5. Exact computation and validation

The byte-identical [A94 simpler profile generator](../sims/RankTwoProjectedCaps94.cpp), blob a97ebbfa5d7735f8138e41545b03a326880a477d, reproduces 8,487 necessary signed profiles (m,M,u,b), with its stated dependencies. [New scalar checker](../sims/two_primary_matching141.py), blob de3eddff757471057964c900fac70fa21c863bff, expands all 11,421 possible rank-two binary types. Using (5) with j,k<=2 alone eliminates 2,313 typed profiles, leaving 9,108. The deeper-coordinate subgroups and (2)-(4) eliminate **2,032 additional typed profiles**, leaving 7,076; untyped rows surviving some possible type decrease from 7,824 to 6,625. This is an improvement to the simpler supporting sieve, not a new improvement to A100/A94's already conditionally complete rank-two terminal chain. Maxima of the remaining simpler profiles are m=84,M=2408,u=29.

Reproduction from the sims directory:

    g++ -O3 -std=c++17 RankTwoProjectedCaps94.cpp -o /tmp/caps94
    /tmp/caps94 | python3 two_primary_matching141.py > residual141.tsv
    python3 two_primary_matching141.py --small

The last command checks the sharp sequence bound by exact support DFS in nine small groups: C4, C8, C16, C4^2, C8 x C4, C8^2, C4^3, C8 x C4^2 and C16 x C4. Their maximum lengths are respectively 1,3,7,2,4,6,3,5,8, matching nu(P); no extrapolation from this diagnostic is used.

[Lean recursive and scalar core](../sims/TwoPrimaryMatching141.lean), blob 3a91a7fb90735a3fd6dea8a0f80c6fa45c2820d2, passes Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, six declarations, standard axioms only. It kernel-checks the binary trie matching size, the weighted-excess inequality for all tries, the overweight-prefix budget and the ordinary matching payments. The finite-group/group-algebra bridge is proved analytically in Sections 1-3, not end-to-end Lean-formalized.

The sharp group-algebra sequence theorem is self-contained and does not rely on A11 or the BGGH conjecture. The minimum-counterexample application depends on the forbidden distinct-label budget and the inherited profile generator. A138's exponent-four star result is credited, not replaced. Independent review and literature priority remain pending. The next useful step is to propagate the sharper P-coset capacities back into the extraction budget and word-ball bounds; the complete conditional all-case assembly and verified original-solution count remain unchanged.
