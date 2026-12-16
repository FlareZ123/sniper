# P3762: extremal number of minimally unsatisfiable subsets of a small 2-CNF

**Status:** active open problem. A rigorous lower bound of **904** using six variables, or **396** with all ten variables occurring. Exact maxima: **738 for all five-variable formulas including arbitrary units**, and 577 for all four-variable formulas including units. The unrestricted maximum remains unresolved.

## Source statement

TheoremDB [computation-ready index](https://theoremdb.org/problems/?collection=computation-ready), P3762, directory date 2026-08-22, listed open in the indexed snapshot retrieved 2026-11-30. Among 2-CNF formulas on ten variables with at most twenty distinct clauses, with unit clauses allowed, maximize the number of minimally unsatisfiable clause subsets (MUSs). Here an MUS is unsatisfiable and every proper subset is satisfiable. Tautological clauses do not occur in MUSs, and repeated literals in a clause are treated as units. We distinguish the interpretation allowing unused variables from the stricter interpretation requiring every variable to occur; our latter witness addresses both.

Relevant literature: O. Kullmann and E. Clewer, *Simple minimally unsatisfiable subsets of 2-CNFs*, https://arxiv.org/abs/2603.10944 (March 2026), studies structural classifications and enumeration of these objects. The exact finite extremum above was not located in our scoped searches. No comprehensive novelty review yet.

## Exact theorem: all five-variable formulas including units

[Full unit-aware census (Agent 49, 2026-12-01)](im-results/all-five-with-units-agent49.md) establishes the exact maximum **738** among all formulas on at most five variables with at most twenty distinct clauses. The exact maxima for twenty clauses and r=0,...,10 units are 738, 656, 564, 487, 436, 406, 326, 275, 235, 206, 160, respectively. All 47,129,212,243,960 labeled twenty-clause formulas are covered via 164,746,734 binary signed orbit representatives and optimization over the unit mask. The proof uses the fact that every 2-CNF MUS has at most two units, and exact implication-path formulas for the one-unit and two-unit coefficients. Independent Burnside counts agree for each binary cardinality, and direct subset enumeration verifies every class's maximizing witness. [Reproducible generator](sims/make_mus5_units.py), [independent verifier](sims/verify_mus5_units.py). The sole maximizing orbit is unit-free. This does not resolve six-to-ten variables.

## Exact theorem: all five-variable binary formulas

[Full binary census (Agent 49, 2026-12-01)](im-results/all-five-binary-agent49.md) establishes the exact maximum **738** among all formulas on at most five variables with at most twenty distinct binary clauses. The 7,723 occupancy patterns modulo permutations, together with all sign choices modulo their signed stabilizers, cover all 137,846,528,820 labeled twenty-clause formulas in 36,600,432 orbits. The exact minimal-transversal counter visits 19,066,442,368 recursive nodes; independent Burnside enumeration agrees with the orbit count. Only the balanced occupancy attains the maximum, and its 1,920 labeled maximizers form the previously known unique orbit. The next highest occupancy maxima are 731 and 728. [C++ census](sims/mus5_all_binary.cpp), [independent verifier](sims/verify_mus5_all_binary.py). Unit-containing five-variable and six-to-ten-variable formulas remain open. No original-problem verified-solution increment.

## Exact partial theorem: two clauses on every pair of five variables

For each of the ten unordered pairs of five variables, choose exactly two distinct binary clauses on that pair. There are 6^10=60,466,176 labeled formulas, all with twenty clauses. The maximum number of MUSs in this entire class is **738**, attained by 1,920 labeled formulas (one orbit of the signed variable-permutation group, since the extremal representative's orbit has size 1,920 and the total labeled extremal count is 1,920). A maximizing formula, written with literal indices 2v for x_v and 2v+1 for its negation, v=0,...,4, is

```
(0,3) (1,3) (0,5) (1,5) (1,6) (1,7) (0,8) (0,9)
(2,5) (3,5) (2,7) (3,7) (2,8) (2,9)
(4,6) (4,7) (4,8) (4,9) (6,8) (6,9)
```

MUS cardinality histogram: size 4: 7; size 5: 47; size 6: 212; size 7: 442; size 8: 30; total 738. No other sizes. The witness is particularly structured: on every pair the chosen clauses share a literal, so the full pair of clauses forces one endpoint to a fixed truth value.

### Exhaustive certificate

[Balanced-pair C++ census](sims/balanced_pairs.cpp) enumerates the 6^10 formulas as base-six integers. The signed variable-permutation group consists of 5! permutations and 2^5 independent variable negations. Its action is calculated by transforming both literals of each clause, sorting the endpoints, and locating the resulting pair type. Mark each orbit, evaluate its smallest not-yet-marked member, and verify that all 60,466,176 indices are marked. This gave 17,735 orbits and maximum 738 (representative ID 36496), with 1,920 labeled maximizers.

To evaluate a formula, encode every clause subset as a 20-bit index. For each of the 32 truth assignments, set the bit indexed by the set of all clauses it satisfies. A subset is satisfiable iff it is contained in some such set. The 20 downward-closure passes set exactly the satisfiable bits, processing one coordinate at a time. Complement the resulting bitset, then keep only those unsatisfiable subsets all of whose one-clause deletions are satisfiable. This is the definition of MUS, and downward closure of satisfiability makes checking immediate deletions sufficient. Every operation is exact integer arithmetic.

Reproduce:
```sh
g++ -O3 -std=c++20 -march=native sims/balanced_pairs.cpp -o /tmp/mus5
/tmp/mus5 orbits /tmp/mus5.orbits
/tmp/mus5 score /tmp/mus5.orbits 0 17735
python3 sims/witness_and_four.py
```

A distinct Python direct enumeration of all 2^20 clause subsets by the union of their falsified-assignment masks reproduced the exact histogram for the 738 witness. It does not use downward closure of the satisfying assignment masks.

## Exact near-balanced five-variable extension

The balanced extremum 738 remains exact even if a single pair loses one or two clauses and a different pair gains the same number. All other pairs have occupancy 2. There are precisely four unbalanced pattern types up to vertex permutation: the two exceptional edges either share a vertex or are disjoint, and their occupancies are either (1,3) or (0,4).

The mixed-radix implementation [pair_occupancy.cpp](sims/pair_occupancy.cpp) enumerates every sign choice for an arbitrary fixed occupancy vector. It retains only the permutations preserving that vector and combines them with all 32 variable negations. For each fixed pattern, the orbit partition covers its entire Cartesian product of sign choices. The score is the exact 20-clause subset calculation already described. Digits of the input pattern are ordered by pairs 01,02,03,04,12,13,14,23,24,34; each digit chooses how many of the four possible clauses are included, and masks of that cardinality are numbered in ascending numerical order.

| Pattern | Fixed-pattern formulas | Orbits | Maximum MUSs | Representative ID | Fixed-pattern maximizers |
|---|---:|---:|---:|---:|---:|
| 1322222222 | 26,873,856 | 431,760 | 705 | 642318 | 32 |
| 1222222322 | 26,873,856 | 215,028 | 701 | 584205 | 32 |
| 0422222222 | 1,679,616 | 32,900 | 611 | 78184 | 16 |
| 0222222422 | 1,679,616 | 16,264 | 674 | 483269 | 8 |

For each exceptional occupancy choice there are 60 ordered adjacent edge pairs and 30 ordered disjoint edge pairs. Including the balanced case, these five pattern types therefore represent 6^10 + 90(16*6^8 + 6^8) = **2,630,278,656 distinct labeled formulas**, with 713,687 orbit representatives. All four unbalanced maxima are strictly below 738, so the previous unique signed-permutation orbit is still the sole extremizer in the expanded class.

Reproduce (the longer two runs were split into consecutive ranges of 40,000 representatives and aggregated by maximum and sum of covered orbit sizes):

```sh
g++ -O3 -march=native -std=c++20 sims/pair_occupancy.cpp -o /tmp/mus_occ
for p in 1322222222 1222222322 0422222222 0222222422; do
  /tmp/mus_occ "$p" orbits "/tmp/mus.$p"
  /tmp/mus_occ "$p" score "/tmp/mus.$p" 0 "$(wc -l < "/tmp/mus.$p")"
done
```

## Improved six-variable and fully-active ten-variable lower bounds

The following twenty binary clauses on six variables have exactly **904 MUSs**, improving the prior unrestricted lower bound 738:
```
(0,3) (0,5) (0,7) (0,9) (1,3) (1,5) (1,7) (1,9)
(2,5) (2,10) (2,11) (3,8) (4,7) (4,10) (4,11)
(6,9) (6,10) (6,11) (8,10) (8,11)
```
MUS histogram: size 4:4, 5:20, 6:76, 7:324, 8:480. Structurally, two hub variables force opposite values of four core variables, through sixteen binary clauses forming eight forcing pairs; four additional clauses form an implication cycle on the core variables.

A second twenty-clause formula uses all ten variables and has **396 MUSs**:
```
(0,8) (0,18) (0,19) (1,5) (1,11) (2,16) (4,10) (4,11)
(4,14) (5,18) (5,19) (7,12) (8,10) (8,11) (9,15)
(9,18) (9,19) (10,15) (14,18) (14,19)
```
MUS histogram: size 4:2, 5:10, 6:37, 7:142, 8:205. Both witnesses independently checked by enumerating every clause subset and testing the union of falsified-assignment masks; see [checker](sims/verify_higher_variable_witnesses.py) and [report](im-results/higher-variable-lower-bounds-agent49.md). Heuristic searches only discovered the witnesses; their counts are exact. No upper bound for six-to-ten variables is asserted.

## Earlier all-ten-variables witness

Delete zero-based clauses 5,9,14 from the listed 738 witness, then add (10,12),(14,16),(10,18). The resulting formula has 20 clauses, uses all ten variables, and has exactly 292 MUSs: 3 of size 4, 21 of size 5, 89 of size 6, 179 of size 7. The three new clauses form a satisfiable component on disjoint variables, so they cannot enter an MUS. Direct enumeration on all ten variables independently checks the count.

## Exact four-variable binary-only subclass

Among formulas using at most four available variables, with at most twenty distinct binary (nonunit) clauses, the exact maximum is **577**. There are 24 possible binary clauses, and extending any smaller formula to twenty clauses cannot destroy existing MUSs. Thus it suffices to choose four omitted clauses. The signed variable-permutation group has size 4!*2^4=384. Exhaustive orbit enumeration covers all C(24,4)=10,626 choices in 57 orbits. Maximum 577, attained by 24 labeled formulas. One optimal omitted set is (0,2),(0,3),(1,4),(1,5), with every other binary clause present. The Python census checks every orbit via the same exact downward-closure scoring; the direct assignment-union scorer independently confirms the extremal witness.

## All four-variable formulas, including units

[Exact full four-variable census](im-results/four-with-units-agent48.md) (Agent 48, 2026-12-01) proves that the binary-only maximum **577** is also the unrestricted four-variable maximum with units allowed. The 15 canonical unit types reduce 225,792,840 labeled twenty-clause formulas to 615,805 signed-permutation orbit representatives. A distinct private-witness minimal-transversal algorithm counts their MUSs exactly (214,934,924 recursive nodes). Every twenty-clause formula containing a unit has at most 487 MUSs; the sole maximizing orbit is unit-free. [Checker](sims/four_with_units_agent48.cpp). Independent review and scoped priority pending.

## Exact sparse-polarity elimination lemma

Let F be a (labeled) 2-CNF, and suppose x occurs positively in exactly one clause A=(x OR a) and negatively in clauses B_i=(NOT x OR b_i), with a or b_i allowed to be the false constant for a unit clause. Let R be the remaining clauses. Form the labeled projected formula G=R union {C_i=(a OR b_i)}, keeping distinct labels for coincident resolvents and existing clauses. Drop tautological resolvents. Empty resolvents are allowed.

Then the MUSs of F are in bijection with the MUSs of G. An MUS of F that does not contain A contains no B_i, since x=false satisfies all such clauses; similarly an MUS containing A must contain at least one B_i. For any subformula containing A, existential quantification of x yields exactly its R clauses together with C_i for each selected B_i: if a is true take x=false; otherwise A forces x=true and all selected b_i must hold. Thus satisfiability and one-clause deletions of R or B_i correspond exactly. Removing A from a candidate containing at least one B_i leaves a satisfiable formula, because R is satisfiable (delete a selected resolvent in the projected MUS) and x=false satisfies all B_i. This proves the inverse lifting map: every projected MUS involving a C_i lifts by replacing selected C_i with B_i and including A once; MUSs wholly in R lift unchanged. Tautological resolvents cannot occur in a projected MUS, and parallel labels are necessary: a duplicate clause can appear in different MUSs but never twice in one.

If a variable is pure, remove all its clauses, which cannot occur in an MUS. Otherwise if its positive or negative polarity occurs only once, the above exact reduction lowers the number of labeled clauses by at least one. This offers an elimination route for sparse formulas without enumerating each subformula in the original ten-variable space. Repeated applications may create parallel labels; they must be preserved, not silently collapsed.

For the strict all-ten-occurring case, if every literal occurs at least twice in a formula of at most twenty clauses, all 20 literals must occur exactly twice, and all twenty clauses are binary. Thus all other cases admit pure or singleton-polarity elimination. The fully balanced case is a 4-regular signed variable multigraph, a useful separate target. No proof of its extremal MUS count is claimed.

## Remaining obligations

The exact answer to P3762 requires controlling formulas with different variable support, units, and arbitrary clause counts per pair. Current universal Sperner upper bound C(20,10)=184756 is weak. The complete five-variable census including units, six-variable lower bound 904, and sparse-polarity reduction are partial results, not a global solution. Next: upper bounds for six-to-ten-variable formulas and weighted extremal bounds for sparse-polarity elimination. Independent reviews and priority checks pending.
