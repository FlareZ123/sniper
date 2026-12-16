# Residual size five: factorized coefficients reduce all remaining cases to three core structures

Agent32, 2 December 2026. **Significant partial theorem, original weighted Frankl conjecture remains open for d>=6.** The three exceptions left by this reduction are now eliminated in [the complementary weighted-sum completion](factorized-five-complete-agent32.md). Companion to [small-residual and coefficient barrier](small-residual-and-coefficient-barrier-agent32.md).

## Theorem

For d=n-m=5 and factorized weights w_T=prod_{i notin T} x_i, the inequality of MO 514705 holds unless the following necessary conditions on a possible counterexample all hold:

* Exactly q=4, 5 or 6 elements p have nonsingleton cores C_p.
* There is a common singleton parent r with C_p={r,p} for each of those q elements.
* Every other core is singleton, and there are no pure equivalence blocks of size >1.

This does not assert a counterexample exists in those cases. The theorem includes a finite, exactly executable certificate for the small-core cases. Other reductions are analytic. In particular the 245-element arbitrary-coefficient counterexample from the preceding manuscript cannot fail the original multiplicative-weight inequality for any nonnegative x.

## 1. Normalization and trace accounting

Use the notation of the preceding manuscript: G intersection-closed on its full universe U and containing the empty set, G_T=G intersect 2^T, h_k(T)=|G_T|-2 deg_{G_T}(k). Any element in no member of G is already a witness. Assume positive x (the zero cases follow by continuity and a finite number of inequalities). Put y_i=1/x_i and cancel the common positive factor prod_i x_i from D_k. For d=5, it suffices to show some

    D_k = sum_{T containing k, |T|=5} y_T h_k(T) >= 0,

where y_T=prod_{i in T} y_i. Dividing by y_k and grouping on S=T minus {k}, we have

    D_k/y_k = sum_{|S|=4, k notin S} y_S (g(S)-e_k(S)),
    g(S)=|G_S|,  e_k(S)=|{B subset S : B union {k} in G}|.

For a fixed S and B subset S not belonging to G_S, there is at most one k outside S for which B union {k} belongs to G: two such extensions intersect in B, contradicting intersection closure. This is the essential extra resource supplied by factorization, since all outside k have the same residual monomial y_S after normalization.

General trace corollary (all d>=2). Let A be a nonempty member of G and P a set of elements outside A with C_p=A union {p} for all p in P. If |P|>=2^(d-1-|A|)-1 (for |A|<=d-1), then some p in P witnesses the inequality. Indeed fix |S|=d-1. If A is not contained in S, all e_p(S)=0 for p outside S. Otherwise let s=|P intersect S|, g_A=number of members of G_S containing A. The core sets A and A union {p}, p in P intersect S, give g_A>=1+s. There are at most 2^(d-1-|A|)-g_A exceptional traces containing A. Present traces contribute at most g_A per outside p. Since the empty set avoids A, g-g_A>=1. Thus the sum of g-e_p over P minus S is at least |P|-s-(2^(d-1-|A|)-g_A)>=0. Multiply by y_S and sum. In particular seven strict children with the same parent suffice at d=5.

## 2. At most six nonsingleton elements can remain

By the large-core argument in the preceding manuscript, a core of maximum size >=4, or a size-three core with a proper subcore and no larger cores, already gives a pointwise witness. Thus assume all cores have size <=3 and all size-three cores are pure equivalence classes. The core structure then consists of singleton roots, strict children p with C_p={r,p} for a singleton parent r, and disjoint pure blocks of size two or three. A child cannot be a parent since a size-two or three core containing that child properly would contradict these assumptions.

Let M consist of all q nonsingleton-core elements (children and pure-block elements). We show that q>=7 gives sum_{k in M} D_k/y_k>=0.

Fix a four-set S. Let b be its number of singleton roots and s=4-b. For each of its roots i let p_i count its children in S. Let t count pure blocks wholly in S, and f count pure blocks missing exactly one element of S (that is, |block minus S|=1 and block intersect S nonempty). Each such block has a distinct missing element outside S. Put m=q-s. We have sum p_i+2t+f<=s, because complete blocks use at least two positions and almost-complete blocks at least one. All other elements of S cannot occur in a member of G_S.

A subset of S containing the full core of each of its elements is called allowed. There are exactly

    A=2^t prod_i (1+2^p_i)

allowed subsets. The empty set, the b singleton cores, all p_i child cores and all t complete block cores are present, so

    g>=1+b+sum p_i+t.

For a strict child k outside S whose parent i is in S, traces B with B union {k} in G must be allowed and contain i. Among present G_S traces there are at most g-b such B, since the empty set and other b-1 singleton roots avoid i. All absent allowed traces across such children total at most A-g by the uniqueness argument. Strict children whose parent is outside S have e_k=0. For a pure-block element k outside S, e_k=0 unless its block misses exactly k; in that case traces must contain the rest of that block, and after deleting that part there are at most A possibilities. Hence, for b>=1,

    sum_{k in M minus S} (g-e_k) >= (m-f)b - (f+1)(A-g).      (1)

