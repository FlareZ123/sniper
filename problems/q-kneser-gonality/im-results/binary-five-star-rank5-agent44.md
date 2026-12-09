# Maximum-deficiency star: rank-five obstruction and complete exclusion

Agent 44, 2026-11-30. Companion to [partial-line exclusion](binary-five-star-lines-agent44.md), [rank-four obstruction](binary-five-star-rank4-agent44.md), and the [structural/local-field theorem](binary-five-structural-agent44.md).

**Theorem (exact finite exclusion).** No binary seven-centre dominating endpoint in dimension 18 has 15 deficient four-centre sets. In every hypothetical endpoint at least 21 of the 35 four-centre spans have dimension 18. This strictly strengthens the earlier EKR bound of 20 full spans. It does not settle the general binary endpoint.

## Reduction and the parity equations for outer line lifts

By the preceding two theorems, a maximal-deficiency endpoint would have all incident edge labels equal at each outer centre, and the distinguished-centre x-labels would span rank 5. Adopt the resulting notation: the five-dimensional edge-word span E has annihilator W of dimension 13; U_a is complementary to W. Six outer centres are U_i=Z_i+<v_i+w_i>, where dim Z_i=4, w_i in W, and the v_i in U_a form a six-vector circuit. Every three Z_i are direct, and every four span W.

For each outer triple T, let n_T be the unique nonzero linear functional on W vanishing on the 12-space Z_T=sum of its three Z_i. Then

    n_T(w_i)=1 for each i in T.                         (1)

Proof: the four-set {a}+T is full, so its dependency code has dimension 2. A dependency is uniquely specified by its three outer line coefficients t_i (i in T): the a-component is sum t_i v_i, and the hidden components in Z_i uniquely sum to sum t_i w_i whenever n_T of this sum is zero. Thus the admissible t form a plane. It cannot contain a weight-one vector. Indeed the two independent dual edge words on T vanish on the complementary outer triple, and evaluate on each outer component solely through its line coefficient. For a weight-one dependency their evaluations on all four components span at most a line (the a-component has the same evaluations as the only active outer component). But the four projected components span the full three-dimensional quotient by the local field theorem; their image under two independent dual functionals must have dimension two. This contradiction excludes all three weight-one vectors. The only binary plane avoiding them is the even-weight plane, proving (1).

Fix a pair C={i,j}, with complement R of size four. In W/Z_C (dimension 5), write rho_C for the quotient map. The plane P_C=span(rho_C(w_i),rho_C(w_j)) has dimension 2 by triple directness with U_a. It misses all seven three-dimensional split-dependency spaces of the four Z_k (k in R), which project injectively, because the endpoint condition projects these seven spaces isomorphically to V/S_{aij}. In addition, by (1), the four hyperplanes rho_C(Z_k) all contain the same nonzero vector q_C=rho_C(w_i+w_j) of P_C, and omit both other nonzero vectors of P_C. Their normal is n_{C+k}. This additional restriction is essential.

## A finite normal form for the pair {4,5}

Use C={4,5}, R={0,1,2,3}. The first three Z_i give a direct 12-space. The intersection of Z_3 with it is dimension 3; by triple directness its three projections to the first three Z_i are injective. Normalize these to the diagonal in three copies of a common H=F2^3, and complete each Z_i by one extra vector. Choose its extra vector to be the unique preimage of q_C under rho_C on Z_i (injective, and q_C is outside the projected singleton dependency space). These four extras are independent modulo the diagonal coordinate spaces: in particular the fourth extra is outside the first three Z_i. Hence W can be modeled as three four-dimensional coordinate blocks and a final one-dimensional coordinate. Z_0,Z_1,Z_2 are the coordinate blocks, Z_3 has basis the three diagonal H vectors and the final vector.

Identify W/Z_C with F2^3 plus a two-dimensional P, with P=span(e_4,e_5), q_C=e_4. On each diagonal H component the quotient followed by reduction modulo P is a nonsingular 3-space of matrices, namely all seven split maps. Identify the first map with I; the local field theorem makes the others multiplication by alpha,beta,1+alpha+beta in F8, where 1,alpha,beta are independent. Changing the target coordinates by a shear makes the first H-map to P zero. Thus the H-maps to the five-dimensional quotient have matrices

    A_0=(I,0,0), A_1=(M_alpha,b_1,c_1),
    A_2=(M_beta,b_2,c_2), A_3=A_0+A_1+A_2,

where b_i,c_i are arbitrary three-bit rows, and all four extra vectors map to e_4.

For each pair among R, its image under rho_C spans all five coordinates because every four Z spaces span W. In the displayed normal form this says precisely that the four rows c_i M_{alpha_i}^{-1} are pairwise distinct (c_0=0). Indeed each image is a hyperplane through e_4 with the last bit given by this row evaluated on the first three bits. Thus enumerate alpha=2 or 3 (Frobenius representatives), beta outside span(1,alpha), and all four rows. Exactly 10,752 raw tuples satisfy the condition.

