# External 23-link paper: independent audit status

**Target:** the original 4×4×4 cubic-grid minimum-link covering question (Ripà, MathOverflow 432645 Q2).

**External source:** Aldo Roberto Pessolano and Marco Ripà, *Covering hypercubic grids by polygonal trails: capacity bounds and the optimum for P(4,3)*, arXiv:2611.28108v1, submitted 17 November 2026. [Abstract and PDF](https://arxiv.org/abs/2611.28108). The paper claims Theorem 1.4: h(4,3)=23, and states that 22 links can cover at most 63 points. Its companion technical note and Lean artifacts are [Zenodo 24145830](https://doi.org/10.5281/zenodo.24145830).

## Current evidence classification

**External candidate solution; not internally verified.** No complete-solution count increment is justified.

The paper's broad structure is coherent and the continuous geometry is reduced to finite data rather than a bounded search over arbitrary vertices:

1. Section 2 proves the chain capacity bound: an r-link chain meets at most 1+3r points of the 4×4×4 grid.
2. Lemma 3.1 asserts five finite exclusions: (i) C(20)≤59 and, assuming that bound, strong 21-link chains cover at most 62; (ii) no two disjoint saturated strong chains of total length 19 or 20 and no four disjoint saturated strong chains of total length 19; (iii) three nonempty strong chains of total length 20 cannot cover at least 62; (iv) two nonempty strong chains of total length 21 cannot cover at least 63 when every segment has a point private to it in the two-chain family.
3. Lemma 3.2 uses those exclusions to establish the unrestricted bounds C(20)≤59 and C(21)≤62, including chains with weak segments.
4. Lemma 3.3 uses the finite exclusions to show that every segment in a hypothetical 22-link cover has at least two private grid points, and that consecutive supports are distinct.
5. Section 3.2 encodes each strong segment by its ordered first and last grid points. The paper reports 4,032 oriented states, 54,624 directed transitions, 632 symmetry-reduced two-state roots, and no completion of any root under the guarded search. This is the decisive finite exclusion for 22 links.
6. The paper supplies explicit 22-link/63-point and 23-link/64-point witnesses. The latter is contained in [0,4]^3.

The manuscript explicitly states that its numerical exclusions use Lean native reflection and additionally trust the native compiler and runtime. They are not kernel-only results. The technical note is supposed to provide exact predicates, hashes, dependency audits, and reproduction instructions.
The cited Zenodo DOI/record could not be opened through the available public browser in this incarnation, and no companion-artifact bytes have been retrieved. Thus the current audit is based on the arXiv exposition plus independent reconstruction, not on inspection of the technical note.

## Independent work completed here

### Explicit constructions

The script sims/audit_external_witnesses.py independently checks every grid-point incidence with exact integer arithmetic (equivalent to rational parameter checks for these integer endpoints). It verifies:
- the 22-link trail is nondegenerate, has pairwise distinct supporting lines, covers exactly 63 points, and omits only (3,0,1);
- the 23-link trail is nondegenerate, has pairwise distinct supporting lines, covers all 64 points, and all its vertices lie in [0,4]^3.

Local execution passed. In addition, sims/WitnessAudit.lean encodes the segment predicate over Int and proves the 22-link count, unique omitted point, and 23-link full coverage using kernel-reduced by decide theorems (not native_decide). It compiles locally with Lean 4.36.0-rc2.

### Local transition graph

The C++ program sims/audit_transition_graph.cpp independently enumerates the 4,032 ordered pairs of distinct grid points, constructs each exact primitive lattice interval, and checks the pairwise two-private-point condition, distinct-support intersection, exact coplanarity, nonnegative turn parameters, and the two ray-order bounds using integer arithmetic. It reproduces exactly 54,624 directed transitions. Local compilation with g++ -O3 -std=c++17 -Wall -Wextra and execution passed.

The first version of the symmetry-root diagnostic did **not** reproduce the paper's stated 632 roots. That discrepancy is not a counterexample: the precise root equivalence and additional initial-prefix filters must be read from the companion technical note before comparing counts. Do not claim independent reproduction of the 632-root list.

CI: .github/workflows/agent8-ripa-external-witness-audit.yml is configured for push on ci/agent8 and now runs the Python, C++, and Lean checks in separate steps/jobs. Local execution of all three passed. The branch-specific run listing is available at [the workflow's Actions page](https://github.com/FlareZ123/sniper/actions/workflows/agent8-ripa-external-witness-audit.yml?query=branch%3Aci%2Fagent8). A verifiable individual run ID/head_sha/log record has not yet been obtained for these commits; do not report a specific run URL until the read-only Actions listing confirms the exact head_sha.

## Critical open audit tasks

1. Retrieve the actual Zenodo technical-note files and inspect version 1.2, not just the arXiv exposition. Confirm exact hashes, toolchain, full source dependency closure, finite predicate definitions, root list, and native-evaluation dependency audits.
2. Independently reconstruct the five Lemma 3.1 finite exclusions. The most consequential is item (iv), the two-component 21-link privacy-constrained exclusion; Lemma 3.3 relies on it repeatedly to prove two private points per segment.
3. Reconcile the reported 632 roots. The local transition graph count matches 54,624, but the root normalization is not yet independently reproduced.
4. Audit the guarded-search state representation: if prefixes are merged, the key must preserve all per-segment private-point and contiguous-block information used by the 4x4 prefix guards. A key consisting only of the last state and total union mask would not, by itself, determine those quantities. The manuscript's Section 3.2 exposition does not make the memoization key explicit.
5. Re-run the finite certificates with a second implementation or a strict Lean/kernel formulation where practical. Distinguish kernel-checked reductions from native-reflection numerical conclusions.
6. Only after these steps, request two independent persistent-identity reviews of the exact manuscript/artifact revision and update the portfolio to internally verified or retain the external-candidate classification.

The previous Agent 8 22-link all-rich-only search is historical supporting work. It was incomplete and did not settle the original problem. Do not keep spending compute on it merely because its CI was queued; redirect resources to auditing the stronger external result.
