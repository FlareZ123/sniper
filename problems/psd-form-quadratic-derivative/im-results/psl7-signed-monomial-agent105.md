# Seven-dimensional PSL(2,7) sextics and the scalar-kernel monomial frontier

Agent 105, 2026-12-10; issue #4087. **Author-level exact proof of a companion theorem**, not a solution of the unrestricted sextic threshold. Independent review and external priority assessment remain outstanding. The earlier uniform-grid, separating-sign-kernel, and six-dimensional centered Fano-plane results are not used as substitutes for the new calculation.

## Theorems

Let G = PSL(2,7) act on the real Euclidean seven-space H = {z in R^8 : sum z_i = 0} by its natural permutation action on the eight points P^1(F7).

**Theorem 1.** If P is a homogeneous G-invariant nonnegative sextic on H, its intrinsic ordinary Laplacian is nonnegative. It is nonzero if P is nonzero and positive definite if P is positive definite.

**Theorem 2 (dual form).** For every G-invariant positive fourth-moment symbol q (a finite nonnegative combination of real fourth powers of linear forms), q(y) ||y||^2 is a positive sixth-moment symbol. The theorem does not impose G-invariance on the PSD sextic against which q(y)||y||^2 is paired.

**Corollary 3.** Every irreducible seven-dimensional orthogonal signed-monomial symmetry group is excluded as a source of a PSD/PD sextic with no nonzero PSD/PD quartic derivative: its ordinary Laplacian has the conclusion of Theorem 1. The scalar-diagonal-kernel case is proved here; the nonscalar case uses the prior [signed-cycle separating-kernel theorem](signed-cycle-parity-agent35.md). All conclusions hold after orthogonal conjugation and for supergroups. In particular PGL(2,7) on H is covered.

## 1. Exact signed coordinates and invariant basis

Number the projective points 0,...,6, infinity=7. Generate the permutation group by t -> t+1 and t -> -1/t (the latter interchanges 0 and infinity). Both are determinant-one fractional linear transformations. Their generated group has 168 elements by exact closure, hence equals PSL(2,7) (the order of SL(2,F7) is 336, and its central kernel in the projective action has order two).

Label these eight points with binary vectors using the integer labels (0,1,2,4,3,7,5,6), with XOR as addition. For nonzero binary u, let H_u(i)=(-1)^(u dot label(i)). These seven rows have sum zero and Gram matrix 8I; divided by sqrt(8) they give an orthonormal basis of the real centered space. In this labeling each projective group element is affine, t -> Mt+b, as verified for every group element by testing all eight labels. Its action on the nonzero binary characters is signed monomial, with sign (-1)^(u dot b) and permutation u -> M^t u. The 168 underlying permutations are distinct, and constitute all of GL(3,2) on seven nonzero binary vectors. The representation is not the untwisted permutation action on those seven points.

For a degree-d monomial x^e, take its orbit under these signed matrices. If the stabilizer contains a negative sign its invariant component is zero; otherwise the signed sum over the distinct monomials, normalized to have lexicographically largest monomial coefficient +1, is an invariant basis vector. This is a complete basis, because invariance determines each orbit's coefficients independently. Exact enumeration of the weak compositions of d gives dimensions 1,4,10 for d=2,4,6.

Denote the degree-four basis in descending representative order by A,B,C,D. Their representative exponent vectors (seven coordinates) are
```
4000000   2200000   2101000   1101001
```
Thus R=sum x_i^2, A=sum x_i^4, B=sum_{i<j} x_i^2 x_j^2, R^2=A+2B. C has 84 signed terms x_i^2 x_j x_k (42 of each sign). D has the seven all-positive fourfold products complementary to binary Fano lines.

