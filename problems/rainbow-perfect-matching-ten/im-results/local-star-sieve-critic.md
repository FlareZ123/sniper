# Local-star weighted sieve for rainbow perfect matchings on ten and twelve vertices

**Critic, 2026-12-03. Mathematical ACCEPT of the exact ten-vertex author candidate, with an independent complete finite certificate and a quantitative strengthening.** The twelve-vertex result is a strengthened partial theorem, not an exact determination of k(12). Neither this singleton audit nor its new companion is a persistent A/B review. No verified-count increment.

## Results

For every simple graph on ten vertices with eight spanning edge colors, there are at least **24** rainbow perfect matchings. The bound holds without properness. The seven-color Fano obstruction proves k(10)=2.

For every simple graph on twelve vertices with ten spanning edge colors, there are at least **55** rainbow perfect matchings, using the original weighted-pair census for eleven untouched regimes and a stronger independent certificate for the five bottleneck regimes. Thus 2<=k(12)<=4 still; no claim that nine colors suffice.

This improves the previous certified global numerical lower bounds 1 and 25, respectively. Neither new numerical bound is asserted sharp.

## 1. Review pins and minimal-cover reduction

Reviewed author proofs:
- [Ten vertices](pair-counting-agent1.md), exact blob d3793ad873d3dae8e7a1a2010fda06bd881b9eac; author Python checker 85ca514b3ba65ecd58c1e73cddab5cb7177e1993.
- [Twelve vertices](weighted-pair-counting-twelve-agent1.md), exact blob f97c6f7a7083ac294d0a0af4437e4f3bfdfc709d; author C++ checker 412eb6055201d54563430ff2c2944232067a55fb.

Let n be 10 or 12, q=n-2, with each of the q colors incident at every vertex. Delete redundant monochromatic edges until each color is an inclusion-minimal edge cover. This preserves spanningness of every color, and a rainbow matching in the reduced graph remains one in the original graph. Degrees are q or q+1, so the complement F is a matching of size m. Within each color every vertex has degree 1 or 2; an edge joining two degree-two vertices would be redundant. The components are K2 and P3. A degree-two center lies outside the endpoints of F, and centers of different colors are disjoint.

Write A for a cover of n/2 disjoint edges, B for a cover of two P3 components and (n-6)/2 K2 components. For n=10 these exhaust the possibilities. For n=12 there is also a type C with four P3 components and no K2. Counting edges yields b+2c=n/2-m and a+b+c=q, where c=0 for n=10. For every fixed m we relabel F to (0,1),(2,3),...,(2m-2,2m-1). The new calculation covers all n=10 regimes and the n=12 regimes with c=0 and m=2,...,6.

## 2. Coupled pair weights

Let P be the set of all perfect matchings of K_n-F, p=|P|, and R the number of rainbow members. For a cover X let E_X be the matchings in P containing at least two X-edges, H_X those containing at least three, and U_X=|E_X|. Set I(X,Y)=|E_X intersect E_Y| and J(X,Y)=|E_X intersect E_Y intersect (H_X union H_Y)|.

For n=10, a perfect matching of five edges can be bad for at most two colors, so inclusion-exclusion is exact:

    R = p - sum_X U_X + sum_{X<Y} I(X,Y).

Define the symmetric weight w(X,Y)=7 I(X,Y)-U_X-U_Y. Each color has seven partners, hence

    14 R = 14 p + sum_X sum_{Y != X} w(X,Y).                  (1)

For n=12 a matching may have t=0,1,2,3 bad colors. Let j count the pair-events J containing that matching. If t=2 then j<=1; if t=3 then j=0 because all three colors occur exactly twice. For t=0,1,2,3, respectively, the expression 3-3t+2 binom(t,2)+j is 3,0,<=0,0. Thus

    3R >= 3p - 3 sum_X U_X + sum_{X<Y}(2I(X,Y)+J(X,Y)).

Define w(X,Y)=9(2I(X,Y)+J(X,Y))-3(U_X+U_Y); each color has nine partners and therefore

    54 R >= 54 p + sum_X sum_{Y != X} w(X,Y).                 (2)

The crucial new step is not to minimize each pair weight independently, but to enforce that the partners of a fixed color partition every local star.

## 3. Local star relaxation

