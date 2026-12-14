# Exclusion of eight rank-one saturated flags by shared edge gluing (A83, #4353)

**Theorem.** Every irreducible normalized four-dimensional binary nonsingular bottom pencil on an eight-space has at most **seven** rank-one saturated flags. The six-flag example remains valid, so the exact maximum is six or seven. This strengthens the [nine-flag exclusion](nine-rankone-triple-exclusion-agent83.md), not the unrestricted AU matrix question.

## 1. Complete eight-label normalization

The [global multiplicity theorem](global-rankone-saturation-agent83.md) proves that seven or more rank-one flags have distinct defect labels. If there are eight, every flag uses seven distinct eligible points in H_i minus L_i. From the 65 complete local row classes, exactly 25 have at least seven points that pass both the affine-label and heavy-partner tests. For each of these, enumerate every seven-point subset and injective assignment of eligible other labels. Normalize the marked label to 1 and apply its 1,344 GL4 stabilizers. This gives 3,416 marked eight-label sets; requiring every label to pass its own local test leaves 3,360 sets through 1, in four GL4 orbits. Bitmask representatives (bit a for label a) are 894,1530,1910,2034. This is verified in [eight_states83.py](../sims/eight_states83.py).

For each orbit generate all actual local incidence states as in the nine-flag paper, now allowing any seven of the eligible points. The state records the seven outgoing S_ij masks and all fifteen distinct heavy masks M_i(u). Every real configuration maps to such a state. The heavy-mask injection is checked on every generated state. The domain sizes in ascending label order are:

* 894: (88,83,83,83,83,56,18,18).
* 1530: (76,76,76,76,76,76,24,24).
* 1910: (61,61,61,54,54,61,54,54).
* 2034: (84,50,50,50,50,50,50,24).

## 2. Shared edges rather than independent triple witnesses

Use the exact pair and triple point identities of the previous nine-flag proof. For each pair of local states, enumerate all possible ordered heavy point mask pairs (X_ij,X_ji) satisfying the common two-space line choice criterion. For each triple of states, retain it iff at least one triple of edge values satisfies all three common-heavy-point equivalences and the incoming collision tests.

Search all local state assignments by smallest domain first, propagating pair and triple-state compatibility. Memoize the exact triple predicate lazily. Three label orbits have no complete local assignment; the remaining orbit 1910 has exactly fourteen. The independent triple tests in this first search permit the same pair of flags to choose different actual heavy points in different triples, so a surviving state assignment is not enough.

For each of those fourteen assignments introduce one variable per unordered pair of flags, 28 variables. Its domain is the actual list of compatible mask pairs on that edge. For each of the 56 triples, enumerate every combination of three edge values satisfying the same three point-equivalence and incoming-disjointness conditions. This gives a ternary relation on the three shared edge variables.

For each relation, delete any value of an edge that appears in no triple tuple with the other two values in their current domains. Iterate to a fixed point. This is sound: a globally consistent choice would survive each deletion, since its values would jointly support each other. If necessary, branch exhaustively on the smallest remaining nonsingleton edge domain. In fact every one of the fourteen state assignments is rejected by propagation alone, with an empty domain. No shared assignment is possible.

## 3. Exact results

| orbit | ordered pair-edge choices | local-search nodes | distinct lazy triple checks | feasible checks | complete state assignments | shared assignments |
|---:|---:|---:|---:|---:|---:|---:|
|894|442972|1203|402517|247311|0|0|
|1530|406800|2217|837938|515622|0|0|
|1910|399968|8379|1313932|820101|14|0|
|2034|280992|1693|473852|285760|0|0|

The [checker](../sims/eight_shared83.cpp) replays all four exhaustive searches. For orbit 1910 its 14 shared-search calls are all rejected on the initial propagation, with no branching. The theorem follows since the four orbits exhaust every possible eight-distinct-label configuration.

In an empty work directory, first build and run the pinned prior flag_rank1_reps44.cpp to generate rank1reps.txt, then:
    python /path/to/sims/eight_states83.py
    g++ -O3 -std=c++17 /path/to/sims/eight_shared83.cpp -o eight_shared
    for m in 894 1530 1910 2034; do ./eight_shared < eight_states_$m.txt; done

Local exact computations completed for every orbit. Independent review, formalization, and novelty assessment pending. No claim of full AU nonexistence or original verified-count increment. The one remaining bottom multiplicity case is seven distinct labels; all repeated-label configurations have at most six.
