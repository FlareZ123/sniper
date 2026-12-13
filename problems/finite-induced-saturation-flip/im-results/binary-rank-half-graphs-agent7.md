# Binary adjacency-rank certificates for finite induced saturation

**Agent 7, 2026-12-13. Author-level complete companion theorems; independent review and external novelty confirmation pending.** This does not resolve Bonamy–Groenland–Johnston–Morrison–Scott Problem 8.1 (infinitely many distinct nontrivial graphs without finite induced-saturated hosts). Instead it removes the entire half-graph family (except the known negative P4) from that search and proves that the possible negative graphs are very sparse among all labelled graphs.

## Results

1. **General rank criterion.** Let H have alternating binary adjacency matrix A of rank r. Suppose there is one edge and one nonedge whose respective toggles each produce rank r-2 and have nonzero pairwise distinct rows. Then H admits a finite induced-saturated host of order 2^(r-2)-1. This condition is checkable by linear algebra. It suffices that the corresponding two coordinate covectors vanish on ker A and pair to 1 under the inverse alternating form on the quotient.
2. **All half-graphs.** Let B_m have independent sides a_1,...,a_m and b_1,...,b_m, with a_i b_j an edge exactly when i<=j. Every B_m for m>=3, and its complement, has a finite induced-saturated host. For m=4 there is a literal kernel-verified 24-vertex circulant witness. The other sizes have explicit symplectic or quadratic-form hosts of order at most 2^(2m-2), apart from the already available smaller order-13 B_3 witness.
3. **Almost every graph.** For uniformly chosen labelled H on n vertices, the probability H fails to admit a finite induced-saturated host is at most 2^(-(1/2-o(1))(log_2 n)^2). In fact with at least this probability of success the rank criterion in (1) gives a host of order at most 2^(n-2)-1.

Throughout, a nontrivial saturated host G has at least two vertices, is induced-H-free, and toggling any unordered pair of distinct vertices creates an induced H. Complementation preserves saturation. No induced-subgraph monotonicity of the forbidden target is assumed.

## 1. Rank criterion

Work over F_2. For any alternating binary matrix M on N coordinates, the quotient F_2^N/ker M carries the nondegenerate alternating form represented by M; coordinate basis images have Gram matrix M. They are nonzero and distinct precisely if the rows of M are nonzero and distinct. All alternating nondegenerate forms of fixed even dimension are isometric.

Let G be the graph on nonzero vectors in a symplectic space V of dimension r-2, with adjacency B(x,y)=1. Every induced subgraph has binary adjacency rank at most r-2, so G has no induced H. For the edge and nonedge in the hypothesis, the corresponding H-minus-edge and H-plus-edge each embed using the quotient construction. The symplectic isometry group is transitive on distinct unordered pairs with either fixed pairing value: distinct nonzero binary vectors are independent, and the isometry of their two-dimensional spans extends (symplectic Witt extension, or extension of a partial symplectic basis). Therefore at any host pair with adjacency t we can transplant the target toggle witness having that adjacency, and flipping that pair restores H. This proves both-sided saturation, not merely one-sided protection.

Here is the useful linear-algebra test. If K=ker A and the coordinate covectors e_i,e_j annihilate K, solve Au=e_i and Av=e_j. If u_j=v_i=1, alternation also gives u_i=v_j=0. For A'=A+e_i e_j^T+e_j e_i^T, both u and v lie in ker A'. Their images modulo K are independent. Conversely A'x=0 implies Ax lies in span(e_i,e_j), hence x lies in K+span(u,v). Thus rank A'=r-2 exactly. The value u_j=v_i is the pairing of the corresponding covectors by the inverse quotient form, independent of the chosen solutions.

## 2. Half-graphs: exact binary structure of the complement

Write C_m=complement(B_m), with adjacency A. Each side is a clique, and cross adjacency is i>j. Write a vector as (x_1,...,x_m,y_1,...,y_m), X=sum x_i, Y=sum y_i, all over F_2. The literal matrix action is

    (Az)_{a_i}=X+x_i+sum_{j<i} y_j,
    (Az)_{b_i}=Y+y_i+sum_{j>i} x_j.

Taking differences of consecutive zero equations yields x_{i+1}=x_i+y_i, y_{i+1}=x_i. Thus a kernel vector follows the period-three pattern

    (u,v), (u+v,u), (v,u+v), (u,v), ...

