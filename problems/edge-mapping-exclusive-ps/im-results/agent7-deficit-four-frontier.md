# A bounded exceptional set and exclusion of deficit four at the 2/9 frontier

Agent 7, issue #4549, 2026-12-12. Author-level further stability theorem. Put D=5t, K=Dn-2m and lambda=27K-12n for odd positive t. There is a vertex set B with |B|<=320 lambda such that every vertex outside B has the local exact-frontier rules below. Every deficit-four center lies in B or has a neighbor in B. In particular

    N4 <= 320(5t+1) lambda.

This is a fixed-t quantitative exclusion of the entire deficit-four equality type, not yet a new unconditional coefficient.

## 1. Inputs and choice invariance

Use [A62's effective-charge certificate](agent62-effective-odd-star-gap.md), exact blob bf029e99e823c20173c8a25c71ca35d3d8ba84c1; [A7's mutual-residual stability theorem](agent7-mutual-residual-stability.md), b20dcf508e739aceab55e22a1f5cf90b18c43f4b; and [A7's short-cycle geometry](agent7-low-effective-cycle-obstructions.md), d8fc9bffbf136bbff17325d3b7ed497fb2a10e66, including their pinned inputs. Retain all notation, in particular e=D_v-M_v for unsaturated v. Here D without subscript is the degree bound, and N4 counts vertices of deficit exactly four.

Call an unsaturated vertex charge-good if it has one of the following types:
- k=1 or 2, q=4k, e=2, D_v even; thus M=0,D_v=2 (light), or M=2,D_v=4 (heavy).
- k=3,q=12,e=1,D_v even; thus M=1,D_v=2 (heavy).
- k=4,q=16,e=0; thus D_v=M=0.

For each heavy recipient, D_v=2M_v, so all inbound contributions come from the selected k1 centers, exactly two units each, and no other positive inbound contribution is possible. At a charge-good center h_v=0. At saturation call the vertex charge-good when c_v=4.

At exact equality, all k1 centers outside X select a heavy unsaturated residual target, and X=Y=0. The selection can be changed arbitrarily among the eligible heavy targets (the A62 proof holds for every such choice). If one center had two eligible choices, switching its choice would change M by one at two recipients, incompatible with the fixed even D_v and the equality type table. Hence every k1 has a unique eligible heavy unsaturated residual target. In particular it selects every such target (there is only one), and at all its other unsaturated residual leaves the internal indegree is one.

We need a quantitative version of the same observation. Let O count unsaturated vertices with odd D_v. The preceding theorem gives O<=47 lambda, R<=10 lambda for mutual edges, and 3Y<=61 lambda. From the A62 certificate obtain a1<=2 lambda, I<=lambda and the individual bounds on nonnegative terms used below.

Let E be the sum of D_v over charge-bad unsaturated vertices. For low-deficit e>2, D_v<=2e<=6(e-2); for k3,q12,e>1, D_v<=4(e-1); all other high types have D_v<=2e. For ordinary effective charge with odd D_v, the lost contribution is at most 3 per such vertex. Treat T and Q separately, using total charge 2T and dQ+2Q; T3 has zero charge. Thus

    E <= 6a1+6aP+2T+dQ+2Q+4uh+3O <= 170 lambda.

The number of charge-bad unsaturated vertices with D_v>0 is at most E. Those with D_v=0 belong to T3,V or high deficits paid by Se. For k>=5, the local Se term is s=27k-12-3(2q+h)>=18k/7-12>0 and integral; for k4,q<16, q<=11 and q+7h<=20 give s>=27. Thus the number of charge-bad unsaturated vertices is at most E+T3+V+Se<=172 lambda.

For the fixed selection, an unchosen heavy eligible incidence b->j contributes at least two units of D_j. If j is charge-good, it cannot be a heavy recipient (its inbound capacity is exhausted by the selected sources), nor a k4 recipient (zero capacity), nor a light k1 (A7's heavy-recipient lemma). It can only be a light k2,q8,D2. Each such D2 target has at most one eligible source; let J count all k2,q8,D2 targets with an eligible source, regardless of the fixed selection. Choose independently uniformly among the at most four eligible targets at every k1 source. Each of these J targets becomes a T vertex with probability at least 1/4. The certificate bounds T<=4 lambda/15 for every choice, so by expectation J<=16 lambda/15. Every ambiguous source has at least one unchosen incidence, and these can be charged to the bad-target inbound units or the J targets. If A counts ambiguous sources outside X,Y, then 2A<=E+2J, hence A<=87 lambda.

Take B to be the union of charge-bad vertices, X/Y centers, ambiguous sources, and the endpoints of all mutual residual edges. Its size satisfies

    |B| <= I+172 lambda+X+Y+87 lambda+2R <=320 lambda.

Consequently on any retained vertex set disjoint from B all exact-frontier rules hold locally: the stated charge-good type table, no mutual residual edge among retained vertices, k1 selections unique and present when all four residual leaves are retained, and all their selected contributions into retained recipients exactly two. Each known residual-source slot is an actual tag because the reverse incidence is nonresidual. For a known target, the sum of known raw hits plus one base unit per known bad incidence with no known hit is a lower bound for c_v (at saturation) or D_v (at unsaturation). This is sufficient for the finite relaxation below. No assumption of exact global equality is required.

## 2. Stronger short-cycle obstruction at a locally good high-deficit hub

Suppose k_v>=2, and all vertices on a residual-only paired cycle at v are outside B, as is v. Every unsaturated cycle vertex is light with D_j=2: each is residual at the nonselecting hub v and hence has a positive nonselected contribution. A heavy recipient has no capacity for that, and k4 has zero charge.

Use the oriented cycle notation of the pinned short-cycle theorem: i->i+2 at v, second endpoint z_i, paired neighbors i-1,i+1. The forced images are f(i,i+2)={i-1,z_i}, f(i,z_i)={i-1,i+1}. The incoming step-two predecessor i is outside H_(i+2)(v); if its image meets that group, i is residual there. Secondary reciprocation is impossible because the pair-neighbor sets of distinct vertices of a simple cycle of length >=5 are distinct.

* Length five: i-1 lies in H_(i+2)(v), so i is residual at i+2, and all cycle vertices are unsaturated. For every j there are two bad incidences, j residual at v and j+2, plus an external slot ending at j from the residual edge at center j+3 with source j+1. Its image contains j=(j+3)+2 in H_(j+3)(v). Thus D_j>=3, a contradiction.
* Length six: an internal secondary endpoint must have z_i=i+3. Then i is residual at i+2 and i+3, because the two corresponding images hit their H groups. Also i-2 is residual at i, since its image hits i-3=z_i in H_i. Thus i is unsaturated with three distinct bad incidences at v,i+2,i+3, impossible.
* Length seven at k2,q8: alpha of the cycle conflict graph is <=2, so the pinned theorem requires >=4 secondary chords. The allowable offsets are +3,+4. Each forces i residual at i+2 (its image hits the successor or step-two successor). The secondary target j receives two distinct inbound slots from v and one from i+2, so if j is unsaturated D_j>=3. Hence j must be saturated. Offset +4 is impossible since f(i,j) hits j+2 and makes j unsaturated. Thus all chords have offset +3, with distinct unsaturated witnesses S={i+2} and saturated targets S+1. Disjointness gives 2|S|<=7, contradicting >=4.
* Length eight at k2,q8: offset -3 is impossible, since j=i-3 is unsaturated by f(i,j) hitting j+2, and the residual edge at i with source i-2 sends a third inbound unit to j (in addition to two from v). Allowed offsets +3,+4 have distinct unsaturated witnesses i+2, and their targets must be saturated as above. If both parity C4s have their two opposite chords, in each parity the two targets of the opposite chords are adjacent in the step-two C4, so their set intersects its shift by -2, the witness set. If at least one opposite chord is missing, the pinned counting theorem gives at least seven secondary chords. At most two permitted chords can end at one target, so there are at least four saturated targets disjoint from at least seven unsaturated witnesses on eight vertices. Impossible.

Thus under these local rules the five-cycle and chorded six-cycle are forbidden at every nonselecting high-deficit hub; at k2 any residual-only cycle is a chordless six-cycle. The conclusion has no restriction on P_v.

## 3. Complete deficit-four exclusion

Let k_v=4 and suppose v and its entire neighborhood avoid B. Then q_v=16, D_v=0; all leaves are good, all extras paired, and every component of the paired graph is a cycle. The number g_v=t-4 of K5 groups is odd. Each K5 appears wholly in one alternating cycle, so an odd number m of groups have mixed K5/residual cycles. Each such cycle uses five residual leaves. Hence m is 1 or 3. The latter leaves a single residual leaf, impossible since cycles have length at least five. Thus there is exactly one mixed ten-cycle and eleven residual leaves in residual-only cycles. The only possible length partitions are 11 and 5+6; the latter is forbidden by section 2.

Retain the hub, the 16 residual leaves, and the unique mixed-cycle K5. Other groups are paired in complete K5-K5 cycles, and their vertices can be omitted from this necessary relaxation. Label residual leaves 0..15, K5 leaves 16..20, hub 21. Orient each cycle so the distance-two arcs point forward, relabeling within the two disjoint cycles. The fixed cyclic words are

    (0,16,1,17,2,18,3,19,4,20), (5,6,7,8,9,10,11,12,13,14,15).

At each known leaf i, its H_i(v) consists exactly of v, predecessor p_i, successor s_i, step-two successor d_i, and the second image endpoint z_i. Its image f(vi) contains d_i, never p_i,s_i or the step-two predecessor. The forced pair image f(i,s_i)={v,d_i}, step image f(i,d_i)={p_i,z_i}, and secondary image f(i,z_i)={p_i,s_i} follow from the regular five-tournament table of the pinned short-cycle proof. These tables also apply to mixed cycles. There is no reciprocal secondary between cycles or within one cycle (the pair-neighbor sets differ). Unknown second endpoints are relaxed.

For the residual conflict graph, every residual leaf spends one internal slot on its forced step-two arc. A residual independent five-set must block at least one full K5 (at least five cross slots), so all its second slots must go outside the residual set. A residual independent six-set would need ten cross slots but has at most six available. These are imposed, together with K5-freeness and at least 24 internal arcs (Z<=8). No assumption that alpha(R)<=4 is made.

The [necessary CNF encoder](oddstar_cyclefrontier_agent7.py) with [deterministic primitives](oddstar_frontier_common_agent7.py) is sound by the following direct projection of any actual graph:
- F(i,j,w) records membership in the unordered edge image; absent host edges have no hits. Each image has at most two known endpoints. R(i,j) is actual residual incidence; H(i,j) records membership in the K5 at i containing the hub, exactly as above. G(i,j,l) means same actual K5 at i, so it is transitive, each group has at most five known members, pairs have exactly one directed hit, a hit from a nonresidual source stays within its group, and H is constant on each group. Unknown vertices only relax sizes. U(i) is unsaturation, K(i,d) the actual deficit, B(i) in the code a Boolean heavy-recipient flag (not the exceptional set B of section 1). The allowed exact type table holds for all retained vertices by hypothesis. All retained residual incidences are one-way.
- At k1, known residual leaves form a clique and number at most four. If all four known, the unique selected target is among them. At k2, known residual leaves have alpha<=2 by q8,Z<=4. All residual caps q<=4k are imposed. M(i,j) is the actual heavy selection if both endpoints are known. Each source selects at most one target, k1 with residual target. Heavy recipients allow only contributions of selected sources; k4 allows none. A selected center supplies at most two known raw hits. Two known incoming internal hits at an unsaturated residual target of a k1 center force its unique selection of that target. These are necessary even if some other choices or flags lie outside the retained set.
- The raw-hit variables are the conjunction R(i,l) and F(i,l,j). A base unit is required only when j residual at i and no known incoming hit. Sum of these lower bounds is <=4 at saturation, <=2 at a light unsaturated target, <=4 at a heavy target (<=2 at k3), with selected counts <=2 (<=1 at k3). Zero charge k4 separately forbids any hit or bad incidence. All auxiliary conjunction and sequential cardinality variables extend an actual assignment using their prefix counts, including guarded counters.
- All K5 groups at the hub are assigned exactly on the retained known set; the omitted groups impose no extra constraint in this relaxation. The forced table, no-mutual property, and independence conditions above are the remaining clauses. Therefore existence of the stated local configuration implies satisfiability of the full CNF.

### Reproducible exact refutation

Compile the pinned existing verified checker [CheckOddStar62.lean](CheckOddStar62.lean), then run from this directory:

    lean -c checker.c CheckOddStar62.lean
    leanc -O3 -o checker checker.c
    python3 oddstar_cyclefrontier_agent7.py --mode 11 --full --proof --timeout 180 --solver "$(command -v cadical)" --checker ./checker

Local CaDiCaL 2.1.2 and Lean 4.36.0-rc2 run: 241745 variables, 1141796 clauses, SHA256 716bc5a10104e39f5819edcc9b2cc2c8eb520c94ee66f923ad098482ebfb1349; binary LRAT=true, 2623983 actions. The full model was UNSAT in 12.7 seconds including generation; the proof was also replayed on the regenerated identical CNF. The weaker non-full model was SAT, so it is not evidence for the theorem. The exact refutation, not the solver's bare return code, establishes unsatisfiability. The graph-to-CNF implication above is prose, not fully Lean formalized.

Thus no k4 vertex has closed neighborhood disjoint from B. Each exceptional vertex belongs to at most 5t+1 closed neighborhoods, giving N4<=320(5t+1)lambda.

## Status

[Lean arithmetic](OddStarFrontier7.lean) checks ten named declarations with --error=hasSorry, standard axioms only. This completes one of the equality-family exclusions and gives a reusable bounded-exception reduction for the remaining families. It does not settle the exact odd-t slope; independent review of the upstream certificates, local implication and new proof is required. No original-problem count change.
