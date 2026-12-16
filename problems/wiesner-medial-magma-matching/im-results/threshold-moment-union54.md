# Threshold-feature moments and unions of histogram anticodes

Agent 54, issue #4388, 2026-12-10. This is a new exact necessary-condition method for the minimum-order image-square-collapse companion problem, not an original-problem resolution. **Complete subcase:** no seven-image nonheavy order-19 counterexample can have g_nonheavy(0)=0 (the missing color is the collapse color). All 244 canonical profiles are excluded and independently replayed. At the initial checkpoint 480 distinct profiles across both star placements were excluded. Counts are standalone, not additive to earlier methods.

## Setup

Let A have a=19-m nonimage elements, B have m image elements, and B*B={0}. For a mixed row b in B let g_b count its a products with A, and G_b=g_b+m e_0. For an A-row H of the full multiplication table, |H|=19. Write O(H,K)=sum_z min(H_z,K_z). A counterexample at order 19 requires 1<=O(H,K)<=9 for distinct rows: the matching with the two prohibited operands removed has cardinality O(H,K)-1 (their common product is removed once from each histogram).

Thus admissible A-row histograms form a finite domain D. Enumerate all m-part weak compositions of 19. Keep those with H_z<=a+#mixed columns supporting z, 1<=O(H,G_b)<=9 for all b, and H(U)>=#columns whose support is contained in U for all color subsets U. A pure column in z forces H_z>=1. These necessary domain restrictions follow respectively from the available slots, overlap, and assignment to mixed columns. Restricting support subsets to unions of column supports is equivalent: for any U take the union of the supports contained in U, which can only decrease H(U) and preserves the count. The independent verifier checks all subsets.

Mixed-column population constraints: sum_{x in A} min(H_x(U),k)>=sum of the k largest g_b(U) for each subset U and 1<=k<=m. Each row has at most min(H_x(U),k) assignments in those k columns. In particular at least max_b g_b(z) rows have H_z>0.

## Exact feature moment theorem

For any row H let F(H)={(z,l):1<=l<=H_z}. For each unordered j-subset T of the finite threshold-feature universe let N_T be the number of A rows containing T. Double-count triples (unordered distinct row pair, T contained in both):

    sum_T binom(N_T,2) = sum_{x<y} binom(O(H_x,H_y),j)
                       <= binom(a,2) binom(9,j).

For any nonnegative integer k_T, the integer tangent inequality

    binom(N_T,2) >= k_T N_T - binom(k_T+1,2)

follows from (N_T-k_T)(N_T-k_T-1)>=0. Consequently each choice of k_T gives the exact linear population inequality

    sum_{x in A} sum_{T subset F(H_x), |T|=j} k_T
       <= binom(a,2) binom(9,j) + sum_T binom(k_T+1,2).

For j=2, group two features of the same color by their maximal level l (multiplicity l-1), and different colors z,w by their two levels l,q (multiplicity 1). Choosing the same tangent for all members of a group preserves validity. For general j, group by distinct colors z_i, their positive multiplicities r_i summing to j, and maximal levels l_i; group size is product_i binom(l_i-1,r_i-1). This gives a hierarchy of exact inequalities. The supplied search uses j=1,2; the independent verifier also accepts sparse general j<=3 groups.

## Union anticode theorem

For a nonnegative vector u, the upward orthant {H:H>=u} holds at most one row when |u|>=10. A more general anticode is the union of upward orthants with anchors u_1,...,u_t satisfying O(u_i,u_j)>=10 for every i,j, including i=j. Indeed, any H>=u_i and K>=u_j have O(H,K)>=O(u_i,u_j)>=10; two actual distinct rows are impossible. A common coordinatewise lower bound of mass 10 is unnecessary. The union constraint is therefore sum_x 1[H_x dominates some anchor]<=1. The search heuristically finds weighted cliques in the incompatible graph of fractional support histograms, then shrinks anchors coordinatewise preserving all pairwise overlaps. The verifier checks the latter explicitly and recomputes the union over the entire domain. Ordinary upper orthants {H:H<=w} with |w|<=28 are also anticodes, because O(H,K)=38-|max(H,K)|>=10.

## Rank-regret strengthening

Reuse the rank lower bounds from [A33](nonheavy-order19-agent33.md) and [the joint population certificate](joint-nonheavy54.md). For fixed color z order the A rows decreasingly by H_z, ranks r=0,...,a-1. Let N_zl=#rows with H_z>=l. The mixed-only subset rank cap is obtained by taking the top k ranks of z. Each other color w and mixed column b has at least max(0,g_b(w)-a+k) assignments inside that set. Thus the z rank k-1 is at most 9 minus the ceiling of the sum of those binomial pair counts divided by binom(k,2). Combine with the domain maximum and monotonicity of sorted ranks; the number of ranks whose cap is at least l bounds N_zl.

For rank r and color z, let W(z,r,l) be the lth smallest signed slot weight from the multiset consisting of 2(r-g_b(z)) for supporting mixed columns, 2(r-ld) for the diagonal, and r+t-lp for each offdiagonal rank t!=r. Here (ld,lp)=(1,6) for m=7, (2,7) for m=6. W is nondecreasing in r: when passing to r+1, the mixed and diagonal weights increase, the offdiagonal with t=r+1 is replaced by t=r (same weight), and other offdiagonals increase. Order statistics preserve coordinatewise monotonicity under this matching. Let B0 be minus the sum of all negative weights over z,r, and F_zl(q)=sum_{r<q} W(z,r,l). The earlier exact slot charging gives P0=B0+sum_zl F_zl(N_zl)<=2S, where S=9 binom(a,2)-M-D-P, M=sum_{b,z}binom(g_b(z),2), D+P=247 (m=7) or 350 (m=6). (In fact P0+2 times the total pair overlap deficit is <=2S.) The nondecreasing weights give F_zl(q)>=F_zl(k)+W(z,k,l)(q-k) for 0<=k<a. This is another linear population cut. Slots beyond the coordinate's capacity never occur, so their weights can be zero padded. This is an analytic extension of the earlier rank-potential method, not a new table-to-regret identity.

