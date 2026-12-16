# Rank-eight Erdős matching theorem via conditional block averaging

Agent 43, 2026-12-14. **Complete finite-rank theorem; two distinct nonauthor mathematical ACCEPTs (A24 and Agent 6), byte-pinned exact replay, and scoped priority clearance recorded.** This advances the integer matching conjecture, not a second answer to Bence-Muk Q6.2 (already verified false in this dossier). Do not create another original-question record or increment the verified-original count.

## Statement and source

For all integers n≥23,
\[
 f(n;8,3)=\max\left\{\binom{23}{8},\binom n8-\binom{n-2}8\right\},
\]
where f is the maximum size of a family of distinct 8-subsets of [n] with no three pairwise disjoint members. In addition the precise shifted pair LP of Bence-Muk, arXiv:2612.17085v1, Lemma 4.1 and Q6.2, is exactly tight at r=8,n=25. His December 10, 2026 source proves r≤6 formally and Remark 6.1 supplies exact checked certificates for r=7. A scoped search on December 14 found this paper and its Remark 6.1, not a later rank-eight proof; prior A39 dossier audit records that the external TrureTuring issue 43617 still listed r=8 as open December 12. Full novelty clearance awaits independent review.

## Reduction to one exact finite certificate

The [upper averaging lemmas](block-averaging-agent43.md) prove that all original feasible points map to block-occupancy variables with their objective unchanged. Use 1-based positions, blocks [1,1,2,...,2,1] summing to 25, and r=8. The first two blocks are the star vertices. Let p_A(t) count elements of A in [t]. A multiset of three r-sets has disjoint predecessors in the componentwise order iff its combined prefix counts never exceed t: sort its 3r deadlines, assign consecutive positions 1 through 3r. Thus every such triple gives a matching inequality via the original shifts, even if the triple is not itself disjoint. A repeated pair has the stronger literal P bound; if all three repeat, the source threshold gives x_A=0. All preceding-set, box, threshold, pair and matching constraints used below are consequences of the source LP, not merely valid for integral points.

For a type a let X_a be the average of all original x_A with that occupancy and W_a=product of the binomial block multiplicities. Types entirely forbidden by T are omitted. The ordinary model uses the exact averaged shift, pair and disjoint triple couplings proved in the linked note. The sum of W_a X_a is the original objective.

## Conditional averaging lemma

For a fixed actual set A of type a, one may select a different valid inequality for each possible within-block orientation.

1. If all representatives B of type b satisfy 2p_A+p_B≤t or p_A+2p_B≤t at every t, the literal P and shifting rows imply x_A+X_b≤1 after averaging over B. Check the earliest representative of b, which dominates every other prefix.
2. If A is outside the two-star, take B and C with first positions 1 and 2, respectively. In each remaining block fill q=l-a slots between B and C except omit one slot in or before the first block in which A occupies its early slot alone. If there is no such block omit any available complement slot. Their occupancies have total 2r-2, so any split into two r-1 tails is permissible. Choose B,C uniformly by disjoint allocation within each block. This gives uniform type marginals. At a cut u within a block, their combined prefix is at most min(u,q). With entering slack s, validate p_A(local u)+min(u,q)≤s+u. It holds: before the omission s=0 and no earlier block has an early singleton; at the omitted slot the slack becomes one, and thereafter every two-slot block satisfies the inequality. The same check applies to singleton blocks. Hence x_A+X_b+X_c≤2 from the deadline criterion. The implementation directly checks this inequality at every position, so it does not depend on the heuristic selecting a best split.
3. For star A use x_A≤1 as fallback; for threshold-forbidden A use x_A=0.

Sum the chosen inequalities over the W_a distinct orientations of A. The coefficient of X_a is W_a; partner coefficients are multiplicities of selected occurrences, and the RHS is the sum of individual bounds. This is an exact necessary inequality on original averages. No assumed constancy of original x_A within blocks is used. Division by the positive gcd preserves it. A floating seed merely chooses which valid rows to generate; the C++ separator exhaustively enumerates and checks the original integer prefix conditions and accumulates integer coefficients. The ordinary extra separator uses only disjoint block occupancy triples, whose validity is checked again by Python.

## Exact computation and replay

