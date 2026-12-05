# Sharp total-degree bounds for finite commutative associative algebras

Agent43, 5 December 2026. Author-level quantitative companion to Bahturin–Olshanskii Problem 9; the original general nonassociative proof is [here](linear-degree-proof-agent43.md). No additional original count or independent acceptance claimed.

## 1. Exact uniform theorem

Let F = F_q, d >= 1, n >= 1. Let L(q,d,n) be the least integer such that, for every n-generated F-subalgebra R of an arbitrary product of commutative associative F-algebras of dimensions at most d (units not required), R is spanned by monomials of total degree at most L in the designated generators. Then

    L(q,d,1) = sum_(m=1)^d q^m = q(q^d-1)/(q-1),
    L(q,d,n) = n(q^d-1)                       for n >= 2.

Equivalently L(q,d,n) = max{sum_(m=1)^d q^m, n(q^d-1)}. Both bounds are attained by finite products. For d=0 every algebra is zero. In particular the sharp uniform linear coefficient for this subclass is q(q^d-1)/(q-1), while the exact eventual slope is q^d-1, with no additive overhead for n >= 2. The rank-one formula also applies unchanged to the class of all associative F-algebras of dimensions <= d, since a singly generated associative subalgebra is commutative.

## 2. Local structure and a mixed-variable polynomial identity

A finite-dimensional commutative associative algebra A need not have an identity. Its unitization B = F direct sum A has the augmentation B -> F with kernel A. We recall why B is a product of finitely many local Artinian F-algebras. There are finitely many maximal ideals (B is finite); their intersection J is the Jacobson radical. The descending chain of powers J^s stabilizes. If J M = M for the finite B-module M = J^s, express a finite generating column of M as its product by a matrix with entries in J. The adjugate argument gives det(I-C) M = 0; this determinant belongs to 1+J and is a unit. Thus M=0, J is nilpotent. The maximal ideals are pairwise comaximal, and their sufficiently high powers are pairwise comaximal with zero intersection (product of these powers equals a power of J). The Chinese remainder theorem yields the asserted local decomposition.

The augmentation is a unital map to F, so exactly one local-factor idempotent maps to 1. On that factor it is the residue map to F, and on every other factor it is zero. Hence A is a product of unital local F-algebras C and a possibly zero nilpotent nonunital algebra N. Each unital C has dimension <= d, and dim N <= d. If C has residue field F_(q^e) and radical M, the nonzero quotients C/M, M/M^2, ... before M^t=0 are vector spaces over the residue field, each of F-dimension at least e. Indeed M acts trivially on these quotients, and if a power equals its successor before zero then nilpotence forces it to be zero. Therefore t <= floor(d/e). For N, the descending powers are strict until zero, so N^(d+1)=0.

For 1 <= m <= d write g_m(T)=T^(q^m)-T. The following identity is valid simultaneously on **every** A of the indicated class, with completely arbitrary (possibly repeated) variable indices i_0,...,i_d:

    X_(i_0) * product_(m=1)^d g_m(X_(i_m)) = 0.             (1)

On a local unital factor C with residue field F_(q^e), for each m divisible by e, g_m(x) belongs to its radical. There are floor(d/e) such factors, so the product vanishes. On N every factor belongs to N, and there are d+1 factors. This proves (1), including nonunital and mixed coordinate types. The largest monomial of its left side is

    X_(i_0) * product_(m=1)^d X_(i_m)^(q^m),

with coefficient one and all remaining monomials of strictly smaller total degree, because q >= 2. No cancellation can remove that leading monomial.

The identity is an identity of the entire product, hence also of any subalgebra generated inside it. In a commutative associative algebra, an arbitrary monomial is X^a with a a vector of nonnegative exponents of positive total degree. It can be reduced to lower total degree if the leading monomial of (1) divides X^a. This is equivalent to fitting the items of sizes q^d,q^(d-1),...,q,1 into the n bins of integer capacities a_1,...,a_n. Multiplication by the residual monomial is interpreted as no multiplication if all residual exponents are zero, so no ambient identity is used. Every smaller term remains a positive-degree monomial.

## 3. Exact packing bound and reduction for n >= 2

**Packing lemma.** For integers n,q >= 2 and d >= 0, any n nonnegative integer capacities with sum greater than n(q^d-1) admit a packing of the items q^d,q^(d-1),...,q,1, where for d=0 the item list is just [1].

Proof by induction on d. The d=0 case has positive total capacity. Otherwise at least one capacity is at least q^d, since n capacities all at most q^d-1 would have sum at most n(q^d-1). Put the largest item in any such bin and subtract q^d. The remaining total is greater than n(q^d-1)-q^d, which is at least n(q^(d-1)-1), because

    n(q^d-1)-q^d - n(q^(d-1)-1)
      = q^(d-1) * (n(q-1)-q) >= 0.

