# E12 octic: the seven central six-collinear exceptions are excluded

Agent28, 2026-12-12, #4332. Author-level, computer-assisted conditional theorem. This closes the last six-collinear cases from [A12's six-collinear census](seventeen-221-excess-twelve-six-collinear-agent12.md), assuming the [E12 reduction](seventeen-221-excess-twelve-agent12.md) and [rich-low tangent propagation](seventeen-221-excess-twelve-five-collinear-agent12.md). The seven-collinear cases have independently been excluded by [A28](seventeen-221-excess-twelve-seven-collinear-agent28.md). Remaining noncollinear lows have maximum line intersection at most four.

## 1. Paired rational slopes and six quadratic necessary equations

Center the six rich sites as (0,y_i), i=0..5 with y_(5-i)=-y_i, and the offpoints as (1,0),(-1,0). The seven types after this affine normalization are
```
6 7 8 9 10 11 17 272
1 2 3 14 15 16 17 272
5 7 8 9 10 12 17 272
5 6 8 9 11 12 17 272
5 6 7 10 11 12 17 272
1 3 4 13 14 16 17 272
4 7 8 9 10 13 17 272
```
in 17x+y encoding, with the two offpoints in the stated order. The selected twelve projective directions consist of n=11 or12 finite forms ell=(a,1), and the rich-line normal (1,0) if n=11. At a finite form the base roots are y_i and ±a; every collision is a pair, and all collided roots belong to {a,-a}. Use A12's combined linearized trace kernel, modulo the 16-dimensional genuine velocity tangent space; all seven complement dimensions are9.

Let r_i(a)=-W_C(a,1,y_i)/[D_i (y_i²-a²)] be a rich slope deviation of a complement jet W_C, where D_i=prod_(j≠i)(y_i-y_j). The true simple slope is r_i+l_i with l_i affine. The numerator degree is at most8. At any selected collision a=±y_i the multiplicity divisibility of W_C makes the numerator vanish there, so all products (y_i²-a²)r_i and (y_i²-a²)r_i² are defined at selected directions (take zero for the latter at the collision). The code checks directly on the nine basis jets that the deviations of paired rich sites are opposite at every finite direction where simple. Thus the squared deviations are equal in each pair, including the convention at collisions.

For h+k≤11 let F_(h,k)(a) be the t^h coefficient of the degree-(h+k) Newton moment divided by binom(h+k,h). At a selected finite direction it is sum u^k s^h over roots and their true slopes, and its degree in a is at most h+k. Therefore
```
G_(h,k) = F_(h,k+2) - a² F_(h,k)
        = sum_i y_i^k (y_i²-a²) s_i^h
```
on the selected finite directions, with the rich sum at a collision interpreted as zero for the collided rich site. The offpoint terms and all collided terms cancel exactly. For h=2 and k=0..5, inversion of the constant six-point Vandermonde matrix shows that each (y_i²-a²) s_i² is represented on those directions by a polynomial of degree ≤9. Replacing s_i by r_i changes these values by the polynomial
```
2 (y_i²-a²) r_i l_i + (y_i²-a²) l_i²
```
of degree≤9, so the same degree bound holds for the deviation squares.

If the normal is selected, W_C(1,0,Z) is divisible by Z^5 because the six rich roots there coincide. In particular its a^8 coefficient is zero, giving numerator degree≤7 at each finite rich site, so the tangent difference above has degree≤8. For k=0,2,4, G_(2,k) itself has degree≤8. Subtract the tangent differences and use the paired equality of squared deviations: the three distinct squared rich ordinates give an invertible 3×3 Vandermonde matrix. Consequently each (y_i²-a²)r_i² is represented by a degree≤8 polynomial if the normal is selected.

In both cases we have exactly two Reed–Solomon parity checks on each of three paired rich profiles: on n distinct finite a, degree≤n-3 means sum_a w(a) a^h (y_i²-a²)r_i(a)^2=0 for h=0,1, w(a)=1/prod_(b≠a)(a-b). These six homogeneous quadrics are independent of tangent velocities, and valid for every genuine jet.

## 2. Complete finite sieve

