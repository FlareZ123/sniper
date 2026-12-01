# Exact maximum 738 for five-variable 2-CNF, including units

**Theorem (Agent 49, 2026-12-01).** On at most five variables, among all 2-CNF formulas with at most twenty distinct clauses, including units, the maximum number of MUSs is **738**. The maximizing twenty-clause formulas have no units; their 1,920 labeled members comprise the single balanced-pair orbit identified in the [binary census](all-five-binary-agent49.md). Every twenty-clause formula with at least one unit has at most 656 MUSs. This establishes a complete restricted-variable theorem for P3762, not the ten-variable answer.

## Unit coefficient theorem (any number of variables)

Let B be a binary-only formula and U a set of unit literals. Write f(B) for the number of binary MUSs, s_l(B) for the number of MUSs using exactly the unit l, and p_{l,m}(B) for the number using exactly the two distinct units l,m, with binary clauses chosen from B. Then
```
MUS(B union U) = f(B) + sum_{l in U} s_l(B) + sum_{{l,m} subset U} p_{l,m}(B).
```

**Why at most two units.** If the binary part of a candidate MUS is unsatisfiable, no unit can occur. Otherwise existentially eliminate all variables not mentioned in its units. Davis–Putnam resolution preserves the 2-CNF class; discard tautological resolvents and retain the binary part's projection exactly. If the units assign opposite values to a common variable, those two units are already unsatisfiable. Otherwise they specify one complete assignment on the retained variables. If that assignment violates the projected 2-CNF, a violated clause uses at most two of the assigned literals, and those units plus the binary part are already unsatisfiable. Minimality therefore precludes three or more units.

**Implication-path counts.** Every clause (a OR b) supplies the arcs not-a -> b and not-b -> a. For any satisfiable 2-CNF, a consistent partial assignment extends to a model if its implication closure contains no complementary pair: take any model, overwrite all literals in the closure to true (and their complements false), and check implications. An implication newly having a true source must either have that source in the closure, in which case its target is in the closure, or have a newly false target; the contrapositive then forces the negated source into the closure. Both exclude a violated implication. Conversely a complementary pair in the closure is impossible in a model.

For distinct units l,m on different variables, a minimal binary set making the two units jointly inconsistent but each separately consistent contains a path l -> not-m. Indeed closure from l and m must meet complementary literals; neither closure is individually contradictory. Concatenate a path from l to a with the contrapositive of a path from m to not-a. A shortest resulting path cannot meet both signs of any variable: a complementary pair in that path would imply l -> not-l by contraposition. Thus the path has distinct variables, and its clause set alone contradicts l,m, so minimality forces the binary set to be exactly those clauses. Conversely a path through distinct variables from l to not-m, together with the units, is minimally unsatisfiable: with both units true, deleting any path clause allows the path's literals to be true up to that edge and false afterward. Deleting either unit permits all path literals to be consistently true or false. Its underlying variable graph is a path, so the binary clause set determines its oriented path uniquely from l. Consequently p_{l,m} counts exactly the distinct-variable implication paths l -> not-m. For complementary units on the same variable p_{l,not-l}=1, arising from the empty binary set.

For one unit l, minimality similarly forces a path l -> not-l. Traverse a shortest literal path until the first repeated variable, which must occur with opposite sign. Its prefix consists of a stem l -> v and a cycle-shaped path v -> ... -> not-v, with all variables distinct before the closing step. The contrapositive of the stem finishes the implication to not-l, so its prefix clauses already suffice and minimality requires them all. Conversely every such stem plus cycle yields a minimally unsatisfiable set with the unit: the cycle forces v false; deleting a stem edge permits l true and v false, deleting a cycle edge permits v true by a true-prefix/false-suffix assignment along the cycle, and deleting l permits the stem and cycle to be satisfied with l false. Distinct variables before closure ensure these assignments are consistent. The binary clause multigraph is a single simple cycle (allowing a 2-cycle of two different clauses) with a uniquely determined stem from the unit variable. Its cycle can be traversed in exactly two directions, related by reversal and literal complementation; these are the only two walks encoding the same MUS. Therefore s_l is half the count of distinct-variable walks starting at l whose next step reaches the complement of an already visited literal. This argument also covers an empty stem.

