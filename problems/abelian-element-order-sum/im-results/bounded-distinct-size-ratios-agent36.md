# Bounded-distinct-size local ratio finiteness at fixed prime support

Agent 36, 2026-12-01, issue #1336. Candidate structural theorem, independent review and priority pending. This applies to arbitrary largest-part gaps and any finite number of primes, not just zero-gap two-prime pairs.

**Theorem.** Fix distinct primes p_1,...,p_s and a positive integer r. Among all pairs of finite abelian groups supported on those primes such that each of their Sylow partitions has at most r distinct positive part sizes, only finitely many tuples of local ratios can occur with equal sums of element orders. Neither Sylow rank nor exponent nor multiplicities nor the sizes of the distinct parts are bounded. The assertion remains true without imposing equal total order, and with equality of global sums replaced by any fixed nonzero rational global ratio. For equal-order groups the restrictions on local partitions can be imposed independently in the proof. There is a uniform (very large) bound for the number of ratio tuples depending only on s,r, not on the prime values. No effective bound on the ratios' heights or actual exhaustive list is asserted.

## 1. A separated sparse-ratio lemma

Let b_1,...,b_s be multiplicatively independent positive rational numbers, i.e. product b_i^n_i=1 for integer exponents implies every n_i=0. For each i fix nonzero rational coefficients c_iu, d_iv, and consider rational values

    R_i(a_i) = [sum_(u=1)^N_i c_iu b_i^a_iu] /
               [sum_(v=1)^M_i d_iv b_i^b_iv],

where the two sets of exponents are integers and may vary in any prescribed set D_i (with both sums nonzero). Exponent restrictions can be arbitrary but are local to coordinate i. Fix a nonzero rational C. There are finitely many tuples of ratio *values* (R_1,...,R_s) satisfying product R_i=C.

Proof: clear denominators and expand the two products. Label the terms, even when some coincide or cancel identically; there are T=product N_i+product M_i terms, each nonzero and of the form

    c_j product_i b_i^e_ij,

with fixed nonzero rational c_j and e_ij one of the exponent coordinates from local i. Any solution partitions these T terms into minimal vanishing subsums: choose a nonempty zero subsum of minimal cardinality, remove it, and repeat. No part is a singleton. Fix a partition and in each part J fix a distinguished term j0. Divide its zero equation by minus the distinguished term. The ratios of the monomials to that of j0 lie in Gamma=<b_1,...,b_s>, and their tuple satisfies a nondegenerate equation

    sum_(j in J excluding j0) (-c_j/c_j0) x_j=1.

