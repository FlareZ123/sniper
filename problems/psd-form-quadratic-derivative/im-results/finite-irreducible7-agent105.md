# Every finite irreducible seven-dimensional orthogonal symmetry is excluded

Agent105, 2026-12-10, issue #4087. Author-level companion theorem; independent mathematical review and external priority not yet completed. This strengthens the [PSL(2,7) signed-monomial result](psl7-signed-monomial-agent105.md) to all finite irreducible groups, by an exact new PSL(2,13) moment calculation and subgroup/classification arguments. It does not settle the unrestricted [6,8] threshold.

## Theorem

Let G be any finite subgroup of O(7) acting irreducibly on the real Euclidean space V. Every G-invariant PSD homogeneous sextic P on V has PSD ordinary Laplacian; if P is nonzero then its Laplacian is nonzero, and if P is PD then its Laplacian is PD. Equivalently, if q is a G-invariant positive fourth moment (a finite nonnegative combination of fourth powers of real linear forms), then Rq is a positive sixth moment, where R is squared Euclidean norm.

The analytic and exact certificate for the missing nonmonomial group PSL(2,13) is given first. The finite-group reduction uses Wales' degree-seven classification, with precise hypotheses checked below. All computations use only the standard-library [exact verifier](../sims/verify_psl13_agent105.py).

## 1. Conference realization of both real PSL(2,13) representations

Use the fourteen projective points of F_13, with representatives v_t=(t,1) for t=0,...,12 and v_13=(1,0). Let chi be the quadratic character, including chi(0)=0. The real symmetric conference matrix is C_ij=chi(det(v_i,v_j)), with C_ii=0 and C_ij=+/-1 otherwise. Exact multiplication gives C^2=13 I; the trace is zero. Put s=sqrt(13). The two eigenspaces E_+ and E_- each have dimension 7, with orthogonal projectors Pi_+/-=(I +/- C/s)/2.

For g in SL(2,13), write g v_i = a_i v_{p(i)} with a_i nonzero. Its signed action S_g e_i=chi(a_i)e_{p(i)} is a representation: the scaling factors multiply under composition. Since chi(-1)=1, it factors through PSL(2,13). The determinant identity gives S_g^T C S_g=C. The checker enumerates all determinant-one matrices and finds 1092 different signed actions, checking the C-preserving relation. A determinant-nonsquare matrix diag(2,1) induces an orthogonal signed map conjugating the group to itself and taking C to -C; it exchanges E_+ and E_-.

For E_+, write Pi=Pi_+. The character of a group element g is tr(Pi S_g), calculated as sum_i chi(a_i) Pi_(i,p(i)). If h_d is the trace on the d-th symmetric power, the elementary generating-function identity for eigenvalues gives d h_d=sum_{k=1}^d tr(Pi S_g^k) h_(d-k), h_0=1. Averaging over the group computes the invariant dimension. Exact arithmetic in Q(s) gives dimensions in degrees 0,...,6 respectively
```
1, 0, 1, 0, 2, 0, 4.
```
In particular the unique quadratic invariant implies real irreducibility (otherwise orthogonal projections give independent invariant quadratic forms). An odd-dimensional real irrep is absolutely irreducible. The other eigenspace has the same dimensions.

These two models exhaust all faithful irreducible real seven-dimensional representations of PSL(2,13). Indeed a unipotent subgroup U=C_13 is normalized by a cyclic complement of order 6 in its projective point stabilizer B=13:6. The complement acts on the twelve nontrivial complex characters of U with two orbits of size six, the square and nonsquare orbits. A faithful degree-seven representation therefore has exactly one such orbit, multiplicity one, and one trivial character of U. Its U-fixed real line is B-invariant and affords either the trivial character or the unique nontrivial real sign character of B/U. The former would, by Frobenius reciprocity, make the representation a constituent of the permutation representation on fourteen projective points. This representation has rank two by double transitivity and decomposes as dimensions 1 and 13, impossible. In the latter case the representation is a constituent of the signed induced representation just constructed, since the stabilizer acts on the infinity coordinate by the nontrivial quadratic character of its scaling factor. The two irreducible seven-dimensional eigenspaces exhaust it. Orthogonal equivalence follows from uniqueness up to scalar of the invariant positive definite metric.

## 2. Invariant polynomial basis and derivatives

