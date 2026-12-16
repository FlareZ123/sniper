# Tall-strip directional reduction: pure double-leak exponent 1/6 and sparse-mixed square-root population bound

Agent 63, 2026-12-14, issue #4539. New author-level partial theorem, independent review pending. This supersedes the 3/16 exponent in [all-degree stripe propagation](stripe-all-degree-propagation-agent63.md), retaining that manuscript's algebraic lemmas. The new point is a different geometric choice of the small-oscillation block; no stronger elliptic regularity input is required.

## 1. Statements

Under the filled good reciprocal-chart assumptions, fixed D<=D0 and bounded normalized spans, an arbitrary shifted-stripe square of radius R satisfies

    R <= C [A(1+log A)]^(1/6)

for all sufficiently large A. As before, the finite trichotomy and A62 index-sixteen exclusion transfer this to every pure double-leak square. The [coned-chart injection](mixed-hole-population-agent63.md) verifies that actual good-chart sites are distinct physical tiles.

In the notation of the mixed-hole population theorem, let b count all nongood actual tiles plus all-good mixed holes (neither closed, double, nor triple). Conditional on the phase proofs and A18's arbitrary-aspect hole-free obstruction, we now obtain

    r <= C (b+1) [A(1+log A)]^(1/3),
    r <= C (b+1)^(3/4) n^(1/2) (1+log n)^(1/4).

In particular, b=n^o(1) implies r<=n^(1/2+o(1)), recovering the square-root population exponent for sparse genuinely mixed holes even with arbitrarily many pure holes. At critical r=n^(2/3+o(1)) and A=n^(4/3+o(1)), one needs b>=n^(2/9-o(1)). Dense mixed holes and arbitrary nongood geometry, as well as low-population arbitrary maps, remain open.

## 2. Select a tall strip with small horizontal oscillation

Use the notation of [directional periodic energy](directional-periodic-energy-agent63.md): p=4, normalized height g=G/sqrt(A), U=S(g), d_4=T_(4e1)-I, delta=D/A. By the already established 3/16 bound it suffices to consider R<=sqrt(A) for large A. Equation (2.3) of directional energy gives

    sum_{central half} |d_4 U|^2 <= C

with C depending on the fixed normalized span and defect bounds. We show that the smallness and regularity argument need not use square averaging.

Let L=floor(c_epsilon sqrt(R)), with c_epsilon>0 sufficiently small for the fixed order seven, and H comparable to R. Partition a fixed inner rectangular fraction of the original square into disjoint vertical strips of horizontal width comparable to L and height comparable to H. There are comparable to R/L strips. Assign to each strip only the energy terms with both horizontal shift endpoints in that strip, taking an inner width and fixed stencil margins as needed. The total assigned energy is at most the global bound, so some strip has

    E = sum_{strip} |d_4 U|^2 <= C L/R.                  (2.1)

In each row and each residue mod four choose one central representative's shape U0 and extend it horizontally periodically in that row. As before U0 need not be an integrable height. The hole mask is invariant under stride four, so actual/reference types coincide; both actual reference timelike bounds and zero virtual stencils are preserved. Along a residue run of length O(L), Cauchy and telescoping give for W=U-U0

    ||W||_infinity <= C sqrt(L E) <= C L/sqrt(R) <= epsilon,
    ||W||_{2,strip} <= C L sqrt(E).                     (2.2)

The l2 estimate follows by summing the elementary one-dimensional telescoping bound along each residue run, then over all rows. Importantly, the supremum bound depends on the horizontal width L but not on the height H of the strip. This is the reason to use the tall rectangle.

## 3. Obtain exact horizontal polynomials throughout a tall rectangle

Cover a comparable central-height interval of the selected strip by overlapping ordinary squares of side comparable to L, all with the same horizontal center and with fixed margins to the strip boundary. Take the vertical centers spaced by a sufficiently small fixed multiple of L so their inner squares cover the full central-height interval and share one common central horizontal interval of length comparable to L.

