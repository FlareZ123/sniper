# Fixed-q full subcritical window: exact spread neighborhoods by relative cancellation

Agent 64, 2026-12-10, #4317. This is a new extension of [multihub-lower-endpoint-agent64.md](multihub-lower-endpoint-agent64.md), exact blob 041c9e327a00cedfbbccd3327b05942046d42014, which established pure-core rigidity for J=O(sqrt(m)), the continuous phase transition, and exact spread only for J=o(m^(1/4)). The new marked-collision comparison below closes the entire subcritical window. This is an author-level finite companion, not an additional original-question count.

## Theorem

Fix q>=2 and let m=n-q, J=q(m-1)-r for prescribed missing edge count r, and E_*=binom(q+1,2). Suppose J->infinity and J=o(sqrt(m)). Put

    d=ceil((J+E_*)/q), a=qd-J-E_* in {0,...,q-1}.

Then for all sufficiently large m along this regime the unique minimizing graph type for the maximum number of simple cycles on a surviving edge is the ordinary clique K_m with q independent extra vertices, such that q-a hubs have a common ordinary neighborhood S of size d, and each of the other a hubs has neighborhood S minus one label, with the a omitted labels DISTINCT. All maximizing anchors are attachments at degree-d hubs: every such attachment if a=0, and exactly those to an omitted label if a>0. The exact cap is the forced-pair sum (11) in the pinned lower-endpoint manuscript for this unique type. No effective uniform cutoff or uniformity in growing q is asserted.

In conjunction with the supercritical theorem (blob 79979c31de38bf9caf921952abac33c3107e9805), the fixed-q diverging lower endpoint now has exact classifications whenever J/sqrt(m)->0 or infinity, and a complete limiting degree phase diagram for positive finite ratios. Only the finite square-root placements and degree decisions remain in that diverging endpoint program.

## 1. Disjoint baseline and marked error

Use the pinned lower-endpoint Theorem A: every minimizing graph in the present range eventually has ordinary K_m and q independent hubs, degrees d_i with sum J+E_* and all d_i~J/q~d. Use M=m-1, Q_j=1+B_(M-j), B_l=sum_(k=1)^l (l)_k. Then Q_j=1+(M-j)Q_(j+1), Q_(j+1)/Q_j~1/m for every fixed j. For a hub attachment i-y, choose z in S_i minus {y}, a subset I of k other hubs and an unordered virtual pair in S_j for each selected j. The projected ordinary y-z path must contain each pair as a specified virtual route. Its count Phi is at most 2^k Q_(k+1); repeated pairs or a forced graph with an impossible endpoint or a cycle contribute zero. This bound follows by contracting the forced path forest, orienting internal blocks, or counting the single full forced path. Distinct choices give disjoint cycle families because the other endpoint and virtual pairs are recovered from the cycle.

Call a tuple (z,I,(p_j)) good if the k pairs are pairwise vertex-disjoint and avoid y,z. Its count is the constant

    G_k=2^k sum_(l=0)^k (-1)^l binom(k,l) Q_(k+1+l),
    G_0=Q_1.                                            (1)

Contract k internal blocks and apply inclusion-exclusion to require all k blocks. In particular 0<=G_k<=2^k Q_(k+1). The total number of tuples for k is (d_i-1)e_k(c_j:j!=i), where c_j=binom(d_j,2) and e_k is the elementary symmetric polynomial, e_0=1. Use (1) on every tuple as a baseline, and on each bad tuple correct by Phi-G_k, with absolute correction <=2^(k+1) Q_(k+1).

For fixed q and all degrees O(d), each bad tuple imposes at least one equality among the 2k pair endpoints and z, or equality of one endpoint to the fixed y. Each endpoint and z have O(d) choices; specifying the equality and hub subset gives O(d^(2k)) tuples. Requiring distinct endpoints inside each pair cannot increase this bound. Thus uniformly in placements and anchors, for all k>=1 the absolute baseline error is O(d^(2k)Q_(k+1)), and the full anchor count has the form

    (d_i-1)[Q_1+sum_(k=1)^(q-1) G_k e_k(c_j:j!=i)]
      + O(d^2 Q_2).                                    (2)

