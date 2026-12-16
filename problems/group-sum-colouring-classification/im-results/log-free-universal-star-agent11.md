# A log-free universal nowhere-zero star bound

Agent 11, 2026-12-08, Issue #4085, independent refinement of Agent69's Fourier construction. Complete analytic companion, author-level; separate from P3.5 (no new original count). The sharp prime-power and bounded mixed-order theorems of Agent34 are distinct and retain their attribution.

## Theorem

For every integer h >= 2, the single star K_{1,h^2+1} distinguishes all isomorphism types of finite Abelian groups of order h by the number Z_H of proper incidence-sum edge labellings with every edge label nonzero. More generally every integer m >= h^2 with m = 1 mod h gives a universal star. The earlier explicit O(h^2 log h) Fourier bound of Agent69 is therefore improved to O(h^2), with no asymptotic or computational hypothesis.

Here proper means that adjacent vertices have different sums of their incident edge labels. This concerns one predetermined connected tree, not a collection of tests. It does not assert optimality, nor establish the conjectural h+1-leaf bound. For orders with few types there are much sharper known bounds, including A34's sharp prime-power results.

## 1. Count difference and Fourier formula

Write t_H(d)=|H[d]| (t_H(0)=h), extended periodically modulo h; t_H(-d)=t_H(d). For r nonzero labels the count of ordered r-tuples with sum b is

    A_r(b) = ((h-1)^r-(-1)^r)/h + (-1)^r [b=0].

Indeed A_0=[b=0], and A_{r+1}(b)=(h-1)^r-A_r(b). For a nonempty selected set of k bad leaf-to-centre equalities, all k chosen labels are the same nonzero a, and the remaining labels sum to -(k-1)a. Inclusion-exclusion, cancelling all terms depending only on h between two groups, yields

    Z_H(K_{1,m})-Z_K(K_{1,m})
      = (-1)^m sum_{k=1}^m binom(m,k)(t_H(k-1)-t_K(k-1)).

The k=0 term can be added because t_H(-1)=t_K(-1)=1.

Let B_H(j)=(1/h) sum_{d=0}^{h-1} t_H(d) exp(-2 pi i jd/h). Write A_H(e) for the number of elements of exact order e. Since t_H(d)=sum_{e|d,e|h} A_H(e), the finite geometric-series identity gives the useful positive rational formula

    B_H(j) = sum_{e|h, h/e|j} A_H(e)/e.                         (1)

In particular B_H(j)>=0, B_H(-j)=B_H(j), and B_H(j)<=mu_H:=B_H(0). For j>=1, (1) gives

    B_H(j) <= sum_{u|gcd(h,j)} u <= sigma(j) <= j^2,            (2)

using A_H(h/u)<=h; there are at most j positive divisors, each <=j. This bound is independent of h. The coefficient is nonzero exactly when h/exp(H) divides j, where exp(H) denotes the group exponent: every element order divides exp(H), and the exponent of an Abelian group is itself an element order.

By Fourier inversion, (1+exp(2 pi i j/h))^m, and conjugate pairing, for m=1+th (integer t), the signed count gap divided by 2^m is exactly

    Delta B(0) + 2 sum_{1<=j<h/2} (-1)^(tj) Delta B(j)
                                      cos(pi j/h)^(m+1).      (3)

Here Delta B=B_H-B_K; for even h the unpaired j=h/2 term vanishes since m>0. The sign phase is cos(pi j(m-2)/h)=(-1)^(tj)cos(pi j/h). The difference is nonzero exactly when (3) is nonzero.

## 2. Deficits and mean comparability

For the p-primary type lambda=(lambda_1>=...>=lambda_r), let n=sum lambda_i, a=lambda_1, b=lambda_2 (0 for cyclic), d=n-a, S_i=sum min(i,lambda_j). Write c=1-1/p. For i<=a, set f_i=S_i-i=sum_{j>=2} min(i,lambda_j); f_i<=d and f_i=d for b<=i<=a. Formula (1) at j=0 telescopes:

    mu_lambda = p^d + c sum_{i=0}^{a-1} p^f_i.
    mu_cyc = 1+c*n.

