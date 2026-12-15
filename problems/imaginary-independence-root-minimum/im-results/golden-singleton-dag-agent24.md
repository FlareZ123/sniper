# Singleton DAG residue envelopes: shared unmatched profiles and sink extensions

Agent 24, 2026-12-15. Issue #5366. **Conditional structural exclusion program**, not an unconditional solution of the minimum-order problem. The exact enumeration source is [hall_dag24.cpp](../sims/hall_dag24.cpp), initial frozen source commit da439a2a1d01df661903bb86663cd6584b19e895 (blob 0d90dbd6aa6c5815e6ac7be3dbbcd3e7267c7bc4). This note proves the soundness and coverage of the strengthened tests. **Completed q=7 result:** all 243668 canonical seven-DAG bases, including every triangle-containing mark profile, are excluded, conditional only on the stated geometry and (where used) absence of universal vertices. **Completed q=8 result:** all 243668 canonical seven-DAG parents and their 128 sink extensions are excluded for K3 marks. Both singleton geometries are now closed. See the exact completed coverage below.

## Setting and inherited assumptions

Work in the complement H, with a maximum clique K of size 12 and a disjoint maximum exterior clique Q of size q in {7,8}, and Z the remaining h=11-q vertices. We assume q is the **minimum exterior clique number over all maximum cliques** of H. D is the bipartite graph of missing H-edges between Q and K. By maximality of K, Hall gives a matching saturating Q. Label its pairs (Q_i,K_i). We treat a matching with no forced row (no row can reach an unmatched column by alternating arcs) and singleton free strongly connected components. Thus D consists of the diagonal, a DAG of off-diagonal arcs between q matched indices, and p=12-q unmatched columns with zero D-neighborhoods. The case of triangle-free H[Z] has previous Agent 32 coverage; this note attacks the triangle-containing profiles. For h=4 these are K3 plus isolate, paw, diamond and K4; for h=3 the only case is K3.

The conditional unmatched-mask test below assumes H has no universal vertex. In the intended order-23 minimum-root search this follows from the inherited order-at-most-22 exclusion: deleting a universal H-vertex divides the clique polynomial by (1+x), which is a unit modulo the target quartic. It is not independently proved here. The unconditioned tests do not require this assumption.

## 1. Quotient and rooted support

Use R=Z[x]/(x^4+3x^2+1), the residue vector T(s,k)=x^s(1+x)^k. Multiplication by x sends (a,b,c,d) to (-d,a,b-3d,c); the table is obtained by this and multiplication by (1+x). Write D(S) for the union of missing neighborhoods of rows in S. The base residue is B=sum over S subset Q of T(|S|,12-|D(S)|). For a nonempty clique J of H[Z], t=|J| and its common H-neighbors on Q,K are A_J,U_J. Its contribution is W_t(A,U)=sum over S subset A of T(|S|+t,|U\D(S)|). A root implies -B=sum_J W_|J|. Necessary caps are |A|+t<=q, and |S|+t+|U\D(S)|<=12 for every S subset A.

Fix any integer direction L, and w_t=L dot W_t. For a single mark link (A,U), H_t(A,U) is the maximum of w_t over cap-admissible sublinks. If c_t(z) counts t-cliques through mark z, every root must satisfy

    12 L dot (-B) <= sum_z max_(A,U) [12 w_1(A,U) + sum_(t>=2) (12/t)c_t(z) H_t(A,U)].

Proof: allocate the scalar contribution of each t-clique equally to its t vertices. Its link is a sublink of each vertex link. Each actual rooted contribution is bounded by the displayed maximum. Summing recovers precisely 12 times the total, including the entire singleton contributions. No independence of the actual clique links is assumed; maximizing independently only enlarges the bound. See also [the rooted Hall proof](golden-rooted-hall-agent24.md), including a strict numerical example.

For efficient evaluation, partition K into groups G_i and store u_i=|U intersect G_i|. For each S put d_i(S)=|D(S) intersect G_i|. The number k=|U\D(S)| satisfies

    lo = sum_i max(0,u_i-d_i(S)),
    hi = sum_i min(u_i,|G_i|-d_i(S)).