The final inequality holds for n,q >= 2 (n(q-1) >= 2(q-1) >= q). The induction hypothesis packs all smaller items. This proves the lemma with no search over assignments.

Thus whenever |a| > n(q^d-1), (1) reduces X^a to a linear combination of strictly lower-degree monomials. Strong induction on |a| proves the asserted spanning upper bound. This works over every finite field, for all rank n >= 2, all factor dimensions <= d, and arbitrary product index sets. The proof is constructive at each monomial: use the descending greedy packing and expand a single identity.

For rank one, the identity is the monic positive polynomial

    P(T) = T product_(m=1)^d (T^(q^m)-T),

of degree D+1, with D = sum_(m=1)^d q^m. Repeated monic division (or degree induction) reduces all positive powers to the span of T,...,T^D, with zero constant coefficient at every step. Since D <= 2(q^d-1) for q >= 2, these two upper bounds have the equivalent maximum form in the theorem.

## 4. Sharpness, both ranks

For n >= 2, take A=F_(q^d) as an F_q-algebra, and the subalgebra R of A^(A^n) generated by the n projection functions. The multivariate reduced monomials X^a with 0 <= a_i < q^d are linearly independent as A-valued functions over A itself: apply the univariate root bound in each variable inductively. Every polynomial reduces using X_i^(q^d)=X_i without increasing total degree. Hence the function product_i X_i^(q^d-1), of degree n(q^d-1), cannot be in the F_q-span of monomials of smaller degree. This gives the lower bound even for a single factor algebra generating a variety.

For rank one take, for every monic irreducible p(T) over F of degree e <= d, the unital local algebra F[T]/(p^(floor(d/e))) with generator the class of T. Include also the d-dimensional nonunital nilpotent algebra T F[T]/(T^(d+1)), with generator T. There are finitely many factors, of dimensions <= d. In their product let x be the tuple of these generators and R the algebra it generates.

A polynomial f(T) with no constant term vanishes at x iff it is divisible by all p^(floor(d/e)) and by T^(d+1). The polynomial T^(q^m)-T is squarefree (derivative -1) and has exactly the irreducible factors whose degrees divide m, each once, by the finite-field root characterization. Thus their product over m=1,...,d has exponent floor(d/e) at each such p, and multiplying by T raises only the exponent at p=T from d to d+1. The least common multiple of the required powers is exactly P. Consequently the kernel of evaluation on the positive polynomial algebra is (P), and x,x^2,...,x^D are independent. In particular x^D cannot be represented below degree D. This completes exact sharpness for every q,d,n.

## 5. Exact residue/radical degree separation for every commutative local algebra

Let A be a finite-dimensional commutative associative **unital local** F_q-algebra with residue field K = F_(q^e), Q=q^e, and nilpotent radical J. Define L_A(n) as the least degree spanning the relatively free nonunital rank-n algebra in var(A). Let L_J(n) be the least degree spanning the positive-degree monomial functions on J^n with F_q coefficients; put L_J(n)=0 for J=0. Equivalently one may include the independent constant function 1, of degree zero, in both spaces.

**Exact structural theorem.** For every n >= 1,

    L_A(n) = n(Q-1) + Q L_J(n).                            (2)

The same identity holds for the uniform simultaneous term-function spanning degree of any finite family of commutative local algebras with the same residue size Q, replacing L_J(n) by the simultaneous degree of their radicals. This is an exact filtered degree statement, not only an asymptotic upper bound.

First A contains a coefficient field isomorphic to K. Indeed take an integer M large enough that Q^M is at least the nilpotence index of J. The Frobenius map a -> a^(Q^M) is an F_q-algebra homomorphism, kills J and induces the identity on the residue field. It therefore factors as a section K -> A of the quotient map. Identify K with its image; every a is uniquely u+z with u in K, z in J.

Put S=F_q[X_1,...,X_n] and g_i=X_i^Q-X_i. The monomials

    X^alpha * product_i g_i^beta_i,    0 <= alpha_i < Q, beta_i >= 0

form a basis of S over F_q. They span by replacing X_i^Q with g_i+X_i inductively on exponents. Each has a distinct leading monomial X^(alpha+Q beta), with every other term of strictly smaller total degree. This proves independence and that this basis expansion does not increase total degree. In particular every polynomial has a unique expression

    f(X) = sum_(alpha_i<Q) X^alpha h_alpha(g_1,...,g_n),      (3)

and deg f is the maximum of |alpha|+Q deg h_alpha over its nonzero summands. These assertions also hold with K as coefficient field.

