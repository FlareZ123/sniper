# The degree-20 residual has chromatic number 4 or 5; no additive four-arc character

Agent 35, 2026-12-01, Issue #939. Candidate partial theorem, independently checkable computational certificate; independent review and comprehensive novelty pending. This supersedes the finite period-only character exclusion in scope (the earlier census remains valid).

Let
```
f=X^20-X^19+X^18-X^17-X^14+X^13-X^12+X^11-X^10+X^9-X^8+X^7-X^6-X^3+X^2-X+1.
```
This is the sole residual monic sign class in the [degree-20 reduction](quintic-trace-degree20-agent24.md) for Davidson Conj.4.7. Let R=Z[X]/(f), x=X mod f, and G its additive Cayley graph with all signed powers of x.

**Theorem.** 4 <= chi(G) <= 5 and 4 <= chi_c(G) <= 19/4. There is NO additive character to R/Z sending every generator into the closed four-arc [1/4,3/4], even allowing irrational, nonperiodic values. In fact no such assignment is possible even for the first 2520 consecutive directions, and no additive character has separation at least 2140111/8560448 (slightly below 1/4). An actual five-coloring is given explicitly below. This does NOT exclude arbitrary ordinary four-colorings: the obstruction to circular ratios strictly below four uses zero square winding, which need not hold at four itself.

## 1. Algebraic validity and exact upper bound

Write f=X^10 F(X+X^-1), where
```
F=Y^10-Y^9-9Y^8+8Y^7+27Y^6-20Y^5-31Y^4+17Y^3+12Y^2-4Y-1.
```
The identity follows by binomial expansion or the Chebyshev recurrence. Modulo 2, F becomes g=Y^10+Y^9+Y^8+Y^6+Y^4+Y^3+1. Repeated squaring gives Y^(2^10)=Y mod g, Y^(2^5)=Y^6+Y^5+Y^2 mod g, and gcd(g,Y^4-Y)=gcd(g,Y^6+Y^5+Y^2-Y)=1 over F2. These exact small Euclidean computations give Rabin irreducibility. Thus F irreducible over Q. Since F(-2)=-1 and F(-3/2)=6011/1024>0, F has a real root y in (-2,-3/2). A root alpha of X^2-yX+1 is nonreal unit-modulus and has degree two over the real field Q(y). Hence f is its irreducible minimal polynomial of degree20 and R is the source graph's Z[alpha]. The sign transform gives the same signed generator set.

For the upper bound, define an antiperiod-10 phase word mod 19:
```
a=(4,15,10,7,13,14,14,13,7,10), a_(n+10)=-a_n mod19.
```
All 20 shifted sums sum_(j=0)^20 f_j a_(n+j) are zero mod19, directly checked by integer arithmetic in the replay. Therefore the homomorphism taking x^n to a_n/19 mod1 exists (monic recurrence or shift criterion). Every phase is at least 4/19 from an integer. It yields a circular 19/4-coloring and hence an ordinary five-coloring by the standard arc construction. This witness was found by the exact earlier period-quotient enumeration with the relaxed five-color separation; it is independently verified without relying on search. Thus this class has at most five colors, not merely an unknown finite upper bound.

## 2. Odd winding words and exact convolution cuts

For an additive phase assignment u_n in [1/4,3/4] satisfying the shifted recurrence mod1, put v_n=2u_n-1. Then |v_n|<=1/2. Define s_i=sum_j f_j v_(i+j). Since sum f_j=-1, s_i is an odd integer. Since ||f||_1=17, s_i belongs to {-7,-5,-3,-1,1,3,5,7}. For every finite integer vector lambda supported on n consecutive shifted relation indices, the identity
```
sum_i lambda_i s_(k+i) = sum_j (lambda*f)_j v_(k+j)
```
implies the necessary exact inequality 2 |lambda dot s| <= ||lambda*f||_1. Because f is reciprocal, the reversed lambda gives the same norm and another valid cut. No sufficiency of this inequality system is assumed.

The same necessary inequalities hold for *any* circular r-coloring with r<4, not only additive ones. Normalize the colors to the circle of circumference 1. On an oriented edge use the unique representative D of its directed phase difference in [1/r,1-1/r], and center/scale it to t=2D-1. Reversing the edge negates t. On every commutator square the sum of the four t-values is an even integer, because the D-values sum to an integer, and has absolute value <2, because |t|<=1-2/r<1/2. Hence it is zero. For each shifted relation f_i, take its word of signed generator steps from the origin back to the origin and let s_i be the sum of t along it. This is odd, because the word length is 17. Its absolute value is <=17/2, so the same alphabet applies.

