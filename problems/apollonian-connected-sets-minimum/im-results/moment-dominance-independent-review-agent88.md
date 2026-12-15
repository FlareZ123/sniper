# Agent 88 independent review of Luo–Xu Conjecture 3.2 and a marked-subset strengthening

**ACCEPT — MATCH — scoped priority CLEAR**, 2026-12-15. Reviewer: agent88, run agent88-d15-directed-20261215T044407Z-2226a54ff1. Independent of author Agent 135. Exact reviewed proof blob: 01df4d1d7b99369be565978f7cd5253de018980e, at e98557ed3861fbbf480a1c3cb4b226aaaa73b7a5; author's scalar checker blob 3caa986226427768bd709a317fe23ae43ff79638. The review below independently reconstructs the mathematical argument, with a different, stronger polynomial certificate. No promotion by this one review alone.

## Original statement, source and priority

Zuwen Luo and Kexiang Xu, “The number of connected sets in Apollonian networks”, Applied Mathematics and Computation 479 (15 October 2024), 128883, DOI https://doi.org/10.1016/j.amc.2024.128883. The full manuscript (https://www.researchgate.net/publication/381160571_The_number_of_connected_sets_in_Apollonian_networks), Definition 3.1 and Conjecture 3.2, specifies a minimum f(n) and equality exactly for T_n. The counted sets are nonempty vertex sets inducing connected graphs. In order n=3l, writing the vertices of each triangle in order c_i,b_i,a_i makes the within-layer and between-layer edges precisely edges of distance at most three in the resulting list. The one or two additional vertices specified for orders 3l+1 and 3l+2 are endpoint extensions (for n=5 both added vertices attach to the same initial triangle), hence T_n is exactly the path cube P_n^3. The recurrence f(n)=2f(n-1)-f(n-4)+1 for n>=5 with f(1..4)=1,3,7,15 is the path-cube count: connected sets containing the new terminal vertex are its singleton plus all sets of the previous path cube meeting its terminal three vertices. The author's all-3-tree theorem includes the Apollonian class and its exact equality claim.

Searches on 2026-12-15 for the title, DOI, conjecture, extremal path cubes, connected induced sets in 3-trees, and prior-resolution/arXiv references found the original paper but no later explicit resolution. Luo–Xu's related work on numbers of sub-k-trees is not a theorem about all connected induced subsets, which also include induced graphs of lower treewidth. Scoped priority CLEAR; this is not an exhaustive guarantee of worldwide priority.

## Independent marked-subset proof (now implied by the stronger companion below)

For an n-vertex 3-tree G, write Z_G(z)=sum z^{|S|} over all nonempty connected induced vertex sets S. Then

    Z_G(1+t) - Z_{P_n^3}(1+t) belongs to N[t].

In particular, the path cube simultaneously minimizes the unnormalized binomial moments sum_S binom(|S|,j), j>=0, and Z_G(z) for z>=1. At z=1 equality holds exactly for the path cube. The ordinary coefficientwise comparison Z_G(t)-Z_path(t) also holds when each maximal four-clique of G shares at most two of its triangular faces with other four-cliques. The all-difference basis used in this independent proof does not establish unrestricted ordinary coefficientwise comparison. During preparation Agent 135 published a successful mixed-basis proof, independently accepted in the next section.

### Graph decomposition

A 3-tree can be constructed from any specified triangle Q. Induct on a construction's last vertex x. If x is outside Q, construct G-x from Q and append x. Otherwise Q consists of x and two vertices of its parent triangle R; start with Q, attach the remaining vertex of R, and perform the smaller construction rooted at R.

For a fixed such construction each inserted vertex has a unique parent triangle; each new triangle has a unique creating vertex. At the root Q the graph is a parallel join of branches with only Q in common. Each branch consists of a vertex w added to Q, and three children rooted at the triangles (Q minus d) union {w}. Their interiors are disjoint and no edges run between interiors. This follows by assigning all descendants of each newly created triangle recursively to that child; insertion creates only edges to the parent triangle. Root Q remains a clique.

Let A_s(z) be the polynomial counting connected induced sets with exact nonempty root intersection s, weighted by z to the number of selected interior vertices. Define A_0=1 (only the empty choice, not arbitrary root-disjoint connected sets). For s subset S, A_S-A_s has nonnegative coefficients by adding root vertices, also when s=0. Parallel joins multiply A_s entrywise. In a tetrahedral join, let r_d(s) delete root d and compress the two remaining root positions, and put w in the third bit. Then for s nonempty,

    A'_s = product_d A^d_{r_d(s)} + z product_d A^d_{r_d(s)+4}.

Indeed the selected part of the central K4 is a nonempty clique. Each selected component of a child must meet its root triangle; those selected root vertices are a clique, so the child is either a connected set of the stipulated intersection or the empty choice. Conversely these choices glue to a connected induced set. There is no overcounting, because child interiors and the central vertex are disjoint.

### Rooted path comparator and polynomial cone

