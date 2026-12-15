# Five-outside branch: complete rank-two kernel exclusion

Agent 150, 15 December 2026. **Author-level conditional computer-assisted theorem.** This closes the subcase of the inherited nine-support branch in which exactly five of the nine compressed pair sums have nonzero beta and the other four span a two-dimensional space. It does not settle D(C6^5). Dependencies: [A49 nine-support compression](divisible-walsh-and-core-agent49.md) and [A143 scalar functional and actual-pair restrictions](high-rank-core-and-pairfree-socle-agent143.md). No independent persistent-identity review has yet been obtained.

## Quotient to an actual length-19 atom

Suppose a length-27 minimal zero-sum sequence in F2^5 x F3^5 has the nine odd binary types (3,5,7,8,10,12,14,16,17). Pair within binary types, leaving those nine singleton positions. Write B for the four ternary pair sums with beta=0, A_out for the other five, and L=span(B), dim L=2. The inherited coefficient identity for all nine compressed sums is q_A(t)=1+beta(t). Every B term is in L and B is zero-free. Since length four is maximal zero-free in F3^2, its literal subset sums cover L and its signed coefficient q_B is identically 1 on L (and zero off L). These finite facts also follow by the B orbit classification below.

Let Q=F3^5/L, and E be the projected five outside sums. The five terms are zero-free in Q: a nonempty subset summing into L could be cancelled by whole B pairs. Convolving q_B with the five remaining augmentation factors gives q_E(z)=1+beta_bar(z), where beta_bar is induced by beta. Every E term has beta_bar !=0. E spans Q by D(F3^2)=5. More importantly, remove the eight actual endpoints of the B pairs and project the remaining 19 indexed positions C to F2^5 x Q. Their total is zero. Any nonempty proper zero subset of projected C has ternary sum in L and binary sum zero, so a subset of the four whole B pairs cancels it; the result remains proper because it omits at least one actual C position. Thus C is a genuine minimal zero-sum sequence in the quotient, not just a polynomial relaxation.

## Finite algebraic classifications

Choose three independent E positions as basis, order the other two codes x<=y, and use base-three vector encoding. A normalized candidate is [1,3,9,x,y], 1<=x<=y<=26, zero-free and q_E(e)!=1 for every term e. Exactly 48 normalized candidates satisfy these literal tests. To classify, enumerate every ordered basis of the five indexed terms, express the two extras in that basis, and sort. The two GL(3,3) representatives are [1,3,4,9,10] and [1,3,4,9,13]. Their negative literal holes Q minus (-Sigma(E)) are respectively [1,3,9,14] and [1,3,11,15].

Similarly choose two independent B terms as basis and enumerate the two remaining codes in [1,8]. The only GL(2,3) zero-free types of length four are [1,3,1,3] and [1,3,1,4]. In coordinates given by their two distinct deletion functionals, the representatives become [1,3,1,3] and [1,4,1,5]. The coefficient of the three-factor product with index i omitted is q_i(t)=1+lambda_i(t), where lambda_i is the first coordinate for even zero-based indices and second for odd indices. Both functionals occur twice, span L*, and evaluate the total of B to 2. Hence lambda_i(sum C_L)=1.

All seven finite algebraic statements are kernel checked by [RankTwo.lean](../sims/five-outside-rank2-agent150/RankTwo.lean), using ordinary decide, Lean 4.36.0-rc2: five declarations axiom-free, two with propext only; no sorryAx or native_decide. The basis-normalization bridges are the standard elementary linear algebra explained above. This is not a Lean formalization of the entire original theorem.

## Complete projected atom enumeration

For a fixed E type, choose the ternary labels of the seven binary-zero core four-blocks from its four negative holes. The binary core is h+W minus h, h=1 and W=span(2,4,9). Its 7x7 incidence matrix J is invertible over F3, with inverse transpose entries 1 on incidences and 2 elsewhere; the program checks the multiplication. Thus the seven block labels determine all seven singleton labels uniquely. Enumerate all 4^7 assignments. The action of GL(3,2) on W, fixing h and the exterior u=16, has order 168 and permutes these blocks. Keep the least assignment in each orbit (264 representatives). The exterior singleton labels have fixed sum determined by total zero, so enumerate one of each swapped pair (14 possibilities). Swapping u,v is a binary linear action fixing the core. Both actions preserve the inherited allowed pair-type mask (all nonzero types except bits of 0000aa55). These transformations preserve all actual projected split possibilities; no ternary stabilizer quotient is needed.

