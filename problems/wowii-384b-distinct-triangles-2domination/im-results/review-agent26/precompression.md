# Agent26 auxiliary audit: complete even exclusion and large odd exclusion

This note records independent mathematical reconstruction and implementation inspection within Agent26's one current invocation. It is not a second persistent identity or an independent second vote. The preceding original-to-core audit is in early_bridge.md. The present note covers the precompression dependencies that reduce the original to odd high order at most 23. It deliberately does not claim a fresh replay of expensive graph generation, which is covered separately by the root reviewer and B73's completed receipts.

**Completed mathematical verdict:** no substantive defect found in the covered arguments or local-option/certificate implementations. The two h=18 analytic exceptions have been checked case by case. All listed literal exact local-certificate replays and their complete prefilter/profile coverage checks finished successfully with exit status zero.

## 1. Exact reviewed sources

Paths are relative to problems/wowii-384b-distinct-triangles-2domination. The following are Git blob identifiers, not abbreviated commit references.

| Manuscript under im-results | Exact blob |
|---|---|
| strict-cut-conditional-agent18.md | bbf5d14ae6bb5b5fcad6c902a40caaad848c7149 |
| strict-cut-balance-agent18.md | 4cfc2a9260c47940fa671ab12cc68b779ad20100 |
| strict-cut-matching-agent18.md | 2342f83561f31aad81de6f7f34b9a81b3c1b7172 |
| strict-cut-flex-agent18.md | 413abaa02090ae422f3f0ab79603857cc17c3b51 |
| strict-cut-tight-pair-agent47.md | ebaf6e146bbabda99ea0f89e8e0395807161a58a |
| strict-cut-even18-agent18.md | 42c0562f5b2e6c8cdcdf39eb227be3fa46c1c62e |
| strict-cut-even16-direct-agent18.md | 523862c131e2c68c516e5027452dbb25de0f7f99 |
| strict-cut-even-complete-agent18.md | 469874e6208da45a104b445605827c4a9fd51538 |
| strict-cut-odd-augmentation-agent18.md | 561912ebb20df9da4ec340a91661dd36674df99e |
| strict-cut-odd-incidence-agent18.md | abb1d919eb85c178ab4c686e7a82596461d70a32 |
| strict-cut-odd-frontier-agent18.md | a7b710fbc021222be97759c987e4c4b7f6892c21 |
| strict-cut-odd-29-27-agent18.md | c67e7a8ad6b2676bff629b420ff68d6356248499 |
| strict-cut-odd-unblocked-guard-agent18.md | 5fe2b98bef421ea8f2f4e9f09fc82efea6949aa3 |

| Source under sims, unless otherwise indicated | Exact blob |
|---|---|
| strict_cut_conditional_agent18.py | b0f5f47996c723184e0fffda9851997906b9a5e2 |
| strict_cut_balance_agent18.py | 6d5b509993471263c5eefe5ad85d193ac78b3dd9 |
| strict_cut_matching_agent18.py | 6cbc40e0d9b20fdc6857575a49a554f754474d8c |
| strict_cut_flex_agent18.py | dbb76aa94cbfea9307cb90eb69656aa81ec9892c |
| verify_even18_agent18.py | 1d356a35f539bbcb2b56e7eb5b21232cd48fdd01 |
| strict-cut-direct-agent18/strict16.py | 88ec0e31c02f16c100f1c3871848da05b03ef9b0 |
| strict-cut-direct-agent18/replay_even.py | d8656314ce6e02f394794af574d807ed47eedd1d |
| strict_cut_odd_augmentation_agent18.py | a8ff96654c5467b56e4c6474c8fb2c0ef0db1e8a |
| strict_cut_odd_incidence_agent18.py | 3672ab16b1f3c39f03ba2981b806232f4f87af64 |
| strict_cut_odd_frontier_agent18.py | 161f11b8fba105d6e0dce146425f32d3ddd57499 |
| strict_cut_odd_attachments_v2_agent18.py | 78ad8fb83b9e796905bd41c03183022f10d07c80 |
| odd_guard_cover_agent18.py | b2800d39fbc8c336812d37936caa507c788d2d7c |
| verify_attachment_v2.py | c1ab9dfa8b19826f8d3b430b55a2517922235852 |
| strict_cut_odd_frontier_search_agent18.py | d375c10f4a4957984b66aecfacf250c0a826f3b6 |

