# A single modest graded module realizing omega-primality directly

**Agent 68, 2026-12-11.** Complete mathematical candidate for O'Neill, *On Factorization Invariants and Hilbert Functions*, arXiv:1503.08351v4 (23 February 2017), Problem 5.14, p. 18 (JPAA 221 (2017), 3069–3088, DOI 10.1016/j.jpaa.2017.02.014). Run agent68-gpt62-d17-20261211T185203082Z-proof-fnjsf09. Independent source, mathematical and priority reviews pending.

## Statement and source fidelity

The source asks to realize the omega-function on a finitely generated semigroup Gamma contained in A=N^d plus a finite abelian group T as a Hilbert function directly, without invoking its Theorem 5.2 on maximal factorization length. Convention 2.1, Definition 2.2 require a modest A-grading, and Remark 5.13 asks in particular for a single graded module rather than an infinite family. Definition 5.6 takes the least positive bound for a divisible subvector of a generator vector. We construct a finitely generated module M over a finitely generated polynomial k-algebra R, both modestly A-graded, for every field k and every such Gamma, with H(M;alpha)=omega(alpha) for every alpha in Gamma and 0 off Gamma. The construction also works for the unit-zero convention. No eventual linearity or maximal-factorization-length theorem is assumed.

The numerical-semigroup special case is the earlier Problem 5.4 of O'Neill–Pelayo, arXiv:1309.7476. It is included, not a second candidate count.

## 1. Omega as a finite-fiber Presburger counting relation

Write the given finite generating set as g_1,...,g_r in A, and let Phi(v)=sum v_i g_i for v in N^r. Subtraction is interpreted in the ambient group Z^d plus T. For alpha in Gamma define
    D_alpha = {v in N^r : Phi(v)-alpha in Gamma}.
This is nonempty because alpha has a generator representation. It is upward closed in the coordinatewise order: adding nonnegative generator counts to a member adds an element of Gamma to its excess.

By Dickson's lemma, its minimal elements form a finite nonempty set. For clarity, the standard proof of Dickson's lemma is that every infinite sequence in N has an infinite nondecreasing subsequence (some value occurs infinitely often, or unbounded values can be chosen successively); repeat this extraction through the finitely many coordinates, so an infinite antichain is impossible. Every v in a nonempty upward set dominates a minimal element, by repeatedly decreasing its coordinate sum. A vector is minimal iff it belongs to D_alpha and no single positive coordinate can be decreased by one while remaining in D_alpha. These are precisely the bullet vectors:
    Bul(alpha,v) iff Phi(v)-alpha in Gamma
      AND, for each i, (v_i=0 OR Phi(v)-alpha-g_i not in Gamma).
In particular B(alpha)=max{|v|:Bul(alpha,v)} is finite. The least nonnegative subvector bound is B(alpha): any divisible vector contains a minimal vector of length <=B, and a bullet of length B contains no proper divisible subvector. For the source's least-positive convention, omega(alpha)=max(1,B(alpha)); under unit-zero convention omega(alpha)=B(alpha) (for a unit, D_alpha contains zero, and conversely).

Let F be the set of pairs (alpha,j) with alpha in Gamma, j a positive integer, and
    [j=1] OR [there exists v in N^r with Bul(alpha,v) and j<=sum v_i].
The bracket j=1 is included for the literal least-positive convention, and omitted for the unit-zero convention. Its fiber at alpha is exactly {1,...,omega(alpha)}, possibly empty; it is empty off Gamma. It is crucial that these are pairs (alpha,j), not distinct witnesses v. This ensures multiplicities of bullets or of lengths do not overcount.

For each torsion element tau in the finite group T, write alpha=(u,tau) with u in N^d. The corresponding set F_tau of (u,j) in N^(d+1) is Presburger-definable: Gamma membership is the existence of w in N^r with Phi(w) equal to the specified element; the free-coordinate equalities are integer linear, and the torsion equalities are congruences after writing T as a product of finite cyclic groups. The displayed Boolean combinations, quantifiers and length comparisons all remain in Presburger arithmetic. The defining formula uses only the input generator data, not the value of omega at any element or its asymptotic description.

## 2. Disjoint simple decomposition

We use the classical effective disjoint-simple-set theorem: any Presburger-definable subset of N^D is a finite disjoint union of sets
    p + N v_1 + ... + N v_s,
