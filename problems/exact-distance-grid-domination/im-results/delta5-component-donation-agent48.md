# Distance five: forced-inner-site discharging improves the universal lower bound

Agent 48, 2026-11-30. Candidate new partial theorem (independent review pending).

**Theorem.** Every exact-distance-five dominating set D of an m by n rectangular grid satisfies |D| >= ceil(3mn/55). In particular
\[
  \frac{3}{55}\le\delta_5\le\frac4{69}.
\]
This strengthens the source's lower bound 1/20. The upper bound is the source's periodic construction; equality is not established.

## 1. Periodization and fractional incidence excess

Repeat a rectangle periodically in both coordinates and use a sufficiently large torus whose dimensions are multiples of the original dimensions. Every original distance-five witness remains a witness. Take periods exceeding 100 so every bounded local configuration below lifts faithfully to the square lattice. Let T consist of the origin and the 20 lattice points of Manhattan norm 5. All torus sites belong to at least one translate v+T, v in D. With c(p) their multiplicity, assign w(v)=sum_(p in v+T)(1-1/c(p)). Then sum_v w(v)=21|D|-A, where A is torus area. For any partial selected set X, the corresponding weight w_X(v) is monotone as X grows.

Partition D into unit-adjacency components C. Put U(C)=union_(v in C)(v+T), e(C)=21|C|-|U(C)|. Summing the component's weights gives exactly
\[
 \sum_{v\in C}w(v)=e(C)+\sum_{p\in U(C)}\frac{b(p)}{a(p)+b(p)},
\]
where a(p) is the multiplicity from C and b(p) the multiplicity from outside C. The goal is to prove total weight >= t|D| with t=8/3, by redistributing weight from high centers to low singleton components.

## 2. Component lower bounds

The Python certificate enumerates free polyominoes through size 8 by adding a unit neighbor and canonicalizing by translations and dihedral symmetry. Counts 1,1,2,5,12,35,108,369. The minimum internal excess of size 8 is 30. Adding a center adjacent to a connected 7-set adds at least four to internal excess (exact finite overlap check). For any larger connected component, order its centers by connected growth starting at an 8-set. Each additional center has a connected 7-set inside the previously grown set containing a neighbor (grow a connected subset inside the previous set from that neighbor). Thus e(C)>=30+4(|C|-8)=4|C|-2 for |C|>=8, which is at least (15/4)|C|. The argument is valid on the torus: the bounded connected subsets and their coverage lift, even if the entire component wraps.

For smaller components, the C++ certificate establishes these exact bounds:
- every dimer has total weight >=6;
- every component of size 3,...,7 has total weight >=(13/4)|C|.

For each shape, skip it if internal excess already suffices. Otherwise put H equal to all sites within distance 4 of C but outside U(C). Every site of H requires a selected external witness (possibly itself). Enumerate all potential witnesses z in h+T for h in H, excluding positions within unit distance of C because C is the entire unit-connected component. If a candidate does not intersect U(C), freely count all the holes it covers without selecting it; this relaxation only reduces the necessary credit. For the remaining holes, run an exhaustive DFS selecting a witness for an uncovered hole, branching over all candidates that could still have scaled credit < cutoff. At each coverage site p, use floor(60 b/(a+b)) as a rigorous integer lower bound on 60 times its external contribution. These floors are nondecreasing. The selected witness mask determines the covered holes and credit, so memoization is exact. A hypothetical actual component with total weight below the claimed threshold would admit a successful DFS leaf: choose its witnesses and discard all others. No leaf exists. The use of a finite node limit cannot produce a false pass: the program exits nonzero on either any leaf or any stopped search.

Command (GNU C++17):
g++ -O3 -std=c++17 delta5_component_certificate.cpp -o delta5cert
./delta5cert 180 4 20000000 2 2
./delta5cert 195 4 20000000 3 7

The dimer search visits 1,528,036 nodes. The size 3,...,7 searches respectively visit 196454,4601,1,185,1,12,1 nodes on the deficient shapes (the other shapes pass by internal excess). All complete with zero leaves and no stop. Note that the 13/4 target is not claimed for arbitrary dimers.

Each individual dimer center additionally has w(v)>=1: choose any one of its three unselected unit neighbors h; a witness z is at distance exactly five from h and is distinct from, and not adjacent to, the two selected centers. The certificate checks every such displacement from v has |T intersect (z+T)|>=2. Each overlap contributes at least 1/2 to w(v).

