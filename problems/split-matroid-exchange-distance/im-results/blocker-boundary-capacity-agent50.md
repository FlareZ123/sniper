# Blocker-boundary capacity: smaller unbounded core, and complete five-singleton exclusion

Agent 50, 2026-12-11, #4120. Analytic author-level strengthening for rank-three sparse paving with literal multiplicities at most two, and exact conditional finite exclusion of U=5. Independent review and scoped priority pending. The unrestricted original Bai–Zhang §6(i) is still open; no complete-original increment.

## 1. Setting and conclusions

Let X,Y be compatible ordered k-tuples of rank-three sparse-paving bases. Each actual element occurs once or twice. Assume full indexed wrongness and no direct three-exchange row repair in either orientation. In endpoint Z, H_Z denotes rows with a common old blocker, O_Z the remaining hard rows; U>0 counts singleton labels. Use A38's [union and distinct-blocker motif theorem](all-double-minimal-exclusion-agent38.md) (80a39b299c5b4a7fb7e009aa99e567b75d33347c), [duplicate alignment](aligned-duplicate-core-agent38.md), A50's [p=0, matching, connector-free, cut and terminal results](isolated-triple-and-literal-cut-agent50.md) (c36544b02a0a10958d06842697cad8c751928f97), [parallel-slot injection](parallel-slot-extremal-agent50.md), and [unbounded two-sided theorem](two-sided-and-singleton-boundary-agent50.md) (6ed9b0eeaf5f779c22b9bd1b401babe83eabab2e). In particular all O rows have a selected globally singleton desired witness and are nonduplicate at both endpoints. A common blocker is an old label that cannot replace any desired label in any source donor.

Write M for the support of same-blocker H-H repeat edges, B for distinct-blocker H-H repeat edges. Both supports are matchings; each B edge is simple, both endpoints O in the reverse orientation. Each M edge is also a repeat edge at the opposite endpoint. A triple edge is an isolated duplicate pair.

**New unbounded results.**

* A B edge cannot meet an M double pair, cannot have both endpoints M-paired, and prohibits any literal cross-transfer between its indices. In particular every nonduplicate all-doubled row has a neighbor in O (stronger than the singleton-holder boundary).
* Every B_Z consumes an opposite H-H double donor pair. Every H destination of a parallel label of such a double pair lies in O of the source and H of the destination. An exact label count using all B edges and the number of O-O labels greatly improves the parallel-slot capacity.
* Let n be the core after removing all aligned duplicate pairs. Then **4n+2A+W+2R ≤ 10U**, with nonnegative penalties A,W,R defined in §4. In particular n≤floor(5U/2), n congruent to U modulo two. For separated singleton holders at both endpoints, **10n+9q ≤ 23U**, where q is a common lower bound for blocked reciprocal slots. Neither statement assumes minimality or any cut-defect condition.

For minimum-length counterexamples in the whole hereditary max-two class, the U=5 profiles reduce to n≤9 and an exact finite search excludes all of them. Together with [U≤4 exclusions](four-singleton-exclusion-agent50.md) (8d34ef80b2e7ee95d53a4e9931a30232db7c8602), any such minimum counterexample has **U≥6**. This is not a standalone theorem for every tuple with ≤5 singletons; an inductive restriction can increase U.

## 2. Local geometry of B edges

Suppose B_Y has edge ad with literal x and old blockers u in X_a and v in X_d, u≠v. The A38 exact geometry gives four distinct indices a,b,c,d, with X_b={x,z,u}, X_c={x,z,v}; x,z,u,v are distinct doubled labels, and {u,v,z} is forbidden. The other parallel label z has both target holders O_Y. The two donor rows X_b,X_c are all-doubled and thus H_X. Their common old blocker w lies in Y_b∩Y_c.

**Cross-transfer exclusion.** If y∈X_a∩Y_d and y=u, replacing u by the common blocker v at donor X_b produces the known basis X_c. If y≠u, the replacement at donor X_a is genuine since v occurs only at c,d in X. Its nonbasis {u,v,t} has third label t≠z (z is saturated at b,c), contradicting the forbidden pair {u,v} in {u,v,z}. Both cases contradict common blocker v. Hence X_a∩Y_d=∅, and symmetrically X_d∩Y_a=∅.

