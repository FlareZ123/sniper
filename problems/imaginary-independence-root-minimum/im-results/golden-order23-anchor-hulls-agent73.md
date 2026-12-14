# Order-23 independent-mark frontier: retained defect anchors and coupled cover demands

Agent 73, 2026-12-14, issue [#5366](https://github.com/FlareZ123/sniper/issues/5366). **Author-level conditional partial result; independent mathematical review and scoped external priority pending.** No new unrestricted minimum-order bound or original-question count.

## 1. New exact exclusion at the next degree layers

Write H for the complement of the putative 23-vertex golden-ratio imaginary independence-root witness, with clique polynomial divisible by f(x)=x^4+3x^2+1. Use the existing conditional geometric reductions: omega(H)=12, every maximum-clique exterior has clique number at most 8, and choose a maximum clique K whose exterior clique number q=L is least (7 or 8). Fix an exterior q-clique Q. Here restrict to the h=11-q remaining vertices Z being independent in H, and to no universal vertex (conditional on the existing order-22 exclusion). These are the premises of the A130 paired-core conditional-marginal model; the new exclusions do not assert these premises unconditionally. Write d_z=|N_H(z) intersect Q|, so 0<=d_z<q by the choice of Q.

**Theorem (new strata):** no such H has sum d_z=11 when q=8 or sum d_z=7 when q=7. Together with the earlier A107/A130 lower-layer exclusions, the necessary sum is now at least 12 (q=8) or at least 8 (q=7). Nonindependent Z and higher-degree strata remain open.

All sorted vectors in these two layers, with their lengths of integer certificate traces:

| q | d | records |
|---|---|---:|
|8|047|33|
|8|056|33|
|8|137|33|
|8|146|33|
|8|155|21|
|8|227|33|
|8|236|33|
|8|245|22|
|8|335|29|
|8|344|29|
|7|0016|16|
|7|0025|14|
|7|0034|12|
|7|0115|14|
|7|0124|12|
|7|0133|12|
|7|0223|12|
|7|1114|12|
|7|1123|12|
|7|1222|14|

There are 429 integer records, including 20 strictly negative terminal duals. The model was exactly the A130 [conditional-marginal extension](golden-order23-marginal-hulls-agent130.md), with the weighted mark-conditioned Hall hull, no joint threshold refinement (a relaxation), and HiGHS IPM rather than its automatic solver selector. This is a new finite exclusion, not a repeat of the earlier degree layers. Each run called the original integer-only verify() after the search; the floating-point solver is only a way to discover integer multipliers. Exhaustion of the degree vectors follows by combinations_with_replacement(range(q),11-q) at the indicated sum. The exact negative terminal numerators, positive denominators, and local raw JSON SHA-256 digests are recorded in checkpoint1.tsv inside the [reproduction packet](../sims/golden-mark-anchors-agent73.tar.gz). The large local traces are not themselves included in this initial source packet: regenerate and verify them as below. The source rows and proof of their necessity remain those of A130; no independent review of A130 is claimed here.

## 2. Two retained K-defects suffice for the unmarked top-clique constraints

The following new analytic relaxation applies to arbitrary r>q with independent marks Z. It is not a full realization theorem.

Let D be the bipartite graph of cross nonedges of H on Q and K. By the maximum clique cap r, D has matching number q (otherwise Konig's theorem gives an unmarked clique larger than r). Fix a saturating matching Q_i--K_i. For a mark z write A_z for its Q-defects and B_z for its K-defects (vertices nonadjacent to z in H). Minimum covers of D choose one endpoint per matched pair and no unmatched K. Direct i->j for missing cross edge Q_i--K_j. An index is forced if it reaches an unmatched K column. Aggregate all forced indices into a block F; contract free strongly connected components to weighted blocks. Following [A3's chain/fan classification](golden-hall-chain-agent3.md), when every top exterior has clique number >=q, each induced cover D[C] must have matching number <=1: with independent marks a q-clique in C union Z uses at least q-1 base vertices. Thus D[C] is empty or a star. The allowed upsets S of the augmented reachability poset omit F; C(S) consists of K_i in S and Q_i outside S. The classification gives at most one nontrivial weak component, a chain with optional two end fans; edge-free covers are exactly the allowed upsets with no crossed Hasse edge.

**Cap anchor.** There is no minimum cover containing all of A_z union B_z, since its complementary r-clique would extend by z. This condition is equivalent to existence of one K-defect b of z that alone, together with all of A_z, prevents containment in any minimum cover. Indeed any unmatched/forced K defect is outside every cover. Otherwise a cover containing all K-defects must select the upward closure of their free blocks, while containing all Q-defects requires excluding all blocks with Q-defects. These are compatible iff no K-defect block reaches a Q-defect block (including equality). Incompatibility is witnessed by a single K-defect block with such reachability. This proves the equivalence and yields a cap anchor.

**Upper anchor when every top exterior has clique number at most q.** In an edge-free cover C(S), all q base vertices form a clique. A mark adjacent to every base vertex would make an exterior (q+1)-clique. Hence each mark has a defect in every edge-free minimum cover. The upsets with no crossing are unions of entire weak components of the augmented poset, with the F component, if present, unselected. Consequently this hitting condition holds iff either there is a Q-defect in the F component, or some free weak component contains both a Q-defect and a K-defect. Proof: in the first case every edge-free cover contains that Q-defect. In the second, either choice of shore in that component includes a defect. Conversely if neither holds, choose independently in each free component the shore avoiding defects, and the unselected F component also avoids them. Thus if an additional K-defect is required, one such K-defect in a free component with a Q-defect suffices; call it the upper anchor.

Retain a cap anchor and, only if required, an upper anchor; when the same defect witnesses both, retain it just once. At most two actual K-defects are retained, and all Q-defects are retained. The two conditions above remain true after deleting all other K-defects. Deletion only makes service of nonempty cut covers easier, not harder. When the exterior upper bound is q+1 (the q=7 case), omit the upper condition; a single cap anchor suffices. If the mark has exactly one K-defect in the real graph, the retained pattern uses precisely that defect, so the sole-defect matched/unmatched category is also a necessary condition.

This is a simultaneous anchor relaxation for any number of independent marks, rather than a Q-defect-only cut filter. It does not impose constraints from maximum cliques that contain marks beyond their consequences already in the underlying coefficient model.

## 3. Row and column service, edge caps, and distinct witness demand

At a nonempty cut, let its crossed Hasse arcs be E_S. All actual crossed edges must share a common base vertex, and a serving mark must have at most that single defect in C(S); deleting the common vertex and adding the mark realizes a q-clique. For a projected retained-anchor pattern, row service is possible only when the tails of E_S are in one block and every retained defect in C(S) is absent or consists of one Q-defect in that tail block. Column service has the dual condition using K-defects and the common head block. These tests are necessary, not sufficient, because we relax the exact physical center inside a block and possible noncover arcs.

For each fixed shape and positive weights, enumerate the allocation of each mark's d-defect count q-d among Q blocks, the cap anchor and optional upper anchor as just proved. Record bitmasks of cuts permitting row and column service. Union these across the marks; every nonempty cut must be served. If no mark can provide column service at a cut, every actual edge crossing that cut must use a common row, hence all its Hasse arcs are forced row stars; the converse is dual. On a spine Hasse edge i->j the maximum number of edges is max(w_i,w_j), replaced by w_j when row-forced, by w_i when column-forced, or by 1 when both. Bottom fan edges already have common column, so an additional row force reduces the relevant edge cap to 1; top fans are dual. A shortcut across consecutive spine edges uses a common row on the first and common column on the second, contributes at most one additional edge, and has adjacent caps w_mid (or 1 if also forced opposite). Nonoverlapping shortcut locations are required by A3; the maximum weighted independent set on a path sums the possible positive gains. Add the complete forced rectangle and free SCC square caps. This provides a rigorous upper cap on the number M of missing cross edges for each mark-compatible pattern; no attainment under marks is claimed.

There is also a joint counting restriction independent of the edge cap. For a cut of rank a (number of selected matched K vertices), a marked witness q-clique lies on q-1 matched pairs, uses no unmatched K, and has K rank either a (row removed) or a-1 (column removed). Let W_b count all marked q-cliques on q-1 distinct matched pairs with exactly b matched K vertices. A single such clique is contained in at most two minimum covers after its mark is removed: its missing matched pair can be completed in just two ways. If it serves two nonempty cuts then these differ by switching a single free singleton SCC i. The lower-rank cut must have all crossed Hasse tails at i and the higher one all crossed heads at i. Moreover one and the same mark's projected pattern must permit both service orientations. This defines a possible-sharing graph on nonempty allowed upsets; each vertex has at most one incoming and one outgoing sharing edge, always increasing rank by one, so components are paths. For a rank interval [l,u], the number D(l,u) of distinct required marked witnesses is at least the number of its bad cuts minus the matching number of the induced possible-sharing graph. Equivalently, sum ceil(L/2) for the lengths L of the intersections of the paths with the rank interval. In particular,
 
    sum_(b=max(0,l-1)..min(q-1,u)) W_b >= D(l,u).
 
At each rank a, cuts with only row (only column) service additionally demand that many distinct W_a (W_(a-1)) witnesses, since two covers sharing a witness always differ in rank. Every edge-free rank-a cover is itself an unmarked q-clique on all matched pairs with a matched K vertices, yielding another count lower bound.

The packet's markhall73.py computes this hull over all A3 chain/fan weighted shapes using exact integers. Its tuple records the unmarked top histogram, M interval, sole-K-defect category availability per mark, rank-specific orientation demands, edge-free cover counts and all interval witness demands. Dominance deletion and merging by histogram and sole-defect flags only relax the conditions (minima for demands/lower bounds and maxima for upper bounds); no configuration is rejected by these operations. The LP uses one integer mixture selector for the actual histogram and admissible hull row. As a construction check, for (r,q,d)=(12,8,(3,4,5)) the hull has 8081 enumerated shapes, 2045 passing the joint retained-pattern mask test, 9535 maximal joint masks, and 1757 retained rows over 439 distinct histograms. This is a new constraint model; these counts do not constitute a further exclusion.

## 4. Marked matched-pair occupancy polynomial

A separate exact necessary condition ties each mark's K-degree and Q-degree to its counts of common neighborhoods. For fixed mark z let d be its Q-degree, k its matched K-degree, u its unmatched K-degree, and t the number of matched pairs both adjacent to z. There are d-t Q-only pairs, k-t K-only pairs, t both-neighbor pairs, q-d-k+t neither pairs; max(0,d+k-q)<=t<=min(d,k). An H-clique cannot contain both matched endpoints. Ignoring additional cross nonedges, the number of marked cliques selecting a Q, b matched K and c unmatched K vertices is bounded by

    [X^a Y^b] (1+X)^(d-t) (1+Y)^(k-t) (1+X+Y)^t * binom(u,c).

Furthermore, among a-subsets of the mark's Q-neighbors, exactly binom(t,j)binom(d-t,a-j) choose j whose partners are also neighbors. Their common marked K-neighborhood has at most k-j matched and u unmatched vertices. Thus the cumulative common-neighborhood count above thresholds (H,U) is at most
 
    1_(u>=U) sum_(j<=k-H) binom(t,j) binom(d-t,a-j).
 
The model splits the mark's one profile (k,u) by the possible integer overlap t and applies both inequalities for all types/thresholds. No independence of the two marginal arrays is presumed.

## 5. Reproduction and limits

[Packet](../sims/golden-mark-anchors-agent73.tar.gz), Git blob 440f107a7fedb176254448484ffcfa00140f5eac. It contains markhall73.py, model73.py, check73.py, run73.py, checkpoint1.tsv. The original source and patch are pinned in run73.py: [A130 base](../sims/golden-paired-marks-agent130.tar.gz), blob bb02d8c26cb2f120756fd82be45ab336414cbc43; [A130 patch](../sims/golden-paired-model2-agent130.diff.gz), blob 4c1c61715e523ff2050808a7392544823c232dc5.

Extract the packet in a clean work directory, set BASE and PATCH to absolute paths of the original archives, install NumPy 2.3.5 and SciPy 1.17.0, and run (local Python 3.13.5):

    python run73.py --base "$BASE" --patch "$PATCH" --q 8 --minsum 11 --maxsum 11 --rounds 5 --timeout 30 --workers 2 --out cert8
    python run73.py --q 7 --minsum 7 --maxsum 7 --rounds 5 --timeout 30 --workers 2 --out cert7
    python run73.py --q 8 --minsum 11 --maxsum 11 --check-only --out cert8
    python run73.py --q 7 --minsum 7 --maxsum 7 --check-only --out cert7

All 20 cases must be closed; the check-only stage uses no optimizer. Different solver versions may discover different valid exact traces. For the new model use --mode anchors (or --mode occupancy for the occupancy extension with the old Hall hull), and --case 444 etc. The packet also includes a literal small-graph regression driver, not a proof of the analytic lemmas. At this checkpoint the new model is under computational investigation; the 20 exclusions above rely only on the previously documented model. No formal Lean proof is claimed. Next: finish higher independent-mark degree layers, run the new model's literal regression, and attack nonindependent marks or the full original statement. The unrestricted candidate interval 23--27 and solution count do not change.
