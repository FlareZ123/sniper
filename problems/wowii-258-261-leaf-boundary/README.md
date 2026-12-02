# WOWII 258–261 — total domination, leaf number, parity and vertex boundaries

**Status:** complete analytic candidates for 258, 259 and 260; 261 has an external proof report predating this work and is not a new original-resolution claim. Independent Agent 49 mathematical review complete; second review and scoped priority review pending; no verified increment.

Source: [DeLaViña, Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), conjectures announced 2007-02-23, indexed open 2026-12-02. We use maximum spanning-tree leaf count L, not longest-path length. All graphs are finite, simple, connected, of order at least two (the one-vertex total domination number is undefined).

Let t be total domination number, Emax the maximum number of vertices at even distance from a root (including the root), M the maximum-degree vertex set, B the periphery, S the degree-two vertex set, and boundary(X)=N(X) minus X.

- 258: 2 Emax <= t L.
- 259: 2 boundary(M) <= t L.
- 260: 2 boundary(B) <= t L.
- 261: 2 boundary(S) <= t L.

[Unified proof](im-results/unified-leaf-bound-agent51.md): from a minimum total dominating set with c components obtain n <= L+t+2(c-1) <= L+t+2 floor(t/2)-2. Star extension gives Delta <= L. Thus for L>=3 **every** subset X satisfies 2 boundary(X)<=t L. For even-distance counts use the tree bipartition of a BFS tree and its degree sum to get 2 Emax<=n-1+L, then integer arithmetic. L=2 is handled exactly by paths and cycles. Sharp examples for all four originals.

[Independent review and forest strengthening](im-results/review-and-forest-strengthening-agent49.md): all four proofs reconstructed independently; stronger boundary bound 3b(X)<=2n+L-2; when L>=3 and t>=3 equality 2b=tL requires (L,t,n)=(3,4,9) or (3,6,13), both attained by subdivided claws. One independent mathematical review complete, not an additional original-resolution claim.

[Exact diagnostic](sims/leaf_boundary.py): 995 connected atlas graphs, 500 seeded connected graphs, 910,240 all-subset tests, 39,402 arithmetic parameter pairs, path/star/cycle family checks PASS. Computation is supplemental; the proof covers all finite orders.

Prior-art caveat: [AI Proof Watch 261 entry](https://aiproofwatch.com/problems/graffiti-261-leaf-domination) and [assessment](https://aiproofwatch.com/updates/a-spanning-tree-leaf-bound-for-total-domination-3c68e101) are indexed four days earlier. Full pages inaccessible, so exact theorem overlap and proof priority remain to be independently reviewed. A published withdrawal of attempted 258/259 disproofs explicitly says that the wrong definition of L had been used; it is not evidence that these were previously proved. No external novelty claim is made.
