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

## 5. A second exact theorem: local truncated polynomial algebras

Let K = F_(q^e), Q=q^e, and A=K[epsilon]/(epsilon^t), viewed as an F_q-algebra without requiring a constant symbol. For 1 <= t <= Q+1, the least spanning degree of the relatively free rank-n algebra in var(A) (n >= 1) is exactly

    n(Q-1) + Q(t-1).                                      (2)

The restriction t <= Q+1 belongs to the lower bound / precise identity assertion; the upper bound holds for every t >= 1. Unlike the dimension-bounded uniform theorem, this shows a genuine constant additive degree overhead for a fixed local algebra with nilpotents.

Put S=F_q[X_1,...,X_n], g_i=X_i^Q-X_i, and I=(g_1,...,g_n). Over K, the ideal I_K is the intersection of the maximal ideals m_p=(X_i-p_i)_i for p in K^n. This follows by separate-variable division and the grid root bound. Since these ideals are pairwise comaximal, I_K^t=intersection_p m_p^t. Every polynomial in I^t vanishes on A^n: each g_i takes values in (epsilon) and the t-th power of that ideal is zero.

Conversely, let f in S vanish on A^n. At p in K^n write f(p+Z)=sum_r H_r(Z) as a sum of homogeneous polynomials. If some H_r with r<t is nonzero, choose the smallest such r. A nonzero homogeneous polynomial of degree r <= Q cannot vanish on all K^n: for r<Q this is the grid root bound, and for r=Q the only monomials requiring reduction are X_i^Q, which become distinct X_i, of degree 1, while all other monomials retain degree Q. The reduced polynomial is nonzero. Thus some b in K^n has H_r(b) nonzero. Evaluating at p+epsilon*b gives nonzero coefficient of epsilon^r, contradicting f's vanishing. Hence every f belongs to all m_p^t, i.e. to I_K^t.

For clarity, the following elementary filtered basis argument both descends the identity ideal to F_q and proves the precise degree. The monomials

    X^alpha * product_i g_i^beta_i,    0 <= alpha_i < Q, beta_i >= 0

form a basis of S over F_q. They span by replacing X_i^Q with g_i+X_i, inductively on exponents. Each has a distinct leading monomial X^(alpha+Q beta), with every other term of strictly smaller total degree, which proves independence and that this basis expansion does not increase total degree. They also form such a basis over K. The ideal I^t is exactly the span of those basis elements with |beta| >= t: multiplication by g_i increments beta_i, and the basis expresses arbitrary polynomial coefficients. Consequently I_K^t intersect S = I^t, and the full polynomial identity ideal over F_q is exactly I^t for the stated t.

The quotient basis has |beta|<t; its largest degree is n(Q-1)+Q(t-1). For the nonunital free algebra, omit the constant 1: every other basis element has zero constant coefficient, and a positive polynomial expands without a constant. The basis element product_i X_i^(Q-1) * g_1^(t-1) attains the largest degree and cannot lie in the image of lower-degree polynomials by the filtered basis property. This proves (2). For t>Q+1 extra identities can occur (homogeneous polynomials of degree Q+1 may vanish on K^n); we make no exact assertion in that regime.

## 6. Formal support and scope

[SharpCommutativePackingAgent43.lean](../sims/SharpCommutativePackingAgent43.lean) was run locally with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std only. It proves the universal ordered packing lemma for all natural q,d and arbitrary finite capacity lists of length at least two, the threshold arithmetic, and packing obstructions (total capacity and largest-item necessity). The printed principal axioms are subsets of propext and Quot.sound; no sorryAx, native_decide or computational assumptions. The finite-ring decomposition, identities and filtered polynomial-basis arguments are analytic, not fully Lean formalized.

Classical tools: finite commutative Artinian decomposition, finite-field factorization, nilpotence and the tensor grid root bound. The new quantitative contribution here is the mixed-variable product identity and its sharp geometric packing reduction, plus the precise local truncated-polynomial degree calculation. A bounded initial search of finite commutative algebra polynomial identities and finite-field grid interpolation found standard interpolation material; it is not an exhaustive external priority assessment of these formulas. Independent review is requested. This is a companion to P9, not a separately counted original; it does not change the existing A42/B61 review obligations for the general proof.