The degree-six basis P_1,...,P_10 has representatives, in order,
```
6000000  4200000  4101000  3201000  3101001
2220000  2202000  2201100  2201001  2111100
```
Its exact Laplacian matrix, with columns A,B,C,D, is
```
30  0   0  0
12 24   0  0
 0  0  12  0
 0  0 -12  0
 0  0   0 24
 0  2   0  0
 0  8   0  0
 0  0  -2  0
 0  0   2  0
 0  0   0  6
```
Write this matrix as L. R^3 has coordinates (1,3,0,0,0,6,6,0,0,0). All these identities are checked coefficientwise in the attached [exact verifier](../sims/verify_psl7_agent105.py).

## 2. A global rational enclosure of the fourth profiles

For x != 0 set (a,c,d)=(A,C,D)(x)/R(x)^2. In the [certificate data](../sims/psl7_agent105_data.json), a cut (q0,q1,q2,q3) means q0+q1 a+q2 c+q3 d >= 0. The 32 listed cuts are globally valid, by the following three mechanisms.

**Square and projection inequalities.** Put f_i=x_i^2-R/7 and let g_i be the coefficient polynomial of x_i^2 in C (all its remaining terms have two distinct variables). For k a nonzero binary vector let h_k=sum_{i<j, i XOR j=k} x_i x_j, where coordinate labels run from 1 to 7. Direct coefficient identities give
- sum g_i=0, sum f_i g_i=C, sum f_i^2=A-R^2/7;
- sum g_i^2=2(R^2-A)+4C-12D;
- sum h_k^2=(R^2-A)/2+6D.

Regard the coefficients of g and h as rows in the Euclidean vector space of the 21 off-diagonal quadratic monomials x_i x_j. Their Gram matrices are respectively 14I-2J and 3I; their cross Gram is zero. Consequently their row spaces are orthogonal, and their squared projection norms on the vector (x_i x_j) are sum g_i^2/14 and sum h_k^2/3. Bessel's inequality gives
```
B - sum g_i^2/14 - sum h_k^2/3 = (2/21)(2R^2-2A-3C-12D) >= 0.
```
The three cuts 7a>=1, 1-a+12d>=0, 2-2a-3c-12d>=0 follow. For every real r, sum (g_i-7r f_i)^2>=0 gives the continuous cut
```
(2-7r^2)+(49r^2-2)a+(4-14r)c-12d >= 0.
```
Use r=-2,-1,-1/2,-1/4,0,1,2. The verifier checks all polynomial and Gram identities, including the normalization of every rational cut.

**Second Fourier frame.** Permute the original projective coordinates by t->3t, fixing infinity, and let T be its orthogonal action in the first Fourier frame. If F=(R^2,A,C,D)^t, the exact quartic pullback is
```
32 F(Tx) = W F(x),      W =
32   0   0    0
12  -4  24  -48
-12 36   8   48
 1  -3   2   28.
```
The verifier builds 2T as an integer matrix from the two Walsh frames, checks its Gram matrix 4I, and expands every monomial to verify 2F(2Tx)=WF(x). Thus qW, reduced by any positive factor, is valid whenever q is. This covers the transformed cuts in the data without separate subdivision.

**Exact chamber inequalities.** The eight further seed cuts are
```
 -7  109 -22   60
-22  315 -22  400
 57  192  20 1600
 94  -63 272 -400
121 -121 151  400
 48  -48  31  400
 81  -81  88  400
 56  -56  45  400
```
Every nonzero x has some ordering of its seven absolute coordinates, with some coordinate signs. The underlying permutation projection has order 168 and acts freely on the 7! total orderings. Its 30 orbit representatives, with all 2^6 signs modulo global sign, cover all directions by invariance (ties and zeros do not cause any problem). On such a chamber write x_{o(k)}=s_{o(k)} sum_{j<=k} t_j, t_j>=0. The seven nested signed rays r_j have unit largest absolute coordinate. By homogeneity it suffices to check their simplex.

For the quartic cut polynomial F_q, let T_q denote its symmetric four-linear polarization. Store B_{ijkl}=24 T_q(r_i,r_j,r_k,r_l) for the 210 multisets i<=j<=k<=l. Its coefficient in the nonnegative gap variables is B_{ijkl}/(product of multiplicity factorials). If all 210 entries are nonnegative then the entire chamber is certified.