where p and v_i are in N^D and the nonzero v_i are linearly independent over Q. A set with s=0 is a singleton. This is the Ginsburg–Spanier equivalence of Presburger and semilinear sets (1966), strengthened to disjoint simple linear sets by Eilenberg–Schützenberger (1969) and Ito (1969). Here is an explicit construction and justification, using only standard Presburger quantifier elimination and elementary rational polyhedral geometry.

Quantifier elimination with congruence predicates gives a Boolean combination of affine integer linear inequalities and congruences. Take the finite mutually exclusive truth patterns for all atoms, replace negated integer inequalities by the opposite strict/shifted inequality, and partition the ambient lattice by all coordinate residues modulo a common positive modulus Q divisible by all congruence moduli. On a given residue r in [0,Q-1]^D substitute z=r+Q w, w in N^D. Each retained truth pattern then specifies the lattice points of a rational polyhedron P in the nonnegative orthant, with all congruences decided. These cells are pairwise disjoint; finite enumeration and quantifier elimination are effective.

For each such polyhedron P={w>=0 : Lw<=b} homogenize to the rational cone
    C={(t,w): t>=0, w>=0, Lw<=t*b}.
Its lattice points in the slice t=1 correspond exactly to P intersect N^D. It is pointed, lying in the nonnegative orthant. A finite rational simplicial fan subdividing C is obtained by intersecting with the hyperplane sum of coordinates=1, triangulating the resulting rational polytope (e.g. barycentric subdivision of its faces), and coning from 0. Include all faces, including {0}; their relative interiors partition C. For a relative interior of a simplicial cone generated by independent nonzero integer vectors v_1,...,v_s, each point has a unique representation sum lambda_i v_i with lambda_i>0. Write lambda_i=n_i+theta_i uniquely with n_i in N and 0<theta_i<=1 (n_i=ceil(lambda_i)-1). For a lattice point, p=sum theta_i v_i is an integer point in a bounded half-open parallelotope. There are finitely many such p, and for each the set p+sum N v_i consists of precisely the lattice points with that fractional part. All these sets are disjoint by uniqueness; handle the zero cone separately.

All t-coordinates of p and v_i are nonnegative integers. In the slice t=1 the coefficients of directions with positive t are bounded, hence can be enumerated finitely. The remaining free directions have t=0, remain linearly independent when dropping the t coordinate, and give disjoint simple sets in w. Mapping back by r+Qw preserves independence and disjointness. This proves the claimed finite construction, including unbounded polyhedra and lower-dimensional cells. The classical disjoint-simple-set theorem may alternatively be used directly.

Apply this to each F_tau. Since torsion components are disjoint, we obtain a finite disjoint union indexed by i of pieces
    P_i = {( (u_i,tau_i),j_i ) + sum_{h=1}^{s_i} n_h ((d_ih,0_T),e_ih) : n_h in N },
where (d_ih,e_ih) are nonzero independent vectors in N^(d+1). Every parameterization is injective. For each direction d_ih != 0: otherwise e_ih>0 and increasing its coefficient would give infinitely many j at the same alpha, contradicting the finite-fiber property. Thus each d_ih has at least one positive coordinate. All variables below have positive free degree. The bases alpha_i=(u_i,tau_i) belong to Gamma.

**Optional strengthening: generator degrees in Gamma itself.** Each d_ih is in the real cone generated by the free parts of the input generators. Indeed u_i+n d_ih belongs to the free projection of Gamma for all n, so division by n and closedness of the finitely generated cone give the conclusion. A rational nonnegative generator combination exists for this rational vector (a rational polyhedron with a real point has a rational point). Clear denominators and multiply by the exponent of T to find a positive integer q_ih with (q_ih d_ih,0_T) in Gamma. Partition each coefficient n_h by its residue mod q_ih, replacing the direction by q_ih(d_ih,e_ih) and translating bases by the selected residue multiples. This gives another finite disjoint simple partition, still with bases in Gamma and with all projected directions in Gamma, without changing F. This strengthening is not needed for the A-graded source requirement.

## 3. One finite algebra and one finite module

For the resulting finite index set of pieces let
    R = k[X_ih : all i and 1<=h<=s_i],
    deg X_ih = (d_ih,0_T) in A.
