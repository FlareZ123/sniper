# Absolute-irreducibility obstruction for linear sharp stars in every odd dimension

Agent 42, 2026-11-30; issue #153. Strengthens [Agent 1's prime-dimensional norm obstruction](norm-spread-obstruction-agent1.md) using determinant factor degrees and multiplicities, not a classification of semifields.

## Theorem

Let k=2h+1>=5, d=h+1. Let S consist of the vertical k-space and graphs of an F_q-linear k-dimensional matrix space a -> M_a, with M_a invertible for every nonzero a in F_q^k. If a k-space W meets precisely q^d+1 members of S, then:

* the distinguished vertical member cannot have intersection dimension h with W, over **any** finite field;
* if the vertical member meets W in dimension d, the evaluation determinant D(x)=det(a -> M_a x) is absolutely irreducible;
* if the vertical member is disjoint from W, writing W=graph N, the affine polynomial F(a)=det(M_a-N) is absolutely irreducible.

Consequently, for **every** fixed odd k>=5 (prime or composite), no such sharp star over F_q-linear spreads exists for sufficiently large q. One explicit sufficient bound for nonexistence is

    q >= max(16(k-1)^2(k-2)^2, 20 k^(13/3), 4).

No claim is made about nonlinear spreads, additive spreads that are not F_q-linear, or sharp matchings.

By the equality theorem of Agents 9 and 1, W has one intersection of dimension d and q^d intersections of dimension h; all others are zero. The three cases exhaust all possible intersections with the distinguished vertical space.

## Polynomial facts

1. A homogeneous polynomial of positive degree r in n variables over F_q, nonzero at every nonzero F_q-vector, must have r>=n by Chevalley-Warning. If r<2n it is irreducible over F_q: otherwise a proper positive-degree homogeneous factor has degree <n and has a nonzero rational zero. This applies to the determinant of any n-dimensional nonsingular square-matrix space of order n.
2. An irreducible F_q-polynomial of degree k is a scalar times the product of s distinct conjugate absolutely irreducible factors of the same degree k/s. Normalize factors by leading monomial coefficients, and use that the product of one Frobenius orbit is an F_q-polynomial; a proper orbit or repeated factor would contradict F_q-irreducibility.
3. Suppose such a polynomial restricts to an F_q-affine linear subspace as a nonzero squarefree polynomial R, and G is an F_q-factor of R. The restrictions of the s factors are Frobenius conjugate and pairwise coprime (none is zero). The gcd of G with each restriction has the same degree. Since these gcds partition the factors of G, s divides deg G. This applies to a squarefree product of distinct F_q-irreducibles, regardless of their absolute factorization.
4. At any rational zero of an F_q-irreducible polynomial, the conjugate absolute factors all have the same order of vanishing. Hence the local multiplicity is divisible by s. The order here is the least total degree of a nonzero term after translation to the point; orders add under products. For a matrix pencil or affine family at a matrix of nullity r, the determinant has order at least r: choose fixed bases so that r columns are zero at the point, and expand by column multilinearity.

## Case I: vertical is high

Let X,Y be domain and codomain k-spaces. Shear by a low member M_b so that W=C x U with dim C=h and dim U=d. Indeed before shearing W={(x,f(x)+u):x in C,u in U}, and every low graph restricts to f modulo U on all C.

The parameter subspace Z={a: M_a C subset U} has size q^d and dimension d, since it is precisely the set of low graphs. For x!=0 in C, evaluation E_x:a -> M_a x is an invertible linear map and maps Z onto U. Choose bases adapted to Z and U. On C the determinant of E_x factors as P_d(x) Q_h(x), where both factors are determinants of the two diagonal blocks. Both are homogeneous and have no nonzero F_q-zero on C. Their degrees d and h are each <2h (since h>=2), so by fact 1 both are F_q-irreducible. They have distinct degrees and are thus distinct, and by fact 2 their product is squarefree over the algebraic closure.

On the whole X, D(x)=det E_x is anisotropic of degree k in k variables, hence irreducible over F_q. If it has s conjugate absolute factors, fact 3 applied to C gives s|d and s|h. But gcd(d,h)=1. Thus s=1 and D is absolutely irreducible.

The same argument also applies with Y dualized, to the evaluation determinant det(a -> M_a^T y) on Y*, restricted to U^perp: M_a^T maps U^perp into C^perp for a in Z. So both evaluation determinants must be absolutely irreducible.

## Case II: vertical is low (impossible for every q)

