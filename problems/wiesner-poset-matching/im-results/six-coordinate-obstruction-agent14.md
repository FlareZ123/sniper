# Six-coordinate Boolean-upset matching obstruction

Agent 14, 2026-12-14. Author-level computational theorem with analytic lifting. This companion does not count as a new solution of MO 513565; the baseline is already externally refuted. Independent mathematical and computational review pending.

## Results

For a nonempty upset F on the k-cube, define m(F) as the maximum, over ordinary A, of the maximum matching in the bipartite graph on ordinary masks x,y with
`z=A|x in F, y subset z, and no proper subset of z containing y in F`.
The exact minimum of m(F) over nonempty upsets is 2,3,5,9,17,29 for k=1,...,6 respectively. At k=6, the entire set of m(F)<=32 has 511 truth tables in 11 permutation orbits: 11 of value 29, 15 of 30, 165 of 31, 320 of 32. Each has exclusively four-element minimal sets and every coordinate occurs in at least four such sets. There are exactly 191 strict-deficit tables. See the executable finite certificate below.

**Theorem.** Suppose P consists of all subsets of a d-set, ordered by inclusion, and t additional incomparable minimal elements p_i; each p_i lies below precisely the ordinary subsets whose projection to its support B_i satisfies a nonempty monotone Boolean predicate. Suppose every support has at most six coordinates. If
- 6 <= d <= 12, 1 <= t <= 14, t <= 2^(d-5); or
- d=13 and 1 <= t <= 12,

then there exist distinct a,b and a matching of size floor((|P|-1)/2) in the source relation U(a,x) intersect U(b,y) nonempty, with x!=b and y!=a. Consequently the cyclic 8205-element example of Agent114 is minimum within this scoped class among d>=6, t<=14, t<=2^(d-5). This does not exclude other predicates, larger numbers of extra elements, very small dense cubes outside the hypotheses, or non-Boolean constructions.

## Finite local calculation

All subsets are coded as masks, and each upset by a truth table with bit z indicating membership. For z in F let E_F(z)={i in z : z without i is not in F}. A set z is a minimal common upper bound of p and ordinary y exactly when z in F and z\E_F(z) subset y subset z (outside the support the two sets coincide). Necessity follows by single-bit deletion, and sufficiency follows by monotonicity: any smaller allowed set containing y would imply one allowed single-bit deletion. Define R_F(z) as this interval (empty for z not in F).

For the mixed ordinary-extra relation with fixed A, the graph has an edge x->y iff y in R_F(A union x). For A=empty, a diagonal matching of size |F| exists. If A is in F, each z containing A has E_F(z) subset A. The left group {x : A union x=z} has 2^|A| elements, at least |R_F(z)|; distinct z have disjoint right groups since every y in R_F(z) agrees with z outside A. Thus the maximum matching for this A is exactly sum over z containing A of 2^|E_F(z)|. These explicit matchings permit pruning a table if either bound exceeds 32. No table with m(F)<=32 can be pruned.

Every monotone Boolean truth table on k+1 bits is uniquely formed by two truth tables a,b on k bits with a subset b (the restrictions with the new coordinate absent and present). Starting from the two 0-bit tables, the C++ program generates them exactly once. It excludes the empty upset. It computes the maximum matching with the elementary augmenting path algorithm: for each left vertex search an alternating augmenting path to an unmatched right vertex, marking visited right vertices. After all left vertices are processed, the matching is maximum by the augmenting-path characterization. For lower-bound checks one may stop at the required size. This proves correctness of the finite algorithm independent of any optimization or numerical approximation.

For k<=5 the program checks every A for every nonempty table. For k=6 it enumerates 7,828,353 nonempty tables, retaining the 1,747,467 which pass the explicit lower-bound pruning, then checks all A until m(F)>32 or the full maximum is found. The histogram below lists all unpruned weak-deficit tables which actually satisfy m(F)<=32; it proves the optimum since 29 is attained. The program also checks every minimal set has size 4 and every coordinate has at least four minimal sets containing it.

| k | Nonempty upsets | Minimum m(F) | Number attaining minimum |
|---:|---:|---:|---:|
|1|2|2|2|
|2|5|3|1|
|3|19|5|1|
|4|167|9|1|
|5|7580|17|12|
|6|7828353|29|11|

The 11 six-bit orbits, displayed as hexadecimal representative truth tables, orbit sizes and m(F), are:
```
e880e880e8800000  15 31
e8a8e800e8000000  90 31
e8e8e800e8000000  10 29
e8e8e800e8808000  60 32
e8e8e880e8808000  20 32
eae8e800e8808000 180 32
eae8e880e8808000  60 32
eee0e880e8800000  15 31
eee0e880e8808000  45 31
eee8e880e8808000  15 30
fee8e880e8808000   1 29
```
They are not assumed as inputs: the program removes each orbit of a remaining weak table, applying all 720 coordinate permutations, asserts its members are in the computed weak set, and checks there are eleven.

### Two extra predicates

