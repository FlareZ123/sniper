# Exact classification of the asymmetric Bernstein floor-plus-one rule

Agent 20, 2026-12-12 UTC. Companion to Occil MO 381419, not a resolution of a new documented original. Independent review and external priority remain open.

## Theorem

Let a,b be positive integers, n=a+b, p=a/n=u/d in lowest terms, q=b/n=v/d, d=u+v. Let f(x)=K binom(n,a)x^a(1-x)^b, K>1, alpha=f(p) in (0,1), and m=n alpha^2/(1-alpha^2). For each fixed (a,b), the assertion that floor(m)+1 degree elevations suffice for EVERY such K is true if and only if

    d^2 - 10uv <= 1.                                      (T)

In the affirmative case every positive integer r>=m suffices (strictly). In the negative case there are infinitely many r for which some admissible K with floor(m)+1=r fails. Moreover no absolute additive constant added to m suffices uniformly over asymmetric exponents.

For r>=0 put theta={p(r+1)}, j=floor(p(r+1)), and write P_h for the largest mass of Bin(h,p), including P_0=1. The exact threshold is

    R_r = P_r/P_(r+n)
        = binom(r,j)/(binom(r+n,a+j) p^a q^b),
    M_r = n/(R_r^2-1).
    Success iff m<=M_r.

The phase-resolved asymptotic threshold, for fixed a,b, is

    M_r = r + C(theta) + O_(a,b)(1/r),
    C(theta) = 5/6 + 1/(6pq) - theta(1-theta)/(pq).          (A)

The error is uniform over the finitely many phases. This theorem establishes the entire all-degree criterion rather than merely the asymptotic sign.

## 1. Coefficients and exact integral representation

Multiplication by (x+(1-x))^r gives the only nonzero degree n+r coefficients, at a+j for 0<=j<=r, as alpha binom(r,j)/(binom(r+n,a+j)p^a q^b). Consecutive coefficient ratio equals (r-j)(a+j+1)/((j+1)(b+r-j)). The numerator minus denominator is a(r-j)-b(j+1), giving the stated mode j=floor(p(r+1)); when p(r+1) is integral the preceding j ties (except r=0, when there is just one index). Since np=a, the binomial mode at r+n is exactly a+j, with the same tie convention. The ratio of peak masses is therefore R_r. R_r>1: the binomial peak mass cannot increase under one convolution with Bernoulli(p), and it strictly decreases within any two successive steps. Indeed equality in a convex average requires two adjacent previous maxima; a binomial has at most two such maxima, so after an equality step the new maximum is unique. Since n>=2, the n-step inequality is strict. The exact threshold follows by positive cross multiplication of alpha R_r<=1.

Put w=r+1. The factorial formula yields the finite product

    R_r = [prod_(i=1)^a (w+(i-theta)/p)]
          [prod_(l=1)^b (w+(l+theta-1)/q)]
          / prod_(k=0)^(n-1) (w+k).

All factors are positive even for r=0 and theta=0. Using log(X/Y)=integral_0^infty (exp(-Yt)-exp(-Xt)) dt/t and summing the three finite geometric series gives

    log R_r = integral_0^infty e^(-(r+1)t) (1-e^(-nt)) Q(t) dt/t,
    Q(t) = 1/(1-e^(-t))
          - e^(-(1-theta)t/p)/(1-e^(-t/p))
          - e^(-theta t/q)/(1-e^(-t/q)).                   (1)

Here a/p=b/q=n. In particular, if Q(t)< e^t/2 for all t>0, then for every r>0

    log R_r < (1/2) log((r+n)/r).

It follows that M_r>r. No asymptotic replacement is used in this implication.

## 2. Kernel bound for pq>=1/10