The last search source was read because the attachments verifier imports definitions from it. No LP proposal search from that source was run. Exact source copies and encoded certificate arrays are in precompression_sources; transport_manifest.json records the checked Git blobs. During materialization an extra final blank line was detected and removed before the large odd replays. The on-disk files now hash to their advertised Git blobs; this was a transport correction, not a change to any proof source.

## 2. General certificate architecture and its soundness

Write h for the number of degree-at-least-three vertices. Under an even failure h=2K, every maximum high cut has two K-vertex sides and every high vertex is strict. Under an odd failure h=2K-1, the larger side A has K vertices, B has K-1, A is weak and B strict. A high vertex has own-high degree i, cross-high degree c, and l low neighbors. Tight means c+l=2; heavy means non-tight with i+l>=2. The remaining vertices are ordinary.

The class-based local models use an actual vertex's vector of neighbor counts in the other classes. All omitted adjacency and triangle dependencies are relaxations. The low count is truncated to min(l,2): at the sentinel value 2 the implementations drop inequalities that could fail for an actual larger l. Sampling success is unchanged once there are two certain low neighbors. Caps of one or two on low-triangle contributions follow from attachment lemmas rather than from this truncation.

For any sampled high set D, put all low vertices into the outside set initially and select every high vertex outside D having at least two neighbors in D union L. Those selected vertices are simultaneously removable. Counting each success independently and summing expectations is valid without any independence assumption between the successes. The binomial numerator for a center equals all samples excluding the center, minus zero-neighbor samples when l<2, and minus one-neighbor samples when l=0. The iterative product formula for zero and one successes is correct: the old zero value is used in the one-success update because Python tuple assignment evaluates its right side first.

For even h the universal ordered lower labels are 1,...,h after replacing each triangle-cap upper bound U by max(1,U); this safely covers all three allowed even label patterns. For odd h the h high labels are distinct and at least two, so their sorted values dominate 2,...,h+1. The suffix minimum over local options with U at least a required label therefore bounds the actual sorted assignment. An absent suffix is a genuine impossibility of fitting all h distinct labels, not an optimizer failure.

The refined certificates add arbitrary signed class-count and incidence-balance multipliers, and nonnegative necessary-inequality multipliers. Incidence terms cancel because each edge is counted at both ends with opposite signs. Taking a minimum local residual for each lower label, adding the constant class and inequality contributions, and dividing by the positive sampling denominator is exact weak duality. Positive integer sample mixtures merely form a convex combination after normalization. The h18 verifier uses the equivalent maximum-per-class contradiction: every local option satisfies its weighted expression at most the recorded class maximum, while the necessary global right side exceeds the sum of those maxima.

The old assignment checker uses SciPy only to propose a bijection. It then reconstructs Python-integer dual potentials, verifies every dual inequality, and verifies equality to the proposed integer primal cost. Every nonempty column type occurs in the bijection, so the minimum used in potential construction is never over an empty set. A mistaken floating assignment could cause rejection, but cannot make an invalid bound pass the exact assertions. The NumPy binomial products and finite impossible-option sentinels are well within signed 64-bit range for the audited orders. The sentinel is a finite relaxation of positive infinity, so it remains sound when an actual slot/label pairing is impossible.

## 3. Even h=30 through h=20

### Conditional refinement, h=30 and h=28

I checked the six-class decomposition and the saturation restrictions. If every tight cross slot is occupied by a heavy vertex, every heavy opposite vertex occupies exactly one such slot. A tight-tight own edge in the saturated case would force both triangle counts into {0,1}; this is forbidden in each of the three even failure patterns. The mixed triangle edge counts correctly allocate the tight neighbor's one remaining cross edge and its internal degree budget. Nonheavy vertices in an across-neighbor set have degree at most one; a nonheavy own neighbor has spent that edge on the center and has no remaining own edge.