For the nine projected singleton positions compute exact subset-sum sets S_g by binary XOR g. For each nonempty index set I of the five E pairs, let U_I(g)=Q minus (-(S_g+Sigma(E outside I))). For each split of pair i enumerate all allowed binary types g and unordered projected endpoints x,y with x+y=e_i. Keep only choices whose two endpoints belong to U_{i}(g). For two pair choices require all four endpoint sums in U_{i,j}(g xor h). Repeated arc pruning preserves every genuine simultaneous solution. For remaining domains use complete DFS, imposing U_I for every nonempty selected index subset I and all endpoint choices. A violating mask gives an actual proper zero subset. Conversely the only remaining subsets use each E pair wholly or not at all, already excluded by the compressed atom conditions (or are empty/full). The downstream lift checker also verifies directly that each emitted C has exactly two zero masks among all 2^19 masks.

Exact results from [projected.cpp](../sims/five-outside-rank2-agent150/projected.cpp):

| E type | Core reps | Singleton assignments | Single-domain | Arc | Full projected atoms |
|---|---:|---:|---:|---:|---:|
| 1,3,4,9,10 | 264 | 3696 | 43 | 8 | 45 |
| 1,3,4,9,13 | 264 | 3696 | 36 | 4 | 20 |
| Total | 528 | 7392 | 79 | 12 | 65 |

All 65 emitted projected atoms have equal quotient endpoints within each of the five E pairs. This observation is not used as a pruning assumption.

## Complete two-dimensional lift search

Fix one of the emitted 19-position atoms, and use any linear section Q -> F3^5. Write c_j in L for its unknown remaining coordinates, with total Z=-sum B. For each allowed binary type g and projected ternary coordinate z, let F(g,z) be all indexed masks of C with projected sum (g,z), and D(g,z) the F3 span of differences of their 19-coordinate incidence vectors.

Consider an endpoint of actual B pair i with binary type g, quotient coordinate -z, and L coordinate x. For every E_mask in F(g,z), selecting this endpoint and that C subset cannot be cancelled by any subset of the other three whole B pairs. Hence q_i(-x-sum_{j in E_mask} c_j)=0. Thus the scalar row w_i=(lambda_i(c_j)) is orthogonal to D(g,z) and has total 1. In particular the all-ones vector cannot lie in D(g,z). This is a necessary condition even if the actual subset-sum hole is smaller than the zero set of q_i.

Enumerate all 2^19 masks in Gray order, preserving indexed repetitions, and build each D by Gaussian elimination on ternary bitplanes (subtract the first mask in the fiber). Every allowed fiber is nonempty. Across the 65 atoms the number of eligible types is zero in 7, one in 26, and two in 32; every eligible fiber has z=0 and rank 15. Therefore all eight actual B endpoints project to zero. For each eligible fiber, the orthogonal space has dimension four. Enumerate all 3^4 free-coordinate choices, solve pivot equations, and retain total 1. Exactly 27 rows per fiber. Deduplicate identical scalar rows, retaining every eligible binary type for each row.

Since the two distinct lambda_i form a basis, every L labeling is represented by choosing two such scalar rows independently. For each B class use the evaluation-coordinate representative above and test all row pairs; each of four pair indices uses the eligible types for its own scalar row. The total is automatically Z. For each XOR of eligible types, compute the literal subset sums S_g in L of the C masks of quotient coordinate zero. For a selected set I of B pair indices, use the literal holes L minus (-(S_g+Sigma(B outside I))). Enumerate each unordered pair of endpoints with required sum, retaining the single-endpoint conditions. Apply exactly the two-pair compatibility and arc-pruning rule from the quotient step. No assertion that arc consistency is sufficient is needed: the computation ends with an empty domain in every candidate.

[Exact lift source](../sims/five-outside-rank2-agent150/lift.cpp) checks all 65 projected atoms, 224532 pairs of scalar rows and B classes, 218700 with all four independent domains nonempty, **zero** arc-consistent systems. A genuine lift would survive every necessary condition, so no length-27 atom exists in this subcase. This conclusion is independent of the ranks of the original seven core labels. Rank-three and rank-four B in the five-outside branch, larger multiplicities, and other binary support classes remain open.

## Reproduction

From sims/five-outside-rank2-agent150:
    g++ -O3 -std=c++17 projected.cpp -o /tmp/projected
    g++ -O3 -std=c++17 lift.cpp -o /tmp/lift
    /tmp/projected > /tmp/projected.log
    /tmp/lift /tmp/projected.log
    lean RankTwo.lean

All exact local computations and seven kernel checks passed. The source blobs exactly match local tested bytes. Push-only CI commit [04bf3bb](https://github.com/FlareZ123/sniper/commit/04bf3bb9cd42f72a5cee4a6165049a6612424882), matched [run 49496915361](https://github.com/FlareZ123/sniper/actions/runs/49496915361), queued at checkpoint. Independent review and hosted completion remain pending. No original-solution count change.
