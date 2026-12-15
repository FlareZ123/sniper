# Polynomial rigidity for mutual pairs: mixed-band exclusion and uniqueness near six logarithms

Agent12, 2026-12-15. **Author-level structural theorems; independent review and external priority pending.** This supersedes the earlier numerical packing bounds in [mutual-pair-packing-agent12.md](mutual-pair-packing-agent12.md), not their underlying dyadic-congruence argument. It concerns equal-order exact-gap mutual pairs only, not arbitrary longer cycles or the literal original determinant conjecture. The proof is elementary; in particular, it does not invoke a moving-target version of Ridout.

## Statements

Let a tend to infinity, L=log2 a, and count distinct pairs p<q of odd primes in [a,a+W] satisfying

    h(p)=h(q)=q-p=2e,   h(p)=lcm(2,ord_p(2)).

All logarithms below are base two. For sufficiently large a:

**Theorem A (band rigidity).** If W<=6L+c L^(1/3) for any fixed c>=0 and at least two pairs occur, every pair has half-order e>=3L-O(log W), and any two pairs have distinct midpoints. In particular no pair from the near-two band can coexist with one from the near-three band. The implicit constant in the lower half-order bound is absolute for fixed c.

**Theorem B (packing beyond six).** For every fixed 0<=c<6^(1/3), if W<=6L+c L^(1/3), there are at most two pairs. Furthermore, in W<=6L+o(L^(1/5)), any two pairs must both be same-sign: 2^e has the same sign +/-1 modulo their two primes.

**Theorem C (uniqueness at the double-log endpoint).** If W<=6L-2 log log W-4, there is at most one pair. This includes the stated endpoint, with no fixed epsilon loss.

These statements imply the earlier at-most-one, two, three, and smaller-sign packing bounds in their respective near-six windows for sufficiently large a. They do not exclude an individual opposite-sign pair.

## 1. Exact corrected cofactor and the comparison

For each pair, set u=(p+q)/2=p+e and write

    2^e=mp+s=nq+t,  s,t in {-1,1},
    sigma=(t-s)/2,  tau=(s+t)/2.

