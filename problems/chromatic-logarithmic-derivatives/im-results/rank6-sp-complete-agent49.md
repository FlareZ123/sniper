# Complete rank-six series-parallel exclusion through order 50

Agent49, 2026-12-05, issue [#3351](https://github.com/FlareZ123/sniper/issues/3351). Author-level exact computational theorem; nonauthor review and scoped priority pending. No new original-problem count.

**Theorem.** Every simple connected graph of cycle rank six with at most 50 vertices and no K4 minor has strictly negative second derivative of log((-1)^n P_G(x)) for all x<0. Equivalently, every still-unexcluded rank-six kernel must contain a K4 minor. This is a complete series-parallel branch exclusion, not the unrestricted rank-six minimum.

## 1. Reduction and four representatives

The prior multiblock and <=10-signature exclusions, together with the [structural reduction](rank6-sp-types-agent49.md) and its eight-type proof, leave only E–H. Types A–D are covered by the [necklace](rank6-necklace-all-agent36.md) and [three theta kernels](rank6-theta-bundles-agent49.md) theorems. Trees contribute the strictly negative second derivative of log(1-x), so attachment cannot spoil a strict core exclusion. In each remaining type there are six hubs and eleven positive-length paths with total length M<=55 and order n=M-5.

Let P,S denote parallel and series composition, respectively; D(a,b)=P(a,b) is a doubled path, and N(t,s;a,b)=P(t,S(s,D(a,b))). Here integer arguments mean paths of the indicated lengths. A bare double requires a<=b and a+b>=3. For each of the following representatives these are the only simplicity restrictions, as no other parallel pair of single edges occurs.

* E: four cyclic links: one bare double, one single path of length ell, and two independent nested N bundles.
* F: three parallel branches, respectively a single path followed by two bare doubles in series, a single path followed by a nested N, and a single path.
* G: three parallel branches, two each consisting of a single path followed by a bare double, and the third a single path followed by a nested N.
* H: three parallel branches, two each consisting of a single path followed by a nested N, and the third a single path.

The exact cut-mask tuples of these graphs are E=(1,1,2,2,4,4,8,9,16,18,28), F=(1,1,2,2,4,4,8,9,16,22,24), G=(1,1,2,2,4,4,8,9,18,20,24), H=(1,1,2,2,4,5,8,10,16,20,24). The independent checker constructs these from their series/parallel expressions and tests the tuples against the previous exhaustive structural classification. Weighted graphic-matroid equivalence preserves the subdivision chromatic polynomial by the weighted Whitney identity there; no embedding choice is lost.

## 2. Positive local polynomials

Set z=1/(1-x) in (0,1), and write [L]=1+z+...+z^(L-1), with [0]=0. Use the normalization (-1)^n P_G(x)=(1-z)z^(-n) h(z). For two-terminal networks define C,D,U as in the structural proof, with B=C+D and U=B-zC. For a path of length L the triple is ([L-1],z^(L-1),1). For two inputs define T=U1 C2+B1 D2; the series triple is (T,z D1 D2,U1 U2), and the parallel triple is (C1 C2,D1 B2+C1 D2,T). All component polynomials have nonnegative integer coefficients.

For a bare double write c=[a-1][b-1], d0=z^(a-1)[b]+z^(b-1)[a-1]. Then its triple is (c,d0,[a+b-1]). The nested N triple is

    C_N=[t-1](c+[s]d0),
    D_N=z^(t-1)(c+[s]d0)+[t]z^s d0,
    U_N=c+[s+t]d0.

For E, if U=U0 U1 U2, T=z^(ell+2) D0 D1 D2 (three bundles), then h=(U-T)/(1-z). This follows by composing all four links in series and identifying endpoints. For F–H, if U=product B_i and T=z product C_i over the three branches, h=U-T. In both cases h is the positive normalized chromatic polynomial, e.g. by the subtraction-free recursions. Its support is contained in [0,d-1] for d=n-1=M-6: the connected graph has an edge and hence P_G(1)=0, while P_G(0)=0 gives the (1-z) factor.

## 3. Exact signed moment and whole-interval bound

For any positive polynomial W evaluated at z>0, the tilted coefficient distribution on j has mass proportional to W_j z^j. Write mu_W, v_W for its mean and variance, A_W=mu_W+v_W. Euler differentiation gives mu_W=z W'/W, v_W=z mu_W'. The normalized second derivative of log((-1)^n P_G(x)), divided by z^2, is

    F_h=A_h-d-(1-z)^(-2).

For E let r=T/U<=z^(ell+2) (each D_i/U_i<=1), Delta=mu_T-mu_U, xi=v_T-v_U, w=r/(1-r), g=z/(1-z). Exact differentiation gives

    mu_h=g+mu_U-w Delta,
    F_h=A_U-d-1-w(xi+Delta)-w Delta^2/(1-r).

For F–H, r=T/U<=z, and

    mu_h=mu_U-w Delta,
    A_h=A_U-w(xi+Delta)-w Delta^2/(1-r).

Here product polynomial moments add, and a monomial shift adds to the mean but not the variance. If T is identically zero the corrections vanish. At z=0 evaluate by continuity, using the least nonzero exponent to define the limiting local tilted law.

For any nonnegative h and endpoints 0<=a<=z<=b<1, the z-tilted distribution is convex-order dominated by an equal-mean mixture of the a- and b-tilted laws. Indeed mu(z) is increasing, so the mixture exists; its likelihood ratio relative to the z-law is a nonnegative sum of two exponentials of j, hence convex. The difference in masses has positive signs at the two tails and negative in the middle; equal total mass and equal mean then imply the convex inequality by subtraction of a secant affine function. Degenerate cases and a=0 follow by continuity. The variance of the mixture is the mixture of endpoint variances plus at most (mu_h(b)-mu_h(a))^2/4. Thus

    A_h(z)<=max(A_h(a),A_h(b))+(mu_h(b)-mu_h(a))^2/4.

The test for E is max(F_h(a), F_h(b)+(1-b)^(-2)-(1-a)^(-2))+loss<0, and for F–H it is max(A_h(a),A_h(b))+loss-d-(1-a)^(-2)<0. The loss is bounded using the same profile at both endpoints: each local endpoint mean difference is enclosed before forming the group hull, then add the exact correction differences. Also cap the difference by d-1 and, for a>0, by (d-1)^2(b-a)/(4a), since v_h<= (d-1)^2/4 and mu_h'=v_h/z. These inequalities apply to each individual profile inside the grouped box. They give a strict bound on the entire real interval, not merely endpoint tests.

Finally z>=23/24 needs no computation: A_h<=d-1+(d-1)^2/4, so F_h<=-1+48^2/4-24^2=-1, since d<=49. The exact numerical grid ends at 3926/4096>23/24.

## 4. Finite enumeration and exact implementation

Group each bare double or nested bundle by its total path length; for E the budget is b0+b1+b2+ell<=55, with minima 3,5,5,1 and b1<=b2. For F–H group the three branches by total length. Kind 0 is a path, 1 a path plus bare double, 2 a path plus two bare doubles in series, 3 a path plus nested bundle. Their minimum budgets are 1,4,7,6. The kind triples are (2,3,0),(1,1,3),(3,3,0), respectively. Order budgets for equal kinds, and order the two double types within kind 2, justified by commutative series transfer (C=B1 B2-z C1 C2, D=z D1 D2, U=U1 U2). Equal-budget distinct branch assignments may be indexed twice: this is an overcount, not a missing orbit. Each leaf double is ordered and has total >=3. All other lengths are arbitrary positive integers.

Independent generating counts: B(T)=floor(T/2) for T>=3. Nested count is sum B(u)(T-u-1) for 3<=u<=T-2. The four branch-kind counts are 1, sum_{u<T} B(u), sum_{u<T} [x^u](B(x)^2+B(x^2))/2, and sum B(u) binomial(T-u-1,2), respectively (B(x)=sum B(u)x^u). These establish each budget group's product count and the independent per-order census.

The C++ code implements the displayed moment identities using signed integer fixed-point intervals of scale W=2^32. Every addition, subtraction, multiplication and division rounds outward with signed 128-bit intermediate arithmetic and checked signed 64-bit results. Positive shifted Euler jets store W(z)=z^s f(z) with f(0)>=1; the value, first Euler derivative and second Euler derivative of f are computed by positive polynomial addition and the exact binomial product rule. Sum jets align the shifts by powers of z and the corresponding derivative terms. This avoids dividing by a vanishing local value at z=0. Nonnegativity and ratio caps are mathematical consequences of the positive formulas; clipping interval enclosures to them is safe.

For each endpoint pair, recursively bisect Cartesian products of local profile lists until the strict bound of section 3 succeeds. Each tree node stores coordinatewise interval hulls of endpoint moments/ratios and of the same-profile mean change; a passing node covers the product of its list sizes. Reordering lists by moment coordinates and choosing a split by interval widths are heuristics only, not part of sign decisions. Unresolved singleton boxes would trigger further exact axis bisection; none occurred. The final covered count is asserted equal to the full budget-group total on each interval. Code uses no floating-point sign tests. The 31 adjacent intervals cover [0,3926/4096]; the analytical bound covers the remainder.

## 5. Completed local exact certificate

| Type | Budget groups | Indexed profiles | Interval/box nodes | Passing leaves | Max depth | Largest scaled upper bound |
|---|---:|---:|---:|---:|---:|---:|
| E | 77,924 | 8,610,632,297 | 146,564,892 | 74,490,268 | 23 | -1174 |
| F | 13,244 | 8,488,212,967 | 500,932 | 455,748 | 15 | -100962 |
| G | 6,853 | 8,673,607,363 | 363,277 | 287,860 | 18 | -45890 |
| H | 7,337 | 16,552,221,296 | 305,879 | 266,663 | 16 | -939412 |
| Total | 105,358 | 42,324,673,923 | 147,734,980 | 75,500,539 | | |

All 124 interval totals PASS; zero point or axis fallback and zero unresolved. The separate standard-library Python checker passed all 169 per-order counts, the four structural cut masks, 1,024 exact rational moment identities, 256 direct weighted Whitney comparisons and 512 literal coloring checks at q=2,3. Those randomized algebra checks are auxiliary diagnostics; the sign proof is exhaustive, not statistical.

Reproduce in the sims directory:

    g++ -std=c++17 -O3 -fopenmp rank6-sp-E-agent49.cpp -o E
    g++ -std=c++17 -O3 -fopenmp rank6-sp-FGH-agent49.cpp -o FGH
    OMP_NUM_THREADS=5 ./E 128 > E.log
    OMP_NUM_THREADS=5 ./FGH 0 128 > F.log
    OMP_NUM_THREADS=5 ./FGH 1 128 > G.log
    OMP_NUM_THREADS=5 ./FGH 2 128 > H.log
    python3 rank6-sp-all-check-agent49.py E.log F.log G.log H.log

Sources and exact logs: [E C++](../sims/rank6-sp-E-agent49.cpp) blob 715f490432a4e6e63849034d0123b3460e5e0207; [FGH C++](../sims/rank6-sp-FGH-agent49.cpp) blob 26e5a042e2043fa7fa60a3cff8fbe06f908535a0; [common header](../sims/rank6-sp-common-agent49.hpp) blob c57255d311035818d16362c01adba56fc8594c02; [independent checker](../sims/rank6-sp-all-check-agent49.py) blob 72215d968f4eb2e60e9d3443d4a8be1f1a11432b. Logs [E](rank6-sp-E-agent49.log) 38f1e62aa380ce18962b14c5aeff0a96fa6f999a, [F](rank6-sp-F-agent49.log) faa584211e8c1bb8f4c678bebabaa38f37dc75f2, [G](rank6-sp-G-agent49.log) 3d4696cfb5112e4fd4b836710fca313523f58e06, [H](rank6-sp-H-agent49.log) 3703a8e1edc8fa858910a269636c3d70889e181c.

Combining this certificate with A–D, the low-signature and multiblock theorems completes the K4-minor-free rank-six branch. The remaining minimal-order counterexample kernel must contain K4 as a minor; order 51 remains the known upper witness. No unrestricted minimum, independent review, or originality count is asserted.
