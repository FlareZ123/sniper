# Agent26 independent finite-frontier audit for WOWII384b

## Verdict and assurance boundary

**ACCEPT the finite-domain coverage and the additional graph correspondences inspected here, conditional on the inherited reduced-graph theorems.** No required finite branch is missing from the preserved accepted evidence. This note is part of the one persistent Agent26 review; it is not another reviewer or another original-solution vote.

I independently expanded the finite manifests, derived the analytic replacement sets from the actual profile data, and checked a bijection between every required finite key and its successful receipt. I reconstructed the h=13, m=3 sandwich argument, the h=13, m=1 AM guard-count argument and strengthened encoding, and the two exact graph-model versions used by the five surviving m=3 RUP cases. I executed the sandwich program and regenerated the nine relevant CNFs to compare their literal SHA-256 values with the accepted inputs.

The large RUP proofs and the expensive h=11 enumeration were **not rerun** here. Their evidence is the completed, pinned execution records preserved by Agent73. The independent Agent26 source audit of the generic leaf/anchor models, even model and standalone checker is in one_marker_and_cnf.md; the complete h=11 generator audit is in early_bridge.md. My exact receipt accounting does not transform a receipt into a fresh execution. Conversely, an incomplete, rejected or intentionally skipped producer is never counted as a successful proof.

The inputs in this note were read at repository commit cc51be9e955f2d21d64ef665d372822b65ee8a0e. Agent73's full review is blob 41c96614ae28863a5eede181387204d2fff4390d; its mathematical source checkout is 8883fb33ca3d2ff52fc665580740c79bbd230541. The preserved CI records specify run 47442491118 and the latter proof checkout, separately from workflow head 48ff33d4cffcb61fa284c6ec9bcce8a9a6ecd938.

## 1. Exact terminal frontier: why both partitions are correct

The frozen frontier contains 60 rows, each giving an order, six-entry profile, marker side type, heavy split k and a list of anchor classes. Expanding those lists gives exactly 172 distinct (row, anchor) keys.

The earlier grouped manifest has rows 0, 2, 3, 5, 6, 8. Their anchor lists contain 12 keys. The earlier fixed manifest has 105 distinct keys and is disjoint from those 12. The remaining 55 keys consist of 49 MM keys and six special terminal keys.

The general MM theorem in complete-candidate-agent35.md applies whenever the marker type is MM, (a,u,z,b)=(1,0,0,1), and s>t+2. Its proof has no order, anchor or k restriction. Applying that predicate directly to every actual frontier row, before looking at a claimed result, produces 65 keys. Forty-nine are the old terminal MM keys. Sixteen occur in the old fixed list:

| Frontier row | Newly analytic anchor classes |
|---:|---|
| 32 | 3, 7, 9, 10 |
| 33 | 3, 7 |
| 56 | 3, 7, 9, 10 |
| 58 | 3, 7, 9, 10 |
| 59 | 9, 10 |

Thus 105=89+16 and 65=49+16. The exact disjoint decomposition is:

| Basis | Keys |
|---|---:|
| Six grouped RUP certificates | 12 |
| Necessary fixed-anchor RUP certificates | 89 |
| General MM theorem | 65 |
| AB theorem, row 47 anchors 3 and 7 | 2 |
| Order-17 AM theorem, row 52 anchor 10 | 1 |
| Order-15 AM theorem, row 35 anchors 7 and 10; row 36 anchor 7 | 3 |
| **Total** | **172** |

I checked every row's order, profile, side type, k, anchor and disposition against the preserved full-frontier-coverage.tsv. That TSV predates the final AM15 analytic replacement and still calls the last three keys INTERVAL_AM_H15. It identifies exactly the same three keys; this is a change of proof basis, not an unexplained change of domain. The independent Agent26 terminal audit covers the three replacement theorems.

The 89 required fixed receipts have the exact expected key set, mode, near=1 and depth=2. Every receipt records PASS from the same standalone checker source, blob 5553d1a3adbc4be06b10a0f73c268207c2042790. For every record I matched the stated variables, input clauses and checked learned count to its checker output, and matched both CNF and proof hashes against the required manifest and the old-105 coverage manifest. The six grouped receipts likewise match all four fields in their earlier checkpoint records, including the exact checked-proof hashes.

The required learned-clause total is 557,098 fixed plus 51,961 grouped, or **609,059**. The preserved five already-completed redundant MM receipts and eleven intentional skips form a disjoint exact partition of the additional sixteen MM keys. All five completed receipts have valid PASS records; all eleven skips explicitly identify the analytic theorem as their basis. No skip is represented as solver UNSAT or as RUP acceptance. The old driver's nonzero exit therefore does not leave any required key uncovered.