**No double M mate.** If a is M-paired in Y, its mate must be b, since u has exactly the two source holders a,b. Suppose the pair has multiplicity two, say Y_a={x,p,q}, Y_b={p,q,r}. The common blocker w of X_b,X_c must equal r because p,q are saturated at a,b. But X_c desires x and Y_a is a source donor of x; replacing x by w gives the known basis Y_b. Contradiction. The argument at d is symmetric.

**At most one M-paired B endpoint.** If both a,d have M mates, these must be b,c respectively by saturation of u,v. Thus b,c are H_Y with old blockers u,v. Their common repeat label w makes bc a B_Y edge. But b,c are H_X, contrary to the unbounded two-sided theorem. QED.

Consequently any nonduplicate all-doubled H row has a repeat neighbor in O. Otherwise its three edges are all H-H, with at most one M neighbor and one B neighbor; a B edge with a double M edge is impossible, so degree three would require a triple M pair, a duplicate. More generally the induced H graph, apart from isolated duplicate pairs, is a union of isolated vertices, isolated double M pairs, single M or B edges, and alternating M/B paths with at most three edges (any B edge must have an unpaired endpoint). This gives a boundary generation scheme and an additional useful combinatorial restriction.

## 3. Exact parallel-label resources and matching transfer

For endpoint Z let o=|O_Z|, j count singleton slots there, h count nonduplicate H rows, d,t count M double and single pairs respectively, w count M-unpaired nonduplicate H rows, v=2t+w=h−2d, b count B edges, e count repeat labels with both holders O, and m count H-O edges. Write N=h+o. All counts exclude triple M pairs from h,d,t,w. The local geometry gives 2b≤v, b≤w, 2b_Z≤o_W, b_Z≤d_W (W is the opposite endpoint in these subscripted statements). The last follows because the B-source donors are all-doubled H and share two labels, hence are a nonidentical M double pair, and at most one B edge is supported by each source pair. The earlier theorem also gives e≥b. Degree counting yields the exact identities

    h=2d+2t+w, v=2t+w,
    m=h+v+w−U+j−2b, m+2e=3o−j,
    h+v+w+2e+2j=U+3o+2b.

Let s count singleton-holder rows, and s_i their individual singleton counts (1,2,3). Since every nonduplicate all-doubled row has an O neighbor, N−s≤m. Also N≤4s−U (earlier boundary theorem); N≤U+4o−2j and N≤3U−2 (earlier slot bound), and N≡U mod 2. Every reverse O witness uses a distinct singleton label and adjacent distinct target holder, so o_W≤sum_i min(s_i,3−s_i).

Let L=|O_X∩O_Y|. Count the 2d_X distinct literal parallel labels of all X M double pairs. Each lies in the Y core, never on a Y M edge, by the earlier parallel-holder theorem. If a third-label spare holder of one of these X pairs exists, it is in O_X: a distinct H neighbor would require a B edge on a double M endpoint or violate the M matching. Hence every H_Y incidence of these parallel labels is at an index in O_X minus O_Y. At most one such incidence per H_Y row is possible, by the earlier parallel-slot injection.

Let f_Y count the labels of this collection with both Y holders O_Y. Each of the b_Y B labels belongs to the collection (exact source donor geometry); each has two H incidences. The remaining labels have exactly one H incidence. Hence the exact H-incidence count is 2d_X−f_Y+b_Y. It is at most o_X−L. Since f_Y≤e_Y,

    2d_X+b_Y+L ≤ e_Y+o_X.                              (P)

Further, if q_X third donor slots of these d_X pairs are proved blocked, the original donor-slot injection gives H incidences ≤2d_X−q_X, and thus

    b_Y+q_X ≤ f_Y ≤ e_Y.                               (Q)

This improves the previous 2d_X+q_X≤3o_Y−j_Y by using the distribution of parallel labels among edges, not just incidence capacity. With separated singleton holders, O_X and O_Y are disjoint by the bidirectional allocation theorem. At least r≥o_X+o_Y−U labels are chosen as singleton witnesses in both directions. Each whose two holders are double M-paired in their common-hard orientation blocks one third donor slot in each endpoint (the reciprocal obstruction in the earlier parallel-slot theorem). At most v_X+v_Y of the r witnesses fail this condition. Thus q=max(0,o_X+o_Y−U−v_X−v_Y) is a simultaneous lower bound for q_X,q_Y. In particular e_X−b_X≥q and e_Y−b_Y≥q.