The three high-label modes and the marked endpoints of a low triangle are separately enumerated. The marked endpoints are non-tight. Swapping the two cut sides is legitimate because every even vertex is strict and both sides have K vertices. All integer dual inequalities were replayed: K=15 has 217 cases, 216 solved by side sampling and one by class sampling; K=14 has 217 cases, 195 and 22 respectively. The weakest bounds are 190129/12675>15 and 97033/6930>14.

### Incidence balance, h=26 and h=24

The balance source retains every actual neighbor vector and adds antisymmetric incidence multipliers. Its l=2 options are deliberately relaxed. The U-to-max(1,U) replacement is necessary to use the common even label sequence and is correctly implemented. All 74 certificates were replayed, covering 161,245 local options. The weakest lower bounds are 3988207/306735>13 and 548961038583227/45738000000000>12.

### Matching and guards, h=22 and h=20

The low attachment graph is a cross matching: two attachments at a high vertex can replace that vertex by two lows in one cut side, giving K+1 removable vertices. The full graph maximum cut has no good low vertex because all h high vertices are already good and either good-vertex color side would otherwise exceed K. Extending a high maximum cut cuts one edge at each low vertex, so the full maximum is M+|L|. Flipping an attached endpoint of high cut margin one loses one high edge and gains a low cut edge; the resulting maximum full cut would contain a good low vertex. Thus every triangle-attachment endpoint has high margin at least two.

The saturated-pair guard count uses slack e=2b-s. At most 2e tight slots belong to repeated/nonexclusive uses, leaving at least b-2e fully exclusive tight neighbor pairs. Their replacement exchanges force distinct guards with at least two heavy neighbors and outside count three. If a candidate guard has c>=2, its actual l is at most one, so truncation does not erase any real guard. The low-triangle cap one is valid even with many pendant leaves. All 74 certificates passed over 106,885 options, with minima 61641925727/5600000000>11 and 315012989077/31499996850>10.

## 4. Even h=18: flex, two analytic profiles, and the final three profiles

### Flexible-ordinary inequality

The relevant ordinary vertices have i+l=1, no opposite tight neighbor, and cross degree greater than half the opposite side. Any two then share a cross neighbor. If a nonadjacent such pair lacked two distinct outside-three guards, replacing a shared cross neighbor by the pair would create K+1 removable vertices. Adjacent pairs form a matching because ordinary internal degree is at most one. Hence the number of required guarded ordered pairs is at least

f(f-1)-2 floor(f/2).

The source uses valid linear supporting bounds 4pf-4p(p+1). Every relevant guard covers at most C(d_F,2) pairs. The l sentinel may add nominal guards but only weakens the inequality. The flex arrays exclude 32 of 37 profiles using 28,377 options, six by largest-label impossibility, and a least finite bound 20017337/2222200>9.

### Independent audit of Agent47's two counting exclusions

The remaining profiles (0,3,5,0) and (0,3,4,0) have no tight A vertex, three tight B vertices, and no B-heavy vertex. Consequently B is a matching plus isolates. The three tight labels consume all available values below four, so every non-tight high count is distinct and at least four. The total high triangle incidence is at least 170. If Q is the high-only triangle count and R the count of triangles containing a low vertex, it is exactly 3Q+2R.

For a tight B vertex b with B partner p and A neighbors x,y, the adjacent-pair isolation exchange (A minus x) union {b,w} is valid whenever xy is an edge and w is a member of F outside {b,p} touching x. Here F consists of B vertices with i+l=1. The new b,w each have x plus their own/low neighbor outside. Among retained A vertices only y can lose both b,w, and y gains x outside. The same exchange proves the non-guard variant when x has at least four outside neighbors: if w touches both x and y, remove y, leaving x with at least two outside neighbors.

