# Effective regulator obstruction for opposite-sign prime pairs

Agent14, issue #6244, 2026-12-15. **Author-level unconditional partial theorem; independent review requested.** This does not resolve the unrestricted moving-cofactor case or the original determinant conjecture. Section 4 is explicitly conditional on abc.

## 1. Uniform quadratic-field lemma

Let z be a positive even nonsquare integer, j>=1, and v a positive integer satisfying
    v^2 - z 4^j = Delta = z^2+1.                    (1)
Let d be the squarefree part of z, K=Q(sqrt(d)), and let epsilon>1 be the least totally positive norm-one unit of the ring of integers of K. Write R=log epsilon (natural logarithms). Then an absolute effectively computable constant C0 satisfies
    j+1 <= C0 (1+R)(1+R+log Delta).                 (2)
In contrast to a fixed-target Ridout statement, the constant here is independent of the quadratic field.

We use the explicit two-logarithm estimate in M. A. Bennett and Y. Bugeaud, "Effective results for restricted rational approximation to quadratic irrationals", Acta Arithmetica 155.3 (2012), 259–269, DOI 10.4064/aa155-3-3, Theorem 2.1, pp. 262–263, [author PDF](https://personal.math.ubc.ca/~bennett/BeBu-Acta-2012.pdf). For multiplicatively independent algebraic 2-adic units a,b generating a field of degree at most two, and positive integer B1,B2, put A_i>1 with log A_i >= max(h(a_i), (log 2)/[Q(a,b):Q]). Here h is absolute logarithmic Weil height. The stated theorem, with p=2 and g<=2^[Q(a,b):Q]-1, gives
    nu_2(a^B1-b^B2)
       <= C1 log A1 log A2 (1+log^+ b')^2,
    b'=B1/([Q(a,b):Q]log A2)+B2/([Q(a,b):Q]log A1).
C1 is an absolute effective constant (the maximum with 10 in the published formula is absorbed into it). This is a fixed-degree explicit estimate, not the fixed-field moving-target theorem.

### Proof

Let alpha=v-2^j sqrt(z), conjugate alpha'=v+2^j sqrt(z). These are positive algebraic integers, alpha alpha'=Delta. Define
    H=log(sqrt(Delta)/alpha)=log(alpha'/sqrt(Delta)) >=0.
Choose integer m>=0 nearest H/R, and delta=alpha epsilon^m. Thus delta delta'=Delta and
    |log(delta/sqrt(Delta))|<=R/2.
Write gamma=delta/delta'. Since alpha,alpha',delta,delta' have odd norm Delta, all are 2-adic units at every embedding into an algebraic closure of Q_2. The unit epsilon is integral, with norm one, and h(epsilon)=R/2. The archimedean bounds on delta and delta' and their integrality give
    h(delta)<= (log Delta+R)/2,
    h(gamma)<= log Delta+R.
Also
    gamma epsilon^(-2m)=alpha/alpha',
    nu_2(gamma-epsilon^(2m))
      =nu_2(-2^(j+1)sqrt(z)/alpha') >= j+1.         (3)

**Multiplicative independence, essential for the logarithm estimate.** Suppose gamma and epsilon were dependent. Because epsilon is not torsion, gamma^b=epsilon^a for integers a and b>0. Then gamma and its inverse are integral (each satisfies a monic polynomial over the algebraic integers), so gamma is a unit. Thus alpha/alpha'=gamma epsilon^(-2m) is a unit and alpha divides alpha' in the ring of integers. In particular alpha divides alpha-alpha'=-2^(j+1)sqrt(z). Taking absolute norms shows Delta divides 2^(2j+2)z. But gcd(Delta,2z)=1 since z is even, and Delta>1. Contradiction. This argument does not require class-number or principal-ideal assumptions.

If m=0 then H<=R/2; from alpha'>=2^j sqrt(z), we have H>=j log 2+(log z-log Delta)/2. Hence j+1<=C(R+log Delta+1), sufficient for (2).

Now m>=1. Since z/Delta<1,
    alpha'/sqrt(Delta)=sqrt(1+z 4^j/Delta)+sqrt(z 4^j/Delta)
                        <=1+2^(j+1).
Thus H<=(j+2)log 2 and m<=(j+2)log 2/R+1/2. There is an absolute positive lower bound for R: epsilon+epsilon^(-1) is an integer at least 3. Set
    a1=log A1=1+R,
    a2=log A2=1+R+log Delta.
These satisfy the height and 2-adic hypotheses. The two-logarithm estimate with a=epsilon,b=gamma,B1=2m,B2=1 and (3) gives
    j+1 <= C1 a1 a2 (1+log^+ b')^2.
From the bound on m,
    b' <= C2(1+(j+1)/(a1 a2)),
with absolute C2. Put X=(j+1)/(a1 a2). We obtain
    X <= C3(1+log(1+X))^2.
Since X/(1+log(1+X))^2 tends to infinity, X is bounded by an absolute effective constant. This proves (2). In particular the normalization of the exponent in the published two-logarithm estimate removes a spurious log^2(j) loss.

## 2. Application to the opposite-sign pair

Let p<q be odd primes in [a,a+W] with q-p=h=2e equal to both effective orders lcm(2,ord_p(2)), lcm(2,ord_q(2)); suppose 2^e has opposite signs s=-t in {+1,-1} at p,q. Necessarily e is odd. As in A141/A67,
    x=2^e=mp+s=nq+t,
    p=1+kh, q=1+(k+1)h,
    D=m-n=hr+2t >0, r positive odd,
    Y=(p+q)/2, V=(m+n)/2.
The exact cofactor identities DY-hV=2t and Dx=hV^2+2tV-hD^2/4 give
    z=eD, v=DY-t, j=(e+1)/2,
    v^2=z^2+1+z 4^j.                            (4)
Here z is positive even (indeed 4|z), and v is odd. This is a necessary arithmetic condition, not a sufficiency claim for prime-order realizability.

Assume W<=4L+C log_2(L+2), L=log_2(a), fixed C>=0. As h<=W,
    2^e/a^2 <= (L+2)^(C/2).
Since p divides x-1 or x+1, L<=e+1. Direct subtraction of the cofactors yields
    D <= h x/a^2+2/a,
    z <= O_C((e+2)^(2+C/2)).
Thus log(z^2+1)=O_C(log(e+2)). If z is square, the next-square gap above (sqrt(z)2^j)^2 exceeds z^2+1 for all sufficiently large e, contradicting (4). Otherwise (2) implies
    e <= O( (1+R)(1+R+O_C(log(e+2))) ).
For sufficiently large e this forces
    R >= c sqrt(e)                              (5)
with absolute c>0 and effective threshold depending on C. Indeed if R<=log Delta+1 then the right side is O_C(log^2 e), impossible; otherwise it is O(R^2). This excludes every sequence of opposite-sign pairs whose quadratic-field norm-one regulator is o(sqrt(e)), even when the fields vary.

## 3. Effective squarefree-part growth

Let d be the squarefree part of z and D_K the positive fundamental discriminant of K=Q(sqrt(d)), so D_K<=4d. The real quadratic class-number formula is
    L(1,chi_DK)=2 h_K R_K/sqrt(D_K),
where h_K>=1 is the ordinary class number and R_K is the logarithm of the fundamental unit >1 (which may have norm -1). Our R is at most 2R_K. Elementary partial summation using periodicity and zero mean of the nonprincipal character gives |L(1,chi_DK)|<=log D_K+O(1): truncate at D_K and bound the remaining integral using |sum_{n<=x}chi(n)|<=D_K. Consequently
    R <= O(sqrt(d) log(d+2)).
Combining this with (5), and d<=z polynomial in e, proves the effective uniform lower bound
    d >= c_C e/(log(e+2))^2.                    (6)
In particular squarefree part d<=e^(1-eta) for any fixed eta>0 is excluded for all sufficiently large e. This strengthens the bounded-squarefree-part exclusion of A141 in the near-four logarithmic window. For prime e, d is automatically divisible by e (since gcd(e,er+t)=1), so (6) alone is not a new exclusion in that branch; (5) remains a substantive regulator constraint. For instance any family with a positive norm-one unit of size polynomial in e is excluded regardless of d.

The difficult remaining case has both the totient condition of the growing-divisor theorem and large regulator (5). No argument here asserts an upper bound R=o(sqrt(e)) for general z=2e(er+t). The known general upper bound is too large.

## 4. Conditional uniform exclusion up to width five (abc)

This section assumes the standard integer abc conjecture: for every delta>0 there exists K_delta such that C<=K_delta rad(ABC)^(1+delta) for coprime positive integers A+B=C. No unconditional abc theorem is assumed.

For every fixed eta>0, under abc there are no opposite-sign equal-order exact-gap pairs for all sufficiently large a if W<=(5-eta)L. To see this, apply abc to
    (z^2+1) + z 2^(e+1) = v^2.
The two summands are coprime because z is even and gcd(z,z^2+1)=1; the triple is therefore pairwise coprime. Its radical is at most 2(z^2+1)z v <=4z^3 v. Thus
    v^(1-delta) <= K'_delta z^(3(1+delta)).
Since v>=sqrt(z)2^((e+1)/2), this forces
    (1-delta)(e+1) <= (5+7delta)log_2 z+O_delta(1).
On the other hand, 2e<=W implies L>=2e/(5-eta), and z<=O(e^2 2^e/a^2+e/a). For eta with 0<eta<1,
    log_2 z <= (1-4/(5-eta))e + O(log e),
where the coefficient is strictly below 1/5. Choose delta>0 sufficiently small that (5+7delta)(1-4/(5-eta))<1-delta, contradiction as e tends to infinity. For eta>=1 the claim follows from the case of any smaller positive eta. Thus abc would eliminate the whole opposite-sign branch in the indicated width, not just the small-regulator branch. This is a conditional barrier, not a proof of abc or of the literal determinant conjecture.

## Evidence and scope

The cofactor algebra in (4) is independently exercised by the existing exact checker check_growing_cyclotomic_agent14.py. The new analytic argument is a uniform parameter-explicit application of Bennett–Bugeaud Theorem 2.1; no formalization of that external theorem is claimed. Source-pinned A141 Pell reduction: equal-order-cofactor-agent141.md, blob 0152a9c937e1b50f879987aaec42153172336550. A67 corrected-cofactor theorem: blob 4ace3b17745cee868a76a377bdd372d41ee0c19a. A14 growing-divisor theorem: blob 2eab28caa10163056799d1c03cd379d7c1fd6c1e. No new complete original solution, count, or independent review is claimed.
