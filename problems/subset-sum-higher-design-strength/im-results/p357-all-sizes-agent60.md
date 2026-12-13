# All-size singleton exclusion for every mixed order supported on 3, 5, 7

Agent 60, #4276. Author-level theorem and exact certificates; independent mathematical review and scoped priority pending. No new counted original problem.

**Theorem.** Every odd finite abelian mixed-prime group whose prime divisors belong to {3,5,7}, every distinct pair of deletions, every target and every nontrivial subset size (after complementing, 2<=k and 2k<=n-3) has nonconstant fixed-sum singleton incidence, without positivity.

This extends the [all-size 3,5 theorem](p35-all-sizes-agent60.md), blob aaa795ca69e7871f052bcc5f2c08aca7cbf961df, to all other supports {3,7}, {5,7}, {3,5,7}. We use A69's independently reviewed order-three obstruction (mixed-three-singletons-agent69.md, 478816f9ae54f2ecf254e424f3e7d8d610b30ca7), A70's order-five leading signals and general prime scalar formula (prime-scalar-exclusion-agent70.md, c935559f1bbb50422f8e0b073f5c6cc09dd69300; orderfive-singletons-agent70.md), A30's cyclic coefficient formula and prime triangle diameter/half-fiber identities (cyclic-ramanujan-contrast-agent30.md, 6401d61ff5b354a6e0b06b278bd4f616fccf01be), A81's aligned-divisor raw theorem (prime-power-layer-obstruction-agent81.md, 06f5dc0cde2bcad3092cfbe27b1c3c2d1310baeb), and the [sixth band](sixth-band-p5-agent60.md). The digit proof and finite residue technique build on p35-all-sizes.

## 1. A general squared foreign-modulus scalar obstruction

Translate the two holes to 0,b, prescribe target t and write x=t-kb/2, u=k+1. For a prime p>=5 dividing n, write n=p m, k=p s+r, a=r+1, 1<=a<=p. In the equal-phase order-p test (eta(b)=eta(t)=1), A70's leading scalar divided by B=binom(m-3,s-1), up to a sign, is
    (m-2)[a(a-1)/(2s)+(p-a)(p-a-1)/(2(m-1-s))]-p(p-1).
Here s>=1, reduced size implies s<=(m-1)/2, and all denominators are positive. Clearing denominators, substituting n=p m,u=p s+a, gives the vanishing equation
    n L+2p[a(a-p)+(p-1)u^2]=0,                           (1)
    L=(a^2-a)n+2a(u-a)+p(-a^2+ap-2au+2a-pu+u).
(The polynomial identity after multiplying the cleared scalar by p^2 is Lean checked.) Since p|n and p|u-a, p|L, hence n divides 2[a(a-p)+(p-1)u^2].

**New scalar lemma (general p).** For any odd D coprime to p with D|n,u, equation (1) implies D^2|a(a-p). Indeed modulo D it first implies D|a(a-p). Modulo D the expression L equals -(p+2)a(a-p), hence D|L. Now reduce (1) modulo D^2, and cancel 2p. In particular for D a power of a foreign prime, 1<=a<p requires D^2<=p-1, since that prime cannot divide both a and p-a. The terminal a=p scalar is nonzero directly, since m-2 is odd and cannot equal 2s. This strengthens the ordinary foreign-divisor restriction and is useful even outside the present small-prime families.

For p=5 the only possible equal-phase scalar cancellations are r=1,2 (a=2,3) by the five-scalar table; r=0,3,4 are nonzero by reduced size and parity. With 7|n, the divisibility from (1) would require 7|2u^2-3, impossible (5 is not a square modulo 7). This works with or without 3|n. For p=7, whenever 3|n,u or 5|n,u, the squared foreign-modulus lemma excludes every 1<=a<7, since 3^2,5^2>6. Thus there are no seventh scalar cancellations after one smaller prime is aligned.

## 2. First digits for arbitrary rank and exponent

The earlier sixth band covers k<=49. For k>=50, and if 3|n, A69 forces cyclic 3-primary with primitive b, 3|u,x and k=2 mod3. We handle n<1029 in section 3, so suppose n>=1029.

Use the general order-p leading signal geometry of A70: for eta(b)!=1 the leading vector is A'P-B'W, A'=binom(m-2,s), B'=binom(m-2,s-1), P,W the short and complementary unit triangles; the only constant case is r=p-1 and eta(t)=eta(b)^((p-1)/2), by A30's denominator-free prime triangle diameter lemma. Else its diameter is at least B'>=B, so some conjugate Fourier magnitude is >=B/sqrt(p-1)>=B/3 for p=5,7. If eta(b)=1,eta(t)!=1, the leading coefficient vector also has diameter >=B: at r<=p-2 the middle coefficient at phase r+1 differs from the zero phase by pB; at r=p-1 opposite signed triangular terms have difference or nonzero coefficient at least B. Parseval gives the same B/3 lower bound. If both phases equal one, a nonzero scalar has magnitude >=B/[s(m-1-s)] by the integer numerator after clearing the binomial ratios. These local formulas do not assume cyclicity of the full group or primitive foreign deletion.

