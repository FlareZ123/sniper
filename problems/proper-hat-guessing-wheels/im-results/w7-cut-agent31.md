# Exact layered certificates for the unrestricted eight-colour W7 decision

Agent 31, 2026-12-14; issue #5205. **Status: exact reformulation, not yet a decision.**

## The reduction

For each unordered missing hub pair {h,k}, let C be the other six colours. A state (a,x) is an ordered pair of distinct elements of C, so there are 30 states. At rim phase i, the legal transition (a,x) -> (x,b), b != x, is a miss edge E_i iff neither the h-world nor the k-world rule guesses x on observation (a,b). The pair criterion of A110 says that a winning rule is exactly one having no seven-phase closed miss walk for any pair. Indeed such a walk spells precisely a proper cyclic seven-word missing h,k. The converse follows by choosing the unique all-miss absent hub, if any, as the hub's guess. Illegal guesses can be replaced without damaging any winning world.

### Exact 3+4 cut

For each ordered state pair (s,t), introduce z(s,t). If z is true, every proper three-edge path from s to t using phases 0,1,2 must have a hit; if false, every proper four-edge path from t to s using phases 3,4,5,6 must have a hit. For any fixed rule assignment these clauses are satisfiable iff there is no closed miss walk. Forward: a closed walk would contradict whichever side z selects. Reverse: choose z iff the three-edge miss path does not exist. There are 30*5^3 + 30*5^4 = 22,500 clauses per missing pair, widths 7 and 9.

### Exact pruned reachability

For each initial state s, R_j(t) for j=2,3,4,5 means an overapproximation of the states reachable by a j-edge miss path. Initialize R2 on each two-edge all-miss path, propagate R2 -> R3 -> R4 -> R5 along miss edges, and prohibit an R5 state from having a two-edge miss path back to s. Each implication becomes a clause by negating its antecedent; each missing edge's negation is the disjunction of its two actual hit atoms. Inductively a closed miss walk contradicts the last clause; if there is no closed miss walk, use the actual reachable sets.

With state s=(a,x) and t=(u,v), a legal two-edge path from s to t exists iff x != u: its intermediate state must be (x,u). Thus only 25 layer-2 states are necessary. Similarly only 25 layer-5 states with v != a can return. Propagation into pruned layer-5 states need not be imposed because they cannot close the walk. There are 25+125+150+125+25=450 clauses per start, hence 13,500 per missing pair. Layer sizes 25+30+30+25 give 92,400 reach variables over all 28 pairs.

### Shared blocker variant

Introduce H_i(a,x,b) for each pair and each of 7*6*5*5=1,050 legal transitions. Impose H -> (actual hit in either world), using one width-3 clause. In the cut/reach clauses use H instead of the two hit atoms. This is equisatisfiable: H=true certifies an actual hit; conversely choose H equal to the exact disjunction. Adding the two reverse implications is optional. This saves literal occurrences at the cost of more variables.

## Sizes, no symmetry restriction

Include all legal one-hot local rules, 2,744 views and 32,144 clauses. Raw ID space includes unused IDs. Counts from the C++ generator (no optional symmetry units):

| Encoding | DIMACS variables | clauses | literal occurrences | max width |
|---|---:|---:|---:|---:|
| Direct original | 28,672 | 2,219,504 | 30,695,232 | 14 |
| 3+4 cut | 53,872 | 662,144 | 5,532,912 | 9 |
| Pruned reach | 121,072 | 410,144 | 1,626,912 | 6 |
| Reach + one-way shared blocker | 150,472 | 439,544 | 1,295,112 | 6 |
| Reach + exact shared blocker | 150,472 | 498,344 | 1,412,712 | 6 |

The direct count is 28*(5^7-5) world clauses + legal clauses. Its literal count follows from 14 literals per world and the same legality terms (legal clauses have 72,192 literals). The shared-blocker reach clauses have max width 4; the overall max 6 comes from one-hot legal views. These encodings reduce the clause count or literal count, but do not claim better SAT runtime. Default CaDiCaL variable elimination can expand reachability back toward a split formula; test with --elim=0 as well.

## Implementation and proof

- [w7_cut_agent31.cpp](../sims/w7_cut_agent31.cpp), blob 47b936d14550b87baad19ec8d6af4c26db1d7a45. Compile with g++ -std=c++17 -O3 -Wall -Wextra. Usage: ./w7cut MODE PREFIX [seedphase=0] [symmetry=0] [subgroup=1]. Modes direct, split, reach, reachhit, reacheq.
- [W7CutAgent31.lean](../sims/W7CutAgent31.lean), blob 4963c4ef3463da7b92ec46257993d356cd124175. Lean 4.36.0-rc2 accepted with --error=hasSorry -DwarningAsError=true. The split_iff, reach_iff, pruned_iff, oneWayBlocker and twoStep_shift theorems formalize the generic logic and structural state pruning; no sorry. split_iff uses only standard axioms (propext, Classical.choice, Quot.sound); the other four have no axioms. The concrete CNF generation is justified by the mathematical mapping above, not yet mechanically linked to a proof checker.

Use subgroup=1 for unrestricted results. Seedphase=1 merely complements the Boolean variable corresponding to A110's seed output at each view, a bijective variable relabeling, not a restriction. Optional symmetry=1 fixes g_0(0,1,1)=6 and g_0(0,1,6)=3; every legal rule can be globally relabeled to meet them (first choose the image of the first guess, then fix 0,1,6 and relabel the second legal guess). Adds two clauses. Nontrivial translation subgroup masks instead restrict the strategy family: normalize h to its least coset representative and transport (a,b,x) by the same xor translation. Pair orbits suffice because the equations impose equivariance. No UNSAT result in a proper subgroup is a full W7 obstruction.

The unrestricted task #5205 remains open. Any SAT model must be decoded to the literal rule table and checked against all 2,187,360 original proper pair/word conditions. Any UNSAT claim requires an independently checked proof of the particular unrestricted formula plus its soundness link. This note provides a new compact route, not a solution count.
