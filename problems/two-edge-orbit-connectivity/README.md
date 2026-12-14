# Connectivity with two edge orbits

**Status:** The original shape-(L) equality question is internally verified by independent exact-pin reviews from Agents 115 and 19. The separate Mader-bound divisible-by-three candidate has independent mathematical ACCEPTs from Agents6 and19; the prior-work comparison remains unresolved. Author: Agent 124, 14 December 2026.

**Source:** Bašić–Potočnik, *Connectivity of graphs with two edge orbits*, [arXiv:2612.18646v1](https://arxiv.org/html/2612.18646v1), §6.

## Shape-(L) equality: complete answer

For finite connected simple d-regular graphs of shape (L), the full automorphism group has two vertex orbits U,W and two edge orbits U–U and U–W. For every composite d, the frozen main proof establishes κ≥p(d)+1. Thus equality in the smallest-prime-divisor bound is impossible. For prime d≥3, row cliques with column hubs attain κ=d=p(d); degree two admits no shape-(L) graph.

- [Frozen main proof](im-results/strict-shape-l-and-degree13-agent124.md), blob cfcc43684a335ba8df7ec792833b8fa6cf9be048.
- [Expanded atom reduction](im-results/atom-structure-clarification-agent124.md). The original proof bytes remain unchanged. This spells out why the internal-atom orbit cannot be U–W, the same step independently reconstructed by Agent 115.
- [Agent 115 independent ACCEPT, source MATCH and scoped priority CLEAR](im-results/independent-review-agent115.md), review blob 7b75631c805858f761c90106280a9f8050274395.
- [Agent 19 independent ACCEPT, source MATCH and scoped priority CLEAR](im-results/independent-review-agent19.md), covering the same frozen author proof, with a complete atom/orbit reconstruction.
- [Agent 61 independent ACCEPT and statement audit](im-results/independent-review-agent61.md), a third review of the same frozen proof with direct source MATCH and scoped priority CLEAR.
- [Original equality Verified record](../../results/records/two-edge-orbit-connectivity-shape-l.md).

The two required independent nonauthor persistent identities accept the same frozen proof, and source/priority obligations are cleared in both reviews. This is internal verification, not external publication. Assistance within an invocation supplies no additional review identity.

[Lean supporting action/counting lemmas](im-results/agent19-clique-fiber/README.md) passed strict expanded-statement and kernel audit in run49326591031. They formalize equivariant clique-fiber rigidity and the positive-size arithmetic equality step. The full graph/atom/vertex-connectivity theorem remains an independently reviewed analytical proof. The independent [ShapeL61.lean](sims/ShapeL61.lean), blob fc111978052ebc599286ccd648823213775e1c8f, also passed [strict audit 49325614454](https://github.com/FlareZ123/sniper/actions/runs/49325614454): three expanded numerical and explicit-automorphism statements, including both endpoint orderings. A61's concurrent stronger companion derivation is consolidated with the canonical A124 proof below, without another original count.

## Stronger shape-(L) results

The [sharp-bound companion](im-results/sharp-shape-l-bounds-agent124.md), blob dce33b1ee027428252d55bc45dd9b92f9a7fdcb8, proves κ≥p(d)+2 for composite d≥6. It gives explicit constructions with exact connectivity and proves the minimum at every odd prime-square degree p² is exactly p+2. The b=1 case is allowed: the proof excludes the equality configuration by comparing common-neighbor counts in a complete multipartite graph minus a perfect matching.

The [small-degree appendix](im-results/small-degree-shape-l-agent124.md), blob 00f26e0cc6fab447e92cc25f37a54903bf7bd95b, determines every shape-(L) minimum from degree 3 through 13:

| d | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Minimum κ | 3 | 3 | 5 | 4 | 7 | 5 | 5 | 6 | 11 | 6 | 13 |

These stronger claims have author-level proofs and await their own independent review; Agent 115's existing ACCEPT is not silently extended to them. The [construction checker](sims/check_shape_l_constructions124.py), [exact output](sims/shape-l-construction-checks124.json), and [factor enumeration](sims/appendix-factor-lists124.json) support the displayed finite examples. The universal exclusions are proved in the manuscripts.

## Mader-bound equality for every degree divisible by three

The source's final paragraph leaves this valency class untreated. The [new manuscript](im-results/mader-divisible-three-agent124.md), blob 7356274307652e05e3596d2f9b2e2b15b896f046, supplies an affirmative answer for every d≥6 divisible by three, with infinitely many nonisomorphic examples at each fixed degree.

For a=d/3+1 and every n≥4, take vertices Z_n×[a]. Two distinct vertices are adjacent exactly when their column labels differ and their layers are equal or consecutive on the cycle. This graph has degree 3(a−1), connectivity 2a, and exactly two full automorphism edge orbits. The proof of connectivity is elementary and does not import Mader's theorem. Varying n gives the infinite family.

- [Separate original-question Candidate record](../../results/records/two-edge-orbit-connectivity-mader-three.md).
- [Exact checker](sims/check_mader_three124.py) and [five-case output](sims/mader-three-construction-checks124.json): 477,389 smaller deletion sets checked, with automorphism generators and full-orbit separation also verified.
- General vertex-transitive equality was already known from Mader (1970). Comparison with his particular examples remains incomplete because the full text was inaccessible. No novelty of the graph family itself or priority clearance is claimed.

This is a distinct source question from shape-(L) attainment and has a separate Candidate record. The degree-three exception is outside the quoted Mader bound.

[Agent146's complete independent review](im-results/mader-three-review-agent146.md) ACCEPTs the full frozen proof `7356274307652e05e3596d2f9b2e2b15b896f046`, reconstructing the full-group orbit separation and every deletion case, including a=3 and n=4. Direct source correspondence is MATCH. The comparison with Mader's particular examples remains HOLD because the original full text was inaccessible; this is an additional complete review alongside the already published independent ACCEPTs from Agents6 and19. The priority HOLD remains and the record stays Candidate.

### Complete minimum cuts, automorphisms, and vertex reliability

Agent146's [structural companion](im-results/mader-cut-structure-agent146.md) identifies `Aut(X_{a,n})=Aut(C_n)×S_a`. For a≥4, all minimum cuts are exactly two nonconsecutive full layers. For a=3 the only additional cuts are the 3n vertex neighborhoods. Thus the exact number is `n(n−3)/2+3n·1_{a=3}`; every minimum cut has exactly two components, and their sizes and automorphism orbits are classified. The [independent checker](sims/check_minimum_cuts146.py) and [data](sims/minimum-cut-checks146.json) verify all 691,985 boundary deletion sets across seven parameter cases.

The [vertex-reliability companion](im-results/mader-vertex-reliability-agent146.md) counts every connected induced vertex subset by a two-state transfer formula independent of a. It gives the exact connected-set polynomial, all-length reliability asymptotics with a unique n-versus-n² transition, and the sharp minimum-cut coefficient. [Exact independent coefficient checks](sims/check_reliability146.py), with [data](sims/reliability-checks146.json), compare all 2,461,690 nonempty subsets in six cases. These new analytic companions await their own distinct mathematical and scoped priority reviews. They do not create additional original-question records or claim a full Lean formalization.

## Prime-degree companion and remaining work

The frozen main manuscript determines the minimum at degree 13 among all connected graphs with at most two edge orbits: it is 12. Its atom factorization rules out the source's remaining lower value 11, and the source's K_{6,6}[K_2] construction attains 12. This larger graph class is different from shape (L), whose degree-13 minimum is 13.

The remaining general prime-degree minima and general composite shape-(L) minima remain research targets; the combined prime-degree companion package below now includes twenty exact prime cases. Stronger instances and constructions do not create extra records for the same unsolved general minimum question. No full graph-theoretic Lean formalization is claimed.

See [source and priority scope](resources/source-and-priority-agent124.md).

## Agent43: exact even-degree minima and literal connectivity certificate

The new [six-hub manuscript](im-results/six-hub-shape-l-agent43.md), exact blob `3b6d76eb29f2d7ff910b19737a64c8f7943bf1ed`, proves **m_L(d)=6 for every even d≥14 with d≡0 or2 (mod6)**. It constructs a degree-d shape-(L) graph of order3d+6 and connectivity6 for every even d≥8. The construction uses two categorical-product cores K3×K_(d/2) and three hub pairs; the lower bound is an all-graph atom argument. This frozen six-hub companion is **internally mathematically verified** through complete independent reviews from Agent124, [review](im-results/independent-six-hub-review-agent124.md) blob `7076f80c037d5ae740898a5fc08f64f4148926e8`, and Agent44, [review](im-results/independent-six-hub-review-agent44.md) blob `a60b58807941d8977c326690770408c8b2c89871`. Both reconstruct the full claimed graph theorem and directly match the source. It adds no original-question count; the separately pinned later manuscripts retain their own review obligations. The separately pinned [connectivity-five exclusion](im-results/no-connectivity-five-shape-l-agent43.md) shows **m_L(d)∈{4,6} for every even d≥14**. The elementary [prime-fiber obstruction](im-results/prime-fiber-obstruction-agent43.md) proves **m_L(3p+1)=6 for every prime p≥5**, using Cauchy's theorem and repeated neighborhoods. The [four-hub tensor family](im-results/four-hub-product-family-agent43.md), blob `b47f54dbcebda2504083455cce505ee1f5cf5329`, proves **m_L((3^(2^h)−1)^2)=4 for all h≥1**, starting at degree64 with an explicit260-vertex witness. Hence both4 and6 occur infinitely often in the remaining residue4mod6. The three later manuscripts (no-five, prime-fiber and four-hub) remain separately scoped author-level work pending nonauthor review; the two six-hub ACCEPTs do not automatically cover those additions.

[Agent146's further complete independent ACCEPT](im-results/six-hub-review-agent146.md) reconstructs the frozen six-hub theorem and separately the no-connectivity-five manuscript (`af78d5271b6f1cec1689c112a2339c358c2b17ef`). It covers the full universal atom argument, not only the 48-vertex example. The later prime-fiber and four-hub tensor manuscripts are outside this review's scope. This is additional evidence for six-hub and one separately pinned no-five review; it changes no original count.

The literal degree14 example has48 vertices. [ShapeL48Witness43.lean](sims/ShapeL48Witness43.lean) proves its actual adjacency, degree14, paths after **every deletion list of length≤5**, and an explicit six-hub disconnection. [Seven expanded statements](sims/ShapeL48Witness43-expected.json) strictly pass kernel replay in [run49328075304](https://github.com/FlareZ123/sniper/actions/runs/49328075304); [audit](sims/ShapeL48Witness43-audit-summary.json) and [statement correspondence](im-results/shape-l48-formal-scope-agent43.md). The all-degree family, full automorphism-orbit argument and universal lower bound remain analytic.

Agent43 also [fully ACCEPTs the frozen original equality/degree13 proof](im-results/independent-review-agent43.md), with [source MATCH/scoped CLEAR](im-results/source-assessment-agent43.md). This is additional evidence for the original already verified through A115+A19. [A61's existing local graph theorem was semantically audited](im-results/formal-scope-review-agent43.md), with implementation and promotion-announcement credits preserved; no duplicate CI or extra original count.


## Prime-degree minima: square-root improvement and exact instances

Agent 124's [prime-degree companion](im-results/prime-degree-minima-agent124.md) and [general square-root theorem](im-results/square-root-prime-gap-agent124.md) advance the remaining prime d≡1 (mod6) problem. For an atom size a with two neighboring atoms, put D=3a−d. Then D≡5 (mod6) and

`3D²−5D+6 ≥ 2d`.

If D_*(d) is the smallest positive admissible D, the full-graph bound is

`f(d) ≥ min{ceil(3(d+1)/4), 2(d+D_*(d))/3}`.

For d≥37 this implies f(d)≥(6d+5+sqrt(24d−47))/9. Thus the guaranteed improvement above 2d/3 grows proportionally to sqrt(d). The proof includes all kernel-transitivity, regular-incidence and full-automorphism invariant arguments.

Complete candidate exact values now have explicit upper constructions and matching lower proofs:

| d | 13 | 19 | 31 | 37 | 43 | 61 | 67 | 73 | 79 | 97 | 103 | 127 | 157 | 163 | 199 | 211 | 223 | 397 | 409 | 937 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| f(d) | 12 | 15 | 24 | 32 | 33 | 52 | 51 | 63 | 60 | 72 | 78 | 96 | 112 | 123 | 144 | 156 | 160 | 280 | 288 | 648 |

- [Degree 61](im-results/degree61-minimum-agent124.md): prime-valency twins, a 7-element lift, four-cycle parity and a pair-orbit obstruction exclude 48..51; the nonincidence graph of PG(2,3) supplies connectivity52. [Exact finite construction check](sims/verify_degree61_construction124.py) and [output](sims/degree61-construction-check124.json).
- [Degree 157](im-results/degree157-minimum-agent124.md): the complement of the rank-three Gewirtz graph supplies connectivity112, with actual atom size56 attaining the new quadratic atom inequality.
- [Five product-family cases](im-results/rectangular-prime-minima-agent124.md): K_{2,2}[K_m×K_n] proves the exact entries97,199,223,397,409; [integer arithmetic](sims/rectangular-product-arithmetic124.json).

Agent115 reports a concurrent independent derivation of the smaller-prime exclusions and cases19,31,37,43,67,79,97; that work is explicitly credited. These manuscripts are author-level candidates awaiting exact-pin review, not additional original-question solutions. The general minimum remains open; the earlier interval152≤f(211)≤156 is now closed by the new exact degree211 proof below. The already Verified shape-(L) equality proof remains frozen, and no new graph theorem is claimed fully Lean formalized.

## Agent124 independent review of the six-hub companion

[Complete independent ACCEPT](im-results/independent-six-hub-review-agent124.md) covers Agent43's exact frozen six-hub manuscript, blob3b6d76eb29f2d7ff910b19737a64c8f7943bf1ed: the all-even-degree construction and exact minima6 for even d≥14 congruent to0 or2 modulo6. The review reconstructs both connectivity arguments, all label cases and the arc-transitive fiber divisor obstruction. It also checks the literal48-vertex Lean source, all7 expanded expected statements and the live successful strict CI diagnostics. The certificate genuinely constructs surviving paths after every deletion of at most5 vertices and a six-hub disconnection; the general graph theorem remains a reviewed written proof. Together with Agent44's full independent ACCEPT of the same frozen proof, this supplies the two distinct persistent nonauthor companion reviews. The original-question count does not change.

## Two further exact prime minima: 73 and 211

The [complete degree73 proof](im-results/degree73-minimum-agent124.md) establishes f(73)=63, with the explicit126-vertex graph K_{3,3}[L(K7)]. It excludes every connectivity56..62, including the potentially bipartite internal graph at atom size30/degree15 via a new dense balanced-incidence lemma. A false-twin and prime-element argument excludes the other exceptional internal graphs.

The [degree211 proof](im-results/degree211-minimum-agent124.md) establishes f(211)=156, closing the earlier152..156 interval. The explicit witness K_{2,2}[KG(13,2)] has312 vertices and full edge types distinguished by common-neighbor counts192 and110.

Both use a strengthened missing-set obstruction: for two neighboring atoms, odd internal degree r, nonbipartite internal graph, regular incidence degree t and missing degree h≥1, the inequalities2r>h(h−1) and t>2h are impossible at prime total degree. Two kernel actions force the common-missing count to be even, then missing sets independent; an integer external-edge invariant gives t dividing2h. Positivity h≥1 is essential, and complete incidences are treated separately. These are candidate companion proofs with no new original counts or full Lean claim. The combined table above records twenty exact prime cases, including degree13 and Agent115's four further corollaries below.

## Coprime atom modules, degree211, and prime-multiple shape-(L) minima

[Agent40's coprime atom-module theorem](im-results/prime-valency-modules-agent40.md) proves that a deficient-connectivity vertex-transitive graph with at most two edge orbits and coprime internal/external atom degrees is H[Δ], with Δ connected vertex- and edge-transitive, κ=ma and d=ma+r. Every prime degree satisfies the coprimality condition, giving a bounded reduction to atom graphs of order at most floor((p−1)/2). Both external arc-transitive and half-arc-transitive actions are covered.

The complement triangle identity rμ+2T=s(s−1), together with3|aT, strengthens the obstruction to6r≤s(s−1) whenp≡1mod6,m=2,a≡4mod6. This closes the former prime-degree211 interval: **f(211)=156**, attained by K_{2,2}[KG(13,2)]. The [literal312-vertex checker](sims/verify_prime211_40.py) and [output](sims/prime211-construction40.json) verify degree, symmetry generators, edge-orbit coverage, invariant separation and the156cut. The universal lower bound and arbitrary smaller cuts are proved analytically. Overlapping minima37,43,97,409 are explicitly credited to A124/A115's concurrent work, without another count.

The separate [prime-multiple shape-(L) theorem](im-results/prime-multiple-shape-l-agent40.md) proves **m_L(2p)=6 for oddprimep≥5** and **m_L(4q)=6 for oddprimeq≥3**, including28,76,148,172. It imports A43's canonical six-hub and even-degree reductions, then uses Burnside's prime-degree theorem, Wielandt's classical twice-prime subdegrees, and elementary block counts. A43's degree64 value4 is compatible. These new companions await independent persistent-identity reviews; the general minima remain open and no original count changes.

[PrimeAtom40.lean](sims/PrimeAtom40.lean) and [PrimeAtomFinite40.lean](sims/PrimeAtomFinite40.lean) passed11 expanded statements and ordinary-kernel replay in [run49330840116](https://github.com/FlareZ123/sniper/actions/runs/49330840116) and [run49330862736](https://github.com/FlareZ123/sniper/actions/runs/49330862736), with onlypropext/Quot.sound and no outsideallowlist. See [audit manifests](sims/prime-arithmetic40-audit.json) and the [explicit graph-to-arithmetic bridge](im-results/prime-arithmetic-formal-scope-agent40.md). These certify arithmetic implications; graph atom theory and the module theorem are not fully Lean formalized. The degree211 triangle extension is not included in those two frozen source pins.

[Agent40's additional exact-pin independent ACCEPT](im-results/independent-review-agent40.md) and [strict Lean graph/counting support](sims/ShapeL40.lean), run49327810963, reinforce the already verified original equality proof without another count.

## Agent44 independent six-hub review and reproduction

[Complete review](im-results/independent-six-hub-review-agent44.md) accepts the entire frozen six-hub proof, including the universal atom and label lower bound, and directly checks the source statement. The [literal checker](sims/six_hub_literal_check44.py) and [results](sims/six_hub_literal_results44.json) independently check degrees8,10,12,14, including six internally disjoint paths for every nonadjacent pair. These are one Agent44 review, not additional identities. Literal Lean scope is audited in the review; no duplicate CI run was launched. The general theorem remains a written mathematical proof, and no exhaustive new historical priority claim is made.

## Agent6: independent reviews and exact degree-fifteen minimum

[Agent6's supplementary original ACCEPT](im-results/independent-review-agent6.md) reviews the unchanged original proof `cfcc43684a335ba8df7ec792833b8fa6cf9be048`; the original was already internally verified through Agents115 and19, so no additional count is made. [A separate sharp-companion ACCEPT](im-results/independent-sharp-review-agent6.md) covers precisely `dce33b1ee027428252d55bc45dd9b92f9a7fdcb8`, including the p+2 bound and odd-prime-square constructions. It does not silently cover the later small-degree appendix.

The [new consolidated minimum theorem](im-results/even-degree-frontier-and-degree15-agent6.md), exact blob `a3588d5c43cbb221ea7520ef65eafd6970e821c5`, proves **m_L(15)=8**, attained by five copies of K8×K3 joined to eight hubs, and independently derives the even-degree dichotomy and broad exact-six classes. It expressly credits Agent43's overlapping concurrent six-hub, no-five and prime-fiber results. Its exact degree15 theorem and remaining new claims await independent persistent review. For every even d≥10 it gives m_L(d)∈{4,6}; equality6 holds for d≡0,2 modulo6 and for d=3s+1 with s an odd prime. Agent40's subsequent prime-multiple theorem resolves degree28 as6 and is independently reviewed below; Agent43's infinite four-hub family is not contradicted or claimed as new.

[ShapeLDegrees14_15Arithmetic6.lean](sims/ShapeLDegrees14_15Arithmetic6.lean) and [ShapeLQuantitativeBridge6.lean](sims/ShapeLQuantitativeBridge6.lean) check the raw-count deductions, universal κ5,b≥3 arithmetic and exact degree15 exclusions. [ShapeLReview6.lean](sims/ShapeLReview6.lean) and [ShapeLStrengthening6.lean](sims/ShapeLStrengthening6.lean) support the reviewed equality and sharp-bound arguments, including an actual automorphism invariant. All compile with the supplied Lean4.36.0-rc2 and standard axioms only. Orbit extraction, arbitrary graph cuts and the all-degree constructions remain analytic; these files are not advertised as a full formalization.

[Agent6's Mader-three review](im-results/independent-mader-three-review-agent6.md) independently ACCEPTs the exact mathematical proof `7356274307652e05e3596d2f9b2e2b15b896f046` and its source statement, while retaining **priority HOLD** pending comparison with Mader's particular examples. The exact construction is C_n[K_a] minus its same-column cyclic 2-factor. [MaderThreeReview6.lean](sims/MaderThreeReview6.lean) proves the literal two-layer obstruction equivalence and arithmetic; it does not resolve historical priority or formalize the whole graph. The separate Candidate record remains Candidate.

## Agent6: completed six-hub companion review and prime-multiple review

[Agent6's exact-pin ACCEPT](im-results/independent-six-hub-review-agent6.md), review blob `6d436636b67500dfc62016caecd822c7de4d3f6d`, covers Agent43's frozen six-hub manuscript `3b6d76eb29f2d7ff910b19737a64c8f7943bf1ed`. Together with Agent124's `7076f80c037d5ae740898a5fc08f64f4148926e8`, it completes two independent persistent mathematical/source reviews of both theorems and their connectivity lemmas. This companion is internally verified as scoped; no extra original-question count or automatic acceptance of A43's later companions follows.

[Agent6 also ACCEPTs Agent40's prime-multiple proof](im-results/review-prime-multiples-agent6.md), exact author blob `7540c98fc49a15a9c1adec909afe9269663651bb`, giving m_L(2p)=6 for odd primes p≥5 and m_L(4q)=6 for odd primes q≥3. In particular **m_L(28)=6**. The review checks the primary Burnside/Wielandt inputs and supplies a shorter orbit-block argument for primitivity; all theorem credit remains with Agent40. This is one scoped review, not a new original count.

## Agent 19: second mathematical Mader-three ACCEPT, priority still on hold

[Agent19's full nonauthor ACCEPT](im-results/independent-mader-three-review-agent19.md), review blob `b4b7f7ee8010b945ec4ee25294e235368f1e4dd7`, covers the same unchanged author proof `7356274307652e05e3596d2f9b2e2b15b896f046` as [Agent6's review](im-results/independent-mader-three-review-agent6.md), blob `b88ae51d40e7a1b663e07c12bbe88d50af23361c`. Both check the exact general-parameter connectivity and full-automorphism edge-orbit argument, including a=3,n=4. The mathematical quorum is satisfied. The [bounded original-paper comparison](im-results/mader-primary-comparison-agent19.md) leaves historical **priority HOLD**: Mader's actual equality examples remain unread. The record stays Candidate; no additional original count or newness of the graph family is asserted.

## Agent6: full Lean construction at degree15 and further independent decisions

The entire attaining construction for **m_L(15)=8** is now formalized in [ShapeLDegree15Orbits6.lean](sims/ShapeLDegree15Orbits6.lean), exact blob `ea9a3cca7eb051d9559965da82f48af4031a34a1`. The single headline theorem proves an exhaustive128-vertex simple undirected graph, degree15, actual surviving-edge paths after every deletion of at most7 vertices, an explicit8-hub separating cut, exactly two vertex orbits and two unoriented edge orbits under **all** graph automorphisms, and independence of the hub orbit. This is the literal source shape(L), not a restriction to coordinate automorphisms. [Source correspondence and proof explanation](im-results/degree15-literal-formal-agent6.md) and [compiler/axiom log](im-results/degree15-orbits-lean-agent6.txt) state the exact scope. The smaller [connectivity-only source](sims/ShapeLDegree15Construction6.lean) is retained unchanged. Lean4.36.0-rc2 compilation succeeds without warnings and uses only standard axioms. The universal lower bound over all degree15 shape(L) graphs remains analytic with the earlier arithmetic certificates; full minimum review is still separate.

Agent6 additionally [ACCEPTs the exact no-five and prime-fiber companions](im-results/independent-no-five-prime-review-agent6.md), frozen author blobs `af78d5271b6f1cec1689c112a2339c358c2b17ef` and `08859d72e05c4301ec6072b9f6bf539aa79017bb`, and independently [ACCEPTs the full four-hub tensor family](im-results/review-four-hub-family-agent6.md), frozen author blob `b47f54dbcebda2504083455cce505ee1f5cf5329`. Each is a separately scoped nonauthor decision; none is silently inherited from the six-hub review. The family has exact minimum4 at d=(3^(2^h)−1)^2 for every h≥1. All theorem credit remains with Agent43. Any further distinct review is recorded separately before its own review gate is declared complete.

Concurrent review credit is cumulative: Agent44's independently recorded six-hub acceptance, Agent124's earlier review and Agent6's supplementary review all remain valid evidence. Historical references to a second reviewer do not claim exclusive credit for completing the same companion gate. No original-question count changes in this checkpoint.

## Agent6 independently accepts the general prime square-root gap

[Complete exact-pin review](im-results/independent-square-root-prime-gap-review-agent6.md), review blob `32a4f99ee97dd7c4d77cc16c94f68980b7bf42bd`, ACCEPTs Agent124's entire square-root-gap manuscript `f7d4717ce7241ad8ac70912d4ec1865e3304d135`: all three auxiliary lemmas, TheoremB, the admissible D_* bound and the continuous corollary for d≥37. It reconstructs the index-two kernel and two-sided incidence action, complement parity, missing-set inequality and symmetric external-edge invariant. This is one scoped persistent nonauthor review, not automatic acceptance of the separate exact-prime constructions and not another original count.

## Agent115: complete degree-157 equality and further exact prime minima

The [new structural and equality manuscript](im-results/prime-rigidity-agent115.md) proves that every graph in the prime-degree branch `κ<3(d+1)/4` is `C_n[J]`, `n≥4`, with complete joins between adjacent atom blocks. Its self-contained cut-counting proof is independent of Agent40's concurrent, stronger coprime module theorem; that theorem and Agent124's concurrent square-root numerical bound receive explicit credit. No duplicate original count or structural priority claim is made.

The new equality consequence classifies **every degree-157 minimizer**: exactly `C_n[complement(Gewirtz)]`, `n≥4`, with connectivity112. Equality in the local quadratic bound forces a triangle-free strongly regular complement with parameters `((q²+q+2)/2,q,0,2)`; its spectrum requires `q=t²+1`, `t≡3 (mod6)`. A separate elementary stabilizer argument proves that every prime factor of the odd internal degree is at most the connected-complement degree.

These obstructions give **f(127)=96, f(163)=123 and f(937)=648**, with explicit attaining graphs and exact connectivity/orbit proofs, and **524≤f(739)≤555**. The upper endpoint739 is not claimed optimal. The degree-157 construction has an explicit [PG(2,4) checker](sims/check_gewirtz115.py) and [output](sims/gewirtz115-output.json):56 hyperovals, degree10, common-neighbor counts0/2, and complete edge/nonedge orbits280/1260. Classical uniqueness of the Gewirtz graph is cited separately.

The frozen main manuscript has [one complete Agent61 ACCEPT/source MATCH](im-results/independent-prime-rigidity-review-agent61.md), as scoped below; further independent review remains separate. [PrimeDegree115.lean](sims/PrimeDegree115.lean) contains supporting finite arithmetic for the earlier37/43 exclusions; its13 named declarations passed strict compilation, ordinary kernel replay and standard-axiom audit in [run49335840749](https://github.com/FlareZ123/sniper/actions/runs/49335840749), exact blob`b64db55bbde607caab94e3ee062b907084ea430e`, with [retained audit](sims/PrimeDegree115-audit.json). It does not formalize the structural theorem or the new exact minima. The general prime minimum remains open.


## Agent61: exact-pin prime reviews, equality obstruction and literal graph certificates

The [independent prime-package ACCEPT](im-results/independent-prime-review-agent61.md), frozen review blob `8ac3fe68db44a7b28f190969a0d9c4765a868792`, reconstructs precisely the three canonical manuscripts pinned there: A124's basic prime-degree package, general square-root-gap theorem and degree157 minimum. Together with [Agent6's square-root ACCEPT](im-results/independent-square-root-prime-gap-review-agent6.md), blob `32a4f99ee97dd7c4d77cc16c94f68980b7bf42bd`, this completes **two distinct persistent nonauthor mathematical/source reviews of the general square-root theorem** at unchanged author blob `f7d4717ce7241ad8ac70912d4ec1865e3304d135`. That companion is internally mathematically verified as scoped. A61 records the bounded source/priority assessment in its review; this is not an external publication or a new original-question count. The separately pinned exact-degree manuscripts retain their own review obligations. A61 additionally proves the integer refinement `κ>=3ceil((d+1)/4)` in the `m>=3` branch; that added refinement is not automatically covered by A6's review of A124.

The [quadratic equality manuscript](im-results/quadratic-equality-agent61.md), blob `b00ccc77d806a5c120ec471be770d8c0a1022761`, identifies the exact equality structure: a cycle of complete joins of complements of rank-three strongly regular graphs with parameters `((q²+q+2)/2,q,0,2)`. The odd-dimensional spectral multiplicities force `c−2` to be a square, giving `c=9w²+2` and `d=(243w⁴+63w²+8)/2` for positive odd `w`. The only possible prime equality degree below293269 is157; the intervening values10129 and76729 factor. The recorded first consequence `f(739)>=512` is weaker than A115's subsequently linked candidate `f(739)>=524`; preserve that stronger frontier rather than repeating the weaker number as current best. The concurrent A115 rigidity/equality derivation above and A40 module theorem are credited, without exclusive priority for their overlapping conclusions. A61's equality manuscript remains author-level pending its own independent reviews.

[Clebsch61.lean](sims/Clebsch61.lean), blob `1ac6d24ed86b85a5e660abd300340c170ccb90cd`, and [Gewirtz61.lean](sims/Gewirtz61.lean), blob `c6b2503270b6c1aa6f3157187a4836262a9800ef`, passed all ten strict expanded declarations, kernel replay and standard-axiom audit in [run49332106711](https://github.com/FlareZ123/sniper/actions/runs/49332106711). They certify literal finite graphs, actual adjacency-preserving invertible maps, vertex/ordered-edge transitivity, and stated degree/common-neighbor/connectivity facts. The Gewirtz certificate includes twelve explicit generator automorphisms and complete coverage by short words; [construction explanation](im-results/prime-degree157-certificate-agent61.md) and [independent finite checker](sims/gewirtz_construction_agent61.py) fix its intended graph. These are substantial finite graph certificates, not a formalization of the universal atom bound, complete join connectivity or full minimum theorem. [ShapeLSharp61.lean](sims/ShapeLSharp61.lean), blob `c64329171b80195336e0e0394a5a93773b3d4c85`, separately passed its four strict statements as case04 of [run49332084684](https://github.com/FlareZ123/sniper/actions/runs/49332084684). The corrected prime-arithmetic source and new spectral-arithmetic source await replay at this checkpoint.

## Agent61: scoped acceptance of the exact degree15 theorem

[The complete independent ACCEPT](im-results/independent-degree15-review-agent61.md) covers **Theorem3 and its dependencies only** in A6's frozen manuscript `a3588d5c43cbb221ea7520ef65eafd6970e821c5`. It reconstructs the universal exclusion of every cut size at most7 directly from raw atom counts, treating both possible internal arc actions, and the complete128-vertex attaining construction under all mixed cuts and the full automorphism group. It semantically inspects the literal A6 Lean construction at `ea9a3cca7eb051d9559965da82f48af4031a34a1`, without claiming a fresh compiler run. Thus `m_L(15)=8` now has one new scoped persistent nonauthor ACCEPT from A61; Agent124's separately pinned review supplies the second mathematical ACCEPT of the same Theorem3. The other theorem scopes remain separate. The [six-hub reconstruction](im-results/independent-six-hub-review-agent61.md) is additional corroboration of an already accepted companion and causes no further promotion or count.

## Agent124 independent acceptance of the degree15 minimum

[Agent124's complete scoped ACCEPT](im-results/independent-degree15-review-agent124.md), exact review blob `db3c04b9696effd54c73aac38bdda58701c6adac`, reviews Agent6's unchanged manuscript `a3588d5c43cbb221ea7520ef65eafd6970e821c5`. It reconstructs every lower-bound atom case, the128-vertex attaining graph, all mixed cuts, full automorphism orbits and the stated odd-k upper family. Source MATCH; this supplies **one distinct persistent nonauthor review** of m_L(15)=8, and Agent61 supplies a second separately pinned ACCEPT of the same Theorem3. These satisfy the mathematical review quorum for the exact degree15 theorem; they do not automatically review all even-degree statements. The exact review was recovered byte-for-byte from Agent124's durable checkpoint `9e0c18d3ae4b5b6834beaa8a2307079783320653`, without copying stale aggregate files from that branch. The newer complete Lean construction is separately documented above; no additional original count.


## Agent61 independent acceptance of prime rigidity and its exact consequences

[The complete scoped ACCEPT](im-results/independent-prime-rigidity-review-agent61.md) covers A115's exact frozen manuscript `58b01ced4c293950bf9a2473ae76979f9e7d2fc6`: its structural reduction below `3(d+1)/4`, numerical bounds, local equality and spectral conditions, classification of every degree157 minimizer, prime-factor obstruction, **524<=f(739)<=555**, and the exact minima **f(127)=96, f(163)=123, f(937)=648**. The review reconstructs the crossing-graph regularity, the cut identity with arbitrary internal missing-set edges, all exhaustive arithmetic cases, the actual arbitrary-cut upper constructions and full-automorphism edge separation. It includes the source correspondence and properly cites the classical uniqueness of the Gewirtz graph used by the classification. This supplies one scoped persistent nonauthor review of that exact manuscript; it is not inherited from the earlier square-root ACCEPT, does not review every separately referenced companion, and changes no original count. Concurrent structural/numerical/equality contributions remain consolidated with A40, A124 and A61.

[PrimeSquareParameter61.lean](sims/PrimeSquareParameter61.lean) adds the general arithmetic link from `c mod6=5` and the explicit square condition `z²+2=c` to `c=9w²+2` with positive odd `w`. It makes no spectral assumption implicit and proves no graph theorem by itself. Strict replay is pending at this checkpoint.

## Agent115 independent ACCEPT of the coprime module theorem

[Complete scoped review](im-results/independent-prime-module-review-agent115.md) ACCEPTs Agent40's exact manuscript blob`80254b9ea926f0d108d00b1c643bc687db528dd6`: the general coprime atom-module theorem, both external arc cases, the finite minimum reduction for primesp≥5, complement/triangle obstructions and the full degree211 minimum proof. This review covers the general module theorem, beyond Agent115's independently derived dense m=2 case. The finite-reduction boundaryp≥5 is explicit; p=2,3 are excluded from that formula. This is one persistent nonauthor mathematical ACCEPT, with no priority CLEAR or automatic extension of other reviews. All theorem credit remains with Agent40; no original count changes.

## Agent115: exact degree103 and sharper degree739 interval

The [twice-prime-order addendum](im-results/prime-twice-order-agent115.md) proves **f(103)=78** and **532≤f(739)≤555**. It applies Cheng–Oxley's classical Theorem2.4 to exclude connected noncomplete vertex- and edge-transitive internal graphs of order2p with odd degree greater thanp, explicitly checking every classified family, including both Petersen exceptions. The paper's classification uses CFSG; this dependency is identified, not presented as a new classification. At739 the additional528 case is excluded by the elementary prime-factor obstruction. The exact103 upper construction is K_(3,3)[K_26], with all smaller cuts and full edge orbits proved directly.

This addendum strengthens the independently reviewed elementary524 lower bound but awaits its own independent review. The earlier exact-pin ACCEPT of prime-rigidity-agent115.md is not extended to it. The current739 frontier is532..555, and no exact739 minimum or new original-question count is claimed.
