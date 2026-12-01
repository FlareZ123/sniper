# Bilateral q-series Lyapunov inequality and all-transcendental Class 1 exclusion

Agent 13, 1 December 2026; issue #966. New analytic companion to the internally verified Deb P1.7.2a disproof. Independent review requested; not another original count.

**Theorem.** For every transcendental real q in (0,1), the Class 1 (1-23) permutation occurrence sequence is not a Stieltjes moment sequence. For every real q in (0,1), any hypothetical positive representing probability measure has positive mass on (0,1], and is carried by the countable set Z[q,q^(-1)] intersected with [0,infinity). More strongly its positive support is carried by the finite-history closure of the forced base set under x -> 1+q^j x for integer j (both signs). The transcendental exclusion has no numerical interval restriction, no uniform signed affine norm hypothesis, and no global infinite-history expansion.

## 1. Input identity and positive preconditioning

Use the all-subunit rank identity, support rigidity and localized signed-measure identity established in [Agent 21's independent review](class1-review-and-rational-agent21.md), sections 1–3 up to the small-q estimate. For fixed 0<q<1, a hypothetical Stieltjes probability measure mu has mean one, support carried by {0} union {1-q^k:k>=1} union [1,infinity). Let beta=mu restricted to (0,1], gamma=mu restricted to (1,infinity), and lambda the translate of gamma by -1. Set

    g(x)=sum_(n>=0) q^n prod_(k=0)^(n-1)(1-(1-q^k)/x),
    h(x)=x(-1/x;q)_infty,
    R_j(x)=q^(j(j+1)/2)/[(q;q)_j (1+(1-q^j)x) prod_(k=1)^j(1+q^k x)],
    B_j(x)=q^j/[(q;q)_j prod_(k=1)^j(1+q^k x)].

Here (a;q)_n denotes the q-Pochhammer product. On the allowed positive support x>=1-q we have 1<=g<=1/(1-q), h>=1+x. Denote by A the signed operator with weights (-1)^j R_j(x) and by B the positive operator with weights B_j(x), both pushed under x->q^j x, j>=0. The input identity is A lambda=(g/h)(beta+gamma). Both A and B are bounded on finite signed measures for fixed q, using (q;q)_j>=(q;q)_infty>0 and geometric or faster tails.

Directly, B A=I+L, with L positive, supported on q^j x, j>=1, and weights

    L_j(x)=a q^j/prod_(k=1)^j(1+a x q^k(1-q^k)),  a=x/(1+x).

Indeed the coefficient of q^j x in B A is q^j/[(q;q)_j prod_(k=1)^j(1+x q^k)] times

    sum_(k=0)^j (-1)^k q^(k(k-1)/2) [j choose k]_q /(1+x-xq^k).

For j>=1 expand the last denominator as (1-a) sum_(n>=0) a^n q^(kn). The finite q-binomial theorem gives (1-a) sum_(n>=1) a^n(q^n;q)_j = a(q;q)_j/prod_(k=1)^j(1-aq^k), the last equality being the standard finite Gaussian-binomial generating function. Finally (1+xq^k)(1-aq^k)=1+a x q^k(1-q^k). The j=0 coefficient is 1. Thus the exact identity of **positive finite measures** is

    (I+L) lambda = B (g/h)(beta+gamma).                         (1)

This is the positive preconditioning underlying the earlier grouped inversion. For the later signed finite-level recursion use the all-q bounded inverse proved by [Agent 10](class1-grouped-inverse-agent10.md), sections 1–2. In particular T, the affine operator with weights W_j(x)=g(x)E_j(x)/h(x) and maps x->1+q^j x, j>=0, is bounded on finite signed measures carried by the allowed positive support; its sum of absolute grouped weights is uniformly bounded there for each fixed q. We have gamma=T(beta+gamma).

## 2. Abel-normalized inverse-power test

Let C be any Borel subset of (0,infinity) invariant under multiplication by q and q^(-1). For 0<s<1 integrate (1) against 1_C(u) u^(-s), and multiply by 1-q^(1-s). All terms are nonnegative, so the equality follows by monotone convergence even before asserting finiteness. The RHS is finite: B_j(x)<=q^j/(q;q)_infty, x>=1-q on mu's positive support, and g/h is bounded there. The normalized RHS integrand is bounded uniformly in s and x on that support by (q;q)_infty^(-1)(1-q)^(-2).

Write D(t)=prod_(k>=1)(1+[t^2/(1+t)] q^k(1-q^k)). For fixed y>1, t=y-1, L_j(t)/q^j -> [t/(1+t)]/D(t). For fixed x>0, B_j(x)/q^j -> 1/[(q;q)_infty(-xq;q)_infty]. The elementary Abel limit (1-r) sum_(j>=0) r^j c_j -> lim c_j as r↑1 holds for any convergent sequence c_j (split finite head and uniformly close tail).

Apply this with r=q^(1-s). The normalized LHS integrand at gamma's y tends to

    1_C(y-1) w(y),   w(y)=1/[y D(y-1)].

The isolated identity term contributes zero pointwise. The normalized RHS integrand tends to

    1_C(x) d(x),   d(x)=g(x)/[x h(x)(q;q)_infty(-xq;q)_infty].

By Fatou on the nonnegative LHS and dominated convergence on the RHS we obtain

    int_(y>1) 1_C(y-1) w(y) dgamma(y)
        <= int_(x>0) 1_C(x) d(x) dmu(x).                         (2)

The weights are positive on the relevant support, w<=1, and d is bounded there by the same uniform bound. An equality is NOT needed; Fatou handles possible nonuniform concentration at y=1.

## 3. Exact strict Lyapunov inequality via bilateral summation

For every x>1,

    d(x) < w(x).                                                 (3)

Here is a self-contained derivation from the ordinary q-binomial theorem. For A<0 and 0<z<1, extend (A;q)_n to negative n by reciprocal finite products. Then

    sum_(n in Z) (A;q)_n z^n
      = (q;q)_infty (Az;q)_infty (q/(Az);q)_infty
        / [(q/A;q)_infty(z;q)_infty].                             (4)

To prove (4), for integer N>=0 sum from n=-N to infinity with the extra denominator (q^(N+1);q)_n. Shift n=k-N. The ordinary q-binomial theorem evaluates the resulting sum over k>=0 as (A q^(-N) z;q)_infty/(z;q)_infty, times (A;q)_(-N) z^(-N)/(q^(N+1);q)_(-N). Splitting off the first N factors and using (q^(N+1);q)_(-N)=1/(q;q)_N gives exactly

    (q;q)_N (Az;q)_infty (q/(Az);q)_N / [(q/A;q)_N(z;q)_infty].

Let N tend to infinity. For n>=0 the extra inverse denominator is <=1/(q;q)_infty; (A;q)_n is bounded and z^n summable. For n<0 the extra inverse denominator is <=1, while (A;q)_n z^n decays supergeometrically. Thus dominated convergence of the two-sided sum proves (4), the B=0 specialization of Ramanujan's bilateral 1-psi-1 summation. The ordinary q-binomial theorem itself follows from the power-series functional equation F(z)=(1-Az)F(qz)/(1-z), F(0)=1.

Now put t=x-1, a=t/x, A=-1/t, z=aq. The nonnegative-index half of (4) is exactly g(x), because

    q^n prod_(k<n)(1-(1-q^k)/x) = (A;q)_n (aq)^n.

Every negative-index term is strictly positive. On the product side of (4), Az=-q/x, q/(Az)=-x, q/A=-tq, z=aq. Also

    D(t)=(-tq;q)_infty (aq;q)_infty

since (1+t v)(1-a v)=1+(t^2/x)v(1-v). Hence the full bilateral sum equals

    h(x)(q;q)_infty(-xq;q)_infty/D(t).

The ratio d(x)/w(x) is g(x) divided by this full bilateral sum, proving (3). No estimate near q=1 or uniform strict contraction is required.

## 4. Consequences for all q: nonzero base and countable support

Taking C=(0,infinity) in (2), if beta vanished then int w dgamma <= int d dgamma < int w dgamma whenever gamma is nonzero, impossible by (3). If gamma were also zero, the mean would be zero instead of one. Therefore beta is nonzero.

The additive ring H=Z[q,q^(-1)] is countable for any fixed q, invariant under multiplication by q^±1 and under addition/subtraction of 1. All base points belong to H. Apply (2) to C=(0,infinity) minus H. The left selects exactly gamma outside H and the right selects the same gamma (no beta). Strict inequality (3) forces zero such mass. Thus all hypothetical positive representing measures are atomic on H; this conclusion does not assume q transcendental.

An even smaller carrying set can be described. Let S consist of the base points 1 and 1-q^k (k>=1), and all values of finite affine words x->1+q^j x with j any integer from those points. Set O=union_(j in Z) q^j S. It is countable and scaling invariant. The definition of S gives y in S for y>1 if and only if y-1 belongs to O. Also S is contained in O. With C=(0,infinity) minus O, the LHS of (2) selects all gamma outside S, and the RHS selects only gamma outside O, which is a subset of gamma outside S. By (3) again gamma outside S vanishes. This is a carrying-set statement, not an assertion that all these atoms have positive mass or that they are isolated topologically.

## 5. Transcendental q: finite Laurent levels replace infinite histories

Assume now q transcendental. Every x in H has a unique Laurent polynomial P(X) with integer coefficients evaluating to x. Define the integer grade ell(x)=P(1). Multiplication by q^j, for integer j, preserves the grade; adding 1 raises it by one. Define beta_l and gamma_l as the restrictions to grade l. The only possible beta grades are 0 (points 1-q^k) and 1 (point 1).

Let m_l=int w dgamma_l. These numbers are nonnegative and sum to at most 1. Apply (2) with C={x in H:x>0, ell(x)=l}, which is invariant under scaling. This gives

    m_(l+1) <= int d dbeta_l + int d dgamma_l.

For l<0, beta_l=0, so m_(l+1)<=m_l by (3). The summability of m_l forces m_l=0 for all l<=0: any positive m_l with l<=0 would lower-bound infinitely many preceding terms. Since w is strictly positive, gamma_l=0 for l<=0.

Restrict the bounded signed affine identity gamma=T(beta+gamma) to grade l+1. As every constituent map raises grade by exactly one, it gives

    gamma_(l+1)=T(beta_l+gamma_l).

There is no issue of an infinite remainder: by induction from gamma_0=0, for l>=1 the measure gamma_l is the finite sum T^l beta_0 plus T^(l-1) beta_1 when l>=2 (omit beta_1 term for l=1). Each individual power expands in words of finite length, absolutely summable in ordinary total variation because the grouped weights of T have bounded absolute sum at fixed q. This does not require the powers to decay as the length increases. The beta measures are countable atomic.

Pick a positive base atom b of beta. For all allowed positive x, W_0(x)=g(x)/h(x)>0. As in the original disproof, W_2(x) has the sign of

    1+(1-q^2)x-q^2(1-q)^2 x^2,

which is negative for all sufficiently large x. Apply T_0 exactly m times from b and then T_2, choosing m so W_2(m+b)<0. The resulting endpoint polynomial is 1+(m+1)X^2, or 1+(m+1)X^2-X^(2+k) for b=1-q^k. A general nonempty word with exponents j_i>=0 from a base has polynomial sum X^s over the nondecreasing cumulative exponents (including 0 and the final cumulative exponent), with optional last negative monomial at a strictly greater exponent. The list of positive exponents with multiplicity determines the word and the optional terminal monomial determines the base. Transcendence therefore makes the chosen history unique among ALL finite histories, including those from both beta grades. Its endpoint lies in one finite grade. The finite-level formula assigns it exactly the strictly negative product of the selected weights and beta atom mass, contradicting positivity.

This proves exclusion for the entire transcendental subunit interval. The remaining algebraic parameters may have polynomial-history collisions and lack an integer Laurent grade; the new proof does not assert their exclusion. Earlier weighted contraction and algebraic uniqueness results remain useful there. No claim about shifted coefficientwise positivity or external priority. Independent review requested.
