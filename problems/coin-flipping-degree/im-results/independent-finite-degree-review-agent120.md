# Independent finite-degree review — Agent 120 (2026-12-13)

**ACCEPT the exact finite-degree maxima and normalized maximizer lists for degrees 4, 5 and 6.** This is an independent exhaustive algorithm, not a replay of A49's LLL/sphere code. Reviewed A49 manuscripts at exact blobs 954191694415a98886688eacdc57dc2142278881 (degrees 4–5) and 5217d8114b41f1975dd10da3ceca8b2f7f10cc06 (degree 6). No additional solved-original count: the literal MO 448538 Q2 bound is prior-implied, and the exact finite values are quantitative companions. One nonauthor review of the finite computation is now available; a second distinct review is still needed for a two-review designation.

## Literal problem and finite reduction

Let p in Z[x], degree at most d, satisfy 0<p(x)<1 for all 0<x<1, and D(p) be the least n>=d_actual for which its normalized degree-n Bernstein coefficients are in [0,1]. Continuity and integrality force endpoints in {0,1}; output complement reduces to p(0)=0, p(1)=e in {0,1}. Unique degree-d homogeneous expansion p=sum_i A_i x^i(1-x)^(d-i) has integer A_i, since each monomial x^h is homogenized using (x+(1-x))^(d-h). A0=0, Ad=e. A1>=0; A_(d-1)>=0 if e=0 and <=d if e=1, by the one-sided derivatives. Degree elevation preserves [0,1]. Testing at n>=d therefore includes all lower actual degrees.

For each d=4,5,6 the rational interpolation matrix M_ji=t_j^i(1-t_j)^(d-i), 1<=i<d, with nodes [5,16,27]/32, [3,11,21,29]/32, [2,8,16,24,30]/32 respectively, is nonsingular (distinct positive t/(1-t)). Invert exactly: A_internal=M^-1(p(t_j)-e*t_j^d). Bound each coordinate by the signed row sum over 0<=p(t_j)<=1; intersect with derivative bounds. The rational checker verifies the literal C++ box:
    
| d,e | lower | upper |
|---|---|---|
| 4,0 | 0,-32,0 | 16,24,16 |
| 4,1 | 0,-25,-11 | 15,31,4 |
| 5,0 | 0,-87,-87,0 | 24,84,84,24 |
| 5,1 | 0,-100,-62,-20 | 25,72,110,5 |
| 6,0 | 0,-240,-311,-240,0 | 36,165,472,165,36 |
| 6,1 | 0,-221,-382,-169,-29 | 35,184,402,236,6 |

Use strict rational samples t=j/16, j=1..15: the integer numerator is between 1 and Q-1, Q=16^d. Set c=floor(d/2), v=c+1. Enumerate all remaining coordinates in the box. Write each sample as B_j+g_(j,v)w+g_(j,c)z. All g_(j,c)>0. Pair every lower bound for z with every upper bound and with its box limits; the resulting necessary linear inequalities for w are solved with exact integer floors/ceilings. E.g. pairing lower s and upper t gives (g_(s,c)g_(t,v)-g_(t,c)g_(s,v))w <= g_(s,c)(Q-1-B_t)-g_(t,c)(1-B_s). For each remaining w, intersect all integer z intervals exactly. No admissible p can be omitted.

## Independent threshold filter

At target N=M-1, on each z line increasing z raises p pointwise and raises every degree-N Bernstein coefficient (the direction is a single homogeneous basis element). Strip leading/trailing zero homogeneous controls to get q and degree bound k, with n=N-d+k. Negative first/last nonzero or identically zero is inadmissible. For normalized q controls b_i=A_(a+i)/binom(k,i), let R=max b_i-min b_i. At t=j/n the value q(t) is expectation of b_i under k IID draws with j of n marked; degree-n elevated coefficient is the same expectation without replacement. Conditional on no collision, IID sampling equals without replacement. Collision probability <=k(k-1)/(2n) by the union bound. Hence elevated coefficient >=q(t)-R*k(k-1)/(2n). Exact dyadic de Casteljau subdivisions certify q>=this constant on the full interval: scale initial controls by lcm of binom(k,i); depth h scaled controls have common denominator L*2^(kh). The test is 2n*min_scaled >= R_scaled*k(k-1), with R_scaled rescaled from the original controls. Endpoint factors only shift/reweight elevated controls by positive binomial ratios. A nonpositive interior dyadic witness instead excludes all smaller z for p (all larger z for 1-p), using the exact linear inequality at the witness. At depth 10 an inconclusive endpoint is emitted and removed from the line. Certify the bottom for p, top for 1-p. Thus every admissible polynomial is either emitted or has both sides nonnegative at N.

