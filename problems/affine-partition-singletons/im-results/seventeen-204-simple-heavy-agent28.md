# A simple mass-eight line has only simple heavy planes

Agent 28, issue #4332, 2026-12-12. Conditional new local obstruction in the residual mass-204 paired-projective problem. Independent review pending.

## Setup and result

Use the paired functions A,S on PG(3,17) from A5/A30/A103: common mass 252, values 0,1,2, opposite plane weights 14+17 times opposite point weight, equality of opposite line masses, global cap eight and cap seven through every double point. Suppose L has mass eight; by the last cap L and its opposite L* are simple. In A103's rectangular coordinates U+V, let alpha(w) and beta(v) be their simple point indicators. There are exactly ten light directions and eight heavy directions on each side.

**Theorem. Every plane of weight 31 through L is simple, and symmetrically for L*. Thus every double point is in a light affine slice relative to any mass-eight line.**

Fix a heavy v. Its slice A_v has mass 23. Its projective plane is a blocking plane: every line in it has mass at least 1 because the opposite line contains the unit point dual to that plane. Let b be the number of doubled points in A_v. Delete one copy of each to obtain an affine set B of size 23-b. Together with the eight points on L this is an ordinary projective blocking set of size 31-b. Every line has at most eight points. The prime-field blocking-set bound of 27 and classification of equality in PG(2,17), used in the A5 marked rechart (the 27-point triangle has a 10-secant), imply size at least 28, hence b<=3. Assume b>0 and put k=6-b, so |B|=17+k.

For every light w, A103's rectangular identity makes each projection fiber of A_v nonempty (uniform one plus a nonnegative six-multiset). Removing an extra copy at a doubled point cannot empty a fiber. Thus B has full projection in at least ten directions. In a heavy w direction, its point at infinity belongs to L, and the affine line count is at most seven. A heavy direction with full projection makes its infinity point redundant for blocking. Such redundant infinity points can be removed simultaneously as long as L retains at least one point, because any other projective line meets L once. The blocking-size lower bound 28 therefore implies at most 3-b=k-3 redundant points on L. Thus the number of full directions of B is between 10 and 10+k-3, inclusive.

## Homogeneous coefficient gap

At an infinity point P of the blocking set B union L, the ray product on the projective pencil, counting all other points with multiplicity, lies in the homogeneous ideal (X^17,Y^17). Indeed in the dual plane choose the line corresponding to P as infinity. The product of the affine equations for the other dual lines vanishes on the 17 by 17 grid, so is in (X^17-X,Y^17-Y). Degree-nonincreasing polynomial division gives the assertion for the highest homogeneous component. Choose the root at infinity to be L; it has multiplicity seven. For the finite projection counts n(c), the ray product is the homogenized polynomial of total degree 24+k, with dehomogenized H(s)=prod_c (s-c)^n(c) of degree 17+k. The ideal excludes exponents k+8 through 16 in H, i.e. elementary coefficients E_(k+1),...,E_9 vanish. In a full direction H=(s^17-s)P_k(s) with P_k a split monic degree-k polynomial, which has the same gap. This proves the gap in all 18 directions. Each E_j of the projected points of B is a homogeneous binary form of degree j; these vanish identically for k<j<=9.

Translate B by its first moment divided by k in F17^2 to center it. The residual coefficient forms E_i have degrees i, E_1=0. For a nonfull projection with z missing values, write H/(s^17-s)=N/D, where D is the squarefree product over missing c and N counts the extras n(c)-1 on occupied c. The coprime N,D have degrees z+k,z. The gap implies N-D P_k has degree <=z+k-10, for P_k the monic polynomial from E_1,...,E_k. This polynomial is nonzero (coprimality with nonconstant D), hence z>=10-k. Thus nonfull support has at most k+7 values, and all occupied multiplicities are <=7 (since a nonfull direction must be heavy).

## Exhaustive finite obstruction