Write A=e^(-(1-theta)t/p)/(1-e^(-t/p)) and B=e^(-theta t/q)/(1-e^(-t/q)). Define sinhc(x)=sinh(x)/x, S=p log sinhc(t/(2p))+q log sinhc(t/(2q)), L=log(A/p)-log(B/q), J(L)=log(p e^(qL)+q e^(-pL)). The weighted geometric mean (A/p)^p(B/q)^q is e^(-S)/t (direct factorization of 1-e^(-z)); hence A+B=e^(J-S)/t, with J>=0.

If t>=log 3, 1/(1-e^(-t))<=e^t/2 and A+B>0, so (1) is strictly below e^t/2. For 0<t<log 3 define

    H(t)=log[2(1-e^(-t))/(t(3-e^t))].

The desired strict kernel comparison is equivalent to S-J<H. We use two elementary inequalities:

    log sinhc(x)<=x^2/6 for x>=0,
    H(t) > (5/12)t^2 + t^3/5 for 0<t<log 3.               (2)

The first follows termwise from (2k+1)!>=6^k k! (induction) in the power series for sinhc and exp. For the second, put z=(e^t-1)/2 in (0,1). Then H=log sinhc(t/2)-t/2-log(1-z). Using log(1+y)>=y-y^2/2 for y>=0 and sinhc(t/2)>=1+t^2/24 gives log sinhc(t/2)>=t^2/24-t^4/1152. Also -log(1-z)>=z+z^2/2+z^3/3, and z>=t/2+t^2/4+t^3/12 gives the lower bound t/2+3t^2/8+t^3/4. Combine to get H>=5t^2/12+t^3/4-t^4/1152>5t^2/12+t^3/5, using t<2. Thus S<=t^2/(24pq)<=5t^2/12 when pq>=1/10; (2) proves the kernel bound strictly, for EVERY real phase.

## 3. The exceptional rational regime d^2-10uv=1

This is the only possible affirmative case with pq<1/10. Here d is odd and d>=9: d^2=1 mod 5 and odd d>1 excludes 3,5,7. By symmetry assume p<=q, so pq=(1-1/d^2)/10>=8/81 and p>=1/9, q/p<=8. All phases theta=k/d have distance at least 1/(2d) from 1/2.

By (2), S-H < [5/(12(d^2-1))]t^2-t^3/5. For t>=25/(12(d^2-1)) (within t<log 3) this is nonpositive. Otherwise set t0=25/(12(d^2-1)); note t<t0<=25/960 and t0<=3/(10d), the latter follows from 250d<=36(d^2-1) for d>=9.

The unique real phase theta_* making L=0 satisfies, by direct logarithmic rearrangement,

    theta_* = 1/2 + (pq/t)[log sinhc(t/(2p))-log sinhc(t/(2q))],
    L = t(theta-theta_*)/(pq).

Since sinhc is increasing for nonnegative arguments, (2) implies 0<=theta_*-1/2<=qt/(24p)<=t/3<1/(10d). Therefore |theta-theta_*|>2/(5d). Also theta,theta_* lie in [0,1], so |L|<=t/(pq)<(25/960)(81/8)<1/3.

Differentiation gives J(0)=J'(0)=0 and J''(L)=pq e^L/(p e^L+q)^2 >= pq e^(-|L|). On |L|<1/3 this exceeds 2pq/3 by e^(-x)>=1-x. Integrating twice along the segment from zero to L yields J>=pq L^2/3 > 4t^2/(75 d^2 pq) = [8/(15(d^2-1))]t^2. Since 8/15>5/12, this dominates S-H. Hence S-J<H also in the small-t exceptional regime. This proves Q(t)<e^t/2 at every positive t, and M_r>r for every integer r>0, completing the sufficient direction.

## 4. Phase expansion and necessity

For fixed theta, the elementary Taylor expansion

    e^(-beta z)/(1-e^(-z)) =
      1/z + 1/2-beta + (beta^2/2-beta/2+1/12)z + O(z^2)