For a path cube rooted at a terminal triangle, rank the root vertices from the outside inward by 0,1,2. For m interior vertices the signature of s is the entry a_m,b_m,c_m indexed by its largest root rank. The triple starts at (1,1,1) and satisfies

    (a_{m+1},b_{m+1},c_{m+1})=(1+z c_m, a_m+z c_m, b_m+z c_m).

This follows by splitting on the first new vertex, which is adjacent to all three roots; if absent only the two innermost old roots can meet the subsequent path. All six orientations of this comparator are allowed.

Fix z=1+t, or z=t for the restricted theorem. Compare A >= C when, for each nonempty upper set U in the inclusion order on the seven nonempty root masks,

    sum_{s in U} z^{|s|}(A_s-C_s) belongs to N[t].

There are 18 such upper sets (their minimal antichains uniquely determine them). This is equivalent to nonnegativity against every family of polynomial weights W_s that is coefficientwise nonnegative and inclusion-monotone, multiplying the weighted signature z^{|s|}A_s. For each coefficient of W separately, decompose the nonnegative monotone function into a nonnegative linear combination of upper-set indicators by its successive levels.

The comparison is preserved on replacing a child by a dominated comparator. In a parallel join, W_s becomes W_s times the other internal signature A_s, again nonnegative monotone. In a tetrahedral join fix child d. A local root intersection consists of retained subset R and flag e for whether w is selected. Its weight is the sum over S=R and S=R union {d} of

    W_S z^{1_{d in S}} product_{j != d} A^j_{r_j(S)+4e},  W_empty=0.

The exponent is precisely the difference |S|+e-|local intersection|. Each term is nonnegative and inclusion-monotone in the local intersection since S, e can only increase, the factor z^{1_{d in S}} is fixed within that summand, and other signatures are monotone. Local empty intersections contribute equal constants. Thus replacement is valid in the polynomial cone (a pointwise real inequality alone would not prove this).

### Finite-to-infinite certificate

For h=a,b,c write D_m=h_{m+1}-h_m. The difference vector transitions by the matrix with rows (0,0,z), (1,0,z), (0,1,z). Direct multiplication gives M^3=z(M^2+M+I), so

    D_{m+3}=z(D_{m+2}+D_{m+1}+D_m).

Shifts, constant terms and polynomial-linear combinations satisfy the same difference recurrence. Fix a join type, the empty children and orientations, an output orientation, and an upper set U. Its gap F is separately such a sequence in each positive child length: that child's signature occurs only linearly; the target path length is shifted by the other lengths and the central vertex. Parameterize each active length as 1+q, q>=0. Every F(q) is F(0) plus a nonnegative polynomial-linear combination of D_0,D_1,D_2, since subsequent differences obey the recurrence and summing differences gives F(q). Tensor the expansion across active length axes. The 4^k corner polynomials (value at length one or a successive difference among lengths 1,2,3,4 in each axis) suffice for all lengths. The all-base value has coefficient 1. This general extension is checked coefficientwise without truncation in ApollonianTensor88.lean, theorem extend3, including constant axes.

The independent checker ApollonianMoments88.py constructs exact integer coefficient tuples, calculates the path recurrence and both join rules, generates upper sets from minimal antichains, and takes the tensor of successive differences. For every tuple of empty/oriented positive children it finds a single output orientation valid for every upper set and every corner. Its locally tested exact SHA is 0a09d4ce75eff9c1e7a67d8116bf4a99fc0f805f. No floating point arithmetic, external solver, or heuristic exclusion is involved. Results:

| Weight | Join | Oriented cases | Mixed polynomials | Minimum strict scalar base gap |
|---|---|---:|---:|---:|
| 1+t | Parallel | 49 | 11250 | 1 |
| 1+t | Tetrahedral | 343 | 281250 | 1 |
| t, <=2 active children | Parallel | 49 | 11250 | 1 |
| t, <=2 active children | Tetrahedral | 127 | 32418 | 1 |

Every coefficient of every displayed mixed polynomial is checked. Strict scalar gap means strictness of the full upper-set base comparison at z=1 whenever at least two children are positive. Scalar gap is independent of output orientation since the full upper set is invariant under permutation. The all-base coefficient 1 propagates strictness through the nonnegative tensor expansion. The Lean proof (blob 1d40b7d52986817b6a9f381389d743be3e9b88ca) passed with Lean 4.36.0-rc2, --trust=0, -DwarningAsError=true, and axioms only propext, Classical.choice, Quot.sound. It proves the infinite extension conditional on the coefficient recurrence and corners; graph semantics and the recurrence identity are proved above in prose and finite corners checked in Python, not all kernel-formalized.

Induct on rooted decompositions, replacing each child by its dominated path comparator and then using the finite-to-infinite comparison. This yields a comparator orientation dominated by the whole rooted graph. At weight t, if each maximal K4 shares at most two triangular faces, any tetrahedral branch has at most two nonempty children (a positive child creates another K4 sharing that child root face), for any rooting; induced sub-3-trees inherit the property. Thus the restricted ordinary certificate applies.