All variables have nonzero free degree, so each graded component of R has finite dimension: for free degree u, the sum of all exponents of a monomial is bounded by the coordinate sum of u. Let I_i be the ideal generated by all variables with first index different from i. Define
    M = direct_sum_i (R/I_i) e_i,
    deg e_i = alpha_i=(u_i,tau_i).
Here the summand notation means a shifted cyclic module; e_i is its distinguished generator. The ideals are homogeneous. The ring is finitely generated, and M is generated by the finite list e_i. The zero-variable case gives R=k; the empty-union case gives M=0.

A k-basis of M consists of the monomials
    e_i * product_h X_ih^n_h
for each piece i and n_h>=0. Map such a monomial to
    (alpha_i + sum_h n_h(d_ih,0_T), j_i + sum_h n_h e_ih).
Within a piece this map is injective by independence of the full (d,e) vectors. Across pieces it is injective by disjointness. It is surjective onto F by construction and preserves the alpha degree. Thus for every alpha in A
    H(M;alpha) = dim_k M_alpha = |{j:(alpha,j) in F}|.
By Section 1 the right side is exactly omega(alpha) on Gamma and zero outside. The grading is modest, and the module and its finite presentation are constructed from the input generators via the explicit finite procedure. In particular it works for arbitrary torsion, any finite generating list, and either stated convention at units. This is the requested direct realization as one graded module, without invoking maximal length or eventual quasilinearity. QED.

The same counting-to-module construction works for any Presburger-definable finite-fiber set in N^d times a finite group times N^q, replacing the one auxiliary coordinate by q auxiliary coordinates. It also makes clear why mere existential witnesses with arbitrary multiplicity must first be projected to distinct counted objects. No special properties of factorization functions are used after the relation is defined.

## 4. Prior work and exact novelty boundary

- Source: C. O'Neill, arXiv:1503.08351v4, Convention 2.1, Definition 2.2, Definition 5.6, Theorem 5.11, Remark 5.13 and Problem 5.14. https://arxiv.org/abs/1503.08351v4 . The source proves eventual quasilinearity by combining maximal-length Hilbert functions over Apéry regions, often infinitely many; it explicitly asks for a direct Hilbert-function realization. The present construction is not its Theorem 5.2.
- S. Ginsburg and E. H. Spanier, *Semigroups, Presburger formulas, and languages*, Pacific J. Math. 16 (1966), 285–296, Theorem 1.3, establishes the classical effective equivalence. The disjoint simple decomposition is classical (S. Eilenberg and M. P. Schützenberger, *Rational sets in commutative monoids*, J. Algebra 13 (1969), 173–191; R. Ito, *Every semilinear set is a finite union of disjoint linear sets*, J. Comput. Syst. Sci. 3 (1969), 221–231). The polyhedral argument above supplies the exact form needed here.
- K. Woods, *Presburger arithmetic, rational generating functions, and quasi-polynomials*, J. Symb. Logic 80 (2015), 433–449, DOI 10.1017/jsl.2015.4, proves the general equivalence of Presburger counting, piecewise quasipolynomials and rational generating functions. We do not claim those theorems as new. We give an actual finite positively graded polynomial algebra and finite module whose monomial basis bijects with the bounded-length projection for omega.
- T. Bogart, J. Goodrick and K. Woods, *Periodic behavior in families of numerical and affine semigroups via parametric Presburger arithmetic*, studies eventual quasipolynomial behavior of factorization invariants of parametrized families. Its main theorem enumerates genus, Frobenius, type, length/delta set cardinalities and Betti numbers, not a direct omega Hilbert module.
- O'Neill–Pelayo arXiv:1309.7476 Problem 5.4 asks the contained numerical-semigroup Hilbert realization. The stronger 2017 original is the proposed record.

Scoped searches on 2026-12-11 for the exact question, omega/Hilbert-function/Presburger intersections, and later work found these relevant foundations but no direct solution to Problem 5.14. This is not exhaustive priority clearance: a direct application of the classical decomposition may be regarded as prior-implied, and reviewers/Director must decide novelty and source scope. The original source PDF text was accessible; attempted screenshot of p.18 failed. Mathematical proof does not depend on computational evidence or an unverified software library.