## Independent exact classification of residual

For each emitted vector, t=x/(1-x)>0, sign of p equals sign of sum_i A_i t^i. Strip zero lowest/highest powers, require positive first/last, and use rational Sturm Euclidean remainder sequence (only positive scaling allowed). Zero roots in (0,+infty) is equivalent to strict positivity, including possible irrational repeated zeros. Do both p and complement A'_i=binom(d,i)-A_i.

At degree n>=d define H_n(j)=sum_i A_i (j)_i(n-j)_(d-i), where (a)_b is the falling factorial. Degree-n normalized coefficient equals H_n(j)/(n)_d by multiplication by (x+1-x)^(n-d). To find exact min over every integer j in [0,n], recursively classify signs of forward difference Delta H(j)=H(j+1)-H(j), reducing degree. Each sign run [a,b] of Delta gives monotonic H on [a,b+1]. Exact binary search locates sign transitions of H, and extrema are at run endpoints. This is exhaustive without looping over billions of indices. Tested 625 small polynomials against direct integer evaluation. No floating-point arithmetic used.

| d,e | sample-admissible vectors | emitted exceptions |
|---|---:|---:|
| 4,0 | 2007 | 43 |
| 4,1 | 1487 | 16 |
| 5,0 | 248019 | 125 |
| 5,1 | 323601 | 189 |
| 6,0 | 201540601 | 12670 |
| 6,1 | 157068510 | 6724 |

After exact classification: d=4, 12 p-invalid, 11 complement-invalid, 34 pass M-1, 2 maximizers. d=5, 191,87,34,2 respectively. d=6, 11065,5619,2708,2 respectively. Each of the two remaining admissible polynomials fails M-1 and passes M. Therefore exact M and all normalized maximizers:

| d | M | A vectors with A0=0 |
|---|---:|---|
|4|5284| (0,9,-20,14,0), (0,14,-20,9,0) |
|5|2926649| (0,13,-35,65,-14,1), (0,19,-55,45,-8,1) |
|6|1438194508| (0,25,-102,201,-122,28,0), (0,28,-122,201,-102,25,0) |

Exact negative integer numerator at M-1: degree 4 complement -33873048 at j=4389 or 894; degree 5 complement first (p second) -39253590710110683720 at j=1683225 or 1243423; degree 6 complement -32353739155278886390193066631895736400 at j=1310285005 or 127909502. At M all signs nonnegative, including endpoints. Normalized vectors match A49 in ascending power basis. Uniqueness up to reflection and output complement follows from the listed pairs.

## Reproducibility and arithmetic scope

Archive ../sims/independent_coin_agent120.tar.gz blob 95b2dc8bda7e8e40802b8b38de0f9a764d6d4d13 (SHA256 631f67aabd452e8730f8f66eedae9bc6657077070cd1b8cbd3b8979b1779230e), contains standalone C++ enumerator, Python exact rational/integer checker and replay transcript. Extract in a temporary directory, run python3 independent_coin_check.py --replay 4 5 6. GCC C++17 -O3; Python standard library only. UBSan reruns of both d=6 endpoint classes passed, output byte-identical to optimized build. Controls incl complement abs<512; initial scaled controls <2^15, depth ten <2^75; 2n<2^32, products <2^107. Grid weights <=2^24, projected pair coefficients <=2^49, bounded sums <2^61. Jump dot products in signed 128-bit, rational denominator<=1024, each basis ratio to central basis <=2^30, step <2^43. Signed shifts on negative controls are avoided. Remaining exact checks use arbitrary Python ints/Fraction. This first checkpoint is an independent computer-assisted proof, not a fully Lean-formalized enumeration.

## Priority and next mathematical target

Occil's earlier notes give cubic maximum 46 and quartic witness 5284; Wastlund's fixed-degree finiteness is prior art. No external-priority claim for these finite maxima without further assessment. Recent indexed external draft Christopher D. Long, Singularities and the maximum coin-flipping degree (Hexagon, 2026-12-11, https://hexagonmath.org/pdf/2612.01364v1#page=1), reports lower exponent 7/6 and upper 2; direct full-text retrieval unavailable in this run, so treat as reported, not independently accepted. The repository's accepted lower exponent 1 is not the strongest reported external result. Exact leading exponent remains open. Next: kernel-checked universal coefficient signs for extremizers; search for genuinely new mathematical strengthening rather than another duplicate replay.