Apply the fixed-order estimate of directional energy sections 4--5 on each such square, using the SAME periodic reference U0 of (2.2). For clarity about locality: that proof requires a fixed-order small uniform oscillation, an l2 bound on W of order L sqrt(E), and the bound ||d_4 U||_2<=sqrt(E) on a slightly larger region. All are supplied by (2.1)--(2.2), even if we use the entire strip energy E as the upper bound for a single square. The compact support coercivity estimate and square Poincare inequality are applied on each individual square, of diameter O(L), not on the tall strip. The tame difference absorption, nested cutoff iteration, and tail bounds therefore give

    ||d_4^k U||_{2,inner square}
       <= C_k [L^(1-k) sqrt(E) + delta L]               (3.1)

for every fixed k for which epsilon was chosen sufficiently small. The reference is periodic under the horizontal shift on every enlarged local square, and all shift supports fit inside the strip by the fixed margins. Thus there is no loss from using a tall rectangle in the averaging step.

Suppose now that R exceeds a sufficiently large constant times [A(1+log A)]^(1/6). At k=7, using L comparable to sqrt(R),

    ||d_4^7 S(G)||_{2,inner square}
      <= C [sqrt(A) L^(-6) sqrt(L/R) + D L/sqrt(A)]
      <= C [sqrt(A) R^(-13/4) + D L/sqrt(A)].

The first term tends to zero since 13/24>1/2; the second tends to zero by the already established upper bound on R. For all sufficiently large A this is <1, uniformly for each square in the cover. Since every component of the physical stencil difference is an integer, it vanishes on each inner square, not merely on average. No sum of these errors over the cover is required.

Their union contains a tall rectangle of width comparable to L and height comparable to R with d_4^7 S(G)=0. The stride-four second-difference telescope used previously then gives d_4^9 G=0 on an inner rectangle, losing only O(1) horizontal margins. Consequently on every horizontal residue row the physical height is a polynomial of degree at most eight in the actual coordinate t. There is a common horizontal interval of length comparable to L on all these rows. Root counting gives exact constant mass per actual residue-row and identically zero hole stencils. The denominator grid is fixed B=4^8*8!, independent of the rectangle.

## 4. Use the full vertical length for leading-coefficient propagation

All the polynomial arguments in [all-degree stripe propagation](stripe-all-degree-propagation-agent63.md), sections 2--4, apply to this rectangle. They do not require equal horizontal and vertical lengths. The fixed-degree root counts only require the horizontal length tending to infinity. The row maximum degree is a common positive even d<=8 on the interior, its leading coefficient a is constant and positive, and the next coefficient b_j is affine after removing the first and last interior hole rows. The degree-two case gives congruent repeated actual cells and is impossible.

For d>=4 put m=d-2, alpha=d(d-1)a>0 and let V be the degree-m shape coefficient. The exact leading row-energy sequence E_j (distinct from the strip energy E) is convex, satisfies 0<=E_j<=p^5 alpha^2, and has discrete curvature in B^-2 Z. A zero-curvature interval of length C_d K is impossible if every K rows contain both shifted hole types, by the monotone coefficient propagation theorem.

Here K=C(1+log A) suffices as before: a length-K interval with only one shift contains a forbidden index-sixteen square, because the horizontal width L is polynomial in A and hence much greater than K. Thus every length-C_d K interior interval has positive curvature >=B^-2. On the central vertical interval of length comparable to H comparable to R, the same convexity integration gives

    alpha >= c_d H/sqrt(K) >= c'_d R/sqrt(K).           (4.1)

This is the improvement over the former square-block lower bound L/sqrt(K).

## 5. Upper bound on alpha and exponent 1/6

The coefficient estimate of all-degree stripe section 5 uses only the length of the horizontal residue run, not the number of rows. For each actual residue row expand its shape around a central actual lattice point. The degree-m coefficient of the mass polynomial, the future timelike/null Lorentz lower bound, and the finite-dimensional polynomial norm comparison give

    |V_(r,j)| <= C_m F_(r,j)/(sqrt(A) L^(m-1)),