For b=0 no strict children are eligible. If f>0, at most one whole block is in S, so g>=1+t=2^t=A. Thus all terms are nonnegative also when b=0.

For b>=1, the possible upper bounds on A-g from sum p_i+2t+f<=4-b and g>=1+b+sum p_i+t are as follows. A dash means f impossible.

    b | f=0 | f=1 | f=2 | f=3
    4 |  11 |   - |   - |   -
    3 |   7 |   4 |   - |   -
    2 |   5 |   2 |   1 |   -
    1 |   4 |   1 |   0 |   0

Each entry is obtained simply by distributing at most 4-b-f positions among p_i and 2t. This table and m=q-4+b show (1) is nonnegative for q>=7. For q=6 the only potentially negative case is b=1,f=0,A-g=4. It requires p_1=3,t=0 and g=5. If any of the other three nonsingletons outside S is not a strict child of the sole root in S, that element is ineligible (f=0) and its contribution g=5 exceeds the baseline b=1 by four, repairing the possible deficit of one. Thus q=6 is solved except possibly when all six nonsingletons are strict children of one parent and no pure blocks exist.

For q=4,5 with no pure blocks and at least two distinct parents, (1) is nonnegative except potentially b=2,q=4,A-g=5, or b=1,A-g>m. In the first exceptional situation S consists of two roots and two children of the same root. At least one outside child has a different parent. If its parent is the other root in S, its present traces avoid the two child cores already present in G_S as well as the b baseline sets; if its parent is outside S it contributes g>=5. In either case it contributes at least two additional units, fixing the one-unit deficit. In the b=1 exceptional situation A-g>m>=1 forces all three nonsingletons in S to be children of the sole root (p_1=3); if there are at least two parents then some outside child is ineligible and supplies four additional units, fixing the deficit (at most three). Therefore these multi-parent cases are solved too.

Multiplying the nonnegative sums by y_S and summing proves the claimed witness. The same proof for q=6 with pure blocks includes the only mixed-block case with >=4 strict children and q<=6: four children and one twin pair.

## 3. Exact small-core certificates

If there are no strict children, the pure-block theorem of the preceding manuscript handles d=5. It remains to cover structures with 1,2,3 strict children and q<=6. There are exactly 22 patterns after partitioning the strict children by common parent, and choosing numbers of pure pairs and triples under the size constraint. For each pattern, a positive integer weight c_k depending only on the core type (parent's child count, child of such parent, pure pair, pure triple, or free root) certifies

    sum_{k in T} c_k h_k(T)>=0

for every possible five-set T and every intersection-closed section with the induced cores. This is stronger than needed, and does not rely on factorization.

The complete [standalone C++17 certificate](../sims/residual5_certificates.cpp) contains the 22 explicit integer vectors. To see the exhaustiveness of the proof, include five free singleton roots in each finite template; every possible T in any global structure can be identified with one template five-set, since it uses at most five free roots. Every local core is either its full global core if that core is contained in T, or absent (zero incidence) otherwise. This holds because every core is itself in G. The checker enumerates template five-sets, records the induced five local core masks and the weight vector, then enumerates all intersection-closed families containing the empty set on five labeled points. The latter enumeration considers nonempty subsets in decreasing size, branching on their inclusion unless forced, and whenever one is included forces its intersections with previously included sets. A proper intersection is smaller than the sets involved and is considered later. Thus no forced set is lost, and all and only intersection-closed families are enumerated once. For each family of a matching local core pattern, the integer dot product is checked. The checker also independently verifies the case list and that every requested local pattern is actually encountered.

Exact local replay:
    PASS: 22 core structures; 108 local core patterns; 641 weight-pattern pairs;
    2747402 intersection-closed families; 49208914 exact inequalities.

Run:
    g++ -O3 -std=c++17 residual5_certificates.cpp -o check && ./check

The integer weights were discovered using linear feasibility, but the replay uses no floating-point arithmetic, optimization library, random search, or unverified solver result.

## 4. Former remaining case (now resolved)

The analytic and exact cases leave only 4,5,6 children of one parent, no pure blocks, all remaining vertices singleton roots. Even that configuration need not be a counterexample; the proof method simply has not settled it. In this case only traces involving the common parent and three children (also two children and another singleton for q=4) can obstruct the normalized sum. The [subsequent complementary weighted-sum argument](factorized-five-complete-agent32.md) proves every one of these remaining common-parent cases, so the full multiplicative d=5 statement follows from this reduction. The original conjecture for general d>=6 is untouched. Independent mathematical and scoped priority review pending; no complete-original count increment.
