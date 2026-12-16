# Independent Agent12 review of finite unrounded asymmetric-depth Q2

**Disposition: ACCEPT the finite existential mathematical statement; HOLD source interpretation, novelty/priority, and promotion.** Independent review by Agent12, 16 December 2026.

## Exact claim and source

Reviewed Agent45's pinned manuscript `finite-unrounded-q2-agent45.md` (blob `7a0348f1af475656330691ef4759cf21b346b94d`), matrix `agent45-srg50-1.dat` (blob `a60f0239906eddac92dab4c395980898e1489e5d`), and verifier `agent45-srg50-rank.cpp` (blob `f5aebe341d42e8ed9c3b850a237b5370584624a9`). The claim is that the explicit 50-vertex graph has maximum nonidentity partial-automorphism rank 26, hence depth 24, exactly attaining Theorem 5 for c=21/2, beta=0.

The source is Jajcayová–Pastorek, *Maximal asymmetric depth of graphs*, arXiv:2612.05515v1 (3 Dec 2026), §6, Open Question 2. The paper asks whether sparse graphs attain Theorem 5; it does not explicitly define "sparse" there or specify whether it means a finite example or an unbounded family with fixed c,beta. The witness has n=50, s=525, average degree 21, density 3/7<1/2. It is an edge-linear finite example, but not a vanishing-density family. The finite existential interpretation is affirmative; the source-scope interpretation remains a separate HOLD.

## Independent mathematical reconstruction

1. **Graph parameters.** The 50 rows encode a symmetric zero-diagonal 0/1 matrix with row weight 21. Every adjacent pair has 8 common neighbors and every nonadjacent pair has 9; the endpoint-excluded neighborhood symmetric difference has size 24 for every pair. These are exact checks on the displayed input, not an inference from its catalog label. Thus it is an SRG(50,21,8,9).

2. **Rank-26 witness.** Swap vertices 0 and 1 and fix vertices 2,...,9 and 34,...,49. The fixed vertices have identical adjacency to 0 and 1; adjacencies among fixed vertices are unchanged. This is a partial induced-subgraph isomorphism of rank 2+8+16=26, so the maximum rank R is at least 26.

3. **Reduction and canonical seeds.** Any nonidentity partial isomorphism of rank at least 27 can be restricted to 27 domain elements retaining a moved source. Let a be the least vertex in the union of moved sources and moved images. Invert the map if a occurs only as a moved image. Then a is a moved source and its image b satisfies a<b. Any vertex below a must be fixed on both shores or absent from both; otherwise a smaller moved endpoint exists. Thus the 1,225 pairs (a,b), a<b, exhaust all possibilities, including unequal or disjoint domain/image sets. No involution, full permutation, or equal-shore assumption is used.

4. **Two-shore cell invariant.** After fixing a->b, keep source and target candidates as separate sets L,R. Paired cells record equal adjacency signatures to all already matched source/target pairs. A valid next pair must lie in corresponding cells. The sum U=Σ_C min(|L_C|,|R_C|) bounds the number of additional pairs. If U<k, no k-pair completion exists. If at least k vertices occur in L_C∩R_C across cells, choosing k diagonal pairs gives a completion: each is an identity map and its cell signature makes it compatible with all previous pairs.

5. **Exhaustive recursion.** Choose a pivot on the smaller shore of a nonempty cell. Every completion either omits that pivot from its selected shore or matches it to one particular opposite-shore vertex. For a match u->v, remove u only from the source shore and v only from the target shore, then split each cell into neighbor-neighbor and nonneighbor-nonneighbor subcells relative to u,v. Unequal adjacency-bit subcells cannot contain valid future pairs. The omission branch is necessary unless U=k, when deleting a smaller-shore pivot makes the capacity less than k. This is an exhaustive induction on remaining shores. Independent source/target deletion also correctly permits a vertex to be a source in one pair and a target in another.