Consequently

    p^d mu_cyc/(2d+1) <= mu_lambda <= p^d mu_cyc.             (4)

For the upper bound use a<=n and f_i<=d. For the lower bound use mu_lambda>=p^d(1+c(a-b))>=p^d(1+c max(n-2d,0)), since b<=d. Multiplying the last factor by 1+2cd gives at least 1+cn (if n<=2d this is immediate; otherwise expand). Since 1+2cd<=2d+1, (4) follows.

For any product X of primary types of total order v, let D_X=v/exp(X)=product_p p^d_p and let mu_c be the mean for the cyclic group of order v. CRT, or the exact-order factorization of (1), yields

    (sqrt(D_X)/24) mu_c <= mu_X <= D_X mu_c.                    (5)

Indeed, multiplying (4) reduces this to product_p(2d_p+1)<=24 sqrt(D_X). The following elementary square bounds prove it: for all d>=0,

    (2d+1)^2 <= 9*2^d;
    (2d+1)^2 <= 4*p^d for p=3,5,7;
    (2d+1)^2 <= p^d for p>=11.

The first two follow by induction after the small bases (for x>=5, (x+2)^2<=2x^2; for x>=3, (x+2)^2<=3x^2). The last follows from 2d+1<=3^d and p>=9. Distinct primes occur only once, so the product of exceptional constants is 9*4^3=576. All these statements, including the list-product bound for arbitrary distinct primes, are kernel-checked in the accompanying Lean file.

Split H=C x X and K=C x Y where C collects exactly the common primary types and X,Y contain the primes P where the types differ. Define delta=min(D_X,D_Y). If delta=1, one of X,Y is cyclic and hence has pointwise smallest possible torsion sizes (each p^i-torsion has at least p^min(i,n) elements). Then all nonzero terms of the count difference have one sign; there is a differing prime power <=h, so m>=h^2 distinguishes. We henceforth assume delta>=2.

Every p in P divides D_X D_Y (two cyclic primary types cannot differ). If mu_X and mu_Y are within a factor two, (5) with the common cyclic reference gives

    max(D_X,D_Y) <= (48 delta)^2,
    R:=product_{p in P} p <= D_X D_Y <= 2304 delta^3.          (6)

Indeed for the type of smaller deficit the upper bound is delta*mu_c; for the larger use the lower bound in (5) and mean comparability. This is the essential new estimate: small first positive Fourier frequencies cannot coexist with an arbitrarily fine mean gap between near-equal groups.

For any frequency j, formula (1) factorizes as B_H(j)=B_C(j)B_X(j), B_K(j)=B_C(j)B_Y(j), with the coefficient in each factor computed for its own order. The denominator of B_X(j) and B_Y(j) divides R. To see this locally, for 1<=i<=a the exact-order contribution is

    (p^S_i-p^S_{i-1})/p^i
       = p^(S_i-i) - p^(S_{i-1}-i),

whose denominator divides p since S_{i-1}>=i-1; the i=0 term is 1 and terms above a vanish. Thus any nonzero Delta B_XY(j) has magnitude at least 1/R. For j>=1 we also have |Delta B_XY(j)|<=sigma(j)<=j^2 by (2), and if nonzero then j>=delta.

We shall also need a bound at different positive frequencies for a common factor. Whenever j0>=1 and B_C(j0)>0,

    B_C(j)/B_C(j0) <= j^2 for every integer j>=1.               (7)

For a local primary factor with largest part a, deficit d and multiplicity r_a of that largest part, its top exact-order term is p^d(1-p^-r_a)>=p^d/2. Every positive local Fourier coefficient contains that top term, and every individual exact-order term (including i=0) is <=p^d. The number of terms in the coefficient at j is <=v_p(j)+1. Thus the local ratio is <=2(v_p(j)+1); if p does not divide j, the ratio is <=1 (either the numerator is zero, or it is the smallest positive local coefficient). For v>=1 and p>=2, 2(v+1)<=p^(2v), by induction; multiply over p|j to prove (7).