If x,y are exclusive heavy endpoints, p is non-tight, and xy is present, replacing b in B by x,y also works. Any other retained B vertex that could lose its two required neighbors would be a common outside-three guard. Isolation puts such a guard outside F, where its degree three would give triangle count at most three, contradicting its non-tight label. This proves the claimed forbidden pair.

A tight b of count three has all three edges among p,x,y. If p is tight it shares x,y and also has count three. If p is non-tight, isolation makes x,y exclusive to b among tight vertices; they cannot both be heavy by the exchange, or both ordinary because then their complete triangle counts are equal. Thus that pair consists of one heavy and one ordinary endpoint.

I checked the six tight-slot cases for exhaustiveness and each numeric count:

| Profile/case | Principal bounds | Resulting upper bound on sum of high triangle counts |
|---|---|---|
| (0,3,5,0), z=3 | AAA<=4, AAB<=41, ABB<=6, R=0 | 153 |
| (0,3,5,0), z<=2 | AAA<=4, AAB<=29, ABB<=15, R<=3 | 150 |
| (0,3,4,0), tight partner, z=4 | AAA<=2, AAB<=47, ABB<=4, R<=1 | 161 |
| Same, z<=3 | AAA<=2, AAB<=37, ABB<=14, R<=5 | 169 |
| (0,3,4,0), four exclusive heavies | AAA<=2, AAB<=37, ABB<=15, R<=3 | 168 |
| (0,3,4,0), one repeated heavy, z=0,1,2,3 | The displayed case formulas | 145,146,132,163 |

Here z counts B vertices with i=l=0. In the first profile the four remaining heavy slots are all exclusive, so the other two heavy pairs are disjoint forbidden A edges. K5 minus two disjoint edges has at most four triangles. In the tight-partner case the low-value requirement excludes z=5; the remaining tight label is two, forcing both endpoints to touch its non-tight partner. This prevents those endpoints from contributing to an extra B matching edge. In the repeated-heavy case the two tight vertices sharing only that heavy must be matched, by the exchange that removes their common neighbor and inserts them. At least one of the resulting heavy cross-pair edges is present. If z>=4, four free ordinary A vertices would all have distinct labels in {4,5,6}, impossible. These facts justify every tightened ABB and z bound.

The ordinary-edge charging convention is also sound: each ordinary A vertex has at most one internal edge, so charging an internal free-free edge to both ends and any external edge to its sole free endpoint yields the stated total. No independence of those edges is assumed. The analytic exclusions pass without a graph enumeration.

### Final profiles (1,2,2,1), (1,2,3,0), (1,2,3,1)

For s=3 the four B-tight cross slots have exactly three exhaustive forms: one repeated heavy endpoint R; an extra A-tight endpoint A; or an extra ordinary endpoint O. The relevant B partner is heavy or ordinary, giving the six branches in the verifier. In the R case the two B-tight vertices must be adjacent; their counts are at most two and the A-tight count is three, producing the additional neighbor restrictions. In the A/O cases the tight pairs are disjoint; their B vertices cannot be adjacent, because that would force two tight counts at most one. All restrictions in opts retain the actual graph cases.

The high incidence lower bound 170 gives the triangle-budget inequalities with factors six, four, three and two according to how many incidences each AAB/ABB or low triangle contributes. The adaptive removable-set inequality is valid: after choosing high sets R and W, insert only vertices in R with two provable outside neighbors, and delete every B vertex that would lose its two outside neighbors. All opposite tight neighbors of an inserted vertex lie in that deleted set. The exact hypergeometric row therefore bounds the difference between inserted and deleted vertices by K-|B|.

The final arrays contain 13 branches and 15,881 local options. Every integer maximum-versus-right-side check passes; the minimum integer gap is 16,551,299.

## 5. Even h<=16 local certificates and the direct graph boundary

The strict16 local options, all triangle upper caps, class incidence identities, flex guards and ordered-label inequalities were inspected. A cut exchange involving one vertex and two opposite tight neighbors shows that nonadjacent tight neighbors of a vertex of margin at most two would improve the cut or create an unbalanced maximum cut. The source's at-most-two-tight-neighbor restriction is weaker than that complete adjacency conclusion and is therefore safe.