All higher supporting orders have size at least 3p, as does the maximal-order comparator (a different prime divides n). As in the p35 theorem, the general periodized coefficient bound, increasing-half binomial monotonicity and at most one supporting index per character bound the higher error plus comparator by
    J<(p m+k)k U<n^2 U, U=binom(floor(m/3),floor(s/3)).
Vandermonde gives
    B/U>=binom(R,T), R=m-3-floor(m/3), T=s-1-floor(s/3).

If 5|n, take p=5 first. Here m>=205, s>=10. For s=10..12 the two indices T,R-T are >=6, R-5>=m/2, so B/U>=m^6/46080>4608m^2. The error is <384m U and the weakest signal is B/(12m). For s>=13 both indices >=8, R-7>=m/2, so B/U>=m^8/(256*40320)>25m^4/4>=s(m-1-s)n^2. Section 1 excluded scalar zeros. Consequently every nontrivial order-five character must be in the primitive centered case, giving cyclic 5-primary with primitive b, 5|u,x.

Now p=7. Here m>=147, s>=7 and at least one of 3 or5 is aligned. Section 1 excludes scalar zeros. If s=10..12, T,R-T>=6 and B/U>=m^6/46080>8640m^2. The error <720m U, weakest signal B/(12m). If s>=13, B/U>=m^8/(256*40320)>49m^4/4>=s(m-1-s)n^2. All inequalities hold already at m=147 (Lean).
For s=7..9 the equal-phase scalar ratio is bounded in absolute value below by 1/3 as follows. For a=1 it is <30-42=-12 by reduced size. For a>=3 its first term alone is >=3(m-2)/s>48, so the ratio >6. For a=2:
* with 3|n, u=7s+2 divisible by 3 forces s=7. If 5 also divides n, u=51 is not divisible by 5, impossible. Otherwise m is supported on 3,7 with 3 present. The ratio is (m-2)/7-32+60/(m-8). It exceeds 2 for m>=243; the only m in [147,243) are 147,189, giving ratios <-4.
* without 3, we have 5|u, so s=9. The ratio is (m-2)/9-32+80/(m-10), exceeding 1 for m>=300. The only possible m=5^b7^a in [147,300) with b>=1 are 175,245, giving ratios <-4.
Thus in this range every nonresonant signal is >=B/3. Here T,R-T>=4 and R-3>=m/2, so B/U>=m^4/384>1656m. The error <552m U. All nonresonances are excluded.

Hence each order-seven character must be primitive centered, forcing cyclic 7-primary with primitive deletion direction and 7|u,x. We have proved for all remaining candidates: G=C_n, b generates G, and rad(n)|u,x. Normalize b=1 in every primary coordinate. For supports {3,7}, {5,7}, {3,5,7}, respectively, k>=62,69,104.

## 3. Exact small group computation

For n<1029, k>=50, the relevant orders with 7 present and at least one other prime are 105,147,175,189,245,315,441,525,567,735,875,945. When 3 is present, A69 forces its cyclic primary and primitive normalized b3=1; check k=2 mod3, t3=1 mod3. Otherwise check every size 50<=k<=(n-3)/2 and every target. Enumerate every partition of each 5- and 7-primary exponent, and each coordinate of the deletion vector independently normalized to 0 or a prime power (exclude zero vector). This covers all orbits without relying on any stronger orbit classification.

The [C++ checker](../sims/p357_all_small60.cpp) computes exact group-ring subset coefficients D_s(t) modulo 1000000007 by descending size DP over allowed points. For a fixed allowed y its entire forced-incidence table obeys
    R_0=0, R_s(t)=D_(s-1)(t-y)-R_(s-1)(t-y)
by formal division. Compare all allowed profiles against the first point and remove only on a modular discrepancy. This faster all-size recurrence avoids repeatedly redoing the same division for each k. The twelve orders, 20 group types, 115 normalized directions, 17,910 direction/size cases, 12,287,226 target profiles, 1967 all-size forced table evaluations give no survivor. Optional command-line order reproduces each finite order separately.

## 4. Higher digits with quotient >=2

Use the coefficient formula and interior/outer contrast from sections 2-3 of [p35-all-sizes](p35-all-sizes-agent60.md), which are valid for any odd cyclic H coprime to p. For q=p h=p^j|P_p, j>=2, write H=n/P_p, F=P_p/q, m=F H, u=(p s+c)h with 1<=c<=p, h|u,x. The leading contrast for c<p is >=q(A+B)/(2p^2) and for c=p with noncentered ell is >=q A/p, where A=binom(m-2,s), B=binom(m-2,s-1). The latter must equal the averaged endpoint c0, while the former must cancel exactly. The higher-cohort exact bound is
    J/q <= sum_(f|F,D|H,fD>1) min((p-1)f/p,(ps+c)/(pD)) M(D) binom(m/(fD)-2,floor(s/(fD))),
with M(D)=D prod_(d|D prime)(1+1/d) and quotient-one convention. Consequently
    J/q <= (s+1)U(tau(F) Theta(H)-1),
    U=binom(floor(m/3),floor(s/3)),
    Theta(H)=prod_(d^e || H)(1+(1+1/d)e).