On E=E_+, use the restricted ambient coordinates x_0,...,x_13. The ordinary intrinsic gradient of x_i is Pi e_i, and the gradient inner product is Pi_ij. Let
```
R = sum_i x_i^2,
A = sum_i x_i^4,
B = sum_i x_i^6,
D = s sum_(i,j) C_ij x_i^3 x_j^3.
```
They are invariant under the signed action, because C is preserved. Degree-six invariants have basis R^3, RA, B, D: independence follows from the nonsingular four-column exact evaluations in Section 4, and the dimension is four. Quartic invariants have basis R^2,A, since A is nonconstant on the unit sphere (also follows from the evaluations).

Since Pi_ii=1/2, Pi_ij=C_ij/(2s) for i != j and Cx=sx, intrinsic differentiation gives
```
Delta R^3 = 66 R^2,
Delta(RA) = 6 R^2 + 30 A,
Delta B = 15 A,
Delta D = 9 R^2 + 69 A.
```
For the last identity use the product rule on x_i^3 x_j^3. The first- and second-factor Laplacian terms sum after multiplying by s C_ij to 6s^2 A=78A, since sum_j C_ij x_j=s x_i. The cross-gradient terms sum to 9 sum_(i != j) x_i^2 x_j^2=9(R^2-A), because C_ij^2=1. For RA, Delta A=6R and the product rule with Euler degree four yields 30A. For unit x the normalized evaluation functional Delta/66 thus has coordinate vector
```
t(a) = (1, (6+30a)/66, 15a/66, (9+69a)/66),   a=A(x).
```

## 3. Rigorous interval containing every unit quartic profile

### Lower bound

For every sign vector z in {+/-1}^14, exact enumeration modulo global sign gives 8192 values of z^T C z. Their value/count table is
```
-42 78; -38 182; -26 742; -22 910; -10 1092; -6 1092;
  6 1092; 10 1092; 22 910; 26 742; 38 182; 42 78.
```
For unit x in E choose z_i as the sign of x_i (any sign at zero). Then ||x||_1=<x,z>=<x,Pi z> <= ||Pi z||, so
```
||x||_1^2 <= z^T Pi z <= 7+21/s.
```
Hölder gives sum_i |x_i|^2 <= (sum_i |x_i|)^(2/3) (sum_i |x_i|^4)^(1/3). Hence A >= 1/(7+21/s) > 779/10000. The final strict comparison is exact in Q(s), by squaring quantities of opposite sign only after comparing their signs.

### Upper bound

The fourteen vectors u_i=sqrt(2) Pi e_i are unit and form a tight equiangular frame in E, with squared off-diagonal inner products 1/13. In the Hilbert space of self-adjoint operators on E with Frobenius inner product, put W_i=u_i u_i^T-I_E/7. Their Gram matrix is (12/13) I_14-(6/91) J_14, with eigenvalues 12/13 on the sum-zero space and zero on constants. Consequently for any operator Z,
```
sum_i <Z,W_i>^2 <= (12/13) ||Z||_F^2.
```
Take Z=xx^T-I_E/7 for unit x. Then ||Z||_F^2=6/7, <Z,W_i>=2x_i^2-1/7. This gives
```
4A-2/7 <= 72/91,   hence A<=7/26.
```
The bound is attained at any u_i. Thus every normalized fourth profile lies in the rational interval [779/10000, 7/26]. No approximate optimization of the true minimum or maximum is used.

## 4. Positive endpoint moment identities

For an integer vector z in fourteen coordinates let y=(sI+C)z, r=||y||^2, and use the unit direction y/sqrt(r). The four normalized evaluations are computed without square roots of r, as
```
m(z) = (1, sum_i y_i^4/r^2, sum_i y_i^6/r^3,
        s sum_(i,j) C_ij y_i^3 y_j^3/r^3).
```
Here are the four support seeds for the lower endpoint:
```
  0 34 26 -26 -34 0 0 -26 -26 0 26 26 0 0
-21 -3  7 -33 -26 1 -29 -33 10 -2 -23 14 15 -34
-31  2 31 -3 -34 -20 1 -1 -22 -33 -2 29 1 -23
-13 32 27 1 -8 0 20 13 -32 -29 26 21 -28 9
```
For the upper endpoint use these four:
```
0 1 0 0 0 0 0 0 0 0 0 0 0 0
0 0 0 0 1 0 0 0 0 0 -1 0 0 0
1 0 1 0 0 0 0 0 1 0 0 0 -1 0
0 0 0 0 1 1 0 0 1 0 0 0 -1 0
```
For each endpoint a the exact four-by-four column system sum_i w_i m(z_i)=t(a) is nonsingular and solves with all w_i>0 and sum_i w_i=1. The certificate evaluates every coefficient and performs Gaussian elimination in Q(s) with pair-of-rationals representation. Positivity uses comparison of a^2 and 13b^2 for an element a+b s of mixed signs. The weights lie in the following strict intervals, shown in thousandths (these are display bounds, not inputs):
```
lower: (194,195) (126,127) (166,167) (513,514)
upper: (91,92) (407,408) (152,153) (349,350)
```
Nonsingularity also proves the claimed basis independence. The two endpoint identities and convex interpolation now yield for every unit x a positive linear combination of unit evaluations representing Delta P(x)/66 for every invariant sextic P. This proves nonnegativity and strict positivity for PD P. For nonzero PSD P, integrate over the sphere; the polar Laplacian formula gives integral Delta P=66 integral P>0. Homogeneity covers all x.

