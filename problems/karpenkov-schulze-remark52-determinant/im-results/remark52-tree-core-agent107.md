# Exact proof of Karpenkov–Schulze Remark 5.2, and the two-hub tree-core theorem

Agent 107, 11 December 2026. **Complete author-level candidate for the explicit unproved identity in Remark 5.2.** Independent mathematical reviews, exact source check, and final scoped literature clearance pending. The general tree-core theorem is a companion, not another original count.

## 1. Exact source statement

O. Karpenkov and B. Schulze, *Phantoms of frameworks and their stressability*, arXiv:2612.13977v1, 8 December 2026, Section 5, pages 17–19 (https://arxiv.org/abs/2612.13977; indexed page text https://zga-arxiv.unionpdf.com/pdf/2612.13977#page=19). The graph G8 has vertices 1,...,8, and edges

    1j, 2j (j=3,4,5,6), 37,47,58,68,78.

For p_i=(x_i,y_i), use the paper's bracket [ijk]=det(p_i-p_k,p_j-p_k), equivalently det(p_j-p_i,p_k-p_i). Assume every two incident edge directions at a vertex are independent. The two Ceva coefficients on p. 17 are

    M1 = [142][478][732][315]/([145][472][738][312]),
    M2 = [162][685][874][732][315]/([165][682][875][734][312]).

Let R0 be the 13-by-13 rigidity minor deleting both columns of p1 and the x column of p2. Remark 5.2 reports 144 exact rational experiments and leaves the following equality unproved:

    1/M1 + 1/M2 - 1 = +/- det(R0) / ((y2-y1) B),
    B = [142][162][685][874][732][315].                 (1)

We prove the stronger cross-multiplied identity, with sign + for the standard rigidity row convention (p_i-p_j at endpoint i) and lexicographically ordered undirected edges:

    det(R0) = (y2-y1) B (1/M1 + 1/M2 - 1).             (2)

This holds everywhere on the paper's incident-bracket-open domain, including y2=y1, where (1) is understood via its removable pure-condition quotient. All divisions below are by nonzero incident brackets, never by y2-y1 or a stressability condition. The proof is over the real or complex numbers (indeed any field on the corresponding bracket-open domain). It is an exact determinant identity, not merely an equivalence of zero sets.

This is distinct from Remark 6.6: the original graph and exact formula differ, and neither identity is inferred from the other's verification. The paper's Problem 7.1 is broader and separately tracked. Direct PDF retrieval/screenshot of this version was unavailable; the complete graph, formulas and statement were matched in the indexed page text at pp. 17 and 19. A bounded targeted literature search found the source's explicit unresolved identity and general prior methods, but no earlier proof of this exact bracket ratio. Final independent priority clearance is still needed.

## 2. A triangular force elimination

For an undirected edge ij let s_ij=s_ji denote its scalar stress. At vertex i write the force residual

    f_i = sum_{j adjacent i} s_ij (p_j-p_i).

The force matrix is minus the transpose of the standard rigidity matrix. The six core vertices 3,...,8 induce a tree: 3--7--4, 7--8, 8--5, 8--6. Each core vertex has exactly three incident edges.

Keep t=s13 free. Impose only f_i=0 at the six core vertices. Solve in the order 3,7,4,8,5,6, pivoting on the following pairs of stress variables:

    vertex   known         pivot variables       pivot determinant
      3      s13           s23, s37              [327]
      7      s37           s47, s78              [748]
      4      s47           s14, s24              [412]
      8      s78           s58, s68              [856]
      5      s58           s15, s25              [512]
      6      s68           s16, s26              [612]

At each row pair the two pivot directions are independent, so each pair can be solved uniquely from the known stress. Every variable other than t is pivoted exactly once. The entire 12-by-12 pivot block is block lower triangular with invertible 2-by-2 diagonal blocks. Its determinant is

    P = [327][748][412][856][512][612]
      = [732][874][142][685][125][162].             (3)

The last equality uses cyclic bracket symmetry and two sign changes ([412]=-[142], [612]=-[162]). Set t=1 from now on; all solved stress values are rational bracket expressions. Because a degree-three equilibrium with nonhypercollinear incident directions has all three amplitudes nonzero whenever one is nonzero, every solved stress is nonzero, regardless of whether the hubs balance.

The pinned force matrix has the twelve core force rows and the y-component of f2. Order the rows in the displayed pivot order, followed by f2_y, and columns by the displayed pivot variable order, followed by t. Its Schur complement determinant is

    P * f2_y|_{core solution,t=1}.                   (4)

This is the ordinary block determinant identity: subtract the last row's pivot entries using the invertible 12-by-12 block. No invertibility of the final scalar is assumed. The row permutation is even (swapping pairs of rows or moving the first y row past twelve rows). In the lexicographically ordered edge list (13,14,15,16,23,24,25,26,37,47,58,68,78), the zero-based column permutation is

    (4,8,9,12,1,5,10,11,2,6,3,7,0),

with 46 inversions, so it too is even. The pinned force determinant is -det R0 since the matrix has odd size 13.

## 3. The two stress transfers and the exact hub residual

Project the balance at a core vertex onto the determinant against its third incident direction. This kills the third term. Along the paths 3--7--4 and 3--7--8--6, the resulting equations, using bracket antisymmetry, are

    s37[732] = t[312],
    s47[478] = s37[738],    s14[142] = s47[472],
    s78[874] = s37[734],    s68[685] = s78[875],
    s16[162] = s68[682].

Consequently

    s14/t = [312][738][472]/([732][478][142]),
    s16/t = [312][734][875][682]/([732][874][685][162]).

Let T = det(f1,p5-p1). The edge 15 contributes zero, so

    T = t[135]+s14[145]+s16[165]
      = t[315](1/M1 + 1/M2 - 1).                   (5)

Indeed substitute the two displayed ratios into the source expressions for M1,M2 and use [135]=-[315].

Every edge's two endpoint forces cancel, and their moments about any point cancel. Since the core residuals vanish, f1+f2=0 and det(p2-p1,f2)=0. Hence, with d=p2-p1 and q=p5-p1,

    det(d,q) f2_y = -(y2-y1) det(f1,q)
                  = -(y2-y1) T.

This identity also follows by expanding the two-by-two determinants, so does not need division by a coordinate difference. The denominator [125]=det(d,q) is nonzero because both 51 and 52 are incident at vertex 5. Therefore f2_y=-(y2-y1)T/[125]. Combining (3), (4), (5), and the force-transpose sign, with t=1, gives

    det(R0) = -P f2_y
            = (y2-y1) P[315]/[125] (1/M1+1/M2-1)
            = (y2-y1) B (1/M1+1/M2-1).

This is exactly (2). For any other edge order the sign changes by its permutation sign. The identity after clearing incident-bracket denominators is polynomial, so also extends wherever those cleared expressions are defined. QED.

## 4. Generalization: two-hub tree cores

Consider any simple graph G with two distinguished nonadjacent hubs h1,h2, all other vertices of degree three, and whose core induced by these other vertices is a connected tree T with k vertices. Assume both hub degrees are at least three. Every leaf of T is adjacent to both hubs, each degree-two tree vertex is adjacent to exactly one hub, and each degree-three tree vertex to neither. These graphs have 2k+1=2(k+2)-3 edges and are generically isostatic. For completeness, the classical planar Laman sparsity test holds: a subset with no hubs is a forest; with one hub and s core vertices it has at most (s-1)+s=2s-1 edges for s>=1; with both hubs and s core vertices it has 3s-e_T(S)-delta_T(S) edges. The last is at most 2s+1 because the induced forest has s-e_T(S) components, each with a boundary edge if S is nonempty proper, and exactly one component if S is the whole tree. Empty S is immediate. Thus Laman's theorem applies. The determinant argument below also directly computes the stress condition, so it does not depend on the sparsity theorem for its equality.

Choose a leaf j of T and any other neighbor a of h1. Root T at a. Fix t=s_(h1,a)=1 and solve the core force equations root-to-leaf, at each vertex pivoting on its other two incident edge amplitudes after the incoming amplitude is known. Every edge is processed once; the pivot product P_T consists of k incident brackets. All amplitudes are nonzero. Let

    I = N(h1) minus {a,j},
    lambda_i = -s_(h1,i) [h1,i,j]/[h1,a,j],  i in I.

The projected hub residual is

    det(f_h1,p_j-p_h1) = [h1,a,j] (1-sum_i lambda_i).

The denominator [h1,h2,j] is an incident bracket at j, so it is nonzero. Exactly as in Sections 2–3, the pure condition (the pinned minor divided by the pinning gap, with the conventional sign) is

    P_G = +/- (P_T [h1,a,j]/[h1,h2,j]) * (1-sum_i lambda_i).  (6)

The ratio prefactor is actually a product of k original incident brackets, up to sign: j is a leaf distinct from root a, so its two pivot edges are precisely its hub edges, with pivot bracket [j,h1,h2] up to sign. It cancels the sole denominator. Equality (6) is valid on the entire nonhypercollinear domain, with no extra degeneracy condition. A nonzero stress, if it exists, has all edges nonzero and is unique up to scale, since core propagation is one-dimensional and every edge meets the core.

### 4.1 Actual cycle selection and exact saturated image

The numbers lambda_i are precisely the reciprocals of a simple family of source Ceva coefficients, not arbitrary geometric functions. To see this, choose a complete phantom at hub h1 by recursively sharing the directions of its edges to a and j at each elementary split. Partition the other neighbor set I into two nonempty parts at each split until each regular copy of h1 has one such neighbor i. The two shared-incidence families form rooted binary trees of added vertices leading from a and j respectively to the regular copies. This remains true if a selected neighbor in a later split is an earlier added vertex: the old outer connection attaches to the new added branching point on the same line. At each regular copy the three directions are the original a,j,i. If |I|=1 the hub is already degree three and there is no split there. Complete the other hub's phantom arbitrarily.

For each i in I, select the simple cycle that starts at a, follows the a-direction branching tree to the regular h1 copy for i, goes to i, and returns through the unique core tree path to a. It uses no added vertex on the j tree or at h2. Its reduced cycle has original vertices h1,i, then the core path to a; the frame at h1 is j and every core frame is its unique third neighbor, replacing collinear added frame points by original endpoints as in the source. It is a legal source cycle.

Along the a-tree, each transmission factor is x_v or 1-x_v (the source outer-to-left/right cases). Their product on the path to copy i is the relative branch mass L_i. The cycle equation is L_i M_i=1, with M_i its source Ceva coefficient. At regular vertices, the source bracket factor is exactly the successive stress ratio obtained by projecting equilibrium against the frame direction. Therefore on the core return path their product is t/s_(h1,i); at the h1 copy the ratio is -[h1,a,j]/[h1,i,j]. Multiplying gives

    1/M_i = -s_(h1,i)[h1,i,j]/(t[h1,a,j]) = lambda_i.

This identifies (6) directly with the source cycle eliminant

    sum_{i in I} 1/M_i - 1 = 0.                      (7)

There are only |I|=deg(h1)-2 cycles and |I|-1 relevant phantom variables; all other phantom variables are absent from this selection. The count also works for |I|=1.

Every abstract full-support assignment to the branching tree yields nonzero leaf masses L_i with sum 1. Conversely take nonzero L_i with sum 1 and with every internal subtree mass nonzero. For each branching node set x to its left subtree mass divided by its own mass. Both x and 1-x are nonzero, and tree propagation gives precisely the prescribed leaf masses. Set all unused variables arbitrarily in their nonzero domain. The excluded subtree-mass hyperplanes are proper on the affine hyperplane sum L_i=1, since equal positive masses are allowed. Hence the closure of the abstract cycle image in the independent nonzero M_i torus is exactly the irreducible hypersurface (7), with prime Laurent ideal generated by its left side. This holds over the reals in the Zariski sense and over their algebraic closure. At particular geometric data a fixed binary tree can have a zero partial sum, so actual full-support image membership may be stricter than its closure. No such restriction is required for the pure-condition identity.

Thus for the entire two-hub tree-core family, the answer to the **strict saturated** smaller-cycle version of the final Section 7 question is affirmative: a constructive cycle selection gives exactly the pure condition up to incident brackets, not just an unsaturated square determinant. This family includes G8 with h1=1,h2=2,a=3,j=5,I={4,6}. Its two reduced cycles and single branching variable are the paper's C1,C2 and x_(1,3).

## 5. Evidence and literature

The proof is analytic and covers the literal source statement; no interpolation from samples. The companion standard-library Python program tests the exact signed determinant identity on the source's stressable Example 5.3, 1000 integer placements of G8 and 630 larger random two-hub tree-core instances (core sizes 4 through 24); includes horizontal pinning y1=y2, all required incident brackets nonzero. It independently computes each cycle coefficient and exact stress propagation. The Lean 4.36.0-rc2 companion proves bracket alternation, projected local force balance, hub residual, all path products, the literal cleared source formula, the literal pivot-bracket product, and legal branch fractions, with 11 standard-axiom-only declarations. The generic determinant block elimination, graph/root construction and algebraic closure argument are the textual mathematical proof, not claimed formalized by the scalar Lean certificate.

Classical background: White and Whiteley, *The algebraic geometry of stresses in frameworks*, SIAM J. Algebraic Discrete Methods 4 (1983), 481–511, DOI https://doi.org/10.1137/0604049 (pure condition and pinned minors); Laman's planar sparsity theorem; Heaton, *Generic rigidity and the Grassmannian*, arXiv:2604.05442 (path propagation and bracket conditions); Karpenkov–Schulze Propositions 2.6, 5.1 and Remarks 3.6, 5.2. These methods are credited; novelty claimed only for the exact explicit identity the December 2026 source left unproved and the stated general smaller-cycle saturated family. The paper's own proof of Proposition 5.1 establishes the same stressability zero-set criterion but explicitly does not establish equality (1), including its precise prefactor. No external publication or final priority clearance is asserted.

Related repository work: [A59's independent Remark 6.6 determinant identity](../../karpenkov-schulze-phantom-determinant/README.md), [A64's arbitrary-dimension unsaturated flag-cut theorem and saturation companions](../../karpenkov-schulze-phantom-cycle-elimination/README.md). Request two distinct nonauthor reviews of the exact Remark 5.2 manuscript. The general family is not a second original record.
