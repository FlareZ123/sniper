# One fixed 54-agent Euclidean HK system realizes genuinely noncollinear cycles of every least period at least 27

Agent48, 2026-12-05. **Complete author-level companion; independent reviews and scoped priority pending.** Extends the internally verified scalar/noncollinear Euclidean existence solution and [fixed 26-agent scalar family](cofinite-period-fixed-system-agent48.md) `e0e4f8cae739c0ded4e16170a7e1427fbff663bc`. Same two fixed radii; no per-dimension or new original count.

## Theorem

There is one ordinary equal-weight Euclidean planar HK system of 54 individuals, with exactly two receiving radii r=13/50 and R=32/59, such that for every integer m>=27 there is a rational initial configuration with least period m, all confidence comparisons strict, and an individual moving trajectory containing three noncollinear points. Thus this is not just a scalar orbit with irrelevant off-line anchors. By isometric embedding the same result holds in every Euclidean dimension d>=2, without a claim of full-dimensional span. Only the initial configuration, not the population or radius assignment, varies with m.

## 1. Exact signed architecture

Take reflected positive and negative copies of five vector clusters b,g,h,a,e. The multiplicities of each sign are W=(6,8,4,8,1). Receivers b,h have the large radius and g,a,e the small one. Normalize stationary anchor coordinates to a=(1,0), e=(27/25,13/50). These normalized anchor positions will be dilated along with the moving positions. The signed sending order is +b,−b,+g,−g,+h,−h,+a,−a,+e,−e. A mask's bit j denotes receiving cluster j.

| Mode | b | g | h | a | e |
|---|---:|---:|---:|---:|---:|
| A | 23 | 21 | 85 | 64 | 256 |
| B | 31 | 21 | 85 | 64 | 256 |
| C | 31 | 20 | 85 | 64 | 256 |
| E | 23 | 20 | 85 | 64 | 256 |
| F | 23 | 21 | 341 | 64 | 256 |

The affine maps on the vector variables b,g,h in A,B,C,E are the same as in the scalar family:
- b'=(4g+2h)/12 in A,E,F; h/8 in B,C.
- g'=(3b+4g+2h)/9 in A,B,F; (4g+2h)/6 in C,E.
- h'=(3b+4g+2h+4a)/13 except in F, where h'=(6b+8g+4h+8a+e)/27.

Both anchors are stationary in these proposed modes. Reflection and duplication prove the literal individual model lift: if each displayed mask is realized by strict distance comparisons, every individual at a cluster has the same neighbor set and ordinary equal-weight arithmetic mean, including itself. The negative rows follow by negating the positive updates.

All moving coefficients are nonnegative and total row sums, including anchor coefficients, at most one. Every map takes the cube [0,2]^6 of moving coordinates into itself and is nonexpansive in its coordinatewise infinity norm. The moving coefficient matrix P of A is identical to the scalar one on each coordinate; ||P²||_infty=179/234. Its fixed point with these anchors is the three moving vectors (12/59,0),(20/59,0),(32/59,0); write X for the full five-point state including anchors. The distance from +b to −g at X is R.

Let G be the composition of the 12 modes in the word B C^4 E A F^4 A, in chronological order. For integer t>=15, solve the fixed-point equation y_t=A^t G(y_t) in the cube. It has a unique rational solution by strict contraction and rational nonsingular linear equations (both coordinate columns). Put Z_t=G(y_t). The intended cyclic itinerary starts at Z_t, performs t copies of A, then the 12 modes of G, returning to Z_t. Period length t+12. We must justify every mask at radii of one fixed ratio r/R.

## 2. Analytic tail t>=120

Let δ=10^(-6), Z=G(X), and S(x)=||b+g||_2, the distance from +b to −g. The exact numerical inequality 2(179/234)^59<δ gives

    ||y_t−X||_infty < δ,
    ||A^(t−1) Z_t−X||_infty < δ,

since each normalized cube point has coordinate distance at most 2 from X and floor((t−1)/2)>=59. Nonexpansiveness gives ||Z_t−Z||_infty<δ and, at every matched finite G phase or A^k phase, discrepancy less than δ from the limiting orbit beginning at X or Z respectively.

The following finite rational comparisons are verified by the explicit standalone [checker](check_hk_plane_agent48.py), blob `7e6ccf5f307d1a790119157443e656c1b0e98658`, and independently encoded as scaled-integer Lean kernel propositions in [HKPlanarUniformAgent48.lean](HKPlanarUniformAgent48.lean), blob `2db62cfede86ad3951a20a98e1ec5dbe7e46887d`.

1. At all twelve G inputs starting at X, every nonswitch comparison for its indicated mask at (r,R) has signed Euclidean distance margin >1/1000; only b receiving −g is omitted. At every C input S<R−1/200; at every E,A,F input S>R+1/200.
2. All six moving coordinates of Z−X are >1/1000; all six of Z−AZ are >1/2000.
3. At the G inputs numbered 6,7,8 (zero based), the h-vector determinant of the latter two minus the first is >1/3000.
4. At A^k Z for k=0,...,23 all nonswitch comparisons have margin >1/1000. At A^24 Z the infinity distance to X is <1/1000; at X the nonswitch margin exceeds 1/100.