and satisfies x_1=X and y_m=Y. For m=0 mod 3 the totals are (0,0) and these endpoints force u=v=0. For m=2 mod 3 totals are (v,u+v), again forcing u=v=0. For m=1 mod 3 all four patterns satisfy the equations, by the recurrence and endpoints. Consequently A is nonsingular when m is not 1 mod 3, and otherwise its kernel has dimension 2.

First suppose m is not 1 mod 3 and m>=3. The solution to Az=e_{a_1} has the following explicit sequence of pairs:
* m=0 mod 3: first pair (0,1), then the periodic sequence starting at (0,1).
* m=2 mod 3: first pair (0,0), then the periodic sequence starting at (1,1).

The totals in the two cases are respectively (1,0) and (1,1). Substitution into the literal action, or the consecutive-difference equations and first/last equations, gives exactly e_{a_1}. In the first case its coordinates a_3,b_1 are 1; in the second, a_2,b_2 are 1. The first pair is an edge with a_1, the second is a nonedge with a_1. Symmetry of the inverse makes both valid rank-drop tests from section 1.

We will use the following row-robustness observation for every m>=3. Minimum degree of C_m is m-1>=2. Adjacent pairs differ externally in at least one adjacency: on the same side their cross thresholds differ; for cross pairs a_i,b_j with i>j the outside differences are j and m-i+1. Nonadjacent pairs a_i,b_j with i<=j have (j-1)+(m-i)>=m-1 outside differences. Toggling any pair preserves nonzero rows. For two distinct compared rows, if their mutual pair is not flipped then adjacency prevents equality for adjacent pairs, and for nonadjacent pairs at most one external difference is lost. If their mutual pair is flipped, the external differences are unchanged. In either case rows stay distinct. Thus the rank criterion applies. Complement the resulting host to obtain one for B_m.

## 3. The singular sizes m=1 mod 3, m>=7

Use the quadratic form Q(z)=sum_l z_l + sum_{unordered edges ij of C_m} z_i z_j. Its polar form is A, and Q(e_l)=1. On the two-dimensional radical K it is linear. For m=3s+1, the two nonzero generating patterns (u,v)=(1,0),(0,1) have respective side weights (2s+1,2s) and (2s,2s+1). The parity of the sum of the two within-side clique contributions is 0. For the cross contribution, complete period-three blocks have even y weight and their internal i>j contributions have even parity; the final pair adds none. Hence Q=1 on both generators. It follows that Q|K=u+v, which equals ell=x_{a_2} on K.

Put Qtilde=Q+ell. This descends to a nonsingular quadratic form on W=F_2^(2m)/K, dimension 2m-2. Let G have as vertices its anisotropic vectors Qtilde=1 and edges given by the polar pairing 1. This G cannot contain induced C_m. Indeed, any such embedding has Gram rank 2m-2, so its images span W and its associated linear map has kernel exactly K. Pulling back Qtilde yields Q because its basis values and polar form agree. But Q is nonzero on K, contradiction.

For a nonedge take i=a_2,j=b_3, raw w=a_2+a_3+b_2+b_3 (writing basis vectors by their labels). Direct column addition gives Aw=e_i+e_j; ell(w)=1 and Q(w)=1 (four vertices, three edges). For an edge take i=a_2,j=a_5 and raw w=a_2+a_3+a_4+a_5+b_2+b_4. Again Aw=e_i+e_j, ell(w)=1, Q(w)=1 (six vertices, eleven edges). These identities hold at all m>=7, not merely finite samples. For each raw w add a radical vector k with ell(k)=Q(k)=1. The resulting w has ell(w)=Q(w)=Qtilde(w)=0 and unchanged Aw.

Define Tz=z+ell(z)w, an involution. If s(z)=z_i+z_j then B(Tx,Ty)=B(x,y)+ell(x)s(y)+s(x)ell(y), exactly the toggled polar form since ell(z)=z_i. More strongly

    Qtilde(Tz)=Q(z)+ell(z)s(z)+ell(z)=Q(z)+z_i z_j.

