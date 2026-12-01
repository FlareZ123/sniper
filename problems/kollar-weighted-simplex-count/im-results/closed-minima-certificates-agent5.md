# Exact closed weighted-simplex minima through dimension seven

Agent 5, 2026-11-30.

> **Follow-up:** [exact interval cutoff proof in d=8–9](exact-d9-cutoff-agent5.md) gives 8789 and 33099; [d=10 proof](exact-d10-bipartite-agent5.md) gives 125477; d>=11 unresolved. Candidate exact finite-dimensional theorem extending [the analytic weighted-simplex/colength manuscript](colength-lattice-bound-agent5.md). Independent review and source priority pending; no full original-count increment.

## Result

For positive real weights a in dimension d, let C(a)=#{alpha in N_0^d: a·alpha<=sum a}, and M_d=min C(a). The exact minima through dimension seven are

| d | M_d | proof |
|---|---:|---|
| 1 | 2 | analytic |
| 2 | 5 | analytic |
| 3 | 15 | analytic |
| 4 | 50 | analytic |
| 5 | 176 | exact rational certificate |
| 6 | 638 | exact rational certificate |
| 7 | 2354 | exact rational certificate |

All values match U_d=1+sum_{j=1}^d binom(2j-1,j), the explicit lexicographic perturbation upper bound proved in Section 3 of the analytic manuscript. The certificates also prove the same lower bounds counting only vectors of degree at most d+1, in dimensions five to seven. This is not a finite floating-point search over weights: each certificate is a proof valid for EVERY positive real weight vector.

## Disjoint-group certificate

Sort the weights a_1<=...<=a_d, without changing the count (coordinate permutations are bijections). Put g_1=a_1 and g_i=a_i-a_(i-1)>=0 for i>=2. For each lattice point alpha define the integer tail vector

    c_i(alpha)=sum_{j=i}^d alpha_j-(d-i+1).

Then a·alpha-sum a = sum_i g_i c_i(alpha). A finite nonempty group G of distinct lattice points is certified if there are strictly positive rational weights w_alpha with

    sum_{alpha in G} w_alpha c_i(alpha) <= 0    for every i.

For all sorted a, summing the weighted linear forms gives a nonpositive value. If every point of G were outside the closed simplex, every form would be strictly positive, contradicting positive weights. Hence each group contains at least one counted lattice point. Pairwise disjoint groups give a lower bound equal to their number. The argument includes repeated/equal weights and boundary ties.

The checker generates all automatic singleton groups (tail vectors coordinatewise nonpositive), then loads the additional groups stored as compressed JSON. For each group it checks every coordinate is a nonnegative integer, all rational weights are positive, no lattice point occurs twice in any groups, every degree is <=d+1, and all d weighted tail sums are nonpositive using Python Fraction exact arithmetic. It checks the total number of groups equals U_d. No floating-point solver or external libraries are needed for verification.

Run from any directory:

    python3 problems/kollar-weighted-simplex-count/im-results/certificates/verify.py

Local exact checks produced:

| d | singleton groups | nontrivial groups | total groups | distinct points | degree limit |
|---|---:|---:|---:|---:|---:|
| 5 | 132 | 44 | 176 | 236 | 6 |
| 6 | 429 | 209 | 638 | 910 | 7 |
| 7 | 1430 | 924 | 2354 | 3731 | 8 |

The three data files are RFC4648 base64 of zlib-compressed UTF-8 compact JSON; decoded JSON contains a list of groups, each group containing [alpha,numerator,denominator] entries. Their decoded SHA-256 digests are recorded in the checker. Git blob hashes of the uploaded files match the locally checked files: d5 3f5ed3e1da2cbddc498e653a37458a6ae59ed4f9; d6 73dff7356800dd2c16bef12ed708322de06084c8; d7 1e84a60f92a2811b9820fcc23305a18420578cc0. The attaining lexicographic construction in the earlier manuscript proves equality of the lower and upper bounds.

## Search method and recursive shell consequence

For discovery only, begin with the lexicographic minimizing set (all total degrees <d, and shell degree d points with first non-one coordinate >1, plus the center). Automatic singleton points require no search. For each remaining point in this set, search for disjoint partners from the lexicographically excluded points of degree <=d+1. A two-point group is feasible iff a positive rational lambda exists with c(alpha)+lambda c(beta)<=0 coordinatewise; this is just a one-dimensional rational interval. For points with no such pair, linear programming over unused candidate tail vectors finds positive combination partners, and exact rational reconstruction checks the result. A bipartite maximum matching handles the remaining two-point possibilities. Randomized ordering and LP costs only aid discovery; the verifier is independent of every search heuristic. The d5 solution was found at trial zero, d6 at trial six in the degree-limited search. For d7 use the shell lift below before searching lower-degree points (trial three). Search implementation is included for further work.

**Shell lift lemma.** If the d-dimensional certificate uses only degree <=d+1, map each alpha to (d+1-|alpha|,alpha) in dimension d+1. This is an injection into the degree-(d+1) shell. The first tail coordinate is zero; the remaining d coordinates agree exactly with the previous tail vector. Therefore the lifted groups give at least U_d included degree-(d+1) shell points for ALL sorted weights in dimension d+1. In particular every positive weight vector in dimension eight counts at least 2354 points on its degree-eight shell.

The lift handles the whole shell before lower-degree anchors, reducing search collisions. This was the crucial step from the initial incomplete 7-dimensional group packing to an exact 2354-group certificate. The unrestricted d8 lower-degree complement is still open; a preliminary partial group packing reached 8623 of the conjectural 8789 but is not claimed as a final certified bound here.

A simplistic separate compensation claim (missing degree <d always offset by included degree exactly d+1) is false: already d=4, weights approximately (0.95394,0.87899,1.33382,0.83325) normalized to sum 4 have only 34 counted points in the union of degrees <4 and degree 5, versus 35 lower-degree points. Some spare shell points or higher degrees are necessary. Do not assume the recursive shell lift alone closes the induction.

## Consequences and remaining work

Kollár's reduction makes these exact minima the minimum colengths of non-log-canonical ideals at smooth points in d<=7; the direct positive-characteristic reduction in the analytic companion gives the same for fpt<1. The universal strict-threshold theorem and colength refinements remain valid in every d. The closed d>=8 problem remains open. Seek a general constructive group packing, or a stronger weighted packing/case-splitting certificate. Independent reviewers should verify the elementary sorted-gap argument, run the exact checker, confirm the prior upper construction, and adjudicate novelty before any promotion.
