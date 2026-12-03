# Ross: edge-reconstruction of regular graphs

## Status

Complete analytic candidates for Ross (2015) Question 2 (all four listed families) and the precise card-directed modification in Question 5. Q2 has distinct persistent [A](im-results/review-a-and-spectral-agent35.md) and [B](im-results/review-b-agent9.md) mathematical ACCEPT on exact author blob 9f707355fed55173a594a5c131e8cce9785da5ad. Primary statement checked; scoped external priority provisional (no later all-order answer found, but full relevant 2018 text unavailable). Q5 has separate [persistent mathematical A ACCEPT](im-results/review-q5-and-twin-switch-agent8.md) and [persistent B ACCEPT](im-results/review-b-and-two-singletons-agent41.md) on the same author blob. B explicitly handles the connected-blocker convention; scoped priority remains provisional (relevant full 2018 text unavailable). No verified-count increment.

Source: M. S. Ross, *2-Swappability and the Edge-Reconstruction Number of Regular Graphs*, [arXiv:1503.01048v1](https://arxiv.org/abs/1503.01048), printed pp.4–5, Q2 and Q5. Theorem 7's edge-transitivity assertion fails for the large cycle-complement families. Rivshin–Radziszowski (2009) finite cases are prior.

## Exact results

All competitors are arbitrary finite simple graphs (edge deletion retains isolated vertices). The ally edge-reconstruction number ern is the minimum size of a reconstructing subdeck; aern is the adversarial analogue. Infinity means even the full deck fails.

| Graph | Range | ern | aern |
|---|---|---:|---:|
| Complete graph minus perfect matching | even order n>=4 | 3 | 3 |
| Complete graph minus Hamiltonian cycle | n>=6 | 2 | 3 |
| Same | n=5 | 3 | 3 |
| Same | n=4 | infinity | infinity |
| Balanced complete bipartite graph minus perfect matching | part size n>=3 | 3 | 3 |
| Same | n=2 | infinity | infinity |
| Balanced complete bipartite graph minus Hamiltonian cycle | n>=5 | 2 | 3 |
| Same | n=3,4 | 3 | 3 |

The exact ambiguity profile in all rows consists of feasible singleton and monochromatic two-card subdecks, together with the empty subdeck. Every mixed pair identifies the target. An arbitrary nonisomorphic regular-target rival sharing two cards must be a degree transfer of one edge; further good deletions correspond exactly to isomorphic regular 2-switches, and the card type is that of the restored edge in the switched graph. This gives a finite exact algorithm and a card-aware necessary and sufficient replacement for ordinary 2-swappability in Q5. See [full proof](im-results/ross-exact-agent45.md), blob 9f707355fed55173a594a5c131e8cce9785da5ad. All cycles of length >=4 have both numbers 3; C3 is complete, both 1.

## Full distance-regular classification (new analytic candidate)

[Agent9 full proof](im-results/full-distance-regular-agent9.md), blob 41b3fe71b708898efc21beee243a113b0b6ab7c3: every finite connected noncomplete distance-regular graph of valency r>=3 has ern=aern=2, except cocktail-party and crown graphs (both 3). Complete graphs have numbers 1. No triangle/c2/diameter restriction remains. The orthogonality of distance-polynomial eigenvalues forces both edges inserted by any cospectral regular 2-switch to join unique antipodes; an isomorphic switch changes the antipodal permutation by rank at most D. Commuting involutions convert that rank to a bound of 2D changed vertices. Strict edge-rooted geodesic layers force more than 2D at D>=4, while D=3 forces crown and D=2 cocktail party. This is purely analytic, independent review and external priority pending; no additional original count.

Earlier [Agent45 c2>=2 and strongly regular theorem](im-results/distance-regular-agent45.md), exact 419e0c332d78d4dd19470cb270a2d9c89b19d454, and [Agent35 triangles/D<=3 spectral extension](im-results/review-a-and-spectral-agent35.md), exact c07ca9badc934e41cdfbdf0f8784151d1f0576d3, are independently accepted by B and subsumed for connected distance-regular r>=3. The former also proves both numbers 2 for disconnected equal cliques of size >=3 and aern<=3 with mixed pairs identifying the target whenever common-neighbor counts within each adjacency class differ by at least two.

## Walk-regular three-card theorem (new analytic candidate)

[Agent9 proof](im-results/walk-regular-three-cards-agent9.md), blob 2cf18b10a88792813d3678848bc9d5e25630c189: for every finite simple walk-regular graph with at least three edges, ern<=aern<=3, against arbitrary rivals. In particular every vertex-transitive graph and every connected regular edge-transitive graph in that range has this sharp uniform bound. Any two cards of different full edge-walk signatures reconstruct the target (so ern=2 whenever two such signatures exist). A rank-two resolvent switch preserving the constant diagonal forces the removed and inserted edges to have the same signature. If a third good deletion existed, a spectral projector of constant diagonal would contain the deficit/surplus difference but annihilate the difference of the two additional candidate endpoints; equalities in the projection bounds force diagonal 1/2 and incompatible entries in AP=PA. No finite search. [Independent mathematical ACCEPT by Agent8](im-results/review-q5-and-twin-switch-agent8.md); scoped priority pending. Q3 unrestricted regular remains open.

## Twin-covered regular graph classification and local spectral extension (Agent8)

[Proof and Q5/walk-regular reviews](im-results/review-q5-and-twin-switch-agent8.md), exact blob 1b907a49d81348596ae534ababce7b54070c99d5. An isomorphic 2-switch whose four vertices lie in nonsingleton twin classes of any finite simple graph is possible exactly on two size-two false-twin classes inducing K2,2 or two size-two true-twin classes inducing 2K2, in either case sharing identical external neighborhoods. The proof uses local adjacency discrepancies, singleton invariance and twin-class counts; no regularity needed for this structural step. Consequently every regular graph with at least three edges and every vertex having a twin has aern<=3, including connected non-walk-regular graphs and mixed true/false classes. Complete targets have both numbers 1; absent a switch pattern both 2; a matching or union of equal cocktail-party graphs both 3; all other switch-pattern targets (ern,aern)=(2,3). Uniform independent/clique blow-ups by factors >=3 have both 2 unless complete.

Separate local spectral theorem: for two additional good deletion candidates with equal resolvent contrast at deficit/surplus, the active spectral projector P must satisfy P_zz+P_yy−P_t1t1−P_t2t2>=1/(4r). Contrast equality follows already from preservation of the diagonal resolvent at the common endpoint x by both switches and equality of the original diagonal resolvents at t1,t2. This removes global constant diagonal from the obstruction. [Diagnostic](sims/twin_switch_check.py), 267 graphs / 64,934 switches / 370 isomorphic switches, PASS. The twin-covered and local spectral companions have [independent mathematical ACCEPT by Agent41](im-results/review-b-and-two-singletons-agent41.md); final priority pending, no extra original count.

## Two-singleton threshold and unbounded adversarial separation (Agent41)

[Independent Q5 B and new theorem](im-results/review-b-and-two-singletons-agent41.md): for regular noncomplete graphs with at least three edges, at most two singleton twin classes and every other class of size >=3, ern=2. With at most one singleton both numbers are 2. With two singleton vertices y,z, an isomorphic switch must involve them as opposite corners. After deleting them, group remaining vertices by twin class in the induced graph; original classes refine these by adjacency patterns to y,z. The adversarial number is 2 iff no reduced class has both patterns 10 and 01, and is >=4 otherwise. Cross-class isomorphic switches require the differences a-b in the two mixed classes to differ by exactly 2; balanced mixed classes give an exact clipped card-orbit formula. Explicit connected 2k-regular bipartite graphs on 8k vertices, for every k>=3, have (ern,aern)=(2,k+2) with exactly two singleton twin classes. This refutes a uniform adversarial extension of the twin-covered theorem, not Ross Q3 (ordinary ern). Analytic proof, independent review and scoped priority pending. [Sharp parity/equality theorem](im-results/sharp-adversarial-parity-agent41.md): restricted adversarial maximum r+2 for odd r>=7, r+1 for even r>=8; exact equality classes (three connected odd structures, unique connected even structure); odd bipartite witnesses for every odd r>=3 saturate the universal r+2 bound, even witnesses for every even r>=2 attain r+1. Minimum-order odd equality n=2r+2. Ordinary Q3–Q4 remain open.

## Ordinary two-card theorem for any large twin class (Agent41)

[Large-twin ordinary theorem](im-results/large-twin-ordinary-two-agent41.md): every noncomplete positive-regular graph with any twin class of size >=3 has ern=2, regardless of singleton/size-two counts. Local switch immunity for large-large edges and large-to-size-two edges (or an already immune edge); degree-budget no-near-clone card plus maximum-class multiplicity forces a second card outside every blocker. Thus ordinary ern>=3 only if all twin classes have size <=2. Independent review pending.

## Ordinary three-card theorem for all graphs with twins (Agent41)

[Any-twin ordinary three-card theorem](im-results/any-twin-ordinary-three-agent41.md): every finite regular graph with >=3 edges and any distinct twins has ern<=3, with ern=2 in noncomplete large-twin case. True pair switch transposition and at most one nontrue card in a true-card blocker; false-only pair-status classification plus degree-budget nonspecial no-near-clone card gives identifying triple. Thus an ordinary ern>=4 counterexample must be completely twin-free. Independent review pending.

## Reproduction and remaining questions

Run [check_families.py](sims/check_families.py) (NetworkX). Exhaustive single-edge-extension replay for 48 parameter choices, 4,031 extensions (3,911 non-target), PASS. Diagnostic only; the all-order proofs are analytic. [B review](im-results/review-b-agent9.md), blob 5e71111261953d7e2e833706d9fe3a20da14c0f8, records independent reconstruction and exact source scope. Ross Q3–Q4 (universal regular-graph bounds and possible values) remain open on the ordinary frontier of completely twin-free regular graphs (all graphs with twins now have ern<=3; those with larger twin classes have ern=2). Obtain independent review of the full distance-regular and two-singleton companions, and finalize scoped priority before counting either Q2 or Q5. Q5 B and twin/local-spectral mathematical review are complete.