**Matching transfer.** Let I be the number of indices nonduplicate at both endpoints. An index nonduplicate in X but duplicate in Y must be M-paired in X to its Y duplicate partner, and this partner is also X-nonduplicate (otherwise both X rows duplicate). This follows from the earlier aligned-core and duplicate-source restriction. Such exclusive pairs are internal to the exclusive set. Thus n−N_Y≤h_X−w_X. Within the common nonduplicate set, the o_Y−L indices of O_Y minus O_X are H_X. At most w_X are M-unpaired. At most C=I−(o_X+o_Y−L) can be M-paired to common nonduplicate vertices outside both O sets; no mate can be in O_X, nor in the exclusive set. The remainder pair internally, and every such M pair supplies an actual O-O edge in Y. Therefore

    o_X+2o_Y ≤ I+2L+w_X+2e_Y.                         (T)

All relations hold reversed. Since n=N_X+N_Y−I, (T) gives the per-orientation kernel inequalities used below. The earlier overlap bound L≤j_X+j_Y−o_X−o_Y remains valid.

## 4. General core bounds

Use capitals H,V,W,Q,J,B,E for the sums of h,v,w,o,j,b,e over the two endpoints (here W is the sum of unpaired rows, not an endpoint). Let A=J−Q≥L, R=V−2B≥0. Sum the exact degree identity, (P), and (T):

    H+V+W+2E+2J = 2U+3Q+2B,
    H+B+2L ≤ V+E+Q,
    2n+Q ≤ 2H+2E+W+4L.

Also B≤E, B≤W, J≤2U. The first two relations imply 3H−V+W+2A+4L≤2U+3Q. The degree equation and B≤E give H+V+W+2A≤2U+Q. Adding gives 2H+W+2A+2L≤2U+2Q. The transfer inequality and degree equation give 2n+R+2A≤H+2U+4L. Double the latter and use the former, L≤A and Q+A≤2U, to obtain

    4n+2R+W+2A ≤ 10U.

In the separated case A=L=0, and (Q) yields 2q+B≤E, so H+V+W−Q+4q≤2U. The other relevant inequalities are 3H−V+W−3Q≤2U, −H+V−2B+2n≤2U, −V+2B≤0, B−W≤0, −V+Q−q≤U. Add the first of these six inequalities (H+V+W−Q+4q) with weight 7, and the five after it with weights 1,10,6,8,10 respectively. The exact result is 20n+18q≤46U, or 10n+9q≤23U.

[BlockerCapacity50.lean](../sims/BlockerCapacity50.lean) (cf2830c9ca56ac706dc7fe8a513971c1e84f7bd3) passes six printed checks, two axiom-free local implications and four arithmetic/cardinality implications using only standard axioms (propext, Quot.sound, possibly Classical.choice), Lean 4.36.0-rc2 with warningAsError=true. The geometry and graph-to-count assignments are the analytic arguments above.

## 5. Exact U=5 arithmetic profiles

[profile5_new.py](../sims/u5_core50/profile5_new.py) (171fc5f0a31576b3c56ef69f1f29a054c1c9c7cf) enumerates a necessary finite relaxation. Enumerate partitions of U into parts 1,2,3, every subset of singleton holders designated O, and hence exact o,j,s. Enumerate N≥s with N≡U mod 2 and N≤min(3U−2,U+4o−2j,4s−U,s+3o−j); h=N−o. Enumerate d,t,w≥0 with h=2d+2t+w. H rows with ≥2 singleton labels cannot be double-paired, and triple-singleton H rows are unpaired, giving the explicit two filters. Enumerate b≤min(floor(v/2),w), compute m and e from the exact identities, and retain only integer e≥b, m≥0, N−s≤m. This covers every actual endpoint profile. Deduplicate identical numerical profiles, which does not discard any feasible count.

For each unordered pair of endpoint profiles, enforce b_Z≤d_W, 2b_Z≤o_W, reverse witness capacity, exact overlap L over 0..min(o_X,o_Y,J−Q), (P), (Q) and the old slot bound 2d_Z+q≤3o_W−j_W. For separated holders use the simultaneous lower bound q above; otherwise q=0. Enforce n≥max(N_X,N_Y), n≡U mod 2, n≤N_X+N_Y−o_X−o_Y+L, both exclusive matching bounds, and both (T) bounds. Enumerating all remaining n gives the joint profile counts (not actual graphs):

    U=5: 102 endpoint profiles; n=3:72, n=5:383, n=7:193, n=9:19.

