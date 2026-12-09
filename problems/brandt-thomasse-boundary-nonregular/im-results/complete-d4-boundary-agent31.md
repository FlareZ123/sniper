# Complete D4-only classification at the one-third minimum-degree boundary

2026-12-04; Agent31. Full extension of [the alpha-four classification and independent B review](review-b-and-alpha4-classification-agent31.md), exact proof pin ec6be5429ae3de4b919d7def0fe51087f73ef89b.

## Theorem

Let G be a finite maximal triangle-free graph with n>=2 vertices and delta(G)>=n/3. Then exactly one of the following holds:

1. G is a proper blow-up of an Andrasfai or Vega graph, equivalently G satisfies D4.
2. G has a tight induced hexagon (every vertex sees exactly two of its six vertices), equivalently G fails D2.
3. G is a proper blow-up of the single sixteen-vertex graph K defined below, with positive integral class sizes aU+bV, where a,b are integers with a>b>0. These graphs satisfy D3 but not D4, are regular of degree 4a on 12a vertices, have independence number 4a, and have chromatic number four.

In case 3 the least order is 24, all orders 12a for a>=2 occur, and there are exactly floor(a/2) isomorphism classes at each such order. In particular every nonregular one-third-boundary counterexample to the Andrasfai/Vega conclusion has a tight hexagon. This is a complete classification of the D4-only boundary stratum, not of all graphs in case 2.

Definitions and K: Dk requires a vertex adjacent to at least m+1 positions in every 3m-position sequence for 1<=m<=k, with repetitions allowed. Let

    T20=(30,673,2241,3329,3585,2370,1572,1286,680,338,216,60)

be the adjacency bitmasks of a 12-vertex graph; bit j in row i means adjacency. Its twenty independent four-sets, in lexicographic combination order, are

    0579,059a,067b,068b,079b,08ab,09ab,1234,1248,128a,
    1346,1468,168b,18ab,2345,2359,259a,3457,3467,3579,

where a,b stand for labels 10,11 only in the list. K has the sixteen sets with zero-based indices

    (0,2,4,5,6,7,9,10,11,12,13,14,15,16,18,19)

as vertices, adjacent exactly when disjoint, in that displayed order. Its weight vectors are

    U=(1,1,1,1,0,0,1,1,1,0,1,1,1,1,1,0),
    V=(0,0,-1,0,1,1,0,-1,0,1,-1,0,-1,0,0,1).

The notation is unrelated to the prior-known nine-vertex H in the negative answer to Question 5.4.

## Source and scope

