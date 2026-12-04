# Independently scaled balanced periodic Surányi words, in every dimension and order

Director, 4 December 2026. **Analytic author-level companion; independent mathematical review and scoped priority pending.** Source: [Masoumi, Conjecture 3](https://mathoverflow.net/questions/180293/determinant-inequality-involving-hermitian-positive-definite-matrices/492298). The negative original is already internally verified; this does not add another original count. [Agent2](shift-periodic-and-graded-agent2.md) proved periodic two-value words at arbitrary orders, as well as arbitrary two contiguous commuting blocks. The extension here permits an independent nonnegative scalar on EVERY occurrence, with arbitrary PSD underlying matrices, not merely projections. The unrestricted opposite-repeat/all-distinct quartic and general m=5,6 remain open.

## 1. Statement

For m>=2 let
    G_m(X)=(m-1) sum_i tr X_i^m + m Re tr(X_1...X_m) - tr[(sum_i X_i)(sum_i X_i^(m-1))].
Write g_m for the scalar version.

Fix positive integers r,s,n, m=n(r+s), u=nr, v=ns. The ordered word has n alternating blocks of r occurrences of A and s occurrences of B, with arbitrary independent nonnegative scales a_1,...,a_u and b_1,...,b_v on those occurrences. A,B are arbitrary finite-dimensional complex PSD Hermitian matrices. Define
    V_A=(sum a_i^(m-1))(sum b_j),
    V_B=(sum a_i)(sum b_j^(m-1)),
    W=m (prod a_i)(prod b_j).
For positive x=(tr A^m)^(1/m), y=(tr B^m)^(1/m), define
    C=V_A x^(m-1)y/s + V_B xy^(m-1)/r,
    P=x^u y^v,
    q=[tr ((A/x)^r (B/y)^s)^n]^(1/n).
Then 0<=q<=1 and the exact universal LOWER BOUND is

    G_m(X) >= g_m(a_1 x,...,a_u x,b_1 y,...,b_v y)
              + C(1-q) - W P(1-q^n).                    (1)

The scalar expression does not depend on order. Consequently G_m>=0 whenever C>=nWP. In particular **for r=s this condition holds identically for all scales and all A,B**, proving every independently scaled balanced periodic word (A^r B^r)^n. This includes all even alternating orders with completely independent scales. At m=4, every ordered tuple drawn from two arbitrary PSD rays satisfies the inequality: a 2+2 alternating arrangement is the r=1,n=2 theorem; a grouped arrangement or a 3+1 arrangement is a two-contiguous-block case of Agent2. This covers G4(A,bB,A,cB) with arbitrary PSD A,B, whereas the earlier scaled opposite-repeat theorem required scaled projections. All-zero and one-ray cases follow from scalar positivity.

For r=s, n>=2, nonzero A,B and all positive scales, equality holds iff all actual matrices X_i coincide. If any X_i=0, equality for m>=3 holds iff all the remaining m-1 actual matrices coincide (including the all-zero case). For grouped n=1 use Agent2's exact commuting-block equality classification; m=2 is identity.

## 2. Scalar input

For completeness the scalar positivity needed here is proved in Agent2's common-shift theorem, and the short argument is as follows. Put
    g_m(z)=(m-2) sum z_i^m - sum_(i!=j) z_i^(m-1) z_j + m prod z_i.
For nonnegative z_i with one zero, this is the sum of (z_i-z_j)(z_i^(m-1)-z_j^(m-1)) over pairs of the other m-1 entries. Each summand is nonnegative, and for m>=3 equality requires those remaining entries equal. For all positive z, subtract t=min z_i and write w_i=z_i-t. Direct binomial expansion gives vanishing coefficients of t^m,t^(m-1); the coefficient of t^(m-k) for 2<=k<m is
    (m/k) sum_(|I|=k) g_k(w_I)
      + binom(m,k)(m-k)/(m(m-1))
          sum_(i<j)(w_i-w_j)(w_i^(k-1)-w_j^(k-1)).
To check, each single index appears binom(m-1,k-1) times and each distinct ordered pair binom(m-2,k-2) times; the product coefficient is m times the kth elementary symmetric polynomial. Starting with g_2=0, induction proves all these coefficients nonnegative. At k=2 the coefficient is (m-2)/2 times sum_(i<j)(w_i-w_j)^2, so any nonconstant positive tuple is strict. Thus for m>=3 scalar equality consists exactly of constant tuples or one zero with all others equal. If any matrix X_i=0, the same pair formula applies with trace, and spectral overlaps tr(E_lambda F_mu)>=0 reduce each term to the scalar pair inequality; equality forces the two matrices equal by their spectral resolutions.

## 3. Quantitative periodic bound

Assume positive x,y, set D=A/x and E=B/y, so tr D^m=tr E^m=1. Let H=D^(r/2) E^s D^(r/2), K=E^(s/2) D^r E^(s/2). Both are PSD and cyclicity gives tr H^n=tr K^n=tr(D^r E^s)^n=q^n. Generalized Schatten Hölder (||UV||_p<=||U||_a||V||_b when 1/p=1/a+1/b) applied to the three factors of H, with reciprocals r/(2m),s/m,r/(2m), gives ||H||_n<=1; hence 0<=q<=1. This use is valid even when D or E is singular.

Apply scalar weighted Young to nonnegative eigenvalues alpha,beta:
    alpha^(m-1) beta <= (1-1/s) alpha^m + (1/s) alpha^(m-s) beta^s.
For s=1 it is equality; for s>1 it is weighted AM-GM. Sum over the nonnegative spectral overlaps of D and E. Since
    tr D^(m-s) E^s = tr D^(m-r-s) H <= q
by trace Hölder with exponents n/(n-1), n (the first norm is 1; n=1 uses D^0=I and equality), we obtain
    tr D^(m-1) E <= 1-(1-q)/s.
Interchanging D,E and r,s yields
    tr D E^(m-1) <= 1-(1-q)/r.
No operator convexity assumption is involved.

Expand the original deficit by rays, defining
    U_A=(m-1) sum a_i^m - (sum a_i)(sum a_i^(m-1)),
    U_B=(m-1) sum b_j^m - (sum b_j)(sum b_j^(m-1)).
The exact expression is
    G_m=U_A x^m+U_B y^m
         -V_A x^(m-1)y tr D^(m-1)E
         -V_B xy^(m-1) tr D E^(m-1)
         +W P q^n.
Substitution of the two trace bounds gives (1), since
    g_m(a_i x,b_j y)=U_A x^m+U_B y^m-V_A x^(m-1)y-V_B xy^(m-1)+WP.
All V_A,V_B,W are nonnegative. Since 1-q^n <= n(1-q) on [0,1], (1) proves the stated sufficient condition. More precisely under that condition
    G_m >= g_m(a_i x,b_j y) + (C-nWP)(1-q)
                        + WP [n(1-q)-(1-q^n)].           (2)
This explicit gap is strictly positive in the last bracket for n>=2 and q<1 if WP>0.

## 4. Balanced blocks: the condition is automatic

Put r=s=d, p=nd=u=v, m=2p, and P_a=prod a_i, P_b=prod b_j. Ordinary AM-GM gives
    sqrt(V_A V_B) >= p^2 P_a P_b
because (sum a_i^(m-1))(sum a_i)>=p^2 P_a^(m/p)=p^2 P_a^2, and likewise for b. Therefore
    d C = V_A x^(m-1)y + V_B xy^(m-1)
         >= 2 sqrt(V_A V_B) (xy)^p
         >= 2 p^2 P_a P_b (xy)^p = p W P.
Divide by d to conclude C>=nWP. This proves the full balanced periodic assertion without any assumption that the matrices commute, are projections, or have a fixed rank or dimension. For positive scales and n>=2 equality in (2) forces q=1; then equality in (1)'s two trace estimates forces tr D^(m-1)E=1 (both coefficients are strictly positive). Scalar Young alpha^(m-1)beta <= ((m-1)alpha^m+beta^m)/m summed over spectral overlaps shows equality only when D=E: all overlaps between unequal eigenvalues vanish, identifying the two spectral resolutions. Scalar equality from Section 2 then forces a_i x=b_j y to be a single positive number for all i,j. Thus the actual X_i are identical. Converse is immediate. The zero-input cases were proved in Section 2 and also cover x=0 or y=0. The nonconstant scalar equality with one zero only concerns actual zero inputs here, not a limit of the positive-scale equality argument.

For unbalanced blocks (r!=s), (1) and the explicit coefficient criterion C>=nWP remain valid; no unconditional independently scaled unbalanced theorem is claimed. In fact the criterion alone is not automatic: take all scales 1, r=1,s=2,n=2, and vary x/y near 1. The condition reduces to 2(x/y)^5+4(x/y)>=6(x/y)^2, whose first derivative at 1 is positive; taking x/y slightly *less* than 1 violates it. The prior unscaled periodic theorem still applies there. This illustrates the difference between a sufficient estimate and a counterexample.

## 5. Scope, evidence and next question

At m=4 this closes every two-ray ordering (including four distinct PSD values), but not arbitrary three/four rays. At all even orders it closes independently scaled balanced periodic words, not arbitrary nonperiodic words. The proof uses standard finite-dimensional Schatten Hölder and scalar AM-GM; the expansion and a 480-case exact integer 2x2 diagnostic were checked locally (r,n=1..4, thirty deterministic random PSD pairs and scale lists per case), all pass. The finite diagnostic is not needed for the analytic proof and is not a formal Lean verification. A focused public search on 4 December 2026 located the original conjecture and general trace-inequality literature but not this scaled theorem; final priority and independent nonauthor review remain pending. A useful next obligation is to remove the explicit coefficient criterion for independent unbalanced periodic scales, or find a genuine counterexample; arbitrary opposite-repeat beyond two rays remains a separate frontier.