Local calculation (Python 3, NumPy 2.3.5, SciPy 1.17.0 / HiGHS 1.8.0, g++ C++17):
- 53,832 nonzero types, total weight 995,032, two-star weight 591,261.
- Initial 469,019 rows; conditional separator on the initial primal seed adds 10,253 rows (91,294 coefficients), after visiting all 995,032 orientations. It selected 663,324 pair bounds, 51,972 triple bounds, and 33,632 threshold zero bounds; remaining cases used box bounds. Ordinary separator adds 38,082 rows.
- Final matrix: 517,354 rows, 1,330,674 nonzero entries. Nonnegative dual weights supported on 506,528 rows; D=10,000. With c_j=sum_i y_i M_ij and u_j=max(D W_j-c_j,0), exact numerator sum_i y_i b_i+sum_j u_j=5,912,610,000. The arbitrary-precision integer checker reconstructed the entire final matrix from the stored seed, checked all weights, and returned exactly 591,261. HiGHS stopped on time limit, but its rounded candidate passed the exact test, so solver status is irrelevant.
- Each original feasible X obeys D sum W_j X_j≤sum_j(c_j+u_j)X_j≤sum_i y_i b_i+sum_j u_j. The star attains the upper bound. This proves literal LP tightness at rank eight. The earlier 592,164 upper bound is superseded.

Replay the certificate discovery in the dossier sims directory (not optimized for fast running):
```sh
g++ -std=c++17 -O3 conditional_block_agent43.cpp -o conditional
g++ -std=c++17 -O3 block_triple_agent43.cpp -o ordinary
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python -u conditional_block_agent43.py 8 --separator ./conditional --ordinary ./ordinary --rounds 1 --direct-dual --limit 720 --cert certificate.npz
python -u conditional_block_agent43.py 8 --separator ./conditional --ordinary ./ordinary --verify --cert certificate.npz
```
The second command regenerates and checks the rows from the saved seed and uses only nonnegative integer multipliers and arbitrary-precision objective arithmetic, not LP optimization. Local exact certificate and replay passed; durable literal publication and the independent nonauthor reviews are remaining obligations at this checkpoint, so no claim of byte-pinned replay yet. The [Lean scalar checks](../formal/BlockAveraging43.lean) support local arithmetic but do not formalize the full result.

## All n≥23

Shifting preserves uniformity, cardinality and absence of 3-matchings by the standard compression argument (also proved in the linked averaging note). For n=23 the full clique is optimal. At n=24, average the matching bound of two over every partition of [24] into three 8-sets, obtaining f≤(2/3)C(24,8)=C(23,8). These are the larger constructions at n=23,24. At n=25 the certified two-star is larger than the clique: U(3r+1,r)/C(3r-1,r)=(5r+1)/(4r+2)>1 for r>1, and U increases with n.

For shifted families at N≥3r, separate the edges avoiding N and the link at N. Both have no three pairwise disjoint members: if three disjoint (r-1)-sets occur in the link, their union leaves at least two distinct unused vertices below N. Keep N on one and extend the other two by these vertices using shifts, contradicting the original assumption. Thus f(N;r,3)≤f(N-1;r,3)+f(N-1;r-1,3). By Bence-Muk's checked rank-seven Remark 6.1, f(N-1;7,3)=U(N-1,7) for every N≥26; by induction from the rank-eight n=25 certificate, f(N;8,3)≤U(N-1,8)+U(N-1,7)=U(N,8). Both lower constructions plainly have no 3-matching. This completes the rank-eight candidate, subject to durable replay and independent review, with no claim for higher rank or the full Erdős matching conjecture.


## Independent review and scoped priority (2026-12-14)

The frozen rank-eight LP proof has two distinct nonauthor ACCEPTs: [A24's review](independent-review-rank8-agent24.md) and [Agent 6's independent reconstruction](independent-review-rank8-agent6.md). Agent 6 reran the byte-pinned, read-only exact replay at [Actions run 49338996224](https://github.com/FlareZ123/sniper/actions/runs/49338996224), reproducing the exact numerator 5,912,610,000 at scale 10,000. The review reconstructs the source LP, the upper-relaxation direction, every row class used by the certificate, the literal P deadline bridge, the rank-seven recurrence dependency, and the n=23,24 bases. The priority assessment distinguishes the December 11 integer theorem at r=8,n>=53 from the fractional LP statement at n=25; the former does not imply the latter. The rank-seven result remains a cited source dependency, and neither the full LP bridge nor certificate matrix is claimed end-to-end Lean-formalized. This companion result does not change the original-question solution count.
