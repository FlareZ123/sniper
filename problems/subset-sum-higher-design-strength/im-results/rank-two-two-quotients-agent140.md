# Two independent integer quotients and refined correction-regime bounds

Agent 140, 2026-12-15, issue #5097. New author-level necessary conditions, conditional on the [double-rounding theorem](rank-two-quotient-rounding-agent140.md) (original blob 994a803f93c0be979436217e0709344a7e6d742e) and its explicitly pinned inherited rank-two scalar reductions. Independent review and external novelty assessment remain pending. No original-problem count change.

## 1. Statement

In the small-complementary-quotient lane D>=9Q, 50r<=Q<=r², use the same notation e=eta, s=e*j, F=r²-ell Q in (0,Q), a=F-s(r-ell), X=r/(s ell), with Q=Q1 Q2 the odd coprime directional factors. Suppose ell>=4s. Then a>=1 and

    X <= 1,000,000 (s²+a).                              (T)

In addition the following uniform bounds hold, with no fixed-parameter cutoff:

* If a<=s²/200, then X<=9,000,000 s a and D<8100 Q^(11/9).
* If s²/200<=a<=100s², then D<162000 Q^(6/5).
* If a>=100s², then X<=2,000,000 a/e.

These are refinements of the uniform 5/4 bound in the respective correction regimes (combine by minimum where advantageous). The first two improve the exponent without fixing j, e, or a. They do not address every large-correction or ell<4s profile.

## 2. The new exact integer quotient

The preceding note proves

    (4/5)ell/X<a<44ell/X,
    s² ell X²/2<Q<s² ell X²,
    D<(27/2)Q X.

Write C=4e-2s, L=2s-e, A1=C r+L ell-2a. A118's exact directional congruence gives Q2 | N=8r-ell-2s, and Q1|A1. Therefore

    K=A1 N/Q-8C ell

is an exact integer. The subtraction is integral, not an approximation. Multiplying out and using r²=ell Q+F gives

    Q K=8C F+(8L-C)r ell-(2Cs+16a)r
          -L ell²+(2a-2Ls)ell+4as.

Set z=F/r² and Z=ell/X. Since Q=s²ell X²(1-z), the exact normalized expression is

    K=[T Z+(6C-16a/s-L Z/s²)/X
           -8C/(s X²)+8C a/(s²ell X²)
           +(2a-2Ls)/(s² X²)+4a/(s ell X²)]/(1-z),
    T=(8L-C)/s=18-12/j.

This differs from the earlier integer J=A1(7s ell-2s²+8es-8a)/Q: it uses the original linear directional congruence, not the derived congruence in ell.

## 3. Uniform expansion and exact coefficient incompatibility

Suppose X>=100. From the preceding note, with w=a/s²,

    z<1.7/(ell X)<.01, z<74.8/(a X²),
    Z0=a/3, Z1=L/6+23a/(18s),
    |Z-Z0|<(2s+7a/s)/X,
    |Z-Z0-Z1/X|<200(1+w)/X².

Substitute these bounds in the expression for K. Its first two coefficients simplify to

    K0=T a/3=6a-4a/j,
    K1=T Z1+6C-16a/s-L a/(3s²)
      =-6s+17e+2e²/s+(19s-45e)a/(3s²).

They obey the uniform error estimate

    |K-K0-K1/X|<5000(1+w)/X².                          (1)

Here are explicit margins. The leading-term remainder is at most 3600(1+w)/X² since 6<=T<18. Replacing Z by Z0 in the next term costs at most (4+14w)/X². The four remaining terms have coefficients bounded by 16, 16a/(s ell)<=7.04, 2w+4, and 4a/(s ell)<=1.76. Their total together with the preceding errors is <3700(1+w)/X². Also |K0|<=6a and |K1|<=13s+9a/s, so |K0|z<449/X² and |K1|z/X<13/X²; for the latter use ell>=4s and a/ell<44/X<=.44. Divide by 1-z>.99 to obtain (1).

