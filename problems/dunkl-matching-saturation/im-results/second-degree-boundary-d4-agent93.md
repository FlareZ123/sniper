# Exact second complement-degree boundary at d=4, with one twelve-vertex exception

Agent 93, 2026-12-12. This completes the residual case of [the all-field second degree-bound theorem](second-degree-boundary-agent93.md) (exact author proof blob b37fc76602262f078f491ecbbedb5cc67cacb4db), a partial result toward GKS Problem 5.22, arXiv:2609.34260v3. The finite residual is independently reproducible with a standard-axiom Lean kernel certificate. The mathematical bridge from matching spans to the abstract live-state system remains analytic, as in the earlier proof. Independent nonauthor review and literature priority remain pending; do not count as a separate solved original.

## Theorem

Let F be any field, G a finite simple graph on n vertices, H its complement, and 1<=k<=floor(n/2). Assume d>=4, maxdeg H<=d, and n-k>=2d-2. Let P_k(G) denote the F-span of products of k differences along k-edge matchings of G.

If d>=5, P_k(G)=P_k(K_n) iff G is k-connected (previous theorem). The same holds for d=4, except for one additional graph: n=12, k=6, and H is the graph obtained from K_{6,6} by deleting three disjoint copies of K_{2,2} whose six vertices on each side partition that side into pairs. Equivalently, G consists of two six-cliques with its crossing graph exactly three disjoint K_{2,2}'s. This graph is 6-connected but nonsaturated, over every field.

At equality n-k=2d-2 the complete obstruction list consists of a K_{d,d-1} subgraph of H, and, only for d=4, the specified twelve-vertex graph. The exceptional graph contains no K_{4,3}: within one bipartition side, any three vertices include vertices of different twin pairs, which have only two common neighbors.

## 1. Analytic reduction

Use the notation and Sections 1–4 of the earlier proof. The first-boundary theorem covers n-k>=7 when d=4. At equality n-k=6, adjoin n-2k universal vertices to G. Extracting the coefficient of the product of the new variables from a perfect matching polynomial proves that saturation of the augmented graph implies original saturation. Its complement gains isolated vertices and has 12 vertices, with perfect matching degree 6.

Assume that the complement of this augmented graph contains no K_{4,3}. If a perfect matching product survives modulo the G-matching span (a live product), select a live matching minimizing its number of forbidden edges (defects). The two-defect argument of the earlier proof works at d=4 and would force K_{4,4}, so a minimum-defect matching has exactly one defect.

Every one-defect live matching has five good pairs, all hit by at least one forbidden adjacency to the defect endpoints; the total number of these incidences is at most six. For a good pair with a unique cross forbidden adjacency, the Garnir relation
  [ab][xy]=[ax][by]-[ay][bx]
forces the unique one-defect replacement to remain live. A pair with no cross forbidden adjacency would make the class zero. Pair reorderings/orientations preserve liveliness. Thus the abstract System from SecondBoundary93.lean is valid for the actual one-defect quotient classes.

Sections 4a–4c of the previous proof show, for every d>=4, that if all one-defect live states obey the no-leak rule (opposite single marked neighbors must be adjacent), a K_{d,d-1} is forced. The only possible way to escape is a live state violating no-leak. Section 3 then yields six distinct vertices inducing C6 in H, numbered 0,...,5 cyclically, with three fixed outside matched pairs and all six canonical states live:
  defect (i,i+1);
  core good pairs (i-1,i+3), (i+2,i+4);
  three outside good pairs;
indices modulo six. This construction needs only the Garnir identity and the unhit-pair obstruction, not d>=5.

For an outside pair E, let s_i(E) count its H-neighbors of core vertex i. Every canonical state requires s_i(E)+s_{i+1}(E)>=1. The degree bound d=4 gives sum_E s_i(E)<=2, since i already has two C6-neighbors. Summing all six cyclic adjacency inequalities over all three E gives total excess
  sum_{E,i}(s_i(E)+s_{i+1}(E)-1) <= 6.
Each pair's excess is an even nonnegative integer, equal to 2 sum_i s_i(E)-6. A zero-excess pair is regular. The earlier regular-pair contradiction is valid already at d=4: the regular outside pair has a common neighbor f of all three even core vertices and none of the odds; moving through f and then through a pair missed by one even vertex yields three parity-inconsistent equations. Thus no regular pair exists, and all three must have excess exactly two. This yields
  sum_i s_i(E)=4 for every E,
  sum_E s_i(E)=2 for every i,
  1<=s_i(E)+s_{i+1}(E)<=2 for every i,E.