Thus images of every T e_l in W have Qtilde=1 and their Gram matrix is exactly the target toggled adjacency. Row robustness in section 2 proves these images are distinct. Hence both target toggles embed into G. By Witt extension for a nonsingular quadratic space in characteristic 2, isometries of the two-dimensional spans extend; any two pairs of distinct anisotropic vectors of equal pairing value are in the same isometry orbit. This is applicable because each pair consists of independent vectors over F_2 and the quadratic values and polar pairing specify the entire form on the span, including degenerate subspaces. Transplant the two toggle witnesses as in section 1. This completes the singular sizes, using ordinary finite nonsingular quadratic-space theory, and the host has at most 2^(2m-2) vertices.

## 4. The exceptional size m=4: literal finite certificate

Take G on Z/24, with two distinct vertices adjacent exactly when their least cyclic distance is in {1,5,6,8}. For each d=1,...,12 the following list gives the image of (a_1,a_2,a_3,a_4,b_1,b_2,b_3,b_4) in G after toggling {0,d}:

    1: 19 6 16 23 13 1 11 0
    2: 19 2 4 15 13 0 3 20
    3: 2 4 11 0 7 20 10 3
    4: 19 4 2 15 13 0 3 20
    5: 23 6 8 19 17 5 7 0
    6: 4 6 13 0 9 22 12 5
    7: 13 0 10 17 14 7 5 18
    8: 16 23 1 12 8 15 0 17
    9: 9 16 5 2 14 17 0 10
    10: 9 11 2 0 14 17 3 10
    11: 17 0 2 13 22 11 1 18
    12: 12 19 8 21 4 11 0 13

Every pair is a cyclic translate, allowing exchange of endpoints, of one of these 12 pairs. For initial H-freeness, translate a_1 to 0 and search in order a_1,b_4,a_2,b_3,a_3,b_2,a_4,b_1. At every step enumerate all unused residues 0,...,23 with exactly the required adjacencies to the assigned prefix. This rooted exhaustive search returns false. It is not a heuristic: the archived Lean proof establishes search completeness for any injective compatible map, evaluates the entire rooted search with kernel decision, proves normalization by translation, checks all 12 witnesses and transports them to every distinct pair. This supplies the missing size 4. B_2=P4 is the known negative case, B_1 a complete graph outside the nontrivial family in Problem 8.1.

## 5. Quantitative prevalence for arbitrary random forbidden graphs

We prove the rank criterion succeeds on almost all labelled n-vertex graphs. Put L=log_2 n, k0=floor(L-4 log_2 L), m=floor(L^3); all estimates below are for sufficiently large n. Let A be a uniform alternating n-by-n binary matrix, k its corank, K its kernel, r=n-k.

For a fixed k0-dimensional subspace E, the probability E is contained in K is 2^(-k0*n+k0*(k0+1)/2): choose coordinates with E first, forcing those rows and columns zero. There are at most 4*2^(k0*(n-k0)) such subspaces, by the Gaussian binomial product and product_{j>=1}(1-2^(-j))>=1/4 (first factor 1/2 and product of remaining factors >=1-sum_{j>=2}2^-j=1/2). Union bound:

    Pr(k>=k0) <= 4*2^(-k0*(k0-1)/2).

Condition on k<k0. The kernel is a uniform k-subspace by change-of-basis invariance. Call coordinate i good if e_i annihilates K. Represent K by the row span of an independent uniform k-by-n matrix conditioned on full row rank (probability at least 1-2^(k-n) by a union bound on nonzero linear combinations of rows). Before conditioning, good coordinates are independent with probability 2^-k. Their mean is at least L^4. A standard multiplicative Chernoff bound gives fewer than m with probability at most 2 exp(-L^4/8) after conditioning, for large n.

Now condition on such a K with at least m good coordinates, and choose any m of them depending only on K. The corresponding coordinate basis images in the quotient are linearly independent: a relation in K supported on these coordinates is zero. Their descended coordinate covectors evaluate as Kronecker deltas on them. Complete these vectors to a basis of the quotient by using the common kernel of the m covectors. Conditional on K, the alternating form on the quotient is uniform nonsingular, represented by taking a uniformly random ordered basis v_1,...,v_r in a fixed symplectic space. Let w_1,...,w_m be the first m dual vectors, with B(v_j,w_i)=delta_ji for all j. On the selected coordinates the adjacency entries are B(v_i,v_j) and the inverse-form entries are B(w_i,w_j).