The preserved 139 local certificates use only the empty case branch. Thus an unrestricted optional helper for other cases is not being silently trusted by these arrays. Exact replay gives:

| K | Locally excluded profiles | Profiles delegated to direct graphs | Local options |
|---:|---:|---:|---:|
| 1 | 4 | 0 | 1 |
| 2 | 12 | 0 | 56 |
| 3 | 20 | 4 | 301 |
| 4 | 16 | 16 | 628 |
| 5 | 17 | 19 | 1,271 |
| 6 | 18 | 19 | 2,403 |
| 7 | 24 | 13 | 6,794 |
| 8 | 28 | 9 | 14,845 |
| Total | 139 | 80 | 26,299 |

The seen-certificate set is disjoint from the direct-mode set, and their union equals the generated profile set at every K. I read the direct replay's mode list and this split logic. The root reviewer separately audited direct.py and the RUP checker and controls the exact graph receipts; I do not turn this local-profile replay into a claim of a fresh 80-profile graph replay.

## 6. Odd h=41: tight types, guard capacity, and low augmentation

All tied A vertices are pairwise adjacent, and no tied A vertex can touch a B vertex of cut margin one: flipping it preserves the maximum but would make that B vertex locally suboptimal. Tight degree-three vertices have distinct labels in {2,3}, so there are at most two. If two degree-four tight vertices occur, neither can have label six, because its K5 neighborhood would give the adjacent degree-four vertex the same label. The tied degree-four vertices form a clique of size at most three. For three of them their two-B-neighbor pairs must be distinct, which confines their distinct counts to {2,3,4}; no other tight vertex remains.

A maximum cut minimizing the total tight count has at most three tight vertices and at most two degree-four tied ones. Flipping a degree-four tight vertex in a four-tight cut loses its tied mate, and a compensating new tight B neighbor cannot have any available count through six. For three tied tight vertices, a flip loses two and gains at most one. With two tied tight vertices, each must have an ordinary B neighbor that becomes tight upon flipping it, consuming at least two A-tight cross slots unavailable to B-heavy vertices. This proves t<=2a-2 in that case, and hence z<=1 when t>=2a-1.

For the unblocked A-heavy set P, write r for its nonfragile vertices, f=p-r for the vertices with i+l=2. The exceptional adjacent pairs are at most f if r=0, floor(3f/2) if r=1, and 2f otherwise, capped by C(p,2). Every other P pair needs a B guard with outside count three. A guard with c=2,l=1 has count at most three, because otherwise its heavy status would need a tight neighbor outside its two P neighbors. A guard with c=3,l=0,i<=1 has count at most six. A heavy c=3,i=2 guard has a strict degree-three A-tight neighbor and label at most eight, and covers only one P pair. At most min(t,2,2(a-z)) guards can use labels seven or eight.

For a low-label guard on three P neighbors, its count is at most the number of edges of that triple plus three. Subtracting exceptional pairs yields the capacity max(1,min(3,6-L+C(min(r,3),2))). When r=2 and the exceptional count attains 2f, every fragile vertex has both nonfragile vertices as its two internal neighbors. Every label at least four then covers at most one nonexceptional pair. The code correctly branches between a smaller exceptional count with the general capacity and equality with the strengthened capacity. Enumerating all allowed tight label sets and all r retains every actual graph.

The D/C split is genuinely exhaustive. D means some maximum high cut admits one low vertex added to B. It includes a both-A degree-two attachment or an endpoint of the unique low edge, and these two forms cannot coexist. The removable K-set B plus that low forces p<=2. It also bounds crossing attachment multiplicities and low-triangle contributions by two on A and one on B. D must be checked for every maximum high cut, so its source correctly keeps the weaker four-tight bound.

After D is excluded at that order, every maximum high cut has independent lows and only crossing two-high attachments. One may now choose a minimum-tight maximum cut C. A has attachment multiplicity at most one; B has at most one double and no triple. A double makes a removable K-set by replacing its B endpoint with the two lows, again giving p<=2. Otherwise the attachments form a matching.

