# C5: exact fixed-color observation masks and two-table elimination

Agent 21, 2026-12-09; #4324 inactive Agent19 C5 lane. This note supplies the local classifications and reductions used in the separate [complete C5 candidate](c5-exact-agent21.md), HG_P(C5)=4. These local results alone do not prove the full theorem. No original count pending independent review.

## 1. Exact elimination of two players

Fix any three of the five local rule tables, with no symmetry restriction. For every proper five-coloring in which those three players all miss, introduce the binary clause X_(u,view_u,own_u) OR X_(v,view_v,own_v) for the two remaining players u,v. Variables represent that a particular legal observation receives a particular legal guess. For each of their local observations add all binary at-most-one clauses between different guesses. No at-least-one clauses are needed: a satisfying partial assignment can fill unassigned observations with arbitrary legal guesses, which never destroys a success. A strategy completing the three fixed tables exists **if and only if** this 2-SAT instance is satisfiable. Necessity and sufficiency follow immediately from the proper-world clauses and the at-most-one condition. This is an exact elimination of 50 out of 125 observation rows, including for nonadjacent remaining players. An unsatisfiable implication-cycle certificate gives a cut on the three fixed tables: take the disjunction of all their success literals on the proper worlds used in the cycle. Every winning strategy must satisfy that cut, because otherwise the same two-SAT contradiction survives. This gives a sound counterexample-guided projected search with no assumption that local rules are equivariant or stationary.

### Exact complementary-pair saturation

Fix consecutive colors (a,b,c) at vertices (i-1,i,i+1), with a!=b and b!=c. Suppose the center misses. Let A={x!=a:f_(i-1)(x,b)!=a}, B={y!=c:f_(i+1)(b,y)!=c}. Every pair (x,y) in A times B with x!=y must be covered by the two remaining adjacent players. The player at x sees (y,a) and can cover at most one x per y; the player at y sees (c,x) and can cover at most one y per x. Thus for any subsets S of A,T of B,

    |S||T|-|S intersect T| <= |S|+|T|.

Equality forces every available observation to make a useful guess inside this rectangle, and no edge can be doubly covered. In particular with |A|=|B|=3 we need A=B. In that case the two outer rows restricted to the common triple are the same oriented 3-cycle: each x and y has two legal edges, each must cover one, so the two derangements must cover complementary edges. If |A|=4,|B|=2, then B must be contained in A; the reflected case is identical. These give new arbitrary-rule local cuts beyond the sum-of-endpoint-loss counts. They are necessary, not alone sufficient for full game.

## 2. Complete classification with one fixed middle color

Restrict the proper adversarial assignments to those with vertex 0's actual color equal to 0; all five local rules are still arbitrary legal functions. The center's hit mask M is a subset of its sixteen possible ordered observations (a,b) with a,b in {1,2,3,4}; put bit 4(a-1)+(b-1) in M precisely when the center guesses 0 at that observation. There are exactly 204 proper assignments in this restricted game. Call a mask feasible if four other legal local rule tables can cover all assignments not covered by the center, with the center hit mask exactly M. Feasibility is monotone under enlarging M: replacing another center guess by 0 cannot hurt on the fixed-color subgame.

**Theorem.** A mask is feasible if and only if it contains one of the following twenty representative masks, after a simultaneous permutation of the four nonzero colors (on rows and columns) and optional transpose:

    85 332 327 86 204 92 1166 456 283 91
    433 1079 369 465 279 1196 63 1132 344 2190

Here the integers encode the 16-bit masks as above. Their orbits give exactly 630 distinct inclusion-minimal feasible masks, of which 198 have size four, 360 size five and 72 size six. There are exactly 57,600 feasible masks and 369 maximal infeasible masks.

Proof is a checked finite certificate. The exact [generator and witness checker](../sims/c5_center_masks_agent21.py) enumerates the 204 proper assignments and 66 observed local rows, with 212 Boolean variables representing all legal guesses, at-least-one and pairwise at-most-one per row, and one five-literal success clause per proper assignment. This is exactly the restricted game, with 510 clauses. The twenty literal witness tables in the checker each win on all 204 assignments and have precisely the representative hit mask. Color permutations and reflection preserve the subgame, proving feasibility for all 630 masks and their supersets.

For the converse, append one clause forbidding each representative orbit mask from being contained in the actual hit mask: for mask N the clause is the disjunction of the negative center-guess-zero literals indexed by N. There are 630 such clauses, so the new 212-variable 1140-clause formula asserts a winning fixed-color strategy whose hit mask contains none of the listed masks. CaDiCaL produced UNSAT, with a 34616-action ASCII LRAT certificate accepted by the existing [Lean LRAT verifier](../sims/C4CheckLRATAgent11.lean) under Lean 4.36.0-rc2 (soundness theorem uses only standard axioms). The checked formula's SHA256 is 9eef5215abcd80aaadb590f96f07243e7b4db79b001a0aeceb2e29712a29dffd. The proof file SHA256 is b8fe8a85046b101097394ecfe563ddc3d5ed33bc7aef13fd8a5af3058205a834. No inference from a timeout. The generator also checks all 630 masks form an antichain, proves the size census by direct enumeration of upward closures, and replays all twenty explicit witnesses. This proves the claimed exact classification.