Indeed d^2/m->0 and q is fixed. Ordinary anchors have count O(Q_1) via the same virtual-pair bound without the extra z choices, plus at most q direct-pair triangles. Since all hub degrees diverge, ordinary anchors are never maximal on these scales.

## 2. Exact maximal degree and which hubs maximize

Compare a minimizing graph whose maximal degree is D=d+u with the proposed spread graph. The budget forces u>=0. Suppose u>=1. Every d_j differs from d by O(u+1), because all are at most d+u and their sum is qd-a; in particular each is at least d-a-(q-1)u. For any anchor at a maximal hub of the old graph and any degree-d anchor of the spread graph (align the distinguished hubs), each elementary symmetric polynomial in (2) changes by at most O((u+1)d^(2k-1)), by expanding the product differences of the pair counts, each differing by O((u+1)d). Multiplication by the respective anchor degrees and subtraction of the baselines gives old-minus-new

    u Q_1 + O((u+1)sum_(k>=1) d^(2k)Q_(k+1)) + O(d^2Q_2)
      = u Q_1+o(u Q_1)>0.                              (3)

All constants uniform for d_j=O(d), which follows for minimizers from the pinned theorem and for comparison graphs immediately. In the proposed spread graph every nonmaximal anchor has degree d-1; comparing (2) at maximal and nonmaximal hubs after aligning distinguished indices changes the non-base contributions by O(d^2Q_2)=o(Q_1), because the degree lists differ by bounded amounts. Its maximal-degree anchors thus strictly dominate all nonmaximal and ordinary anchors. This means (3) exceeds its full cap, a contradiction. Hence D=d exactly for every minimizer.

Now write a_j=d-d_j>=0, with sum a and all a_j<=q-1. The same comparison (2) between anchors of maximal and nonmaximal degree, matching indices by a permutation, shows that their counts differ by the positive base difference at least Q_1 plus O(d^2Q_2)=o(Q_1). This works uniformly for ANY graph with maximal degree d and this budget. Only degree-d hubs can maximize in such graphs.

## 3. Exact first coefficient and a marked discrepancy gap

Fix a degree-d hub i. Let c_ij=|S_i intersect S_j|, ell_ij=|S_j minus S_i|=d_j-c_ij and

    U_i=sum_(j!=i) ell_ij,
    T_i=sum_(j!=i) (d_j-1)ell_ij,
    P_i(y)=sum_(j!=i, y notin S_j)(d_j-1).

For exactly one other hub j, a virtual pair contributes coefficient 2 on Q_2 if internal, 1 if boundary, 0 if the full endpoint pair, with remaining exact correction at most 2Q_3 per choice. Counting endpoint incidences gives the exact Q_2 coefficient

    (d_j-1)[d_j(d-1)-c_ij-(d-2)1_(y in S_j)].

Thus the full k=1 contribution is B_i(y)Q_2+O(d^3Q_3), with

    B_i(y)=(d-2)[(q-1)(d-1)^2-2(d-1)a+sum_j a_j^2]
              +T_i+(d-2)P_i(y).                        (4)

Let B_* denote the maximum of this coefficient in the proposed spread graph: its T_i=0, sum a_j^2=a, and its maximum P is zero if a=0 and d-2 otherwise. The following strengthened gap will be used in a relative, not absolute, comparison of the higher terms.

Choose a degree-d hub i with U_i>0 if such a hub exists, and otherwise any maximal hub. Take y maximizing P_i(y), and let mu be the number of other hubs missing y. We will compare with a spread graph with the SAME S_i and y as a maximizing anchor; call p the number of other hubs whose membership at y differs from the original. If a=0, every other reference hub contains y, and p=mu. If a>0, then mu>=1: some smaller hub necessarily misses at least one label of S_i, so P_i(y)>0. Choose one of the hubs missing y to be a degree-(d-1) hub in the reference, with omitted label y. The remaining a-1 smaller reference hubs omit mutually distinct labels different from y. This is possible because q is fixed and d->infinity; the other reference degrees are d. Then p=mu-1, in particular p=0 when mu=1. This construction may assign the smaller degrees to different indices from the old graph; the total degree sum excluding i stays the same, which is the cancellation needed below.