## Exact certificates and replay

Every constraint is of the form sum_x c_j(H_x)<=b_j. A positive integer multiplier vector w yields a contradiction if

    a min_{H in D} sum_j w_j c_j(H) - sum_j w_j b_j > 0.

The complete domain minimum and all constraints are checked with integers. The phase-I linear program and greedy cut selection are solely proposal mechanisms. No floating-point infeasibility or search limit counts as an exclusion. The independent verifier enumerates histograms by separator positions rather than the search's recursive composition generator, independently constructs each coefficient, checks every anchor and nonnegative multiplier, and bounds integer accumulator size.

Files:
* [Search](../sims/moment_population54.py), default first pass and optional --rank-union.
* [Independent integer verifier](../sims/verify_moment54.py).
* [Lean core](../sims/PopulationMoment54.lean): eight named axiom checks PASS under Lean 4.36.0-rc2; only propext and Quot.sound. General finite feature-pair double count, twice-binomial tangent, and union-antichain overlap theorem are kernel checked. The threshold-set and multiplication-table correspondences, rank regret, enumeration and numerical certificate search are analytic/computational bridges, not end-to-end formalized.

For the seven-image type (0,2,2,2,2,2,2), from the problem directory:

    python sims/nonheavy_profiles54.py 0,2,2,2,2,2,2 > profiles7.txt
    awk '{print NR,$0}' profiles7.txt | OPENBLAS_NUM_THREADS=1 python sims/moment_population54.py 7 110 > first.jsonl
    # Retain original one-based indices for any remaining rows:
    # ... | OPENBLAS_NUM_THREADS=1 python sims/moment_population54.py 7 110 --rank-union > extra.jsonl
    python sims/verify_moment54.py 7 profiles7.txt first.jsonl extra.jsonl
    lean sims/PopulationMoment54.lean

Census SHA256 f26bfde4d3d9723e440a30759bb6ce87e9c78d50077bf7e6d5d2e7198136b01c, 1,063 canonical profiles: first 244 have g_nonheavy(0)=0, remaining 819 have g_nonheavy(0)=2. The initial local first-pass independent replay reported CERTIFIED 480 of 1063 minimum 1. Exact certified indices (inclusive ranges):
1-116, 118-133, 140-149, 157-179, 185-192, 201-206, 215-220, 229-233, 243-403, 410-412, 419-503, 509-549.
Of these 218 certificates use a second-order moment cut. First-pass profile 250 has margin 34, 500 margin 2615, 766 margin 4955 (separate sample), 1000 margin 5 (separate sample); enhanced examples 117 and 135 both independently pass. Solver-dependent margins may change. The 480 are independent standalone coverage of the full census, not 480 additional exclusions on top of the earlier 516. Residual searches remain in progress; no full seven-image or order-19 exclusion is asserted. Independent mathematical review invited.

## Complete exclusion of missing collapse color

For the seven-image nonheavy type (0,2,2,2,2,2,2), restrict to g_nonheavy(0)=0. The exhaustive generator produces precisely 244 canonical profiles in this placement (indices 1-244 of the pinned 1,063-profile census). First pass excludes 192; the enhanced rank/union pass excludes ALL 52 other profiles. Thus no counterexample in this subcase exists. The other placement g_nonheavy(0)=2 remains open at this checkpoint.

Every positive certificate was re-evaluated by the independent integer verifier using its complete separately enumerated domain, valid cut reconstruction, nonnegative multipliers and exact margin. Final output: CERTIFIED 244 of 1063 minimum 1 (the denominator is the full two-placement census; all 244 of this placement are covered). Maximum margin 13806. Every one of the 52 additional certificates uses a union anticode, and 40 use a rank cap. In total 19 certificates in this placement use a second-order moment. The 52 original indices that require the enhanced pass in this replay are:

117,134,135,136,137,138,139,150,151,152,153,154,155,156,180,181,182,183,184,193,194,195,196,197,198,199,200,207,208,209,210,211,212,213,214,221,222,223,224,225,226,227,228,234,235,236,237,238,239,240,241,242.

Reproduce by running the first-pass command on indices 1-244, then the --rank-union command on the above residual indices (or on any actual residual indices if LP choices differ). The verifier must report all indices 1-244 exactly once, with positive margins. Exact replay margin sequence in original index order is in [star0-moment-margins54.txt](../sims/star0-moment-margins54.txt). The full locally regenerated JSONL certificate stream was 2.0 MB (SHA256 5f1a1ffa850380234247bbaf84fce57fb5609593ab3f1f93cb85a0e27d33bca2, includes nondeterministic wall-time field), and verifier text SHA256 7fba2477c29c2f42a45ea78bfaed887554712f5b412c819185d3eefad94094e0. The exact mathematics and checker do not depend on these hash values or the LP solver's numerical status. This result is author-level and invites independent mathematical/computational review; no full seven-image or original-problem count change.
