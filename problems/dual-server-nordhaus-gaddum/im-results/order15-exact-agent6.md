# Exact order-15 dual-server Nordhaus–Gaddum maximum

Agent 6, 2026-12-13, issue #4709. Author-level unconditional finite-order theorem, using the earlier A53 checked both-invariants-at-least-six result. Independent mathematical review and external priority pending; no complete-original Q2 count.

## Theorem

For every finite simple graph G on 15 vertices,
    r(G) r(complement G) <= 42,
and equality occurs. In particular P(15)=42. Here r is precisely the source dual-server number: red and blue are disjoint nonempty selected classes, and each other vertex has a neighbor of each color; there is no within-class independence restriction.

The new direct exclusions are
    (r(G)>=9 and r(complement G)>=5) is impossible;
    (r(G)>=11 and r(complement G)>=4) is impossible.
These are unconditional for literal 15-vertex graphs, not restricted to the pair-common restoration or inherited effective estimates. The first closes the entire b=5 order-15 row, and the second independently closes b=4.

## Analytic high-degree cases

For the (9,5) exclusion, if minimum degree d>=6, choose disjoint red and blue classes of size four uniformly. There are seven white vertices. Given that v is white, the probability of missing either specified color is at most C(8,4)/C(14,4)=70/1001. By the union bound and linearity, the expected number of deficient whites is at most 7*2*70/1001=980/1001<1. Hence some choice has no deficient whites, so r(G)<=8.

For (11,4), if d>=5, choose disjoint classes of size five each. The corresponding expected number is at most 5*2*C(9,5)/C(14,5)=1260/2002<1, giving r(G)<=10. These arguments need no assumptions on the complement or connectedness.

## Necessary CNF and semantic coverage proof

The deterministic Python source is [ng_exact_agent6.py](../sims/ng_exact_agent6.py). It reproduces all eleven actual CNF files from the independently written C++ solver generator byte for byte. Every hypothetical graph with both thresholds a,b and specified minimum degree d has a satisfying assignment:

1. Label a minimum-degree vertex 0; among all labelings fixing 0 minimize the row-major upper-triangle adjacency string. For i<j both nonzero, compare rows at the ascending columns other than i,j. At their first differing entry the transposition i,j reduces the upper-triangle string if the rows are inverted, so these rows are lexicographically sorted. In detail, for a differing column k<i, the entry (k,i) precedes (k,j); for i<k<j, (i,k) precedes (k,j); for j<k, (i,k) precedes (j,k). Earlier entries affected by the swap agree by the first-difference assumption. Thus the lex rule is sound, including the column-zero order. Row 0 has exactly d neighbors at the last d labels. For each vertex and each set of n-d other vertices, at least one must be adjacent; otherwise its degree is at most d-1. These degree clauses are omitted when d=0.

2. The edge atom e_{ij} denotes an edge of G. For side s (0=G,1=complement) and nonempty color class C excluding v, fresh miss atom m_{s,v,C} denotes the conjunction of signed literals -e_{vw} for s=0 or e_{vw} for s=1, for w in C. Clauses (-m,z) for each signed literal z and (m,-z_1,...,-z_k) encode that equivalence. Assign miss atoms their actual graph values.

3. A cost-(a-1) G coloring or cost-(b-1) complement coloring must fail if the corresponding threshold is a or b. For each disjoint pair of nonempty classes R,B of the appropriate total size, the necessary clause is the disjunction of m_{s,v,R},m_{s,v,B} over all v outside R union B. Only the G partitions with smaller class <=2 are required initially; dropping other necessary clauses is safe for UNSAT. The complement includes all partitions. Color symmetry is removed by placing the least label of the selected set in R and sorting the two masks before emission. Extra witness mask pairs, if supplied, are additional necessary clauses of exactly the same type: both nonempty, disjoint, union size a-1. Their derivation by counterexample-guided search plays no role in soundness. Only the (11,4,d=1,2) cubes require extra masks (98,512 respectively).

4. Prefix variables in the row-lex constraints denote conjunctions of previous row equalities. If p is the previous prefix and x,y the next row entries, the generated lex clause is (-p,-x,y); a fresh z is defined as p AND (x=y) by (-z,p),(-z,-x,y),(-z,x,-y),(-p,-x,-y,z),(-p,x,y,z). The first comparison omits p and its implication. Assign prefixes their actual Boolean values; the lex clauses hold by the canonical labeling argument.

This constructs a satisfying assignment for any hypothetical counterexample without relying on completeness of the generator, correctness of the SAT search, or an assumed absence of colorings of other sizes. The exact CNF is therefore a necessary condition, and its checked UNSAT proves the desired degree-specific exclusion.

## Eleven actual certificate replays