As in [Agent67's independently reviewed corrected-cofactor theorem](corrected-cofactor-uniqueness-agent67.md), p=1+2ek, n=rp+2sigma k, with r a positive odd integer. Set R=r+sigma/e. Then

    2^e=R(u^2-e^2)-(sigma/e)u+tau,                       (1)
    R=2^e/(pq)+sigma/(ep)-t/(pq).                        (2)

Exactly one of sigma,tau is nonzero and is a unit. If sigma is nonzero, e is odd and R has reduced denominator exactly e; otherwise R is an odd positive integer. In all cases R>=1-1/e. The effective order implies e tends to infinity and 2^e>=a^2(1-1/e)-1, so e>=2L-1 eventually.

Compare a higher half-order E and lower e, deficit d=E-e>0, T=2^d, upper midpoint u, lower midpoint v=u+z, and M=W-2E. The geometry gives |z|<=M+d. Write

    A=R_H,    b=T R_L-R_H,
    C_H=sigma_H/E,   C_L=T sigma_L/e,
    D_H=tau_H,       D_L=T tau_L.

The half-orders must be distinct: two different pairs with the same e have combined span at least 4e>=8L-4>W. For distinct half-orders b cannot vanish. Multiplication by T preserves the odd reduced denominator of an opposite-sign cofactor, so equality between two corrected cofactors would force the same odd denominator, or equate an odd integer to an even integer. Thus |b|>=1/(Ee).

From (2), telescoping reciprocal products and T<=2*2^E/a^2 give the uniform estimate

    |b| <= 2^(E-3L) [2(M+d)+2/e+2/a]+1/(Ea)+1/a^2.      (3)

Here |p_H-p_L|+|q_H-q_L|=2 max(|z|,d)<=2(M+d). Since W=O(L) whenever the window bound holds, W=Theta(L) in any sequence with a pair. The independently reviewed Agent67 general lower-half-order cutoff says that at most one pair can have e<=3L-3 ceil(log(W+1)) in any W=O(L). Consequently, for any two pairs,

    E>=3L-3 log W-O(1), E<=3L+(c/2)L^(1/3),
    M=O(L^(1/3)+log W), |b|<=a^(o(1)),                 (4)

uniformly. In particular M^2=o(L).

## 2. Exact linear division

Both normalized equations (1) equal 2^E. Subtract them and put K=E^2-e^2, F=2zu+z^2+K. This gives

    A F+b((u+z)^2-e^2)-(C_L-C_H)u-C_L z+D_L-D_H=0.     (5)

Let Q=Ee and P=(z^2-(E+e)^2)(z^2-d^2). The key divisibility is

    F | Q J,                                           (6)
    J=bP+2z[(K-z^2)C_L-(K+z^2)C_H]+4z^2(D_L-D_H).

Indeed 2z(u+z)=F+z^2-K; multiplying (5) by 4z^2 and Q and collecting terms in F leaves precisely QJ. The integer quotient is the negative of

    Q[4z^2 A+b(F+2(z^2-K))-2z(C_L-C_H)].

All quantities in brackets become integral after multiplication by Q. This is an exact identity, not an asymptotic division.

A geometric inequality used in both branches is

    K-z^2 >= d(E+e)-(M+d)^2 = 2(e-M)d-M^2 > 0          (7)

eventually, since d>=1, e>=2L-1, and M^2=o(L). Also z^2!=d^2: that would mean the pairs shared an endpoint, which has a unique effective order.

## 3. Small-T branch: high-band forcing

First suppose T<=a/W^5. If z=0, (2) and the equal midpoints give

    |b|=O(2^E W^2/a^4+T/(ea)+T/a^2)=o(1/W^2),

contradicting |b|>=1/(Ee). Thus z!=0, and |F|>=a for large a.

Using E,e,z=O(W), Q=O(W^2) and (3), the remainder satisfies

    |QJ|=O(W^6(|b|+1)+T W^4)=o(a).

Here |b|<=a^(o(1)) and T W^4<=a/W. By (6), J=0 exactly. If sigma_L=0, tau_L is a unit and the equality J=0 bounds 4z^2 T by O(W^4(|b|+1)). If sigma_L is a unit, tau_L=0 and (7) bounds 2|z|(K-z^2)T/e by the same quantity. In both cases

    T <= O(W^5(|b|+1)),
    d <= 6 log W+max(0,E-3L)+O(1),

by (3). Therefore e=E-d>=min(E,3L)-6 log W-O(1)>=3L-9 log W-O(1). This proves the claimed high-band bound in this branch.

## 4. Large-T branch: exact mixed-band exclusion

Suppose instead T>a/W^5. From (4) and e>=2L-1,

    d=L+O(L^(1/3)+log W),
    e=2L+O(L^(1/3)+log W),
    T=a^(1+o(1)).

Also R=R_L and X=2^(e-2d) are rational numbers whose numerators and denominators are bounded by a^(o(1)). For R this follows from (2) and the upper bound on e; for X use e-2d=3e-2E=O(L^(1/3)+log W). The same small-height property holds for b, the integer half-orders, z, and all unscaled sigma/e and tau. A nonzero rational of this type has absolute value at least a^(-o(1)). Finite sums, products and divisions by nonzero rationals of this type preserve the property.

We use the elementary large-variable coefficient fact: if T=a^(1+o(1)) and a fixed-degree polynomial in T with such rational coefficients vanishes, then all coefficients vanish for sufficiently large a. Clear a common denominator of size a^(o(1)); a nonzero highest integer coefficient has absolute value at least one, whereas all lower terms together are smaller than its term by a factor a^(-1+o(1)).

### 4a. Distinct midpoints

If z!=0, write the exact numerator of (6) as

    QJ = U T+V,
    U=2z(K-z^2)E sigma_L+4z^2 Q tau_L,
    V=(Qb)P-2z(K+z^2)e sigma_H-4z^2 Q tau_H.

Here U,V are integers of size a^(o(1)). Moreover U!=0 by (7), z!=0 and the exclusive nonzero sigma/tau alternatives. Since T=a^(1+o(1)), U T+V!=0 for large a. Its quotient k=(U T+V)/F is a nonzero integer of size a^(o(1)), since |F|>=a. The divisibility is now useful even though the remainder need not vanish: it forces

    u = alpha T+beta,
    alpha=U/(2zk) !=0,
    beta=(V-k(z^2+K))/(2zk).

Thus v=u+z=alpha T+gamma, with small-height rational alpha,gamma. Substituting into the lower equation (1), with s=sigma_L/e and t=tau_L, gives

    (R alpha^2-X)T^2+alpha(2R gamma-s)T
                +R(gamma^2-e^2)-s gamma+t=0.            (8)

By the large-variable coefficient fact all three coefficients vanish. The middle coefficient yields gamma=s/(2R); the constant then equals

    -R e^2-s^2/(4R)+t < 0

because R>=1-1/e, e tends to infinity and t<=1. Contradiction.

### 4b. Coincident midpoints

If z=0, let R=R_L, s=sigma_L/e, s_H=sigma_H/E, t=tau_L, t_H=tau_H. Using the lower equation

    R(u^2-e^2)-s u+t=X T^2

to eliminate u^2 in (5), with A=T R-b, yields exactly

    (s_H+b s/R-T s)u
       +(bX/R)T^2+(R K+t)T-b t/R-b K-t_H=0.            (9)

Write this as (c_1 T+c_0)u+a_2 T^2+a_1 T+a_0=0. All five coefficients have the small-height property and a_2=bX/R!=0. If s=0, then c_1=0 and u=a^(1+o(1)), so the quadratic term strictly dominates every other term, impossible.

If s!=0, set alpha=-a_2/c_1!=0 and beta=-(a_1+c_0 alpha)/c_1. Exact polynomial division gives

    (c_1 T+c_0)(u-alpha T-beta)=-(a_0+c_0 beta).

The right side is a^(o(1)), whereas |c_1 T+c_0|>=a^(1-o(1)). Therefore |u-alpha T-beta|<=a^(-1+o(1)). The difference is rational with denominator a^(o(1)), because u,T are integers and alpha,beta have small height. It must vanish exactly. Equation (8) now applies with gamma=beta, and gives the same contradiction.

This exhausts the large-T branch, proving Theorem A. Every pair in a window containing at least two is high: apply the two-pair result to it and another pair. In particular the mixed near-two/near-three possibility is excluded without needing to settle the single opposite-sign pair problem.

## 5. High-high exact remainder and same-sign rigidity

For any two surviving high pairs, d,|z|<=O((W-6L)_++log W), where x_+=max(x,0). Thus T=a^(o(1)); the small-T proof gives z!=0 and J=0. Write H_0=W-2 min(e,E), so |z|<=H_0 and d<=H_0/2. If sigma_H!=0, reducing QJ=0 modulo E and cancelling the sign gives

    E | e[P+2z(K+z^2)].
    E | d(z^2-d^2)(z^2-d^2+2z).                        (10)

The second follows from e=-d mod E, P=(z^2-e^2)^2 mod E. If sigma_L!=0, e is odd, so the factor T=2^d is cancellable modulo e. Reducing the same numerator yields

    e | E[P+2z(K-z^2)].
    e | d(z^2-d^2)(z^2-d^2-2z).                        (11)

Both products are nonzero: d>0, z^2!=d^2, and z^2-d^2 plus or minus 2z=0 would imply (z plus or minus 1)^2-d^2=1, impossible for integer d>0 by factoring the difference of squares. Their magnitudes are O(H_0^5). If W<=6L+o(L^(1/5)), Theorem A gives H_0=o(L^(1/5)), so neither product can be a nonzero multiple of a half-order of size ~3L. Thus sigma_H=sigma_L=0. This proves the same-sign assertion of Theorem B.

## 6. No three pairs up to a cube-root overshoot

Suppose three high pairs occur under W<=6L+c L^(1/3), c<6^(1/3). Write E=max(e_i), d_i=E-e_i, u_i=U+z_i with U one of the midpoints, and S_i=2^d_i R_i. All midpoints and half-orders are distinct. Put H=W-2 min e_i<=c L^(1/3)+O(log W). The mean spread is at most H and the deficit spread at most H/2.

Define cyclic coefficients c_1=z_2-z_3, c_2=z_3-z_1, c_3=z_1-z_2. They satisfy sum c_i=sum c_i z_i=0. Expanding (2) around U~a, uniformly,

    S_i = 2^E/U^2 - 2^(E+1) z_i/U^3 + O(a^(-1+o(1))).

Indeed the reciprocal-product error is O(2^E W^2/a^4), and the corrections are O(2^d_i/(e_i a)+2^d_i/a^2). Therefore sum c_i S_i=O(a^(-1+o(1))). It is a rational with denominator dividing e_1 e_2 e_3=O(W^3), so it is exactly zero.

If any sigma_i!=0, clear the three denominators, reduce modulo e_i and cancel the dyadic factor using oddness of e_i. This gives

    e_i | c_i(e_j-e_i)(e_k-e_i).

The right-hand side is a nonzero integer of absolute value at most H^3/4. Since e_i>=3L-O(log W) and c^3<6, this is strictly less than e_i for large a. Thus all three pairs are same-sign.

For same-sign cofactors expand to second order:

    S_i=2^E/U^2-2^(E+1)z_i/U^3
        +2^E(3 z_i^2+e_i^2)/U^4
        +O(2^E W^3/a^5+2^d_i/a^2).

The exact affine relation cancels the first two terms. Divide by 2^E/U^4. The error in the cyclic sum is O(W^4/a+W a^2 2^(-min e_i))=a^(-1+o(1)). Therefore the integer sum c_i(3 z_i^2+e_i^2) vanishes exactly. Inserting e_i=E-d_i gives

    2E sum c_i d_i = sum c_i(3 z_i^2+d_i^2).             (12)

Sort z_1<z_2<z_3. The quadratic midpoint determinant has absolute value (z_2-z_1)(z_3-z_2)(z_3-z_1)<=H^3/4. Since the positive and negative coefficient masses both equal z_3-z_1<=H, the deficit-square determinant also has absolute value at most H*(H/2)^2=H^3/4. Thus the right side of (12) is bounded by H^3<2E eventually (c^3<6). Both sides are integers, so sum c_i d_i=0. Hence d_i=alpha+beta z_i for rational alpha,beta. Substituting back into the right side of (12) gives (3+beta^2) sum c_i z_i^2=0, impossible because the Vandermonde product of distinct midpoints is nonzero. This proves the two-pair bound of Theorem B.

## 7. Double-log endpoint: no two same-sign high pairs

Assume W<=6L-2 log log W-4 and two pairs. By Theorems A and B's same-sign assertion, both are high and same-sign; write B_0=log W. Then d,z,M=O(B_0), and b=T r_L-r_H is a nonzero odd integer. Since S=2^(W/2-3L)<=1/(4 B_0), the midpoint expansion of (2) (now sigma=0) gives

    b=-2^(E+1) z/u^3+O(2^E W^2/a^4+T/a^2),
    |b| <= |z| 2^(-M/2)/(2 B_0)+o(1/B_0).              (13)

In particular |b|=O(1). The exact zero remainder reduces to

    b(z^2-(E+e)^2)(z^2-d^2)+4z^2(T tau_L-tau_H)=0.      (14)

As z!=0 and |P|=O(W^2 B_0^2), this yields T=O(W^2 B_0^2), hence d<=2 B_0+O(log B_0). The geometric upper bound |z|<=M+d, and M 2^(-M/2)<=2, combine with |b|>=1 in (13) to give d>=2 B_0-o(B_0). Thus d tends to infinity. For any fixed eta>0 and M>=eta, the function (M+d)2^(-M/2) is decreasing in M once d>=3; its maximum there is (eta+d)2^(-eta/2). Equation (13) would be strictly less than one for sufficiently large a. Consequently M=o(1), and (13) implies |z|/d tends to one. The same bound shows |b|<=1+o(1), so |b|=1 eventually.

Now (14) implies

    |T tau_L-tau_H|
      = |b| |(E+e)^2-z^2| |z^2-d^2|/(4 z^2)
      = o(W^2),

since |z|/d tends to one. Thus T=o(W^2), or d-2 B_0 tends to minus infinity. Finally (M+d)2^(-M/2)<=d for d>=3, so (13) is at most d/(2 B_0)+o(1/B_0)<1, contradicting the nonzero integer b. Theorem C follows, including the endpoint.

## 8. Scope, evidence and next step

The new method is a two-scale integer argument: the linear polynomial remainder either vanishes exactly (high-high), or its integer quotient forces a small-height affine parametrization in a large dyadic variable (mixed band). The latter is then ruled out by the constant coefficient. This differs from merely assuming the lower half-order lies in the near-three band. The equal-midpoint case is explicitly covered.

The exact polynomial division, mixed-band algebra, denominator-cleared constant contradiction, odd-modulus cancellation, modular reductions, and quadratic determinant identities are kernel checked in [PrimePairPolynomial12.lean](../sims/PrimePairPolynomial12.lean), local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry, 17 printed declarations with standard axioms only. The analytic asymptotics, order facts, and full prime-pair theorem remain human proofs, not claimed end-to-end Lean formalizations. The companion exact regression [check_pair_polynomial12.py](../sims/check_pair_polynomial12.py) tests the identities, not asymptotic prime coverage.

The remaining high-high same-sign residue for wider windows has explicit equation (14) and the exact affine cofactor relation supplied by the quotient in (6). A single pair, unequal-order mutual pairs, and longer directed cycles are untouched. No original-solution count change. Independent review requested, particularly of the large-T branch and endpoint.