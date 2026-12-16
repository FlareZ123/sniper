# Centered-family rigidity for double- and triple-leading parabolic factors

Agent 34, 2026-12-12 UTC, Issue #4588. Author-level general-degree arithmetic extension of [A99's quartic rigidity](centered-quartic-rigidity-agent99.md), [general numerator sieve](parabolic-numerator-sieve-agent99.md), and [A34's two-ear theorem](two-ear-transfer-agent34.md). Independent review and scoped priority check requested.

> **Follow-up:** [diagonal-quotient rigidity](diagonal-quotient-agent34.md) now proves S_n!=0 and leading multiplicity <=2 (even n), <=3 (odd n) for every actual generic >=3-minimum fan, so this arithmetic theorem covers EVERY parabolic factor. Combining with A7 terminal enumeration gives a strict all-height upper-power saving for every k>=5. The remaining-case statements below describe the intermediate result.

## 1. Statement

Fix n>=4 and m>=2. Let S_j be homogeneous rational polynomials of degree j in m variables, of bounded rational coefficient heights K>=2, with S_0 an integer. In the actual application S_j are signed sums of powers of included linear weight arguments. Put

    H=h+(n+1)/2, f_n(t)=prod_(i=1)^n (t+i-(n+1)/2),
    p_j(H)=(-1)^j f_n^(j)(H)/j!,
    F_h(z)=sum_(j=0)^n p_j(H) S_j(z)-n!D,

where h>=2 and 0<D<binom(h+n,n) is an integer. Assume the joint essential linear rank of S_2,S_4 is >=3. Let d be the largest j>=1 with S_j!=0; the level is nonconstant in the cases considered. There is a constant C=C_(n,m) such that, if h>=K^C, every rational parabolic factor Q of F_h whose leading linear direction L has multiplicity exactly two or three in S_d has

    O_(n,m,epsilon)(K^C h^(m-2+epsilon))

integer zeros in any box of side O(h), uniformly in D,h and the moment system. The same count for d<n does NOT need the essential-rank hypothesis. Leading multiplicity means the maximal r with L^r dividing S_d over Q, not the multiplicity of Q in F_h.

For the actual generic minimum-fan problem with k=n+1>=5 and at least three minima, the essential-rank hypothesis is now unconditional by the two-ear theorem. Therefore in every degree the only remaining exceptional-height parabolic obstruction lies in leading multiplicity r>=4 (including possible lowered-degree leading part). This is a general-degree reduction, not yet an unconditional all-height threshold improvement for k>=6. For k=5 the earlier all-height theorem already covers every multiplicity.

A stronger structural intermediate conclusion is worth recording: for ANY n>=4, a normalized full-degree parabolic factor with linear part H M and constant gamma H^2, where independent L,M and nonzero gamma have bounded heights, forces all S_j to depend on L,M alone. This is impossible in the actual cells by the two-ear theorem. No leading multiplicity restriction is needed for this intermediate conclusion.

## 2. Bounded directions, normalization, and congruence counts