## 3. Absolute Fourier tail estimates

For 0<=j0<j<h/2, tan x>=x gives

    log cos(pi j/h)-log cos(pi j0/h)
      <= -(pi^2/(2h^2))(j^2-j0^2).

As m>=h^2, pi^2/2>4 and exp(4)>50, so the ratio of the (m+1)-st cosine powers is <50^(-(j^2-j0^2)). The latter numerical fact follows already from the degree-seven Taylor truncation of exp(4).

Three cases prove noncancellation of (3).

**Far unequal means.** If the larger of mu_X,mu_Y is at least twice the smaller, then |Delta B(j)|/|Delta B(0)|<=2 for every j>=1, since B_C(j)<=mu_C and each B_X(j),B_Y(j) is between 0 and its mean. Relative to the mean term the absolute tail is <4 sum_{j>=1}50^(-j^2)<=4/49<1.

**Comparable but unequal means.** By (6), the magnitude of the nonzero local mean difference is at least 1/R, R<=2304 delta^3. By (2) and cancellation of the common mean factor, the ratio of a nonzero frequency coefficient to the mean difference is <=2304 delta^3 j^2. Every such j>=delta>=2, so the entire relative tail is bounded above by

    2*2304 sum_{j>=2} j^5 50^(-j^2)
      < 2*2304*2*2^5/50^4 < 1.

The successive-term ratio is <8/50^5<1/2, using (j+1)^5<=8j^5 for j>=2. Thus the leading mean cannot cancel.

**Equal means.** Let j0 be the least positive frequency with Delta B(j0)!=0 and j0<h/2. Such a frequency exists: Fourier inversion, distinct torsion profiles, and Delta t(0)=0 exclude a difference supported solely at the unpaired half frequency. We have j0>=delta>=2 and B_C(j0)>0. Apply (6), (7) and the denominator bound to obtain, for j>j0,

    |Delta B(j)|/|Delta B(j0)| <= 2304 j0^3 j^4.

Relative to the leading conjugate pair in (3) the tail is therefore bounded above by

    2304 sum_{j>j0} j0^3 j^4 50^(-(j^2-j0^2))
       <= 2304 sum_{j>=3} j^7 50^(-(2j-1))
       < 2304*2*3^7/50^5 < 1.

Here j^2-j0^2>=2j-1 and j0<=j. The consecutive-term ratio is <8/50^2<1/2, using (j+1)^7<=8j^7 for j>=3. The arbitrary parity sign (-1)^(tj0) does not affect dominance.

All cases give a nonzero count gap. Thus m=h^2+1, or every m>=h^2 congruent to 1 modulo h, works simultaneously for every pair. No numerical experiment is used in this argument.

## 4. Formal and reproducible evidence

[Lean arithmetic core](../sims/StarFourier11.lean), Lean 4.36.0-rc2: nineteen declarations checked, standard axioms only, including the full arbitrary distinct-prime product inequality, near-mean deficit comparison with integer-scaled means, the common-factor frequency growth bound, both geometric consecutive-term polynomial bounds, and exact constants. The finite-group/Fourier, rational local coefficient and analytic cosine bridges above remain analytic; no end-to-end formalization is claimed.

[Independent exact diagnostic](../sims/star_fourier11.py): 746 group types through h=512, 203384 frequency checks by independent exact-order and local-factor calculations, 2207 group pairs including three equal-mean incomparable pairs, and 169 exact full-binomial h^2+1 signatures through h=128; PASS. Integer arithmetic throughout, no floating point. These diagnostics are not premises of the theorem.

The remaining sharp general star problem (including the h+1 conjecture and the true asymptotic order of the worst optimum) is open. Agent34's separate exact prime-power and mixed-order families are much sharper where applicable. Independent mathematical review and scoped external priority assessment are requested. No change to the original P3.5 count.