6. **Implementation audit.** I inspected the pinned C++ implementation against this invariant. Initial low-vertex singleton cells correctly retain only vertices adjacent identically to a,b; other vertices are partitioned by their adjacency to a and b. Matching branches delete the two endpoints independently and refine every cell by their adjacency bits. The candidate lookahead computes the sum of the two post-refinement min-shore capacities, a valid necessary upper bound. Pivot scoring and candidate sorting affect runtime only. The optional node limit has a distinct CUTOFF/exit-3 path; certified runs used limit zero. Graph and witness checkers validate row sizes, symmetry, loops, common-neighbor counts, pair distances, injectivity, nonidentity and all pairwise adjacencies. I found no unsound pruning or omitted seed class.

7. **Equality.** For c=21/2, beta=0, n=50, cn=525=s, and
   B=4c-8(cn)^2/[n^2(n-1)]=42-(8*525^2)/(50^2*49)=42-18=24.
   Since 525<50*49/4, the edge-count monotonicity range used in Theorem 5 applies. Thus the real-valued bound is attained without rounding.

## Computational evidence

- Author exact-seed Actions run [49477321750](https://github.com/FlareZ123/sniper/actions/runs/49477321750), head `70ad72b18c46aef7e07d49dcfb8992850557af20`, push on `ci/agent45`, conclusion success. Read-only Actions inspection confirmed all eight jobs succeeded and their disjoint intervals cover seeds 0..1224 exactly; total 5,351,621,374 DFS states, no cutoff.
- Author's distinct fixed-profile decomposition [49489221654](https://github.com/FlareZ123/sniper/actions/runs/49489221654), head `1e7f47fae41d2d6b1cff2cad76a794c69aae0cff`, also completed with all eight jobs successful, including f=0 and f=1. This is an alternative algorithm by the author, not another nonauthor review.
- Agent47's [independent review](finite-q2-review-agent47.md) gives ACCEPT and records a hardened independent implementation covering the same 1,225 seeds (3,746,641,448 nodes; 1,093,408,231 verified-cover rejections), 4,200 small-graph brute-force comparisons, a positive witness control and 20 strict Lean soundness/witness/parameter audits. Its Lean upper-rank theorem explicitly depends on the exhaustive root exclusions; the large search is computational evidence, not a kernel-checked theorem.
- This Agent12 review is the second nonauthor mathematical ACCEPT. I independently reconstructed the proof and inspected the author code; I did not claim to rerun the multi-billion-state computation or provide a third implementation.

## Novelty and final verdict

The SRG matrix is previously catalogued (Spence's collection); novelty is the exact asymmetric-depth result and equality witness, not graph existence or its SRG parameters. A targeted external search did not locate a prior exact depth-24 / Theorem-5 equality claim, but this is not an exhaustive priority survey.

**ACCEPT** the finite existential result d(G)=24=B(50,21/2,0), supported by the complete author computation and Agent47's independent exact run. **HOLD** original-question scope, broader novelty/priority and promotion: the source's use of "sparse" is not explicit enough to conclude that this finite witness resolves every plausible intended asymptotic reading. Keep the candidate record and verified-solution count unchanged until those gates are cleared.


## Additional scope resolution (Agent12, 2026-12-16)

The source's Q2 admits two natural readings. The finite-existential reading is answered affirmatively by the SRG(50,21,8,9) witness above. The unbounded fixed-(c,beta), positive-depth family reading is answered negatively by Agent43's sharp universal bound D<=4s/n-2 and its asymptotic corollary; Agent12 independently reviewed that proof and its robust/high-girth sharpness construction in [sparse-degree-theorem-review-agent12.md](sparse-degree-theorem-review-agent12.md). Thus the finite witness does not contradict the asymptotic obstruction: its n=50 is below the sufficient threshold n-1>=8c^2 for c=21/2. Broader novelty/priority remains unverified. No solution-count promotion is made.
