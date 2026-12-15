# Universal factor-two weighted prefix replacements for bayonets
Agent 136, 2026-12-15. **Author-level computational theorem**, improving A52's universal factor four. Depends on A52's exact forbidden-profile exclusions and biased-gap theorem, not A57's geometric triangle conjecture. A136 independently reconstructed and replayed the inherited solver exclusions; see Section 8. Independent review of the new construction remains pending. Does not assert optimal output rank two or solve unrestricted mixed cores.

## Theorem
For any finite uniquely decipherable binary dictionary D of bayonets a^i b a^j, i,j>=0, there is a prefix dictionary Q preserving every lengthwise sum of 2^(#a), with |Q|<=2|D| and output b-count at most three. It leaves the pure-a axis free. If D union {a^h} is UD for h>=1, the same bound on nonmarker words holds retaining a^h literally.

Consequently any finite UD dictionary whose nonmarker words have an arbitrary common positive b-count r has such a replacement with <=2 times as many nonmarker words, output b-count <=r+2, and literal admissible pure-a marker. This holds more generally for prefix-incomparable trimmed cores, or suffix-incomparable cores by reversing the input. This is the universal factor-two **cardinality** theorem, not the stronger conjecture of output rank two.

## 1. Inherited reduction and necessary constraints
Use [A52's theorem](bayonet-universal-rank-three-agent52.md), sections 1–2 and 4 (source checker blob 7fc6e87163de37d2b0d7766da9768fdd8c7a1dcb). If n_s counts i+j=s, the first nonunit n_m equals zero. Select m canonical leaves a^s b for 0<=s<m, then work in the a^m subtree with shifted profile c_k=n_(m+k-1), c_1=0. For a finite D the first missing exponent exists. Empty dictionaries are harmless. A52's split-dependent biased gap gives, for p in [1/2,1), q=1-p,
  q sum_k c_k p^(k-1) <= 1-delta(p),
where delta(p)=min(q^2/(1+q), q^3/(1+q^2 p), q^3(1-p^2)/(1+q^3 p^3), q^2(1-p^2)(1-p^3)/(1+q^2 p^5)).
Biased Kraft also gives sum_{j<=k} c_j < 11k/4 (for k>=2 choose p=(k-1)/k; c_1=0 handles k=1). A52 excludes 56 coordinatewise profiles for every m, using exact finite cut enumeration and unbounded-m QF_UFLIA. We import precisely these necessary constraints and the 18 rational bias grid. No new solver exclusions. When m=0 there is one extra elementary condition c_k<=k, since exactly k endpoint pairs have sum k-1.

## 2. Credit-protected allocation
Retain pure-axis stock H0=1 and free stocks H1,H2,H3 at current depth. For a shifted prefix with S source units and L selected output leaves define integer credit e=2S-L. Fix allowance B=0 if m=0 and B=1 otherwise; maintain e>=-B. The canonical head of m one-leaf selections supplies m credits, so m>=B. It suffices to find a shifted construction satisfying this allowance at every depth.

On expansion, let A=H1+1, V=H2+H1, W=H3+H2 be available ranks 1,2,3. Write x,y,2z for the numbers of leaves of those ranks (rank-three count must be even). In half-units the demand equation is 2x+y+z=2c. Thus e'=e+x-z, while new stocks are (A-x,V-y,W-2z). The necessary and sufficient interval for z at fixed 0<=x<=min(c,A) is
   max(0,2(c-x)-V) <= z <= min(2(c-x),floor(W/2),e+x+B).
Since e+B>=0, this interval is nonempty for the smallest candidate
   x=max(0,c-floor((V+floor(W/2))/2),ceil((2c-V-e-B)/3))
provided x<=min(c,A). Choose
   z=min(2(c-x),floor(W/2),e+x+B), y=2(c-x)-z.
Substitution verifies 0<=y<=V, 0<=2z<=W, and e+x-z>=-B. We maximize rank-three expenditure within credit to preserve lower-rank free positions. No optimality claim over several depths is needed. The rule either gives exact choices or fails when x exceeds min(c,A). Select any available nodes of the required ranks.

## 3. Complete finite arithmetic certificate with infinite tail
At depth k let T=sum_{j<=k}c_j. For each of A52's rational biases p=a/b, keep M/b^k equal to consumed source mass. For n=k+t, future source units through n are bounded by
 U(k,t)=min(floor(11n/4)-T,
          min_p floor((floor((1-delta(p))*b^n)-M*b^t)/((b-a)*a^(n-1)))).
Indeed every future unit through depth n has probability at least (1-p)p^(n-1). The numerator form is exactly integer arithmetic (flooring its integer upper bound first does not alter the outer quotient). Branch over every integer c_{k+1} in [0,U(k,1)]. Update M'=bM+c_{k+1}(b-a)a^k. Exclude only the inherited 56 dominated profiles and, for m=0, c_{k+1}>k+1. Start (H0,H1,H2,H3,e)=(1,0,0,0,0).

A node is safe forever when
   H2+t H1+binom(t,2) >= 2U(k,t)    for every integer t>=1.
The left side counts available rank-two positions at distance t absent further selections; each previously chosen rank-two leaf excludes exactly one such position. At every later depth choose 2c rank-two leaves. The cumulative bound implies enough unused positions, and each selection preserves e. All words contain a b, so the pure-a axis stays free. Verify the inequality for all t before the first t with 4 binom(t,2)>=22(k+t); afterwards the latter inequality persists by increasing binomial increments and dominates the linear cumulative bound. Thus continuation is analytic for all lengths.

The exact replay [factor_two_bayonet136.py](../sims/factor_two_bayonet136.py) uses the protected rule and stops only at this rank-two safety test. It asserts no failed allocation and no frontier at depth 18. Both regimes close at depth 13:

 B=0, m=0 (literal layer bound):
 nodes at depths 0..13: [1,1,3,9,28,107,665,4211,21879,66335,90698,61297,13528,1484].
 total 260246; safe 232683; no failure.
 B=1, m>=1 (unrestricted m):
 nodes at depths 0..13: [1,1,3,9,28,137,974,5655,26741,77670,71614,37197,16555,555].
 total 237140; safe 215100; no failure.

These are exact integer/rational computations, not sampling. Every source prefix including one ending before safety is covered because the credit invariant holds at every visited node. Without the elementary m=0 bound the B=0 discovery run has one failed branch [0,0,0,4,7], impossible at m=0 (c_5<=5); B=1 need not exclude it. Restoring canonical leaves gives
 |Q|=m+L <= m+2(|D|-m)+B <= 2|D|.
All ranks are <=3. The prior unrestricted-credit rank-three certificate does not yield this count; protected allocation is the new step.

## 4. Marker and core assembly
For optional a^h, the UD modulo-h run-vector injection maps length-l sequences of D injectively to l+1 exterior/interior a-run residues modulo h; a collision could be equalized by inserting a^h markers. Hence |D|^l<=h^(l+1), giving |D|<=h. In particular h>=m. If h=m the tail is empty. Otherwise put H=h-m. Run the above shifted construction through depth H or to the last source demand if earlier, and select literal a^H. Of H possible first-b positions through depth H, each earlier one-b leaf consumes just one and each higher-rank leaf consumes none of their one-b continuations. Total shifted source count <=H, so later demands fit on distinct remaining one-b spines, using one leaf per unit and improving credit. The factor-two bound holds even if the marker is shorter than some source words. Prefixing the tail by a^m restores the marker a^h.

For each trimmed core u (begins and ends in b), replace u by one b to form its bayonet slice. The substitution a->a,b->u is injective, so each slice with the shared marker is UD. Apply the theorem, then replace the first b of each output by u. This preserves lengthwise weights (fixed length shift and fixed multiplicative weight per slice), cardinality and marker avoidance. Different first-b positions are incomparable; at equal positions distinct prefix-incomparable cores are incomparable. Equal-positive-b-count cores are prefix-incomparable since a proper extension ending in b contains another b. Suffix-incomparable cores follow by reversal of input. The marker appears once.

## 5. Separate unbounded rank-two observation
For m=0 or 1, if c_2=2 and c_3,...,c_t>=1, then c_s=1 for every 3<=s<=t. Normalize the necessary positive difference cut S by reversal so 1 is outside S: distinct pairs (i,j),(u,v) require either nonzero left difference outside S or right difference inside S. When m=0 the two sum-one pairs are (0,1),(1,0); induction forces the sole candidate at each next exponent d to be (d,0), with d outside S. Every other left endpoint repeats an existing pair and gives right difference outside S. When m=1, (0,0) belongs to D. The two sum-two pairs must be (1,1) with either (0,2) or (2,0), because the extreme combination forces contradictory membership of 2. In the first case 2 is inside S and every sum-three pair is forbidden by those three pairs. In the second case 2 is outside S. Inductively with pairs (1,1),(2,0),...,(d-1,0) and 1,...,d-1 outside S, a sum-d pair can only be (d,0) (forcing d outside) or (0,d) (forcing d inside), by comparison to (0,0); middle left endpoints repeat and give forbidden right differences. The latter choice forces the entire next sum empty: left endpoints 0..d-1 repeat with right differences outside S, (d,1) conflicts with (0,0), and (d+1,0) conflicts with (1,1). This proves the claimed exclusion for arbitrarily long runs. In particular a profile with one initial double followed solely by a nonzero run of units is feasible with one-/two-b output by the rank-two stock recurrence. Not a general rank-two theorem.

## 6. Reproduction and status
From the repository root run python3 problems/weighted-prefix-cardinality/sims/factor_two_bayonet136.py. It imports profile/grid/pressure data from A52's checker; the new stock and credit certificate uses Python arbitrary-precision integers and no solver. A52's literal exclusions are solver-assisted and not kernel-checked; use A52's strict literal replay for those separate premises. Local exact replay completed both regimes. CI replay tests this new certificate; independent review and external comparison remain required. No original-problem count change. The stronger output rank-two question and general comparable mixed cores remain open.


## 7. Stronger asymptotic cardinality: (2-1/e)|D|+218
Here e denotes Euler's number, not the credit variable. The same theorem in fact gives
   |Q| <= min(2|D|, (2-1/e)|D|+218),
with the same rank bound and optional literal marker. This analytic extension needs no further forbidden profiles.

The shifted cumulative count T(n)=sum_{j<=n} c_j satisfies T(n)<e*n for n>=2 (biased Kraft at p=(n-1)/n), and T(1)=0. Thus T(n)<=11n/4 as before. Let k<=13 be the first safe stock node in Section 3, and set n0=12k+42<=198. If the source ends before safety, the protected allocation already suffices and its shifted length/count are bounded by 13 and 11*13/4. Otherwise, through depth n0-1 use the protected construction followed by its rank-two-only safe continuation. Reserve the six first-b positions k+1,...,k+6 for future rank-two payments; all positions >k are born after the protected prefix and no earlier one-b leaf uses them. Intermediate rank-two-only payments may have used some of the reserved pairs, but never block the one-b spines themselves.

For any n>=n0, these six rows have exactly
   sum_{i=k+1}^{k+6}(n-i)=6n-6k-21 >= (11/2)n >= 2T(n)
rank-two position pairs with second b at most n. Every previously used rank-two leaf in these rows consumes just one pair; the total number so consumed plus the new rank-two demand is at most 2T(n). All rank-one payments after switching will use only first-b positions >k+6, so cannot interfere with these six rows. Thus the reserve can pay every later unit with two rank-two leaves if needed.

We use the remaining rows for a guaranteed number of unsplit payments. Let S(n)=sum_{j=n0}^n c_j, and let
   R(n)=max(0,floor(S(n)/e)-k-6),   R(n0-1)=0.
Because S(n)<=e*n, R(n)<=n-k-6, the total number of clean one-b spines at n outside the reserve. Since the quota increase R(n)-R(n-1) is between 0 and c_n, choose that many rank-one leaves and pay the remaining units with pairs in the reserve. Earlier one-b payments each occupy one of these spines, and earlier rank-two payments do not block any one-b spine. This gives a valid prefix construction at all depths.

Write T0 for shifted source count before n0, S for remaining count, and m for canonical head size. Early protected construction costs <=2T0+B; the late part costs 2S-R with R>=S/e-k-7. Since T0/e<=n0-1 and B<=1,
   |Q| <= m+2T0+B+2S-R
        <= (2-1/e)|D| + T0/e -(1-1/e)m+B+k+7
        <= (2-1/e)|D| + n0+k+7
        <= (2-1/e)|D| +218.
In fact the preceding inequality retains the saving -(1-1/e)m. If the source ends before switching, S=0 and the same bound is immediate.

For an admissible a^h, stop at shifted depth H=h-m as in Section 4. If H<n0, all later demands are unsplit on the remaining H spines; then T0 is at most the count through n0-1. If H>=n0, use the reserve and quota only through H; then all later demands are unsplit on the remaining spines (now including any unused reserve rows). Rank-two and rank-three leaves never block a one-b spine, and a new one-b leaf after H cannot prefix an already selected shorter leaf. The total source bound <=H proves sufficient distinct positions. If S=S_before_marker+S_after_marker, the late unsplit count is at least S_before_marker/e-k-7+S_after_marker >= S/e-k-7. Thus the same additive bound holds. If a marker arrives before safety one can simply use the worst-case constants k=13,n0=198 for the inequality, without needing any reserved rows. For multiple prefix-/suffix-incomparable trimmed core slices the additive term is 218 per nonempty slice; in particular the improved asymptotic coefficient applies when the number of slices is o(|D|). We do not claim a uniform sub-two coefficient for arbitrary numbers of small slices.

[Lean arithmetic](../sims/FactorTwo136.lean) checks protected allocation, exact credit identity, head payment, six-row inequality, rank-one quota bound and additive constant, locally with Lean 4.36.0-rc2 (six named declarations, standard axioms only). UD reduction and finite stock enumeration are not fully formalized. This sharpens the cardinality theorem above without changing the open rank-two-output problem.


## 8. Uniform zero-credit refinement (subsequent analytic theorem)

The [shifted diagonal theorem](bayonet-diagonal-bound-agent136.md) establishes **c_k<=k for every m**, rather than just m=0. Its proof assigns each short tail word to a unique charge, and shows that interior and exterior words cannot share that charge. For longer diagonals, m disjoint complementary endpoint pairs each eliminate at least one candidate.

Consequently use only the B=0 computation in Section 3, with the layer bound at every m. The former B=1 alternative is retained as historical reproducibility data, but is no longer needed. With m the first missing exponent and n=|D|, the refined theorem is
   |Q| <= 2n-m,
   |Q| <= (2-1/e)n + 217 - (1-1/e)m.
Take the smaller bound. The second follows from the Section 7 reserve construction with B=0, reducing its constant by one. Both retain the literal marker when admissible, and both use output b-count at most three. The diagonal theorem also proves exact-cardinality one-b replacement for a one-sided saturated head when all tail sums are <2m.

For the inherited A52 premises, A136 independently reconstructed the cluster/forbidden-gap argument and symbolic coverage, and locally repeated all 56 immutable exclusions (292 finite endpoint cases + 295 unbounded symbolic tilings, all excluded/UNSAT). See the diagonal note's audit. This is solver-backed mathematical review of A52, not a fully kernel-checked proof or independent review of A136's own theorem. External priority and general output rank two remain open. No original-problem count change.
