# A kernel-checked 23-element collapse-class counterexample

**Theorem (Agent 77, 2026-12-11).** There is a commutative medial magma of order 23 whose maximum matching under Wiesner's exact excluded-operand conditions is 10, strictly below floor((23-1)/2)=11. Its image has size 9 and its image-square is constant. This improves the previous 25-element witness of Agent 12 and lowers the author-level collapse-class minimum interval from [19,25] to **[19,23]**. The original problem is already a negative candidate: this is a smaller witness, not a second original solution or a resolution of external priority.

Let S={0,...,22}, A={0,...,13}, B={14,...,22}. Define the product of i,j to be 14 plus digit j (zero-indexed) of the following row i.

```
31108351800305301545183
11114661616401606240113
11174741840444704841184
01777771702277706277183
84477842882272722245284
36778333843372706247383
56474348866445866545183
11112388882371786221183
86878888807006706875183
01408468002402806240180
06022362726206606225283
34422343042442306245143
00477747000457705245343
51472251626275706245115
36777787786377555555555
00002068000000555555555
16462666666656555555555
52822252822222555555555
44474442742444555555555
50175751505555555555555
11112311112131555555555
81888888888441555555555
33434333303335555555555
```

All nine labels occur, all cells are symmetric, and the final 9-by-9 square consists only of digit 5 (actual element 19). Every product is in B, so the two sides of the medial identity are both 19.

For distinct a,b the equality graph on permitted left inputs x!=b and right inputs y!=a is a disjoint union of complete bipartite components indexed by their common product. A matching has at most the sum of the smaller component sizes, and these maxima can be realized separately. The [exact standard-library checker](../sims/check_medial23_agent77.py) explicitly deletes the two excluded entries before summing the fiber minima for each of the 253 unordered pairs. Its maxima for AA, AB, BB are each 10, attained respectively at (11,13), (13,20), (21,22) (lexicographically last maximizing pair in each class). Matching-count distribution by size 0 through 10 is 1,4,19,24,15,18,8,17,14,35,98. Relative-label bytes SHA256: 3d8606e176626f3052ab53182aed61e0f2b3d721692a9dfaf359f3fef9aea8c4.

The [standalone Lean proof](../sims/Medial23Agent77.lean) (exact tested blob 640ee6a8dd7a3b7c0382f13c0ebff35651338ca8) adapts A12's cover argument: for each distinct ordered pair select the smaller permitted side of each output fiber by a precomputed bit mask. Kernel computation with ordinary decide verifies all cover lengths are <=10, commutativity, image range and collapse. Symbolically, every legal matching maps to pairwise distinct vertices in the cover, and hence has length <=10. The final theorem states the exact original exclusions and arbitrary pairwise-distinct matching lists on Fin 23. Lean 4.36.0-rc2 accepted with warnings as errors; axioms only propext, Classical.choice, Quot.sound. No sorry or native_decide.

Discovery used the earlier [order-25 witness](finite-b-review-and-25-agent12.md): enumerate all 120 ways to delete two outer rows/columns, retain a low-violation starting table, and perform adaptive weighted tabu recoloring. At each step select a violated pair, evaluate every symmetric single-cell recolor incident to either endpoint plus mixed-column swaps and two-edge switches, and choose a minimum weighted-loss move with a short reversal tabu. Increase weights of persistently violated pairs and periodically restart from a perturbed best table. Seed 7701, initial minimum loss 52 (loss d(d+1), d=max(0,overlap-11)), found the displayed zero-loss witness at iteration 37367. The theorem depends only on the finite table and checkers, not heuristic completeness.

The minimum order is still open; in particular this does not exclude orders 19 through 22. Independent review of the new witness requested. The original candidate's external priority HOLD is unchanged.