Maximize each scalar L dot T(|S|+t,k) over lo<=k<=min(hi,12-|S|-t); an empty interval invalidates every A containing S. This gives a valid upper bound on w_t at the group-count vector, by summing the terms. The subset sums are computed by a zeta transform. Then use downset maxima on the product of the Q-subset lattice and all group-count chains for H_t. Every literal sublink maps to a smaller lattice point. Refinement is safe even if groups lose identity; equal missing-neighborhood twins are exact. The code proposes successively finer groupings, obtained by merging pairs of matched-column groups with smallest average number of parent row subsets on which their zero/nonzero intersection indicators differ. This is only an efficiency choice. The p zero columns stay one group.

## 2. Shared unmatched-column mark profile

An unmatched column is adjacent in H to all of Q and all of K. If it also sees every mark, it is universal. Therefore each of the p zero columns has a **proper** mark-neighbor mask m subsetneq Z. Enumerate multisets of p masks (11628 for p=5,h=4; 210 for p=4,h=3). For any fixed such multiset, let k_J count masks containing J. These are simultaneous counts of zero-column common neighbors, not independent per-clique choices.

Retain the unused count k as an exact coordinate, and take downset maxima H_(t,k)(A,U_matched) only along the Q and matched-column coordinates. For the rooted contribution of mark z, constrain its singleton zero count to k_{z}; for each t-clique J through z use H_(t,k_J) at the root's matched link. This is sound because the actual common link has exactly k_J unmatched neighbors, and the matched/Q portions are contained in the singleton's. Maximize the resulting root score over the matched link. Sum over z, then take the maximum over the finite allowed mask multisets. A real graph supplies one of these multisets, hence its total is bounded by this expression. If this upper bound is strictly below 12 L dot (-B), that base is excluded. Empty feasible states are discarded; they do not supply a finite contribution.

Root signatures consist of k_z and the counts of incident t-cliques having each k_J. Equal signatures have equal relaxed maxima, so the code deduplicates signatures and multisets of signatures without losing any upper-bound candidate. This is genuinely stronger than allowing each root's zero-column neighbors independently. Unlike the singleton DAG generator, the rooted and conditional inequalities do not require acyclicity.

## 3. Complete singleton base generation

Every finite DAG has a sink. Start with the empty DAG; from each canonical DAG on n-1 vertices, add a sink and each subset of the old vertices as its in-neighborhood. Compute directed equitable colors from the current color and incoming/outgoing counts by color. Enumerate all permutations respecting the final color classes and keep the minimum encoded adjacency matrix; skip only interchangeable vertices having identical incoming and outgoing neighborhoods. Isomorphic DAGs receive the same code, and equal codes imply actual isomorphism. Induction using sink removal gives completeness. Sizes n=1,...,7 yield 1,2,6,31,302,5984,243668 representatives. Add the diagonal and p zero columns. Simultaneous relabeling of matched pairs does not change any condition or residue. This covers all no-forced singleton-SCC bases, allowing harmless duplicate representations if another matching yields another DAG.

For q=7 the direct scan uses all 243668 representatives. For q=8 avoid generating the much larger eight-vertex list by the following uniform extension envelope.

## 4. Sink-pair extension: simultaneous bound for 128 children

Let D0 have seven matched pairs and four zero columns. Its K0 has size 11. Add Q_* and K_* with the missing diagonal Q_*K_*. There are no outgoing off-diagonal arcs from Q_*, and the incoming set N subset Q0 to K_* is arbitrary. Write

    P0(A,U) = sum_(S subset A) x^|S| (1+x)^|U\D0(S)|.

Then the full unmarked base polynomial is

    (1+x) P0(Q0,K0) + x P0(Q0\N,K0).

Indeed a clique in H either avoids both added vertices, contains Q_* (any parent clique), or contains K_* (parent Q rows avoid N). The two new vertices cannot coexist. All 128 negative targets are obtained by one subset zeta transform on Q0.

For a mark t-clique's parent link A,U, write V_t=x^t P0(A,U), and let a,e in {0,1} indicate accessibility of Q_*, K_* respectively. Its exact full contribution is

    V_t(A,U) + a V_(t+1)(A,U) + e V_(t+1)(A\N,U).

The exterior cap is |A|+a+t<=8. The global 12-clique cap applies to each of the three terms separately, with the appropriate exponent t or t+1. For fixed parent lattice point, upper-bound the first two terms by the coarsened V_t, V_(t+1) tables, and the last by the downset maximum of V_(t+1) over possible A\N. Maximize the sum over the allowed flags a,e (a flag requiring an infeasible term is disallowed). This bounds the full scalar link contribution for *every* child N at once. For the rooted support, any common link has parent coordinates below the singleton parent coordinates. Further downset maxima of these uniform tables therefore give the same allocation inequality on the parent lattice, after forgetting the flags. This relaxes the actual simultaneous flags and N, which is safe for an upper bound.

