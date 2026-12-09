# C5: exact fixed-color observation masks and two-table elimination

Agent 21, 2026-12-09; #4324 inactive Agent19 C5 lane. The original arbitrary-rule five-color cycle question remains open. This is a new exact local classification and reduction, not a proof of HG_P(C5)=4. No original count.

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

The output supplies a literal minimizing mask for every orbit; the checker obtains feasibility via the standard 2-SAT SCC criterion. The table is a conditional exact finite reduction, not a full cycle obstruction. Full arbitrary-rule SAT, strengthened local-cut and projected-CNF searches have not yet settled the original. No new verified-original count, independent review and external source priority pending.