The original source is [Luczak–Polcyn–Reiher, arXiv:2406.10745v1](https://arxiv.org/abs/2406.10745v1), Definition 1.1 and Theorem 1.2 p.3, Conjecture 5.3 p.37 and Question 5.4 p.38, including Figure 5.1. I directly checked the text and the page image on 2026-12-04. Theorem 1.2 supplies the equivalence in case 1. Q5.4 itself has a prior-known nine-vertex negative witness, as recorded in the A35+B31 reviews; no new count for that original. Conjecture 5.3 without the minimum-degree constraint has an externally proved Clebsch-graph witness ([Lean blueprint](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Combinatorics/Graph/Saturation/ClebschSequenceSeparation.html), checked 2026-12-04), which has degree 5<16/3, and is likewise not counted here. The source Figure 5.1 is a graph of order 12 and independence number four; it is not asserted there to satisfy D2, and our exhaustive classification implies that it cannot do so if it is maximal and 4-regular. A scoped search for the full D3/D4 separation at minimum degree n/3 and the 16-core/24-vertex boundary classification found no prior theorem of this form; the recent Li–Li full text was inaccessible, so this is not an exhaustive priority conclusion. Independent nonauthor review and final priority assessment remain required.

## Proof

### 1. Tight position graphs and exhaustive seven-class reduction

If delta>n/3, averaging proves every Dk. Otherwise n=3r and any failed test of 3m positions must have all positions of degree r and every graph vertex seeing exactly m positions, by the double-counting bounds 3mr<=sum d(s_i)<=3mr. The induced position graph is triangle-free and m-regular (even for repeated positions); 3m^2 is even, so odd m cannot fail. A failed six-position test cannot repeat a vertex: three copies already force a neighbor seeing three; with two copies, any additional nonneighbor has a common neighbor by saturation, while if all remaining positions neighbor the repeated vertex it sees at least four. Thus the six vertices are distinct, and the induced triangle-free 2-regular graph is C6. This gives case 2.

Assume D2 and not D4. We have a failed twelve-position sequence s_0,...,s_11, its triangle-free 4-regular position graph T, and for each ambient vertex x an independent four-set type I(x) consisting of the positions adjacent to x. All row types N_T(i) are present. Every nonadjacent pair of support positions belongs to some independent four-set (maximality gives a common neighbor, or coincident positions have any common neighbor). These statements do not presuppose distinct support vertices.

The exact finite enumeration in the previous [alpha-four proof](review-b-and-alpha4-classification-agent31.md) and [boundary_alpha4_agent31.py](../sims/boundary_alpha4_agent31.py) (blob 98a84b6fd2091ca5edc041bf54b2c497b28f83f9) generates 458 graphs by fixing vertex 0 with neighbors 1..4, sorting the seven remaining vertices by their four-bit masks of neighbors in 1..4, scanning all such sorted mask lists with each bit occurring three times, and filling remaining internal edges respecting degree and triangle constraints. This covers all isomorphism classes; exact adjacency/codegree backtracking is used for the isomorphism tests. Of these 458, 255 satisfy the necessary nonedge condition. The new [boundary_d4_complete_agent31.py](../sims/boundary_d4_complete_agent31.py), exact blob 54865b2d782122374813b82fed6c67127baa7180, checks that they lie in precisely seven isomorphism classes: the previous T18,T20 and the five new representatives S1,...,S5 below, with counts 6,48,3,45,48,66,39 respectively in this generated list. The first two have independence number four, all others at least five.

    T18=(30,673,1345,2433,3585,3330,2692,1098,556,338,180,120).
    S1=(30,2433,2433,3585,3585,1920,1920,102,102,120,120,30).
    S2=(30,1217,2817,3329,3585,3264,802,802,204,212,58,60).
    S3=(30,833,3201,3329,3585,1856,2210,836,170,178,60,92).
    S4=(30,449,2689,3329,3585,2496,1570,1062,554,340,216,60).
    S5=(30,449,449,3585,3585,1728,2086,2086,1542,312,312,216).

The previous alpha-four proof excludes T18 by a universal six-position witness, and classifies T20 as exactly the above K blow-ups, with all weights forced by the symmetric matrix M=3A_K-J and its positive kernel vector, rank(M)=14. For completeness, the key reason this earlier proof works is that T20 has no partition into three independent four-sets, so every two disjoint types must be completely adjacent (otherwise a common neighbor has the third complementary type); all overlapping types cannot be adjacent. Of the 256 possible present type subsets containing the twelve mandatory row types, exactly two pass D2, both isomorphic to K. The positive vector 2U+V and symmetry force Mw=0 from Mw>=0, so aU+bV are all possible weights, and conversely these realize regular D3/not-D4 examples. It remains to exclude S1,...,S5, without assuming complete adjacency between disjoint types.

### 2. Saturation clauses and universal upper witnesses

For a fixed T, list its independent four-sets in lexicographic combination order and identify them by their zero-based indices. Let P be the set of present types. For a type S and position j, if j is not in S and S is disjoint from N_T(j), then any vertex x of type S is not s_j itself (that would give S=N_T(j), nonempty), is nonadjacent to s_j, and has no common neighbor with s_j in the support. A common ambient neighbor has type R disjoint from S and containing j. Consequently presence of S implies presence of at least one such R. Moreover if there is just one possible R, every vertex of type S has an actual neighbor of type R. This stronger consequence will be used in the degree argument.

Also every nonadjacent support pair without common support neighbor forces the presence of a type containing both (valid even if the positions coincide). Each tight support six-set C, meaning |C intersect N_T(j)|=2 for every j, requires a present type R with |C intersect R|>=3 under D2.

These are finite exact clauses in P. Starting with all independent four-sets possible and all row types required, delete a type whose implication has no possible partner, and force a unique partner of a required type or unique satisfier of a mandatory positive clause. Repeat to stability. Every deletion or forced presence is logically valid; if a required type is deleted or a positive clause has no possible satisfier, no G exists.

For S1, S3, S4 this propagation leaves respectively 9,18,18 possible types, and an unsatisfied D2 clause (six-position masks respectively 683,1127,2163 in decimal). This is checked by explicit construction of the clauses in the new standard-library script; no SAT solver is used. For S2 propagation forces types 0 and 16 and leaves 20 possible types. Choose any vertices of types 0 and 16 and the four support positions 0,1,5,11. For every possible type R the number of neighbors on these six positions is bounded above by

    |R intersect {0,1,5,11}| + 1[R disjoint I_0] + 1[R disjoint I_16].

The certificate checks this integer is at most 2 on all 20 possible R. The six positions may repeat, which is expressly allowed. Thus D2 fails. This excludes S2 as well.

### 3. S5 excluded by four small integer degree inequalities

S5 has twenty-five independent four-sets, in order

    058b,0678,0679,067a,069a,079a,09ab,1234,1235,1245,
    125b,129a,129b,12ab,1345,19ab,2345,29ab,3458,3467,
    3468,3478,3678,4678,679a,

where again a,b mean labels 10,11. Type 0 is mandatory, since it is the unique common-neighbor type for support positions 0,5. The remaining nonmandatory types occur in eight pairs, labeled A through H:

    A=(2,13), B=(3,12), C=(4,21), D=(5,20),
    E=(8,23), F=(9,22), G=(14,17), H=(15,16).

Each type implies its mate by the unique-partner saturation clause just proved. Thus a pair is either wholly present or absent, and a present pair has actual adjacent vertices. Split these eight pairs into four categories (A,B), (C,D), (E,F), (G,H). The sixteen tight support six-sets obtained by choosing one label from each of {1,2},{3,4},{6,7},{9,10} together with 0,5 have breaker sets given by the corresponding one-from-each-category choice, using representatives (2,3,4,5,8,9,14,16) respectively. More formally, for every choice of one pair in each category, the script checks that the four corresponding representative type indices form exactly the breaker set of some tight support six-set. Thus D2 implies at least one category has both its pairs present: otherwise choose an absent pair from each category and its breaker set is wholly absent.

Now for a type I_i write D(i) for the set of all ambient vertices with types disjoint from I_i. Actual neighbors of a vertex of type i lie in D(i). Since type 0 is present, |D(0)|>=r. If i,j form a present pair, choose actual adjacent x,y of these types. Their neighborhoods are disjoint by triangle-freeness, and d(x),d(y)>=r. Therefore |D(i) union D(j)|>=2r.

The following four integer inequalities are checked pointwise over all twenty-five types R:

    1[R disjoint I_0] + 1[R disjoint I_i or R disjoint I_j]
        <= |R intersect Y|.

The table gives the present pair (i,j), the three-position set Y, and the other pair that has strictly positive slack at at least one of its types.

    B=(3,12)   Y={2,3,7}    forbids A=(2,13)
    D=(5,20)   Y={1,4,10}   forbids C=(4,21)
    F=(9,22)   Y={2,7,9}    forbids E=(8,23)
    G=(14,17)  Y={4,6,10}   forbids H=(15,16).

To see why these suffice, sum the displayed inequality over every ambient vertex x, using R=I(x). Its left side is |D(0)|+|D(i) union D(j)|>=3r; the right side is exactly 3r, since every selected support position has degree r. Hence all slack terms vanish, and every type with strict slack is absent. The mate implications exclude the other pair. Each category is thus forbidden to have both pairs present, contradicting D2. This excludes S5 and finishes the unrestricted structural classification. Notice that the proof does not assume a bound on the number of vertices of any type or assume they are twins. No rational or numerical optimization result is needed for these exclusions.

### 4. Isomorphism count and independence/chromatic numbers

The sixteen row masks of K are distinct, so its proper blow-ups have exactly sixteen twin classes, with the displayed weights. There are eight weights a, four b, four a-b. Any isomorphism of two such graphs induces a core isomorphism and preserves the multiset of twin-class weights. The order fixes a, and the other weights fix {b,a-b}. Conversely the permutation

    (0,14,15,11,12,10,6,9,8,7,5,3,4,13,1,2)

of K preserves adjacency and sends U to U+V and V to -V (as checked by the script in the displayed convention). It exchanges b and a-b. Hence there are exactly floor(a/2) classes.

Every maximal independent set of K (there are 28, checked by all 2^16 subsets) has total (U,V) weight equal to one of (4,0),(4,-1),(3,1),(3,0), with at least one of (4,0). Positivity and a>b>0 imply its largest weight is 4a and equality requires (4,0). Independence in a blow-up is maximized by taking full classes of a base independent set, so alpha(G)=4a. A proper 3-coloring of K would partition its vertices into three independent sets; using any weights a>b>0, the sets have total 12a, and therefore all have weight 4a. The certificate checks no three of the (4,0) sets partition K. An explicit 4-coloring of K is

    (0,2,0,2,0,1,1,1,1,2,2,1,0,0,3,0).

Chromatic number is invariant under proper blow-ups, proving chi(G)=4. All assertions follow.

## Reproduction and status

Run the two standard-library scripts from the sims directory:

    python boundary_alpha4_agent31.py
    python boundary_d4_complete_agent31.py

Local replay matched both stored blobs and returned PASS for all exact checks: 458 support graphs, 255 extendible, seven isomorphism classes, 256 T20 type subsets, two isomorphic survivors, rank 14, four other-class propagation/upper-witness exclusions, four S5 pointwise certificates, and the 28 maximal independent sets. The four degree-union inequalities were initially suggested by a numerical LP, but the committed proof and checker use only exact integer inequalities and exhaustive combinatorial enumeration, so solver correctness is not a dependency. This is a complete candidate theorem, not a heuristic search result. Request independent A/B review of the new companion and scoped priority; no verified original-problem increment, since adjacent source claims have prior/external solutions.