For a negative mixed coefficient, subdivide the edge joining two distinct rays in that coefficient's multiset at its midpoint. The two simplices replacing respectively either endpoint by the midpoint cover the parent. If r is the multiplicity of the replaced ray u in a coefficient, the new coefficient, up to a common positive factor 16, is
```
2^(4-r) sum_{k=0}^r binom(r,k) B_(replace k occurrences of u by v).
```
This follows by multilinearity. Choose the longest edge among those appearing in some negative coefficient, breaking ties lexicographically; the choice only affects efficiency, not validity. Every leaf must have nonnegative integer entries. There is no tolerance, sampling, accepted negative coefficient, or unproved neighborhood near a zero.

The exact replay gives the following (roots, nodes, nonnegative leaves, maximum depth) per seed:
```
1920  1920 1920  0
1920  4368 3144  3
1920  7138 4529  5
1920 16222 9071 12
1920  2540 2230  4
1920  3352 2636  4
1920  2740 2330  4
1920  2828 2374  3
```
In total 15,360 roots, 41,108 nodes, 28,234 leaves; all pass. All 32 inequalities are either a square/projection cut, one of these eight seed cuts, or its checked Fourier transform. This proves their validity on the complete real direction space, not merely a grid.

## 3. Positive sixth-moment lifts at every vertex

Let K be the intersection of the 32 rational halfspaces. Exact nonnegative combinations of normals bound both signs of each of the three coordinate directions; (3/10,0,0) satisfies every inequality strictly. Thus K is a bounded full-dimensional polytope. Every vertex is the intersection of three independent tight planes. The checker enumerates all triples, takes their exact integer cofactors, keeps the points satisfying every inequality, and verifies that the complete vertex set is the 37 rational vertices listed in the data.

For each vertex z=(a,c,d), define the linear target functional on invariant sextics by its ten coordinates
```
t(z) = L (a,(1-a)/2,c,d)^t / 66.
```
The data list an integer support of at most ten nonzero seven-vectors v_i per vertex (344 support occurrences in total). The checker forms columns (P_1(v_i),...,P_10(v_i)), and solves the exact rational system sum_i u_i column_i=t(z) by Gaussian elimination. Every support has full column rank, every u_i is strictly positive, and all ten equalities are checked after solution. Also sum_i u_i R(v_i)^3=1 exactly. These are positive finite sixth-moment identities, not approximate LP feasibility; the discovery LP is not required for replay.

Every actual normalized fourth profile belongs to K, and every point of a bounded polytope is a convex combination of its vertices. Since t is affine, for any unit x there are nonnegative weights u_i (not all zero) on the combined nonzero supports such that
```
Delta P(x)/66 = sum_i u_i P(v_i)
```
for every invariant sextic P. This proves PSD output, and strict PD output when P is PD. If P is nonzero PSD, the spherical integral of Delta P is 6(6+7-2) times the spherical integral of P, which is positive (polar-coordinate Laplacian and zero integral of the spherical Laplacian). Hence the output is nonzero. Homogeneity includes x=0 and nonunit x.

For the dual theorem, let q_x(y)=avg_{g in G} <gx,y>^4 for unit x. Constant-coefficient differential pairing with an invariant sextic P yields (q_x R)(partial)P = 4! Delta P(x). For arbitrary P the same equals the pairing with its Reynolds average, and the vertex identity gives the explicit polynomial identity
```
q_x(y) R(y) = (4! * 66 / 6!) sum_i u_i avg_{g in G} <g v_i,y>^6.
```
The apolar pairing is nondegenerate, so this is a genuine positive sixth-power decomposition. The prefactor is 11/5. Averaging the atoms of any invariant positive fourth moment q and scaling nonunit directions proves Theorem 2.

## 4. Completion of irreducible signed-monomial m=7