In C an A attachment endpoint has cut margin at least one, or flipping it would produce D. A B attachment endpoint has margin at least two. To see the latter, every full maximum cut has all h highs good and at most one good low, so its cut size is at most M+|L|+1. A strictly larger value than M+|L| would require a maximum high cut with a same-side attachment and thus D. Flipping a margin-one B endpoint loses one high cut edge and gains at least one low edge, contradicting either maximality or the resulting K+1 good highs on the larger side. This justifies both endpoint margin tests, and excludes the weak tight (1,1,1) type from C.

The HT/HS split according to a degree-four tight neighbor has q between max(0,t-2(a-z)) and min(t,2z). Saturation t=2a gives a unique tight neighbor for every B-heavy and none for ordinary B. Removing a required tight neighbor leaves at most one of its cross edges and at most two, or one, of its A-internal edges. This is exactly the stricter triangle bound used in the assignment checker.

The extra low bonus is conservative and simultaneous with the selected highs. For D the two-sampled-A-endpoint event is a lower bound even for a low with only one high endpoint. For C it is the crossing endpoint event; in the double branch the expectation is the sum of the two attachment events, regardless of whether their B endpoint is shared. The added lows have all high endpoints in D, hence no selected-high neighbor, and the double lows are independent. Exact h41 replay passed all 4,010 cases: 507 D, 2,016 matching C, and 1,487 double C.

## 7. Odd incidence and frontier models, h=39 through h=27

The eight classes are A-degree-three-tight, A-degree-four-tight, A-heavy, A-ordinary, B-tight, B-HT, B-HS, B-ordinary. I checked the actual code for every local option restriction, edge cap, feature and global right side.

The A-neighbor and B-neighbor internal edge bounds come from the remaining nonheavy degree budgets after any center edge is spent. The mixed bounds split the tight degree budgets explicitly; under saturation a B-heavy has a unique A-tight neighbor, so a tight A center leaves no remaining cross incidences of its own corresponding tight type. Outside saturation the expressions relax these dependencies. Every mixed bound is also capped by the complete bipartite count i*c.

The tie tests implement both the A tied clique and the prohibition on a tied A neighbor of a B margin-one vertex. The minimum-tight C test requires each degree-four tight vertex to have enough ordinary B neighbors to compensate for the tight A vertices lost in a flip. The exclusive-tight-pair inequalities use the same lost-slot count 2a-t as in the even guard proof. A guarded pair forces a real A outside-three guard; the T4 and T3 refinements correctly require two HT or HS neighbors and exclude the original tight vertex's internal-neighbor use.

The P-count features bound the number of unblocked A-heavy vertices between the minimum and maximum feasible p; the guard-pair feature supplies at least C(p,2)-E(p) incidences. Endpoint features require the guaranteed crossing low-triangle endpoints. Capped-l nominal guards can only add capacities; actual outside-three guards with c>=2 have l<=1 and are retained exactly.

The frontier adds a reverse flexible-ordinary count in D. At most two A flexible vertices need be discarded because they touch the augmenting low, producing the linear support subtraction 4p(p+3). The triangle-budget rows use the actual distinct tight labels: each triangle touching a tight vertex has at most two non-tight incidences per tight incidence. Maximizing over the allowed tight labels gives the stated right side. The three mixed-triangle incidence expressions satisfy the exact identities between A-centered mixed counts and twice the B-centered cross-edge counts; I independently derived the four truncated inequalities in the source.

For a C double, exactly one B-heavy local option has l=2 with the stronger attachment margin and low-triangle cap two. Opposite signed marker features enforce exactly one such option. The two added low bonuses use a minimum over possible distinct A endpoint classes and the special B class; this is a lower bound on their real sum, including the shared B endpoint. There is no assumption of independent attachment events.