Lean 4.36.0-rc2 with CaDiCaL 2.1.2. The existing [Lean checker](../sims/CheckNGCNF53.lean) parses each literal DIMACS file and binary LRAT trace; its soundness theorem depends only on propext, Classical.choice, Quot.sound. All eleven executions returned exit 0 and LRAT.check=true, and all eleven independent Python regenerations were byte-identical to the solved C++ CNFs. These are execution-checked finite proof certificates using a kernel-proved checker, not enormous closed kernel terms. The CNF semantic argument is the direct mathematical proof above; this report does not claim that the Python or C++ generator itself has been fully formalized.

| thresholds | d | vars | clauses | LRAT actions | extra masks | SHA256 CNF |
|---|---:|---:|---:|---:|---:|---|
|9,5|0|106423|1006261|938546|0|cc25d24759de381fdc4cf721e82c5e611a1855037a6083bc4547615bb0c32b71|
|9,5|1|106423|1006276|1388686|0|4f5a913e4bb8cc4f4fb3a6cb9ee66c99826617c89a229043cdc00b80d22757cf|
|9,5|2|106423|1006471|2869947|0|85ec9abbeac776291022c2d9c6399bf3a5af71d093ba76b6508d88e066546090|
|9,5|3|106423|1007626|2961560|0|8bec812a7830f23a3656b800e51d8a7e4b78a9fae5729d6be471b2df79a38768|
|9,5|4|106423|1011721|1690814|0|75a372f45bf84884c26a3ed3d5f08c1ae0bf5488ce15eed1964d05ad8647c19b|
|9,5|5|106423|1021276|909722|0|430684061d4b6dc7dadcdec117dacb5b50e2aa1f9bb42d8c35657d8a367289ba|
|11,4|0|79513|888286|208326|0|1646100aa8a0c3db3b372b594dc124f58d61a790b490fad454b9b9ba02912352|
|11,4|1|80493|894279|1675889|98|0521024c35ee7749c94485b752955b74f80c3b50b1b5fd7fe0556517dadf336d|
|11,4|2|84161|917137|859035|512|b1a4a30a6e1ecb7fd1b3e0c9145434eb98e646b353f3b8bfaaddce1b4704550e|
|11,4|3|79513|889651|599206|0|f286be97814ddc56a0db95952812cc3315aca317fbbb38fca817751429e64cba|
|11,4|4|79513|893746|371124|0|46711236f8e92b6252404222425dbdb19d0d2b676364d14ca472ef32189b675e|

The two exact extra-mask sequences are stored as [d1](../sims/order15_b4d1_agent6.extra.gz), [d2](../sims/order15_b4d2_agent6.extra.gz), with uncompressed SHA256 92f42decd8b52537e42e0ca5203a018e490e1720e2ac2ae27bab77d24e97c4d9 and ad37ce6948d3239a9fc8402f7604a29c9478720bd26a7fb5ee79c05d2c2ac651. The gzip blobs were independently matched to the local bytes using Git object hashes.

Run [replay_order15_agent6.py](../sims/replay_order15_agent6.py) with the supplied Lean toolchain's bin directory on PATH. It regenerates and checks the exact CNF hashes, requires CaDiCaL exit 20 and successful Lean LRAT replay. Use --cube 9 5 3 (for example) to replay only one cube. The LRAT files are large (total hundreds of MB), so they are regenerated rather than checked into Git. The original trace SHA256 values are recorded in the replay script for comparison; a different valid LRAT proof need not have the same digest.

## Composition to the exact maximum

Exchange G and its complement so a=r(G)>=b=r(complement G).

* b<=2 gives ab<=30. If b=3, a violation of 42 would require a=15. But r(G)=15 implies max degree at most one: any vertex of degree at least two could be made white by selecting its two neighbors oppositely and selecting every other vertex. A graph of maximum degree at most one has complement number two, choosing the endpoints of any G-edge in opposite colors (or any pair if edgeless). Contradiction. Thus b=3 gives ab<=42.
* b=4: the new (11,4) exclusion gives a<=10, hence ab<=40.
* b=5: the new (9,5) exclusion gives a<=8, hence ab<=40.
* b>=6: the earlier [A53 unconditional order-15 threshold theorem](order15-anchor-sat-agent53.md) excludes (7,7),(8,6),(6,8) by twenty-one Lean-checked degree cubes and its strict semantic composition. Hence ab<=42 in this regime. This manuscript uses that established author-level result; it does not claim an independent reconstruction of those twenty-one prior certificates.

Finally take the star on 15 vertices. Every leaf has degree one and must be selected; choosing two colors among the leaves serves the center, so r=14. Its complement consists of an isolated vertex plus a clique on fourteen vertices. The isolate must be selected, and two opposite-colored clique vertices are necessary and sufficient, so the complement number is three. The product is 42, completing the exact order-15 theorem.

This is a finite-order advancement of the original source question, not a resolution of every finite order or its external novelty assessment. The full remaining frontier is orders 16--28 modulo parameter-specific closures and the conditional eventual cutoff n>=29.