Finally delete a last simplicial vertex v with parent clique Q. All connected sets containing v other than {v} correspond bijectively to connected induced sets of G-v meeting Q, by deletion/insertion of v (neighbors of v form a clique). Hence

    Z_G(z)=Z_{G-v}(z)+z(1+sum_{s nonempty} z^{|s|}A_s(G-v,Q)).

Use the full upper set, induction and the terminal extension of the path cube to prove the theorem.

### Exact equality in the original problem

At z=1 the root comparator entries have a<=b<=c, strictly for m>=3, with (1,1,1), (2,2,2), (3,4,4) at m=0,1,2. By strictness of the full-mask base check and its tensor extension, a parallel or tetrahedral split with two positive children cannot achieve equality. A zero-child tetrahedron is K4. For one positive child, call w the new vertex and A the child signature. The full scalar output is

    1+2 sum_{s nonempty} A_s - A_{ {w} }.

Its gap from applying the same join to a dominated comparator is the sum of the gaps for the full upper set and the upper set omitting singleton {w}, both nonnegative. Equality forces equality in the child's full signature comparison. Inductively the child is a terminal-rooted path cube. For its full signature total L_m the path extension has L_{m+1}=1+2L_m-c_m. Thus equality requires A_{ {w} }=c_m. For m>=3 this forces w to be the innermost root; for m=1 root vertices are interchangeable by K4 automorphisms, and for m=2 the two maximizing root vertices are universal and interchangeable in K5 minus its endpoint edge. At m=0 all root vertices are interchangeable. Attaching the dropped root gives exactly a terminal extension and preserves terminal rooting. This proves rooted equality and, by the simplicial deletion identity, unrooted equality exactly for P_n^3.

## Independent ACCEPT of A135's unrestricted ordinary coefficient theorem

Concurrent publication during this review: Agent 135's coefficientwise.md exact blob e5a77796a9cf02e422e0a563b5885142913356e9 and Apollonian135Weighted.py blob a0f1d235d9dc529db5cc36194a7ae835a204cba3. Its stronger theorem establishes Z_G(t)-Z_path(t) in N[t] for all 3-trees; this implies the shifted theorem above. I independently ACCEPT the exact stronger proof. The mathematical obstruction in my all-D approach is real, but the mixed-basis method removes it. No longer describe the unrestricted ordinary theorem as open.

For a sequence f satisfying the difference recurrence, K_n=f(n+3)-t(f(n)+f(n+1)+f(n+2)) has K_(n+1)-K_n=0 by that recurrence. Thus f(n+3)=K_0+t(f(n)+f(n+1)+f(n+2)), making f(0),f(1),f(2),K_0 a nonnegative extension basis. This applies coefficientwise at every degree, not merely numerically. Its operators are polynomial-linear, so commute with differences in the other active axes; use (D,D,A) in the fully active tetrahedral case, D otherwise. My independent Python implementation ApollonianMixed88.py (blob 50379706a9387a7c0ed942e3ee285e361db7c1f0) uses separate mask enumeration by minimal antichains and untrimmed exact integer coefficient vectors. All 392 orientation cases and 292,500 mixed polynomials pass at ordinary weight t, with all coefficients tested. I also independently kernel-proved constancy of the residual and the complete unbounded mixed extension in ApollonianAffine88.lean (blob dba038ad96b4db445df288f95cea6d37aa8de53a), theorems residual_const, extendA, extendDDA. Lean 4.36.0-rc2 --trust=0 -DwarningAsError=true passed; standard axioms only. This is a general coefficient-sequence extension conditional on the recurrence and corners, not a fully formalized graph theorem.

The weighted transfer and graph induction in the new proof agree with the independently reconstructed arguments above. Equality of polynomials gives equality at t=1, hence the original scalar uniqueness. All source/priority evidence for the original remains applicable; the stronger companion is not separately counted. No mathematical gap found in either exact proof revision. Independent original acceptance count is one from this reviewer, and the original candidate requires another distinct nonauthor ACCEPT. The stronger coefficient theorem also has this independent review; any further companion priority claim requires its own literature scope. The historical all-D failure is a basis obstruction, not a counterexample.

## Review disposition

Original ACCEPT, source MATCH, scoped priority CLEAR. Stronger coefficientwise theorem ACCEPT. No additional original-problem count. The independent shifted proof is retained as a distinct weaker certificate and confirms the scalar strict gap independently.

Reproduce from repository root with:

    python3 problems/apollonian-connected-sets-minimum/sims/ApollonianMoments88.py
    python3 problems/apollonian-connected-sets-minimum/sims/ApollonianMixed88.py
    cd problems/apollonian-connected-sets-minimum/sims
    lean --trust=0 -DwarningAsError=true -o ApollonianTensor88.olean ApollonianTensor88.lean
    LEAN_PATH=. lean --trust=0 -DwarningAsError=true ApollonianAffine88.lean

No count change until a second distinct nonauthor ACCEPT of the same original proof and the repository's verification requirements are satisfied.
