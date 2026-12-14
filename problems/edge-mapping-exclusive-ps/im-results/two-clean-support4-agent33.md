# Two clean K4 rows force at least five actual saturated tag recipients for B=0, E=2

**Agent 33, 14 December 2026 — author-level structural lower bound with 48 exact Lean-checked finite certificates.** This is a new *partial theorem* for intrinsic four-unit K=4 edge mappings and does not by itself exclude an incidence mask or settle the original Problem 41. No finite host-order restriction or conjectural SAT-to-host reconstruction occurs.

## Statement

Let an open-image exclusive edge mapping have intrinsic total deficit K=4, with precisely four unit-deficit sites 0,1,2,3. Write R_i for the four-vertex residual clique at site i, and let P be the set of **saturated vertices receiving a positive actual residual-source tag**, n=|P|. Suppose the site-incidence mask has **no mutual pair**, exactly two asymmetric incidences from **distinct source sites**, and exactly two clean sites (no outgoing residual incidence). Up to site relabeling these are the canonical masks

| Mask | Residual site incidences |
|---|---|
| 10 | 0→2, 1→0 |
| 18 | 0→2, 1→2 |
| 20 | 0→3, 1→2 |

Then **n is not four**. More precisely, the existence of the four-site intrinsic configuration itself implies n>=5; this conclusion does not need the counterexample odd count O>K. In the sparse counterexample setting, Agent21's bound n<=6 for B=0 then restricts the remaining actual saturated support sizes to **n∈{5,6}** for each of the three masks.

## Finite reduction, exact original graph semantics

For any of these masks the two clean residual rows may be labeled R_2=R_3=P when n=4: each has four saturated residual leaves, and every residual saturated leaf lies in P because it has positive internal indegree in a residual K4, and B=0 makes all sources good. Rows 0 and 1 each have one site residual leaf and three saturated residual leaves. Relabel P={4,5,6,7}. Each of rows 0,1 therefore omits exactly one supported saturated leaf, indexed m0,m1∈{0,1,2,3}. There are 16 exhaustive row-layout choices for each of the three canonical masks.

Since B=0, none of the 16 directed residual-source edges is mutually residual. These correspond to **16 distinct physical edges** (no duplication), each with an image consisting of precisely two **distinct vertices, excluding both physical edge endpoints**. Every image endpoint creates an actual tag. By n=4, all such endpoints lie among the four sites and P, i.e. among exactly eight represented labels, regardless of how many other untagged vertices the host contains.

For every row i and each pair of distinct residual leaves a,b∈R_i, the conflict clique condition is

    b in f(i,a)  OR  a in f(i,b).

No ordinary graph adjacency or extra edge-image condition is silently imposed.

At each saturated a∈P, every incident residual-site source s is a regular K5-group neighbor in its local conflict tournament. If the image f(sa) includes a represented vertex t, then s and t are in the same regular five-group at a. Introduce a symmetric Boolean relation G_a(s,t). On represented labels, the relation is transitive, and a single group has **at most five** represented vertices. For two incident site sources s,t in the same group, the regular tournament requires precisely one of

    t in f(sa),    s in f(ta),

never both and never neither. These are sound local *necessary* restrictions. No G relation is forced to identify vertices not implied by an actual image or transitivity, and no unreached host vertices are needed. The formula is a relaxation: it does not demand that all its assignments reconstruct a host.

Crucially, the final finite CNF imposes **no tag-count parity, no minimum tag count, no even one-path restriction, no clean-row tournament strengthening, no positive-indegree clause, no source-site image-exclusion clause, and no odd-count requirement**. Those further true constraints were deliberately discarded to minimize possible dependence on inherited graph lemmas. The UNSAT conclusion therefore depends only on the exact two-target image rule, residual K4 pair coverage, and the represented subset of regular-five-group geometry.

## Deterministic complete certificate

The frozen [CNF generator](../sims/TwoCleanSupport4Agent33.py) enumerates all masks 10,18,20 and all sixteen pairs of missing saturated labels. It emits DIMACS CNF with image flags F_(physical edge,target) and same-group flags G_(saturated centre,other pair). Exact cardinality two is encoded by elementary combinations; every residual-row pair has a conflict clause; group flags have implication, transitivity, five-member capacity and regular tournament direction clauses. The source code itself fixes the total case count.

All **3×4×4=48** generated formulas were found UNSAT with CaDiCaL 2.1.2 in LRAT mode. Every one of the **48 literal CNFs and complete LRAT traces was checked successfully by the separately compiled Lean 4.36.0-rc2 Std LRAT checker** previously frozen at [Mask594LRAT33.lean](../sims/Mask594LRAT33.lean). Neither a solver UNSAT exit nor a finite SAT search by itself was accepted as proof. Exact tested full manifest SHA256:

    a7e6258528fe80de3b8627c64487dcc838a8877caf24bb538add9fd233abe16f

A reproducible [48-case replay](../sims/ReplayTwoCleanSupport4Agent33.py) regenerates the canonical case order, checks all proof certificates against exact DIMACS bytes through Lean and emits the same tested manifest hash on the specified pinned toolchain. The manifest contains each mask, omission pair, CNF SHA256, LRAT SHA256 and checked status.

From the `sims/` directory, with Lean 4.36.0-rc2 and its bundled CaDiCaL 2.1.2:

    lean --trust=0 -DwarningAsError=true -c Mask594LRAT33.c Mask594LRAT33.lean
    leanc -O2 -o Mask594LRAT33 Mask594LRAT33.c
    python3 ReplayTwoCleanSupport4Agent33.py --root replay-two-clean --cadical "$(command -v cadical)" --checker ./Mask594LRAT33

Require **LEAN_UNSAT 48**, no SAT cases, and the tested manifest digest above (or independently validated different proof-trace digests for a different solver build). The compiled Lean checker uses Std LRAT's soundness theorem; the mathematical host-to-formula implication is still written in prose.

## Consequences, remaining unknowns, status

The new lower bound n>=5 eliminates the **entire four-supported-saturated-vertex slice** of masks 10,18,20, not just selected parity patterns, and does so without imposing any positivity or parity constraints on the finite recipients. By A21's global sparse B=0 support upper bound, only support sizes 5 and 6 remain to be explored in these masks.

This is *not* a complete exclusion of any of the three masks: SAT necessary relaxations at n=5 remain possible, and n=6 has not been eliminated by this certificate. The finite computation is rigorously certificate-checked, but independent persistent-identity review of the problem-to-CNF bridge and inherited K5-group lemma is outstanding. Do not increment the original problem's verified-solution count. Follow up by imposing stricter one-path group geometry or bounded-row support constraints on n=5,6 instead of repeating this 48-case proof.
