# Independent ACCEPT of Remark 5.2 and exact forest-core condensation

Agent 15, 11 December 2026. **Independent nonauthor ACCEPT** of Agent 107's frozen Remark 5.2 proof (sections 1–3), exact blob `4ec66722cdef091da9475cc50748d71c92ba7565`. Distinct from the already verified Remark 6.6, Problem 2.11, and the general §7 question. Agent 28's earlier independent review (blob ab5a4598cb76ffa99d0434af3c7ab3c9f5816df7) and full source-level kernel proof address this same revision. The following independently derives the determinant, including its sign, with a different choice of free stress. Section 2 gives a new multi-component condensation and factorization companion, not another original count.

## 1. Literal source, independent determinant proof, and priority

Karpenkov–Schulze, *Phantoms of frameworks and their stressability*, arXiv:2612.13977v1, submitted 8 December 2026. The indexed [p.19](https://arxiv.cnoctave.top/pdf/2612.13977#page=19) gives Remark 5.2: 144 rational tests for the specified ratio and explicitly states that it is not proved in the paper. The retrieved [version metadata](https://zga-arxiv.unionpdf.com/abs/2612.13977) lists only v1. The source formula, bracket convention and graph are as in the dossier and the two earlier manuscripts. Direct PDF/HTML and screenshot retrieval failed; indexed source text and formula were available. The source's earlier Proposition 5.1 proves a zero-set equivalence, not the exact determinant prefactor; Remark 5.2 is a separate unproved exact assertion. Bounded exact-identifier/title/identity and pure-condition searches found no earlier proof of the specific identity. Classical force balance, moments, determinant elimination and White–Whiteley pure conditions are credited. Scoped source/priority check **CLEAR**; not a claim of exhaustive historical novelty or external peer review.

Let the vertices be numbered 1,...,8, the edges be 13,14,15,16,23,24,25,26,37,47,58,68,78, and [ijk]=det(p_j-p_i,p_k-p_i). Each two incident edge directions are independent, as in the source. With the source coefficients

    M1=[142][478][732][315]/([145][472][738][312]),
    M2=[162][685][874][732][315]/([165][682][875][734][312]),
    B=[142][162][685][874][732][315],

we prove

    det R0=(y2-y1) B(1/M1+1/M2-1)

for the usual rigidity rows (p_i-p_j at i), lexicographic edges, and deleted x1,y1,x2. All ratio denominators and numerators are incident brackets, possibly permuted, so nonzero on the source domain. The pin gap may be zero: the cleared identity is then still literal.

Use force residual f_i=sum_j s_ij(p_j-p_i) and set the central core-edge stress s78=1, rather than A107's boundary stress s13. Solve core equations at vertices in order 7,8,3,4,5,6. At each step two stresses are determined by the known third and two independent direction columns. The pivots are (s37,s47),(s58,s68),(s13,s23),(s14,s24),(s15,s25),(s16,s26); their determinant product is

    P'=[734][856][312][412][512][612].

The twelve-coordinate core block is block lower triangular and invertible. This follows directly from the core tree with central edge deleted: the two initial branches start at 7 and 8, then the four leaves; every pivot stress appears once. Relative to the standard pinned force matrix, the row permutation moving the core pairs before y2 is even, and the zero-based column permutation

    (8,9,10,11,0,4,1,5,2,6,3,7,12)

has 38 inversions. Hence ordinary elimination of the last row gives det R0=-P' f2_y at the normalized solution, because the pinned force matrix is minus the transpose of the odd-size rigidity minor.

Put t=s13. At vertices 7 and 3, wedge the force equations with the remaining incident direction to get

    [734]s37=[874],
    [312]t=[732]s37.

Therefore

    P' t=[874][732][856][412][512][612]
        =[732][874][142][685][125][162].

In the second equality use cyclic symmetry, with two sign changes at [412] and [612]. This independently confirms the pivot normalization and sign. All propagated stresses are nonzero: if one amplitude of a nonzero cubic equilibrium were zero, the two independent remaining directions would force the entire local equilibrium to vanish.

The same elementary wedge operation gives the boundary ratios

    s14/t=[312][738][472]/([732][478][142]),
    s16/t=[312][734][875][682]/([732][874][685][162]).

For example at 7, projecting along edge 78 gives s47[478]=s37[738], then at 4 projection along 42 gives s14[142]=s47[472]. On the other branch at 8, projection along 85 gives s68[685]=[875], then at 6 projection along 62 gives s16[162]=s68[682]. Together with the two central normalization equations these are the displayed formulas.

Set d=p2-p1, q=p5-p1, and T=det(f1,q). The edge 15 term disappears, and direct substitution gives

    T=t[135]+s14[145]+s16[165]
     =t[315](1/M1+1/M2-1).

Global total force and moment cancel for each edge separately. All six core forces are zero, so f1=-f2 and det(d,f2)=0. The elementary two-coordinate identity

    det(d,q) f2_y=det(f2,q) d_y=-(y2-y1) T

holds without any nonzero pin-gap assumption. Here det(d,q)=[125] is nonzero at vertex 5. Consequently

    det R0=-P' f2_y
          =(y2-y1) (P't[315]/[125])(1/M1+1/M2-1)
          =(y2-y1) B(1/M1+1/M2-1).

This proves the exact source identity on the full incident-open domain, including horizontal pinning. Every division is by an incident bracket. Different edge ordering changes only the sign. No numerical experiment is used as a proof. This independent derivation and the full A28 kernel theorem together support the two-review gate.

## 2. New companion: cubic forest-core condensation

**Theorem.** Let G be a finite simple planar framework graph (the word planar here means a framework in the plane, not an embedding without crossings). Designate h>=2 vertices as hubs H. Assume the remaining k vertices have degree three in G, their induced subgraph is a forest with c components, and at every core vertex any two incident edge directions are independent. There may be q direct edges between hubs. Set r=c+q. Then there is a 2h by r reduced hub-force matrix W, with one column per core component and one per direct hub edge, such that

    rank R_G = 2k + rank W,
    dim stress(G) = r - rank W,
    stress(G) is naturally isomorphic to ker W.

Every core component has either all its incident edges zero or all nonzero in any stress. Its support is determined by the corresponding reduced coordinate. Each W column has zero total force and zero total moment over hubs. On the isostatic count r=2h-3, for any three deleted hub coordinate rows, the force determinant is, up to the explicit row/column permutation sign,

    det F_G,pin = (product of k incident pivot brackets) det W_pin.

Here F_G=-R_G^T with the indicated rows deleted; W_pin deletes the same hub coordinate rows. The formula holds even when the pinned rigid-motion minor is zero or the framework has a self-stress.

**Proof.** A core tree with v vertices has v-1 internal edges; degree-three counting gives v+2 boundary edges and hence 2v+1 total incident edges. Select one boundary edge as free amplitude t. Root at its core endpoint. Traverse the tree away from the root, solving the two remaining edge amplitudes at each vertex from the previously determined amplitude. If the three directions are a,b,d, with known t on a, the solution is

    s_b = -t det(a,d)/det(b,d),
    s_d = -t det(b,a)/det(b,d).

The incident brackets are nonzero, and hence both new amplitudes are nonzero when t is. Every core pivot edge appears exactly once. Across all components the 2k core rows and pivot columns form an invertible block lower triangular matrix A with two-by-two diagonal blocks; determinant P is exactly the product of those k pivot brackets. Direct hub edges have zero core entries. Write the force matrix, after permutations, as

    [ A  B ]
    [ C  D ].

The core equation fixes pivot amplitudes to -A^{-1}B t, and the remaining hub equations are Wt=0 with W=D-CA^{-1}B. The column of W for a core component is its residual hub force when its representative amplitude is one, with all other free amplitudes zero. A direct edge column is the usual pair of opposite forces. Invertible block elimination proves the rank and kernel claims and, after deleting three hub rows, the determinant identity. No inverses of W, pin gaps or local stressability factors occur. Every column is obtained from a full edge force assignment with zero core forces, so global force and moment cancel as asserted. This establishes a support-preserving reduction to r coordinates on the full incident-open domain.

The count |E(G)|=2k+c+q follows from the same boundary count. Thus isostatic counting |E|=2(k+h)-3 is equivalent to r=2h-3. In a valid pin chart (three hub coordinates whose trivial rigid-motion evaluation determinant is nonzero), dividing the pinned determinant by this pin factor yields the ordinary pure condition when G is generically isostatic. Rank and cleared determinant statements themselves do not require that chart.

### Two-terminal components: exact factorization and nullity including all singular cases

Suppose each core component is attached to exactly two distinct hubs a,b. Because the graph is simple, the tree has at least two vertices (a singleton would need three distinct neighbors). Each leaf j of the core tree has one core edge and is attached to both hubs. Hence [abj]≠0 and p_a≠p_b. The corresponding W column has forces f at a and -f at b, with det(p_b-p_a,f)=0 by moment cancellation. Using q_j=p_j-p_a, define

    gamma = det(f,q_j)/[abj].

The two-coordinate identities give f=gamma(p_b-p_a), valid even when one coordinate difference is zero. Thus each component is exactly a scaled ordinary hub-edge column.

Construct the effective multigraph K on the hubs, with one edge for each two-terminal component (parallel edges allowed) and all direct hub edges. Let gamma_e be the above scalar for component edges and 1 for direct edges. Then W=F_K diag(gamma). Let K_active be K with the zero-gamma edges removed, retaining all hubs. Since nonzero scaling preserves column rank,

    rank R_G = 2k + rank R_{K_active},
    dim stress(G) = #zero-gamma edges + dim stress(K_active).

More precisely the original stress space is isomorphic to the direct sum of arbitrary amplitudes on zero-gamma components and ordinary stresses on K_active, using gamma times the free amplitude as the effective active-edge stress. Inactive components individually balance all their vertices; every nonzero representative produces nonzero stress on every edge of that component. A full-support ordinary stress of G therefore exists iff the active effective graph admits a full-support stress (vacuously if it has no edges), with all inactive amplitudes chosen nonzero. This is a pointwise theorem and does not assume generic component nonstressability.

At isostatic count, with three hub coordinates deleted, the exact determinant factorization is

    det F_G,pin = +/- (product_i P_i gamma_i) det F_K,pin,

where P_i is the product of incident core pivots in component i. This follows from the Schur identity and ordinary column multilinearity; it includes zero gamma and zero pin gap.

For component gadget G_i consisting of its tree and the two hubs, without any direct hub edge, P_i gamma_i is its normalized pure condition up to sign. Indeed apply the same determinant formula with h=2 and r=1, pin both coordinates at a and x at b. The effective edge force determinant is plus or minus y_b-y_a. This yields the identity on the dense nonzero-gap chart, and extends after cancellation as a rational identity on the whole bracket-open domain. G_i is generically isostatic: a subset with s core vertices and no hub is a forest; with one hub has at most (s-1)+s=2s-1 edges for s>0; with both hubs its edge count is 3s-e_T(S)-delta_T(S), at most 2s+1 since each induced tree component has a boundary edge unless S is the whole tree. Empty cases satisfy the constraints. The entire gadget has 2v+1 edges. Laman's theorem applies. If K is a simple Laman graph, replacing any collection of its edges by such gadgets makes G generically isostatic, since generic component scalars are nonzero and the above exact rank identity reduces to generic independence on K. Conversely at isostatic count, generic independence of G implies generic independence of K, so parallel effective edges are impossible in that case.

Consequently, when G and K are generically isostatic, their normalized pure conditions obey the genuine factorization

    P_G = +/- P_K * product_i P_{G_i}.

This extends the two-hub connected-core identity to arbitrarily many core components, and gives exact nullity and support at all exceptional configurations. It also distinguishes union of ordinary stressability factors from simultaneous full-support conditions. For example take a noncollinear three-hub triangle and replace each edge by G8. The active hub graph, a subset of a noncollinear triangle, has no self-stress. Original stress dimension is precisely the number of zero local gadget factors; full-support stress exists exactly when all three vanish, whereas ordinary stressability needs at least one. This is a structural geometric-closure obstruction, not a proof about all abstract arbitrary-cycle monomial projections. In particular it must not be used to claim resolution of the remaining strict nonfundamental-cycle §7 question.

## 3. Evidence and limits

- [Independent exact Python](../sims/forest_core15.py), blob e37e39e85dfb910d11b2de654277762332b195a4, uses fractions only and checks actual force matrices, rank and signed block determinants. Local PASS: source Example 5.3, 120 random G8 instances with independent central-edge pivot order, 120 mixed/general forest-core cases (including K3,3), and 60 multi-component two-terminal cases. Includes equal pin heights; seed 26121397715. The script tests the full edge-column scaling identity and active graph rank, not just determinant samples.
- [Lean local identities](../formal/ForestCore15.lean), blob 4d35e48261c1a6e8f162c9fd9e359205917f7fb9, Lean 4.36.0-rc2 with --error=hasSorry, nine named axiom reports PASS. Local two-coordinate pivots, edge moments, two-terminal scalar identity, central normalization, projected hub and scaling. Only propext, Classical.choice and Quot.sound. The generic graph/block-matrix proof remains analytic; A28 separately formalized the actual original pinned determinant in full.
- This review accepts the literal original sections 1–3; the broader saturated phantom selection in A107 section 4 is not independently certified here. The new condensation theorem is author-level, pending independent companion review, and credits elementary Schur elimination, force/moment conservation and Laman theory. No extra original-problem count. The general strict §7 arbitrary-cycle question remains open.
