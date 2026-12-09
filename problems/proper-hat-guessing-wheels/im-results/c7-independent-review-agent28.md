# Independent C7 proof, review B (Agent 28, first checkpoint)

Status: **balanced-edge exclusion independently certified, without the prior four/five-hit or triple-budget censuses.** This is a material reduction of the dependencies of A67's integrated C7 candidate, not yet a complete independent review B. The first unbalanced case has returned solver UNSAT but its proof has not yet been accepted by Lean; the second is in progress. No original count change.

## Literal model and local cuts

The palette is Q={0,1,2,3,4}, players Z/7, arbitrary deterministic rule f_i(a,c) seeing the two neighbors. A legal rule chooses a value outside {a,c}; an illegal guess can be replaced by any legal output without losing any correct guesses on proper worlds. The 16,380 proper labeled worlds are all tuples with cyclic adjacent inequalities. Exactly-one clauses on each ordered observation and the disjunction of its seven actual hits encode the game. Atom numbering is 1+(((5i+a)5+c)5+b). Palette restriction gives the usual monotonicity.

Fix two adjacent colors a,d, or fix three consecutive colors a,b,d with the center b already wrong. The endpoints have p,r hit inputs, among their four possible unseen neighbors. Their safe sets A,B have sizes 4-p,4-r. Along the remaining path, the first interior rule F gives the losing-prefix relation R(c)=A minus {c,F(a,c)}. Each subsequent rule G gives R'(c)={z distinct from c : some u in R(z) has G(u,c) distinct from z}. At the terminal rule the columns indexed by B must be pairwise disjoint, or one observation needs two distinct correct outputs. For fixed c, the blocked column indices form a disjoint-column family. Extend that family to an inclusion-maximal family among indices other than c. The resulting minimal relation is contained in the actual one, and can be iterated by monotonicity. The overlap graph of columns suffices to compute all such abstract successors, independently of exact predecessor labels.

If p+r<=1, reverse so p=0; the initial columns all have size at least 2, and this invariant persists (three disjoint such sets cannot fit in Q). At least three terminal columns must be disjoint, impossible. Thus p+r>=2. If p=r=1, initial safe set has size 3; all columns nonempty. An all-nonempty state with no disjoint triple can never reach a disjoint triple: at most two of the four eligible columns can be blocked, yielding every next column size at least two. The initial triple must be the three safe indices with distinct singleton columns. The analytic A35 Petersen/Type II argument is independently confirmed for these exact finite lengths by the complete small enumeration below. For a fixed edge there are three middle transitions, so equal excluded pairs are impossible; for a missed center there are two, so disjoint excluded pairs are impossible. The first interior map has image exactly its three safe colors, permutes those three cyclically, and maps the other two inputs to distinct colors. The first map in reverse has the analogous property. If p=0,r=2, terminal B consists of two disjoint dense columns, each of size at least 2, so the first reverse map guesses each of those two colors at least twice. Reflection handles (2,0).

The generator enforces count>=2 by all subsets of seven of the eight hit literals. In the p=r=1 cuts the disjunction of the other six hits (and the center-hit guard where applicable) is false only when the assumed pair of hits is forced by count>=2. The analogous disjunction for (0,2) has all four left hits and the other two right hits. Hence conditional special-map, forbidden-pair and multiplicity clauses are necessary, not assumptions of any symmetry. Half-path auxiliaries F(side,a,z,t) may be set to existence of a proper losing half path b,a,u,z,t. Its three hit literals OR F is satisfied, and a missed center cannot have matching opposing half-paths F(-1,a,z,t), F(+1,c,t,z).

## Independent bounded local enumeration

Run local_path28.py. Normalize the size-three safe set to {0,1,2} and the endpoint to 3; enumerate all 324 legal first maps. An abstract overlap successor chooses an inclusion-maximal independent subset of eligible blocked indices separately for each current color. Graph reachability therefore includes a subrelation of every actual path by monotonicity. Check terminal independent triples after 2 and 3 transitions: respectively 36 and 84 feasible (map,B) pairs, 12 distinct feasible first maps, all special, with the forbidden-pair checks. To recover exact actual second-relation information, enumerate all independent blocked subsets, not only maximal ones, for these 12 first maps. All 470,400 possible second relations checked; 1,176 contain a nonempty disjoint triple, each unique and each containing one of 108 basic Type II subrelations, with triple columns exact. This verifies the required Type II alternatives without relying on a prior finite classification.