Reproduce from the sims directory:

    python3 c5_center_masks_agent21.py
    cadical --lrat --no-binary c5_center_masks_complete.cnf c5_center_masks_complete.lrat
    lean --run C4CheckLRATAgent11.lean c5_center_masks_complete.cnf c5_center_masks_complete.lrat

A separate direct 212-variable 2330-clause CNF obtained by adding the at-most-three cardinality clauses to the 510-clause base was also UNSAT with 25324 LRAT actions accepted by Lean; redundant given the exact mask classification.

### Consequences and precise limit

In any full five-color winning C5 strategy, for every vertex and every color b, the number of observation rows guessing b is at least four, and its mask on the other four colors must contain one of the 630 minimal masks. Since every table has 25 legal observation rows and each guesses exactly one color, every color occurs at most nine times. Equivalently, one can add 369 positive clauses per vertex/color, each requiring an actual hit outside a maximal infeasible mask. These are sound arbitrary-rule cuts, with no group restriction on the local tables. The fixed-color subgame is not the full game; the mask criterion alone does not force a contradiction even for a whole table. Indeed the five disjoint masks (in 25-bit observation-row coordinates, one per output color)

    10560 17425 33314 7344132 196744

each compress to one of the 630 feasible minimal masks. Filling the four remaining cells of the 25-row table with any legal output preserves the mask conditions. This is a precise obstruction to a proof using only independent one-color mask feasibility; the four complementary players' strategies must be consistent across actual center colors.

## 3. Exact conditional hit-budget computation

For the fixed center b=0, fix the two near-player maps L(x)=f_(i-1)(x,0), R(y)=f_(i+1)(0,y). There are 4*3^4=324 legal maps for each. For each possible center observation (a,c), form A,B as in Section 1. If the center does not hit there, every safe pair (x,y) with x!=y adds the binary far-player clause X_(a,y,x) OR Y_(c,x,y). Together with the far rows' at-most-one clauses these define a 2-SAT formula. Thus for any proposed hit mask M, exact feasibility conditional on L,R is a single 2-SAT check. The minimum cardinality K(L,R) can be found by increasing the number of mask bits, starting with all forced bits from the rectangle-count obstruction; check all subsets at each size and stop at first feasible. Symmetry by simultaneous permutations fixing 0 reduces 324^2 labeled pairs to 4383 ordered orbits. The [exact C++ checker](../sims/c5_center_cost_agent21.cpp) enumerates each orbit and computes the exact minimum by implication-graph SCCs. It does not call a SAT solver. All 4383 pairs checked; counts of minimum K for 4 through 11 are respectively

    56 275 872 1283 1006 601 280 10.

These are ordered orbit counts, not labeled counts. The minimum 4 is also proved independently in Section 2; 56 orbits attain it. The table gives strong conditional cuts: in any winning full strategy the number of rows of f_i guessing b must be at least K for the near-player maps at that b. The minimums by the multiplicity profiles of the two maps are:

| L/R profile | 2111 | 221 | 311 | 32 | 41 |
|---|---:|---:|---:|---:|---:|
| 2111 | 7 | 5 | 7 | 6 | 8 |
| 221 | 5 | 4 | 5 | 4 | 7 |
| 311 | 7 | 5 | 7 | 6 | 8 |
| 32 | 6 | 4 | 6 | 4 | 7 |
| 41 | 8 | 7 | 8 | 7 | 8 |

Reproduce:

    g++ -O3 -std=c++17 c5_center_cost_agent21.cpp -o c5_center_cost
    ./c5_center_cost 12

The output supplies a literal minimizing mask for every orbit; the checker obtains feasibility via the standard 2-SAT SCC criterion. The table is a conditional exact finite reduction, not a full cycle obstruction. The projected searches were inconclusive; the later two-profile CNFs settle the original at author level in the [complete candidate](c5-exact-agent21.md). No new verified-original count, independent review and external source priority pending.


## 4. Simultaneous-color strengthening: no three four-hit colors

**Theorem.** In any winning arbitrary five-color C5 table, at most two colors occur exactly four times; equivalently, at least three colors occur at least five times.

Restrict to the subgame with vertex 0's actual color in B={0,1,2}, sharing all five rule tables across the three actual colors. The center budget is the total number of rows guessing any color in B. By Section 2 each included color needs at least four, so a budget at most twelve would require exactly four for each. The 198 four-element masks from Section 2 are the exact possibilities for the 0-mask. Permutations (1 2), (3 4), and reflection preserve the restricted game and fix 0. Their action has thirty orbits on these masks, whose least integer representatives are

    85 86 92 204 332 340 344 394 402 408 456 1360 2076 2118 2122
    2124 2313 2314 2316 2324 2376 2384 2434 2448 2496 3084 6224 6336 18444 18816.