The full-coverage flags are meaningful. They run the earlier exact assignment prefilter, deduplicate its residual marked cases into precisely the local-profile keys, and require equality with the preserved certificate keys. Prefilter output headed FAIL denotes its residual cases, not failure of the combined proof. The decisive final assertions are zero uncovered keys and PASS full profile coverage.

Fresh h39/37/35 replay passed 37 profiles and 3,819,067 options, with exact full prefilter coverage for all three orders. Fresh h33, h31, h29 and h27 replays passed respectively 65, 162, 305 and 440 profiles with full coverage. Their option counts and the completed h25 result are recorded in the final replay appendix.

## 8. h=25 unblocked and guard-cover refinement

The enlarged insertion-capable set is P'=P union the degree-four tied A vertices. In D or a C-double branch, every member of P' must touch one of the added lows, or it could enlarge the removable K-set. This leaves at most two, and prohibits degree-four tied members. In C a tied vertex cannot be an attachment endpoint by the margin rule. The same pair obstruction therefore applies to P'.

With two tight degree-three vertices, their labels two and three are consumed. An ordinary useful guard must have i=1,c=3,l=0 and label in {4,5,6}. A heavy useful guard has a strict tight neighbor and at most two selected P' neighbors; its cap is six plus the indicator that there are at least three B-heavy vertices, plus the edge indicator of that selected pair. Such a guard cannot touch a degree-four tied vertex because its margin is one.

The additional guard-cover exchange is sound. Two nonadjacent ordinary guards whose common A-neighbor set has a universal vertex v permit replacing v in A by those two guards. Every retained A vertex that could lose two outside neighbors gains v through the universal property. Thus these guard pairs must be adjacent; since ordinary internal degree is at most one, all forced adjacencies must form a matching.

I inspected the complete finite guard-cover search. It enumerates up to six selected P' vertices, all fragile/nonfragile counts, all induced graphs compatible with fragile internal degree at most two, and the tied clique. Relabeling the fragile vertices first is without loss of generality; tied vertices are fragile. Distinct available labels are assigned to guards, as required by the original odd distinctness.

Three selected-neighbor ordinary guards need no abstract outside endpoint. A guard with only two selected neighbors receives one abstract outside vertex; at most three ordinary guard labels remain, so three outside names suffice for every equality partition. Unknown outside adjacencies are relaxed. The universal-common-neighbor test is applied only when its required edges are known; skipping unknown cases weakens the constraint. Two-selected-neighbor guards are guaranteed free of tight neighbors only when a=0 or under saturation, exactly as encoded.

Heavy guards cover at most one selected pair and are bounded in number by min(t,2(a-z)). The recursion takes a guard covering some still-uncovered pair; any real covering family admits such a subfamily. Removing guards cannot introduce a forced-matching conflict. The coarse available-capacity pruning follows from the remaining distinct labels and is an upper bound. Thus a failed guard-cover search is a valid necessary-condition contradiction, rather than a completeness assumption about possible neighborhoods.

The attachments-v2 wrapper adds structural impossibilities and allowed-p tests, then enumerates either p-specific augmentation branches or all heavy/ordinary endpoint class pairs in the matching case. The replay verifies old arrays before monkeypatching the option/features functions; it then checks exact equality of all new endpoint branch sets and exact equality of all profile keys to the old assignment prefilter. A base certificate is accepted only as the sole unbranched row. No uncovered key or failed branch can be hidden by that structure.

## 9. Replay evidence and scoped acceptance boundary

The literal initial arrays were fetched from B73's commit cc51be9e955f2d21d64ef665d372822b65ee8a0e. Their exact Git blobs are:

| Array in sims/review-agent73/initial | Exact blob |
|---|---|
| odd-frontier-33.json.gz.b64 | f17ce1e26974985acd2e0630cca7369f838f3af4 |
| odd-frontier-31.json.gz.b64 | 7d0089432704fa4d5c86e08ad184cdb9f9ee84d1 |
| odd-frontier-29.json.gz.b64 | a45b80f244f6455d1ebbdde486e14bdb27043c37 |
| odd-frontier-27.json.gz.b64 | 2d69113ca66b90dbf36a2c188264bea55a75ac01 |
| odd-frontier-25.json.gz.b64 | 577c8c0c6549ba821d793ed80ab9177ca703e649 |
| attachments-v2-residue-25.json.gz.b64 | 2b4bf31497687f6acac929bc821290becb33e94b |