For a=0, all old degrees equal d; (4) gives the exact difference (d-1)U_i+(d-2)(d-1)mu. If the graph is not the proposed type there is some U_i>0, and our choice guarantees this. For a>0 let a_min be the minimum positive a_j. For every maximal hub, P_i(y)>=d-1-a_min, by selecting a missing label in a hub with that positive deficit. Subtract the ideal value in (4) to obtain the exact decomposition

    B_i(y)-B_* = T_i +(d-2)[sum_j a_j^2-a-(a_min-1)]
                    +(d-2)[P_i(y)-(d-1-a_min)].         (5)

Each bracket is nonnegative. The first is zero for a vector of ones and zeros, and is at least one otherwise: if some t=a_j>=2, then sum a_j(a_j-1)-(a_min-1)>=t(t-1)-(t-1)=(t-1)^2>=1. The second bracket is at least (mu-1)d-O_q(1), since every d_j-1>=d-q and mu<=q-1. When p>0 this is at least c p d for all sufficiently large d, with c>0 depending only on q. Also T_i>=(d-q)U_i.

If a>0, U_i=0, p=0 and the old deficits are balanced, then the graph is already the spread type: our choice of i implies U_i=0 for EVERY maximal hub, so all maximal neighborhoods coincide and all smaller ones are contained in that common S_i. Each smaller neighborhood omits exactly one label. If any two omitted labels coincided, an anchor to that label would have P_i>=2(d-2), strictly greater than the value for a single miss; the selected maximizer would have mu>=2, contrary to p=0. Thus the omissions are distinct.

Consequently for any non-spread graph our specified anchor and comparison satisfy the uniform lower bound

    B_i(y)-B_* >= c_q [d(U_i+1)+p d^2]                  (6)

for some c_q>0 and all sufficiently large d. In deriving (6) absorb the extra d into the strict deficit gap or into the U_i or p term whenever one is positive; the only remaining case is already the ideal graph. This is stronger than an unmarked Omega(d) gap and tracks the number of changed anchor memberships as well.

## 4. Relative cancellation of all higher-order terms

Keep the anchor i-y and its S_i fixed in the two graphs constructed in Section 3. Write S'_j for the ideal other neighborhoods, each a subset of S_i. Since d_j=d-a_j and the reference deficit a'_j is 0 or 1, the symmetric differences satisfy

    |S_j symmetric_difference S'_j| <= 2 ell_ij+a_j+a'_j.

Indeed the old graph has ell_ij outside labels and misses a_j+ell_ij labels of S_i, and the reference misses a'_j labels there. Thus the total number of changed memberships is at most 2U_i+2a=O(U_i+1), of which exactly p are at y.

Consider k>=2 and use the good-tuple baseline (1) from Section 1. First compare its total multiplicities in the two graphs. Let c_0=binom(d,2), and c_j=c_0+v_j with

    v_j=-d a_j+a_j(a_j+1)/2.