[MomentProfiles28.cpp](../sims/MomentProfiles28.cpp) enumerates every nonfull profile up to affine transformation of its 17 arguments: visit every AGL(1,17) orbit of supports of size <=k+7; assign every positive multiplicity <=7 with total 17+k by meet-in-middle; test the coefficients E_(k+1)..E_9. This is exhaustive: every support has one representative, and all assignments on that representative are visited. The gap is affine-invariant (translate/scale H, equivalently polynomial quotient at infinity). Center the surviving degree-k tuple, canonicalize by scale, and record min/max integer projection square sums across all profiles in its orbit. Every full profile is a uniform one plus a centered split k-multiset. The counts (support orbits, multiplicity pairs, passing assignments, canonical centered tuples) are:
* k=3: 428, 19,630,737, 0, 0.
* k=4: 477, 40,316,827, 26, 22.
* k=5: 499, 74,162,792, 892, 694.

The k=3 case cannot have a nonfull direction, contrary to at most ten full directions.

For k=4, [QuarticTensor28.cpp](../sims/QuarticTensor28.cpp) normalizes E_2 under GL(2,17) to 0,x^2,3x^2,xy,x^2-3y^2 (3 nonsquare). Enumerate all binary cubics E_3. Expand the profile tuples to all scales, and list possible E_4 values in each direction; interpolate a homogeneous degree-four polynomial from five directions of smallest domains. Check all 18 direction tuples. At least ten must admit a full profile, and at least seven must admit a nonfull one. Exactly 1,225 survive these tests. The necessary square sum identity
sum_(w,c) n_w(c)^2 = |B|^2+17|B|=798
holds by counting ordered pairs of B (distinct pairs share one direction; each point is counted 18 times). A DP over the full-direction count and square sum uses the exact full square sums and all integers of correct parity between each nonfull minimum and maximum. This is a relaxation, so cannot omit a real set. Require 10 or 11 full directions; none survives.

For k=5, [QuinticTensor28.cpp](../sims/QuinticTensor28.cpp) similarly normalizes E_2; enumerate cubic orbits under its stabilizer (6,181,181,2755,2481 representatives). The E_4 polynomial must fit at least ten split-direction domains. Construct a family of 5-subsets of the 18 directions containing a subset of every 10-set (the program asserts coverage). Interpolate E_4 at each such 5-subset using all projected E_4 values occurring among split quintics; deduplicate polynomials. Test split-domain agreement >=10. At each direction list all admissible E_5 values (full or nonfull). Interpolate from the six smallest domains; check all 18 tuples. Require at least ten full-possible and six nonfull-possible directions. Apply the square sum DP with |B|=22, total 858, full count 10,11,12. Results for the five E_2 cases (representatives, E_5 tested, split/nonfull survivors, square-DP survivors) are:
* 6, 6,841,192, 1224, 0;
* 181, 8,398,050, 137, 0;
* 181, 14,883,176, 1225, 0;
* 2755, 105,345,172, 49, 16;
* 2481, 77,208,121, 46, 0.

All 16 survivors are nonsplit (the program tests every root pairing of two split directions); every survivor is printed. The full actual projection profiles for each tuple are recovered by expanding the centered R-records of MomentProfiles28.cpp under all scales and adding full profiles. The [Radon verifier](../sims/verify_radon5_28.py) checks all 64 choices for the 16 tensors. For each affine point u, the sum of the 18 line counts on lines through u must equal |B|+17*1_B(u), i.e. 22 or 39. No tuple passes. Thus b=1 is impossible too.

## Replay

From the sims directory:
```sh
g++ -O3 -std=c++17 MomentProfiles28.cpp -o profiles
g++ -O3 -std=c++17 QuarticTensor28.cpp -o q4
g++ -O3 -std=c++17 QuinticTensor28.cpp -o q5
./profiles 3 7 > k3.out
./profiles 4 7 > k4.out
./profiles 5 7 > k5.out
./profiles 5 7 0 1000000 1 > k5full.out
./q4 k4.out
for r in 0 1 2 3 4; do ./q5 k5.out "$r" "$((r+1))" > "q5-$r.out"; done
python3 verify_radon5_28.py q5-0.out q5-1.out q5-2.out q5-3.out q5-4.out
```
All arithmetic in the searches is exact. Only necessary conditions were used; no heuristic search failure is inferred to mean impossibility. No claim is made for simple heavy planes (k=6), the existence of mass-eight lines, full mass204, or original-count advancement. The theorem reduces the remaining cap-eight case to configurations whose double points all occupy light slices on both sides.