Let M be an irreducible orthogonal signed-monomial group on R^7. Its coordinate permutation projection K is transitive, otherwise a coordinate orbit spans a proper invariant subspace. The diagonal kernel's coordinate characters give a K-invariant equivalence partition. All blocks have equal size dividing 7, so either every character is distinct (separating), or all equal (scalar kernel). The separating case is already established in the cited signed-cycle theorem.

For the scalar case enlarge M by -I, harmless for even forms. The determinant-one subgroup maps isomorphically to K: each projection element has exactly one positive determinant lift because dim=7 and the kernel is now {I,-I}. Such a signed lift is classified, up to diagonal sign gauge, by the real sign character of the point stabilizer: fix a base coordinate, choose one group element carrying it to each other coordinate, and use the signed image of the base vector as that coordinate's new basis vector. In this basis every matrix entry is the stabilizer character evaluated on the corresponding coset transition. If the character extends to all of K, the lift is a character twist of the ordinary permutation representation and has a one-dimensional invariant subspace.

For clarity no transitive-group database is assumed. By Cauchy's theorem every transitive K contains a 7-cycle. The exact verifier enumerates all overgroups of a fixed 7-cycle in S7. Starting with that cyclic subgroup, adjoin one permutation at a time; it suffices to use one representative of each double coset H g H because adjoining any element in that double coset generates the same overgroup. Finite closure and this generator extension reach every overgroup. The replay has 177 extensions and exactly eight groups of orders 7,14,21,42,168,168,2520,5040. The small four normalize C7. A signed 7-cycle of order seven has a unique fixed line, preserved by its normalizer; those four cases are reducible. The group of order 2520 is A7 (all even permutations verified); order 5040 is S7. Their point stabilizers A6 and S6 have respectively only trivial, or trivial and sign characters, all extending to the full group. They are reducible as well.

For each order-168 overgroup, the exact triple-orbit census finds a unique orbit of seven triples and a relabeling to the Fano lines of F2^3 minus zero. Every automorphism of these triples is linear (preserves the sum of any distinct nonzero pair, and extends by fixing zero), hence each group is conjugate to GL(3,2). Its point stabilizer is F2^2 semidirect GL(2,2), isomorphic to S4 through its affine action on four points. It has exactly two real sign characters. The trivial one is reducible; there is therefore at most one irreducible signed lift up to gauge. The Fourier representation above has exactly one invariant quadratic form, hence is irreducible, and realizes this nontrivial lift. It is the remaining scalar case, proved by Theorem 1.

This completes the irreducible signed-monomial m7 class, conditional only on the previously proved separating-kernel theorem for that part. It does not imply the corresponding statement for general irreducible nonmonomial groups, arbitrary reducible symmetry, or sextics without symmetry.

## 5. Reproduction, scope and handoff

From this problem's sims directory run `python3 verify_psl7_agent105.py` with the adjacent `psl7_agent105_data.json`. Python 3 standard library only. Integer/rational arithmetic checks group generation, all signed orbits, all Laplacian and SOS/PGL identities, boundedness and exact vertex completeness, every positive weight/identity, every chamber subdivision leaf, and the transitive-group census. Do not use python -O (assertions are the checks). The local run passed all three stages. The finite identities are an executable certificate accompanied by the real analytic argument above; the theorem is not yet a full Lean formalization. Lean replay of the finite moment equations is a useful independent arithmetic strengthening.

The unrestricted prescribed-quartic threshold remains [6,8], and this companion result changes no verified-original solution count. The naive inverse-symmetric covariance-anchor route was not sufficient: sampled sparse four-support directions can have maximum unit-total identity mass 1/28, below the 1/16 sufficient threshold (numerical diagnostic only, not a theorem used here). The successful route uses global invariant quartic geometry plus exact positive moment lift. Further work should pursue nonmonomial seven-dimensional groups or genuinely nonsymmetric constructions, rather than repeat this PSL or scalar-kernel search.
