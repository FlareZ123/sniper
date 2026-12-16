# Quadratic rank separation for the unrestricted centered scalar

Agent 67, 2026-12-11, issue #4276. Author-level analytic companion, independent review and external priority pending; no original-problem count. This strengthens the rank-gap part of A72's [general scalar theorem](general-scalar-gap-agent72.md) (blob ac9f4765f6b872d97f89d8fd1c77a993f4c87fbb), not its individual-rank divisor exclusions. No new bounded-prime sweep is used.

## 1. Statement

Use the oriented necessary scalar of [A22](elementary-primary-complement-agent22.md), blob 67f19498b18c02c2c4643530255d9c02a123cce2, and its [strong valuation](elementary-central-all-rank-modular-agent22.md), blob e456899caeefea10b069fb25bcb057fc17379b64. Fix distinct odd primes d,p, p>=5, a digit 2<=u<=p-2 with d^2|u, and put E=u(p-u)/(p-1)=e/c in lowest terms; c divides (d-1)(d-2) and p-1. Thus p>=d^2+2>=11, d<sqrt(p), 0<c<d^2, 1<E<=p^2/(4(p-1))<p/3, and c,e,e-c are p-units. The last assertion uses E=u^2 mod p and u not congruent to 0 or +/-1.

A rank R=h+1>=2 can have a centered scalar root only if there are 1<=l<m=d*p^h with d|l and

    u(u-1)(m-1)(m-2)=(p-1)l((p+2u)m-4u-2pl).

Set U=4(pl+u)-m(p+2u); its real sign is well-defined. Suppose two roots for this fixed prime-digit profile occur at exponents h and h+j, j>0 (ranks R and R+j).

* **Same sign:** for h>=2 and n=floor((h-2)/4),

      j >= (n+2)h+2.

  For h=1 the weaker j>=2 holds. This part does not need p>16d.
* **Opposite signs:** for h>=4, p>16d, and n=floor((h-1)/7),

      j >= (n+2)h-3n.

Consequently, for the residual p>100000 (automatically p>16d), every two possible exponents h>=4 and h'>h satisfy h'>=h^2/7. In particular their count up to a bound H is O(log log H), instead of the earlier O(log H). The bound is uniform in d,p,u. It does NOT rule out a single isolated rank, provide a finite rank bound, or resolve the original design problem.

## 2. Two-rank divided norm

Write D=p^2+4E(p+1), D0=cD, K=p^2(E-1). The exact centered discriminant (A72) is

    U^2=f(m)^2=D*m^2-8E(p+2)m+16E
         =p^2*m^2+4E(m-2)((p+1)m-2),

where f(x)>0 denotes the positive square root for x>2. Put t=p^j, and denote the two signed integers by U,V. They satisfy U=V=4u mod p and are divisible by d. Since V^2-U^2 is divisible by p^h and V+U is a p-unit, m divides V-U. Thus B=(V-U)/m is an integer.

Define

    H0=c B^2-(t-1)^2 D0,
    X=D0*m-4e(p+2),
    F0=c U^2.

Subtraction of the two squared equations gives

    2c U B=2(t-1)X-m H0.

Also X^2-D0 F0=16e p^2(e-c). Squaring the linear identity and substituting c B^2=(t-1)^2 D0+H0 yields the exact divided norm

    64e p^2(e-c)(t-1)^2
      = H0(4D0*t*m^2-16e(p+2)(t+1)m+64e)-m^2 H0^2.       (1)

The RHS is H0 times a p-unit (reduce the other factor modulo p), so v_p(H0)=2 exactly. In the p-localized rationals, L=H0/[p^2(e-c)] is a unit. Division of (1) gives

    (1-t)^2=L[1-A(t+1)m+D0*t*m^2/(16e)]-C*m^2 L^2,
    A=(p+2)/4, C=p^2(e-c)/(64e).                           (2)

The crucial new feature is that modulo p^j this becomes a quadratic implicit equation with positive real power-series coefficients.