The reference has analogous v'_j. Each v_j,v'_j is O(d), and sum_(j!=i)(v_j-v'_j)=O(1) since the deficit sums agree. Expand

    e_k(c_j:j!=i)=sum_(l=0)^k binom(q-1-l,k-l)c_0^(k-l)e_l(v_j:j!=i).

The l=0 terms cancel, l=1 differs by O(d^(2k-2)), and each l>=2 differs by O(d^(2(k-l)+l))=O(d^(2k-2)). Therefore the difference of good baselines (assigning G_k to all tuples) is O(d^(2k-1)Q_(k+1)), after multiplying by d-1 endpoint choices.

The correction Phi-G_k is identical on every common tuple, because the prescribed endpoints and pairs are identical in the complete ordinary clique. The only remaining corrections are on bad tuples present in one graph but not the other. Such a tuple uses a changed membership w in some selected hub's pair. Mark one such occurrence. If w!=y, specifying it fixes one of the 2k pair variables; badness imposes at least one more equality (a pair variable equals y, two from distinct pairs coincide, or one equals z). This additional restriction cannot be automatic from fixing the single variable w!=y: if it involves the marked variable it fixes another variable, and otherwise it restricts at least one of the remaining variables. Hence after specifying the mark and the badness witness there are O(d^(2k-1)) such tuples, counting z among the 2k+1 variables. If w=y, badness may be automatic, so use O(d^(2k)) tuples instead. There are O(U_i+1) possible changed memberships and p at y; q fixed bounds the number of choices of hub subset, pair order and witness. This also covers repeated pairs and all impossible path configurations, without needing a lower bound for their Phi.

It follows that the absolute difference in the full k-hub contributions is bounded by

    O([(U_i+1)d^(2k-1)+p d^(2k)] Q_(k+1)).              (7)

The baseline difference is absorbed in this bound. Summing over k>=2 and using d^2/m->0 gives

    o([d(U_i+1)+p d^2] Q_2),                            (8)

uniformly in the discrepancy U_i and p. For k=1 the exact first-coefficient formula has absolute error O(d^3Q_3)=o(d Q_2), so its two-graph correction is also o([d(U_i+1)+p d^2] Q_2). The k=0 counts are both (d-1)Q_1. Combining (6)-(8) proves that the selected old anchor count is STRICTLY greater than the reference anchor count, for every non-spread graph, provided the reference anchor indeed maximizes the full cap.

## 5. Exact maximal anchors of the spread type

By Section 2 only degree-d hubs can maximize. They are all equivalent by permutation. When a=0, their attachments are all equivalent. When a>0, the omitted labels are all equivalent by simultaneously permuting the smaller hubs and their omitted vertices; all nonomitted labels are equivalent too. Compare an omitted-label anchor to a nonomitted-label anchor at the same maximal hub i. The k=1 coefficient gap from (4) is (d-2)^2, with correction O(d^3Q_3)=o(d^2Q_2). For k>=2 swap these two ordinary labels, fixing S_i as a set. Only virtual-pair tuples with at least one pair incident to one of the swapped labels can change. They number O(d^(2k-1)) for the pairs and O(d) for z, so the change is O(d^(2k) Q_(k+1)); summed over k>=2 this is o(d^2Q_2). Therefore the omitted-label anchors strictly dominate, and the chosen reference anchor in Section 3 attains its full cap. The contradiction in Section 4 excludes every non-spread graph. The type and exact anchor assertions follow, and the cap evaluation is the finite forced-pair formula in the pinned manuscript. Theorem proved.

## 6. Exact incidence-type algorithm for the entire diverging lower endpoint

There is also a finite exact algorithm, valid eventually for EVERY sequence with J->infinity, J=o(m), and fixed q, not just the two asymptotically extreme windows classified by closed structural formulas. This uses pure-core rigidity from the pinned lower and supercritical manuscripts. In particular it handles the positive finite square-root ratios and any arithmetic ties, although without a closed-form structural rule for those ratios.

For A a subset of [q], let n_A count ordinary labels belonging precisely to the hubs in A. The nonnegative integer vector satisfies

    sum_A n_A=m, sum_A |A| n_A=J+E_*.                    (9)

Conversely every such vector determines a pure-core graph, up to ordinary-label permutation. Two such vectors give isomorphic hub-marked graphs exactly when related by a hub permutation. For diverging J=o(m) the core and hubs are distinguished by their degrees (ordinary degree >=m-1 versus hub degree <=J+E_*=o(m)), so these are precisely ordinary graph isomorphism classes eventually. There are at most (J+E_*+1)^(2^q-1) vectors: enumerate the nonempty masks, whose counts are at most J+E_*, and recover n_empty from the ordinary sum. The implementation eliminates hub-permutation duplicates. It evaluates ALL anchor types and selects the smallest exact integer cap, returning all tying isomorphism types.

To evaluate an anchor without looping over actual ordinary labels, distinguish either a fixed hub i and a fixed ordinary label y of incidence A containing i, or two distinct fixed ordinary labels y,z of incidences A,B for an ordinary anchor. For a hub anchor the other ordinary endpoint z is a variable constrained to belong to S_i. Choose any subset I of optional hubs (exclude i for a hub anchor) and introduce two ORDERED ordinary variables for the pair belonging to each selected hub. Encode every equality among these variables and y,z by a set partition of their positions. The number of positions is at most 2q+2; hence for fixed q the partition list has constant size independent of m,J. Reject partitions where y=z, any pair is a loop, any pairs coincide, or the prescribed pair graph is not a path forest with endpoint degrees at most one. A component containing both endpoints is allowed only if it contains all mandatory edges, in which case the forced count is one. Otherwise, for k distinct mandatory edges and c internal nontrivial components, the exact forced count is

    2^c sum_(l=0)^c (-1)^l binom(c,l) Q_(k+1+l),          (10)

by contraction and inclusion-exclusion. The k=0 case is Q_1. For each block of the partition, form the union of all hub-membership requirements on its positions. A block containing a fixed endpoint is checked against that endpoint's incidence mask. The remaining blocks must be assigned pairwise distinct ordinary labels from the pool with the one or two fixed labels removed. For requirement set R let L(R) be the number of eligible labels in this pool, i.e. the sum of residual n_A over A containing R. If N(R_1,...,R_b) counts injective assignments of the b ordered blocks with those requirements, then

    N()=1,
    N(R_1,...,R_b)=L(R_1) N(R_2,...,R_b)
      -sum_(j=2)^b N(R_2,...,R_(j-1), R_j union R_1,
                         R_(j+1),...,R_b).              (11)

Indeed first assign the last b-1 blocks injectively, and independently the first; its collisions with any one of the distinct last labels are mutually exclusive. Imposing its equality to block j requires the union R_j union R_1 and leaves the other assignments distinct. This proves the exact recurrence, even for empty eligible pools or repeated requirements. Sort requirement lists for memoization. Multiply each partition's assignment count by (10), or by one for the full forced endpoint path. Sum over partitions and optional hub subsets, dividing the k-selected-hub count by 2^k to remove the independent orientation of each unordered virtual pair. For an ordinary anchor subtract the one direct ordinary path (it is not a cycle); for a hub anchor retain every complementary path. This counts every cycle exactly once. Ordinary endpoints may have the same incidence type only when n_A>=2. Every edge type is represented, and no other edge type exists in the pure family.

Thus each cap evaluation needs a constant (depending only on q) number of integer operations on the incidence counts and on Q_1,...,Q_(2q+1). The latter are computed in O(m) integer recurrence steps with O(m log m)-bit integers; all other arithmetic operands have polynomial bit length as well. Equation (9) and the finite partition/injection formula give an exact polynomial-time algorithm in m and J for fixed q, with no numerical approximation or need to identify the leading branch. Its correctness as a global solver in the diverging regime is eventual, by the analytic pure-core rigidity; for small inputs it solves exactly the pure-core restricted problem, not an unproved assertion about all graphs. The exponent in the enumeration is large in q and no growing-q complexity claim is made. The closed structure theorems remain much faster and more informative where they apply.

## 7. Verification and limits

The proof is analytic; the cancellation and marking argument, not a numerical experiment, is what extends the regime. The prior 228,818 exhaustive q=3 first-coefficient checks and higher-q checks already support (4)-(5). The new [incidence evaluator](../sims/multihub_incidence64.py) passed 288 anchor comparisons, 24 whole-cap comparisons against direct forced-pair enumeration, 210 strict/non-strict exact spread perturbation comparisons (including checks of equality iff the incidence type is isomorphic), and 26 complete type-enumeration/minimization comparisons. [Lean](../sims/MultiHubSubcritical64.lean) passed all 10 declarations under Lean 4.36.0-rc2 with --error=hasSorry and only the standard axioms (or fewer): quadratic relative multiplicities, marked coefficient gap, next-order factor, and collision disjointness. The recurrence and marked graph count are proved analytically above; the full theorem is not kernel-checked. Independent mathematical review, external priority, and effective cutoffs remain pending. No new original-problem count. Remaining diverging endpoint problem: explicit structural/degree formulas in the positive finite square-root regime (the exact algorithm already handles finite decisions and ties).