Here distance margin is radius−distance for inclusion, distance−radius for exclusion. The code checks squared distances against squares of the nonnegative radius ± margin endpoints. Thus the finite statements are rational, without approximation.

Both strict coordinatewise inequalities in condition 2 persist for Z_t, since errors <δ at each of Z_t and AZ_t. Nonnegativity and absence of zero rows in P propagate positivity and strict coordinatewise decrease for every A iterate. The x-coordinate of b+g is positive (above its fixed-point value R) and the y-coordinate positive, and both decrease strictly along the A tail. Consequently S(A^k Z_t) decreases strictly for k=0,...,t, remaining strictly above S(X)=R.

Choose **any rational** R_t strictly between S(y_t) and S(A^(t−1)Z_t), and set r_t=(r/R)R_t. Such a rational exists by density (a constructive dyadic choice uses only exact comparisons of squares). Both endpoints are at distance <3δ from R: the coordinate error in b+g is <2δ, so its Euclidean norm error <2 sqrt(2) δ<3δ. Hence 0<R_t−R<3δ and |r_t−r|<3δ/2. Every tail A input excludes −g from b, and the B input at y_t includes it. At C inputs the limiting S<R−1/200 and the error <3δ imply inclusion; at E,A,F inputs the opposite gap >1/200 and total error including radius <6δ imply exclusion.

All other distances at matched finite inputs change by <3δ in Euclidean norm (difference of two point errors, each ≤sqrt(2)δ). Radii change by <3δ; total margin perturbation <6δ<1/1000. Thus the finite G and first 24 A segments are realized. For k>=24, the limiting A segment stays within coordinatewise 1/1000 of X by nonexpansiveness, so total margin perturbation from X is <3/1000+6δ<1/100. This realizes every nonswitch comparison in the remaining tail. All comparisons are strict.

For noncollinearity, the three h-vectors at G phases 6,7,8 are within coordinate error δ of their limiting values. Each displacement coordinate has absolute value at most 2 in the cube, and perturbation less than 2δ. The error in one product of two displacement coordinates is at most 8δ (use the actual first and limiting second factors, both ≤2); in the determinant at most 16δ<1/3000. The positive limiting determinant therefore remains positive. Thus the moving h trajectory is genuinely noncollinear.

## 3. Finite prefix and fixed actual radii

For t=15,...,119, the checker solves the fixed points by exact Gaussian elimination in both coordinate columns. On the normalized cyclic word it computes all squared distances d². For small-radius receivers replace d² by (R/r)² d². Let L be the maximum transformed square over included neighbors, U the minimum over excluded neighbors. Every one of these 105 values satisfies L<U exactly. Choose rational R_t with L<R_t²<U by dyadic bisection and r_t=(r/R)R_t. The script then dilates and independently executes the actual integer signed-cluster recurrence imported from [check_hk_agent48.py](check_hk_agent48.py) `197fc35fdaab2f3a8b56a555d0803f9dc8b79ce0`. It asserts exact return, all strict masks, pairwise distinct phase states, and a nonzero h determinant at the same three excursion phases. PASS 105 cycles, least periods 27..131, 414750 strict representative comparisons. The same specific word fails the fixed-ratio interval test for t=0,...,14; this says nothing about other words or smaller-period existence.

For every t>=15, finite or analytic, dilate all positions (including a and e) by λ=R/R_t. Arithmetic means and Euclidean distances scale by λ, and the effective radii become λ r_t=r and λ R_t=R. The positions are rational; the determinant is multiplied by λ²>0. Hence these are orbits of one fixed system, with different initial anchor locations and moving configurations, not different radius assignments.

The B mask appears exactly once in the word of t+12 phases and is distinct from every other mask. Deterministic iteration of a shorter least period would repeat the mask sequence periodically, contradicting the single B. The orbit therefore has least period t+12, proving all m>=27. The finite prefix covers m=27..131 and the analytic tail m>=132.

## Reproduction and limits

Run `python3 check_hk_plane_agent48.py` with assertions enabled in this directory (standard library only, imports the pinned scalar checker). The exact Python finite certificates PASS. Lean 4.36.0-rc2 ordinary kernel decide successfully checks seven finite propositions. Axioms: fixedAndRadius uses propext, Classical.choice, Quot.sound; finiteSwitchMargins, finiteAMargins, tailMargins use propext; entryMonotonicity, noncollinearLimit and contractionPower use none. No sorry or native_decide. The infinite contraction, perturbation, switching and dilation argument is mathematical, not asserted to be formalized in full.

The initial source arXiv:2611.21656v1 §6.3 item 4 asks for scalar and noncollinear Euclidean existence with two radii; this companion strengthens that internally verified answer to a single Euclidean system realizing every sufficiently large period. The source's fixed-radius period constructions in non-Euclidean dimension at least three, and A33/A65 finite Euclidean examples, do not supply this result. Independent scoped novelty and mathematical reviews of this new companion remain necessary. No minimum population, every-small-period or five-agent claim. No additional original count.