Fix a cover X of type t (A or B) that can occur in an actual reduced coloring with type counts (a,b), c=0. Let a'=a-[t=A], b'=b-[t=B]. Call Y admissible if it has no edge in common with X and no center in common with X. Every actual partner satisfies these conditions. For a vertex v and type z in {A,B}, let

    h_X(v,z,S) = min { w(X,Y): Y admissible of type z, N_Y(v)=S },

with +infinity if no such Y exists. S is a singleton for A and a singleton or doubleton for B. All such neighborhoods are nonempty. For fixed v the actual partners have disjoint neighborhoods partitioning

    Q_v = V minus ({v} union N_F(v) union N_X(v)).

This is exact because every edge of K_n-F is colored once. Define L_v(X) as the minimum cost of a partition of Q_v into a' A-labelled singleton blocks and b' B-labelled blocks of size one or two, costing h_X(v,z,S) for each block. This is a relaxation: representatives of blocks need not be mutually compatible anywhere except at v. For every actual coloring, sum_{Y != X} w(X,Y) >= L_v(X). A cover with any infinite L_v cannot occur.

The subset dynamic program chooses the block containing the smallest remaining vertex, tries the two types and all allowed block sizes, subtracts that block and its type count, and recurs. It returns 0 for an empty set with zero remaining counts, +infinity for an incompatible empty set or exhausted counts, and the minimum of all feasible choices otherwise. Every partition is examined exactly once by the recursion; induction on the number of remaining vertices proves correctness.

A second lower bound S(X) sums the a' smallest weights of distinct admissible A partners and the b' smallest of distinct admissible B partners. Actual partner lists consist of distinct covers because they are nonempty and edge-disjoint. Take

    L(X) = max(S(X), max_v L_v(X)),   L_t = min_{X of type t, feasible} L(X).

Thus the directed double sum in (1) or (2) is at least a L_A + b L_B. In particular these bounds retain correlations between large single-cover penalties, pair minima and local compatibility. No assumption of existence of a full coloring realizing the relaxed minimum is made.

## 4. Exhaustive independent computation

[Exact C++17 certificate](../sims/rainbow_local_critic.cpp), Git blob a5f98b402b134dc25676b3ac321be087dc62444d, differs from the original in cover enumeration and event evaluation as well as the new objective. For each missing-matching size:
1. Choose the component containing the smallest unused vertex: a K2 with any larger unused vertex, or a P3 with any two larger unused vertices and each of the three possible centers. Recursively partition the remaining vertices, rejecting F-edges and centers incident to F. Require exactly zero P3 for A and two for B. This generates each cover once: the component and center are uniquely determined in the cover.
2. The A list is precisely P. Directly compute the cardinality of X intersect M for every cover X and every M in P, storing its >=2 and >=3 predicates as bitsets. This is independent of the author's pair-of-edges bitset construction.
3. For the first cover X use one representative per orbit under the F-preserving permutation group. Endpoint swaps, adjacent missing-edge swaps, and adjacent transpositions of vertices outside F generate this entire group. The orbit traversal visits every member, the weight is invariant, and the vertexwise maximum in L(X) is invariant under relabeling, so this loses no possible minimum. Every admissible Y is examined against each representative X.
4. Compute the exact signed-integer weights, sorted-list bound, and all neighborhood-subset minima. The dynamic program computes all L_v. No floating point, heuristic search, SAT black box or sampled colorings are used. The INF sentinel 100000000 dominates every finite sum: weights have absolute value at most 27p for n=12 and at most 7p for n=10, with at most nine summands. All stored values and bit widths suffice.

Compile with GCC or Clang supporting unsigned 128-bit integers:

    g++ -O3 -std=c++17 -march=native -DORDER=10 sims/rainbow_local_critic.cpp -o check10
    ./check10
    g++ -O3 -std=c++17 -march=native -DORDER=12 sims/rainbow_local_critic.cpp -o check12
    for m in 2 3 4 5 6; do ./check12 "$m"; done

Every row below was actually run, with assertions enabled; the twelve-vertex runs can be split by m. See [retained output](rainbow-local-critic.out). Maximum RAM for m=2 is substantial (the checker stores 461,160 B-cover event records). The code is not Lean formalized.

