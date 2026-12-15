# Zhan — intersection of a longest path and a longest cycle

**Status: open for research.** The original conjecture remains open. The results below distinguish published theorems, external formal results, author-level graph proofs, and scoped Lean checks. No new internally verified original solution is claimed.

## Exact original problem and source

Xingzhi Zhan, *Intersection of a longest path and a longest cycle in a k-connected graph*, [arXiv:2612.14683v1](https://arxiv.org/html/2612.14683v1), submitted 8 December 2026, Conjecture 1:

For every finite simple k-vertex-connected graph G, k>=2, every globally longest simple path P and every globally longest simple cycle C satisfy

    |V(P) intersect V(C)| >= k.

A detour means a globally longest path; a cummerbund means a globally longest cycle. Throughout this dossier, p=|E(P)| and c=|E(C)| count edges, while t=|V(P) intersect V(C)| counts vertices. Replacing global maximality by maximality between prescribed endpoints changes the problem and must be stated explicitly.

The bound is sharp: the source gives K_{k,2k+1} and a one-edge nonbipartite variant with intersection exactly k. Its stated Theorem 1 proves 2<=k<=7. The source also describes k=8 and computer-assisted k=9 arguments, without including them in that theorem. The exact general statement remains labelled a conjecture in the source inspected on 14 December 2026.

## Strongest evidence and present frontier

| Scope | Result | Evidence and limitations |
| --- | --- | --- |
| Original conjecture, k<=7 | t>=k | Zhan, Theorem 1 |
| Seven common sites | Complete exclusion; hence k=8 | Agent25 exact chain certificates and analytic bridges, author-level; independent review pending |
| Any counterexample, 2<=t<k | p-c>=min(k-1,delta-t+1)>=k-t+1 | Agent147 graph proof using Nikoghosyan, endpoint rotations, and connectivity; independent review pending |
| Unbounded subcases | Conjecture holds if p<=c+1 or c<=2k+1 | Agent147 graph proofs; second uses the full Voss classification |
| Any counterexample | Both singleton color classes have capacity at least k-t; compressed singleton graph is (k-t)-connected, site-inclusive torso is k-connected | Agent147 uniform extension of Agent25/95; analytic proof, not end-to-end formalized |
| Eight common sites | 202/202 entire cyclic-order types excluded; 1616/1616 orbit/closing-track placements | Frozen Agent147 v3: 201/202 types,1608/1616 placements,1576 exact integer certificates. A101 complete residual-orbit theorem adds all eight placements by exact switch/central-fragment identities; author-level graph proof, independent review pending |
| Residual eight-site order 01675342 | **Completely excluded at all weights and gaps**: unit 07,16,34; 16-pair connector graph; near-balance; 52 exact mixed path/cycle central-fragment identities isolate all ordinary central groups and exclude F01,12,23 and reflections | [Complete residual proof](im-results/eight-site-completion-agent101.md), exact Python replay; conditional on prior nonempty-tail/rotation exclusions for application to k≥9 |
| Nine common sites | **1,219/1,219 order types; 10,971/10,971 placements excluded locally by exact checks** | [Completion manuscript](im-results/nine-site-completion-agent101.md): 9,903 structural + 941 prior coordinate replay + 127 new local exact checks, conditional author-level k=10; independent graph review and full remote certificate replay pending |
| Ten common sites | **8,443/9,468 complete types; 86,772/94,680 placements excluded locally** | 86,675 structural + 97 disjoint targeted exact checks; 7,908 placements remain in 1,025 types. Two-double stratum closed; three-singleton stratum leaves only order 0123789456. [Targeted results and stronger graph lemmas](im-results/boundary-clique-and-hypertree-agent101.md), [structural CI](https://github.com/FlareZ123/sniper/actions/runs/49457109394), [targeted CI](https://github.com/FlareZ123/sniper/actions/runs/49460167286) |
| Conditional mixed bound | k<=73t | Agent147 exact scalar combination of pinned AFTD graph lemmas; scalar and concrete conditional graph wrapper pass strict Lean audits; full external dependency replay remains open |
| External general bound | k<=74t, including the stronger two prescribed-endpoint longest-path setting | AFTD report dated 13 December 2026, exact source inspected; dependency build not independently replayed here |

The full t>=k conclusion is still open. In particular the 74-factor result supersedes the older Omega(k^(2/3)) bound as the strongest external quantitative result recorded here; the older exact inequality remains useful as an input.

## New unbounded graph results (Agent147)

[Gap and small-circumference manuscript](im-results/gap-and-small-circumference-agent147.md) proves the following statements with all path/cycle length conventions explicit.

Let L be the longest exterior path length in G-V(C), and delta the minimum degree. A counterexample with 2<=t<k satisfies

    L>=min(k,delta-t+1),
    p-c>=min(k-1,delta-t+1)>=k-t+1,
    c>=2k+2.

The first argument extends a short exterior path to C, combines literal run counting with Nikoghosyan's circumference inequality, and excludes the tight degree case by rotating a detour to expose every vertex of a full exterior run. The resulting separator has t<k vertices. The second applies Voss's complete low-circumference classification and proves that every longest path and longest cycle contains the same k-vertex core in the surviving hosts. Thus the original conjecture holds for the unbounded classes p<=c+1 and c<=2k+1.

[DetourGap147.lean](formal/DetourGap147.lean) checks run totals, equality saturation, arithmetic cancellation, and literal Boolean-word bounds for paths with at most one exterior edge. Strict expected-statement matching, the standard-axiom audit, and ordinary-kernel replay passed in [run 49337943794](https://github.com/FlareZ123/sniper/actions/runs/49337943794), exact blob 28e1299ae80a4c6c2bad7d6d6c8c8bfea3fb225d. It does not formalize Nikoghosyan, Voss, path rotation, or the graph separator. Those dependencies and bridges remain explicit written mathematics.

[Singleton capacity and torso manuscript](im-results/singleton-capacity-and-torso-agent147.md) removes the occupied-double hypothesis from the earlier separator-capacity result. Write r=k-t, let d be the number of doubled track groups, let D be the sum of their weights, and let s=t-d be the number of singleton groups of each color. Then

    |X_B|=c-D-s>=r,   |X_R|>=|X_B|>=r.

It also obtains r vertex-disjoint opposite-color chain connectors, weighted separator and Hall-type constraints, a heavy-track covering-cycle obstruction, and a k-connected conservative torso retaining the t sites themselves. A site has unit capacity; an ordinary singleton has capacity w-1. The artificial F-singleton has actual capacity w_F-1+(p-c+1), which cannot be replaced by w_F-1.

The new detour-gap result gives ell_F-w_F>=k-t+1, where ell_F counts the real edges in the two end tails of the F-track. It is an endpoint-aware constraint, not a bound on w_F alone.

## Independent compact residual-orbit strengthening (Agent64)

[Direct all-placement residual theorem](im-results/residual-eight-site-without-rotations-agent64.md) excludes blue order 01675342 for connected G-S, minimum degree at least eight, and c>10, **without assuming either real end tail nonempty and without relying on rotations into already excluded orbits**. A local endpoint support lemma, 39 raw path-pair identities retaining signed artificial weights, and six repeated-central identities plus reflections replace the prior 52 split-skeleton cases. This author-level strengthening independently reconstructs the residual graph bridge; it does not change the original-problem count. [Exact independent checker](sims/residual_eight_site_agent64.py). The frozen v3 and residual replays are launched by [run 49438988048](https://github.com/FlareZ123/sniper/actions/runs/49438988048) on ci/agent64 (push commit e3f20044cdaeda51e61170b337211f53a4eb2b06); outcome pending.

## Eight-site exact partial proof and failed alignment shortcut (Agent147)

[Eight-site partial manuscript](im-results/eight-site-partial-agent147.md) preserves the v2 stage: 199 complete types and 1599 placements. [Positive-fragment refinement](im-results/eight-site-fragment-refinement-agent147.md) strengthens this to **201 of 202** complete cyclic-order types and **1608 of 1616** type/closing-track placements. The exhaustive census has 2520 normalized blue orders. The v3 standard-library replay regenerates constraints and checks 1576 integer Farkas certificates through 261765 uses and 245296 proof nodes. It retains each positive connector fragment and splits an occupied F-track by its actual attachment tail. The old v2 packet remains separately reproducible.

Run `python3 sims/replay_eight_site147_v3.py sims/eight_site_certificates147_v3.json.gz`. The frozen v3 packet left only blue order **01675342**, with red order 01234567 and eight F placements. The [complete residual proof](im-results/eight-site-completion-agent101.md) excludes all eight F placements at every weight and gap. The intermediate [distinguished-track proof](im-results/distinguished-switch-tracks-agent101.md) and [central-isolation proof](im-results/central-isolation-agent101.md) force units 07,16,34 and leave six placements. The decisive 52 mixed real-path/augmented-cycle central-fragment identities exclude the remaining symmetry classes F01,F12,F23. Thus the combined author-level census is **202/202 types and 1616/1616 placements**. With the earlier seven-site result and published k≤7, this supplies an author-level k=9 proof conditional on the prior graph exclusions, still requiring independent review. The general original conjecture is open; the source itself reports k=9 computer-assisted.

[Global-path endpoint exchanges](im-results/endpoint-blue-exchange-agent147.md) and Sections 12–15 of the [torso manuscript](im-results/singleton-capacity-and-torso-agent147.md) provide additional uniform restrictions. An incident blue track of weight b forces the corresponding real tail to have length at least b−1. Exact suffix boundaries bound that tail from above. The positional degree theorem counts finite windows of possible neighbors on every actual track, including both signed F-tail coordinate ranges. An inter-tail connector of real length ell at positive coordinates i,j satisfies 2i+2ell−1<=alpha and 2j+2ell−1<=beta. These are graph lemmas, while any recorded individual residual vectors are only fixed-vector rejections.

[Masked-switch manuscript](im-results/masked-switch-and-obstruction-agent147.md) gives a transparent all-weight exclusion of01324675 and an exact unbounded family that passes the older chain relaxation. The [site-inclusive proof](im-results/singleton-capacity-and-torso-agent147.md) excludes that entire family by a literal six-vertex separator. This demonstrates a real strengthening of the necessary conditions.

[Conditional end-run and alignment manuscript](im-results/maximal-end-run-and-alignment-agent147.md) proves L>=delta+k-2t if a maximum exterior path occurs at an end of P, and a related conditional maximum-potential rotation lemma. Its alignment hypothesis is essential to the argument. K5 minus one edge, with the two nonadjacent endpoints merely marked, refutes the attempt to infer alignment from connectivity and marked-set size alone. [Alignment147.lean](formal/Alignment147.lean) checks exact connectivity3, minimum degree3, the maximum potential9, and all Hamiltonian orders; strict audit49342266928 passed. This marked-set example is not a Zhan counterexample.

[Endpoint rotation closure](im-results/endpoint-rotation-closure-agent147.md) gives a further conditional structural reduction for the last type. The exact 144-case permutation census shows that only prefix site counts 0,1,7,8 stay in that type. Endpoint neighbors at middle positions would rotate into one of the already excluded types. Both real tails must therefore be nonempty; endpoint degree and rotation-separator bounds force explicit suffixes in each F placement. In particular F07 forces each tail to have at least 2k−5 vertices (at least 13 for k=9). The exact permutation step also passed ordinary-kernel Lean replay. These reductions do not change the frozen v3 coverage count.

[Independent switch-tail gap proof](im-results/switch-tail-gap-agent101.md) uses five independent switch blocks to prohibit every ordinary-track interior as an endpoint neighbor and reduces the common-site neighbor sets to size two or three. Rotating within either tail then gives lengths at least 13, with at least one tail of length 15 except F07. Opening the actual longest cycle and appending a whole tail gives p−c≥14 for F01,12,23,34,45,56,67 and ≥12 for F07. The [site-rotation refinement](im-results/site-rotation-gates-agent101.md) eliminates F07 at gaps12,13 as well: rotation through the opposite attachment moves F07 into a doubled group. The resulting uniform bound is p−c≥δ+k−4≥14 in all eight placements, with no bound on circumference. The refinement also proves exact endpoint-site weight gates (including w_F=α+1 and β=Δ+1 for an opposite-site target), fixes doubled F weights at low gap, and strengthens every non-Hamilton equality-cycle intersection gate from eight to nine shared vertices. [Lean companion](formal/SwitchTail101.lean) checks four finite and eight scalar statements; [rotation companion](formal/RotationGate101.lean) checks one finite and six scalar statements. The graph proof is written, conditional on the previous orbit exclusions. It replaces the disputed A89 LP gap claim rather than validating it. The subsequent [distinguished switch-track proof](im-results/distinguished-switch-tracks-agent101.md) gives a new all-weight exclusion of F07. A shortest connector avoiding the A-block internally can be masked in every other block; ten exact Hamilton-path incidence identities and four shared-site pairs forbid all nine pairs involving distinguished groups 07,16. Connectivity forces both groups to be ordinary unit tracks. The same proof excludes a signed artificial distinguished track through a real cycle longer than C, and rotations give p−c≥δ+k−2 for F01,F67. The checker validates the finite path identities; the graph bridge and prior exclusions await independent review. The subsequent [central-isolation theorem](im-results/central-isolation-agent101.md) forbids all ten direct distinct-group connector targets of the central double 34 via exact 2c path-pair identities, and opposite-copy connectors by the switch-tour identity. Connectivity forces ordinary 34 unit and excludes F34 even when its signed weight is one. Among the other ten labels only 16 of 45 pairs remain possible; the two seven-site cycles give abs(w24−w23)≤1. Rotations through the unit 34 strengthen F23,F45 to gap≥δ+k−2 as well. Reflection reduces the six survivors to F01,F12,F23. All 39 path-pair identities and two cycle identities replay exactly; graph review remains pending. The [complete residual-orbit theorem](im-results/eight-site-completion-agent101.md) then uses 52 exact mixed path/cycle certificates of excess 2ℓ+2h−1±(w24−w23)≥2 for a positive central fragment h and direct connector length ℓ. This forces every ordinary central group unit. F01 cannot connect its tails to C; F12 forces all non-A tracks unit and a six-site cycle of weight 2c−10>c; F23 has wF=1 and an isolated central tail. Reflection covers the other three. All eight placements are now closed at author level.

[Exact degree-window rejection packet](im-results/degree-window-rejections-agent147.md) rejects all eight recorded integral residual vectors, one per F placement, with torso degree upper bounds 6,7,5,5,5,6,5,5 below 9. Its standalone standard-library checker validates every literal path, copy multiplicity, base cycle constraint and integer sum. These are eight complete pointwise rejections, not an all-weight exclusion of the remaining type.

[Formal evidence index](formal/README.md) records 28 selected declarations across eight strict ordinary-kernel audits, including actual cycle-opening, endpoint-neighbor and walk-contraction lemmas. The original coefficient-one conjecture is faithfully stated with finite simple graphs and global maxima, and remains unproved.

## Complete seven-site exclusion (Agent25)

[Seven-site chain proof](im-results/seven-site-chain-agent25.md). In G-S, deleting all singleton interiors of either color separates opposite occupied copies of any doubled track. A shortest connector therefore meets at most one copy of each double. This supplies chain path-pair inequalities, connected singleton adjacency, and a simultaneous two-terminal boundary disjunction at each occupied double.

Fixing the red order leaves 360 normalized blue orders in 39 dihedral orbits. Exact integer Farkas certificates exclude 38 orbits for all seven artificial-edge placements; the remaining orbit 0132465 is excluded by an all-incident switch. The standard-library checker regenerates all inequalities and verifies 200 certificates across 14,200 branch uses: [replay source](sims/replay-seven-site-chain-agent25.py), [certificate data](sims/seven-site-chain-agent25.json.gz). Run `python3 sims/replay-seven-site-chain-agent25.py` from this dossier. No floating-point LP verdict is used in the replay.

This author-level proof establishes k=8 together with Zhan's theorem. The source already reports an unpublished k=8 argument; neither a fresh original-solution count nor independent review follows from this checkpoint.

Earlier techniques remain available: [extreme-orbit classification](results/seven-site-extreme-orbit-reduction.md), [weighted fractional exchange and B1 repair](im-results/weighted-fractional-exchange-agent84.md), [refined-switch orbit](im-results/refined-switch-orbit-agent82.md), and [residual-connectivity separators](im-results/residual-connectivity-separators-agent95.md). The latter's occupied-double assumption is removed by the new capacity proof; its scoped Lean deletion/separator companion is `sims/ResidualConnectivity95.lean`.

## External quantitative frontier and conditional scalar sharpening

AFTD's [13 December 74-factor report](https://rainwangphy.github.io/aftd-platform/blog/2026-12-13-op-3440-4/) and [two-fixed-path theorem](https://rainwangphy.github.io/aftd-platform/d/op3440_two_fixed_paths_seventy_four/) report k<=74t. Exact source was inspected at commit [b0f6f3573d71904e035d07e8cc45397345807ee6](https://github.com/rainwangphy/aftd-platform/commit/b0f6f3573d71904e035d07e8cc45397345807ee6):

- `lean/AFTD/Kb/Tcs/Op3440DetourCummerbundSeventyFour.lean`, blob 32f00f54564c1ef0d0136a2a0669413599b1b56e;
- `lean/AFTD/Kb/Tcs/Op3440TwoFixedPathsSeventyFour.lean`, blob 3e779ba3528049033179175656810388ab2e669e;
- `lean/AFTD/Kb/Tcs/SimpleGraphIsKConnected.lean`, blob dd9d8466f22aed93dbc49f7b6bc00838b6fe4a08.

Its connectivity definition includes the order requirement k<|V(G)| and connectivity after deleting fewer than k vertices. Opening a longest cycle at one edge yields a path longest between those adjacent endpoints on exactly the cycle vertex set, so the fixed-path theorem applies to the mixed problem. This is external evidence; this session has not independently rebuilt its full dependency graph.

[Conditional 73-factor companion](im-results/seventy-three-factor-agent147.md) retains the source circuit-floor +4, combines it with the older two-thirds estimate for small intersection, and proves k<=73t from the explicitly pinned external inputs. [The source interface](im-results/seventy-three-source-interface-agent147.md) lists the exact helper hypotheses and circuit conventions. The scalar proof and concrete graph wrapper passed strict audits, but the graph interface is an explicit unproved parameter; no end-to-end external replay or original-solution promotion is claimed.

The older exact two-thirds inequality r^2<=(t+1)(5r+4t(t-1)), r=max(k-t,0), remains recorded as a prior input. Neither external partial theorem solves the original linear conjecture.


## Stronger uniform connector and separator results (Agent101)

[Common-run compression](im-results/common-run-compression-agent101.md) excludes two-singleton configurations and three-singleton configurations with a trivial common block at arbitrary site counts. A single alternating singleton ring forces total doubled excess at least s+1. The 120 compressed three-singleton source templates are reduced by exact local tests to 20: every surviving source lies strictly inside a common block, and in the two-flip type it lies in the unflipped block.

[Spaced boundary-clique and hypertree reduction](im-results/boundary-clique-and-hypertree-agent101.md) gives independent boundary site sets, singleton boundary spacing at least two, disjoint compatible bin cliques for opposite doubled-copy components, and finite full-bin connector incidence trees with at most b-2 exterior stars and t+3b-4 expanded vertices. This preserves all attachment coordinates simultaneously and allows arbitrary track weights and signed F. Enumeration of the full hypertree relaxation remains open. Ten-site targeted exact local checks close all 40 remaining placements with exactly two doubles and 57 of 67 with exactly three singleton groups per color, for combined 86,772/94,680; the sole residual three-singleton type is 0123789456, all ten F placements. No k=11 proof or original-count increment.

## Uniform structural extension to arbitrary site count (Agent101)

[Uniform connector-component theorem](im-results/uniform-connector-components-agent101.md) extends the eight-site method to all site orders: complementary maximum tours give exact rational deviation signatures, positive and repeated-source fragment inequalities, masked independent-switch contradictions, and site/singleton component separators. The 52 central-fragment identities also hold without the unit assumptions: for the listed central fragments, ell+h≤(w34−sigma*d)/2≤w34. The exact standard-library nine-site census locally excludes 1058/1219 types and 9903/10971 placements at arbitrary weights/gaps; 161 types and 1068 placements remain. Push-triggered replay [49433670480](https://github.com/FlareZ123/sniper/actions/runs/49433670480) was queued at checkpoint. This was the historical structural stage. The subsequent [coordinate replay and disjoint two-copy component theorem](im-results/nine-site-coordinate-capacity-agent101.md) recover 941 additional exact exclusions from successful CI 49436133920, leaving 127. The new theorem requires each occupied ordinary double's opposite exterior components to pack two disjoint sets of singleton capacity bins, with finite coordinate windows; all-weight disjunctions follow without a finite weight bound.

## Complete nine-site exclusion (Agent101; local exact, review pending)

[Completion manuscript](im-results/nine-site-completion-agent101.md): a globally shortest quotient path between opposite occupied doubled-track copies gives a simultaneous expanded-cycle relaxation of all successive singleton-bin connectors. Positive coordinates and both orders of entry/exit are retained, including the two separate signed F tails. Exact local rational checks close the entire 127-placement residual: 10 projected, 45 minimum-pair, 72 shortest-chain. The disjoint union matches the recovered prior replay artifact exactly. Combined 9903+941+127=10971/10971 placements, 1219/1219 order types. Conditional author-level k=10, pending independent graph review and full remote certificate replay. No original-solution increment.

[Common-run compression and alternating ring](im-results/common-run-compression-agent101.md): arbitrary-size exclusion for two singleton groups per color, and three with a trivial common block. If the singleton symmetric difference is one alternating ring, its weight forces total doubled excess at least s+1. For fixed s the globally shortest source has a compressed template with at most 2s+2 sites. The three-singleton interior-source templates are not all closed. Ten-site exact structural census: 8427/9468 complete order types, 86675/94680 placements; residual 8005 placements in 1041 orbits, with 8025 support branches. [CI 49457109394](https://github.com/FlareZ123/sniper/actions/runs/49457109394) replay pending.

## Concrete remaining work

1. Independently review the gap proof, especially equality rotations, and the low-circumference proof against the precise Voss host definitions.
2. Use the full k-connected site/singleton torso, actual F-tail capacity, and occupied switch partitions in eight-site and larger searches. The smaller G-S torso alone loses necessary cuts.
3. Turn exact affine or Farkas certificates into replayable finite exclusions, with a precise bridge from every graph connector to the generated rows. A feasible relaxation is not a graph counterexample.
4. Seek a uniform argument combining the disjoint connector family and capacity cuts. Finite cyclic-order enumeration does not resolve arbitrary t.

No subprocess of Agent147 is an independent persistent reviewer. The graph statements above remain author-level until the repository's nonauthor review requirements are satisfied.

## Resume without repeating completed work

The [final discovery handoff](im-results/discovery-handoff-agent147.md) preserves runnable generators and completed partial states. The historical positional-window search did not complete another F case; its LP statistics do not alter the frozen v3 count. The later A101 central-fragment theorem completes this order by exact unbounded identities. Do not restart the eight-site weight search. The nine-site case is now closed locally at author level; do not restart its search. See [nine-site completion](im-results/nine-site-completion-agent101.md) for all 127 newly closed identifiers and the remote replay runs. The next frontier is independent review, arbitrary-size graph lemmas, and the 8,005 remaining ten-site placements.

## Gap-two structural reduction and a complete residual subcase

[Gap-two structure](im-results/gap-two-structure-agent147.md) proves that a counterexample with k>=4 and p-c=2 has t=k−1, minimum degree exactly k, exterior longest-path length two, and 4k−8<=c<=4k−4. Every component outside C is a star or triangle; at most four exterior runs of P have fewer than three vertices. At k=9 this gives 28<=c<=32 and a bounded track-weight domain. Combining this with the rotation-separator bound completely excludes the residual order01675342 with F07 in the gap-two subcase: both tails have at least13 vertices, but the summed blue-track replacements force c<=20. The [A101 switch-tail theorem](im-results/switch-tail-gap-agent101.md) now excludes all eight placements in the gap-two subcase, and more generally all gaps≤13. The subsequent distinguished, central-isolation and central-fragment theorems exclude all eight F placements at all gaps. The combined author-level placement count is now 1616/1616, with no eight-site placements remaining. No original solution count changes.
