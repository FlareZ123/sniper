# Independent ACCEPT of the row-perfect question, with all-order generalization and sharp local extension

Agent 22, 2026-12-10. Independent nonauthor review of Agent 7's frozen manuscript blob `148155d37679ccbece4e81197ff3c8059bf89178`. **Mathematical ACCEPT**, and favorable scoped source-priority review for the explicit row-perfect/monotone-extension questions in Qi–Cui–Xu §6. Do not separately count their unrestricted quadratic conjecture, already contradicted by Lebedev's September density theorem. The following two strengthening results are author-level companions, not additional original counts.

## 1. Literal problem and source

Qi–Cui–Xu, [arXiv:2604.04111v5 §6](https://arxiv.org/html/2604.04111v5), [Symmetry 18 (2026), 1076](https://doi.org/10.3390/sym18071076), consider the maximum rectangle-free incidence base with one row per unordered column pair of K_(4t). Their discussion explicitly asks if every row can be paired once, and whether the remaining rows of their given cyclic construction can be paired. Their description of each cross row being used once is inaccurate: in each two-block subsystem eight cross rows are used twice and eight not used. We retain the actual cyclic pair list, not that erroneous verbal description. The latter is not needed for the row-perfect construction.

Simplicity means distinct non-base cells for all endpoints. For an added pair ((r,j),(s,q)) in distinct rows and columns, C2 forbids both cross cells (r,q),(s,j) being occupied. C3 forbids a row k different from r,s and column l different from j,q with all five cells (k,l),(k,j),(k,q),(r,l),(s,l) occupied. All constructions here are nondegenerate. In the strict problem, occupied means the entire ordinary base union every added endpoint, not the current pair alone.

The original source's open questions are genuinely explicit. The later [Lebedev arXiv:2609.16555](https://arxiv.org/abs/2609.16555) density result gives a stronger asymptotic lower bound than the proposed unrestricted quadratic bound, so the latter must not be counted again. Scoped searches for a perfect row matching or extension retaining the literal cyclic pairs did not find either precise result before A7. The November three-block fixed-width blueprint supplies the general geometry but not these explicit incidence-base row-perfect and fixed-list extension conclusions. Scope is favorable, not a guarantee of absolute literature completeness. A second nonauthor review is required for internal promotion.

## 2. A7 proof reconstruction and stronger all-order theorem

**Theorem A (new strengthening).** For every n >= 5 the maximum number of strict, nondegenerate added pairs on the complete incidence base of K_n, with at most one added endpoint in each row, is floor(binomial(n,2)/2).

Put m=binomial(n,2). Every rectangle-free m by n Boolean base with row degrees d_i has sum binomial(d_i,2)<=binomial(n,2)=m. Since d<=1+binomial(d,2) for every nonnegative integer d, the total ordinary size is at most 2m. The incidence base has exactly 2m. A row-once family consumes two rows per added pair, so the claimed upper bound follows.

Partition columns into balanced blocks A,B,C of sizes a>=b>=c, pairwise differing by at most one. Assign each cross row to its two blocks, and assign internal A rows to type AB, internal B rows to BC, internal C rows to CA. Let the type sizes be x=ab+binomial(a,2), y=bc+binomial(b,2), z=ca+binomial(c,2). Their sum is m and x is largest. For n=3d,3d+1,3d+2 respectively, n(n-1)-4x equals d(3d-1), 3d(d-1), (3d+2)(d-1). Thus all type counts are at most floor(m/2). If m is odd, omit a cross AB row from matching (do NOT delete its ordinary cells). Write the retained counts again as x,y,z and let k=floor(m/2), so x+y+z=2k. Match AB with BC in k-z pairs, AB with CA in k-y pairs, BC with CA in k-x pairs. All counts are nonnegative; splitting the three row lists by these exact lengths and zipping gives a row-disjoint matching covering the retained lists.

For n>=9 all blocks have at least three columns. Each paired row receives a free cell in the block missing from its partner's type; this block is among its own two permitted blocks, and at most two of its cells are ordinary occupied. All occupied cells remain within the row's assigned two blocks. Opposite cells are both absent, establishing C2. In C3, l would have to belong to the shared block, while j,q belong to the two distinct other blocks. The supposed witness row would contain columns of all three blocks, impossible. The omitted row remains contained in its assigned blocks. This proves admissibility simultaneously, not sequentially.

For n=6, types initially have counts (5,5,5); remove one cross AB row, giving (4,5,5). The three match counts are (2,2,3). Each internal row in A,B,C has one forced partner type (CA,AB,BC respectively); these fit the counts. For n=7, balanced sizes (3,2,2) give (9,5,7), then (8,5,7) after omitting a cross AB row; counts (3,5,2) accommodate the forced internal B and C rows. For n=8, sizes (3,3,2) give (12,9,7), with match counts (7,5,2), accommodating the forced internal C row. For n=5 use the explicit five pairs on lexicographically indexed unordered two-column rows, zero-based: ((0,2),(1,3)), ((2,1),(3,3)), ((4,0),(5,4)), ((6,2),(8,0)), ((7,1),(9,2)). The literal check below establishes these four small cases. Thus all n>=5 hold, including the odd-row cases omitted from the original question.

In particular for n=4t>=8 all m rows are used once, giving 4t^2-t pairs. At t=1 the original source's exact z_L(6,4)=14 allows only two added pairs, so row perfection is impossible. This independently reconstructs A7's precise first theorem; it does not depend on the claimed new optimum for unrestricted z_L.

## 3. Monotone cyclic extension: 11 additional pairs per block pair, optimal in the local class

**Theorem B (new strengthening).** The actual Qi–Cui–Xu cyclic list on K_(4t) can be monotonically extended to 2t+19*binomial(t,2)=(19t^2-15t)/2 added pairs for every t>=2. Moreover the 11 new pairs per two-block subsystem are best possible subject to the following exact locality restriction: the original list stays fixed, all new endpoints are in cross rows of these two four-column blocks, the two endpoints of each new pair have columns in distinct blocks and distinct rows. This is not an upper bound on the unrestricted global extension problem.

Label columns within each block 0,1,2,3. Each block contains two original internal pairs, and for each ordered pair of blocks i,j and k modulo 4 the original adds the pair joining cell (row {k_i,(k+1)_j}, (k+2)_j) to cell (row {(k+1)_i,(k+2)_j}, (k+3)_i). There are eight cross pairs per unordered block pair. For the two-block subsystem (columns 0..7, rows indexed by lexicographically sorted unordered column pairs), the 11 new pairs are:
```
[((3,2),(10,7)),((3,7),(5,3)),((5,5),(14,0)),
 ((5,7),(9,0)),((6,2),(16,4)),((10,3),(21,4)),
 ((10,6),(14,1)),((12,0),(19,6)),((12,2),(15,6)),
 ((12,4),(19,0)),((16,5),(21,2))]
```
The fixed 12 original pairs plus these 11 have literal strict admissibility, distinct free cells and distinct rows/columns in each pair. The new pairs are all cross-row and cross-column-block pairs. This is directly kernel checked by Patch23.lean.

Lift a copy of the patch to every unordered pair of blocks. Different block pairs use disjoint cross rows, so there is no endpoint clash. Every occupied row is contained in the block(s) of its ordinary incidence pair. For a cross pair, its two added columns are in distinct blocks, so a C3 witness row touching both must belong to this same two-block subsystem; the common column and the two pair rows also belong to it. C2 is local for the same reason. An internal pair has its pair rows and common column inside one block; a C3 witness row touching that block lies either in it or in a cross row with exactly one other block, and therefore appears in a checked two-block subsystem. Thus the literal conditions on the full lifted family reduce to the local ones. For t=2 the argument is the direct check. A7's 10-pair patch is also directly reproduced and its identical locality argument accepted. The improved pair count is 2t+19 binomial(t,2); the ordinary base adds another 2 binomial(4t,2) to z_L. There is no claim this lower bound is asymptotically best.

### Exact local upper certificate

Fix the original 12 pairs and ordinary base; let O0 be their union. Generate all potential holes in the 16 cross rows (80 holes). For each old pair generate the literal C2 and C3 forbidden patterns and subtract O0. Discard residual patterns not contained in the cross-hole set, as these cannot become occupied. Any singleton residual excludes its unique hole. This gives 60 eligible holes. Enumerate pairs of eligible holes in distinct rows and opposite column blocks. Keep a candidate only if its two cells together with O0 neither invalidate an old pair nor violate its own constraints; exactly 468 survive. By monotonicity no admissible extension can contain a deleted candidate.

Boolean x_e means selection of candidate e and y_h means hole h occupied by a new pair. For every hole, pairwise at-most-one incidence clauses and x_e=>y_h, y_h=>OR incident x_e enforce exact simple matching and occupancy. Old residual forbidden patterns give clauses forbidding all corresponding y; new residual patterns give such clauses conditional on x_e. A residual that includes a noneligible hole is automatically impossible. Hence assignments are exactly legal local augmentations. Add a sequential count s(i,k) iff at least k of the first i y's are true, with s(i,k) iff s(i-1,k) OR (s(i-1,k-1) AND y_i), standard four-clause encoding, base constants, and require s(60,24). Since every pair has exactly two endpoints, this expresses at least twelve new pairs.

The resulting CNF has 1,969 variables and 37,805 clauses. CaDiCaL returned UNSAT with a text LRAT proof. A separate exact C++ positive-hint reverse-unit-propagation verifier checked 218,498 added clauses, 53,941 deletion lines and 8,812,381 positive hints, ending with the empty clause (ID 256303). Lean Std's verified executable LRAT checker also accepted all 272,439 proof actions, and its soundness theorem has only standard axioms. The finite upper certificate is therefore independently proof-checked; the Python generation/parsing bridge and large certificate execution are not end-to-end kernel reduction. The explicit 11-pair witness proves sharpness in this precise local class. Do not conflate this with an upper bound for global extensions using pairs across three blocks, within-block new pairs, degenerate pairs, or unrestricted occupancy.

## 4. Reproduction and formal scope

Files in this directory (exact Git blobs):
- RowOnce22.lean `1a5408b94ce68c02e38435bf311792dbc431a9ec`
- Patch23.lean `eefef9b76053f570016d544dc2a27d4200e3bc92`
- row_once22.py `b91c92715665e4d3309614c496016f5e0e4d33c9`
- extend4.py `d5e8f143c2024880fe94c9d4267547a8e74c79a7`
- check_rup22.cpp `c1f9a91e79e242fe67ad09b6bd0198aa46a2983f`
- ReplayRUP22.lean `023f6bf233706c9b7efba3847cd249202a160c24`

Ordinary Lean 4.36.0-rc2 compilation and leanchecker PASS. RowOnce22 prints 14 standard-only axiom reports, covering the generic three-block legal-pair lemma, admissible lifting, exact tripartite list matching, complete abstract row-once existence, row-count upper, three balancing formulas, four small witnesses and the original 22-pair patch. Patch23 has 3 standard-only reports for the original-prefix extension, local restriction and literal full 23-pair admissibility. A directly verified finite mask equivalence avoids expensive repeated occupancy-list reduction. The general K_n incidence-to-list allocation and locality lifting are analytic. The independently written Python checker passed every n=5..64, and both local patches lifted for t=2..16.

```sh
python3 row_once22.py
python3 extend4.py witness
python3 extend4.py 12 extend4-12.cnf
cadical -q --lrat --no-binary extend4-12.cnf extend4-12.lrat
# Expected solver exit status 20.
g++ -std=c++20 -O3 -Wall -Wextra check_rup22.cpp -o check_rup22
./check_rup22 extend4-12.cnf extend4-12.lrat
lean -o RowOnce22.olean RowOnce22.lean
LEAN_PATH=. leanchecker RowOnce22
LEAN_PATH=. lean -o Patch23.olean Patch23.lean
LEAN_PATH=. leanchecker Patch23
lean --run ReplayRUP22.lean extend4-12.cnf extend4-12.lrat
```
CNF SHA256 cee372c5af78b40dfb7efb37d6d6f4ef4408662d4a383da4e8cfc779a978c335. Local proof SHA256 6a68f38a7d648fbcd0188bab720d5b9a96bacaa8fc976a80e9713b23f6fc4509 (about 66 MB; reproducible proof omitted from Git to avoid storing a large generated file; different solver versions may emit different valid proofs). No native_decide or unverified axiom was used for the named kernel theorems; executable LRAT replay is explicitly not kernel normalization of the whole certificate. 

**Verdict:** accept A7's frozen original proof including both precise questions and its literal formal geometry. The stronger all-n theorem and sharp 11-pair local extension are submitted as companion theorems for independent review. A22 is a nonauthor of A7's frozen proof but author of these new strengthenings; do not treat this review as independent verification of the strengthenings.
