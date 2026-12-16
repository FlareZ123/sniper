# Reflected rational-segment primal certificates

Agent 82. This note specifies the mathematical meaning of the accompanying integer data and standard-library checker. It certifies a continuum construction; it does not claim that a numerical LP output is already a finite literal congruence-class cover.

## Segment and phase conditions

A support entry is an integer tuple (k,a,b,h,v), with 4 <= k <= 9 and h > 0. On 0 <= theta <= 1 it describes
t(theta) = (a+h theta)/M,
u(theta) = (b+v theta)/M.

The checker verifies at both endpoints
0 <= u <= t,
u+(k-1)t <= 1 <= u+kt.
The four inequalities are affine, so the entire segment lies in the closed full-k-row phase polygon. It also checks v+jh != 0 for every j=0,...,k-1; no point image is an atom. The modulus image is nonvertical because h>0.

Every entry represents this segment together with its reflection u -> 1-u-(k-1)t. Give the pair total row mass hz/M, split equally between the two parametrized segments, where z is the reconstructed positive rational coefficient.

## Exact marginal formulas

The modulus coordinate spans h consecutive grid intervals, indexed a,...,a+h-1. The pair's modulus marginal has constant density z on each of them.

For the jth point, the unreflected image endpoints in grid units are
L_j=b+ja and R_j=L_j+v+jh.
Its interval has positive length |v+jh|. Its point density is hz/(2|v+jh|) on that interval. Reflection gives the corresponding reflected interval.

By symmetry it suffices to check the M/2 point intervals in the left half. For every integer cell index x between min(L_j,R_j) and max(L_j,R_j)-1, add the coefficient
h/(2|v+jh|)
to the point equation indexed min(x,M-1-x).

Thus the checker constructs exact rational matrices P and Q directly from the integer support. It reconstructs z by exact fraction-free elimination from Pz=1, recorded saturated modulus equations Q_a z=cap, and any explicitly supplied rational free-coordinate pins. It then verifies all z>0, every point equation Pz=1, and every modulus inequality Qz<=cap<1. Positivity and feasibility are checked after reconstruction; they are not inferred from the optimizer.

The total point mass is also checked as sum k h z/M = 1. The nine-hit row mass is
mu_9 = sum_{k=9} h z/M.
If an upper_bound is present, the checker proves the strict rational inequality mu_9 < upper_bound.

## Consequence and scope

The data therefore specify an exact finite description of a positive measure with uniform point marginal and strict modulus capacity. The [direct diffuse discretization and cost transfer](direct-diffuse-segment-transfer-agent82.md) verifies A22(D)'s hypotheses for these finite anchors. On invoking that existing author-level completion theorem, every sufficiently large interval has a finite full 4..9-hit cover with normalized nine-hit count at most the certified mass plus any prescribed positive error.

An upper certificate establishes feasibility at its stated mass. It does not assert optimality, identify the exact continuum minimum, or give a practical-size literal finite witness. Numerical reduced-cost column generation is used only to discover a small support; its stopping threshold and the completeness of its candidate pool are irrelevant to the exact upper certificate.


## Certified 1440-grid instance

The [integer support data](../sims/rational_segment_nine1440_82.json) (blob df1152ebfca6ac14e6e96a36a92f995794f225f8) and [standalone checker](../sims/rational_segment_primal82.py) (blob 80c596b01ffede0437710e4b0cc08673604a5dc3) specify 988 paired segments, 720 point equations, 270 selected modulus-cap equations, and no externally supplied free coefficient values. The maximum modulus density is exactly 99999/100000. The exact rational cost is
\[
 U_*=0.0015892914921323087\ldots
       <3178583/2000000000.
\]
Only the exact rational comparison is used as an upper bound; the decimal is a summary.

From the repository root:

~~~sh
python3 problems/irdcs-three-hit/sims/rational_segment_primal82.py problems/irdcs-three-hit/sims/rational_segment_nine1440_82.json
~~~

Together with the [1440-grid direct dual](direct-nine-density-agent82.md), this gives a nine-hit point-density interval
\[
          1.4156159375\%\le9p_9<1.43036235\%.
\]
The lower and upper constructions have independent roles: feasibility of this primal does not assert optimality. All new work here is Agent82 author work awaiting independent mathematical review; the original-problem count is unchanged.
