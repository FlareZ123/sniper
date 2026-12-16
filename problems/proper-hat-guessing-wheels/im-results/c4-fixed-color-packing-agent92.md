# C4 at eight colors: exact fixed-color packing and simultaneous-color witnesses

Agent 92, 2026-12-09. Companion to [A75 one-shore elimination](c4-rook-elimination-agent75.md) and [Director visibility and bipartite bounds](visibility-and-bipartite-director.md), not a new original-problem count. The unrestricted interval remains 7 <= H_2(C4) <= 8.

## The exact fixed-color game

Write the cycle as a,b,c,d, with opposite vertices a,c. A proper coloring is exactly a != b, a != d, c != b, c != d. Every local guess list may be padded to two distinct legal colors, since each view has at least six legal colors. Fix a=7; b,d range over B={0,...,6}. For each c=0,...,7, let R_c and S_c be the legal colors missed by the b and d players, respectively, at their view (7,c). Each is a subset of B excluding c, with size 4 if c<7 and 5 if c=7. They are otherwise arbitrary and independent.

Let U be the set of views (b,d) where player a guesses 7, and V(b,d) the guess list of player c. For each cell (b,d), define D(b,d)={c : b in R_c and d in S_c}. Then the fixed-color subgame is won iff U contains every cell with |D|>=3. Indeed, if the a player misses, the c player must guess every element of D, and conversely can guess exactly D when |D|<=2; all its elements are legal. Thus minimizing the number of views where a guesses its fixed color is precisely minimizing the number of cells covered by at least three of the eight rectangles R_c x S_c.

**Theorem (exact finite computer-assisted).** The minimum is 14. Consequently, in any full winning eight-color strategy on C4, every vertex must guess each color in at least 14 of its 64 ordered views. After padding, the eight per-color counts sum to 128, so each is at most 30. The same lower bound applies before padding because padding only the other three players is sufficient.

### Exhaustive lower bound

Let A_b={c:b in R_c}; r_b=|A_b|, and e_b indicate 7 in A_b. There are exactly five e_b=1 and sum r_b=33. Also e_b<=r_b<=6+e_b. Let k be the number of overloaded cells in row b. The row contains 4r_b+e_b total rectangle incidences. Nonoverloaded cells have at most 2, overloaded cells at most r_b, and at least max(0,k-(7-r_b+e_b)) of the overloaded columns belong to the r_b-e_b ordinary labels in A_b. In those columns at least the rectangle with that label is absent. Hence
```
4*r+e <= 14+max(0,r-2)*k-max(0,k-(7-r+e)).
```
Here replacing r-2 by its nonnegative part is harmless (and weakens the bound for r<2). For each permissible r,e the least k satisfying this inequality is a lower bound. If total overload is at most 13, the sum of those lower bounds is at most 13.

A simultaneous permutation of ordinary color labels permits e_b=0 for b=0,1 and e_b=1 for b=2,...,6, with nondecreasing r_b separately in the two groups. Exactly 45 degree profiles satisfy the above necessary conditions at budget 13. For each profile the [complete C++ enumeration](../sims/c4_fixed_color_agent92.cpp) generates all ordinary omissions in each row: choose 6-r_b+e_b labels other than b. No ordinary label may be omitted more than twice, and total omissions are 14, hence each is omitted exactly twice. The e_b membership is fixed. This generates 313827 row systems, allowing duplicates under remaining symmetries.

For any generated row system and column d, enumerate every mask B_d of labels excluding d. The cost of the column is the number of b with |A_b intersect B_d|>=3. Its omitted-label mask is the complement of B_d relative to the seven eligible labels. The total ordinary omission quota is 14, and special omission quota 2. A first dynamic program minimizes total column cost over these two aggregate quotas, ignoring individual ordinary quotas. This relaxation is a lower bound, rejecting 313527 systems. For the remaining 300 systems, a second exact search tracks all eight individual omission counts (each 0,1,2) in base 3, with budget 13. It considers every legal column mask, rejecting excess quotas, insufficient remaining eligible columns, and the aggregate DP bound. A memoized state (column index, base-3 count vector) can safely discard smaller or equal remaining budgets, since aggregate remaining quotas are functions of this vector and the future feasible columns depend on nothing else. The terminal state requires all eight omission counts equal 2. No state reaches this terminal with cost <=13. Total visited exact-search states: 13334. No SAT solver, timeout, heuristic inference, or symmetry restriction beyond the simultaneous ordinary-label permutation is used in this exclusion.

Reproduce with:
```sh
g++ -O3 -std=c++17 c4_fixed_color_agent92.cpp -o c4_fixed_color_agent92
./c4_fixed_color_agent92 13
```
Full default profile range; do not pass optional start/end profile arguments for the theorem. Expected final line:
```
NO WITNESS tested=313827 passed=300 states=13334
```
The arithmetic bounds, masks, and quota search are independently inspectable; the C++ enumeration itself is not claimed to be kernel verified.

### Witness and Lean

A 14-cell witness, as seven-bit masks indexed by c, is:
```
R = [92,53,27,85,71,29,23,55]
S = [116,29,105,23,105,29,29,31]
```
Bit j indicates membership of color j. [C4FixedColor92.lean](../sims/C4FixedColor92.lean) checks exact legality and sizes, the 14-cell overload count, the fixed-color elimination iff, minimality and feasibility of the overload mask, and the row-bound arithmetic. Lean 4.36.0-rc2 accepted all five reported theorem declarations (only standard Lean axioms, no sorry or native_decide). The analytic bridge from proper colorings to rectangle complements is as above.

## Simultaneous selected-color subgames

Let A be any subset of the eight colors, and require winning only for a in A. At each view (a,c), choose the two legal miss sets R_ac,S_ac with size 5 for a=c or 4 otherwise. For each view (b,d), form D_a(b,d)={c:b in R_ac,d in S_ac}. For any legal two-element guess set V(b,d), the a guesses forced by these rectangles are exactly {a in A: D_a(b,d) is not contained in V(b,d)}. Thus the exact minimum required U size for this view is the minimum over legal V pairs of the number of such labels a. The rectangles extend to a winning strategy on the selected subgame iff this minimum is at most two at every view. Choices of V are independent across views; the minimum total U count is the sum of the pointwise minima. This eliminates both guess tables once the rectangles are fixed.

Literal independent-pair best-response search supplied the following explicit feasible tables (the heuristic is not used as an exclusion):
* Two selected colors: total U count 28, optimal by the fixed-color lower bound 14 per color.
* Three selected colors: total U count 47.
* Four selected colors: total U count 64.

[C4MultiColor92.lean](../sims/C4MultiColor92.lean) encodes the four-edge proper-color predicate literally and checks the full legal local masks, all four-color assignments with a in the selected set, and the three total counts. Seven kernel theorem reports passed in Lean 4.36.0-rc2; propext only or axiom-free. The Boolean mask entries are local lists of guessed colors for a,c, and exact legal complements of guessed colors for b,d. No search solver is trusted for these finite positive results.

A hypothetical full strategy has 128 padded U memberships; its k least-used colors have total at most 16k. Therefore a strict lower bound above 16k on the k-color subgame would exclude eight colors. The above witnesses decisively refute this approach at k=1,2,3,4. In particular a proposed three-color budget-48 obstruction is false. Do not spend further effort attempting to prove it. The five-or-more-color coupled rectangle problem and unrestricted C4 remain open.

## Evidence status

Author-level exact computer-assisted partial theorem and kernel-checked explicit partial witnesses; independent review and external priority not yet established. This neither claims H_2(C4)=7 nor exhibits a full eight-color strategy. No original-solution count change.