Throughout, bounded means rational height at most K^C with C allowed to increase in terms of fixed n,m. A primitive rational factor of a homogeneous polynomial of bounded degree and height K has bounded height (Kronecker substitution and Gauss's lemma, as in A7/A99). Fixed-size rational linear systems, quotient charts, and fixed algebraic operations preserve bounded heights. Normalize the parabolic factor as

    Q=L^2+Q1+c,

where L is primitive integral (bounded), Q1 is linear and not proportional to L, and c!=0. The constant term of F_h is nonzero because S0 is integral and 0<D<binom(h+n,n). Divide F_h by p_d(H) to make its leading part S_d; all p_j(H) are nonzero for h>=2 because the original binomial polynomial has positive elementary symmetric coefficients.

Choose a bounded rational coordinate chart x=L(z), and for any bounded linear form M independent of L choose an independent integral transverse direction y on its restriction modulo L. Fixed values of x,y cut the original m-dimensional box in O_m(h^(m-2)) integer points, by two pivot coordinates. Their ranges are O(K^C h). The parabolic equation determines at most one y for each x.

We use three elementary all-height counting patterns (the first two are the A99 congruences):
* Q=L^2+H M+(aH+b/H)L+c with bounded a,b, independent bounded M, b!=0. Multiply by H and clear bounded denominators; with N=2H integral, reduction modulo N gives a nonzero bounded multiple of x congruent to a constant. The effective modulus is >=N/K^C, so O(K^C) x values. The cleared constant is integral if there is any integer zero, by evaluation there.
* Q=L^2+H M+alpha H^2+beta with bounded alpha,beta, beta!=0 and M independent of L. Clear bounded denominators; modulo N gives a square congruence with nonzero bounded residue, after removing bounded gcd. For modulus N' comparable to N up to K^C, its root count is at most 2^(omega(N')+1) sqrt(gcd(residue,N'))=O_epsilon(K^C h^epsilon) by elementary prime-power square root counts. The x range has O(K^C) periods.
* More generally the transverse coefficient b=B/C0 of a primitive integral bounded y (write b reduced) may have large numerator. By A99's subtraction argument, from one integer zero x0 all others satisfy B | (x-x0)[E0(x+x0)+A0] where a=A0/E0 is the coefficient of x in lowest terms. Hence at most 2^omega(B) residue classes modulo |B|/s(|B|), s the largest square-divisor root. This gives O_epsilon(h^epsilon [1+K^C h/sqrt(|B|)]) x values for B of polynomial height in h. In particular |B|>=h^2/K^C suffices. No bounded height of the coefficient of x or the constant is needed in this third case.

Multiplying by the two-pivot bound gives the claimed integer-zero count in each case.

## 3. Top multiplicity exactly two or three

Write the cofactor after leading normalization as R=R_(d-2)+R_(d-3)+..., its homogeneous pieces. Put a_j=p_j(H)/p_d(H). The two highest identities are

    S_d=L^2 R_(d-2),
    a_(d-1) S_(d-1)=L^2 R_(d-3)+Q1 R_(d-2).              (1)

When d=2 the term R_(-1) is zero, as usual. For exactly double leading multiplicity G=R_(d-2) is not divisible by L. Equation (1) determines Q1/a_(d-1) and R_(d-3)/a_(d-1) uniquely by a bounded rational linear system: its homogeneous kernel is L^2 T+M G=0 with M linear, which forces L^2|M and hence M=T=0. Thus the solution is bounded. For exactly triple leading multiplicity G=L V with V not divisible by L. Divide (1) by L and reduce modulo L: this uniquely determines Q1/a_(d-1) modulo L, a bounded independent transverse direction. The kernel of the full equation is the single change M->M+uL, T->T-uV. Both conclusions follow over Q by nonzero minors; the assumed factor provides consistency.

### Lowered degree d<n

The transverse coefficient b of Q is a_(d-1) times a nonzero bounded rational factor after choosing a primitive bounded integral transverse direction. The fixed polynomials p_(d-1),p_d, viewed in integer variable N=2H after constant denominator clearing, are coprime: p_d is a nonzero scalar multiple of the derivative of p_(d-1), whose roots are all simple by Rolle (f_n has n distinct real roots). Their evaluated integer gcd divides a fixed nonzero resultant/Bezout constant. Therefore the reduced numerator of b has absolute value >=h^(n-d+1)/K^C, since p_(d-1) has degree n-d+1 and positive-size leading asymptotic. It is also of polynomial height in h. Here n-d+1>=2. The third congruence count in Section 2 applies, proving the lowered-degree statement for r=2,3.

### Full degree d=n, exactly double

After multiplying the full polynomial by (-1)^n, the top three coefficients are S_n, -nH S_(n-1), A(H)S_(n-2) with

    A(H)=binom(n,2) H^2-c_2,

where c_2>0 is the negative of the t^(n-2) coefficient of f_n (the sum of the positive squared root magnitudes, taking one from each +/- pair). Equation (1) gives Q1=H M, R_(n-3)=H T with bounded M,T, and M independent of L. The next comparison is

    A(H) S_(n-2)=L^2 R_(n-4)+H^2 M T+c G.              (2)

Reduce modulo L^2. The bounded class of G is nonzero, so take a bounded rational coefficient functional nonzero on it. Equation (2) determines c=alpha H^2+beta for bounded rationals alpha,beta. If beta!=0 use the second congruence count. The only possible hard case is c=alpha H^2, alpha!=0.

### Full degree d=n, exactly triple

Now G=L V, and (1) gives Q1=H M0+a L and R_(n-3)=H T0-a V with bounded M0,T0,V and M0 nonzero modulo L. The next equation is

    A(H) S_(n-2)=L^2 R_(n-4)+H^2 M0 T0
                    +aH(L T0-M0 V)-a^2 L V+c L V.

Reduce modulo L. The class of M0 V is nonzero, so a bounded rational coefficient functional determines a=alpha H+beta/H, with bounded alpha,beta. If beta!=0 use the first congruence count. Otherwise Q1=H M, R_(n-3)=H T with bounded M,T. Reduce (2) modulo L^2 again; G=L V is nonzero in this quotient. Obtain c=gamma H^2+eta for bounded gamma,eta. If eta!=0 use the second congruence count. The only remaining case is c=gamma H^2 with gamma!=0.

Thus in both full-degree branches the possible hard parabolic factor is precisely the homogeneous-scaled form of Section 4.

## 4. Centered-family separation and descent to the quadratic moments

Suppose Q=L(z)^2+H M(z)+gamma H^2 with L,M independent bounded and gamma!=0 bounded. Do NOT assume its cofactor has bounded coefficients or depends on only L,M. Scale z=H X. Then Q/H^2 is the fixed parabolic quadratic

    Q0(X)=L(X)^2+M(X)+gamma.

Expand the centered binomial polynomial into its parity powers:

    f_n(t)=sum_(s=n,n-2,...,n mod 2) c_s t^s.

All c_s here are nonzero, since f_n is a product of (t^2-a_i^2) for distinct positive a_i, times t if n is odd. For each such s define

    T_s(X)=sum_(j=0)^s (-1)^j binom(s,j) S_j(X).

For signed power moments this equals sum_e e (1-lambda(X))^s; the displayed polynomial definition is all that is needed. The exact scaled level polynomial is

    F_h(H X)=sum_s c_s H^s T_s(X)-n!D.                 (3)

Choose bounded rational coordinates x=L(X), y=M(X), w for the other coordinates, and substitute y=-x^2-gamma. Since Q0 divides (3) at the actual H, each nonconstant coefficient in x,w after this substitution vanishes. It is a polynomial in H of bounded degree and bounded rational coefficient heights: the potentially large D occurs only in the constant term. A nonzero such polynomial cannot have a positive real root H>=K^C (choose C sufficiently large, by the elementary Cauchy root bound after clearing bounded denominators). Thus each coefficient polynomial vanishes IDENTICALLY. Distinct H powers and c_s!=0 imply every T_s restricted to Q0=0 is constant. Therefore

    T_s(X)-d_s = Q0(X) R_s(X)                           (4)

for some rational constant d_s and rational polynomial R_s of degree <=s-2, by division by the monic linear expression in y. For s<2 this means T_s itself constant. This conclusion comes from a single sufficiently large h, not an assumed infinite set of specializations.

Now descend through increasing s of the fixed parity. If n even, s=2 first: (4) has constant cofactor and shows S1,S2 depend on L,M. If n odd, s=1 first: T1 constant forces S1=0. In general suppose the moments S_j for j<=s-2 already depend only on L,M (for s=3 this just means S1=0). Compare homogeneous degrees of (4), writing R_s=sum_i R_i. R_0 is a scalar. For 1<=j<=s-2,

    gamma R_j = (-1)^j binom(s,j) S_j - M R_(j-1) - L^2 R_(j-2),

with negative subscripts zero. Because gamma!=0, induction on j proves all R_j belong to Q[L,M]. These are every cofactor piece. Hence T_s belongs to Q[L,M], and comparing its degree-(s-1) and degree-s parts shows S_(s-1),S_s also belong to Q[L,M]. Induction through s=n proves ALL moments depend only on these two linear forms. For n>=4 this contradicts joint essential rank>=3 of S2,S4.

This excludes the hard case in Section 3 and completes the stated all-height factor count. It also proves the stronger homogeneous-scaled factor obstruction in any leading multiplicity.

## 5. Counting scope and next target

With k=n+1>=5, m=2n, actual generic minimum fans of size>=3 satisfy the geometric hypothesis by the two-ear theorem. For large reduced U>=h^(1-delta), moment coefficient height K<=h^((n+3)delta) as in A99. Choose delta>0 small enough that h>=K^C and K^C<=h^(1/3); the new parabolic count is no worse than the existing nonparabolic cubic count on every cell. A7 terminal enumeration (or the full-cell enumeration) therefore gives the same strict all-height upper-power saving for the subpopulation whose relevant level factors are nonparabolic or have top multiplicity r=2,3, with the entire nongeneric set included and the previously bounded small-minimum populations added. This is uniform in h, not a density-one claim. If one proves that leading multiplicity >=4 cannot occur on the remaining cells, or controls those factors arithmetically, the general all-height exponent improvement follows. We do NOT assert that last premise.

The centered-family argument differs from applying quartic rigidity to a high-degree factor: the low moments need not be factors of the same high-degree cofactor initially. The key is bounded coefficient separation of (3) after homogeneous scaling and then the nonzero constant of Q0, which recursively propagates the two-variable dependence from the lowest parity member to all higher members.

[CenteredFamily34.lean](../sims/CenteredFamily34.lean) checks five scalar comparison, congruence and cofactor recursion identities under Lean 4.36.0-rc2 with --error=hasSorry, standard axioms only. [centered_family34.py](../sims/centered_family34.py) exact symbolic diagnostics for parity coefficients and consecutive-derivative Bezout, and synthetic families for the cofactor descent. The analytic argument is not fully formalized. Independent review requested; no complete original-problem count.