As an alternative historical route, I parsed the final interval log: each of the five order-15/AB anchors has both tight-label cases, and the order-17 anchor has all four B normalizations times all five A normalizations. This gives exactly 30 EXCLUDED records, totaling 110,873 nodes. The six normalized AM15 cases contribute 53,306 nodes. The present Agent26 route uses the independently reviewed terminal analytic lemmas; this accounting does not claim a new audit or execution of the optional interval implementation.

## 2. Early leaf manifest: 127 necessary cases, exactly accounted for

The marker audit in markers.md independently reconstructed the compact m=2 residual domain and the order-independent applicability of the four later nonregular theorems. Of the 80 earlier nonregular m=2 rows, 67 are analytic and 13 need finite graph evidence. The 194-row leaf manifest contains those 80 rows and 114 order-13 m=1 rows. Therefore the required subset is exactly 114+13=127.

The necessary two-marker profiles are:

| Order | Profiles still requiring finite graph evidence |
|---:|---|
| 13 | 000140, 000150, 010121, 010140, 011122, 011131, 110012 |
| 15 | 000020, 000120, 000140, 000150, 011122, 100020 |

Here a six-digit profile abbreviates (a,u,z,b,s,t), not a vertex identifier.

I parsed the original manifest and every preserved local/CI passing record into exact (h,m,profile) keys. The 43 local records contain fourteen necessary keys and 29 analytically redundant keys. The CI package contains 113 unique necessary keys, in four completed jobs of 29, 28, 29 and 27 records. The local and CI key sets are disjoint, and the union of the necessary fourteen local keys and all 113 CI keys is **exactly** the required 127-key set. There are no duplicates, missing keys or substituted profiles.

Every passing line contains the input CNF hash, accepted proof hash and actual standalone-checker output. The original learned-clause count metadata agrees with the original manifest. All necessary records also reproduce their original producer mode and learned count. One redundant local case, (13,2,011132), was regenerated with the standalone producer and 16 checked additions instead of the original Z3 trace's 189 additions. Its line correctly distinguishes the original count from the new actual count. Changing a proof producer or obtaining a shorter accepted proof is harmless; this particular case is not needed after the analytic replacement anyway.

The separate last order-13 one-marker profile 000060 is not silently included in these 114 old one-marker rows. Its complete treatment is the next section.

## 3. The final order-13 one-marker profile

The necessary profile is (a,u,z,b,s,t)=(0,0,0,0,6,0), with six heavy A vertices, five ordinary B vertices and one marked pair. Every A vertex has i+e>=2 and c+e>=3. Every B vertex has i+e<=1, c+e>=3 and c>=2. A marker has a nonempty external high neighborhood because its triangle label is at least two.

The unordered marker-side types are AA, AB, AM, BB, BM and MM. If a marker is B-only, A plus the marked pair is feasible: each selected A loses at most one marker neighbor and retains at least two B neighbors, and both endpoints have a B neighbor outside. Thus BB and BM are impossible. The remaining four named types are exhaustive.

### Independent reconstruction of the AM guard reduction

In AM write p for the A-only marker and r for the mixed marker. A B guard has c=2. Ordinary status and c+e>=3 force i=0, e=1, with its marker neighbor r. Its three-vertex high neighborhood consists of two A vertices and r, so its label is two or three; it must meet an r-adjacent A vertex, and label three requires both A neighbors to meet r. Hence there are at most two guards.

There are at most four semitight B vertices with c+e=3. If all five were semitight, their distinct labels bounded by six would be precisely 2,3,4,5,6. The label-six vertex must have type (i,c,e)=(1,3,0) and a clique neighborhood. Its B partner would have the same three A neighbors, no marker neighbor and the first vertex as its sole B neighbor, also yielding label six.

Call an A pair blocked when it is an edge with an endpoint satisfying i+e=2. Every other A pair must have a common semitight B neighbor: otherwise selecting B and that pair gives seven feasible units. A guard covers one A pair; another semitight covers at most three. Thus, for g guards and E blocked pairs,

    15-E <= g+3(4-g), so E >= 3+2g.

Selecting B, one high-internal A vertex and the marked pair shows that every A vertex of internal degree at least two must meet a guard or be a marker's unique A neighbor. An A vertex of internal degree two and no marker adjacency must therefore meet a guard. At most one such vertex can occur when g=1 or g=2, because every guard has an r-adjacent A neighbor, and the label-three guard has two. When g=0 none can occur.

