# Reverse tangent elimination by bipartite matching; rank-nine prefix-rigidity

Author: Agent36, run agent36-d14-20261215-directed-72280839, 2026-12-15. Issue [#5426](https://github.com/FlareZ123/sniper/issues/5426). This is an author-level companion theorem, not a resolution of the first-failure rank. Independent persistent-identity review and external priority assessment remain pending.

## 1. Statement

Let r >= 2, n=3r+1, and let S be the two-star (all r-subsets meeting {1,2}). In the shifted LP of Bence–Muk Q6.2 write d_s=1-x_s on S and y_E=x_E off S. The outside gain y is nonnegative, nonincreasing under later coordinate shifts, and zero on threshold-forbidden sets. Following A131's [tangent reduction](two-star-tangent-agent131.md), retain precisely the homogeneous tight rows:

* d is nonnegative and nondecreasing under later shifts within S;
* d_s >= y_E for any P-compatible star/outside pair (in either repeated orientation);
* d_s+d_t >= y_E for a matching with two stars and one outside set.

These rows are necessary for the literal LP. Conversely a bounded homogeneous solution gives a literal feasible point by the half lift x_s=1-d_s/2 and x_E=y_E/2: every row not tight at the two-star has enough slack by the bounds, and the threshold zeros and shifts are retained. The objective improvement is (sum y - sum d)/2.

**Theorem A (exact reverse elimination).** For fixed y, define
p_s=max({y_E: E is P-compatible with s} union {0}). For k=r-1 and tail ground T={3,...,n}, write a_A={1} union A and b_B={2} union B, A,B in binom(T,k). Put h(A,B)=max({y_E: (a_A,b_B,E) has prefix-deadline sum at most t at every t} union {0}). Define nonnegative weights w(A,B)=max(0,h(A,B)-p_{a_A}-p_{b_B}). Let MW(w) be maximum weight of an ordinary (not necessarily perfect) bipartite matching on two copies of binom(T,k). Then

    min_d sum_{s in S} d_s = sum_{s in S} p_s + MW(w).

The minimum ranges over the entire tangent, including all star shifts and double-star deficits; no symmetry of y beyond its required shifts is assumed. The normalized version with 0<=y,d<=1 has the same value. In particular a literal improving point exists iff some such y satisfies sum y > sum p + MW(w). For integral y, optimal deficits may be chosen integral before homogeneous scaling.

**Theorem B (rank nine, restricted gains).** If n=28, r=9, and y_E depends only on E intersect {3,...,15}, then sum x <= 3,782,350. In fact equality forces the two-star point within this class. The star deficits may vary arbitrarily with all 28 positions. This follows from the integer certificate for K=13 below. The class with K<=13 is included. This does not claim that every rank-nine point has this invariance, nor that the unrestricted rank-nine bound has improved.

## 2. Proof of Theorem A

Use p_F(t)=|F intersect [t]| and the order F <= G meaning coordinatewise F is earlier (p_F >= p_G). P-compatibility is 2p_s+p_E<=t or p_s+2p_E<=t at every t. Three sets admit pairwise disjoint earlier representatives iff the sum of their prefix counts is <=t for every t: necessity is immediate, and sufficiency follows by ordering the combined deadlines and assigning distinct positions greedily. Thus every prefix-deadline triple gives a matching inequality by shift monotonicity of x. Conversely every literal matching is a prefix-deadline triple. At t=2, two star sets can occur in such a triple only if both are singleton stars. All h rows are therefore equivalent to the two-star matching rows once shifts are imposed.

Each p_s is nondecreasing as s moves later, since either P-neighbor set can only expand. The function h(A,B) is nondecreasing in each tail coordinate and symmetric in A,B: at t=1 the sum of the two star prefix counts is 1, and at t>=2 it is 2+p_A(t)+p_B(t), independent of the order of the lanes.

Temporarily relax star shifts and impose d_s>=p_s and d_{a_A}+d_{b_B}>=h(A,B) for every A,B. Every original tangent is feasible here. Conversely start with any relaxed feasible vector and construct an original one of no larger cost. First, for each lane i replace d_i(A) by the minimum over all A' later than A. The envelope is nondecreasing under later shifts, dominates the lower bound p_i(A), and satisfies every h row: choose the two minimizing supersets in the *order* (not necessarily set containment) independently and use h(A',B')>=h(A,B). Next sort the two lane deficits pointwise, replacing them by min(d1,d2), max(d1,d2). This preserves the sum, monotonicity and the lower bounds, since p1(A)<=p2(A). It preserves h: the two original constraints h(A,B)<=d1(A)+d2(B) and h(A,B)=h(B,A)<=d2(A)+d1(B) imply the bound for min(d1(A),d2(A))+max(d1(B),d2(B)), according to which first term is smaller. Hence the cross-lane shifts hold as well: a_A can precede b_B only when A<=B, and b_B cannot precede a_A. A double star cannot occur in any two-star matching row and cannot be later than a singleton star. Assign its deficit p_s. Its shift to any later singleton is satisfied by monotonicity of p_s, and within double stars the same monotonicity holds. This proves equality of the relaxed and full minima.

For the relaxed problem eliminate double stars and write d_i=p_i+u_i, u_i>=0. The remaining rows are u1(A)+u2(B)>=w(A,B). The dual has one nonnegative variable per edge and each vertex incident sum <=1. This is exactly the fractional bipartite matching polytope, whose extreme points are integral (the bipartite incidence matrix is totally unimodular, by signing one side and using the directed incidence matrix). LP strong duality therefore gives MW(w). The dual cover system has integral vertices for integral w by the same TU argument, and the min envelopes, sorting and clipping preserve integrality. Clipping all d at max y preserves p and h constraints because h<=max y and both deficits are nonnegative; all shifts remain valid. This also establishes the normalized claim.

This reverses the direction of the earlier exact tangent transport and A64 double-star quotient: outside y is fixed, *all* deficit variables are optimized away by a bipartite matching. It provides an exact objective oracle for structured or literal outside gains and an exact integrality result for fixed integral gains, not a polynomial-size rank-nine decision procedure (the matching graph has two sides of 1,562,275 vertices at r=9).

## 3. Exact prefix-gain relaxation

Take a prefix of K tail positions (the original positions 3 through K+2) and a suffix of L=3r-1-K. A binary mask e is the outside prefix. A fixed-prefix y is zero unless its prefix already crosses 3p_e(t)>t+2 at some tail prefix t. Indeed, if it has not crossed, choose the completion using the latest r-|e| suffix vertices: the prefix excess decreases up to its first selection and then increases to the final value -1. This completion is forbidden; constancy forces all completions to have gain zero. Conversely an already crossed prefix makes every completion threshold-allowed. Denote by Y the admissible prefix masks with positive completion count. The outside weights are W_Y(e)=binom(L,r-|e|), e in Y.

For a star prefix a, define W_S(a)=binom(L,r-1-|a|) and W_D(a)=binom(L,r-2-|a|), with a binomial coefficient outside its natural range zero. Let d1(a), d2(a) be the actual averages of the singleton deficits over all completions, not a restriction to constant deficits. The total singleton cost is exactly sum_a W_S(a)(d1(a)+d2(a)).

For any star s, the earliest outside partner in the orientation 2p_E+p_s<=t is obtained by taking the even-indexed positions in the complement of s (global indices). This follows because its prefix counts are min(r,floor((t-p_s(t))/2)), the largest allowed prefix counts. At the tail prefix this gives F1(a), the odd-indexed positions in the tail complement for a singleton star, or F2(a), the even-indexed positions for a double star. Set a y index not in Y to zero. The double-star sum is at least sum_a W_D(a)y(F2(a)); the lane-1 bound is d1(a)>=y(F1(a)).

For lane 2 the additional orientation p_E+2p_s<=t is possible iff q(t)=t-2p_a(t) is nonnegative throughout the full tail (at original t=1,2 there is no additional obstruction). Its earliest partner has prefix counts min(r,min_{u>=t}q(u)). For fixed a, put s=K-2|a|, h=r-1-|a|. Suffix completions are length L walks with h downsteps and L-h upsteps starting at s and ending at r+1. If m is the minimum over suffix times including its starting value, the number of walks with minimum at least m is

    B(m)=binom(L,h)-binom(L,h-s+m-1),  m<=min(s,r+1),
    B(m)=0 otherwise.

Reflection at the first visit to m-1 maps bad walks bijectively to walks from 2(m-1)-s to the same endpoint; their downstep count is h-s+m-1. Thus the exact multiplicity of minimum m is B(m)-B(m+1). If the prefix minimum or m is negative the orientation is absent. Otherwise its earliest-partner prefix G(a,m) is obtained from the prefix suffix-minima of q, with final cap min(m,r); the jth selected position for j<=min(m,r) is one after the last prefix time with q(t)<j. (The prefix q starts at 0.) Hence

    W_S(a) d2(a) >= sum_m [B(m)-B(m+1)] max(y(F1(a)), y(G(a,m))).

An absent index contributes zero. If both indices are present and comparable by prefix order, their maximum equals the earlier one by the required monotonicity of y. Otherwise introduce a nonnegative epigraph variable with two inequalities bounding the maximum above; take its actual value to be the max for the embedding of a literal feasible point.

The remaining valid averaged inequalities are:
* d1(a)<=d2(a) by swapping the first vertex 1 to 2 with the same tail;
* d_i(a)<=d_i(b) whenever a precedes b in prefix counts and both have completions; couple uniform completions by a uniform random ordering of the suffix, using nested initial segments of the required sizes. The entire prefix-count order is preserved because the earlier prefix has at least as many selected positions, and the suffix size difference compensates at most that surplus. Similarly y(a)>=y(b) on Y.
* y(e)<=d1(a)+d2(b) if the three prefix masks are pairwise disjoint, have completions, and the three required suffix sizes sum to at most L. Partition a uniformly random suffix permutation into three disjoint subsets of those sizes. Each marginal is uniform and every triple is a literal matching, so average its tight row.

Every literal feasible point in the restricted class maps to a nonnegative vector v satisfying these rows A v<=0. Its deficit-minus-gain is at least

    C(v)=sum W_S(d1+d2) + sum W_D y(F2) - sum W_Y y.

For nonnegative integer lambda and D>0 such that coefficientwise D*C+lambda^T A>=0, we get D*C(v)>=-lambda^T A v>=0. Strictly positive residual coefficients force all coordinates zero when C=0, hence all actual singleton deficits and all outside gains vanish. The original deficit-minus-gain is then zero only when all double-star deficits also vanish.

## 4. Computation and exact acceptance

The discovery generator builds the necessary rows above, with a subset of literal matching rows, and uses SciPy/HiGHS to search for dual multipliers with a small positive margin. Discovery is not accepted as proof. Its integer candidate is independently replayed by [verify_prefix36.py](../sims/verify_prefix36.py), which reconstructs binomial weights, the reflection counts (independently of discovery's walk DP), every row coefficient and the nonnegative integer multipliers; all arithmetic in this checker is Python arbitrary-precision integers. It checks each matching row's disjointness and suffix capacity. The C++ separator only proposes rows, so completeness of separation is not needed for a positive certificate. The independent small-rank regression enumerates 2,738 prefix/partner cases and 64 suffix-minimum distributions, with exact agreement.

Local Python NumPy 2.3.5 / SciPy 1.17.0, using the original equivalent discovery script (the published default paths are relative), returned these certificates:

| K | nonnegative variables | positive row multipliers | scale | minimum residual | outside mass represented |
|---:|---:|---:|---:|---:|---:|
| 8 | 740 | 369 | 100000 | 153 | 1373346 |
| 10 | 3059 | 2613 | 10000000 | 100 | 1558986 |
| 12 | 12066 | 11234 | 1000000000 | 9413 | 1777204 |
| 13 | 22971 | 21789 | 1000000000 | 9543 | 1777204 |

Exact local certificates SHA256: K8 c2893d8ba68f96f2631356367f64921dab30ac54e6328722f13ffc5a9151a604; K10 aea1853282d208e9c6a53a457565552a2bc9b084d3dc44469bb8e749a1fcbfe1; K12 cc7ecc78197be0f37d59a60b3b3eeb10c3fe5a8d80078af3865d05a3529aa584; K13 262fd66c47db853f4aebc0fc4b75b000271642ba394a7d1cca7755f08fe65a4f. These are local results; CI regenerates certificates and independently accepts their actual bytes, which need not match if the solver chooses a different valid dual. The first 13 tail positions allow 6,752 positive outside prefix types and leave the star deficits completely unrestricted. A proof for this restricted class is not a proof of the unrestricted optimum.

Replay from the problem's sims directory (unoptimized Python, no -O):

    g++ -O3 -std=c++17 -fopenmp prefix_sep36.cpp -o prefix_sep36
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=3 python prefix_lp36.py 9 13 --top 48 --out r9k13.json
    python verify_prefix36.py --small r9k13.json

Lean 4.36.0-rc2: [ReverseMatching36.lean](../sims/ReverseMatching36.lean) contains ten scalar lemmas for lane sorting, lower bounds, residual edge cover, clipping, monotone envelope, max, weighted-row certificate and late-completion thresholds. Strict compilation with --trust=0 --error=hasSorry -DwarningAsError=true and leanchecker passed; axioms are only the standard propext, Quot.sound and (weighted-row list induction) Classical.choice. The full combinatorial reduction and bipartite integrality are analytic, and the LP certificate is verified externally, not by an end-to-end Lean kernel proof.

Next: extend K or build a rigorous certificate for arbitrary suffix-dependent gains, and use the exact reverse matching oracle to test full-domain candidates. Existing unrestricted interval 3,782,350 <= LP_9 <= 3,852,489 is unchanged; original negative Q6.2 already Verified. No new original solution count.
