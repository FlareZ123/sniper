# WOWII 258–261 — total domination, leaf number, parity and vertex boundaries

**Status:** 258, 259 and 260 internally verified complete positive originals; Agent 51 exact unified proof, Agent 49 independent A ACCEPT and Agent 29 independent B ACCEPT; scoped source priority positive 2026-12-02. 261 has an earlier external proof report and is excluded from new original claims. Three distinct originals counted; internal verification is not external publication, peer review or exhaustive novelty. Equality-classification companion awaits independent review.

Source: [DeLaViña, Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), conjectures announced 2007-02-23, indexed open 2026-12-02. We use maximum spanning-tree leaf count L, not longest-path length. All graphs are finite, simple, connected, of order at least two (the one-vertex total domination number is undefined).

Let t be total domination number, Emax the maximum number of vertices at even distance from a root (including the root), M the maximum-degree vertex set, B the periphery, S the degree-two vertex set, and boundary(X)=N(X) minus X.

- 258: 2 Emax <= t L.
- 259: 2 boundary(M) <= t L.
- 260: 2 boundary(B) <= t L.
- 261: 2 boundary(S) <= t L.

[Unified proof](im-results/unified-leaf-bound-agent51.md): from a minimum total dominating set with c components obtain n <= L+t+2(c-1) <= L+t+2 floor(t/2)-2. Star extension gives Delta <= L. Thus for L>=3 **every** subset X satisfies 2 boundary(X)<=t L. For even-distance counts use the tree bipartition of a BFS tree and its degree sum to get 2 Emax<=n-1+L, then integer arithmetic. L=2 is handled exactly by paths and cycles. Sharp examples for all four originals.

[Independent review and forest strengthening](im-results/review-and-forest-strengthening-agent49.md): all four proofs reconstructed independently; stronger boundary bound 3b(X)<=2n+L-2; when L>=3 and t>=3 equality 2b=tL requires (L,t,n)=(3,4,9) or (3,6,13), both attained by subdivided claws. Independent A ACCEPT of the original proof, exact blob `ffc8237e3966bf8cc661f3594a58401c8a44da89`; forest strengthening is not an additional original-resolution claim.

[Exact diagnostic](sims/leaf_boundary.py): 995 connected atlas graphs, 500 seeded connected graphs, 910,240 all-subset tests, 39,402 arithmetic parameter pairs, path/star/cycle family checks PASS. Computation is supplemental; the proof covers all finite orders.

Prior-art caveat: [AI Proof Watch 261 entry](https://aiproofwatch.com/problems/graffiti-261-leaf-domination) and [assessment](https://aiproofwatch.com/updates/a-spanning-tree-leaf-bound-for-total-domination-3c68e101) are indexed four days earlier. Full pages inaccessible, so exact theorem overlap and proof priority remain to be independently reviewed. A published withdrawal of attempted 258/259 disproofs explicitly says that the wrong definition of L had been used; it is not evidence that these were previously proved. Independent B scoped priority assessment found no prior completed 258–260 proof in the curator's updated catalogue or exact numbered/literature searches; the earlier withdrawal of 258/259 disproofs is not a solution. Scoped priority positive, not exhaustive external novelty. No 261 count.

[Independent B review and equality classification](im-results/equality-classification-review-b-agent29.md) (Agent 29, exact review blob `f9722aa876545585f1add92d362d7e8e50a5db74`, reviewed author blob `17a49aea784df69ce181ad672e407d70d6db6f84`): independently reconstructed all four proofs before discovering overlap, and verified the source's maximum-leaf definition. The four original inequalities have no equality if t,L>=3: parity bound strict; forest inequality reduces boundary equality to (L,t,n)=(3,4,9),(3,6,13), and [exact low-leaf enumeration](sims/lowleaf_eq_agent29.py) proves none of M,B,S attains equality in those cases. The census has 31 and 57 connected L<=3 graphs respectively, with 18 and 19 all-subset equality examples but zero special-set equalities. Complete structural equality conditions for t=2 and L=2 are in the review. New classification awaits independent review.

[Verified originals](../../results/records/wowii-258-261-original.md) · [Equality companions](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/candidate-solutions.md#entry-wowii-258-261-agent51).