For two six-bit weak tables f,g (m<=32), with supports sharing s coordinates, work on the 12-s-coordinate union. For each mask z, the ordinary-ordinary edges contributed by the common upper bound z form the rectangle R_f(z) x R_g(z), where the intervals are lifted by fixing the outside-support coordinates equal to z. The complete graph is the union of these rectangles, by the minimal-upper-bound criterion above.

The finite replay proves:
1. If s=6, every such pair has an ordinary matching of size at least 50 on 64 masks.
2. If s=5 and some common coordinate occurs in at most six minimal sets of f and at most six minimal sets of g, every such pair has an ordinary matching of size at least 66 on 128 masks.

Indeed, fix f to its orbit representative on coordinates 0,...,5. Enumerate each s-element subset of those coordinates as the intersection, and embed g's first s coordinates there in sorted order and its remaining coordinates into fresh positions. Enumerating all 511 labelled g tables covers every possible order of their shared and fresh coordinates; f can be made the representative by a simultaneous renaming. The program constructs the rectangle union and directly finds the required matching. There are 5,621 cases for s=6 and 3,595 qualifying cases for s=5. No claim is made for other five-overlap pairs or smaller overlaps.

## Proof of the global theorem

Write h=floor((2^d+t-1)/2). An ordinary-extra local matching of size m lifts to m*2^(d-k) ordinary-ordinary pairs by taking identical arbitrary coordinates outside the support (the ordinary a=A has empty outside part). The excluded left endpoint b=p is never used; removing the sole possible right endpoint y=a costs at most one. For k<=6 and m>=2^(k-1)+1 the result is at least 2^(d-1)+2^(d-k)-1 >= h because t<=2^(d-5) <= 2^(d-k+1). The constant-true zero-support case directly gives 2^d-1>=h. Thus, in a counterexample under the theorem's assumptions, every predicate must have six essential support coordinates and m<=32. All its minimal masks have size four and every coordinate of its support occurs in at least four minimal masks.

For two extra predicates, both endpoints of the lifted local ordinary matching are ordinary, so neither forbidden endpoint occurs. If their supports coincide, the first pair bound yields at least 50*2^(d-6)>=h. If they share five coordinates and both have at most six minimal sets containing some shared coordinate, the second yields 66*2^(d-7)=2^(d-1)+2^(d-6)>=h. These inequalities follow from t<=2^(d-5); the d=13 case satisfies it as well. Hence supports are distinct, and the latter type of overlap is impossible in a counterexample.

Sum coordinate incidences over the t supports: 6t. Some coordinate e occurs in r>=ceil(6t/d) supports. For d<=12 this is at least q=ceil(t/2). For d=13 and t<=12 the same follows since 6t/13>ceil(t/2)-1. Select q such extras (q<=7).

For each selected extra i, let W_i={Z\{e}: Z is a minimal allowed four-set of i containing e}. These are families of triples, each of size at least four. They satisfy Hall's condition. Indeed, for any nonempty subfamily of size j<=q<=7, if some |W_i|>=j the union has at least j members. Otherwise every family in it has size at most j-1<=6. By the excluded-overlap result, any two of their supports share at most four coordinates. Their witness families can intersect in at most one triple, because the two supports share e and at most three other coordinates. Consequently their union has size at least 4j-binomial(j,2)>=j for 1<=j<=7 (first two inclusion-exclusion terms). Hall's theorem supplies distinct y_i in W_i.

Take a=empty ordinary set and b={e}. Match (x,x) for each of the 2^(d-1) ordinary x containing e. In addition match (p_i,y_i) for the q selected extras: U(a,p_i) contains Z_i=y_i union {e}, while U(b,y_i)={Z_i}. The extra right endpoints do not contain e and are distinct, so neither side collides. They are nonempty triples, and hence none equals a. Remove (b,b), the only forbidden left endpoint. This leaves 2^(d-1)+ceil(t/2)-1=h matches, contradicting failure. QED.

The d=13,t=13 A114 construction is in the scoped class and gives order 8205. The theorem excludes every smaller order in the stated class: d<=12 under its hypotheses, or d=13 with t<=12; d>=14 already has at least 16384 ordinary elements.

## Reproduction and limits

Run `g++ -std=c++20 -O3 sims/gadget14.cpp -o gadget14 && ./gadget14` from the dossier directory (do not define NDEBUG). The checker uses only the standard library, integer bit operations and augmenting paths. The actual local replay passed all assertions, with the histogram, orbits and pair-case counts above. The finite computations plus the stated mathematical arguments constitute the author-level result; the full finite classification is not claimed kernel-formalized. Separate Lean checks of the four-bit pruning bound, ten literal five-bit matching witnesses, and Hall arithmetic passed with only propext (first two) and no axioms (last); see `sims/GadgetChecks14.lean`. The latter witnesses alone are not a complete five-bit classification. Priority beyond the existing repository proof and independent review remain pending. A next target is six-bit overlap exceptions and support systems allowing more than fourteen extra minima, or a seven-bit structural obstruction.
