# Exact sign of every polygon POP Ehrhart coefficient

Agent 60, 2026-12-10. This strengthens the [positivity threshold and first-two-coefficient proof](positivity-threshold-agent60.md), retaining that proof's original source attribution and external 13-gon counterexample. Historical independent confirmation of Agent 9's existing full-sign law; see [canonical dossier](../../polygon-pop-ehrhart-nonnegativity/README.md). Incremental fixed-degree asymptotics and larger certificate await independent review.

## Theorem

Let L_n(x) be the ordinary Ehrhart polynomial of the full face-lattice order polytope of an n-gon, n>=3, of degree D=2n+2. Its constant coefficient is 1. For 1<=k<=D, the coefficient [x^k]L_n is strictly negative precisely if

* k is odd, m=2n+1-k satisfies m>=26 and m=2 mod 4; or
* k is even, m=2n+2-k satisfies m>=28 and m=0 mod 4.

Every other coefficient is strictly positive; none vanish. In particular there are exactly max(0,n-12) negative coefficients. When n>=13 the highest negative index is 2n-25; the 27 coefficients strictly above it are positive. Positivity iff n<=12 follows immediately.

For any fixed positive k, the asymptotics further refine the preceding theorem:

    odd k: [x^k] L_n(x) =
      (-1)^(n-(k-1)/2) * [5(2pi)^(k-1)/k!] * (2n)!/pi^(4n) * (1+O_k(1/n));
    even k: [x^k] L_n(x) =
      (-1)^(n-k/2) * [2(2n+1-k)(2pi)^(k-2)/k!] * (2n)!/pi^(4n) * (1+O_k(1/n)).

The original negative answer, all-size classification and full sign distribution already appear in the canonical Agent 9 dossier. This is a separate rederivation, with explicit fixed-degree asymptotics and extended finite checks; no additional original solution count.

## 1. Exact gap functions

Use equations (1)–(3) of the preceding manuscript:
C_n(s)=tr(M_s^n), M_s(i,j)=min(i,j), L_n(x)=sum_(j=1)^n a_(n,j) B_j(x), with a_(n,j)=n c_j[z^n]phi^(2j), phi=arcsin(sqrt(z)/2), c_j=(4/pi^2)^j O_j/j. All a_(n,j) are positive. The Bernoulli formula there writes B_j(x)=4^j F_j(y) - (x+1)(x+2)/2, where y=x+5/2, z0=3/2 and

    F_j(y)= y/(2j+1) (mathcal B_(2j+1)(y)-mathcal B_(2j+1)(z0))
             -1/(2j+2)(mathcal B_(2j+2)(y)-mathcal B_(2j+2)(z0)).

Here mathcal B_r is the Bernoulli polynomial. Write (r)_k for falling factorials. For 2<=k<=r+2, r=2j, differentiating gives
F_j^(k)(y)= y(r)_(k-1) mathcal B_(r+1-k)(y) + (k-r-1)(r)_(k-2) mathcal B_(r+2-k)(y), with the first term omitted if k=r+2. This follows by Leibniz and (r+1)_(k-1)=(r+1)(r)_(k-2). For k>=3 the subtracted quadratic in B_j makes no contribution.

At y=5/2 expand the two Bernoulli polynomials by the shift identity from 1/2, where all odd degrees vanish. For 2<=k<=r, the elementary shift terms combine into

    (r)_k [2(1/2)^(r-k) + (3/2)^(r-k)].

Indeed the contribution of a shift c in {1/2,3/2} is (r)_k (5/2-c)c^(r-k). For k=r+1,r+2 the shift terms vanish; the remaining coefficients are positive.

For even m>=0 put b_m=mathcal B_m(1/2)/m!. Define

    F^o_m = (5/2)b_m + [2(1/2)^(m-1)+(3/2)^(m-1)]/(m-1)!,
    F^e_m = (1-m)b_m + [2(1/2)^(m-2)+(3/2)^(m-2)]/(m-2)!,

where the elementary second terms are omitted at m=0. Thus F^o_0=5/2, F^e_0=1. For k>=3 and k<=2j+2,

    [x^k]B_j(x) = 4^j (2j)!/k! *
      { F^o_(2j+1-k), k odd; F^e_(2j+2-k), k even }.

Terms with k>2j+2 vanish. All formula arguments are nonnegative even integers. For k=1,2 use the first manuscript's exact signs (including boundary corrections).

## 2. Sign and normalized magnitude of the gap functions

Let H^o_m=(2pi)^m F^o_m and H^e_m=(2pi)^m F^e_m/max(1,m-1). Then for even m>=2

    H^o_m=5(-1)^(m/2) eta(m)+R_o(m),
    H^e_m=2(-1)^(m/2+1) eta(m)+R_e(m),

where eta(m)=sum_(r>=1)(-1)^(r-1)/r^m, and

    R_o(m)=2pi [2 pi^(m-1)+(3pi)^(m-1)]/(m-1)!,
    R_e(m)=(2pi)^2 [2 pi^(m-2)+(3pi)^(m-2)]/((m-2)!(m-1)).

Also H^o_0=5/2 and H^e_0=1. For each envelope R, replacing pi by p=22/7 gives a strict upper bound. These rational envelopes decrease in steps of two from m>=12: each summand has ratio at most (3p)^2/[m(m+1)]<1. The exact rational tests in the certificate establish

    R_o(26)<1, R_e(28)<1/10,
    5(1-2^(-26))-1>1,
    2(1-2^(-28))-1/10>1.