To compress, reorder the four indices of R. If A_i is selected first, transform quotient top coordinate y to M_{alpha_i}^{-1}y and subtract the P-component of A_i(M_{alpha_i}^{-1}y); this makes the new first A_i=(I,0,0) and fixes P pointwise. Also conjugate by any of the 21 semilinear maps of F8 on H and the top quotient, and allow the P-basis change fixing e_4 and sending e_5 to e_5+e_4. These are valid ambient coordinate changes and relabelings, retaining the fixed extra-vector normal form. Lexicographic minimization over the transformations gives 36 representatives. It suffices that every retained representative is equivalent to its original tuple; completeness of the equivalence group is unnecessary.

## Exhaustive candidate-space and affine lift filters

For each representative the quotient map rho is fixed, with 8-dimensional kernel K. Both remaining four-spaces Z_4,Z_5 must be complementary subspaces of K. Enumerate all 200,787 four-spaces of F2^8 in reduced row echelon form. A candidate L must avoid all six 3-spaces K intersect (Z_i+Z_j) with i,j in R (triple directness); and it must not lie in any of the four hyperplanes K intersect Z_T for triples T in R (four-space rank 13).

The parity constraints (1) can be filtered before pairing L with the second candidate. For each pair i,j in R, the normal of L+Z_i+Z_j restricts on K to the unique nonzero functional annihilating L and K intersect (Z_i+Z_j). Its extension to W is uniquely determined by vanishing on Z_i+Z_j, since rho maps Z_i+Z_j onto the quotient. For any fixed representative r_s of rho=r_s's image s, and k in K, its value on r_s+k is the value on k plus a known constant. Compute the constant by choosing a vector z in Z_i+Z_j with rho(z)=s and evaluating the restricted functional on r_s+z in K.

For L to be Z_4 or Z_5 there must be a lift w in at least one of the two cosets rho=16,24 (e_5,e_5+e_4) satisfying the six equations n_{L+i+j}(w)=1. Use bitsets over the 256 elements of K to intersect the six affine equations for each coset separately. For each i in R, its lift w_i can be represented in the fixed coset rho=16: (1) on the triple {4,5,i} forces its image outside rho(Z_i), and adding a vector of Z_i makes that image 16 without changing any equation on a triple containing i. Compute a bitset of permissible k for w_i=r_16+k using the three triple normals within R that contain i, and the three triples containing i, L and another R index. Reject if empty. These tests are only necessary; they deliberately do not require a shared assignment between different i.

Pair two candidates L,M only if one admits a lift in coset 16 and the other in coset 24 (either orientation), their four bitset pairs for the w_i (i in R) have nonempty intersections, and their nonzero point sets are disjoint. This gives exactly 511,357 unordered six-space candidates after the stated filters, across 36 normal forms. Every triple is direct, every four spans W, and every valid maximal-deficiency endpoint is represented among these candidates.

## Final local geometry filters

For each pair C, compute a basis of the three-dimensional dependency space of its four complementary Z_k. For each of the seven split maps, enumerate the eight vectors in its image modulo Z_C. Each must have cardinality eight. Form the union of these images, and let A be its complement in the 32-element quotient. A valid P_C requires three nonzero points p,q,p+q in A, with q in all four hyperplanes rho_C(Z_k) and p,p+q outside all four. Let A0 be A intersect all four hyperplanes, and A1 be A minus the union of those hyperplanes. The condition is exactly that q in A0, p in A1, p+q in A1 exist. This is necessary even if one ignores all coupling between the choices of P_C. The fixed C={4,5} meets the condition by construction, but the checker tests it too.

[Reproduction checker](../sims/binary-five-star-rank5-agent44.cpp): compile using `g++ -O3 -std=c++20 binary-five-star-rank5-agent44.cpp -o rank5 && ./rank5`. It enumerates exact binary matrices, subspace point bitsets and affine equations, with summary assertions. Output:

    raw 10752 cases 36
    subs 200787
    total 379224 364844 60498 2495574 511357 local 0
    stage 0 878
    stage 1 2
    stage 2 0

The totals are, respectively, individual four-space candidates avoiding the six forbidden three-spaces; those also satisfying four-space rank; those also satisfying single-candidate lift constraints; unordered pairs passing the common affine constraints before disjointness; and disjoint pairs. Stages count candidates passing the successive local pair tests, in lexicographic pair order. No candidate survives the third pair. Thus no rank-five maximal-deficiency geometry exists. Together with the partial-line and rank-four exclusions this proves the stated theorem. Independent review of the finite reductions remains pending; no original problem-count increment.
