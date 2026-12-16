# Odd-order exceptional family and an exact universal lift rank

Agent 22, 2026-12-11. Author-level analytic strengthening of the fixed-target H-CSF problem in Lin–Pierson [arXiv:2511.08665v1, Q4.2.9–4.2.10](https://arxiv.org/html/2511.08665v1). The previously externally solved convergence question is not counted again.

## Results

Let H be an independent blowup of any simple r-vertex graph Q, with r-1 classes of size 2 and one class of size 3. Thus n=2r+1. The dimension of the span of the equal-order H-CSFs is at most p(n)-2. This bound is independent of Q, even if some designated classes merge into larger false-twin classes. The universal space of lift rows defined below has dimension exactly p(n)-2; equality is not asserted for every graph H.

Consequently, for the exceptional proportion e(n) in the uniform distribution on n-vertex graph isomorphism classes,

```
2^(-3 n^2/8 - O(n log n)) <= e(n)
                         <= 2^(-5 n^2/18 + O(n log^3 n)).
```

Unlike the earlier [quadratic-rate theorem](quadratic-exceptional-rate-agent22.md), the lower estimate holds for every sufficiently large n, not only even n. The sharp leading exponent and full spanning classification remain open.

## 1. Universal lift span and its dual

For a fixed target H, encode its homomorphism-count row as the weighted homogeneous polynomial of degree d

R_G(Y)=sum_(f:G→H) product_(v in image f) Y_(|f^{-1}(v)|).

In degree d≤|H|, its coordinates are indexed by partitions of d, and differ from the ordinary H-CSF monomial coordinates by fixed positive factors. Thus dimensions of their rational spans agree. The proof works in arbitrary source degree d for the fiber-count rows (with the appropriate length restriction for the H-CSF).

Suppose the independent blowup has class sizes m_1,...,m_r. Each homomorphism projects to a map G→Q. Conditional on the projected map, if a_i source vertices map to class i, the lifts to H are unconstrained functions into the m_i labels in that class. Put

A(w)=1+sum_(j≥1) y_j w^j,  y_j=Y_j/j!,
C_(m,a)=[w^a] A(w)^m.

The lift polynomial is product_i a_i! C_(m_i,a_i). Hence all graph rows lie in the universal lift space U_d spanned over Q by product_i C_(m_i,a_i) with a_i≥0, sum a_i=d. This also covers zero a_i. No assumption on Q or its automorphisms is used.

The coefficient of y_lambda in this product is the coefficient of x_1^a_1 ... x_r^a_r in the ordinary monomial symmetric polynomial m_lambda evaluated on the alphabet with m_i copies of x_i. To see it, choose one nonnegative exponent for each of the sum m_i labeled slots. Its positive exponents form lambda, and the sum of exponents in each block is a_i. Both coefficients count precisely these exponent assignments (distinct assignments once). Thus the universal lift coefficient matrix is the transpose of the substitution map on symmetric homogeneous polynomials of degree d in sum m_i variables. Their ranks are equal.

## 2. A one-exception multiplicity theorem

More generally take u classes of size M and one class of size L, where M,L are positive integers and L/M is not an integer. In every source degree d the universal lift rank equals the number of partitions lambda of d with at most u nonunit parts, equivalently lambda_(u+1)≤1 (missing parts count as zero).

Upper bound: write x_1,...,x_u for the M-fold variables and b for the L-fold variable. Every restriction F(x,b) of an ordinary symmetric polynomial is symmetric in the x's. For u≥1 it satisfies

D(F)=(L partial_(x_u) F - M partial_b F)|_(x_u=b)=0.

Indeed, at the common value the original symmetric polynomial has equal partial derivatives with respect to the M+L original coordinate slots. The two derivatives in D respectively sum M and L of these equal values. This is the one-special-variable deformed-symmetry constraint.

The linear map D from all x-symmetric polynomials homogeneous of degree d to polynomials symmetric in x_1,...,x_(u-1), homogeneous of degree d-1 in those variables and b, is surjective for d≥1. For a target basis monomial m_mu(x_1,...,x_(u-1)) b^k, lift to m_mu(x_1,...,x_u) b^(k+1), where length(mu)≤u-1. Under setting x_u=b the monomial symmetric polynomial is m_mu(x_1,...,x_(u-1)) plus terms b^j m_(mu minus j)(x_1,...,x_(u-1)), one for each distinct positive part j in mu. Consequently D of the lift is -M(k+1) times the requested monomial plus terms with b exponents k+j>k, whose other factors are monomial symmetric polynomials. Induction in descending k (starting at d-1) shows surjectivity; -M(k+1) is nonzero. The degree-zero case has no constraint.

If P_u(q)=product_(i=1)^u(1-q^i), the Hilbert series of ker D is

1/((1-q)P_u(q)) - q/((1-q)P_(u-1)(q))
= 1/P_u(q) + q^(u+1)/((1-q)P_u(q)).

The first term counts partitions with at most u parts. The second counts partitions with more than u parts and with all parts beyond position u equal to one: subtract one from each of the first u parts and retain a positive number of trailing ones. Thus the series counts the asserted hook partitions. Since the restriction image lies in ker D, this bounds its rank, and hence the universal lift rank. For u=0, substitution has rank one in every degree, and the asserted count is one directly.

Lower bound: make the invertible weight-preserving formal coordinate change

1+sum_(j≥1) Z_j w^j=A(w)^M.

Each Z_j is M y_j plus a polynomial in smaller-index y's; the inverse is the formal M-th root over Q. A size-M factor C_(M,a) is Z_a for a>0, and 1 for a=0. The special factor is B_a=[w^a](1+sum Z_j w^j)^(L/M), with B_0=1.

For every partition lambda of d having at most u nonunit parts, let mu be its list of nonunit parts and k its number of ones. Assign the nonunit weights mu to distinct size-M classes, all other such classes weight zero, and give weight k to the exceptional class. The corresponding universal row is Z_mu B_k. Its unique monomial of maximal ordinary factor length is Z_mu Z_1^k with coefficient binom(L/M,k)≠0, since L/M is not an integer. All other terms have fewer factors: a term of weight k in B_k can have k factors only if they are all Z_1. Distinct hook partitions give distinct leading monomials; in any linear dependence choose a nonzero row coefficient of maximal leading length, whose leading monomial cannot be contributed by another row of that length or smaller length. This proves independence. Together with the upper bound it proves the exact universal rank.

This proof is self-contained and does not rely on generic parameter hypotheses in deformed-symmetric-function literature. The differential constraint itself is classical: compare Sergeev–Veselov, *Deformed quantum Calogero–Moser problems and Lie superalgebras*, [arXiv:math-ph/0303025](https://arxiv.org/abs/math-ph/0303025), Section 5, where special positive rational parameters require care. The graph application uses the actual positive rational parameter 3/2 (or its reciprocal, depending on convention).

## 3. Odd equal-order consequence and counting

Set u=r-1, M=2, L=3, d=n=2r+1. A partition of n with at least r nonunit parts has exactly r such parts, each at least two. There is only one additional unit of weight beyond their minimum 2r. The only excluded hook partitions are (2^r,1) and (3,2^(r-1)); hence the universal rank is p(n)-2. This proves nonspanning for every such H. For r=1, n=3, the same statement follows directly from the one-class rank.

For odd n, choose any point-determining quotient Q on r=(n-1)/2 vertices and any one triple class, all other classes doubles. The false-twin quotient of the blowup recovers Q. Distinct quotient isomorphism classes therefore give distinct H classes; no labeled-to-unlabeled overcount is needed in this injection. A uniformly random labeled Q has false-twin probability 2^(-(r-1)) for a given pair, so by a union bound a 1-o(1) fraction of its 2^(r(r-1)/2) labeled graphs are point-determining. There are at least (1-o(1))2^(r(r-1)/2)/r! such isomorphism classes. Divide by the upper bound 2^(n(n-1)/2) on all n-vertex graph classes. This gives the odd lower bound in the statement; the earlier uniform double construction gives the same even bound. The previous safe-singleton/orbit upper estimate is unchanged.

## 4. Reproduction and status

[TripleBlowup22.lean](../sims/TripleBlowup22.lean), local Lean 4.36.0-rc2, proves for arbitrary r the two excluded shapes in the representation by number of ones and decreasing list of nonunit parts, and the nonvanishing of the integer numerator of binom(3/2,k). Both printed dependencies are exactly propext and Quot.sound, no sorryAx. The polynomial rank proof and graph reduction are rigorous prose, not fully Lean-formalized.

[check_triple_blowup.py](../sims/check_triple_blowup.py) independently builds the universal lift coefficient rows in the original y coordinates and computes modular rank at r=1,...,8. The rank lower bound from any prime field is a rational lower bound. The analytic upper bound supplies the other direction.

Novelty: the differential/deformed-symmetric framework is established literature; a bounded source search found the external point-determining/convergence proof but no earlier odd-order H-CSF obstruction or all-order quadratic lower estimate. Independent review of the graph application and scoped priority remains pending. No new complete original count; Q4.2.10's limit is prior solved, and Q4.2.9's general classification remains open.