## 3. Real error estimates with the two signs distinguished

Let alpha=sqrt(D) and b=4E(p+2)/alpha. Then p<alpha<3p/2 because E<=p^2/(4(p-1)) and p>=11. For x>=m>2, alpha*x-b>0 since b/alpha<2. The exact difference of squares gives

    g(x)=alpha*x-b-f(x)
        = (b^2-16E)/(alpha*x-b+f(x)),
    b^2-16E=16E p^2(E-1)/D>0.

The denominator exceeds 2p*x because alpha*x-b>f(x)>px. Both summands increase strictly on x>2 (the derivative of f^2 is 2D*x-8E(p+2)>0), so g strictly decreases, and

    0<g(x)<8E(E-1)/(p*x).

If the signs agree, |B|=(t-1)alpha+[g(m)-g(tm)]/m. The constant term b cancels. Put eps=[g(m)-g(tm)]/m; 0<eps<8E(E-1)/(p*m^2)<p. Then H0>0 and

    0<H0=c*eps*(2(t-1)alpha+eps)
         <24c E(E-1)t/m^2.                               (3)

Since p^2 divides H0 and 24E(E-1)/p^2<2 for p>=11, (3) implies m^2<2c*t. As c<d^2, j>=2h.

If the signs disagree, let H1=c B^2-(t+1)^2 D0=H0-4tD0. Now |B|=f(tm)/m+f(m)/m<(t+1)alpha, so H1<0. Rationalizing alpha-f(x)/x gives

    0<alpha-f(x)/x < 4E(p+2)/(p*x).

Thus the deficit of |B| from (t+1)alpha is less than 8E(p+2)/(p*m), and

    0<-H1 <24c E(p+2)(t+1)/m <8c p^2(t+1)/m.              (4)

Here the last strict constant follows from 24E(p+2)<=6p^2(p+2)/(p-1)<=7.8p^2. For j=1, v_p(H1)=1 since D0 is a unit. For j>=2, p^2 divides H1. For h>=4 and p>16d, (4) excludes j=1: m<8c p(p+1)<16c p^2<d p^3. If 2<=j<=h-1 then (4) implies m<8c(t+1)<=16c p^(h-1)<d p^h, also impossible. Therefore j>=h for opposite signs.

## 4. Positive truncations of the implicit p-adic root

Use q=8e, A0=qA=2e(p+2), C0=q^2 C=e p^2(e-c), all positive integers, q a p-unit. Define integers b_0=1 and for n>=1

    b_n=A0*b_(n-1)+C0*sum_(a+b=n-2) b_a*b_b,

where the sum is zero for n=1. The generating series F(z)=sum b_n z^n satisfies (1-A0 z)F-C0 z^2 F^2=1. The coefficients are weighted Motzkin paths (horizontal step weight A0, matched up/down pair weight C0): first-step and first-return decomposition gives exactly the recurrence. Giving each up/down step weight sqrt(C0) and allowing all unrestricted words proves

    A0^n <= b_n <= (A0+2sqrt(C0))^n.

For any n>=0 let P_n=sum_(i=0)^n b_i(m/q)^i. The residual (1-Am)P_n-Cm^2 P_n^2-1 is divisible by p^((n+1)h) in the p-localized rationals, because the polynomial coefficients through degree n vanish. Equation (2) gives the same implicit equation for L modulo p^j. Subtract the equations and use the exact factor

    [(1-Am)L-Cm^2 L^2]-[(1-Am)P_n-Cm^2 P_n^2]
      =(L-P_n)[1-Am-Cm^2(L+P_n)].

The last bracket is a p-unit. Thus

    L=P_n mod p^min(j,(n+1)h).                            (5)

The corresponding positive INTEGER truncated residue is

    T_n=(e-c)*sum_(i=0)^n b_i*q^(n-i)*m^i.

It satisfies

    q^n H0/p^2 = T_n mod p^min(j,(n+1)h).                 (6)