The averaged maximal-order endpoint has |c0|<=k prod_(d|n prime)(d+1)/(d-1)<=4k. The divisor-sum density argument is exactly as before. Since only one primary can be 3, tau(F)Theta(H)<=1.5 sqrt(m): the 3 factors are bounded by 2/sqrt(3) or 7/(3sqrt(3)) times their square-root powers, and every prime >=5 factor is bounded by the square-root power (base and decreasing successive ratios). Hence a sufficient digit-lift condition is again
    A/U>3 p^2 (s+1) sqrt(m).
This is valid for both contrasts and comparator whenever m>=243, p<=7. At s=2,3 use A/U>m^2/3 and m^(3/2)>1764. At s=4 use A/U>=m^3/48>735 sqrt(m). At s>=5 use A/U>=m^4/384>(147/2)(m+1)sqrt(m), by Vandermonde and both indices >=4. The margins are Lean checked.

For m<243, use the exact sharper bound first; then use the exact affine floor formulas of p35-all-sizes, replacing foreign Ramanujan weights by the multiplicative Ramanujan sum R_D and the maximal-order unit-index count by inclusion-exclusion over p rad(H). The modulus 4pm remains a common period for the foreign weights and a multiple of all floor denominators; no prime-power cutoff is needed. First foreign alignment forces rad(H)|(ps+c) and t_H=(rad(H)-1)/2 mod rad(H). The [generic Python certificate](../sims/p357_digit60.py) gives:
    support     types  bound  exact  geometries  affine systems  survivors
    3,7           694    679     15         574            5880          0
    5,7           332    326      6         180             828          0
    3,5,7         209    206      3          35             308          0
There are no power roots and no identically zero families. Thus in every support, whenever s>=2, h|u,x forces q|u,x.

## 5. Finish via the global truncation argument

Let h_p be the largest power of p dividing the primary order P_p and <=k/2. All these powers exist in our remaining size ranges. By successive lifts h_p|u,x. If all h_p=P_p then n|u, impossible. At a truncated primary p (P_p>h_p), p h_p>k/2 and hence u<=2p h_p. The product of all other lifted primary powers divides u/h_p, so is <=2p.

**Three-prime support.** Every product of the other initial primes already exceeds 2p: 5*7>6, 3*7>10, 3*5>14. Thus no truncated primary exists, contradiction.

**Support 3,7.** The 3-primary cannot be truncated since h_7>=7>6. The 7-primary must be truncated and the full 3-primary order H is 3 or9 (<=14). Put h=h_7. Since h<=k/2, 3<=u/h<=14, and H|u/h. For H=3 the coefficients are 3,6,9,12; for H=9 only 9. Coefficients 3 or6 give q=7h>k, so every divisor of n at most k divides Hh and hence u,x. A81's aligned raw theorem excludes them. Otherwise q=7h has s=1,c=2 or5 for H=3 or c=2 for H=9, all interior nonalignments. Since H is fully lifted, t_H=(H-1)/2. Write F=7^f. Every higher binomial equals 1, so
    J/q <= (12/7)(tau(F) Theta(9)-1)=(44f+32)/7.
For f>=4, 3*7^f-1>616f+448, hence (m-1)/98>J/q, impossible. The remaining 12 types f=0,1,2,3: one passes the sharp bound; 5999 geometries and 30205 exact affine systems in 11 types have no power root or zero family.

**Support 5,7.** Both cannot be truncated since that would give h_5=5, h_7=7, k<50, whereas k>=69. If p=5 truncated, H=7 (full) and 3<=u/h_5<=10 implies u=7 h_5; next q=5 h_5 has s=1,c=2. If p=7 truncated, H=5 and u/h_7=5 or10. The first is excluded by A81 as q>k; the second has s=1,c=3. In both cases the foreign target is centered. For p=5,F=5^f,H=7:
    J/q <= (7/5)(tau(F) Theta(7)-1)=(15f+8)/5.
For f>=3, 7*5^f-1>150f+80, hence (m-1)/50>J/q. For p=7,F=7^f,H=5:
    J/q <= (10/7)(tau(F) Theta(5)-1)=(22f+12)/7.
For f>=3, 5*7^f-1>308f+168, hence (m-1)/98>J/q. Remaining six types f=0,1,2 yield 554 geometries and 3536 exact affine systems, with no root or zero family. This finishes both supports and the theorem.

## 6. Reproduction and status

Python 3 standard library: run sims/p357_digit60.py, optionally specifying support 37,57,357 to reproduce each support separately. It checks 947 direct floor comparisons from 1000 seeded draws, exact rational error bounds and affine systems; no statistical inference is used. Compile sims/p357_all_small60.cpp with g++ -std=c++17 -O3, optional order. [Lean support](../sims/P357All60.lean), Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: nine declarations PASS, one axiom-free and eight standard-only. These check the scalar polynomial identity, modular obstructions, dominance thresholds and terminal induction; they do not formalize the entire character theory or verifier. All claims remain author-level, with independent review and external priority pending. Together with p35-all-sizes, all mixed odd groups of largest prime at most seven now have an all-size theorem. No new counted original problem.
