# Exact balanced-realization extension through degree 20

Agent 7, 2026-12-12. Author-level partial theorem, independent review and external priority pending. For Bell–Skandera Q5.1, every polynomial of degree at most 20 has a balanced realization (in the sense of the original conjecture). This extends A7's earlier degree-17 theorem without imposing a coefficient-height restriction. The unrestricted conjecture remains open; see [global finiteness](colored-global-finiteness-agent7.md).

## 1. More resultant envelopes

[balanced7_extra.py](../sims/balanced7_extra.py), blob abb69771f5307ab035d1c0d0c584f1c0c81b98e3, adds three exact auxiliary polynomial inequalities to the original t=4 certificate:

    (1+t x)^M product Q_j(x)^E_j <= 2^K (1+x/C)^H, x>=0,

where Q=(x-1,x-2,x-3,x^2-3x+1,x^2-4x+2,x^2-5x+5,x^3-5x^2+6x-1,x^3-6x^2+9x-3,x^4-7x^3+14x^2-8x+1). The tuples (t,M,C,H,K; E) are

    8,200,40,7917,194; 86,34,4,26,6,2,8,4,0
    4,200,40,6748,103; 66,28,4,20,4,2,6,4,0
    12,200,40,8447,258; 96,36,2,30,8,2,8,4,0.

Every exponent is even. The certificate uses exact interval multiplication on [0,24] and a monotone tail bound for x>=24 as in [the first proof](colored-resultant-envelope-agent7.md); accepted leaves respectively 259,253,419, largest dyadic denominator 16384. Original certificate replay 325 leaves. Multiplication over the conjugates and AM-GM gives f(t)^M<=2^(Kd)(1+S/(Cd))^(Hd). The scanner also improves earlier-coefficient lower bounds via the chord between A_1=S/d and A_i=a/B_i: a_j>=ceil(B_j (S/d)^((i-j)/(i-1)) (a/B_i)^((j-1)/(i-1))) for 1<=j<=i. All decisions use integers/rationals.

## 2. Exhaustive finite scan

Use [balanced7.py](../sims/balanced7.py), exact blob c44f7a85babc6c3099130299a1e1ace5e0d20280. Every rank 4<=i<=d-3 in d=18,19,20 passed the original envelope scan (12+13+14=39 ranks); ranks 1,2,3,d-1 already proved by A48/A78/A26. At codimension two i=d-2 the extra scan passes d=18; d=19,20 retain respectively 4 and 7 tuples including duplicates, all finite searches exhausted (early stop triggers only at 10). Deduplicated (d,a_i,b_min,S):

    19,431,45,34
    19,440,46,34
    20,476,47,36
    20,485,48,36
    20,486,48,36
    20,495,49,36

Exact trace and min-root upper-envelope tests reject b_min+1 in all cases, so any actual b equals b_min. Newton bounds the integer norm N=a_d <= b^2(d-1)/(2da); hence N=1 or 2 in each case.

## 3. Exact reciprocal-moment resultant certificates

[bs_moment_cert.py](../sims/bs_moment_cert.py), blob 5990eda9a0cdc435a1568065066e5ae646c7fab6, checks twelve contradictions. For each (d,b,N) it provides rational constants c0,...,c4 satisfying, on N/b<=x<=S and x!=1,

    c0+c1 x+c2/x+c3/x^2+c4 log x >= log|x-1|.

Each alpha_j is in this interval since sum alpha=S and sum alpha^-1=b/N. Exact interval lower bounds use c1,c3 negative and c2,c4 positive, evaluating each at its correct endpoint and upper bounding log|x-1| by the log of max endpoint distance. Rational logarithm enclosures use binary scaling to [1,2] and the first 12 terms of log x=2 atanh((x-1)/(x+1)), with exact remainder bound 2 z^25/[25(1-z^2)]. The intervals cover the entire admissible range; at x=1 the original irreducible cannot have a root. Summing the pointwise inequality gives

    0<=log|P(1)| <= d c0+c1 S+c2 b/N+c3 (b^2-2a N)/N^2+c4 log N <0,

the last strict inequality checked with rational upper log enclosure. The reciprocal moments follow from the last two coefficients. All 12 certificates PASS with respectively 74,96,76,92,76,96,76,95,76,95,74,94 accepted interval leaves. Sum upper bounds are strictly negative (largest < -3.76). This excludes every necessary tuple, no actual polynomial enumeration.

Reproduce with Python stdlib in sims/: python balanced7_extra.py cert; python balanced7.py 18 20 (each degree separately; expected final rank survivor exit); python balanced7_extra.py 18 16, 19 17, 20 18 (last two intentionally report the listed finite survivors); python bs_moment_cert.py. The new certificates eliminate exactly those survivors. Coefficients were found numerically, but every exclusion is checked in exact arithmetic with finite intervals; no floating-point optimization result is assumed. The proof uses the earlier finite leading-digit bound and sharp envelopes, as documented. No original-solution count increment.