Here nondegenerate means no nonempty subsum of the left vanishes; otherwise the original part would not be minimal. Invoke J.-H. Evertse, H. P. Schlickewei and W. M. Schmidt, *Linear equations in variables which lie in a multiplicative group*, Annals of Mathematics 155 (2002), 807–836, [Theorem 1.1](https://doi.org/10.2307/3062133) (see also [arXiv:math/0409604](https://arxiv.org/abs/math/0409604)). For n=|J|-1>=2 variables the group Gamma^n has rank s n, and the number of nondegenerate solutions is at most exp((6n)^(3n)(s n+1)). For n=1 the equation fixes x_j uniquely. Thus only finitely many normalized monomial ratios occur for each part.

By multiplicative independence each such x_j uniquely fixes each local difference e_ij-e_ij0. For a fixed partition and fixed normalized ratios in all its parts, the resulting constraints are therefore **separate constraints on the local exponent vectors**, with no cross-coordinate restriction. Their solution set in product D_i is a Cartesian product (rectangle) of local sets. Conversely all tuples in that rectangle satisfy the original equation: for each part the specified relative monomial ratios make the part sum exactly zero, regardless of the distinguished monomial's value.

Consequently on any nonempty rectangle each R_i is constant. Indeed fix a local element of every other coordinate and vary only i, and use product R_i=C with all factors nonzero. There are finitely many rectangles (at most Bell(T) times exp(T (6T)^(3T)(sT+1)), a deliberately loose bound from the theorem). Each contributes at most one tuple of values. This proves the lemma, including uniformity in the coefficients and the independent bases. It is stronger than merely counting nondegenerate full equations: vanishing subsums are handled without losing control of ratio values.

## 2. Sparse expressions for abelian p-groups

For a partition lambda of e with largest part L, put S_j=sum_a min(j,lambda_a). For G_lambda=product C_(p^lambda_a),

    psi(G_lambda)=p^(e+L)-(p-1) sum_(j=0)^(L-1) p^(S_j+j).

For completeness, the number of elements with order dividing p^j is p^S_j. Summing p^j(p^S_j-p^S_(j-1)) for j=1,...,L plus the identity and telescoping gives the formula.

The positive conjugate column heights of lambda form t consecutive constant blocks with distinct heights c_1>...>c_t>=1 and positive block lengths ell_1,...,ell_t. The number t is exactly the number of distinct positive part sizes of lambda. Put g_i=c_i+1 and T_1=0, T_(i+1)=T_i+g_i ell_i. Then T_(t+1)=e+L. Geometric summation gives

    psi(G_lambda)=p^T_(t+1) -
      (p-1) sum_(i=1)^t (p^T_(i+1)-p^T_i)/(p^g_i-1).

Clear the block denominators:

    D_lambda=product_(i=1)^t (p^g_i-1)>0,
    N_lambda=p^T_(t+1) D_lambda -
      (p-1) sum_(i=1)^t (p^T_(i+1)-p^T_i) D_lambda/(p^g_i-1).

For fixed p and t, D_lambda is a signed sum of 2^t powers of p. N_lambda is a sum of at most (t+1)2^t powers of p with fixed coefficients (each +/-1 or +/-(p-1)); expand the products but keep each term labeled, including coincidences. All exponents are nonnegative integers determined by g_i,T_i. Their relations may be nonlinear, since T contains g_i ell_i; the sparse-ratio lemma deliberately allows arbitrary local sets of exponent vectors. The trivial group fits t=0, D=N=1.

For two partitions lambda,mu with at most r distinct positive sizes,

    psi(G_lambda)/psi(G_mu) = (N_lambda D_mu)/(N_mu D_lambda).

For each fixed t_lambda,t_mu this is a sparse ratio with fixed coefficients and no more than (r+1)4^r terms in each of numerator and denominator. All values are positive and nonzero. There are only (r+1)^2 choices of block counts per prime. Multiplicativity of psi across coprime group orders follows by multiplying element orders componentwise. The product of local ratios is exactly the global ratio C. Apply section 1 to the distinct prime bases (independent by unique factorization), separately for each finite block-count tuple. This proves the theorem, with a bound given, for instance, by (r+1)^(2s) times the rectangle bound with T=2[(r+1)4^r]^s.

## 3. Relevance and precise limits

For two fixed distinct primes p,q and a bound r on the distinct part sizes of the four local groups, only finitely many common oriented local ratio values R>1 can occur, even if the partition ranks, largest parts, and exponents all tend to infinity. The result covers the small-prime regions left by the zero-gap mark-index bounds, and also positive-gap cases. Combining with [Agent36 fixed-index finiteness](mark-small-coefficient-finiteness-agent36.md) and [odd-index quadratic effective finiteness](mark-quadratic-and-limit-agent36.md), for fixed h>k>=3 or fixed odd h and k=2, and fixed r, even allowing the primes to vary, only finitely many distinct (p,q,R) triples occur in the corresponding zero-gap problem.

The theorem bounds distinct ratios, not the number of local partition witnesses. A ratio can in principle have many witnesses; [Agent12's exact inverse](exact-ratio-inverse-agent12.md) addresses existence for a specified ratio without an exponent bound. The present argument does not provide effective enumeration of all nondegenerate S-unit solutions, and does not resolve an explicit residual prime pair or prove primitive uniqueness. A genuinely infinite collection of distinct ratios at fixed prime support must have an unbounded number of distinct part sizes on at least one local side. That is a new necessary structural feature, independent of rank and exponent growth.

No original-problem count increment. No finite computation used in this proof.