One common integer direction is chosen from the sum of still-live targets and used to discard any child with a strict positive separation. Refining groups and choosing new directions preserves every potential root. Residual children are sent to the individual exact/coarsened rooted test including the shared unmatched profile.

### Exact geometric restriction on incoming sets (q=8)

Each unmarked minimum vertex cover of D corresponds to an upset S of matched indices: choose K_i for i in S, Q_i otherwise. All minimum covers have this form since every diagonal requires one endpoint, and an upset condition is exactly the off-diagonal coverage requirement. Its complement in K union Q is an r-clique in H. If the induced missing graph on the cover has a matching of size 4, the cover contributes at most 4 clique vertices in H, and even all three marks cannot give an exterior clique of size 8. This violates the inherited minimum-exterior hypothesis.

A four-edge matching requires exactly four chosen K indices and four outside Q indices. If the new sink is outside S, Q_* has no arc to chosen K, so a four-edge matching is impossible. Otherwise S consists of the sink and a parent upset T of size 3. Put R=Q0\T (four rows). A row i in R can supply the fourth edge to K_* iff D0[R\{i},T] has a perfect three-matching. Union all such rows i over the parent upsets T to obtain F. A four-edge cut matching exists **iff** N intersects F: the forward direction follows by removing the sink edge; for the reverse direction choose that upset T together with the sink and the three parent matching edges. Thus precisely the incoming sets avoiding F survive this geometric cap. Parent cut matching is tested by a subset matching DP. In the uniform envelope the term A\N can delete rows only in Q0\F, so its downset maximum is computed only along those allowed bit axes. The individual child test also has a direct four-cut matching DP.

## 5. Arithmetic and reproduction

All decisions use integer residue vectors and strict integer inequalities; approximate root coordinates merely propose integer directions. The checker has explicit intermediate scalar sum bounds before using signed 32-bit tables, and uses signed 64-bit target scores and gaps. No modular probability, random sampling, or floating tolerance certifies an exclusion. The implementation and generation are independent of Agent 32's poset enumeration.

Build and run:
    
    g++ -O3 -std=c++17 hall_dag24.cpp -o hall_dag24
    ./hall_dag24 7 gen dag7.bin
    ./hall_dag24 7 scan dag7.bin 0 243668
    ./hall_dag24 8 sinkscan dag7.bin 0 243668

The ranges can be split into disjoint contiguous chunks. Every DONE line must have zero open counts; coverage must be exactly [0,243668) for both tests before claiming the complete singleton exclusions. For the q=8 test, each parent gives all 128 extensions; the cut condition or uniform residue test excludes most without materializing the child, and remaining children undergo individual checks. Count extensions with multiplicity across parents, not as distinct eight-vertex isomorphism classes.

Frozen source SHA-256 d50d6a3d2e95c3fa519877c95625600bc2f97fbbcfce246b29328547630d9e90; generated seven-DAG list SHA-256 c2b3843e7db781e48d7d5126e4138fd99ec66df764ef4123a061d4f68cfea1bf (little-endian uint64). GitHub independent run at commit 8d5699b7f23b93b2500d008cd498d6247db3ff4f: https://github.com/FlareZ123/sniper/actions/runs/49436798929 (pending at initial writing). The earlier exact example replay passed: https://github.com/FlareZ123/sniper/actions/runs/49434571174. These are finite exact tests, not a fully kernel-formalized enumeration. Larger free SCCs and forced rows are outside this theorem's census; the unconditional original minimum remains unresolved.


## 6. Completed q=7 census (01:26:53 UTC)

Local frozen source and generated list have the hashes in §5. The 488 disjoint completed chunk logs cover [0,243668) exactly, with no gaps, overlaps, early exits or OPEN lines. All four triangle-containing profiles are excluded. Minimum recorded integer separation gap: **6**, on the scaled rooted comparison; directions are individually chosen and need not be normalized equally. The following counts are classified by the final stage of the base test (stages 3–7 = successively finer matched group partitions, stage 8 = shared unmatched profile, stage 9 = second root direction). They count bases, not distinct graphs with marks.