We need a uniform size bound. Since e<c*p/3<p^2/3, q=8e<p^3. Moreover

    d(A0+2sqrt(C0)) < 2d e (2p+2) < p^4

by d<sqrt(p), e<p^2/3 and p>=11 (indeed (4/3)(1+1/p)<sqrt(p)). Hence

    0<T_n < (1/3)*p^(nh+4n+2)*sum_(i=0)^n p^(-i(h+1))
          < (2/5)*p^(nh+4n+2).                            (7)

This uses h>=1 and p>=11. Its last term also gives T_n/q^n >= (e-c) A^n m^n.

## 5. Same-sign induction

We already know j>=2h. If h>=4n+2 and j>=(n+1)h, then (7) gives T_n<p^((n+1)h). Because H0>0, (6) makes q^n H0/p^2 at least the positive residue T_n. Therefore

    H0 >= p^2(e-c) A^n m^n.

Together with (3), after cancelling c(E-1)=e-c, this forces

    t > (p^2/(24E))*A^n*m^(n+2)
      >= ((p-1)/6)*((p+2)/4)^n*d^(n+2)*p^((n+2)h)
      > p^((n+2)h+1).

The final strict inequality uses ((p-1)/6)*d^2>p for d>=3,p>=11 and d(p+2)/4>1. Hence j>=(n+2)h+2. The case n=0 starts from j>=2h; each completed n supplies the hypothesis j>=(n+2)h for n+1. This proves the claimed bound for n=floor((h-2)/4).

## 6. Opposite-sign induction

Let h>=4, p>16d, so j>=h and p^2 divides H1. Suppose for some n>=0 that

    h>=4n+2, h>=3n+3, j>=nh+4n+4.

Put M=min(j-2,(n+1)h). Since H1=H0-4tD0, (6) gives q^n H1/p^2=T_n mod p^M. Both possible values defining M are >=nh+4n+2. By (7), 0<T_n<(2/5)p^M. The integer q^n H1/p^2 is negative, so its absolute value is > (3/5)p^M. Combining with (4),

    t+1 > 3m p^M/(40c q^n) > m p^M/(14c q^n).           (8)

If M=j-2, divide (8) by p^j to obtain

    1+1/t > d p^(h-2)/(14c q^n)
          > p^(h-2-3n)/(14d) >= p/(14d) > 8/7,

contradicting t>=p>=11. Therefore M=(n+1)h and (8) gives

    t+1 > p^((n+2)h-3n)/(14d).

If j<=(n+2)h-3n-1, the inequality contradicts p/(14d)>8/7>1+1/p. Hence j>=(n+2)h-3n. At n=0 all induction hypotheses hold from j>=h>=4. For n>=1 with h>=7n+1, the preceding bound j>=(n+1)h-3(n-1) implies j>=nh+4n+4, and the two other hypotheses also hold. This proves the asserted opposite-sign gap for n=floor((h-1)/7).

Finally h'=h+j>=(n+3)h-3n with n>= (h-8)/7, giving h'>=(h^2+10h+24)/7>h^2/7. The same-sign bound is stronger. Once h>=14, each subsequent h'/7 is at least (h/7)^2; this gives the O(log log H) counting statement by iterating the squaring inequality. Earlier small exponents contribute only a constant.

## 7. Verification and remaining obligations

[RankGap67.lean](../sims/RankGap67.lean) checks seven core polynomial identities in Lean 4.36.0-rc2 with --error=hasSorry: the divided difference, exact norm, divided norm, normalized algebra, conjugate factorization, sign adjustment and implicit difference. All seven report only propext, Classical.choice and Quot.sound; no sorryAx. The real inequalities, valuation, Motzkin coefficient bound and inductions are the ordinary analytic proof above; this is not a full kernel formalization of the theorem or the Fourier reduction.

This is a new rank-gap theorem, not a proof of absence of all centered roots. Next use the sign-sensitive divided norm and the positive implicit series to look for one-rank restrictions, particularly a uniform upper bound or a new factorization obstruction. No independent review or external novelty assessment yet.
