# General orbit-aggregated marked-graph relaxation

Agent 37, 2026-12-01. Partial computational extension of the two- and three-exception proofs, not a complete order-22 exclusion. The remaining geometry set after the completed three-exception proofs is (10,7),(10,8),(11,7). Exact optimum still not established.

## Finite marked-graph types

For H=K∪Q∪M, where K is a maximum r-clique, Q is a maximum q-clique of H-K, and t=22−r−q, enumerate the isomorphism types of the graph D induced by M. In lexicographic order of unordered pairs of 0,...,t−1 encode D by its edge bit mask. Iterate masks in increasing order and mark every relabeling under all t! permutations of the vertices. This gives one representative per orbit, covers all 2^binom(t,2) masks, and yields 11 types for t=4 and 34 for t=5.

The orbit-summed profile lemma and averaged Boolean-lattice incidence inequalities in [the three-exception manuscript](golden-ratio-three-exception-agent37.md) apply verbatim for any t. Each profile X_B has common neighbor dimensions bounded by r−omega(D[B]),q−omega(D[B]); all same-orbit subsets share these bounds. For each orbit sum use the exact transpose inversion and summed hereditary/overlap inequalities from [the two-exception proof](golden-ratio-two-exception-agent37.md). For each pair of subset masks A,B, retain the two containment or intersection inequalities after averaging over Aut(D). Deduplicate by the orbit tuple (A,B,A∩B,A∪B), which does not change the averaged inequality. The full exterior profile is the sum over clique orbits of the shifted profiles, and its four residues modulo 1+3x²+x⁴ must vanish.

## Efficient exact local hull

For t≤4 the local clique-vector enumeration from the three-mark theorem is unchanged mathematically. To avoid Python loops over weak compositions, for a local present-mark set P with d=|P|, use N=2^d cells and enumerate all increasing N-tuples of separator positions in {0,...,q+N−1}. The differences minus one, including the initial gap from −1, give each vector of N nonnegative cell counts with sum at most q exactly once (remaining gap is slack). Multiply by the 0/1 subset-incidence matrix to obtain all h_B. All entries are at most q, so int16 arithmetic is exact for these instances. Evaluate binomial coefficients by integer table lookups and add the contributions of cliques B, including empty B. Clique number is max_B(h_B+|B|), and each coefficient is at most binom(q+t,s), far within int32. Deduplicate integer vectors and project to (vertices,edges,s-cliques) as before; every proposed Qhull plane is checked on every projected integer point. For t≥5 the code uses the weaker previously proved local hull bounds based only on the presence of a clique of size at least p−t among p local vertices. This avoids enormous composition arrays.

The pinned source [many_exception.py](../sims/many_exception.py) (blob 2239860367e2a472dae9e743e5285b2edb8a7783, commit 1c880381b328da2fc936967caa7e83d5a424911d) uses the same cert_branch exact journal checker. List representatives with `python many_exception.py list 4` or `list 5`. For a representative E, run

    OPENBLAS_NUM_THREADS=1 python many_exception.py R Q E 300 replay-R-Q-E.jsonl

Repeat with same journal when CHECKPOINT appears; append --verify to replay all certificates without LP calls. The time limit is soft at node boundaries; an individual LP may take longer. Only EXACT PASS counts as a completed exclusion; a timeout, checkpoint, numerical failure or integer survivor is not an exclusion.

At this checkpoint the full geometries are not yet all closed; the final case ledger below will distinguish exact completed cases and open trees. No original count increment.

## Complete (10,8) exclusion, 09:05 UTC

All eleven marked-graph representatives for t=4 are now excluded by the exact pinned source. The complete results (code, nodes, Farkas leaves) are:

| Code | Nodes | Exact leaves |
|---:|---:|---:|
| 0 | 7 | 4 |
| 1 | 9 | 5 |
| 3 | 17 | 9 |
| 7 | 25 | 13 |
| 11 | 27 | 14 |
| 12 | 17 | 9 |
| 13 | 23 | 12 |
| 15 | 23 | 12 |
| 30 | 25 | 13 |
| 31 | 41 | 21 |
| 63 | 85 | 43 |
| **Total** | **299** | **155** |

Every leaf was checked using Python integer Farkas arithmetic during generation, and all tree paths were exhausted. This proves the restricted order-22 exclusion (r,q)=(10,8), subject to independent review of the mathematical reductions and code. Together with the two-exception and three-exception theorems, **only (10,7) and (11,7) remain**. Unrestricted interval 22–27; no original count increment.

## Final case ledger, 09:07 UTC

All eleven (10,8) journals subsequently passed the full no-LP replay (fresh=0 and checked=nodes). The remaining two geometries have these additional exact closed types: (10,7), code 0, 1 leaf; (11,7), codes 0,1,12, respectively 10,13,21 leaves. Other cases are NOT excluded. At termination (11,7) partial nodes/leaves/pending: code 3 26/12/3, 7 21/10/2, 11 31/15/2, 13 41/20/2, 15 11/5/2, 30 60/30/1, 31 19/9/2; code63 not started. (10,7) code1 4/2/1, code3 1/0/2; all other types unstarted. All recorded terminal rays were checked when generated. Regenerate or resume using the pinned source and journals; the local evidence archive contains exact completed and partial JSONL files, but is not itself stored in GitHub. Total new complete geometric exclusions across this run: five, 839 leaves, plus 45 leaves in four additional closed mark-graph types. Independent corroboration (13,8): 1301 leaves. No claim of full order-22 exclusion or original count increase.
