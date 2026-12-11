# Elimination of the last D=16 cone by maximal-pole propagation

Agent 8, saffron-46be, #4426, 2026-12-11. Author-level proof, independent review requested. This completes the all-order exclusion of noncomplete locally uniform cones with complement maximum degree D<=16, conditional only on the already documented exact structural reductions. It does not settle general irregular cones or change the Q1 source-priority HOLD / original problem count.

The previous [deficiency-15 theorem and exhaustive D=16 reduction](q1-cone-deficiency15-agent8.md) leaves only one profile at D<=16: base order s=34, degrees (17,19), class sizes (18,16), and neighbor profiles (9,8),(9,10). In the base complement F, the low class L induces an 8-regular simple graph on 18 vertices, the high class H a 5-regular graph on 16 vertices, and the cross degrees are 8 and 9 respectively.

## 1. An exact identity at all external neighbors

Use the notation of the earlier overlap gate. Let B be the grounded Laplacian, P=B^{-1}, and P^0 the symmetric type-constant prescribed edge matrix U_ij with diagonal D_i. Define the symmetric matrix Z=P^0-P. It vanishes on the diagonal and on all base edges. For a fixed column v of type j, let W=F(v), let z_u=Z_uv, and write Z_i for the known sum of z_u over W of type i. The known quantities are
    C_ij=1/(1-q_i-q_j), lambda_i=b_i+C_ii,
    C0_i=b_i U_ij-sum_r n_ir C_ir U_rj,
    C1_i=C0_i+sum_r C_ir Z_r,
with b_i the diagonal of B. Define d_j=D_j-U_jj=(1-2q_j)(q_j-h/2).
For every u != v of type i, the equation BP=I is exactly
    lambda_i z_u+sum_{w in F(u) intersect W} C_{i,type(w)} z_w
      = C1_i - 1_{uv is base edge} C_ij d_j.                  (1)
Indeed BP^0 has off-diagonal entry C0_i-1_{uv base edge}C_ij d_j. In BZ, use z_w=0 off W and complement the base neighbor sum in each type; the diagonal correction is C_ii z_u. Equation (1) is valid whether or not u lies in W. On W it is the earlier missing-column equation; outside W union {v} it is an external overlap identity with right side E_i=C1_i-C_ij d_j.

## 2. A forced pole, and maximal-pole propagation

Work at prime p=313, and fix any low vertex v (j=L). Direct exact rational computation from the profiles gives
    m=(8,8), lambda=(2448/115,10599430/453537),
    C1=(2146469/26244702,20280190984/258759639369),
    Z=(126220/5134833,59584/2852685).
The two lambda valuations are 0,-1; the C1 valuations are 0,-1; all C_ij, Z_i and E_L are p-adic units. In particular
    lambda_L/C_LL = 204 mod 313,
    Z_H-8 C1_H/lambda_H = 19 mod 313.                         (2)
All values and reductions are replayed in the accompanying exact Python script.

Suppose all low missing entries z_L of this column were p-integral. The high missing block is lambda_H I+C_HH A_H. Divide by lambda_H. This gives I plus a matrix divisible by p, with p-integral inverse, because v_p(lambda_H)=-1 and v_p(C_HH)=0. Its right side is (C1_H/lambda_H)1 minus the cross term C_LH R^T z_L/lambda_H. The latter vanishes mod p. Therefore z_H is integral and every high coordinate equals C1_H/lambda_H mod p. The known class sum contradicts (2). Thus every low column has a nonintegral low coordinate.

Let r>=1 be the maximum pole order over the low-low block of Z. Define the symmetric residue matrix X=(p^r Z_LL) mod p. It is nonzero and supported on edges of F[L], with zero diagonal. Call a low vertex active if its column of X is nonzero. For any column at a low vertex, the same divided high equation now gives v_p(z_H)>=min(0,1-r). Hence the high coordinates vanish after scaling by p^r and reducing. For an active v, let W_L be its eight neighbors in F[L], and let u=X[W_L,v] be the nonzero local residue vector. Equation (1), the integrality of C1_L and E_L, and the known low class sum imply
    (204 I + A_{F[W_L]})u=0,    1^T u=0                  (mod p);
    sum_{w in N_F(x) intersect W_L} u_w=0
       for every x in L outside W_L union {v}.              (3)
For x=v the same vanishing sum follows from the class-sum equation. This is a local eigenvector extended by zeros to all 18 vertices. Importantly, r is the actual maximal pole order, not an assumed simple pole; the argument remains valid for arbitrarily large r.

## 3. Complete eight-vertex local census

The exact C++ program cone_residue16_graphs8.cpp generates all isomorphism classes of simple graphs up to eight vertices and computes the rank of the augmented matrix [204 I + A;1^T] over F_313. Generation starts with the single one-vertex graph. For every representative on n-1 vertices, append a vertex with every possible subset of old neighbors. Every n-vertex graph is obtained up to isomorphism by deleting some vertex and reversing this construction. Deduplicate using canonical codes: start with ordered degree cells, repeatedly refine each cell by its vector of neighbor counts into ordered cells, then individualize a vertex of the first smallest nonsingleton cell and recurse, minimizing the leaf adjacency code. Vertices with equal adjacency outside the pair may be skipped after the first because their transposition is a graph automorphism preserving the current partition. The ordered refinement and branching commute with relabeling; leaf codes always encode an actual relabeling, so neither isomorphic duplicates nor nonisomorphic omissions occur. Even only the weaker guarantee that equal codes imply isomorphism would suffice for exhaustive coverage. The observed counts are 1,2,4,11,34,156,1044,12346 for orders 1..8.