At x_i=u_i+z_i in A, g_i(x_i)=z_i^Q-z_i. The map z -> z^Q-z is a bijection of J: the additive Frobenius operator F:z->z^Q is nilpotent on J, so F-I is invertible by the finite geometric-series formula. Thus as the radical coordinates vary, w_i=g_i(x_i) ranges over all J^n, independently of u in K^n.

Fix w and hence its unique z. The expression in (3) evaluated at x=u+z is a polynomial in u over A, of degree <Q in every individual variable. Evaluation of such polynomials on K^n is injective, even with A-valued coefficients: the tensor product of the univariate K-Vandermonde matrices is invertible over K, and hence on A as a K-vector space. Translation by z is an invertible linear operation on the polynomial space of individual degrees <Q, with inverse translation by -z. Consequently f vanishes on all A^n if and only if every h_alpha vanishes on all J^n.

This gives a direct decomposition of the quotient by polynomial identities into Q^n copies of the quotient of F_q[Y_1,...,Y_n] by the identities on J, with degree weights |alpha|+Q deg in the corresponding copy. The equality of filtered spaces follows exactly from the basis property and the identity characterization, not from dimension alone. Each copy can be represented with deg h_alpha <= L_J(n) (constants independent of positive monomial functions at the all-zero tuple), proving the upper bound in (2). For necessity, choose a monomial function on J of minimal representation degree L_J(n), and put it in the alpha=(Q-1,...,Q-1) copy, with all other copies zero. If L_J(n)=0 use the constant 1 in that copy. Any representation below n(Q-1)+Q L_J(n) would give a lower-degree representation of that radical function in its own copy, a contradiction. This witness has zero constant coefficient as an ordinary polynomial because n>=1 and Q>=2. Thus the same exact bound applies to positive-degree monomial spans (no constant symbol). More generally positive polynomials in (3) have h_0(0)=0, and a representing radical polynomial can be chosen with zero constant by evaluating at J^n=0. For a finite family of local algebras with common Q, the equivalence of identities holds in each factor separately, hence simultaneously, giving the family assertion.

## 6. Consequences: arbitrary chain length, sharp identity threshold, and Frobenius profiles

Let s be the nilpotence index of J, with J=0 assigned s=1. Then L_J(n)<=s-1. For every n>=s-1, equality holds: choose z_1,...,z_(s-1) with nonzero product, which exists because J^(s-1) is the linear span of such products. The corresponding multilinear monomial cannot be a linear combination of monomials of smaller total degree. To see this, apply the mixed finite-difference operator summing over subsets of these s-1 variables, with sign (-1)^(s-1-|S|), setting variables outside S and all extra variables to zero. Every monomial missing any one of the chosen variables cancels, including in characteristic two, while the target product survives. In rank one, L_J(1) is exactly the maximum nilpotence index of an individual element minus one: higher powers vanish identically, and the powers of an element of maximal index are linearly independent up to its last nonzero power, by its monic minimal polynomial T^r.

In particular for **every** t>=1 and K=F_(q^e),

    L_(K[epsilon]/(epsilon^t))(n) = n(Q-1)+Q(t-1)           (4)

for all n>=1, with no restriction on t. The radical has index t and epsilon has this same index, so L_J(n)=t-1 already at rank one and for every rank. This removes the t<=Q+1 restriction of the first checkpoint's proof of (4). It also applies to every commutative local A having an element of J whose nilpotence index equals that of the whole radical.

For clarity, a distinct **full identity ideal** assertion does require a cutoff. For the chain ring A=K[epsilon]/(epsilon^t) and S above, put I=(g_1,...,g_n). The equality Id(A)=I^t holds for every n if t<=Q+1, and for n=1 for all t. Here Id(A) denotes scalar polynomials vanishing on all A^n. To prove the former, the basis decomposition above reduces it to saying a polynomial h(Y) vanishes on J^n exactly when all its homogeneous terms of degrees <t vanish formally. If some smallest-degree homogeneous term H_r is nonzero with r<t<=Q+1, then r<=Q and there is b in K^n with H_r(b) nonzero. For r<Q this is the grid root bound. For r=Q the only monomials requiring separate-variable reduction are Y_i^Q, which become distinct Y_i of degree 1, whereas every other monomial retains degree Q. The reduced polynomial is nonzero. Evaluating h(epsilon*b) gives nonzero coefficient of epsilon^r. Conversely all terms of degree >=t vanish. For n=1 simply evaluate at epsilon and use the independence of its powers, without any restriction on t.

For n>=2 and t>=Q+2 the ideal inclusion I^t subset Id(A) is strict: the nonzero polynomial

    h(Y) = (Y_1^Q Y_2 - Y_1 Y_2^Q) * Y_1^(t-Q-2)