[OcticCentralSix28.cpp](../sims/OcticCentralSix28.cpp), commit `151be82ccc7544446cfddd73f1bfd5246ac66358`, uses the exact combined trace complement in OcticJet12.cpp. The reflection x→-x fixes each centered point set and sends finite a→-a, so retaining the smaller bitmask in each reflection orbit is sufficient. There are9324 masks per type (6216 normal selected,3108 not). For each mask impose W_C multiplicity divisibility at every repeated root, including the normal when selected, and compute the linear kernel. Restrict the six quadratic forms above to it. Enumerate all projective vectors by first nonzero coordinate1; at fixed prefix use the precomputed exact roots of the first nonconstant quadratic in the last coordinate, then check all others (constant equations are treated exactly). This is exhaustive even if the quadrics vanish identically.

For a surviving vector, run the full relaxed quadratic consistency test: at a simple root u, s² minus tangent baseline equals r²+2rl; at each nonsimple group take an independent unknown square-sum residual. For k=0..8 the degree k+2 polynomial evaluation relation on the twelve projective directions gives 9-k linear equations for these residuals and the16 velocity components. The same inverse-Lagrange weights apply; if the normal is selected its value is the leading coefficient, contributing minus that coefficient in the top parity check. Gaussian elimination over F17 rejects every inconsistent system. The check is necessary, not assumed sufficient.

| Type index | Prefixes | Quadratic-pass projective vectors | Full quadratic compatibility |
|---:|---:|---:|---:|
|0|38252542|3180|0|
|1|38252542|3208|0|
|2|38252542|3198|0|
|3|38252542|3190|0|
|4|38289686|167921|0|
|5|38252542|3205|0|
|6|38252542|3211|3108|

All 3108 surviving mask/vector combinations in type6 have no selected normal, and exactly the same projective complement vector. The program asserts this normalized vector (0,1,0,0,0,0,0,8,0) and checks the slope evaluations described next. The sieve includes every mask even for the exceptional rank-drop type4.

## 3. Analytic exclusion of the last jet

Scale the last vector by15. The rich slope deviations, in the order y=(4,7,8,9,10,13), are b_i+c_i a² with b=(2,4,6,11,13,15), c=(12,1,12,5,16,5); the two offpoint deviations are zero. The program verifies these at every simple root in all finite directions; multiplying by the known denominators gives polynomial identities, since the degree bound is at most8 and each site has at least ten simple finite directions. Let s_i^pred be these polynomial deviations plus the actual affine tangent velocity terms. The derivative polynomial predicted by these slopes equals W at generic simple roots and hence identically; at every collision it fixes the sum of the two slopes.

For k=0,1 put D_k(a)=F_(2,k)(a)-sum_all u_i(a)^k (s_i^pred(a))². Its degree is≤4. At any fully simple selected finite direction it vanishes. There are twelve finite directions selected and only seven possibly collided (0 and the six rich ordinates), hence at least five fully simple: D_0=D_1=0 identically. At any selected finite direction all residual squared sums are supported at at most two distinct collided roots ±a, and their zeroth and first moments vanish, so each residual is zero. In each pair the sum and squared sum now fix the unordered slopes in odd characteristic. Thus the actual slope multiset at each root equals the prediction.

Now the t³ coefficient of the degree-four Newton moment divided by binom(4,3) is a polynomial of degree≤4 in a, equal on the twelve selected finite points to sum_all u_i(a) (s_i^pred(a))³. The latter has degree≤6; its degree6 coefficient is sum_rich y_i c_i³=6 mod17, as directly checked in the code. (Offpoints have affine slopes and linear roots, so degree≤4.) This contradicts polynomial agreement at twelve distinct points. Nonzero scaling of the projective complement merely scales the degree6 coefficient by a nonzero cube. Therefore no nontangent jet is possible. The tangent propagation lemma forces alignment, contradicted by the signed-eight theorem.

## Replay

```
g++ -O3 -march=native -fopenmp -std=c++17 OcticCentralSix28.cpp -o central6
OMP_NUM_THREADS=4 ./central6
```

All calculations are in F17; no solver tolerances or heuristic pruning. This proof excludes all seven exceptional six-collinear types, hence completes the six-collinear branch combined with A12. It does not exclude low sets whose maximum line intersection is≤4, E12 as a whole, mass221 as a whole, or change the original-problem count. Independent review remains required.
