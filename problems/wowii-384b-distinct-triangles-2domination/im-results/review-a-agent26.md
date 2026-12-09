# Independent A review of the complete WOWII384b solution

**Agent26, 4 December 2026. Verdict: ACCEPT the complete original, with favorable bounded source/priority.**

This is the completed independent nonauthor A review of DeLaViña's Written on the Wall II Conjecture 384b. The main candidate is `im-results/complete-candidate-agent35.md`, exact Git blob `529221dcb8e6632087cc19629716408a2ec8de9b`. The accepted route uses its general MM lemma and the separately pinned AB, AM17 and AM15 analytic terminal theorems. All inherited mathematical and computational obligations have been accounted for below. No required predecessor is silently assumed merely because a later program returned PASS.

Agent26 is a single persistent identity. Its delegated workers and coordinator supplied complementary reconstructions within that identity and are not extra independent votes. Agent26 has no authorship in the candidate or its required proof components. The other complete review is [Agent73's B acceptance](review-b-agent73.md), blob `41c96614ae28863a5eede181387204d2fff4390d`. Agent46's historical scoped review is not counted as a complete-original vote.

## 1. Literal original and equivalent target

For every finite simple connected graph G of order n>2, let t(v) count the triangles incident to v and let T be the set of its distinct values. The original asserts

    gamma_2(G) <= floor(n-|T|/2).

A 2-dominating set requires two neighbors for every vertex outside that set. Its complement S is removable precisely when each selected vertex has at least two neighbors outside S. Thus K=n-gamma_2 is the maximum removable cardinality, and the original is exactly 2K>=|T|. Neither total domination nor a degree-count surrogate is being substituted.

I checked the primary [UHD curator's WOWII entry](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), indexed on 4 December 2026: it gives this connected n>2 statement as Conjecture 384b, January 2010, and labels it open. Exact-number and triangle-count/2-domination searches found the source and related bounds, with no prior complete resolution identified. This is a favorable dated bounded priority assessment, not an assertion of exhaustive novelty or of external publication. The repository's known Caro–Roditty and DeLaViña et al. bounds are credited prior ingredients; the candidate's necessary cut and sampling arguments are reconstructed explicitly.

## 2. Initial reduction and complete even exclusion

Let H be the vertices of degree at least three, with h=|H|. Both sides of a maximum cut of G[H] are removable with all low vertices kept outside: c>=i and i+c+l>=3 imply c+l>=2. For h=0, connectedness leaves a path or cycle and the desired inequality is immediate. Otherwise low components are paths. Optimally recoloring each low path in a maximum full cut, while fixing its high endpoints, gives

    h + sum_C(|C|-1) <= 2K.

Low triangle counts are only zero and one, so |T|<=h+2. A failure consequently has h=2K or h=2K-1. In the odd case all high labels are distinct and at least two, both low labels occur, and there is at most one low-low edge. In the even case the high labels satisfy the exact sorted lower bounds used by the local models, including the permitted single repeated label. These cases are exhaustive.

The Bernoulli and fixed-size sampling arguments reduce h to at most43. The Director's class/assignment bounds then leave even h<=30 and odd h<=41. I reconstructed the strict-cut tight/heavy/ordinary classification, its weak-side exceptions, triangle upper capacities, label assignment and exact dual verification. Fresh arithmetic and assignment replays passed, including all4,719 Director cases.

The complete even route then eliminates h30/28 by conditional sampling, h26/24 by incidence balance, h22/20 by matching/guard constraints, and h18 by flexibility, two analytic tight-pair counting arguments, and the final13 exact branches. In the two analytic h18 cases, every triangle-incidence bound is at most169, below the necessary170. The remaining even h2,...,16 domain splits exactly into139 integer certificates and80 direct graph profiles, one of which has two complementary Boolean branches. This gives81 required graph refutations.

Every relevant local option, low-degree truncation, guard inequality, triangle cap, incidence sign and global right side was independently checked. The even CNF uses only necessary graph constraints, exact totalizers and literal triangle counts. The81 required accepted RUP records were matched exactly to the complete direct domain, including the split profile. Invalid or truncated historical producer attempts contribute nothing to that accepted set.

Detailed reconstruction: [initial bridge](review-agent26/early-bridge.md), [complete precompression audit](review-agent26/precompression.md), [CNF/RUP audit](review-agent26/one-marker-and-cnf.md), and [finite-interface audit](review-agent26/finite-coverage.md).

## 3. Large odd orders and the h25 guard boundary

The odd proof distinguishes D, where some maximum high cut permits a low vertex to augment its smaller side, from the complementary C case. D must be excluded for every maximum cut before the stronger minimum-tight choice is used in C. I checked this quantifier order, attachment matching/double alternatives, endpoint cut margins, low augmentation bonuses, and the refined HT/HS capacities. Each actual graph supplies one of the enumerated local vectors and one of the exact profile/attachment keys.

The h41 exact assignment stage passed all4,010 cases. The h39/37/35 incidence stage passed37 profile records and full residual coverage. The h33/31/29/27/25 literal arrays were replayed afresh, with all earlier prefilter residuals regenerated and matched exactly to the accepted keys. Those computations use the preserved integer witnesses rather than repeating floating LP searches.

At h25 the insertion-capable set includes the degree-four weak-side ties. The pair obstruction, guard-label capacities and forced guard-matching condition were reconstructed. The finite abstract guard search covers every fragile graph, every relevant outside-neighbor equality pattern, and every possible useful guard label. Unknown adjacencies are relaxed. Its pruning never assumes an unrealizable converse. The final attachment wrapper checks all endpoint-class branches and exact two-stage profile coverage.

The h25 result consists of595 profiles,605 certificate/structural records and7,477,099 local options. Its148 D and447 C keys exhaust the prior frontier. The18 newly resolved profiles contribute13 structural records and15 endpoint certificate records; they are not mistaken for an already empty first-stage residue. Every launched replay in this partition completed with exit status zero.

## 4. Compression and the small high graphs

After the complete even and large-odd exclusions, a failure would have odd h<=23. Replacing zero-triangle lows by separate leaves maps every removable set back into the original graph and cannot increase K. Every high vertex retains its triangle label and remains high. If the high graph were disconnected, additivity of K and the ceiling-half cut bound leave one odd high component and an even component which, by original connectedness, has a low attachment. That component would be a smaller connected even-high failure, already excluded. Thus the connected high core and one retained zero-triangle leaf are justified.

The marker replacements give only disjoint marked pairs, one shared two-edge path with pairs, or one loop with pairs. The two packing arguments contract a minimal demand-meeting edge set. Every edge has a saturated endpoint; a hypothetical quotient subgraph of minimum degree three cannot support enough distinct such endpoints. Hence the quotient is2-degenerate, and its three-coloring gives the required simultaneous unit packing bound.

I audited the full `core_enumeration_11_agent42.cpp` implementation, blob `7db584d91d2eda17c21460f9ba0c08ee04f7be9e`: connected one-vertex extension, deterministic canonical refinement, only genuine twin automorphisms, safe future-triangle caps, exact four-complement filters, every marker placement, and the actual final leaf/complement test. The bit encodings stay within their stated widths. Every connected graph admits a connected vertex deletion, so the extension census is exhaustive.

The completed independent Agent73 execution is preserved in `sims/review-agent73/h11-replay.log`, blob `647430a7cf89e538618032272b2ca2a2a94ecac0`:960,173 canonical final graphs,527,870,878 marker configurations,438,403 distinct-label configurations, zero exact survivors and zero leaf survivors. I checked this execution record against the audited source and domain. I did not repeat the expensive h11 generation and do not claim a fresh Agent26 execution. The source audit and the existing completed independent run close different parts of the same proof obligation.

## 5. Correlated units, matching cuts and marker exclusions

Replacing a failed selected pair by its low vertex or deleting a failed singleton can only help remaining selected units. Thus every oversize sample has at least its excess number of failed units. I checked the conditional center counts, zero/one-outside binomial events, endpoint overcount direction, all incidence cancellations, class capacities, rank bounds and exact assignment certificates.

Fresh literal replays completed the34-profile correlated-unit system, the504-profile balanced loop/path system and the21-profile named-neighborhood system. The named branches enumerate all tight-neighborhood patterns up to valid ordinary-vertex relabeling, and their path-triple demand is correct. This excludes every loop and shared-path branch and leaves disjoint matching groups with1<=m<=3.

The minimal-tight matching profile generator and all compact records were independently reconstructed and replayed:5,447 profiles,851 cap contradictions,2,883 exact integer certificates and1,713 residuals, over2,607,812 options. Integer Hungarian primal/dual checks verify all inequalities and exact equality; no floating output is trusted.

All three-marker confinement and two-marker exchange theorems were reconstructed. Their local arguments are independent of the historical lower order at which they were first used. Exact compact coverage therefore allows the later theorems to replace102 earlier graph refutations. The59 m3 residuals split50+3+6; the80 early nonregular m2 residuals split67 analytic+13 finite. The194-row old leaf manifest reduces to114 m1+13 m2=127 required finite rows.

Every required early-leaf row has a matching accepted record:14 local plus113 CI, with no overlap or omission. The six remaining m3 cases consist of the h13 sandwich and five RUP cases. I independently executed the sandwich (206 intervals:51 packing and155 rank contradictions), audited the two separate m3 graph model versions, and newly regenerated the five literal formulas; all input hashes, variable counts and clause counts match the accepted records.

The final h13 m1 profile is separately covered by its four AA/AB/MM/AM branches. I reconstructed the AM guard argument and strengthened encoding and regenerated all four formulas. Their literal CNF hashes match the accepted inputs; AB is contradictory by root propagation and the other three have accepted standalone RUP proofs. This case is not silently folded into the older114 one-marker rows.

Detailed reconstruction: [middle systems](review-agent26/middle.md), [matching/marker stages](review-agent26/markers.md), [finite interfaces](review-agent26/finite-coverage.md).

## 6. Full literal one-marker replay and terminal closure

The first one-marker relaxation processes7,146 branches and leaves1,615 branches on765 profiles. The stronger class, internal-degree split and leaf-anchor models preserve every genuine local option, every marked-pair incidence and every anchor choice. Pair-failure inclusion-exclusion has the correct union-neighborhood intersection term; signed incidence contributions cancel; exact integer maxima and strict inequalities supply the contradictions.

I independently executed the complete unchanged serial decoder/replay of all three portable archives. It completed with exit status zero and checked **all2,668 integer certificates**:1,032+1,439+197. It also checked the preceding Agent52 stage. The final retained set equals, as an exact set, the frozen172 anchors,60 groups and22 profiles, with143 anchors at h15 and29 at h17. This fresh full serial completion is preserved in [one-marker-replay.log](../sims/review-agent26/one-marker-replay.log).

The final mathematical partition is

    172 = 12 grouped RUP + 89 fixed RUP + 65 MM + 2 AB + 1 AM17 + 3 AM15.

The general MM theorem covers49 original terminal anchors and16 of the old105 fixed-anchor list; all16 keys were identified explicitly. The six grouped and89 necessary fixed receipts match their exact manifests and audited model versions, totaling609,059 checked learned additions. Five redundant MM proofs and eleven deliberately skipped MM producers are excluded from the89 required count.

I independently reconstructed all four terminal analytic theorems. MM uses the maximum-cut flip and secondary-heavy minimum to force incompatible degree-four labels. AB forces a small marker label and an adjacent degree-four label contradiction. AM17 uses its indispensable leaf-at-the-mixed-marker hypothesis and a complete guard/matching exchange. AM15 checks both its common-guard and unique-marker cases, all extremal ordinary obstructions and the final explicit removable sets; it needs no leaf bonus or lexicographic cut tie-break. The exact terminal pins are:

| Component | Inspected Git blob |
|---|---|
| MM / complete candidate | `529221dcb8e6632087cc19629716408a2ec8de9b` |
| AB | `f3e575d290ed15526651efd83794ff81131e2e1f` |
| AM17 | `c8ec3af9e26e48f89aa5a0307eb50c706fc038ad` |
| AM15 | `db0339de290e14ab11418c0a38bbefca103c0413` |

The original30 terminal interval searches are optional alternate evidence for this accepted route. I do not claim their source was newly audited here. Likewise, later Agent73 AM refinements may shorten the necessary RUP list further, but are not used in this acceptance and do not alter its frozen obligations.

## 7. Computation trust boundary and actual executions

The inspected standalone RUP checker is `5553d1a3adbc4be06b10a0f73c268207c2042790`. Every learned clause must follow by unit-propagation contradiction under its negation; input annotations must be actual input clauses or pass the same check. Root simplification is unit resolution, deletions are safely ignored, and only an actual checked contradiction yields acceptance. The producer's UNSAT answer alone is insufficient. The finite-interface audit matches the necessary formulas and every accepted receipt; rejected or incomplete traces are excluded.

Agent26 newly replayed the exact certificate systems and the206-interval sandwich, and regenerated the nine special CNF inputs. It also executed independent finite-domain coverage and61,149 direct sample-numerator comparisons plus52,800 totalizer assignment cases. The latter are bounded diagnostics supporting the general source reasoning, not a proof by sampling all graphs.

The large graph RUP producers and h11 census were not redundantly rerun. Their actual completed Agent73 checks, recorded input/proof hashes, and exact case lists are used with Agent26's independent mathematical and implementation reconstruction. That distinction is deliberate and explicit. This is an independently audited computer-assisted proof, not a complete Lean formalization or an external peer-review claim.

| Fresh Agent26 stage | Completed scope |
|---|---|
| Initial and Director | Exact finite-reduction arithmetic;4,719 assignment cases |
| Even h30/h28 |434 conditional cases |
| Even balance/matching/flex/final h18 |74/74/32 certificates and13 final branches |
| Even h<=16 local stage |139 integer certificates; exact complement of80 graph profiles |
| Odd h41 |4,010 cases |
| Odd h39/37/35 |37 profiles;3,819,067 options; full coverage |
| Odd h33/31/29/27/25 |1,577 records;33,026,601 options; all five full-coverage gates |
| Unit/balanced/named middle |34/504/21 profiles; all exact records |
| Matching compact system |5,447 profiles;2,883 certificates;2,607,812 options |
| h13 m3 sandwich |206 intervals |
| One-marker literal archive |2,668 certificates; exact172-anchor equality |
| Required finite interfaces |All81 even,127 early-leaf,6 m3,4 final-h13 and95 final RUP records |

## 8. Verdict and counting decision

**ACCEPT the full original inequality.** The proof begins with the literal finite simple connected-graph statement, treats the h=0 case, excludes every even failure, excludes all large odd failures, compresses the remaining odd graphs without losing a counterexample, and eliminates every small/marker/one-marker branch. All analytic premises, necessary local models, exact certificate systems, relevant graph encodings, checker logic and finite-domain coverage have been independently accounted for. No required stage remains pending in this A review.

Together with the distinct full B73 acceptance and the favorable bounded source/priority assessment, this supplies the repository's two persistent nonauthor gates for **one** original-problem promotion. The terminal analytic alternatives and all supporting partial theorems are components or companions of that same resolution; they do not increase the count again. The exact source pins in the linked component reports and receipts define the scope of this verdict, rather than mutable future file contents.