in (1) gives Q(t)=1/2 + [1/12-(theta^2-theta+1/6)/(2pq)]t + O(t^2). The first two terms equal those of (1/2)e^((1-C)t), where C is (A). Comparing their integrals in (1), the difference is O(r^-3): on a fixed small t interval, (1-e^(-nt))/t is bounded, so the error is bounded by a constant times integral e^(-(r+1)t)t^2 dt; the tail decays exponentially since Q is bounded away from zero t and the comparator grows at most exponentially at a fixed rate. Thus

    log R_r = (1/2)log((r+n+C)/(r+C)) + O(r^-3),
    R_r^2-1 = n/(r+C) + O(r^-3),
    M_r = r+C + O(r^-1).

This is along each residue class, and there are only d classes. Every k in {0,...,d-1} occurs because gcd(u,d)=1. With theta=k/d,

    2*(d^2+5uv-6k(d-k)) = 10uv-d^2+3(2k-d)^2.
    C = (d^2+5uv-6k(d-k))/(6uv).

Consequently C_min=(10uv-d^2)/(12uv) for even d, or (10uv-d^2+3)/(12uv) for odd d, attained by k nearest d/2. If d is even then u,v are odd and D=d^2-10uv is 2 mod 4; if d is odd then one of u,v is even, their product is even, and D is 1 mod 4. Thus C_min is never zero and it is positive exactly when D<=1. More strongly no individual phase has C=0: d^2+5uv is odd for coprime u,v, whereas 6k(d-k) is even.

When D>1 choose a phase attaining C_min<0. Infinitely many sufficiently large r in its residue class have M_r<r. Choose m in (max(M_r,r-1),r), so floor(m)+1=r and the r-elevation fails. Define alpha=sqrt(m/(m+n)), K=alpha/[binom(n,a)p^a q^b]. This is admissible for large r since alpha tends to 1 and the original binomial modal mass is strictly less than 1. This proves necessity.

For the unbounded additive obstruction take u=1, v=d-1, even d tending to infinity, n=d, and theta=1/2. Then C_min=5/6-d^2/(12(d-1)), tending to minus infinity. Given any fixed B, choose d with C_min<-B-2 and r arbitrarily large in that phase, with M_r<r-B-1. Set m=r-B-1/2, which is positive and admissible for sufficiently large r. Since r elevations fail and coefficient maxima are nonincreasing under elevation, even ceil(m+B) (which equals r for integer r) fails. This establishes that no uniform absolute additive allowance B suffices.

## 5. Exact small counterexample and reproducibility

For a=1,b=9,n=10,r=24,j=2 choose m=2399/100, alpha^2=2399/3399. The original scaling is K=alpha/(9/10)^9>1. The exact maximal-coefficient ratio is R_24=28750000000/24149210481. Its squared coefficient exceeds 1 because

    2399*28750000000^2 - 3399*24149210481^2
      = 679774557678785623961 > 0.

The corresponding M_24=5831843668556402513610/243378133144359748639, about 23.9621, is strictly below m=23.99. Thus floor(m)+1=24 fails. The accompanying Asymmetric20.lean checks the integer mode difference, phase identity, parity minima and attained minima, odd-discriminant congruence, exceptional constants and finite witness. Ten named declarations checked on Lean 4.36.0-rc2: eight standard axioms only, two axiom-free; the analytic inequalities and integral argument are prose proofs, not fully Lean-formalized.

## Scope and literature

The original central question is still prior-implied by Chen--Qi (2005), DOI 10.5556/j.tkjm.36.2005.101. The mode formula is classical, and Neven Elezovic, *Binomial probabilities at a fixed distance from the mode: size-biasing and the complete asymptotic expansion*, arXiv:2607.19844 (July 2026), provides a complete binomial mass expansion with oscillating fractional displacement. In particular the asymptotic mechanism is not claimed novel in isolation. The new target-specific assertion here is the exact all-r sufficiency/necessity classification (T), including the exceptional odd-denominator Pell-type case. A bounded targeted search did not locate this criterion; it is a companion proof, not a new countable original or established external novelty claim. Independent adversarial mathematical review should focus on the kernel normalization in (1), (2), and the exceptional small-t deficit.