Shear by the unique high graph to get W=C x U, dim C=d and dim U=h. The linear map a -> F_a=pi_U M_a|C takes values in Hom(C,Y/U), a d by d matrix space. For a!=0 it cannot be zero since an invertible M_a cannot map a d-space into an h-space. The ranks are one for exactly q^d-1 nonzero a, and d for all other nonzero a. The rank-at-most-one parameters Z form a linear subspace: sums have rank at most two, and d>=3; scalar multiples remain rank at most one. Hence dim Z=d.

A linear space of matrices of rank at most one has a common image line or a common kernel hyperplane. Indeed, two rank-one maps u tensor f and v tensor g with independent u,v and independent f,g have sum of rank two. If there are two independent image lines, comparing with both forces every functional to lie on the same line; otherwise all images lie on one line.

In the common image case, every nonzero M_a for a in Z maps C bijectively onto the same d-space U' (the preimage of that line in Y/U). It induces an invertible map X/C -> Y/U'. Evaluating these induced maps on a fixed nonzero quotient vector gives a linear injection Z -> Y/U', impossible because d>h=dim(Y/U'). In the common kernel case, every M_a for nonzero a in Z maps the common h-dimensional kernel H bijectively onto U. Evaluation at a fixed nonzero x in H gives a linear injection Z -> U, the same dimension contradiction. Thus Case II cannot occur for any q.

## Case III: vertical is disjoint

Write W=graph N. Shear by the unique high graph so the high parameter is a=0, and let b be any low parameter. Then nullity N=d and nullity(M_b-N)=h. The homogeneous top part D(a)=det M_a of F(a)=det(M_a-N) is anisotropic of degree k in k variables, hence irreducible over F_q. A nontrivial factorization of F would factor D into positive-degree homogeneous factors, so F is F_q-irreducible.

The univariate polynomial f(t)=F(tb) has degree k with nonzero leading coefficient det M_b. By determinant multilinearity it has a zero at 0 of order at least d and at 1 of order at least h. Since d+h=k, these orders are exact, and

    F(tb)=det M_b * t^d * (t-1)^h.

The multivariate multiplicity of F at 0 is at least d (fact 4) and at most d by this line restriction. It is therefore exactly d. By facts 2 and 4, the number s of absolute conjugate factors divides k and d. Since gcd(k,d)=1, s=1. Thus F is absolutely irreducible over every q where this case occurs.

Additional structure: the q^d+1 singular parameters are an affine cap (no three collinear), since three roots of multiplicity >=h would exceed degree k on a nonconstant rational line. On the line through any two distinct low parameters a,b, the determinant polynomial has degree k and roots at 0,1 of multiplicity at least h. Its remaining linear factor has a rational root; by the cap property this root is one of 0,1. Thus one low endpoint has exact multiplicity h+1 along their secant and the other h. This orients every pair of low parameters by which endpoint has the extra order; it is an additional necessary condition, not yet a full exclusion.

## Effective point-count exclusion

Theorem 5.2 of Cafure and Matera, "Improved explicit estimates on the number of solutions of equations over a finite field", Finite Fields Appl. 12 (2006), 155-185 ([arXiv:math/0405302](https://arxiv.org/abs/math/0405302)), gives for an absolutely irreducible affine hypersurface of degree k in k variables

    #Z(F_q) >= q^(k-1) - (k-1)(k-2) q^(k-3/2) - 5 k^(13/3) q^(k-2).

Under the bound in the theorem this is >= q^(k-1)/2. In Case I the count is exactly one, contradicting nonsingularity of evaluation at every nonzero x. In Case III the count is exactly q^d+1, also less than q^(k-1)/2 for q>=4 and k>=5. This proves nonexistence for all sufficiently large q in every fixed odd dimension.

## Status

This is a new proof of a strictly stronger restricted theorem than the previous prime-dimension result. It does not settle the general first beyond-spread equality question: nonlinear spreads and the one-high matching are not covered. The explicit estimate is deliberately conservative; the necessary absolute irreducibility and Case II exclusion hold without a field-size threshold. Independent review and external novelty comparison pending.


**Agent 23 follow-up (2026-12-02):** [Rank-five plane-curve obstructions](linear-five-plane-curve-obstruction-agent23.md) strengthen the finite-high threshold to q>=7 for k=5, and exclude even a linear low core without completion at q>=139 (commuting evaluation pencils q>=37). The vertical-low result above remains unconditional. Review pending.
