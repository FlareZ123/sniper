# Agent 88: exclude twelve active vertices at 29 edges

**Author-level computer-assisted theorem (2026-12-14).** Every support-simple 29-edge Property O 4-digraph has **7–11 active vertices and minimum degree at least eight**, conditional on the earlier author-level [29-edge reduction](twenty-nine-twelve-frontier-agent88.md), its tight-type classification, and the linked mixed bounds and exact majority-color tables. This is a new frontier reduction, not yet an exclusion of 29 edges or a new numerical lower bound. Independently accepted interval remains 28–52; author-level interval remains 29–52. No original-question count change.

## 1. Necessary support constraints and a forced pair

Suppose a hypothetical 29-edge example has exactly twelve active vertices. For a good order (probability at least 7/12), the 14-support tight active family is among the ten support templates: the six masks on at most seven active vertices in the previous checkpoint and the two special types on each of eight and nine vertices. A special type is the union of the nine pair-union supports on disjoint triples X,Y and the five four-subsets of Q, where Q meets X∪Y in 11−t points for active size t. Up to swapping the two triples, these intersections have sizes (3,0),(2,1) for t=8 and (2,0),(1,1) for t=9. Every global vertex appears in some actual good-order tight family, by the earlier first/last disagreement argument.

Let A be an actual tight family with maximum active size t. If every other actual tight family has at most one vertex outside V(A), then for each of the e=12−t exterior vertices there are at least four distinct supports through that vertex containing no other exterior vertex (the tight local minimum degree is four). All these supports are among the 15 outside A. If e>=4 this already requires at least 16 supports. If e=3, at least 12 of the 15 supports have precisely one exterior vertex, hence total exterior incidence is at most 12+3*3=21, whereas global minimum degree eight requires at least 24. Since t<=9, both cases are impossible. Thus there is an actual tight B having at least two vertices outside A.

If t<=7 then r=|V(A)∩V(B)|<=5. At most 1+C(r,4)<=6 global supports are outside A∪B, so an uncovered exterior vertex would have degree <=6. Hence V(A)∪V(B) is all twelve vertices, which forces r<=2 since both sizes are <=7. The [pair-flexibility obstruction](twenty-nine-twelve-frontier-agent88.md#3-two-tight-families-plus-one-edge-cannot-have-overlap-2) excludes this case. Consequently t=8 or 9. There are exactly four maximum-family templates to consider.

For any support union U contained in the hypothetical global family G, write m=29−|U| and d_U(v) for local incidence. Necessarily:

* |U|<=29;
* each deficit max(0,8−d_U(v))<=m and total deficits <=4m;
* sum_v max(0,ceil((d_U(v)−1)/4)−2)<=5.

The last inequality follows from d_G(v)<=4 f(v)+1, f(v)>=2, and sum f(v)=29, where f(v) counts edges starting at v. All three are monotone necessary conditions under adding supports. No sufficiency of these tests is asserted.

## 2. A finite support-only branching principle

On every good order, membership in the actual tight family is exactly one of the two majority-descent color classes. Thus any set of supports which are either all in or all outside every actual tight family must be monochromatic on every good order. Three patterns have maximal monochromaticity probability strictly less than 7/12, regardless of orientations:

1. two disjoint supports (probability 1/2 by independent uniform relative orders);
2. a tetrahedron star (the four supports obtained by adjoining a center to all triples of a four-set; previous exact bound 58/120);
3. a prism star (six supports through a center, given by one of a pair and two of a disjoint triple; previous joint three-group bound 352/720, which bounds full monochromaticity as well).

The last two are the tables already used in the preceding degree exclusions, not new assumptions.

Fix a maximum family template A. Construct a pool P of every labeled tight support family T of active size <=t whose union with A passes the necessary support tests. For any partial union U containing A and known to be contained in G, discard pool members T for which U∪T fails the tests. Call those remaining with T⊆U internal. Partition the supports of U into equivalence classes by equality of their membership vectors over **all** internal pool members. This is a relaxation: not all internal members need actually arise on good orders. If a class contains a forbidden pattern D from the list above, there must exist an actual good-order tight family T splitting D (containing some but not all of it). No internal pool member splits D, so T is external; branch on every remaining external pool member splitting D. Independently, if some vertex belongs to no internal member, an actual tight family containing it is required, so branch on every external candidate containing that vertex. We choose a requirement with the fewest external options; if none exists the state is an unresolved leaf, and if a requirement has zero options the state is impossible.

Each branch adds at least one support, strictly increases U, and retains all potential families consistent with the new union. All discarded candidates can never be restored by further additions because the necessary tests are monotone. Memoization by sorted support union is safe: the remaining candidates are exactly those in the original pool consistent with U. Thus if every branch from an initial union terminates at a zero-option state, no such G contains it. This is an exact logical exclusion and never assumes every relaxed template is realizable.

## 3. Complete census and reproducibility

The C++ checker [check_frontier12_88.cpp](../sims/check_frontier12_88.cpp) implements the proof above.

For each of the four fixed maximum templates A on labels 0,...,t−1, it embeds every template of size <=t by choosing which template vertices map into V(A), injecting them into V(A), and assigning the other vertices distinct exterior labels. It first fixes the outside labeling in increasing order for the initial degree tests (which are invariant under outside permutation), then expands all exterior permutations. It deduplicates sorted support masks. Consequently P is exhaustive. Initial B candidates are those with at least two exterior vertices; reduce their orbits using every permutation preserving A and all outside-label permutations. This does not lose a possible actual pair. For each orbit perform the branching procedure of section 2.

Exact output:
```
8s3 pool=39 tested=0 pair_orbits=0 states=0 dead=0 open=0
8s2 pool=35 tested=0 pair_orbits=0 states=0 dead=0 open=0
9s2 pool=1652 tested=1235 pair_orbits=86 states=131 dead=126 open=0 duplicates=45 depth=0:86,1:45,
9s1 pool=1652 tested=1235 pair_orbits=80 states=125 dead=120 open=0 duplicates=45 depth=0:80,1:45,
TOTAL pair_orbits=166 states=256 open=0
```
The two 8-vertex maximum templates have no eligible B. The two 9-vertex templates have 166 total pair orbits; 90 additional states (all at depth one) exhaust the non-immediate exclusions. No unresolved leaves. Hence n=12 is impossible.

Run from the sims directory:
```sh
g++ -O3 -std=c++17 check_frontier12_88.cpp -o check12
./check12
```
Or use arguments 6,7,8,9 separately to replay the four independent maximal templates. The underlying calculations were executed locally in split runs, including the identical 256-state recursion. No floating point, heuristic search cutoff, SAT black box or orientation sampling is used. Assertions check pool, orbit, state and leaf counts. The templates and probability bounds are imported from earlier author-level proofs and certificates; independent review and external novelty assessment are pending.

The remaining 29-edge frontier is 7<=n<=11, d>=8. Next investigate the 11-vertex case using the same support-union branching principle; the forced-two-exterior lemma no longer applies to a maximal nine-vertex family when n=11. This is a genuine limitation of the current proof, not an asserted exclusion.