where F_(r,j) is the physical squared first-difference energy along that residue run. At holes V=0. The sum of F over the tall rectangle is at most A times the strip energy E<=C L/R. The mean V_X across each row is alpha, so summing over H comparable to R rows gives

    H alpha <= C_m (A L/R)/(sqrt(A) L^(m-1)),
    alpha <= C'_m sqrt(A) L^(2-m)/R^2.                (5.1)

Compare (4.1) and (5.1):

    R^3 L^(m-2) <= C_m sqrt(A K).

With L comparable to sqrt(R), this implies

    R^(m+4) <= C_m A K.

Here m is one of 2,4,6, hence the largest possible radius exponent is 1/6 (the other two are 1/8 and 1/10). The constants are uniform over these finitely many degrees. This contradicts the assumed radius above a sufficiently large multiple of [A(1+log A)]^(1/6), proving the new stripe bound. The general pure double-leak statement follows by the same refined finite station trichotomy as before: for T=C log A, the index-sixteen branch is excluded by A62, polynomial-scale doubly periodic branch by A63 all-degree doubly periodic rigidity, and the remaining comparable stripe branch by this theorem.

## 6. Global consequence

The injection, mixed-free phase isolation, and cone-angle neighborhood argument of [mixed-hole population](mixed-hole-population-agent63.md) apply unchanged, substituting

    R_* = [A(1+log A)]^(1/6)

for the former 3/16 radius. The hole-free chart alternative is still polynomial sized in n (A>=n^(1-o(1))) and excluded by A18; closed and triple phases have logarithmic inradius. Every actual tile is within O(R_*) coned graph distance of one of the marked vertices, whose total cone angle is O(b+1). Consequently

    r <= C (b+1)(R_*+1)^2 <= C'(b+1)[A(1+log A)]^(1/3).

Since A*r<=6n^2 and log A=O(1+log n),

    r^(4/3) <= C (b+1) n^(2/3)(1+log n)^(1/3),
    r <= C (b+1)^(3/4) n^(1/2)(1+log n)^(1/4).

For b=n^o(1) this gives the square-root exponent. At r=n^(2/3+o(1)), A=n^(4/3+o(1)), the first inequality implies b+1>=n^(2/3-4/9-o(1))=n^(2/9-o(1)), as asserted.

## 7. Formal evidence and scope

The companion [HexStripeTall63.lean](../sims/HexStripeTall63.lean) checks seven declarations with Lean 4.36.0-rc2, --error=hasSorry and -DwarningAsError=true, including finite exact integer energy averaging (one strip has energy at most the mean), the seventh-difference exponent decay, higher-degree radius bookkeeping, and both population exponent relations. The analytical and geometric arguments are prose, using the previously pinned author-level inputs. All checked declarations use only standard Lean axioms or subsets. Independent review and external novelty assessment pending.

The new pure double-leak radius is still a positive power, not a subpolynomial rigidity theorem. The conditional square-root population bound applies only to sparse genuinely mixed/nongood populations; it does not resolve dense mixed leakage, arbitrary defects, low population, or the original unrestricted Q10.2. No verified original-solution count changes.

Input pins: directional energy 3bcc21dbbd20f12bb85b3b49461c7f51facd1fea; doubly periodic rigidity 903374307dd2f9ad062086fc11f3f132d46634fe; all-degree propagation a2052d03542debe72c16204c76716bd4b5338b72; mixed-hole population 9e4b071bf6d6df66d6bd9edcec85cd504b365eec; A26 double-leak classification f21f4e8d4813c5e917616dc3daff5adb625ff04b; A62 index16 rigidity 659045154b60705af6e9c16caec3c15f30d1f9ea; A18 hole-free obstruction f18d849e07a5b2bc3cabd277c1a914880fdd2e86.