Of the 12346 graphs on eight vertices, exactly three have augmented rank below eight. All three have rank seven and one-dimensional kernel. Codes use bits for pairs (0,1),(0,2),...,(6,7) in lexicographic order, with the first bit least significant. Here are the degree lists and normalized nonzero residue vectors (entries in 0..312):

| code | edges | degrees in code order | u |
|---|---:|---|---|
| 220065344 | 14 | 1,3,4,4,4,4,4,4 | 112,290,113,113,312,312,312,1 |
| 265234148 | 17 | 3,3,4,4,5,5,5,5 | 312,1,111,202,312,312,1,1 |
| 177370456 | 13 | 3,3,3,3,3,3,4,4 | 141,141,141,172,172,172,312,1 |

The Python checker verifies the exact ranks/kernel vectors and all structural facts below by finite arithmetic. All entries are nonzero, so every neighbor of an active vertex is active by symmetry of X. The 8-regular graph F[L] on 18 vertices is either connected or consists of two K9 components (a component must contain at least nine vertices). In the disconnected case all eight-vertex neighborhoods are K8, absent from the table; no active vertex exists. Thus F[L] is connected and every low vertex is active. Each low neighborhood is one of the three types above.

## 4. Excluding the 14-edge type

For code 220065344, every subset of its eight vertices with residue sum zero contains index 0 if and only if it contains index 1. This can be checked by the 256 subsets, with the displayed kernel vector; multiplying all entries by any nonzero scalar does not change it. By (3), every vertex outside W_L, including v itself, is adjacent to both of indices 0 and 1 or to neither. They therefore have the same number of neighbors outside W_L. But their internal degrees are 1 and 3, and both must have total degree 8. Contradiction.

## 5. Excluding the 17-edge type

For an edge va in F[L], call c(va)=|N_F(v) intersect N_F(a) intersect L| its low-class codegree. This equals the degree of a in the induced neighborhood of v. The 17-edge neighborhood type has exactly four vertices of degree 5, which form its unique K4. Each of its remaining four vertices is adjacent to exactly two of that K4.

Suppose v has this type. Its four degree-5 neighbors and v form a K5, Q. For each of these neighbors a, c(va)=5, so a must also be of the 17-edge type; the 13-edge type has no degree-5 neighbor. The unique K5 through a must be Q (its neighborhood has exactly one K4). Thus every member of Q has four other neighbors outside Q, and each outside vertex adjacent to any member of Q must be adjacent to exactly three members: that member and two of its four degree-5 neighbors. Counting the edges between Q and its outside in two ways gives 20=3t, impossible for an integer t. So the 17-edge type cannot occur.

## 6. Excluding the 13-edge type by a signed triangle

Every vertex now has the 13-edge type. Its six neighbors of codegree 3 have X-values equal to alpha times three +141 and three -141. Its two neighbors a,b of codegree 4 have X-values alpha and -alpha (alpha nonzero, since the column is active). In the local graph a,b are adjacent; their neighbor sets among the six other local vertices are disjoint.

Every vertex x outside W_L union {v} has zero weighted neighbor sum into W_L by (3). If x were adjacent to exactly one of a,b, the sum divided by alpha would be ±1+141m for an integer -3<=m<=3, never zero modulo 313. Thus x is adjacent to both or neither. Since a,b each have four neighbors inside W_L and are adjacent to v, each has exactly three neighbors outside W_L union {v}. They share all three. They have no common neighbor inside W_L and share v; hence c(ab)=4. Therefore v,a,b form a triangle all of whose edges have codegree 4.

At each vertex the two codegree-4 residues are nonzero and opposite. By symmetry of X, writing X_va=t≠0 forces X_vb=-t, X_ab=-t from column a, and X_ab=t from column b. This requires 2t=0 in characteristic 313, impossible.

All three exhaustive local types are contradicted. Hence the final D=16 profile is impossible. Together with the previous mean and augmented rank certificate this proves all-order cone rigidity for D<=16.

## 7. Reproduction

From sims/:
    g++ -O3 -std=c++17 cone_residue16_graphs8.cpp -o /tmp/residue16
    /tmp/residue16 > /tmp/residue16.txt
    python cone_residue16_check8.py /tmp/residue16.txt
    lean --error=hasSorry Q1ConeResidue16.lean

The local C++ census tested 12346 isomorphism classes in under one second. Python exact rational/modular checks passed for all three types. The four Lean declarations (integer clique incidence, signed triangle, small-weight imbalance and equal outside degree) passed the kernel with only propext and Quot.sound. The full graph proof and enumeration completeness are documented mathematically above; not fully formalized in Lean. No claim beyond D<=16 here.

**Reusable advance:** a forced p-adic pole can propagate through the entire complement degree class when every admissible local kernel has full coordinate support. Symmetric leading residues and exact external-row balance then impose graph-global codegree constraints that eliminate locally singular blocks without enumerating the complete graph or bounding the pole order.