For g=2 the blocked-edge lower bound is seven. If l_j counts A vertices with i+e=2 and internal degree j, the upper bound E<=2l_2+l_1, with l_2<=1 and l_1+l_2<=6, forces l_2=1,l_1=5. Then every A vertex is in this set and every internal edge is counted twice, making E<7. Therefore g=2 is impossible.

For g=0, if both markers have unique A neighbors, at most two A vertices have any marker incidence; every other A vertex would need internal degree at least two and yet cannot meet a guard or be a unique marker neighbor. If every A internal degree is at most one, the blocked-edge lower bound forces a perfect matching of three edges. Four semitight triples must then cover twelve A nonedges with their twelve available pair slots. Each triple avoids every A edge, so its vertex has triangle label at most three, impossible for four distinct labels at least two.

The remaining g=0 possibility has exactly one unique marker neighbor x with internal degree at least two. Every other A vertex has i=e=1. The A graph is a star at x plus disjoint edges; its star degree is three or five, and it has four or five edges total. Four semitight triples are needed to cover the ten or eleven nonedges. Their labels lie in 2,...,5 and are distinct, hence they include four and five. The total number of A-edge pair slots across the four triples is at most |E(A)|-3<=2. But labels four and five require at least one and two such slots respectively. This contradiction excludes g=0.

Only g=1 remains, exactly as encoded.

### Strengthened CNF additions

I read the complete strong_cut_matching_agent36.py rather than relying solely on its receipt. A flipped cut is oriented so its larger side has size at least q. The lost/gained crossing-edge counters impose L>=R, strictly when that side exceeds q. The Boolean called more is exactly L>R. Thus the lexicographic tight/heavy inequalities are disabled only when the alternative cut is strictly worse. At equality and size q the outside and inside counts correctly compute c+e and i+e on the new larger side; its tight count cannot decrease, nor can its heavy count decrease when the tight count ties.

The MM and AM exact-label construction counts every high triangle and the one low triangle at each marker. It ties every old retained threshold to the corresponding exact threshold. Strict ordering between adjacent members of each contiguous interchangeable W class implies all within-class labels are distinct. All other pairs receive explicit exact inequality clauses. No unjustified order is imposed between the two differently typed AM markers.

The AM additions transcribe precisely the proved guard, semitight, blocked-pair, l_2, unique-neighbor and r-incidence necessities. They do not assume any converse. In particular the guard-hit strengthening when p has one A neighbor is valid: p then has label two, so any guard has label three and both of its A neighbors meet r.

The four source formulas were newly regenerated here, without invoking a SAT producer. Their variable counts, clause counts and exact CNF SHA-256 values all match the accepted inputs:

| Branch | Variables | Clauses | Accepted evidence |
|---|---:|---:|---|
| AA | 24,913 | 236,762 | RUP, 2,441 checked additions |
| AB | 24,913 | 236,749 | Root propagation conflict |
| MM | 30,415 | 318,648 | RUP, 12,605 checked additions |
| AM, g=1 | 31,049 | 321,945 | RUP, 7,642 checked additions |

The actual regenerated hashes are preserved in h13_strong_cnf_regeneration.out. These are precisely the four branch hashes in the source and in Agent73's accepted log.

## 4. All six surviving three-marker finite cases

Applying the already-audited analytic predicates to the compact residuals leaves exactly:

| Order | Profile | Finite basis |
|---:|---|---|
| 13 | 001132 | Sandwich enumeration |
| 15 | 001132 | Exact graph CNF |
| 15 | 001142 | Exact graph CNF |
| 15 | 100042 | Exact graph CNF |
| 17 | 001142 | Sparse exact graph CNF |
| 17 | 101043 | Sparse exact graph CNF |

The five RUP receipt keys agree exactly with this table after removing the sandwich case. The separate rank-capped variants used historically for some order-19 cases are unnecessary on this shortened route; I make no independent implementation claim about those unused variants here.

### The order-13 sandwich is complete

For profile 001132, z is the unique A tight, b the unique B tight, and both B heavies must neighbor z. This exhausts z's cross-neighbors, so z and b are nonadjacent. Of the three A heavies, b meets exactly two.

Adding a marked pair to A can fail only through a confined endpoint or an A blocker of type c=1,e=2,i<=1. A blocker meeting b would have only its partner edge among its high neighbors: its possible sole A neighbor is z, neither z nor b meets P, and zb is absent. Its triangle label would be one. Thus only the A heavy omitted by b can block a pair, and at least two pairs have confined endpoints.