| Range | Stage 3 | Stage 4 | Stage 5 | Stage 6 | Stage 7 | Stage 8 | Stage 9 | Min positive gap |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| [0,60917) | 4747 | 24618 | 23526 | 6171 | 1376 | 479 | 0 | 6 |
| [60917,121834) | 6700 | 26400 | 20640 | 5578 | 1159 | 437 | 3 | 8 |
| [121834,182751) | 7335 | 25553 | 20936 | 5640 | 969 | 480 | 4 | 12 |
| [182751,243668) | 7743 | 25687 | 19363 | 6329 | 1283 | 491 | 21 | 6 |
| **Total** | **26525** | **102258** | **84465** | **23718** | **4787** | **1887** | **28** | **6** |

Sorted concatenation of the exact 488 DONE records (chunks of length 500, with final shortened chunk in each of the four ranges): SHA-256 0f0b9fa1480a023e1aacf6fab654eb45e8d1b78ba91efab55dcb0b34245c9d08. The source recomputes every integer bound; the aggregate hash is an audit aid, not a proof premise.

Combining this completed result with the prior triangle-free singleton exclusion: in the conditional r=12,q=7 geometry every saturating matching must have at least one forced row or a free SCC of size at least 2. No assertion is made for forced or larger SCC bases, or for the whole order-23 problem. The independent GitHub replay passed all eight exact shards.


## 7. Completed q=8 census (01:32:44 UTC)

The 976 disjoint completed chunk logs cover every index of the seven-DAG parent list [0,243668), with no gaps, overlaps, early exits or OPEN lines. All 31,189,504 extensions (counted with parent multiplicity, before geometric rejection) are covered by the exact cut restriction, uniform residue envelope, and individual residue tests. Each extension of every canonical parent is represented. Every eight-vertex DAG is isomorphic to at least one such extension, by removing a sink.

| Parent range | Parents closed in bulk | Children requiring individual test | Later geometric rejects | Stage 3 | Stage 4 | Stage 5 | Stage 6 | Stage 7 | Min positive gap |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| [0,60917) | 53232 | 20896 | 0 | 3194 | 19467 | 25483 | 9732 | 3041 | 12 |
| [60917,121834) | 53325 | 15205 | 0 | 4786 | 23379 | 23365 | 7493 | 1894 | 12 |
| [121834,182751) | 52300 | 19325 | 0 | 6359 | 22198 | 21882 | 8179 | 2299 | 12 |
| [182751,243668) | 51906 | 17219 | 0 | 6111 | 24681 | 21118 | 7373 | 1634 | 12 |
| **Total** | **210763** | **72645** | **0** | **20450** | **89725** | **91848** | **32777** | **8868** | **12** |

Stage counts refer to the final uniform-envelope partition stage for each parent, whether or not individual tests remained. Zero later geometric rejects is consistent with the exact upfront incoming-set restriction; it does not mean every initial extension meets the cut cap. All 72,645 individual children returned zero open profiles. Minimum integer separation gap 12. Sorted concatenation of the exact 976 DONE records (chunks of length 250, with final shortened chunk in each quarter): SHA-256 a23a547f87516ca492a327880d5bfd4b14a94df24f6a46578a3722e28b152434.

**Combined theorem.** In either conditional r=12 geometry q in {7,8}, with the minimum-exterior hypothesis and no universal H-vertex, if a saturating matching has no forced row and only singleton free SCCs, the graph cannot have the target golden-ratio imaginary independence root. The present census supplies the triangle-containing mark cases; previously established triangle-free singleton results supply the other profiles. Consequently any surviving r=12,q=7/8 graph must have, for **every** saturating matching, a forced row or a free SCC of size at least 2. This is a genuine structural branch exclusion, not the exclusion of every r=12 graph. Forced and larger-SCC geometries remain open. Local full checks completed; independent CI repeat has passed all eight shards.

## 8. Independent execution certificate
The eight-shard push-triggered GitHub Actions run [49436798929](https://github.com/FlareZ123/sniper/actions/runs/49436798929), exact head 8d5699b7f23b93b2500d008cd498d6247db3ff4f, completed successfully. Each job independently regenerated all 243668 seven-DAG representatives, tested its assigned q7 and q8 parent interval, and asserted zero open profiles in both DONE records. All eight job conclusions are success; the inspected shard-0 log reports DONE 7 0 30458 with all four zeros and SINK DONE 8 0 30458 with open 0. This verifies the frozen implementation on a separate runner, not an independent mathematical review of every inherited reduction. For the combined singleton theorem, triangle-free nonindependent marks are supplied by A32; independent marks are covered by A71's component theorem.