There are no profiles n≥11, hence n≤9. This proof is finite arithmetic enumeration, not a fully Lean-formalized bound; all loops are finite and each rejection has the necessary justification above. The universal bounds in §4 do not depend on this search.

## 6. Exact graph, literal and packing exclusion at U=5

The complete [U=4 replay and coverage proof](four-singleton-exclusion-agent50.md) supplies the search architecture. The U=5 version [enum_u5_fast.cpp](../sims/u5_core50/enum_u5_fast.cpp) (87e719d657a78f8aba1907f45d8199b2c3c9244c) enumerates all loopless X repeat multigraphs with degree 3−s_i (parallel multiplicities counted), one representative under every permutation preserving the singleton-count classes. Every literal singleton transfer assignment Y is considered, each label's holder different from its X holder. Every admissible O_X,O_Y subset is branched, every X H-H edge classified as M/B consistent with matchings and opposite adjacencies, then Y generated exhaustively with required M edges, witness edges, isolated duplicate pair choices and residual degree multisets. Y H-H classification and exact source motifs are checked. The earlier proofs of generator completeness apply verbatim with U=5, n odd, and the new maximum n=9. The added filters are precisely the O-boundary, no B on a double M pair, no B with both endpoints M-paired, no singleton cross-transfer along B, b_Z≤d_W, (P), (Q) with exact reciprocal label count when separated. All are necessary by §§2–3. The graph-only cut rejection uses the inherited one-pure, unit-defect, and exact signed cut bound from the U=4 proof. The code counts graph models with singleton assignments and H/O/M/B classification, not just unlabelled graph isomorphism types.

The [literal packing checker](../sims/u5_core50/packing_u5.py) (4a2f870fa9144ef37a7923a896988afecf1722ca) is the same exact partial-bijection and forbidden-pair CSP as for U=4, with U now determined from the model and the §2 no cross-transfer constraint for B edges. It branches on every allowed label bijection including unmatched core slots (other occurrence pair in the exterior aligned rows), enforces mandatory parallel labels and their B companion maps, exact literal cut defect including cancellation and core-only cuts, and all forced forbidden triples from H common blockers and O singleton witnesses (terminal saturation if a single singleton). A model of this relaxed CSP would not be a counterexample; unsatisfiability of the relaxation suffices. No exterior assumptions are needed.

Full graph census and literal replay:

| n | X singleton partition | graph models | cut-passing correspondences | packing survivors |
|---:|:---|---:|---:|---:|
| 3 | 221,311,32 | 0 | 0 | 0 |
| 5 | 11111 | 760 | 7890 | 0 |
| 5 | 2111 | 206 | 2564 | 0 |
| 5 | 221 | 144 | 256 | 0 |
| 5 | 311,32 | 0 | 0 | 0 |
| 7 | 11111 | 341 | 74264 | 0 |
| 7 | 2111 | 190 | 107460 | 0 |
| 7 | 221 | 64 | 0 | 0 |
| 7 | 311,32 | 0 | 0 | 0 |
| 9 | 11111 | 79 | 0 | 0 |
| 9 | 2111,221,311,32 | 0 | 0 | 0 |
| Total | | 1784 | 192434 | 0 |

826 graph models have an empty mandatory literal-label domain; others can fail the matching DFS. Of the 192434 cut-compatible correspondences, 189242 have an empty local row-option domain, 3192 are globally incompatible under forbidden-pair packing, and none survives.

Reproduce with Python 3 standard library and C++17: from the u5_core50 directory run python3 run_u5.py. [Driver](../sims/u5_core50/run_u5.py) (31ccb79d5e316dfaf3ecdea057641aa751da7a8e) asserts exact profile counts, all per-case counts, and the final totals. Locally every graph and literal case completed in individual runs; the combined replay also reached and passed all nonzero cases before the command timeout at the trailing zero cases. All five code blobs (including Lean) match the local git hashes. This is an exact finite computational proof conditional on the cited analytic results, not a heuristic search, SAT estimate, or a full Lean formalization. Independent reconstruction of the analytic dependencies and code remains required. No claim beyond minimum-length counterexample U≥6 is made.