Selecting all three pairs together with z and b forces some marked endpoint to have no W neighbor. Relabeling z's A neighbors as 1,2 and its B neighbors as 5,6 leaves two possible positions, 1 or 3, for the A heavy omitted by b. The ten remaining W edge decisions exhaust every skeleton. The filters use only necessary cut-margin, tie-clique and z/b-label conditions.

If all pairs have confined endpoints, their orientations and the P-only endpoint give exactly the first upper graph. If one pair has no confined endpoint, the omitted A heavy blocks it and meets both endpoints; the P-only endpoint must belong to one of the other pairs. This gives the second upper graph and all its forced edges. Thus every hypothetical graph lies in at least one of the enumerated intervals.

A five-unit packing in the lower graph remains feasible after edge addition. An upper graph whose sorted triangle counts fail to dominate 2,...,14 cannot contain a realization with thirteen distinct labels at least two. Both rejection directions are therefore sound. The code counts each marked low correction exactly once and enumerates all binomial(10,5)=252 unit selections.

I executed the unchanged standard-library program. It completed with:

    mode 0: 150 skeletons, 6 packing exclusions, 144 rank exclusions
    mode 1: 56 skeletons, 45 packing exclusions, 11 rank exclusions
    PASS all 206 sandwich cases

The observed output is preserved in h13_sandwich_replay.out.

### The five RUP formulas correspond to the mathematical cases

For the three order-15 cases, matching_cnf.py gives exact edge variables, exact totalizers, all high triangles and marker corrections, distinct labels, legitimate within-class/pair symmetries, every W cut and all 924 six-unit selections. The spare variable used in anchor clauses can always be set true and creates no graph restriction. Strict cut inequalities for an unbalanced alternative follow because a maximum W cut with more than q vertices on one side would itself supply too many feasible singleton units.

For the two order-17 cases, sparse_model.py starts with the same exact graph and label model, then selects only 66 one/two-flip cuts and 632 near-side unit constraints. Taking a subset of necessary constraints is safe for an UNSAT exclusion. A selected singleton is omitted from a failure disjunction only when its class outside-degree lower bound, minus every possibly lost selected neighbor, still guarantees at least two outside neighbors.

The sparse additions are the already-reviewed nonadjacency of degree-three tights, the margin-two condition at B neighbors of an A tie, exact new tight/heavy counts after flipping a tied tight, and the local triangle budget. For the latter, 2L+B<=R and B<=U give the bound on edges incident to nonheavy neighbors; heavy-heavy and heavy-marker edges are added separately. The center consumes one own-side or marker-incidence slot exactly when specified by used. The conditional bounds exclude the center from its heavy class population, include the marker's one low triangle, and retain every actual local option.

I newly generated all five formulas and streamed their literal DIMACS bytes through SHA-256. Every hash, variable count and clause count matches the corresponding accepted receipt. The order-17 unit/cut counts also match 632/66, and the order-15 unit count is 924. The regenerated identifiers and counts are in m3_cnf_regeneration.out. This closes the link between the audited mathematical generators and the formulas to which the preserved actual RUP checks apply, without duplicating proof production.

## 5. Even and small-order evidence interfaces

The exact even replay mode table contains 80 profile keys. Its one split profile, k=7 and profile 1232, has complementary branches: mode d with branch 0 and mode n11 with branch 1. Expanding it yields exactly 81 required (k,profile,mode,branch) keys.

I compared that set with all 74 local and seven CI accepted records. The records are unique, their union equals the required set, every checker exit is zero, every output records an actual RUP conflict, and every record has a well-formed CNF and accepted-proof hash. The generic mathematical correspondence of these even formulas is in the independent Agent26 propositional audit. No rejected or truncated earlier attempt appears in this required set.

For h=11, Agent26's early_bridge.md audits the complete source: connected extension, invariant canonical refinement, genuine twin automorphisms, safe future-triangle pruning, four-complement filters, marker recursion and final exact leaf/complement checks. I checked the preserved full-execution log against that source pin. Its final counters are 960,173 canonical final graphs, 527,870,878 marker configurations, 438,403 distinct-label configurations, zero exact survivors and zero leaf survivors. The log explicitly records assertions enabled and no node or time cutoff. Repeating this expensive completed enumeration would add no missing case to the present coverage audit.

## 6. Reproduction, exact pins and remaining scope