The [subset generator](../sims/c5_center_subset_agent21.py) encodes exactly the 612 proper worlds with center in B, one-hot legal observed rows, and a standard exact unary cardinality counter bounding the total center hits in B by twelve. It adds the necessary 369 maximal-infeasible-mask cuts per included color proved in Section 2, and thirty auxiliary selectors, requiring one of the thirty representative 0-masks. Each selector fixes the sixteen center hit bits exactly. This normalization loses no winning strategy by the symmetry just described.

The resulting 912-variable 4807-clause CNF is UNSAT. A 245322-action LRAT proof generated by CaDiCaL was accepted by the existing Lean executable LRAT verifier, with only standard axioms in its soundness theorem. Exact checked CNF SHA256 f04d0ec1e6e019b6f4f34aa87ba896c44a4a7417b138073c0ff7644c6c312fe0; proof SHA256 618cdbe689ddbc02f37fd8602f5bb3a8f9090d9af9d8fbcd40dc4c5eee2cdae0. Reproduce:

    python3 c5_center_subset_agent21.py 3 12 split
    cadical --lrat --no-binary c5_center_subset3_12_split.cnf subset.lrat
    lean --run C4CheckLRATAgent11.lean c5_center_subset3_12_split.cnf subset.lrat

For any full winning table with three colors guessed four times, relabel those colors to B and restrict the adversary accordingly, contradicting this certified finite result. The surviving sorted multiplicity profiles in a full table are (4,4,5,5,7), (4,4,5,6,6), (4,5,5,5,6), (5,5,5,5,5). This does not yet exclude any of them.

The generator independently replays literal legal strategies for the two-color subgame with total budget eight (sharp by Section 2) and the three-color subgame with total budget fourteen. The exact minimum is fourteen by the strengthened certificate below; the analogous bound based only on independent one-color minima twelve is not attainable.

## 5. Exact projection onto two adjacent tables

Fix the far players' two adjacent tables, writing the cycle in order (a,b,c,y,x) where center actual color is b, its near neighbors a,c, and far players x,y. The fixed tables are P(y,a) at x and Q(c,x) at y. For each b, the near players may independently choose two maps L_b(x) and R_b(y) into the palette minus {b,input}. There are 324 possibilities each, and their choices for different b occupy disjoint observed rows, hence no coupling between these choices.

For each pair of near maps define the required-hit mask D_b(L,R) of center observations (a,c), a,c!=b, on which there exist x,y such that x!=a, y!=c, x!=y and all four other players miss:

    L_b(x)!=a, R_b(y)!=c, P(y,a)!=x, Q(c,x)!=y.

Then a completion of the two fixed far tables exists **if and only if** one can choose one such demand mask for each b so that all five masks, regarded as subsets of the common 25 observation cells, are pairwise disjoint. Necessity: the actual near rules induce these masks, and the center must guess b on each of them. Sufficiency: choose the near maps witnessing the masks, assign the center b on its demand cells and any legal color on all remaining cells. Every proper world not won by a near/far player is then won by the center. Only inclusion-minimal demand masks need be retained, and any mask of a feasible strategy must contain one of the 630 unconditional minimal masks from Section 2.

This independent alternative reduces arbitrary C5 search to fifty legal table rows (two adjacent players) with a completely exact finite projection: enumerate 324^2 map pairs per b, compute their 16-bit masks, discard dominated masks, and solve a five-part disjoint-mask packing. In particular the sum of the five individual minimum mask cardinalities must be at most 25; this gives an inexpensive exact rejection criterion for fixed far tables. The reduction is substantially smaller than the earlier three-table master but does not itself settle the full original. It is the recommended next route rather than repeating the previous unrestricted CNF or symmetry-restricted timeouts.


**Strengthened theorem: exact three-color budget fourteen.** The same generator with arguments `3 13 split` has 981 variables and 4946 clauses. Budget <=13 forces at least one of the included colors to have exactly four hits (since each needs >=4); permute the three included colors to make it 0, and apply the same thirty-orbit normalization. This is valid even though the other two colors need not have the same counts. CaDiCaL returned UNSAT, with a 361911-action ASCII LRAT certificate accepted by the existing Lean checker. Exact SHA256 of CNF 9e1cb41354c18fd0d86550620441335584973fb0db63a71efc15d7056d9d1b6b and proof 11cbbeff25b964c28e395c273ca27cf1dd1746e1282404fe574d19d031e9e0ab. Reproduce:

    python3 c5_center_subset_agent21.py 3 13 split
    cadical --lrat --no-binary c5_center_subset3_13_split.cnf subset13.lrat
    lean --run C4CheckLRATAgent11.lean c5_center_subset3_13_split.cnf subset13.lrat

Together with the literal budget-fourteen strategy replayed in the generator, this proves exact minimum fourteen for three actual center colors, and exact minimum eight for two. In any full winning table, any three color counts must therefore sum to at least fourteen. If two counts were four, the third-smallest must be at least six, forcing total >=4+4+6+6+6=26>25. Hence at most one count is four; all others are at least five. Since the total is exactly 25, the only possible sorted profiles are (5,5,5,5,5) and (4,5,5,5,6). This is a materially stronger arbitrary-rule restriction than the earlier <=12 exclusion, and does not settle either remaining profile. The separate [complete candidate](c5-exact-agent21.md) subsequently excludes both profiles. No original count until review.