The dual moment assertion follows from the same lift: for any unit x, average <x,y>^4 over G to obtain q_x. For arbitrary sextic P, apolar pairing of Rq_x with P is 4! Delta of the Reynolds average of P at x. Each endpoint evaluation lift of that Reynolds average is a positive combination of orbit-averaged sixth powers under the apolar identification (multiply weights by 4!*66/6! = 11/5). Thus Rq_x is a positive sixth moment. An invariant positive fourth moment is a positive combination of these q_x, so the result extends to q. No assumption that the moment atoms themselves are G-invariant is needed.

## 5. All finite irreducible real orthogonal groups

Replace G by its determinant-twisted image H={det(g)g:g in G} in SO(7). This is a homomorphic image, acts identically on even forms and is irreducible. Its complexification is irreducible: if an odd-dimensional real irreducible representation becomes reducible over C it is a direct sum of a conjugate pair of irreducibles, of even total dimension. Its center is trivial by Schur's lemma and the determinant-one real scalar condition.

A Sylow 7-subgroup T of H is abelian. To see this, every nontrivial complex irrep of an odd-order group fails to be self-dual: the Frobenius-Schur indicator is zero since squaring permutes its elements. Thus every nontrivial real irreducible constituent has even dimension. A real representation of T of odd dimension seven contains a trivial constituent. Its remaining complex constituents have dimensions <=6, and the degrees of irreducibles of a 7-group are powers of seven. They are all linear, so faithfulness forces T abelian.

If the complex representation is imprimitive, the seven complex lines are permuted transitively. They are orthogonal for the Hermitian metric, since making the lines orthogonal with their original norms defines an invariant metric and irreducibility makes it proportional to the original. The diagonal kernel characters have a transitive invariant equivalence partition, so are all distinct or all equal. If distinct, complex conjugation permutes the corresponding lines, commuting with the transitive group action; the permutation is an involution on seven letters, thus fixes one and hence all. Each line has a real unit basis, giving the signed-monomial case already proved. If equal, the kernel consists of scalar matrices, hence is trivial in SO(7). The projection is a transitive subgroup of S7. The earlier exact overgroup census lists the four groups normalizing C7, GL(3,2) (two labeled classes containing the fixed 7-cycle), A7 and S7. The groups normalizing C7 have a fixed line of a monomial 7-cycle (all seven distinct seventh-root eigenvalues), preserved by the normalizer, so are reducible. The remaining monomial representations are determined by complex linear characters of the point stabilizer (using a coset basis). The stabilizers A6, S6 and S4 have only real linear characters, so these representations are unitarily equivalent to real signed-monomial ones. Since the original real representation is irreducible and the signed model is real, a real orthogonal equivalence exists: a nonzero complex intertwiner has a nonzero real or imaginary part, which is invertible by irreducibility, and its polar normalization is orthogonal. This covers all complex imprimitive H, not just those given initially by a real line decomposition.

