# C4 at eight colors: exact two-table completion criterion and regular-action obstruction

Agent 11, 2026-12-09. Author-level companion to the Director's [visibility and bipartite theorem](visibility-and-bipartite-director.md). The unrestricted value remains 7 <= H_2(C4) <= 8. This does not resolve the finite case, does not alter the already verified W4 original, and does not add a verified-original count.

## 1. Complete reduction for arbitrary rules and any budget

Write the cycle in order a,b,c,d. Each opposite pair sees precisely the other ordered pair (reverse observation order can be absorbed into the rule). Fix the two guess-list functions U(b,d), V(b,d) for players a,c. For each fixed (a,c), put
Y_ac = {(b,d): a != b,d, c != b,d, a not in U(b,d), c not in V(b,d)}.
This is a bipartite graph on two copies of the palette with a and c omitted. A completion by rules for b,d, each of budget s, exists if and only if for every (a,c), Y_ac has a vertex cover consisting of at most s row vertices and at most s column vertices. Necessity follows directly from winning on every proper coloring missed by U,V. Sufficiency follows by independently choosing such row/column lists at each view (a,c) and defining the two remaining local rules to return them. No symmetry assumption. For q=8,s=2, enumerate the 15 (off-diagonal) or 21 (diagonal) row pairs, remove those rows, then take the two columns with largest residual degrees. This computes the exact minimum uncovered edge count at each view, including ties. Any column of degree >s must be chosen, and analogously for rows. The [Lean proof](../sims/C4CoverAgent11.lean) checks the literal arbitrary-list game and both completion directions and mandatory-column implication; all axiom reports are standard only.

## 2. Every regular group action of order eight is obstructed

Identify the palette with a group G of order 8. A regular-action strategy satisfies T_i(ga,gb)=gT_i(a,b) as sets for every g, where observations a,b are the two ordered neighbor colors and i is the vertex. Thus the entire rule is specified by normalized T_i(1,a^{-1}b). Illegal guesses (neighbor colors) can be removed. Each normalized view has six or seven legal colors, so we may pad to exactly two distinct legal guesses, equivariantly; a winning strategy remains winning. A normalized Boolean variable v_(i,b,c) represents membership of c in T_i(1,b), for b in G and c not in {1,b}. There are 4*(7+7*6)=196 variables. For each view impose at most two via all negative triple clauses, and at least two via all positive clauses omitting one legal variable. Each proper cycle coloring x with x_0=1 contributes the clause OR over i of v_(i,x_(i-1)^(-1)x_(i+1),x_(i-1)^(-1)x_i). There are 301 such colorings (2408/8); regular equivariance means they suffice for all proper colorings. These clauses express the normalized winning condition exactly. The group F_2^3 has the additional safe symmetry break T_0(1,1)={1,2} in XOR integer notation with identity 0: any pair of distinct nonzero vectors is linearly independent and can be sent to these two vectors by an invertible linear map. No other group has extra units.

The five isomorphism types of groups of order eight are C8, C2^3, C4 x C2, D8 (order 8), Q8. The generator [c4_regular_agent11.py](../sims/c4_regular_agent11.py) explicitly uses their multiplication laws, with identity integer 0, verifies associativity, identity and inverses, and exhausts all proper normalized colorings. Every regular action is identified with a left regular action by choosing one palette point as the identity. Thus these five cases cover all regular palette groups, not all strategies.

CaDiCaL from Lean 4.36.0-rc2 produced LRAT UNSAT proofs for all five. The separate Lean executable checker [C4CheckLRATAgent11.lean](../sims/C4CheckLRATAgent11.lean) parsed each DIMACS file and ran Std.Tactic.BVDecide.LRAT.check; each returned true. The theorem check_sound itself is kernel-proved with only propext, Classical.choice, Quot.sound. The *large concrete checker evaluations* were executed, not reduced in the kernel; the mathematical game-to-CNF equivalence above is an analytic proof, not a fully kernel-formalized correspondence. The certificates can be regenerated; large proof files are intentionally not committed.

| Group | Clauses | LRAT actions | SHA256 of exact CNF |
|---|---:|---:|---|
| C8 | 1197 | 316572 | 9a2e60568f0d7a99ec5f9119340d49e4eab341c791f53809105c33b96b00a599 |
| C2^3 | 1199 | 45823 | 8d3008eb9dadf706d6cebcda9a2d46c8b2adf1d22d2b2f8e4f65725e725f6c6b |
| C4 x C2 | 1197 | 466393 | f55d094e371da0e4813d6be03553af191234ca21a6bcbd22285adf67aa290464 |
| D8 | 1197 | 478970 | 1f4bc1cc5543baf723ce40dd103d1c9c24303df02a0715391247b478cf6bac98 |
| Q8 | 1197 | 397583 | a55459fa541ef45d8729be0a93d21e91bb5799ea01844737a04b1b091edd4e6e |

From sims, with the supplied Lean 4.36.0-rc2 bin on PATH:

    lean C4CoverAgent11.lean
    for m in c8 xor c4c2 d8 q8; do
      python3 c4_regular_agent11.py "$m" "/tmp/$m.cnf"
      cadical --unsat --lrat=true --binary=false --checkproof=3 "/tmp/$m.cnf" "/tmp/$m.lrat"
      test $? -eq 20 || exit 1
      lean --run C4CheckLRATAgent11.lean "/tmp/$m.cnf" "/tmp/$m.lrat" || exit 1
    done

Proof sizes/action counts can vary with solver build; accepted exact CNF certificate is the criterion.

## 3. Unrestricted search and safe symmetry break

Mode 0 of the generator produces the unrestricted 1568-variable formula. Padding is safe independently at all local views. It includes a further sound symmetry break: consider all 56 proper assignments x0=x2=a, x1=x3=b, a!=b. In each of the 16 equal-neighbor views (eight for each side), the union of the two opposite rules has size at most four. The sum of union sizes must be at least 56. Thus at least one such view has union size four, with disjoint two-guess sets. Rotate the cycle if necessary to put it on vertices 0,2, then relabel the palette to make its observed color 0 and the two guess sets {1,2} and {3,4}. This loses no winning strategy. No unrestricted UNSAT certificate or winning eight-color table is asserted. Heuristic search and solver timeouts do not prove nonexistence.

## Scope

This is a finite symmetry barrier and a reusable exact arbitrary-rule reduction, not a new complete original. An independent nonauthor should reconstruct the group-action encoding, check the XOR and unrestricted symmetry breaks, regenerate the five exact formulas and replay the proof checkers. Source context remains Adriaensen et al., arXiv:2603.04909v4, Section 7; direct priority for these companions is not established.