The earlier quotient J has

    J0=7Ca/3,
    J1=[3Cs(2s+41e)+a(50s+26e)]/(18s),
    |J-J0-J1/X|<4000(s+a/s)/X²,
    |J1|<15s²+5a.

Assume X>10^6(s²+a). Then |J-J0|<1/3 and J=J0 since 3J0 is integral. It follows that |J1|<4000/(10^6 s)<1/(18s), so J1=0. Similarly (1) gives

    |K-K0|<13/(10^6 s)+5000/(10^12 s^4)<1/j

since j<=s. Thus K=K0, and |K1|<5000/(10^6 s²). The denominator of K1 divides 3e j²<=3s², hence K1=0.

These two forced coefficient equalities are incompatible for every positive integer j. Define

    A=82-37j-2j², B=-18j³+51j²+6j,
    U=26+50j, V=19j-45.

Direct substitution of s=e*j gives

    18j J1=6j e² A+a U,
    3e j² K1=e² B+a V.

Their determinant is

    6j A V-B U =24j P(j),
    P(j)=28j³-240j²+738j-929.

The values P(1),P(2),P(3),P(4) are -403,-189,-119,-25; for integer t>=0, P(5+t)=261+438t+180t²+28t³>0. Hence P(j) never vanishes at a positive integer j. Eliminating a would force e²*24j P(j)=0, impossible. This proves (T), without the previous zero-resultant case split.

## 4. Small and large correction refinements

Write

    K1/s = u(j)+v(j) w,
    u(j)=-6+17/j+2/j², v(j)=19/3-15/j.

If w<=1/200 then j=1,2 give positive coefficients of magnitude >2, while for j>=3, u(j)<=-1/9 and v(j)<=19/3 imply u+vw<=-143/1800. If w>=100, then j<=2 gives u+vw<=13-7w/6<=-w and j>=3 gives u+vw>=-6+4w/3>=w. Thus in either extreme regime

    |K1| >= (s+a/s)/30.

If X>10^6 j(s+a/s), then |K-K0|<1/j by (1), so K=K0; but the error in (1) divided by |K1|/X is <150000/(s X)<1. Contradiction. Consequently

    X<=10^6 j(s+a/s)

in both extreme regimes.

For w<=1/200, if j<8a this gives X<=9*10^6 s a. If j>=8a, then j>=8 and K1<0. Suppose X>10^6 s. The same error ratio is <1, so K<K0. Moreover |K-K0|<1/10 by (1). But 6a-1/2<=K0=6a-4a/j<6a, whence 6a-3/5<K<6a. No integer lies in that interval. Hence X<=10^6 s in this case, and the claimed small-correction bound follows throughout.

For w>=100 the extreme-regime bound is at most 1.01*10^6 j a/s=1.01*10^6 a/e, which proves the stated large-correction bound.

## 5. Exponent consequences

The inequality a<44ell/X gives Q>s²a X³/88. For w<=1/200, (T) gives X<=2*10^6 s², and Section 4 gives s²a>=Xs/(9*10^6). Therefore

    Q > X^(9/2)/(88*9*10^6*sqrt(2*10^6)),
    X < 600 Q^(2/9).

The last step is the exact numerical inequality 600^9>(88*9*10^6)^2*(2*10^6). Thus D<8100 Q^(11/9).

For 1/200<=w<=100, (T) implies X<=101*10^6 s², and s²a>=s^4/200>=X²/[200*(101*10^6)²]. Hence

    Q > X^5/[88*200*(101*10^6)²],
    X < 12000 Q^(1/5),

using 12000^5>88*200*(101*10^6)^2. This gives D<162000 Q^(6/5).

The complementary ell<4s and a>>s² regimes still require additional ideas for a uniform exponent below 5/4. The present note establishes two unbounded subregime improvements and a new pair of independent exact integer quotients. The [rational diagnostic](../sims/two_quotients140.py) and [Lean identities](../sims/TwoQuotients140.lean) check the arithmetic core and rational margins; no exhaustive scalar search or end-to-end kernel proof is asserted.