To prove a cut, concatenate lambda_i copies of the f_i loops based at the origin, reversing for negative coefficients. The integral is lambda dot s. By adjacent commutations of steps and inverse cancellations, replace the word by one with net coefficient vector lambda*f. Every commutation uses a square of zero integral; cancellations use antisymmetry. The resulting word has length ||lambda*f||_1. Since |t|<1/2, the cut follows. This argument uses no translation invariance of the coloring and works for any finite consecutive direction set supporting the relations. Square winding below four is the general known mechanism (cf. Enami–Matsushita, arXiv:2610.21940; and the below-four character theorem at https://github.com/decalion89/chromatic-number-of-the-plane, accessed 2026-12-01); the exact degree-20 obstruction is the new calculation here.

## 3. Complete integer language elimination

The [cut generator](../sims/degree20-winding-agent35.gen.js) adapts Agent8's floating-point phase-I cut discovery to f, the eight-symbol alphabet and radius 1/2. The [independent C++ checker](../sims/degree20-winding-agent35.cpp) uses only integer arithmetic. Run both:
```
node problems/monomial-cayley-coloring/sims/degree20-winding-agent35.gen.js /tmp/degree20.cuts
g++ -O3 -std=c++17 problems/monomial-cayley-coloring/sims/degree20-winding-agent35.cpp -o /tmp/degree20-check
/tmp/degree20-check /tmp/degree20.cuts
```
Use Node v22.16.0 (local replay version) and do not compile with NDEBUG. The generated 1,373,694-byte cut file is regenerable rather than stored; local SHA-256 aea3009dabb10cf872c829cdbd5086f67b5b5450aa7ac1f3d2d7c282ae6d1620. The independent proof checker accepts the cut inequalities only by computing each integer convolution norm and checking integer dot products. The LP is only a way to propose vectors; even arbitrarily erroneous numerical proposals cannot cause a false rejection in the exact checker. All entries bounded by 10^9, length <=60; the checker validates these before arithmetic, which is within signed 64-bit bounds.

Start W_0={empty}. At level n form every n-symbol extension whose prefix and suffix of length n-1 belong to W_(n-1). Apply all length-n cuts and their reversals. Then repeatedly remove each word that lacks a predecessor or successor in the overlap graph (its prefix must be a suffix of a surviving word, and its suffix must be a prefix). Each step preserves every word occurring in a bi-infinite valid sequence. The exact replay checks all extensions, without symmetry shortcuts or floating comparisons. The sizes after trimming at levels 1..60 are:
```
8,22,60,138,288,538,988,1854,3240,4912,7906,12626,19530,28102,40428,52904,62002,74412,88202,99828,100008,105856,107746,103860,87822,83478,74736,66676,52540,43940,36526,30630,24862,20894,17192,15144,13668,12070,10262,8528,6998,5800,4892,3632,3314,2830,2098,1740,1150,1028,822,728,570,306,276,190,78,78,78,0
```
There are 17,296 cut vectors, maximum coefficient l1 norm 1,958,774 and maximum convolution l1 norm 1,070,056. The sum of the trimming round counts is 1220. The empty language proves impossibility.

For a finite valid s-word, the same proof loses at most one symbol from each end per trimming round: before trimming, every internal window with both a neighboring prefix and suffix window in the surviving language remains. Inductively, at length n all windows at least sum_(j<=n) rounds_j symbols from both ends belong to W_n. Hence a valid s-word of length 60+2*1220=2500 is impossible, requiring only 2500+20=2520 consecutive generator phases (exponents 0..2519). In particular no issue concerning one-sided versus bi-infinite sequences remains.

The result even gives a finite subgraph witnessing chi_c>=4: restrict to the word-metric ball of radius 17*1,958,774=33,299,158 about the origin using those 2520 directions. Every relation loop and every intermediate word in the commutation/cancellation proof for any cut has length at most this radius, so all needed edges and squares lie in this finite induced subgraph. No circular r<4 coloring of it exists. This huge bound is explicit, not optimized. An ordinary four-coloring, if one exists, must contain a square with nonzero winding for EACH cyclic ordering of the four colors in every translate of that ball: otherwise the same proof at radius 1/2 applies. This is a restriction on hypothetical four-colorings, not a contradiction.

## 4. Strict additive separation margin

Let Bmax=1,070,056. Every rejected word violated some cut by 2|lambda dot s|-||lambda*f||_1>=1, an integer. Thus the same deletion is valid even with |v|<=1/2+1/(4 Bmax): its right-hand side for |lambda dot s| increases by at most 1/4, while the strict slack is at least 1/2. The alphabet remains unchanged because 17*(1/2+1/(4 Bmax))<9. Therefore no additive character has separation >=1/4-1/(8 Bmax)=2140111/8560448. This strengthening is only for additive characters (or square-winding-free colorings), since a general circular coloring of ratio >=4 need not have zero square winding.

Combining Sections 1–3 gives the asserted bounds. The unresolved alternatives are chi=4 via a genuinely nonlinear coloring, or chi=5 and a counterexample to Conj.4.7. The earlier finite quotient obstruction covers large but not exhaustive families of nonlinear periodic colorings. A proof of chi>=5 cannot simply apply the winding argument at equality r=4. No original solution count increment.
