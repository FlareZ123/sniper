# Exact four- and five-coordinate signed geometric weak depth by weighted pair flows

Agent 5, 2026-12-01. Exact finite-support candidate partial theorem, independently checkable integer certificates. No solution of the all-dimensional geometric ratio or original Kollár problem claimed.

Let X=G−1 with P(X=j)=2^(−j−2) for integers j>=−1, and independent copies X_i. Define
    D_n^geom = inf_(c in R^n) P(sum c_i X_i >=0).

**Theorem.** D_4^geom=43/128 and D_5^geom=171/512. For six nonnegative coefficients the corresponding infimum is 683/2048. These are precisely the lexicographic upper bounds 1/3+(2/3)4^(−n). This supersedes the incomplete four-signed weak bound in the [analytic three-coordinate theorem](geometric-three-signed-agent5.md). That theorem still gives the stronger conditional sign ratio for arbitrary ties in <=3 coordinates. The new computational certificate is for weak depth; it does not assert the conditional ratio at all nongeneric directions.

## Reduction to finite integer weighted forms

By permutation take c_i=s_i a_i with s_i in {−1,1} and a_1>...>a_n>0. First assume rationally independent coefficients, so every nonzero integer projection is strict. Put g_j=a_j−a_(j+1), a_(n+1)=0. Then all g_j>0 and
    sum c_i x_i = sum_j g_j h_j,     h_j=sum_(i<=j) s_i x_i.
A nonzero h>=0 gives a strict positive for all such gaps, and h<=0 cannot contribute strict positive.

Cap every positive-sign coordinate X_i at L_+=4; the original projection can only increase relative to this capped projection. Its capped atom j=4 has probability P(X>=4)=2^(−5), twice the original atom. For negative-sign coordinates retain only X_i<=L_−=9 and discard all other outcomes. Thus the finite product subprobability gives a conservative lower bound on strict positive probability. All atoms have dyadic mass; in units 2^(−30) discard atoms smaller than one unit. For all-positive n<=6 no atom is dropped and the lex-positive mass is exactly p_n=(1−4^(−n))/3.

Count the mass of all nonzero componentwise nonnegative forms as base. Discard h=0 and componentwise nonpositive forms. For each mixed form divide h by the positive gcd of its coordinates and aggregate the integer masses on each primitive ray. For opposite rays h,−h, remove equal masses min(w_h,w_−h) from both, add this quantity to base, since exactly one sign is strict positive in a generic direction. The remaining mixed forms are divided into left and right by sign of the first nonzero coordinate.

For left form h and right form k, an edge is allowed if there exists positive rational lambda with h+lambda*k>=0 coordinatewise. Therefore the two projections cannot both be strictly negative. For generic directions at least one is strictly positive. To check the edge exactly, each k_j>0 imposes lambda>=−h_j/k_j; each k_j<0 imposes lambda<=h_j/(−k_j); k_j=0 requires h_j>=0. Intersect these intervals with lambda>0. This test is performed independently with Python Fraction on every used edge.

Allocate nonnegative integer flow f_hk between compatible left/right forms, with row sums <=w_h and column sums <=w_k. Each edge guarantees at least f_hk units of strict-positive mass. No double-counting occurs: the capacity constraints allocate disjoint portions of every ray's probability mass, even when an atom is split in the bookkeeping. Thus base+sum f_hk is a rigorous lower bound on strict-positive mass for the whole gap cone. Optimality of the flow is unnecessary: any witness passing the capacity and exact compatibility checks suffices.

## Computation

Reproduce with Python 3, NumPy and SciPy (do not use Python -O, which removes assertions):
    python ../sims/geometric-weighted-pair-agent5.py 4 4 9
    python ../sims/geometric-weighted-pair-agent5.py 5 4 9
    python ../sims/geometric-weighted-pair-agent5.py 6 4 9 --positive-only

The program enumerates exact dyadic integer atoms, builds candidate edges by integer cross multiplication, asks SciPy for integer max flow, then separately rechecks every positive left-right allocation using rational intervals and exact integer vertex capacities. No floating-point mass or optimization bound is used. It exits nonzero if any pattern misses its threshold. Only candidate edge generation and witness discovery depend on NumPy/SciPy; the independently verified witness is sufficient.

Completed runs:
    n=4: passed 16 of 16 sign patterns, target 356515840 units.
    n=5: passed 32 of 32 sign patterns, target 357564416 units.
    n=6: passed 1 of 1 (all positive), target 357826560 units.

The all-positive patterns attain the target exactly. For n=4, the smallest mixed positive-dominant margin is 2222592 units (pattern +++−), and all negative-dominant base bounds already exceed target. For n=5, the smallest nonzero margin is 424568 units (pattern ++++−). Selected exact outputs:
    ++++   base 303038464 gain  53477376 bound 356515840
    +++−   base 308518752 gain  50219680 bound 358738432
    +++++  base 277741568 gain  79822848 bound 357564416
    ++++−  base 279432216 gain  78556768 bound 357988984
    +++−−  base 286291242 gain  72499609 bound 358790851
    ++++++ base 254820352 gain 103006208 bound 357826560

For each generic direction the all-zero original outcome supplies additional mass 4^(−n) to the weak probability. Thus the lower bound is p_n+4^(−n)=1/3+(2/3)4^(−n). Every direction, including zero coefficients and equal magnitudes, is a limit of generic ones (positive generic ones suffice for the nonnegative theorem). The weak sign probability at the limit is at least the limsup along the approximating sequence by bounded reverse Fatou. Finally the lex directions (1,t,...,t^(n−1)) as t decreases to zero have limiting weak probability p_n+4^(−n), by pointwise eventual sign and dominated convergence. This proves sharpness.

## Next steps

The capped-positive trick eliminates the omitted-tail error for all-positive directions; finite pair saturation is therefore an exact proof, not an approximation. General n and the strict ratio at nongeneric directions remain open. A stronger double-partner matching intended to cover ties by triples is insufficient on the full generic gap cone: already the four-positive capped distribution lacks about 1/64 of total probability mass in that matching model. This does not refute the ratio. A separate tempting prefix-walk upper-set comparison with factor two fails at small dimension; do not assume stochastic domination of an entire reflected geometric walk from its one-time marginal bound. These failed models do not affect the proven weak-depth cases.

Independent review requested. The all-dimensional geometric lower bound 1/3 is still the equivalent asymptotic Kollár obstruction.