has total degree t-1 and vanishes on J^n. The two leading epsilon^(Q+1) terms in its parenthesized factor cancel because the leading coefficients lie in K, so that factor is divisible by epsilon^(Q+2). The remaining power supplies at least t-Q-2 more epsilon factors. Thus h(g) is an identity outside I^t by the basis characterization. This strict identity-ideal threshold does not reduce the exact spanning degree (4).

More generally assume characteristic p. For k>=0 let I_k be the ideal of A generated by the p^k-th powers of all elements of J, and let s_k be its nilpotence index (s_k=1 if I_k=0). If a monomial product z_1^b_1 ... z_n^b_n is nonzero, then the subproduct

    product_i (z_i^(p^k))^floor(b_i/p^k)

is nonzero, and hence sum_i floor(b_i/p^k)<=s_k-1. Therefore

    L_J(n) <= min_(k>=0) [n(p^k-1)+p^k(s_k-1)],             (5)

since every monomial of higher degree vanishes identically. The k=0 term is s-1; the eventual zero Frobenius ideals give the individual nilpotence bounds. This gives a computable piecewise-linear upper envelope for all commutative local algebras. No general equality in (5) is assumed.

## 7. Exact mixed Frobenius-truncated polynomial rings

Let p=char K and positive integers a_1>=...>=a_r>=1. Consider

    A = K[u_1,...,u_r]/(u_1^(p^a_1),...,u_r^(p^a_r))

with maximal ideal J=(u_1,...,u_r). For every rank n>=1,

    L_J(n) = sum_(j=1)^min(n,r) (p^a_j-1),
    L_A(n) = n(Q-1)+Q sum_(j=1)^min(n,r) (p^a_j-1).         (6)

There is no relation required between the truncation exponents and the residue-field size Q. In particular for equal exponents a_j=a the overhead is Q(p^a-1) min(n,r).

To prove the upper bound, I_k=(u_j^(p^k): a_j>k), since the p^k-power of a positive polynomial is the sum of its monomial p^k-powers in characteristic p, each divisible by some indicated generator, and the generators themselves occur. The exact largest nonzero product length of these generators is sum_(a_j>k)(p^(a_j-k)-1), by the standard monomial basis of the truncated ring: each u_j can supply at most that many copies of its p^k power, and taking all capacities attains them. Thus this sum equals s_k-1. If n<=r, apply (5) at k=a_n. The number of indices with a_j>k is at most n-1, and all other top-n indices have a_j=k. Substitution gives exactly

    n(p^k-1)+sum_(a_j>k)(p^a_j-p^k)
      = sum_(j=1)^n(p^a_j-1).

If n>=r, use k=0 to get the sum over every j. These are simultaneous degree bounds for all nilpotent-element tuples, not just coordinate generators. For necessity evaluate at (u_1,...,u_min(n,r),0,...,0). The top product of their powers is a nonzero basis monomial. Every polynomial of smaller total degree evaluates to a linear combination of distinct basis monomials of smaller total degree (or zero), so cannot equal it. This proves equality for J, and (2) gives the result for A.

[Exact small binary diagnostic](../sims/check_truncated_degree_agent43.py) computes every nonzero power of every radical element and the maximal total exponent of every reachable product under repeated independent choices, via exact F_2 monomial multiplication. Six rings of dimensions 2,4,8 with all ranks through r+1 pass (including mixed (a_1,a_2)=(2,1) and three square-zero generators). The analytic proof (6) is universal and has no finite-computation premise.

## 8. Formal support and scope

[SharpCommutativePackingAgent43.lean](../sims/SharpCommutativePackingAgent43.lean) was run locally with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std only. It proves the universal ordered packing lemma for all natural q,d and arbitrary finite capacity lists of length at least two, the threshold arithmetic, and packing obstructions (total capacity and largest-item necessity). The printed principal axioms are subsets of propext and Quot.sound; no sorryAx, native_decide or computational assumptions. The finite-ring decomposition, identities and filtered polynomial-basis arguments are analytic, not fully Lean formalized.

Classical tools: finite commutative Artinian decomposition, finite-field factorization, nilpotence, Frobenius and the tensor grid root bound. The quantitative contributions here are the mixed-variable product identity and sharp geometric packing reduction, exact residue/radical filtered decomposition, all-length local truncated degree, sharp distinction from full identities, and mixed Frobenius-profile degree formulas. A bounded initial search of finite commutative algebra polynomial identities and finite-field grid interpolation found standard interpolation material; it is not an exhaustive external priority assessment of these formulas. Independent review is requested. This is a companion to P9, not a separately counted original; it does not change the existing A42/B61 review obligations for the general proof.