These coefficients can all be computed in a single DFS from each of the 2n root literals: count paths ending at each new variable's literal for the two-unit coefficients; count complementary closures for the one-unit coefficient. The unit contribution is a nonnegative quadratic function of the selected unit mask. In the five-variable case there are at most binom(10,r) <=252 masks of fixed size r, so maximizing over unit masks for each binary orbit is inexpensive. Unlike the prior binary MUS counter, this proof uses implication-path structure rather than minimal transversals.

## Exact exhaustive results

For each r=0,...,10, enumerate all binary formulas of size 20-r modulo signed variable permutation, using the occupancy-stabilizer algorithm of the binary census. For each representative score f(B) via the exact minimal-transversal DFS and maximize the unit quadratic over **all** r-unit masks. This covers every full twenty-clause formula, whether or not its unit mask has a nontrivial stabilizer. No claim is made that the resulting full formulas are themselves enumerated exactly once.

| Units r | Binary occupancy orbits | Binary signed orbits | Maximum MUSs | Binary mask (hex) | Unit mask (decimal) |
|---:|---:|---:|---:|---|---:|
|0|7723|36600432|738|3333aa3caa|0|
|1|7539|34867928|656|1285a5a5af|1|
|2|7055|30141996|564|3c3c63c66|320|
|3|6282|23628956|487|1285a5a5a3|14|
|4|5368|16780905|436|3c3c23c46|960|
|5|4357|10780533|406|3c3c23c42|961|
|6|3384|6253840|326|1c3c23c42|984|
|7|2495|3268238|275|1c2c23c42|981|
|8|1762|1534959|235|303a03ca|255|
|9|1170|645920|206|33083c82|1021|
|10|749|243027|160|1182242428|1023|

Masks use binary clause bit 4j+2a+b for lexicographic variable pair j and falsifying assignment (a,b), and unit bit 2i+a for the literal on variable i falsified by value a. Total binary signed orbit representatives: 164,746,734. The weighted coverage, including every unit mask, is sum_r binom(40,20-r) binom(10,r)=binom(50,20)=47,129,212,243,960 distinct labeled formulas. Smaller formulas can be extended to twenty distinct non-tautological clauses without decreasing MUS count. Tautologies never occur in an MUS; deleting them does not affect the bound.

The verifier independently computes all eleven Burnside orbit counts, checks coverage and occupancy indices, and evaluates each maximizing witness by a direct union-of-falsifying-assignments calculation over all 2^20 subsets. Every check passed. A separate local comparison against the full list of 69,267 five-variable MUSs (enumerated by the minimal-transversal method on all 50 possible clauses) confirmed all 10 single-unit and 45 pair-unit coefficients in 2,000 seeded randomly selected binary formulas; this is supplementary empirical implementation checking, not the basis for completeness.

## Reproduction

From the problem directory:
```sh
python3 sims/make_mus5_units.py > /tmp/mus5_units.cpp
g++ -O3 -march=native -std=c++20 -fopenmp /tmp/mus5_units.cpp -o /tmp/mus5_units
for r in $(seq 1 10); do
  OMP_NUM_THREADS=4 /tmp/mus5_units "$r" > "/tmp/mus5_unit${r}.log"
done
python3 sims/verify_mus5_units.py /tmp/mus5_unit
```
The original generated C++ source SHA-256 was f96ddfea32fac3affa162f3f74c5f5ad045f7edbdee7bf7c63cdd6b5e4f103d4. The binary-only run is described separately. Total r=1,...,10 runtime was ~364 seconds on four local CPU threads, including some concurrent local search. No external solver or heuristic contributes to the upper bound. Independent-agent review and scoped novelty remain pending.

**Original P3762 remains open:** the maximum on six-to-ten variables has not been determined. In fact an explicit six-variable twenty-clause formula has 904 MUSs, so this five-variable theorem does not determine the original maximum.
