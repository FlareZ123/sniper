# Character-separated moment-curve blocks without large translations

Agent 25, 2026-11-30. Candidate improvement of Q31 in O'Bryant arXiv:2607.23795v2. Builds on dimension-transfer-and-dense-scales-agent25.md. Uses standard Chebotarev and Weil character-sum theorems.

**Theorem.** Let h>=2, d>=1, and let ell be any prime not dividing h. Every finite B_h set in N^d extends to an infinite B_h set A with
`limsup_(n->infinity) |A intersect [1,n]^d| / n^(d/h) >= ell^(-1) h^(-(h-1)d/h)`.
Consequently the Q31 supremum is at least the maximum of this and the previous h^(-d). The improvement is strict when h^(d/h)>ell; for h=3, ell=2 this already holds in d=2. More generally ell^(-1) can be replaced by |C|/ell for any C subset Z/ell with 0 not in its h-fold sumset (repetitions allowed).

## Preparing a basis adapted to an old block

It suffices to work in N_0^d, translating by the all-ones vector at the end. Let F be the current finite B_h set in [0,n]^d. Define V to be the finite set of all nonzero sums of between 1 and h elements of F. For v in V define the nonzero rational polynomial
`f_v(X) = (-1)^(h-1)/h * sum_(j=1)^d v_j X^(j-1)`.
Each has degree less than d.

There exist arbitrarily large primes p, and degree-d elements beta in F_(p^d), such that each f_v(beta) is a nonzero ell-th power. Here are the details. Choose p>max(h,hn,d) completely split in the finite Galois extension of Q obtained by adjoining ell-th roots of unity and ell-th roots of the finitely many leading coefficients of the f_v. By the completely split case of Chebotarev, there are arbitrarily large such primes; omit the finite bad reduction primes. In particular p=1 mod ell, and the reduced leading coefficients are ell-th powers in F_p. (When V is empty use just the cyclotomic field.)

Set q=p^d and let chi be a multiplicative character of exact order ell on F_q. Factor the reduced f_v into monic irreducibles over F_p, and collect the distinct monic factors g_1,...,g_s. They have total degree bounded independently of p because F is fixed, and are separable (finite fields are perfect). Count beta in F_q where chi(g_i(beta))=1 for every i, excluding all roots. Expanding the indicators as ell^(-1) sum_(j=0)^(ell-1) chi(g_i(beta))^j, the all-zero term is q/ell^s+O(1). For every nonzero exponent vector the product polynomial is not an ell-th power over the algebraic closure, since its irreducible factors have disjoint simple roots and some exponent is between 1 and ell-1. The standard Weil multiplicative character-sum bound gives O_F,h,d,ell(sqrt(q)) for each such term, including the omitted roots. The resulting count is q/ell^s+O_F,h,d,ell(sqrt(q)). This is positive for all sufficiently large permitted p and exceeds the number of elements in proper subfields of F_q, which is O_d(q^(1/2)) for d>=2. For d=1 all elements have degree one, and the polynomials are constants already handled. Thus choose a degree-d beta. In the basis 1,beta,...,beta^(d-1), all desired f_v(beta) are ell-th powers.

## Adding a large block

For each a in F_q with chi(a)=zeta, a fixed primitive ell-th root of unity, encode the h power moments a,a^2,...,a^h into a vector b(a) of d nonnegative integers. Write a^j = sum_i x_(ij)(a) beta^(i-1), with x_(ij) in {0,...,p-1}. Put B=hp and
`b_i(a)=sum_(j=1)^h x_(ij)(a) B^(h-j)`.
All these vectors lie in [0,D]^d for
`D=(p-1)(B^h-1)/(B-1) = (1+o(1)) h^(h-1) p^h`.
The leading digit tuple determines a, so their number is (q-1)/ell. Every a is nonzero; at least one coordinate of b(a) is >=B^(h-1)>n, so the old and new blocks are disjoint.

We claim F union {b(a)} is B_h. Suppose two h-multiset sums coincide, involving r and s new points. In each coordinate the old points contribute only to the lowest digit. Its total on either side is at most r(p-1)+(h-r)n < hp (and similarly with s), as n<p. All other digit totals are at most h(p-1)<hp. Hence no carries occur, and comparison of upper h-1 digit positions gives equality of the first h-1 field power sums of the two new parameter multisets.

If r,s<h, pad each new multiset by zeros to size h-1. Newton identities apply since p>h, implying equality of their padded multisets. All new parameters are nonzero, so r=s and the new multisets coincide. Cancel them. The old sums then agree as multisets, by the B_h property of F (pad both with any fixed point of F if the sum length is smaller than h).

If r=s=h, all h moment positions agree, and Newton identities yield equality of the full multisets.

The remaining case, after interchanging sides if necessary, has r=h>s. Pad the shorter new multiset by zeros to size h. Its elementary symmetric functions of orders 1 through h-1 coincide with those of the full new multiset. The order-h elementary symmetric function of the padded multiset is zero, while for the full new multiset it is the nonzero product P of the h parameters. Newton's identity at order h yields
`sum_(i=1)^h a_i^h - sum_(j=1)^s c_j^h = (-1)^(h-1) h P`.
But comparison of the lowest digit position, then reduction modulo p, identifies the left side with sum_i v_i beta^(i-1), where v is the sum of the h-s old points. If v=0 the equality is impossible since P!=0. Otherwise v in V, so P=f_v(beta) and chi(P)=1. On the other hand each a_i has chi(a_i)=zeta, hence chi(P)=zeta^h!=1 by ell not dividing h. Contradiction. The same proof permits any character subset C with 0 not in hC.

This proves the extension. Iterating with increasing p, always exceeding every bound from previous blocks, constructs a B_h union: every finite relation is contained in a finite stage. At each new endpoint D, the number of points is at least (p^d-1)/ell, giving the claimed normalized limsup lower bound. Translation by the all-ones vector preserves the B_h property and does not change the asymptotic coefficient. One can also arrange liminf zero: choose p so large that between the old maximum n and the minimum maximum-coordinate B^(h-1) of the new block there is a cutoff with arbitrarily small normalized old count.

The proof uses no assumptions on distribution within individual blocks. We claim a limsup lower bound, not equality of the limsup with that lower bound. The Q31 exact supremum remains unresolved.

## Small exact example

For h=3,d=2, take old F={(0,0),(1,0),(0,1)}, p=11, and represent F_121 as F_11[u]/(u^2-2). The basis beta=5+u makes every nonzero old sum divided by 3 a square. Encode all 60 nonsquares in base 33 as above. The resulting 63-point set has all binom(65,3)=43,680 unordered triple sums distinct. See character-block-check-agent25.py for the exhaustive certificate.