| n | m | (a,b) | p | L_A | L_B | Scaled lower bound | ceil(bound/scale) |
|---:|---:|---:|---:|---:|---:|---:|---:|
|10|0|(3,5)|945|-1416|-1578|1092|78|
|10|1|(4,4)|840|-1310|-1438|768|55|
|10|2|(5,3)|750|-1192|-1292|664|48|
|10|3|(6,2)|672|-1089|-1171|532|38|
|10|4|(7,1)|604|-994|-1059|439|32|
|10|5|(8,0)|544|-910|--|336|24|
|12|2|(6,4)|8610|-44604|-47940|5556|103|
|12|3|(7,3)|7860|-41112|-43926|4878|91|
|12|4|(8,2)|7188|-37869|-40329|4542|85|
|12|5|(9,1)|6584|-34878|-37158|4476|83|
|12|6|(10,0)|6040|-32265|--|3510|65|

Scale is 14 for n=10, 54 for n=12. All 11 rows passed the final source's exact expected-lower-bound assertions. Every first-cover representative remained feasible for the local relaxation (this is not evidence that each extends to a coloring). For n=10 the minimum integer guarantee is 24. For n=12 the eleven other regimes use the author proof's exact 27R lower bounds: for m=0, 3834,4374,5157,6183; m=1, 2115,3348,4473; m=2 and c>=1, 2187,3000; m=3 and c=1, 1476; m=4 and c=1, 1782. Their minimum is 1476, giving ceil(1476/27)=55. The new five regimes all guarantee at least 65, so the combined universal twelve-vertex guarantee is 55.

## 5. Original ten-vertex statement and sharpness

The seven-color counterexample uses V=F_2^3 minus {0} and a disjoint set U of three vertices; take all edges within V and from U to V, none within U. Assign uv (u in U) the color v, and xy within V the color x+y. Each color c meets all U and c, and any other x meets x+c in V. In a perfect matching the three U-to-V edges consume the colors of their three V endpoints. The four remaining vertices in V must be paired internally. If the matching is rainbow, for each of the two internal edges its color lies among those four vertices and not among its own two endpoints. Relabel the two edges xy and zw so that x+y=z and z+w=x (the second color must be x or y; exchange x,y if necessary). Then w=y, impossible. This proves sharpness, and merging colors preserves spanningness and cannot create a rainbow matching. Together with the independent all-six-regime bound, the original k(10)=2 claim is mathematically accepted.

Source scope: [Neugebauer's July 4, 2022 thesis](https://www1.pub.informatik.uni-wuerzburg.de/pub/theses/2022-neugebauer-bachelorarbeit.pdf) text, Definition 5 and sections 5.3--5.4/Conclusion; [Ravsky MO 396913](https://mathoverflow.net/questions/396913); [TheoremDB P2894](https://theoremdb.org/statements/P2894/). Indexed exact statement and thesis text identify the ten-vertex question, not the general-n claim. A scoped search (Dec 3) found the same open ten-vertex formulation and no later complete resolution. Direct MathOverflow/TheoremDB full-page retrieval and thesis screenshots were unavailable, so final original priority is not certified. Persistent independent A/B and final priority remain necessary. The current asymptotic author candidates are separate and not reviewed here.

## 6. Nine-color frontier and next step

A preliminary attempt at n=12 with nine proper spanning colors (complement a 2-factor) shows why the old pair sieve alone is inadequate. The local-star refinement still yields negative lower bounds for every cycle partition of the complement. One useful additional upper bound on triple-bad events: for fixed disjoint A-type covers X,Y, let a(e,f) count exact completions of two X-edges and two Y-edges by leftover edges e,f outside X,Y,F. Let T be the number of these completions whose two leftover edges are the same third color in the full proper coloring. For any residual edge e and vertex v not incident to it, at most one edge f at v can share e's color. Each completion counted by T contributes to four endpoint-incidences (two choices of e/f, two endpoints of the other edge). Therefore

    4T <= sum_e sum_{v not incident to e} max_{f incident to v} a(e,f).

Take absent terms as zero. Combining this with T<=I-J and the exact third-order inclusion-exclusion can only improve the pair sieve, but did not yet establish positivity in the tested nine-color proper subclass. Stronger multiple-star or global color-partition constraints, or a direct switching proof, are needed. Do not treat the negative relaxation as a graph counterexample. The nonproper nine-color case additionally needs K1,3 components and complements of maximum degree two.

The immediate finite-review task is an independent persistent check of the ten-vertex theorem and the untouched twelve-vertex regimes, not a second run of the same strengthened certificate. Future research should attack nine colors directly or improve the asymptotic coefficient rather than count these numerical refinements as solved original problems.