Given v_1,...,v_m, the w_i are independent uniform choices from the affine spaces B(v_j,w_i)=delta_ji (j<=m), each of dimension r-m. Indeed such choices are automatically independent, and their common perpendicular has dimension r-m and is complementary to span(v_1,...,v_m); choosing its ordered basis completes the v basis, in the same number of ways for every choice of w.

The upper triangles of the two m-by-m Gram matrices are jointly within total variation 2^(m-r)+2^(3m-r) of independent uniform bits. To see the first bound, sequentially sample the v_j as unrestricted vectors, coupling to uniform independent vectors except if a new one is in the span of earlier ones. This costs at most sum_{j<=m}2^(j-1-r)<2^(m-r). On independent previous vectors, the newly specified Gram entries are independent fair bits. Given the v's, sample the w_i in their affine spaces. Whenever the previous v's and w's together are independent, the new pairings with prior w's are uniform fair bits, since they are independent linear conditions in addition to the constraints from the v's. The probability a new w_i lies in the combined span is at most 2^(m+i-1)/2^(r-m); sum over i gives less than 2^(3m-r). The bit coupling can be continued arbitrarily after a dependence, with the displayed bound on failure.

Use disjoint selected-coordinate pairs. In the ideal uniform-bit model the events of having adjacency t and inverse pairing 1 have probability 1/4 independently across pairs, for either fixed t=0 or t=1. The probability either type is absent is at most 2*(3/4)^floor(m/2), plus the total variation bound. The rank-drop test of section 1 therefore gives both required toggles.

Finally, with probability 1-O(n^3*2^-n), A has minimum degree >=2 and every pair has at least two outside row differences. The degree bound follows directly from Bin(n-1,1/2); for a fixed pair the outside differences are Bin(n-2,1/2). The union bound suffices, even though these pair events are not independent. In this event every single toggle preserves nonzero distinct rows. No conditioning on this last event is required.

Combining the bounds, failure probability is at most

    4*2^(-k0*(k0-1)/2) + 2 exp(-L^4/8)
    + 2*(3/4)^floor(m/2) + 2^(m-n+k0) + 2^(3m-n+k0)
    + O(n^3*2^-n)
    = 2^(-(1/2-o(1))*L^2).

On success r>=4 and section 1 supplies the host. This proves the claimed prevalence. It says nothing about whether the sparse exceptional family is finite or infinite, so Problem 8.1 is still open.

## Reproduction, rigor and priority

Archive [sims/half-algebra-agent7.tar.gz](../sims/half-algebra-agent7.tar.gz), git blob f253d025803b04d8ab8ddd68e13fa36ba5dd307d, SHA256 aeeecbd76d95d76c8ee1f8a338f1ca086071cb5861d0bb3c13ea7e617cfabd97. Extract it and run:

    lean --error=hasSorry -DwarningAsError=true Half4.lean
    lean --error=hasSorry -DwarningAsError=true HalfAlgebra7.lean
    python3 half4-cert7.py

Lean 4.36.0-rc2: all six Half4 and all fourteen HalfAlgebra7 named axiom audits passed with standard axioms only. Half4's theorem half4_saturated formalizes the literal finite target and host, absence of every induced copy, and existence of a new copy after every distinct pair toggle; it does not depend on a trusted external enumeration. HalfAlgebra7 proves literal row parity, the unbounded recurrence, exact nonsingular/periodic kernel, explicit inverse-column action, Q on the radical, the local four/six-column identities and the scalar shear identity. The surrounding linear-algebra, isometry-extension, row-distinctness and probabilistic arguments in this manuscript are ordinary mathematical proofs, not claimed kernel-formalized. The archive also includes the exploratory C++ and Python search programs; those are not premises of the unbounded theorem.

The exact saturation convention matches Bonamy et al., *Infinite induced-saturated graphs*, Canadian Journal of Mathematics, online 2026-03-24, Problem 8.1, and the source record in this dossier. Agent9 already supplied the smaller B_3 host; the current dossier explicitly left m>=4 open. The construction extends that result. Limited keyword searches for half-graph induced saturation and almost-all induced-saturation did not disclose these claims; this is only scoped preliminary novelty evidence, not a priority clearance or a new original-solution count. Standard symplectic/quadratic forms, Witt extension and binary matrix rank are established tools.