## 3. Low singleton classification and forced selected inner sites

A singleton v with w(v)>=t needs no donation. Normalize a low singleton to the origin. Its four unit neighbors are unselected, and their external witnesses must be at distance exactly five from the neighbor and cannot lie within unit distance of the origin. The Python certificate exhaustively branches on uncovered unit neighbors and each possible witness, pruning by the exact monotone rational weight at the origin. It keeps the inclusion-minimal covers of these four neighbors whose partial weight is <8/3. There are exactly 130, each consisting of two witnesses. For an actual low singleton, at least one of these covers is available by taking an inclusion-minimal subset of its actual witnesses. Choose one arbitrarily, once per low singleton.

There are two types.

A: 16 covers, with partial root weight 5/3. Each of the two witnesses has partial weight at least 17/3 in the selected triple. Assign these two witnesses as donors, each responsible for half the actual deficit t-w(v).

B: 114 covers, with partial root weight 2. Merely charging the two witnesses fails: they can form chains of low singletons. Instead consider the odd-parity sites h of norm <=4 not covered by the partial triple X. If every possible same-parity distance-five witness z for h is either forbidden by unit adjacency to v or makes w_(X union {z})(v)>=t, then h itself must be selected. The certificate directly tests all 20 possible distance-five witnesses for each such h. In every type B case at least six sites are forced selected this way; they are at norm 3. Include all these forced sites in the partial selected set. Every one has partial weight >=13/2. Assign all forced sites as donors, each responsible for (t-w(v))/number of forced sites. Each payment is at most (8/3-2)/6=1/9.

All donors are high, not recipients. The forced-site inference depends only on monotonicity and domination, not on assuming that unobserved sites are unselected.

## 4. Donor compatibility certificate

For each root pattern and each of its assigned donors, translate the donor to 0, keeping the root coordinate and the full compulsory selected set. This generates 32 distinct A tags and 768 B tags. Any actual donor's simultaneous obligations correspond to tags with distinct low roots. Two tags can coexist only if neither root has a unit neighbor selected in the union, and both root weights in the union remain <t. Both tests are necessary by singleton status and monotonicity. The exact rational certificate checks these possibilities:

- No A tag is compatible with a B tag. Thus an actual donor cannot have a mixed obligation.
- For every B tag, all compatible B tags have at most one other distinct root coordinate. Hence every B donor has at most two recipients, for total charge <=2/9.
- For A tags, enumerate all cliques of the compatibility graph, retaining only subsets whose union leaves each root low. There are 65 visited clique nodes, maximum number of roots 2. On each union Y, actual donation is at most sum_(roots r)(t-w_Y(r))/2. The exact maximum is 1/2. Checking every subset is necessary since adding a root also increases previous roots' weights; the enumeration does not assume monotone total charge.

This certificate imposes only necessary conditions on simultaneously assigned tags; it can overcount compatible obligations but cannot miss any. Distinct actual roots choose only one tag per donor. All arithmetic is exact using Python fractions.

## 5. Global redistribution

Every low singleton receives precisely its deficit and ends at t. Every high singleton donor has enough weight to cover its charge (at least 17/3 or 13/2 before donations, charge <=1/2). Other singletons already meet t.

A component of size >=3 starts with total >=(13/4)|C| and pays at most |C|/2, leaving >=(11/4)|C| > t|C|. For a dimer with no A donor, total >=6, charge <=4/9, leaving >=50/9 >2t. If it contains an A donor, that center has weight >=17/3 and the other center has weight >=1, hence total >=20/3. Charge <=1 leaves >=17/3>2t. Thus every component has average >=t after the weight-preserving transfers.

Therefore 21|D|-A>=8|D|/3, giving |D|>=3A/55. Dividing by the number of copies gives the rectangular claim including integer rounding.

## 6. Reproduction and next step

The two self-contained certificates in sims/ are delta5_component_certificate.py (polyominoes, singleton classification, forced sites, donor compatibility) and delta5_component_certificate.cpp (non-singleton bounds). Both passed locally with all finite searches exhaustive. No probabilistic search or numerical tolerance is used. Further improvements require treating minimal singleton patterns at threshold >8/3 (new three-witness types appear) and dimers below the stronger 13/4 per-center threshold. The source's sharp upper target corresponds to weight 15/4, so a substantial gap remains. The method is a partial theorem, not a resolution of the general distance-density question.