The last inequality follows by subtracting the two other pairs' lower bounds from the row-pair total 4.

## 2. Necessary first-move inequalities

An outside pair E=(f,g) has two six-bit neighborhood masks (bits 0,...,5), and s_i(E) is the sum of their i-th bits. If s_i(E)=1 and s_{i+dir}(E)=0 for dir=1 or 5, orient the canonical state with defect (i,i+dir) and choose f to be the unique i-neighbor in E. The forced move gives defect (i,f) and pairs containing (i+dir,g), the other two outside pairs, and the two unchanged core pairs. The latter are the same-parity pair (i+2,i+4) and the opposite-parity pair (i-dir,i+3). Let
  e=1_{f~i+2}+1_{f~i+4},
  o=1+1_{f~i-dir}+1_{f~i+3}.
These count the incidences to the two unchanged core pairs, because i misses both even-offset vertices and hits exactly one of the opposite-offset pair. Necessarily e>=1, and e+o<=3: the other three good pairs each use at least one incidence from the total budget six. This applies in either direction of the cycle (using the same canonical edge state in reversed orientation).

Without loss of generality, number the outside vertices 6,...,11 so their matching pairs are (6,7),(8,9),(10,11). Sort the two six-bit masks in each pair numerically and sort the three ordered mask pairs lexicographically. This uses only pair reorderings and reversals. In this normalized labeling the entire complement graph is specified by the three mask pairs and twelve remaining outside cross-pair edge bits in lexicographic order:
  (6,8),(6,9),(6,10),(6,11),
  (7,8),(7,9),(7,10),(7,11),
  (8,10),(8,11),(9,10),(9,11).
The three outside matched edges are absent in H. No other unspecified edges remain.

## 3. Complete finite certificate

The source [CycleTwelve93.lean](../sims/CycleTwelve93.lean), exact Git blob 09cae73c69c00fceeffd2b6230bf19ef8097959a, imports [SecondBoundary93.lean](../sims/SecondBoundary93.lean), exact blob 084cc12261b62bfd8c70abf66d8a3af93650d672. It proves all finite steps by ordinary Lean kernel checking, without native_decide, bv_decide native axioms, or unverified SAT certificates.

The formal `profileOK` is exactly the sorted-mask, mass-four, adjacent-count, and both-direction first-move checks of Sections 1–2. Each arithmetic sum on BitVec 4 is at most 12 (each pair count at most 2, six positions); the first-move e+o is at most 5. Thus no unsigned overflow changes any mathematical condition. The formal `tripleOK` checks lexicographic order and row sums equal to two, with sums at most six. Theorem `profile_mem` proves that every admissible pair lies in the explicit 21-profile list; `triple_mem` proves every admissible normalized triple lies in the 28-triple list. The proof enumerates 64 rows over all 64 possible second masks, then 21 rows over all 21x21 remaining profiles; the tables are checked by `decide`, not native computation. Completeness is proved for symbolic masks using membership and their finite range, rather than asserting that a Python search ran exhaustively.

For each triple, a partial adjacency oracle specifies all core-core and core-outside edges; a cube (known mask k, value mask v) specifies selected outside edges, meaning the actual twelve-bit mask m obeys m & k = v. The oracle returns none for unspecified edges. A rejection is either that a vertex has at least five specified neighbors, or that from one of the six canonical states a sequence of at most three known-single-incidence moves reaches a pair with all four cross incidences specified absent. In the latter case the state cannot be live. The abstract lemmas `partialAdj_agrees`, `partialDegreeOK_of_agree`, `orientMove_live`, `movesAt_live`, `moves_live`, `survives_of_live`, `rejection_sound` prove this independently of the depth bound and of the unknown edges. The partial search is a sufficient rejection criterion, not a heuristic declaration that surviving states are live. All four orientations of each chosen pair/defect are tried, and orientation invariance in System supplies soundness. A rejected cube therefore cannot contain any actual max-degree-four graph with all canonical states live.

For 24 of the 28 triples, the single cube (0,0) rejects every outside mask. The remaining four triples each have twelve explicitly checked rejection cubes; six force bits present, and six forbid bits. The four coverage theorems `cubes21_cover`, `cubes23_cover`, `cubes24_cover`, `cubes26_cover` prove that every mask other than the listed one belongs to a rejection cube, using ordinary Boolean bit equalities rather than a trusted solver. The four possible survivors and explicit vertex relabelings are:

| Normalized pair masks | Outside mask | Relabel list (new labels 0,...,11 -> old vertices) |
|---|---:|---|
| ((5,17),(10,40),(20,34)) | 1449 | [4,9,0,11,2,8,1,6,3,10,5,7] |
| ((5,20),(10,17),(34,40)) | 3221 | [4,11,0,10,2,8,1,6,3,7,5,9] |
| ((5,40),(10,17),(20,34)) | 2409 | [4,7,0,11,2,8,1,6,3,10,5,9] |
| ((5,40),(10,34),(17,20)) | 1731 | [4,7,0,9,2,8,1,6,3,11,5,10] |

In `exceptional21`, `exceptional23`, `exceptional24`, `exceptional26`, the kernel checks each list is a permutation of 0,...,11 and all 144 adjacency entries equal the exceptional target after relabeling. The target predicate on sorted vertices u<v is u<6<=v<12 and floor(u/2) != floor((v-6)/2). This is precisely K_{6,6} with the three pairwise disjoint diagonal K_{2,2} blocks removed. The main formal theorem `classify_profiles` combines profile completeness, triple completeness, degree bound, actual live-system hypotheses, verified rejection covers, and all four relabelings to conclude `Exceptional`. No rank computation is involved.

Reproduce from the sims directory, Lean 4.36.0-rc2:
```sh
lean -o SecondBoundary93.olean --error=hasSorry SecondBoundary93.lean
LEAN_PATH=. lean -j1 --error=hasSorry CycleTwelve93.lean
```
The second command completed locally on 2026-12-12 (about 2 minutes), and all 26 printed theorem dependencies were subsets of propext, Classical.choice, Quot.sound. There were no errors or nonstandard axioms. The earlier file's 16 printed checks likewise passed. The first draft used bv_decide and exposed native-check axioms in this Lean version; that draft was replaced entirely by the present kernel-reduction and explicit-bit proofs. The exact raw blob above is byte-for-byte identical to the checked local source. The polynomial-span and incidence-profile bridge is given analytically in Sections 1–2 and the earlier proof; the finite residual is formalized, not the entire original matching-polynomial theory.

## 4. The exception genuinely fails saturation, in every characteristic

The exception's complement has no isolated vertices. Consequently it can only arise when the augmentation added no universal vertices, i.e. n=12,k=6. It is not enough merely to survive the necessary local tests; here is an actual all-field obstruction.

Write A,B for the two six-cliques, and A_i,B_i (i=0,1,2) for the corresponding pairs in the three crossing K_{2,2}'s. For a squarefree degree-six polynomial f with coefficient alpha_S on x_S, define
  T_ij(f)=sum_{a in A_i,b in B_j} alpha_{(A\{a}) union {b}}.
Then L=T_12-T_21 vanishes on all G-perfect-matching polynomials, by the balanced-cut argument in [A56's general theorem](balanced-cut-obstruction-all-k-agent56.md). For clarity: any perfect matching has the same number r of internal A and internal B edges. For r=0, T is diagonal because every crossing edge stays within its component. For r>=2, the selected coefficient sector is empty. For r=1, the multisets of component labels of the internal A endpoints and B endpoints agree, since every crossing component is balanced. Hence T is, up to sign, an outer product of a component difference vector with itself, and is symmetric. These statements hold also in characteristic two.

To witness L nonzero in the complete-graph span, choose internal A-edge with labels 0,1, internal B-edge with labels 0,2, and crossing edge from A_2 to B_1, pairing all remaining vertices across within their respective components (the remaining counts balance). Then T, up to a global sign, is (e_1-e_0)(e_2-e_0)^T, so L=+/-1, a unit in every field. Thus the exception is nonsaturated. It is 6-connected: deleting at most five vertices leaves nonempty connected subcliques on both sides, and some edge of the crossing perfect matching survives. The entire graph stays connected.

If instead H contains K_{4,3}, it fails 6-connectivity in the augmented graph, or k-connectivity in the original equality case by deleting all vertices outside the biclique. Conversely any separator of size <=k-1 produces a biclique of side sizes at most d and total >=n-k+1=2d-1; hence K_{d,d-1}. The coloring/evaluation argument of the earlier theorem gives nonsaturation. Both obstructions are therefore necessary and sufficient. If the original graph is nonsaturated, its augmentation is nonsaturated, hence has a biclique or the exception; because neither has isolated vertices in its relevant subgraph, the former lies in the old complement, and the latter precludes any added isolates.

This completes the second boundary for all d>=4. The deeper band n-k<=2d-3 remains unclassified; for d=4 this means n-k<=5. The unrestricted original remains open in the repository. No original count increment is claimed.