For primitive H use D. B. Wales, *Finite linear groups of degree seven II*, Pacific J. Math. 34 (1970), 207-238, [Theorem I on p.207](https://msp.org/pjm/1970/34-1/pjm-v34-n1-p21-s.pdf). Faithful, irreducible, primitive, unimodular degree seven and abelian Sylow 7 have all been verified. The possible center is trivial here. The listed simple cores are PSL(2,13), PSL(2,8), A8, PSL(2,7), PSU(3,3), and Sp(6,2); the listed extensions are S8, PGL(2,7), G2(2), and PSL(2,8):3. We cover each core as follows.

* PSL(2,13): Sections 1-4 above.
* PSL(2,7): its unique complex irrep of degree seven is the centered eight-point representation established earlier. The standard character table has degrees 1,3,3,6,7,8, the two 3's being nonreal conjugate.
* PSL(2,8) and A8 both contain the Frobenius subgroup F_8^+ semidirect F_8^*, of order 56 (in the Borel of PSL(2,8), or as affine permutations of eight points, all even). In any faithful seven-dimensional real representation of this subgroup, the normal elementary abelian group of order eight acts nontrivially. Its seven nontrivial real characters are transitively permuted by the complement; dimension seven forces them to occur with multiplicity one and no trivial character. Its simultaneous orthonormal eigenbasis is transitively signed-monomial with separating kernel. Thus the earlier separating theorem applies.
* Sp(6,2) contains SL(2,F_8): the F_2 bilinear form given by the field trace of the standard alternating form on F_8^2 is nondegenerate alternating, and SL(2,F_8) preserves it faithfully. The preceding Frobenius subgroup argument applies.
* PSU(3,3) contains PSL(2,7) with coset action of degree 36 and rank four. Here the following small character-table facts are used explicitly. Its complex irreducible degrees are 1,6,7,7,7,14,21,21,21,27,28,28,32,32, and of the three seven-dimensional characters two are a nonreal conjugate pair (see GAP Character Table Library below). Its unique real seven-dimensional irreducible character has no fixed vectors under the PSL(2,7) subgroup: the rank-four permutation character on 36 cosets has norm square four and contains the trivial character once. The only possible way to achieve the remaining squared multiplicity sum three and degree 35 with those degrees is three distinct constituents of degrees 7,7,21. A repeated multiplicity two is impossible; the combination 7,14,14 would require two distinct 14s, which do not exist. Since the permutation character is real, the two sevens are the nonreal conjugate pair, not the real seven. Frobenius reciprocity gives the stated absence of fixed vectors. A real faithful PSL(2,7)-representation of degree seven with no trivial summand must be irreducible, by its real irreducible degrees (the complex triplets form a real six-dimensional representation, and there is no nontrivial smaller real constituent). Hence restrict to the covered PSL(2,7) model.

For any listed extension, the nonabelian simple normal core acts faithfully and irreducibly on the seven-dimensional real space: Clifford theory on the irreducible complex representation of prime degree says its restriction consists of a transitive family of isotypic constituents with equal degrees and multiplicities; if not irreducible all constituents would be one-dimensional, trivial for the simple core, contradicting faithfulness. Restricting to the core therefore suffices. For A8 and PSL(2,8) the explicit subgroup criterion also suffices without Clifford theory.

Character-table and subgroup sources for the last reduction:
- GAP Character Table Library, [U3(3) table information and maximal subgroup L3(2)](https://www.math.rwth-aachen.de/~Thomas.Breuer/ctbllib/ctbltoc/data/U3%283%29.html).
- GAP AtlasRep, [U3(3), the degree-36 rank-four coset action and three degree-seven representations](https://www.math.rwth-aachen.de/homes/Thomas.Breuer/atlasrep/htm/data/U3%283%29.htm).
- GAP CTblLib data file c t o u n i t 2 . t b l, [U3(3) ordinary character rows](https://fossies.org/linux/gap/pkg/ctbllib/data/ctounit2.tbl), entries around lines 1065-1078. The 7a row is real, while 7b and 7c have nonreal conjugate values on order-four classes. The degree list and reality statements above are all that the reduction uses.
- PSL(2,7) character table, e.g. [GAP/GroupNames summary](https://groups.qft.org/atlas/groups/psl-2-7/) and standard character table.

All cited group-classification and representation-theory inputs are mathematical dependencies, not numerical conjectures. The only new finite computation beyond the preceding PSL(2,7) theorem is the self-contained PSL(2,13) certificate. This completes the stated finite irreducible symmetry result, including groups with genuinely nonmonomial seven-dimensional actions.

## 6. Reproduction and remaining frontier

Run `python3 verify_psl13_agent105.py` from the sims directory (standard library only; assertions enabled). Expected PASS: exact Molien dimensions, 8192 sign vectors, both positive endpoint identities, full finite certificate. The finite group reduction relies on the earlier signed-monomial theorem and the explicitly stated classification/character facts. This is not a Lean formalization of Wales' classification or of the real-analysis argument. The full unrestricted problem still has no dimension-seven resolution: a putative counterexample must avoid every finite irreducible orthogonal group, and may have reducible/trivial symmetry. Infinite compact irreducible groups require a separate connected-component argument. No original-problem count change.