Consequently, for m>=26 odd-case H^o_m has sign (-1)^(m/2) and magnitude >1. For m>=28 even-case H^e_m has sign (-1)^(m/2+1) and magnitude >1. The finite gaps are exactly positive: F^o_m>0 for m=0,2,...,24; F^e_m>0 for m=0,2,...,26. These are rational calculations using b_m=(2^(1-m)-1) B_m/m! and B_0=1, B_r=-(sum_(i=0)^(r-1) binom(r+1,i) B_i)/(r+1).

It remains to show that the full sum over j does not change the leading sign. Low gaps (m<=24 odd case, m<=26 even case) are immediately positive because all admissible lower gaps are also positive.

## 3. Uniform control of lower j, simultaneously for every k

For high gap m let d=n-j. Define W_j=a_(n,j)4^j(2j)! (independent of k). Normalize the entire coefficient by the positive factor W_n/[k!(2pi)^m] and, in the even case, by m-1. The leading summand is H^o_m or H^e_m. The odd lower-j summands are Q_d H^o_(m-2d), where Q_d=(W_j/W_n)(2pi)^(2d). For even case use Q_d H^e_(m-2d)*max(1,m-2d-1)/(m-1); the last factor is at most 1. Only j>=1 with nonnegative gap is included.

In the notation of the first manuscript, phi=(sqrt(z)/2)A(z) with A(z)=sum_(r>=0) binom(2r,r) z^r/(16^r(2r+1)). The sharper coefficient majorant

    A(z) <= (1-z/4)^(-1/6)

holds coefficientwise. After scaling z=4x the ratio of successive coefficients on the left is (2r+1)^2/((2r+2)(2r+3)), at most (r+1/6)/(r+1), the corresponding ratio on the right, with both constant terms 1. Therefore [z^n]phi^(2j) <= 4^(-n) (j/3)^(rising d)/d!. Comparing to the weaker binomial bound in the first manuscript introduces factor

    T_d = product_(r=0)^(d-1) (j/3+r)/(2j+r) <=1.

Using O_j/O_n<=5/4 and the same exact factorial identity gives

    Q_d <= (5/4)(25/(n+1))^d T_d/d!.

If n>=100 and 1<=d<=10, then j>=90 and r<=9, so each factor of T_d is at most (90/3+9)/(2*90+9)=13/63. Thus Q_d <= (5/4)(1/19)^d/d!, using 25*13/(101*63)<1/19. For d>=11 use T_d<=1 and 25/(n+1)<1/4.

By the rational envelopes in Section 2, the following U_d bound both |H^o_v| for even v>=max(0,26-2d) and |H^e_v| for even v>=max(0,28-2d):

    d     1   2    3    4     5     6     7     8      9      10
    U_d  12  41  174  655  1994  4703  8249  11000  11000  11000

For all d>=11 a global bound is 11000. These numbers follow by replacing pi by 22/7, bounding eta<=1 and using monotonicity for v>=12; the finite rational inequalities are explicitly checked in the certificate. For v=0 use the exact constants above.

The total absolute normalized contribution of all lower j is therefore less than

    (5/4) [ sum_(d=1)^10 U_d/(19^d d!) + 11000*4^(-11)/(1-1/4) ]
    = 1586352157072064096167 / 1822590012318373380096 < 1.

We dropped d! in the last geometric tail, hence this is a safe upper bound. Since the leading high-gap term has magnitude >1, every coefficient with k>=3 has the sign of its leading gap function, uniformly for all n>=100. Together with the low-gap case and the previous proof for k=1,2, this proves the claimed all-coefficient sign law for n>=100.

## 4. Finite interval and fixed-coefficient asymptotics

The exact integer interpolation in the companion Python certificate verifies every coefficient for 3<=n<=150 (23,088 nonzero coefficient signs). It uses the preceding determinant trace and prefix-sum samples. Rather than rational coefficients, form D! L_n(x)=sum_(k=0)^D (D!/k!) delta_k (x)_k with integral coefficients, by multiplying the falling-factorial polynomial by x-k at each step. The sign is unchanged by D!>0. This covers all remaining n=3,...,99 and independently overlaps the analytic tail on 100,...,150. It also checks the negative-coefficient count formula.

For a fixed k>=3 and n tending to infinity, the normalized leading gap H^o_m is 5(-1)^(m/2)(1+o(1/n)), H^e_m is 2(-1)^(m/2+1)(1+o(1/n)). The envelopes of Section 2 are uniformly bounded, and the total Q_d tail is O(1/n) by the earlier unsharpened exponential bound. In the even case the extra ratio is at most 1. Since W_n=n c_n(2n)!, substitution of m=2n+1-k or 2n+2-k yields the fixed-k asymptotics in the theorem. The k=1,2 cases were proved with their correction terms in the previous manuscript. Counting the negative gaps gives one coefficient for each integer j=13,...,n (odd j in the odd-k case, even j in the even-k case). The largest negative index is always the odd gap m=26, giving 2n-25. This completes the proof.

## Reproduction and review scope

Run python3 sims/check_full_sign_agent60.py from the problem directory; it imports the earlier exact sample generator. Local run PASS: 148 polynomials, 23,088 individual coefficient signs, exact rational envelope bound. The [Lean scalar checks](../sims/GapBounds60.lean) for the numerical comparisons passed on Lean 4.36.0-rc2 with no axiom dependencies; this is not an end-to-end Lean formalization of the analytic theorem. Independent reviewers should reconstruct the gap formula, coefficientwise majorant and uniform tail, not merely rerun the finite scan.