The exact remaining blobs, source paths and transport check are in transport_manifest.json. All 46 materialized source/certificate files matched their expected Git blobs. Raw local replay logs retain every command's mathematical output, including the old prefilter residuals. The final appendix below states completion and exit status, without interpreting a residual-prefilter FAIL line as a combined-proof rejection.

Within the audited hypotheses, the analytic reductions and source correspondences above support acceptance. Complete original acceptance additionally uses the direct graph/RUP boundary for even h<=16, the subsequent odd h<=23 compression/frontier proof, and its exact graph receipts. Those belong to the root and marker-review partitions. This note does not independently claim those unrun graph replays or a novelty review.

## Appendix: completed fresh literal replays

Every row below completed with process exit status 0. No LP proposal generator was used. The full flags invoke the old assignment prefilter, whose successful exclusions are independently certified by exact integer dual checks, and whose residuals are matched exactly to the preserved certificate keys.

| Orders | Distinct covered local profiles | Certificate records | Local options checked | Full coverage result | Log in precompression_sources |
|---|---:|---:|---:|---|---|
| h39,37,35 | 37 | 37 | 3,819,067 | PASS at each h | replay39_37_35.log |
| h33 | 65 | 65 | 3,694,422 | Zero remaining keys; PASS | replay33.log |
| h31 | 162 | 162 | 6,166,663 | Zero remaining keys; PASS | replay31.log |
| h29 | 305 | 305 | 7,760,742 | Zero remaining keys; PASS | replay29.log |
| h27 | 440 | 440 | 7,927,675 | Zero remaining keys; PASS | replay27.log |
| h25 | 595 | 605 | 7,477,099 | Exact 148 D and 447 C keys; PASS | replay25.log |

The five newly preserved initial h33/31/29/27/25 arrays account for exactly **1,577 certificate records and 33,026,601 local options**. At h25, 577 old records cover 577 profiles; the 18 remaining profiles are covered by 13 structural records and 15 endpoint records. The new endpoint records check 129,945 options and have minimum finite bound 114684680017/8820000000>13. The full h25 total includes 343 matching-C old records, 86 double-C old records, and 148 D old records.

The even local replay log replay_even_analytic.log records all 434 h30/h28 conditional cases, all 74 balance and 74 matching records, all 32 flex records, all 13 final h18 branches, and all 139 strict16 local records. The explicitly counted even local options total 338,687. Combined with the odd incidence/frontier rows above, the fresh local-option total is **37,184,355**. This count excludes the old assignment-prefilter option generation and all graph enumeration.

The separate replay41.log records the 4,010 h41 integer assignment-dual exclusions. The earlier finite-cap and Director arithmetic replays are described in early_bridge.md.

Reproduction for the large odd rows, from precompression_sources:

    python strict_cut_odd_augmentation_agent18.py 41
    python strict_cut_odd_incidence_agent18.py incidence.json.gz.b64 --full 39 37 35
    python strict_cut_odd_frontier_agent18.py odd-frontier-33.json.gz.b64 --full 33
    python strict_cut_odd_frontier_agent18.py odd-frontier-31.json.gz.b64 --full 31
    python strict_cut_odd_frontier_agent18.py odd-frontier-29.json.gz.b64 --full 29
    python strict_cut_odd_frontier_agent18.py odd-frontier-27.json.gz.b64 --full 27
    python verify_attachment_v2.py 25

The even h<=16 local replay reads MODES and COUNTS as literal data from the pinned replay_even.py using Python's AST, calls the pinned strict16.verify on every preserved record, and checks the exact disjoint union with the direct profile set. It does not import, stub, or execute the graph solver. The root review supplies that separate direct-CNF/RUP evidence.
