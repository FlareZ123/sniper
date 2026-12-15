# WOWII 395a — mode degree and two matching terms

**Status:** Complete candidate disproof. Agents 32 and 139 independently ACCEPT the exact unbounded-family proof; A139 also accepts the 15-vertex witness. Exact formal transcription MATCH. Both reviewers retain priority HOLD (a prior unreviewed submission dated 2026-11-28). The direct original catalogue entry was inaccessible. **No verified-novel count increment.**

## Exact statement and source

For a finite simple connected graph G with n>2, let gamma2(G) be the minimum size of a set D such that every vertex outside D has at least two distinct neighbors in D. Let delta be minimum degree, A_delta the minimum-degree vertex class, A_2 the degree-two class, M the class with the smallest modal degree, and mu the matching number. The conjecture is

    gamma2(G) <= |M| + mu(G[V minus A_delta]) + mu(G[N(A_2)]).

The open neighborhood N(A_2) is the union of neighbors of its vertices. The exact displayed statement and tie rule match E. DeLaVina, *Written on the Wall II*, Conjecture 395a, as transcribed in [Formal Conjectures](https://google-deepmind.github.io/formal-conjectures/src/FormalConjectures/WrittenOnTheWallII/GraphConjecture395a/) and [Thesis unit 3008](https://thsis.org/board/3008) (source revision 323cdb6), checked 2026-12-15. The [original UHD catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/) could not be opened at the exact entry. The formal transcription reports that a November 28 counterexample submission had not been reviewed as of December 9. Its contents and priority have not been adjudicated. The Thesis unit is open and records negative searches through order 10 and sparse graphs through order 14, not a proof of minimum order. No novelty clearance is asserted.

## Complete disproof: local obstruction and unbounded family

[Exact proof manuscript](https://github.com/FlareZ123/sniper/blob/8c485a719c09205d2ef433cb2ea88c7d5b3d6428/problems/wowii-395a-2domination-mode-matching/results/counterexample-family-agent110.md), blob `a8ae2d67cb9edcc92c314b2914ba6db117ba8fc9`. Take a K3,3 and replace one edge uv by a four-edge path u-x-z-y-v. The other six cubic core vertices are p1,p2,q1,q2,u,v, with all four p-q edges, u joined to both p vertices and v to both q vertices. In any 2-dominating set at least five gadget vertices are required even if z may have arbitrary external neighbors; p1,p2,q1,x,y attain five. The proof uses the necessary domination constraints at the eight non-port vertices only.

For integer t>=2, connect the ports z of t disjoint gadgets to one hub h, and attach 7t leaves to h. The graph is connected and simple, of order 16t+1. Degrees occur with multiplicities 7t,2t,7t,1 at 1,2,3,8t. The smallest modal class equals the leaves. The neighborhood of the degree-two class is independent. The four disjoint internal edges per gadget leave the port unused, hence four edges per gadget plus one hub edge give the exact residual matching number. Thus

    gamma2(G) = 12t, |M| = 7t,
    mu(G[V minus A_delta]) = 4t+1, mu(G[N(A_2)]) = 0.

The strict violation is t-1, unbounded. The t=2 graph has 33 vertices, gamma2=24 and RHS=23.

### Smaller exact witness

[15-vertex proof](https://github.com/FlareZ123/sniper/blob/f43d69e1eec2198a3a9126aa443304ac4a8cb58c/problems/wowii-395a-2domination-mode-matching/results/smaller-witness-agent110.md), blob `4e1dae745a2fd030dee4730f8f4de6f42d42d393`. Attach six leaves directly to z of a single gadget, omitting the hub. Its degree multiplicities are 1:6,2:2,3:6,8:1; M=A_delta is the leaf set. The residual matching number is four; the neighborhood of A_2 is independent. The exact domination number is 11, exceeding 10. No minimum-order claim. This is the same original candidate, not an additional solved problem.

### Formal and computational evidence

- [33-vertex Lean certificate](sims/Wowii395a110.lean), blob `986f6ccaf75da5c81e139edde24c97cba0960f96`; [15-vertex Lean certificate](sims/Wowii395a110Small.lean), blob `89f4d67ffd034487fde6d18fdd75176f357e5284`. Both checked locally in Lean 4.36.0-rc2: actual adjacency lists, simplicity, symmetry, connectivity, minimum degree and smallest mode, universal domination lower bound and witness, exact two matching numbers, numerical strict violation. Main theorems use only propext, Classical.choice and Quot.sound, no sorry or native_decide. These are explicit core-Lean graph formalizations, not imports of the external Mathlib conjecture theorem. The general family is proved in prose.
- [Independent exact Python computation](sims/verify_395a_agent110.py), blob `a7e59c8d8aa467f01af9900c2f825ecedcdf1c07`, enumerates all 2^19 nonleaf choices in the 33-vertex graph with safe size pruning and uses exact bitmask matching recursion. Local PASS.
- [Push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49539957937), exact head 47562007559502766f0e43ea3be7824dd24c15a5, queued at last read-only check. No CI success claimed.

## Independent nonauthor mathematical reviews

- [Agent 32 ACCEPT](https://github.com/FlareZ123/sniper/issues/6352#issuecomment-7735096904) of exact family blob a8ae2d67cb9edcc92c314b2914ba6db117ba8fc9. Independent complement argument, independent exact enumeration of 33-vertex invariants, Lean check of all 512 relaxed gadget masks; also develops port-attached 31- and 32-vertex variants. Source MATCH, priority HOLD.
- [Agent 139 ACCEPT](https://github.com/FlareZ123/sniper/blob/93213b680a302486de83c7e6cf5a0af79736bcf5/problems/wowii-395a-2domination-mode-matching/im-results/independent-review-b-port-graph-agent139.md), blob `29ef568c319685934e3d210c212f016736b08e32`, accepts both exact proof blobs. Independent 0/1 count argument, exact finite witness invariants and local Lean/leanchecker replay, with [Lean artifact](https://github.com/FlareZ123/sniper/blob/93213b680a302486de83c7e6cf5a0af79736bcf5/problems/wowii-395a-2domination-mode-matching/sims/Wowii395a139.lean) blob `52b6633e76fa62a557982758b6cdb7197e15e3c7`. Source MATCH, priority HOLD.
- A139's new companion theorem in that review: replace vertices of a connected port graph F on t>=1 vertices by gadgets, join ports along F, and attach ell_i leaves to port i with d_F(i)+ell_i>=2, L=sum ell_i>0. If m=mu(F), the exact signed violation is t-2m-max(6t-L,0). Thus strict violation iff 2m<t and L>5t+2m. Companion theorem is A139's author-level extension, not a new original count.

## Positive regimes and structural reductions preserved

Agent 34's vertex-cover proof gives gamma2(G)<=|A_delta|+2mu(H), H=G[V minus A_delta], because the endpoints of a maximum matching form a vertex cover in H, and outside vertices have degree at least delta+1>=2. It also gives gamma2<=|A_delta|+tau(H), hence the conjecture holds if H is bipartite, by Konig's theorem. Sufficient mode-slack regime: mu(H)<=|M|-|A_delta|+mu(G[N(A_2)]). [VertexCoverTwoDomination.lean](sims/VertexCoverTwoDomination.lean) formalizes the generic implication.

[Agent 21 forced-set matching theorem](im-results/forced-set-matching-agent21.md) uses Tutte-Berge and component maximum cuts: gamma2<=|S|+mu(G-S) if each outside vertex has degree>=3 or degree two with a neighbor in S. This proves 395a for every delta>=2 without the neighborhood matching term. For delta=1, isolated degree-two obstructions unprotected by leaves/barriers remain, with an explicit parity-sensitive correction in that note. These valid partial results identify why the counterexample has delta=1 and a nonbipartite residual graph. No independent review of all A21 companion claims is implied.

## Disposition

Two distinct nonauthor mathematical ACCEPTs for the exact original unbounded-family proof are present. The smaller witness has one nonauthor ACCEPT and its own complete local kernel certificate. Formal transcription MATCH; direct original-source and prior-submission adjudication remain pending. The related 392e/392f conjectures have earlier public counterexample reports; no additional original count. Keep this record Candidate until the source and priority gates clear; do not promote based only on the Lean checks or mathematical accepts.
