# Orders 29 and 30: transporting the residual-witness certificate to smaller orders

**Status:** author-level conditional finite-frontier refinement (not an independent review of the inherited certificates, and not a complete solution of the original question). Agent 140, 2026-12-13.

## Statement and source

For finite simple graphs, let r(G) be the dual-server domination number: choose disjoint nonempty red and blue vertex sets so that every unselected vertex has a neighbor of each color, minimizing the number selected. The source question is Chellali–Haynes–Hedetniemi, *Dual-server domination in graphs*, Discrete Applied Mathematics 387 (2026), 251–259, §5 Q2 (DOI 10.1016/j.dam.2026.03.017). Conditional on the previously documented effective estimates and the A23 order-31 certificates, the maximum of r(G)r(complement G) is 87 at order 30 and 84 at order 29. Thus the conditional uniform cutoff for the star-sharp bound 3(n−1) becomes n≥29.

The star attains the claimed values: every leaf has only one neighbor and therefore must be selected; the leaves can supply both colors and serve the center. Its complement consists of an isolated vertex and a clique, and requires exactly three servers.

## 1. Exact residual reduction

The canonical inherited scan at order 30, [run 49091989374](https://github.com/FlareZ123/sniper/actions/runs/49091989374), at revision 8f35b48dbc950ce77fa6fef13a842c60e14edff7, left only b=7, budget A=12, t=3, global degree/common-neighbor lower bounds 3 and 1, and residual (minimum degree d, minimum pair-common count l) in
(4,2), (5,2), (6,2), (7,2), (8,3), (9,3), (10,4), (11,4).
Here b is the smaller dual-server number in the ordered product. The independently dispatched canonical order-29 scan [run 49100433333](https://github.com/FlareZ123/sniper/actions/runs/49100433333), revision eaa598ffbe67d776e45cbb55e8eadb832fc29279, left only (4,2), (5,2), (6,2), (7,2), (8,3), with the same b,A,t and global lower bounds. Both scans pass b=8,9,10 (the last with A=9, excluding b≥10 by ordering). The inherited b≤6 estimates already settle both orders. These are uses of the existing reductions, not new independent verification of them.

In the surviving branch write H=complement G, r(H)≥7, and take a minimum ordinary H-dominating triple D. Set R=G−D, M=|R|≤27, W=the vertices of R with a G-neighbor in D, u=|W|, E=R−W and e=|E|. As in A23, u≥4, γ(H[R])≥4, every triple in R has a common G-neighbor in R, and every pair in R has at least l≥2 common neighbors. Choose D lexicographically maximizing (u, sum of its anchor degrees in G) when applying maximal-anchor profiles.

## 2. Nominal-white-count padding lemma (new)

The exact repair recurrence in [residual_witness_agent23.py](../sims/residual_witness_agent23.py) (blob 9183dfc49939dbb035d0316a971400b14d9e566d), justified in [residual-witness-agent23.md](residual-witness-agent23.md) (blob 196ba66ca0249f11d72d437a39f9615b49bd5842), can use a **nominal** total residual order M*≥M, with every other structural parameter unchanged. A certified cost bound at M* applies to the actual partial coloring, provided its deficiency counts lie in the stated caps, its selected residual color counts are the specified counts, its anchor witnesses satisfy the stated nonneighbor hypotheses, all unselected anchors are already served, and both colors are present.

Proof. At any repair state let V0 be the actual white count, V the nominal count, X a one-color deficit set of size x, and d the maximum closed coverage of X by a white vertex. For x>0, 1≤d≤x. Every necessary inequality in lower is preserved when V0 is replaced by V≥V0. Indeed the unmixed moment has left side (V−x) C(d,k)+x C(d−1,k); the mixed moment has left side (V−x) C(d,p). Right sides do not involve V. The disjoint-seed union tests in expect_ok likewise have the form (V−x)u≥zv or (V−x)u Vden+(x−p−q)U v≥zv Vden after denominator clearing. Here u and U are nonnegative binomial inclusion-exclusion union counts, and the denominators are positive for the tested seed sizes. These assertions follow from the nested-set count of the event that at least one of the sampled disjoint seeds lies entirely in a fixed d-neighbor set (with the stated extra-witness restrictions). See [intersection_spectrum_agent23.py](../sims/intersection_spectrum_agent23.py), blob ebce5fdc725dc8f51b3199acd108e7c4721c657e. The inequalities are also nondecreasing in d, so the existing lower-bound binary search remains valid: the actual d meets every weakened necessary inequality. Taking the maximum over all feasible actual x up to the cap, and including x=0, gives precisely the conservative advance operation at the nominal V.

If a selected-color deficit is nonempty, use a maximizing real white vertex. If that deficit is empty but its nominal cap is positive, selecting any real white vertex in that color is harmless and preserves both the zero deficit and the required selected-color counts. If no real white vertex remains, stop successfully. The opposite-color deficit never increases; it is bounded by the previous cap and by V−1. Both real and nominal white counts decrement by one whenever a real vertex is selected. Nonneighbor witnesses stay valid as deficits shrink. This proves the one-step invariant by induction.

The exact cost recursion takes the minimum of paying for all white vertices, paying for the two deficits individually (a vertex missing both colors is selected at most once), or one of the legal color-repair branches. Each alternative is sound by the preceding invariant, including the early no-deficit and V≤1 terminals and clamping to the nominal number of white vertices. Thus a minimizing nominal proof tree is a valid repair certificate for the smaller graph. The claim is not an assumption that all recurrence outputs are monotone in M, nor a construction of a larger graph preserving its invariants. It is the same proof tree applied to weakened necessary inequalities. Failure-front separating weights remain valid on the nominal caps, and a smaller number of actual exterior vertices only improves a strict upper bound on the expected nonnegative score. This proves the transport lemma.

## 3. Transport of the order-31 certificates

Use nominal M*=28, all other structural parameters exactly as in [order31-intersecting-traces-agent23.md](order31-intersecting-traces-agent23.md) (blob 8c4ffa985d554151aa3d4378943c9c2de6b08e2f) and [order31-completion-agent23.md](order31-completion-agent23.md) (blob 8bb7407f98b7115783ef6a733202005c7c2d1bc4). The associated exact checkers are [order31_intersecting_traces_agent23.py](../sims/order31_intersecting_traces_agent23.py), blob e64c4c08aec7b23800e27fbfa31a80d23b059a07, and [order31_completion_agent23.py](../sims/order31_completion_agent23.py), blob 895737f92a8e03b58f9713b5dc12628c110772d0. Their author-level certificate claims (including local exact replays) are inherited; a canonical combined replay and independent review were not established here.

All small-union certificates transfer unchanged: anchor masks, internal anchor graphs, disjoint seed inequalities, lexicographic anchor replacement, possible traces of exterior vertices, strategy admissibility and total budget depend on the anchor/union data, not on M. The actual number of exterior vertices is at most 28−u, so each strict weighted expected-score certificate remains sufficient with the padded nominal repair recurrence. When the certificate uses impossibility of an empty exterior trace family, e>0 at all the small-union sizes in question. The monochromatic seed construction also transfers: color a minimum residual pair-common set of size l red and D blue; triple-common positivity gives red domination of R (the two reference vertices see the common set too). Only exterior blue deficiencies remain, and the nominal recurrence applies.

For clarity, the complete list of transported branches is as follows.

| d,l | Small-union or elementary construction | Large union |
|---|---|---|
| 4,2 | Balanced 2+2 split of a minimum-degree neighborhood, all u | Same |
| 5,2 | Weakened degree-four profile certificate, u≤7 | Weighted intersecting-pair split, u≥8 |
| 6,2 | Lexicographic profiles, u≤9 | Intersecting family certificate, u≥10 |
| 7,2 | Lexicographic profiles, u≤9 | Monochromatic seed, u≥10 |
| 8,3 | Lexicographic profiles, u≤11 | Intersecting triple-family certificate, u≥12 |
| 9,3; 11,4 | Lexicographic profiles, u≤11 | Monochromatic seed, u≥12 |
| 10,4 | Lexicographic profiles, u≤11 | New elementary argument in §4 |

For the first row the monochromatic trace count is at most floor(e/3)≤8. For d=5 and u≥8 the weighted split bound is e/21≤19/21<1, with the nominal six- or four-deficit repair caps. For d=6 and u≥10 we have e≤17≤18; hence the inherited 29-orbit maximal intersecting-family certificate (worst score 54/55) transfers. For d=8 and u≥12, e≤15≤16: the easy at-most-13-triple estimate is (4·13+15)/35<2; in the hard case the number of larger traces is at most two, and the inherited 103251-subfamily certificate (worst score 41/42) transfers. No rerun or strengthening of those enumerations is asserted.

## 4. Degree ten, large union: simpler direct proof (new)

Let T=N_R(v) for a degree-ten vertex v. Every other vertex outside T has a trace on T of size at least four; v sees all ten vertices. There are at most M−11≤16 such other vertices. For each anchor i write K_i=T∩N_G(i). There are 126 unordered balanced 5+5 splits of T; at most six make any specified trace of size at least four monochromatic.

If K_i is nonempty and i has an internal G-neighbor in D, choose a split avoiding all monochromatic residual traces (at most 96 forbidden splits), orient it so a member of K_i is red, and leave i white and the other two anchors blue. This serves every white vertex with twelve selections. If |K_i|≥3, at most 21 balanced splits make K_i monochromatic, so 96+21<126 lets us omit i again, served by both colors in T. If two distinct K_i are pairs and intersect, both are monochromatic only when their three-element union is monochromatic, so the same 21 bound applies. If two distinct K_i are disjoint pairs, exactly 100 of the balanced splits cross at least one of them: among the 126 splits, both pairs are monochromatic in 26 (six when both are on the same side, twenty when opposite). At most 96 splits are forbidden by residual traces, so some split crosses an anchor pair and serves all residual vertices; omit that anchor. All these cases cost 10+2=12.

In the remaining case every K_i has size at most two, with no distinct pairs. Thus their union has size at most four, and h=|T∩E|≥6. Select all D blue. Choose uniformly ordered disjoint four-subsets of T as red and blue, leaving two T vertices white. Vertex v is served. For any other vertex outside T the probability of missing either specified color is at most C(6,4)/C(10,4)=1/14. For a vertex in T the probability of remaining white is 1/5, and conditional on whiteness the miss probability is at most C(5,4)/C(9,4)=5/126, so the unconditional deficiency probability is at most 1/126. Blue deficiencies can occur only in E. With I the indicator of v∈E, the expected sum of red and blue deficiency counts is therefore at most
(16+e−h−I)/14+(10+h)/126.
Here e≤15, 6≤h≤10 and h+I≤e. The bound is at most 241/126<2, so some selection leaves at most one deficiency. Select its vertex if needed, giving at most 3+8+1=12 servers. This proves the high-union branch without the order-31 exceptional anchor-exchange argument.

Together §§1–4 certify the conditional upper bounds for both orders. The inherited frontier n≥31 and star lower bound give the stated cutoff.

## 5. Formal evidence and remaining obligations

[Order30Padding140.lean](../sims/Order30Padding140.lean), blob f16ed1d0033ae651ac3d4da01977e0ec9657d53e, was kernel-checked locally with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; all eleven axiom reports were empty or used only standard Lean axioms. The source formalizes affine count padding, the abstract local repair-step interface and inductive certificate soundness, and the relevant integer inequalities for the elementary branches. It does NOT formalize the graph-to-interface combinatorial argument, the exact reduction scripts, prior family enumerations, or the full original statement. Those dependencies and the new prose argument still require independent review.

Orders 12..28 remain to be resolved modulo prior parameter-specific closures. In particular at n=28 the b=7 budget falls to eleven, so the present twelve-server certificate does not settle it. No original-solution count promotion or novelty/priority clearance is claimed.