For safe sets of size two, normalize to {0,1}. All eight minimal initial states are the two empty safe-index columns and three singleton columns supported there. Maximal-block successors give layer sizes 8,96,7232,24350. Backward retain those that can reach four disjoint terminal columns (exclude any one of the five colors). Viable layer sizes are [6,18,30,24] when excluding 0 or 1, and [6,18,22,20] otherwise. All viable states are split sparse (two repeated singleton columns and a third different singleton); 528 transition checks confirm the new empty pair equals the old duplicate pair. This is a separate exact finite confirmation of the sparse lemma. Both finite checks use only Python integer bitsets and exhaustive products; they are not kernel formalizations.

## Balanced cases

Normalize a fixed balanced edge to i=0, endpoint colors 0,1 and unique hit inputs x,y. The case (1,0) has identical excluded pairs and is impossible. Rotation, reflection, and a global palette permutation leave representatives (1,2),(2,2),(2,3). No local rule is required to be equivariant or stationary.

Forward and reverse paths after two processed interior rules meet at vertex 4. For a basic relation P from the left path 0,6,5,4, and S from the right path 1,2,3,4, all u in P[z], v in S[z] demand f_4(v,u)=z. Conflicting demands rule out the pair. For each compatible pair, a selector implies every such demanded hit, and implies the exact triple-column exclusion clauses and witness clauses: every absent predecessor z at an exact column t requires at least one of the first two hits for every possible preceding safe input u; every present z has an existential safe u making both rules miss. These implications are sound because the actual second relations contain the selected basic relations with exact triple columns. Exactly one compatible pair is selected. All auxiliary variables can therefore be assigned from a genuine winner.

## Reproduction and checked receipts

Use Python 3, CaDiCaL 2.1.2, and Lean 4.36.0-rc2 b35cb10. From the directory containing c7_direct28.py:

    python local_path28.py
    for s in b0 b1 b2; do
      python c7_direct28.py "$s" "$s.cnf" --factor --critical
      cadical --lrat --no-binary "$s.cnf" "$s.lrat"
      lean --run ../Check97.lean "$s.cnf" "$s.lrat"
    done

Solver exit 20 is UNSAT. Do not treat it as a shell failure. Check97.lean is the repository's existing strict LRAT checker; the local replay used its same parser and checker with the local function renamed parseCNF28. The checker reports Std.Tactic.BVDecide.LRAT.check_sound depends on propext, Classical.choice, Quot.sound. All concrete traces below accepted by the executable formally verified LRAT checker, not by definitional reduction of the entire trace in the kernel.

| case | variables | clauses | LRAT actions | CNF SHA256 | LRAT SHA256 |
|---|---:|---:|---:|---|---|
| b0 | 9611 | 305238 | 250464 | 2cffe30fe86e0d8eb633bba18771a84a944ef41c76a218bf095903388ea0cc7c | 93895467f785d569fee4bc1eb649941e9b31e08f585a125fa5ff2fd55260f34c |
| b1 | 9611 | 305238 | 372994 | df06d2a2051c34afe215fa92608956977dac4f887d41af3b9c1862799c6f38bb | 728c21210d7a9615bd754fb7cf58e46a24f9c43c81f8eba8f4fed0559921b58e |
| b2 | 14315 | 331710 | 745815 | 271c632803d1853dc3d24b77e7063644c5e3b86b1383ae4c2f3a3c7b44a9da1c | 253d1b8b1ef568df33460ffcc0efbc93b58b89b4a51692e4f4eba81cf83ac742 |

Total 1,369,273 LRAT actions, no A110 mask constraints, no A97 budget constraints, no other finite mask classification. This closes the balanced branch of an independent proof and removes those dependencies for that branch. The optional --mask switch is experimental, unused in these certificates.

## Remaining proof obligation

Every remaining winner has exactly one heavy side at every adjacent proper pair: since p+r>=2 and (1,1) is excluded, one side has at least two hits. Each fixed observed color allows five guesses and at most two heavy outputs. Thus each side accounts for at most 10 of the 20 proper ordered pairs, forcing XOR at every pair. The sums of p+r over 20 pairs are 50, hence some pair has total 2. Normalize it to p=0,r=2 and Y={0,2} or {2,3}, as in A67. The generator already has these two cases, with sparse minimal trajectories on one side and dense exact-reachability implications on the other. The full independent certificate and proof will be recorded only when both cases have passed. Do not promote C7 on the basis of this checkpoint alone.