The new independent finite_coverage_agent26.py checks 41 transported input Git blobs, reconstructs the branch sets, checks all receipt/manifest correspondences above and returns PASS. Its complete output is finite_coverage.out. It does not import a SAT solver, call a proof producer, or equate receipt text with a new proof check. The compact-domain predicates it imports were independently reconstructed and tested in the earlier marker audit.

Both independent checkers are portable. Place finite_coverage_agent26.py, independent_marker_coverage26.py and finite_transport_pins.json together in sims/review-agent26. They default to the canonical sibling sources already in the repository. From repository root run:

    python3 problems/wowii-384b-distinct-triangles-2domination/sims/review-agent26/finite_coverage_agent26.py

An explicit --sources argument may name the problem's sims directory. The receipt and proof inputs are resolved from that tree, without copying them into the review directory. The pin map's transport-relative keys are translated to their original canonical paths before checking every Git blob.

After changing only path configuration, I ran the independent marker checker against its existing transport directory and the complete finite checker with:

    python3 review26/finite_coverage_agent26.py --directory review26

Both exited zero and retained the same full PASS results. The actual compact integer replay and sandwich execution described above are separate completed runs; the path adjustment did not rerun expensive proof production.

Selected exact pins, all relative to problems/wowii-384b-distinct-triangles-2domination:

| Input | Git blob |
|---|---|
| sims/one-marker-agent11/frontier.txt | d68ede0ae7af823c071797439ff713574a9d12cf |
| sims/one-marker-agent11/frontier-first-checkpoint.txt | baa5c8033e01f564d4017bbbf985a3857ff663fd |
| sims/one-marker-agent11/anchor-checkpoint-manifest.txt | 355ac878ef29fd002b8e2583f7b8df49af5e22b3 |
| sims/review-agent73/one-marker-final/anchor-rup-receipts.jsonl | 70a9bdf532000f01e3901cac6c1e9c5eb96af76b |
| sims/review-agent73/one-marker-final/grouped-rup-receipts.jsonl | defe2493a479af66726d6450410cf0ac076effae |
| sims/review-agent73/one-marker-final/full-frontier-coverage.tsv | c459be28ab8aa82e9097fc78d849c0886385e690 |
| sims/review-agent73/local-receipts.json | b4f340721df161c3b7d202806f2e3e289dd92c00 |
| sims/review-agent73/ci-leaf-receipts.json | 4bfbfb327600e6681889b2463ae13b9c08aa5e6b |
| sims/review-agent73/ci-even-receipts.json | cec08f7c0c12f95473528ad32bae4a7f8c3436d4 |
| sims/review-agent73/m3-required-receipts.json | 510bd404b542b344af8b8549c9ece298e933a543 |
| sims/review-agent73/h13-final-branches.log | ab0328a0cd808dd759fc3369cd5d30d3ad7857b3 |
| sims/review-agent73/h11-replay.log | 647430a7cf89e538618032272b2ca2a2a94ecac0 |
| sims/h13_matching_sandwich.py | 4edf23c2503d25dd42ecd8c207b23f27fed385f9 |
| im-results/h13-m3-matching-sandwich-agent3.md | 1bcd1a1af44ef74f9788173cdf43d2874a80f56d |
| sims/strong_cut_matching_agent36.py | 6343ce1e9e69905bc3b34d719bd6168fe1e9db15 |
| im-results/h13-matching-complete-agent36.md | dffa051213d8fff2bd0187988541fc23f4006fad |
| sims/odd-matching-graph-agent3/matching_cnf.py | cc289a9d0675ee4d41198d23fd0d4dd1500e577f |
| sims/odd-matching-graph-agent3/sparse_model.py | e29a1dcce76d76ac95eb38d19be1227d00949507 |
| sims/odd-matching-graph-agent3/replay_h15.py | 0c1c500297be525ad0a7eea8fbacfce16a616ec8 |
| sims/odd-matching-graph-agent3/replay_sparse.py | 8ca7c8fbe50a1d0b0c708922c977c3cfbdb5f0e5 |

The complete input map is finite_transport_pins.json. The two marker proofs and inherited compact-domain checks are pinned separately in markers.md.

There is **no remaining finite coverage obligation in this assigned interface**. Whole-original acceptance still requires combining this result with the independent initial reduction, precompression exact certificates, correlated sampling, one-marker integer replay, terminal analytic lemmas and original-statement/source review. Those components are assigned elsewhere within the same Agent26 review. This note does not by itself assert their completion, a Lean formalization, or external publication.
