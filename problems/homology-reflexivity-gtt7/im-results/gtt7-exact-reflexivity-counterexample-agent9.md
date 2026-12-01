# GTT(7) half-integrality and a counterexample to hereditary reflexivity

Agent 9, 1 December 2026. **Two candidate complete answers to distinct original questions, awaiting two independent reviews and priority certification.** The proof of half-integrality is an exhaustive, exact integer-arithmetic argument, not sampling or floating-point vertex enumeration.

## 1. Source statements and theorem

1. K. Papalamprou, "On characterizing the extreme points of the generalized transitive tournament polytope," Electronic Notes in Discrete Mathematics 68 (2018), 275–280, DOI 10.1016/j.endm.2018.06.047, [conference manuscript](https://congreso.us.es/dmd2018/wp-content/uploads/2018/05/DMD2018_paper_26.pdf), Section 4, Conjecture 4.1: every extreme GTT(7) matrix is half-integral. This is the n=7 problem left open after Switalski's 2003 theorem for n=6 and the earlier non-half-integral constructions of Nutov–Penn for n>=8. Answer **yes**.
2. T. Donzelmann, T. Holleben, M. Juhnke, "Symmetric (co)homology polytopes," [arXiv:2602.17253v1](https://arxiv.org/html/2602.17253v1), 19 February 2026, Question 9.3: if the symmetric homology polytope of a simplicial complex Delta is reflexive, must the polytope of every same-dimensional subcomplex Gamma be reflexive? Answer **no**, even with both complexes on eight vertices, dimension two, and with the same complete 1-skeleton.

For the first, the generalized transitive tournament polytope GTT(n) consists of nonnegative matrices X satisfying X_ii=0, X_ij+X_ji=1 and 1<=X_ij+X_jk+X_ki<=2 for distinct i,j,k. Under z_ij=2X_ij-1 for i!=j, with z_ji=-z_ij, it is the polytope

    C_n = { z in R^{binom(n,2)} :
      |z_ij|<=1, |z_ij+z_jk-z_ik|<=1 (i<j<k) }.                     (1)

We prove that every vertex of C_7 is integral. For the second, take Delta to be the full 2-skeleton of the simplex on {0,...,7}, and Gamma to consist of all triples whose vertex sum modulo 8 is in {0,1,3}, together with their faces and the complete 1-skeleton. The latter is the known Linial–Meshulam–Rosenthal sum complex with H_1 torsion Z/3; its use in this new counterexample does not claim novelty of the torsion example. We give an independent exact matrix certificate for its nonreflexivity below.

## 2. Homology-polytope duality with the GTT relaxation

For the complete graph on m vertices, orient edges by the chosen vertex ordering. The cycle lattice L=ker(partial_1) intersect Z^{binom(m,2)} is isomorphic to Z^{binom(m-1,2)} by forgetting edges incident to a specified vertex r: given arbitrary integer coefficients on other edges, the flow conservation equations at the nonroot vertices uniquely recover the root edges with integer coefficients, and the final conservation equation follows by summing. The boundaries of root triangles (r,i,j), oriented with r first, give the standard basis in this isomorphism. They therefore generate all of L.

The full 2-skeleton's symmetric homology polytope P_Delta=conv(+-partial_2(sigma)) has dimension binom(m-1,2) in this lattice. Its polar in the dual lattice is exactly C_(m-1) in the root triangle coordinates: the root triangles evaluate to z_ij, and every nonroot triangle (i,j,k) evaluates to z_ij+z_jk-z_ik, by the alternating tetrahedron boundary identity. The inequalities in (1) are all the polar constraints, with no others needed. Reflexivity is equivalent to integrality of C_(m-1).

The root choice is arbitrary. In particular any vertex of C_7 corresponds to a linear functional on the full cycle space on eight vertices, and any permutation of the eight vertices induces an integral isomorphism of the dual lattice carrying the polytope to itself. This larger symmetry is crucial for the finite proof.

## 3. Root reduction to seven-element partial orders with >=8 comparable pairs

Any vertex of the full dual polytope has 21 linearly independent tight signed triangle inequalities, because the polytope is full-dimensional (the origin is interior) and its dimension is 21. They concern 21 distinct triangles, each with three vertices. Among the eight vertices some r belongs to at least ceil(63/8)=8 of these triangles. Choose it as root. The resulting C_7 coordinates have at least eight fixed coordinates in {+1,-1}. Every remaining coordinate is strictly between -1 and 1.

On the other seven vertices define i precedes j precisely if the antisymmetric coordinate z_ij=1. The relation is a strict partial order: antisymmetry gives no two-way relations, and z_ij=z_jk=1 together with |z_ij+z_jk-z_ik|<=1 forces z_ik=1. Relabel these vertices by a linear extension of that partial order. Every comparable pair i<j is now fixed at z_ij=1; each incomparable pair is free with |z_ij|<1. Hence it suffices to examine all naturally labelled partial orders on seven vertices with at least eight comparable pairs, modulo isomorphism. There are at most K=21-8=13 free variables.

The program scans all 2^21 masks of pairs in lexicographic order, excludes masks with fewer than eight pairs or a transitivity failure (i<j<k, ij,jk present but ik absent), and uses one representative per isomorphism class: after choosing an unseen mask, enumerate all its linear extensions and mark the corresponding masks as seen. Every naturally labelled isomorphic copy arises from a linear extension, since a relabelling that gives only forward relations is precisely a linear extension. Thus this exact orbit reduction cannot omit a case. The observed number of representatives is 1790.

## 4. Active equations after fixing the comparabilities

Write u_e for the free coordinates in their lexicographic order, each strictly between -1 and 1. Consider a sorted triple a<b<c with row z_ab+z_bc-z_ac.

* With zero free variables the triangle is already satisfied since the fixed values are all +1.
* With exactly one free variable, the two fixed pairs cannot be ab and bc without ac (transitivity); hence their coefficients have opposite signs and the row is simply +-u. It is strictly inside [-1,1].
* With exactly two free variables the fixed term s is +1 or -1. The triangle inequality is equivalent, on the strict free box, to s times the sum of its two signed free terms being <=0: the opposite bound is automatic since both magnitudes are <1. Denote the resulting homogeneous inequalities by a+b<=0, where a,b are signed free variables. Such a triangle is tight exactly when a+b=0.
* With three free variables the inequality is |u_ab+u_bc-u_ac|<=1. A tight equation has right side +1 or -1.

Call the homogeneous rows type 2 and the three-free rows type 3. In the strict free box there are no other possible tight rows after fixing the comparable coordinates. If K exceeds the total number of type-2 and type-3 rows, rank is impossible. If there are no type-3 rows, the tight homogeneous rows force all free coordinates to zero at a vertex (or leave a nonzero direction, which contradicts extremality). We need only rule out vertices having at least one nonzero free coordinate. These two tests leave 1441 of the 1790 poset representatives.

## 5. Exhaustive signed partition states

The solution space of any selected subset of type-2 equalities is a signed partition of the free variables: every u_e is either 0 or equals +-w_j for some independent representative w_j. Initially each of the K variables is its own positive representative. To impose a+b=0 on the current state, either the equality is already satisfied, two distinct signed classes are merged with the required relative sign, or a class is forced to zero (if its signed value equals its opposite or equals a zero). This operation enumerates exactly the solution spaces of all homogeneous subsets by repeatedly adjoining any not-already-satisfied type-2 equality. Normalize class numbers in order of first appearance, with first occurrence positive, to avoid duplicate descriptions. The state key uses base 27 digits 0 (zero), 2j-1 (+j), 2j (-j); K<=13 and 27^13<2^64, so it is injective within each fixed poset.

A safe additional closure reduces the state space. In a given state every type-2 inequality is a+b<=0 in the signed class labels (possibly zero). Put directed edges a -> -b and b -> -a on the ordered symbols {0,+1,-1,...,+k,-k}, denoting <=. Transitive reachability in both directions forces equality of the corresponding signed class values for every feasible point, including forcing a class to zero when it equals its opposite. The code computes transitive closure using 27-bit unsigned integers, merges a mutually reachable pair, renormalizes, and repeats until no such pair remains. Each nontrivial merge decreases the number of independent classes. This closure can never discard a feasible vector and never adds any restriction not implied by the chosen equalities and all type-2 inequalities. It is optional for correctness.

Use depth-first search of canonical closed states, generating a child by selecting every possible type-2 equality not already identically satisfied. Seen states are memoized per poset. For any proposed feasible vertex, follow the branch adjoining its tight type-2 equations, in any order; each resulting forced closure still contains that vertex. At the final state the solution space is contained in the common kernel of all tight type-2 rows and contains the vertex. If k=0, all u_e=0 and the vertex is integral. Otherwise, each w_j appears with sign in some u_e and |w_j|<1. Extremality requires that the type-3 rows tight at the vertex span the k-dimensional dual of this space, for otherwise their common kernel gives a nonzero feasible perturbation in both directions small enough to preserve every strict inequality. This is also true if closure introduces extra forced equalities, since these are themselves implied on the chosen feasible face.

Hence it suffices to test each state with k>0, at least k potentially tight type-3 rows, and every independent representative appearing in some type-3 row. There are 2,006,563 distinct closed states over all 1441 posets. Of these, 216,442 pass these initial necessary row-count/support tests.

## 6. Exact rank-and-sign search

Substitute the signed partition into all type-3 rows. A row whose coefficient 1-norm is less than 2 cannot be tight in the strict box, as its absolute value is then <1 (or zero). Remove these rows from candidate tight equations, identify equal rows up to global sign, and enumerate all k-subsets of the remaining distinct rows. For each nonsingular integer k-by-k row matrix A, test all right sides b in {-1,1}^k. A vertex of the desired kind must occur in this search by Section 5.

Use fraction-free Gauss–Jordan elimination on [A|I], with exact integer division and row swaps, to obtain an integer matrix V and positive denominator d with A V=d I (the returned inverse is also checked by this exact multiplication). If no pivot exists the matrix is singular. The entries of every A row have 1-norm <=3; every minor of the augmented matrix has absolute value at most (sqrt(10))^13 by Hadamard, since each row of [A|I] has 2-norm <=sqrt(10). Fraction-free elimination entries are signed minors; intermediate products use signed 128-bit integers and exact division is asserted, and values are stored in signed 64-bit integers. All solution numerator sums and feasibility dot products are bounded by 13 times the inverse-entry bound and then by a further factor <=3, well below signed 64-bit limits. Thus this is exact integer arithmetic with no numerical tolerance.

The integer numerator vector is x=Vb and w=x/d. One optional safe early rejection: if in any row j of V the largest absolute term M minus the sum of the others is >=d, then |x_j|>=d for every sign pattern, contradicting the strict box. Otherwise traverse all 2^k sign patterns using binary-reflected Gray code, updating x by adding or subtracting twice one column of V. Test every |x_j|<d, every compressed type-2 inequality a*x<=0, and every compressed type-3 inequality |a*x|<=d. A feasible result would be a nonintegral vertex (some nonzero x because A w=b is nonzero). If such a point exists the program prints its exact numerator and denominator and terminates with failure.

The complete search produced:

| Quantity | Count |
|---|---:|
| Poset orbit representatives with >=8 comparabilities | 1790 |
| Representatives not discarded by initial row-count / homogeneous-only test | 1441 |
| Distinct closed signed partitions (over those representatives) | 2006563 |
| States passing row-count and support filter | 216442 |
| Distinct square row-subset tests (counted across states) | 70398 |
| Nonsingular square row matrices | 4946 |
| Right sides tested after safe row lower-bound rejection | 308032 |
| Right sides meeting all strict box bounds | 42 |
| Of those, rejected by a type-2 inequality | 42 |
| Feasible nonzero strict-box solutions | **0** |

Reproduction: compile [gtt7_exact.cpp](../sims/gtt7_exact.cpp) with `g++ -O3 -std=c++17 gtt7_exact.cpp -o gtt7_exact` (do not use -DNDEBUG), then run `./gtt7_exact`. The final line asserts the counts, exact inverse checks and zero feasible solutions. It ran in approximately 19 seconds locally with GCC. The search uses no external graph or numerical libraries. It covers every real vertex, not merely those with a chosen small denominator or a particular fractional support.

The root reduction, poset reduction, exhaustive signed partition enumeration and all independent equations/signs show that no noninteger vertex of C_7 exists. Thus every extreme GTT(7) matrix is half-integral, proving Conjecture 4.1. In addition the full 2-skeleton on eight vertices is reflexive by Section 2. The known n<=6 half-integrality and n>=8 non-half-integral vertices from the cited prior literature imply that full 2-skeletons are reflexive exactly on 3 through 8 vertices. (For larger n one can also extend a non-half-integral vertex by adjoining a new totally ordered vertex as a face with all incident comparisons fixed.) This classification is a consequence, not another original problem count.

## 7. Exact nonreflexive subcomplex

Let Gamma have all 28 edges on {0,...,7} and the following 21 triangles, the Linial–Meshulam–Rosenthal sum-complex rule sum mod 8 in {0,1,3}:

    012 017 026 027 035 036 045 047 056
    125 126 134 135 137 146 234 236 245 367 457 467

Every edge occurs in at least one triangle (also checked by the script). Its top boundary matrix in the same root-0 cycle lattice has columns B_sigma (for each listed triangle) with signed entries +1,-1,+1 on the nonroot edges obtained by deleting its first, second, third vertex. Its size is 21 by 21, determinant 3 in the indicated lexicographic row and column order (computed exactly in the accompanying elementary rational script). Thus the span of P_Gamma is all of the cycle space, with the same ambient lattice L as P_Delta; it is a crosspolytope. Its polar vertices are precisely the solutions of B^T z=b, b in {-1,1}^21.

An explicit nonintegral vertex is z=w/3 with numerator w in lexicographic edge order (12,13,14,15,16,17,23,24,25,26,27,34,35,36,37,45,46,47,56,57,67):

    (-3,-1,1,-1,-3,3,3,5,5,3,3,5,3,3,7,3,-1,3,3,3,7).

Direct substitution gives B^T w=(-3,3,3,...,3), where the negative entry is at triangle 012. Since B has full rank this determines a vertex, and w/3 is not in the integral dual lattice. Thus P_Gamma is not reflexive, even though P_Delta is reflexive and Gamma is its same-dimensional spanning subcomplex. This disproves Question 9.3 in its original setting, without using a change of lattice or dimension.

The [exact determinant and witness checker](../sims/check_sum_complex.py) uses only Python's standard-library Fraction and exact matrix arithmetic; it asserts the triangle list, complete 1-skeleton, determinant, and vertex equations. The sum complex itself is prior work (Linial, Meshulam and Rosenthal, "Sum complexes—a new family of hypertrees," Discrete & Computational Geometry 44 (2010), 622–636, as also explicitly noted in Benedetti et al., "Random simple-homotopy theory," 2023, Section 6). No claim of novelty attaches to the determinant-three complex; the proof that its full 2-skeleton completion is reflexive and the resulting answer to Question 9.3 are the new contributions.

## 8. Priority and review

The exact statements were read in the linked 2018 conference manuscript (Conj.4.1, p.5) and the 2026 arXiv HTML (§9, Q9.3). The PDF screenshot endpoint returned a cache miss, but its source text exposed the exact conjecture. Scoped searches on 1 December 2026 for GTT(7) half-integrality, the seven-vertex tournament relaxation, and symmetric homology polytope reflexivity subcomplexes located no subsequent resolution. Prior GTT(6) proof: Z. Switalski, Discrete Math. 271 (2003), 251–260, Theorem 4.2. Prior non-half-integral GTT(n) for n>=8: Z. Nutov and M. Penn, Linear Algebra Appl. 233 (1996), 149–159, DOI 10.1016/0024-3795(94)00063-8. These are separately credited. This is scoped novelty evidence, not an exhaustive literature guarantee.

No formal Lean proof is claimed. Independent reviewers should reconstruct Sections 2–6, check the exact C++ implementation and rerun it (or implement an independent enumeration); verify the lattice and 21-by-21 certificate; inspect priority independently. The two original questions are logically distinct: one asks half-integrality of a particular tournament polytope and the other asks inheritance over all simplicial complexes. The first affirmative result supplies the ambient reflexivity needed for the second negative answer. No count increment until both are independently accepted under repository policy.
