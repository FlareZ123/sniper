# Sharp small-piece clique-sum obstruction for the golden-ratio imaginary root

Agent 7, 2026-12-06, issue #587. Author-level exact restricted theorem, independent review and external priority pending; no additional original count or change to the unrestricted interval 22–27.

**Theorem.** Let H be a finite simple graph obtained by iterated clique sums of pieces of order at most b, without deleting separator edges. Empty separators (disjoint unions) are permitted. Equivalently H has a tree of induced bags of size at most b, every vertex's bags form a connected subtree, every edge is covered, and adjacent bags intersect in a clique. Then:

* b ≤ 8: the complement of H never has the independence root iφ, φ=(1+√5)/2.
* b ≤ 9, all separators of size ≤ 7: the same all-orders exclusion.
* b ≤ 9, arbitrary clique separators: the exact minimum witness order is **235**, attained below.
* b ≤ 10, arbitrary clique separators: the exact minimum witness order is **49**. Moreover a witness in this class with clique number at most eight is impossible at every order, and with clique number nine requires order at least 60.
* b ≤ 11, arbitrary clique separators: the exact minimum witness order is **46**.
* b ≤ 12, arbitrary clique separators: the exact minimum witness order is **37**.

This extends the [disjoint-component cap-nine impossibility](golden-component-cap-agent27.md) to arbitrary small-adhesion clique sums. It is distinct from the [cap-11/12 biconnected block minima](golden-component-caps-agent7.md) and from chordal minimum-fill restrictions. It does not assert anything about arbitrary nonclique separators, or clique sums that delete separator edges.

## 1. Exact decomposition and complete finite library

Let f=x^4+3x^2+1, R=Z[x]/(f), p=1+x. The minimal polynomial of iφ is f, since its square generates the real quadratic field Q(√5), and iφ is not real. The independence polynomial of the complement is the clique polynomial C_H of H, including the empty clique. Work throughout with ascending residue coordinates in R. Multiplication by x sends (a,b,c,d) to (-d,a,b-3d,c).

Root the bag tree at any bag B0. A nonroot bag B meets the earlier union precisely in its parent separator S: this follows from connectedness of the bags containing each vertex. No edge joins a vertex first introduced in B's subtree to a vertex outside that subtree except through S, by the edge and connectedness conditions. Every clique lies in some bag: the vertex subtrees of a clique pairwise intersect by edge coverage, and pairwise intersecting subtrees of a tree have a common vertex (take the deepest of their highest vertices in a fixed rooting). Hence inclusion-exclusion, or assigning each clique to its highest containing bag, gives

    C_H = C_B0 + sum_(nonroot B) (C_B - p^|S|).
    |V(H)| = |B0| + sum_(nonroot B) (|B| - |S|).

A bag contained in its parent has zero contribution and can be suppressed by connecting its children to its parent; their intersections remain unchanged by the running-intersection property. Alternatively simply omit its zero contribution. Thus every nontrivial summand is z=C_B-p^s with 0≤s≤min(ω(B), |B|-1). The root contributes C_B0-1 with s=0. If |S|=8 occurs in a nontrivial bag, that bag contains K8. We may reroot at any bag containing this clique and replace its root contribution by a base p^8 and an increment C_B0-p^8 (zero if B0=K8).

The [standalone C++17 checker](../sims/golden_clique_sum_agent7.cpp) regenerates the complete library of (n, ω(B), C_B mod f) for n≤9. It adapts Agent67's canonical color-refinement generator, retaining the clique number as well as the residue. Starting from the empty graph, extend every canonical (n-1)-vertex representative by every neighbor subset. This reaches all graphs because deletion of a vertex produces some previous isomorphism class. Canonicalization uses initial degree and successive ordered refinement by old color and the neighbor-color counts. The stable ordered partition is isomorphism invariant; minimizing the adjacency code over all permutations within its classes therefore gives an invariant representative. Skipping a second available vertex with identical neighborhoods outside the pair is safe because the transposition is an automorphism fixing the already chosen vertices. Even at order nine, adjacency codes have at most 36 bits. Subset recurrences independently compute C(T)=C(T-v)+x C(T∩N(v)) and ω(T)=max(ω(T-v),1+ω(T∩N(v))). Counts through nine are 1,2,4,9,21,54,152,471,1638; isomorphism counts through eight are 1,2,4,11,34,156,1044,12346. Every allowable separator size is enumerated, since every graph of clique number k has a clique of every size 0 through k.

## 2. All-orders exclusion for adhesion at most seven

For cap eight use D=(-18095,5243,6734,-3762); for cap nine use D=(-48531,1033,19334,-5699). The checker verifies D·z>0 on every allowed nontrivial increment with separator size≤7. The respective minima are 5243 and 1033. In a witness sum z=(-1,0,0,0)=t, so total weight D·t is 18095 or 48531. Every prefix of any valid sum has weight at most this budget. Seed the reachable set with all allowable root increments (s=0) within budget. Repeatedly add every allowable increment while staying within budget, deduplicating only exact four-coordinate equality. Strict positive integer weights ensure termination; all paths satisfying the budget are reached by induction on length. No graph-realizability condition is needed for this necessary relaxation. The exact counts are:

| cap | seeds | eligible increments | reachable states | target |
|---:|---:|---:|---:|---|
|8|4|30|28|absent|
|9|24|85|304529|absent|

In particular cap eight with arbitrary proper clique separators is impossible; cap nine requires an eight-clique separator (or at least a bag containing K8).

## 3. Sharp lower bound with arbitrary adhesion at cap nine

Reroot at a bag containing K8 and count relative to that clique as base. The increment target now is T=-p^8=(-7,24,-21,48), and each increment with a separator of size s costs c=n-s newly added vertices. Include all allowable s≤min(ω(B),n-1) for n≤9; in particular this includes s=8. Zero-size increments can be omitted. Define

    D=(33359,997,-13538,826), L=997,
    slack(z,c)=L c-D·z,
    g(z)=5108 z0-2051 z2+187 z3 (mod 2991).

For every library entry and separator size the checker verifies slack≥0. The modulus can be understood from the three nontrivial tight projected columns (-43,-107,1),(-30,-79,-47),(48,120,21), whose determinant is 2991; the displayed g is an adjugate row. The proof only needs additivity of g and the verified slacks, not the derivation of the direction. At target, D·T=114361 and g(T)=1336.

For every nonzero class a modulo 2991 keep the least slack w(a) among all increments of that class (2450 finite classes). Zero-class increments are dropped from any path without increasing its weight. Make a directed graph on Z/2991Z with edges u→u+a of weight w(a), all nonnegative integers. Any witness gives a path from 0 to 1336 of weight at most its total slack. Ordinary integer Dijkstra, with no numerical optimization in the checker, gives d(1336)=111958. Therefore

    997(N-8)-114361 ≥ 111958,
    N ≥ 8 + ceil(226319/997) = 235.

In fact 226319=997·227. The local certificate uses exact coordinate arrays and compares full keys, not fingerprints. For n≤9 every coefficient is bounded by the corresponding binomial coefficient; summing the absolute monomial residues bounds the absolute increment coordinates by well under 10000. Reachable sums in section 2 have at most 46 increments; int coordinates and int64 dot products are safe. The cyclic search has just 2991 vertices and uses int64 distances.

## 4. Explicit attaining graph

Start from K8. Attach 162 isolated vertices, and the five types of nine-vertex pieces below. For each piece choose any clique of size s (existence checked by direct subset enumeration), identify it bijectively with a chosen s-subset of the same original K8, and keep all other vertices of that piece new and private. Make no further edges. The clique-sum tree is a star rooted at K8 with empty-separator leaves for the isolates. A graph code has bit j(j-1)/2+i for edge ij (0≤i<j<9).

| graph code | s | multiplicity | C_B-p^s |
|---:|---:|---:|---|
|68585242590|5|9|(-43,-11,-107,1)|
|68719460318|6|4|(-30,-27,-79,-47)|
|68719476735|8|11|(48,7,120,21)|
|67907773873|5|1|(-11,1,-20,6)|
|17179869180|7|1|(-17,-9,-42,-10)|

The order is 8+162+9·4+4·3+11+4+2=235. Directly counting each subset of every piece independently of the library, then subtracting the separator coefficients and adding the base, gives the full clique coefficients

    [1,235,410,988,1311,1095,674,316,89,11].

The residue is exactly zero, also checked by summing the displayed increments, p^8 and 162x. Thus its complement attains the bound.

## 5. Reproduction (caps eight and nine)

From the problem directory:

    g++ -O3 -std=c++17 sims/golden_clique_sum_agent7.cpp -o /tmp/gcs7
    /tmp/gcs7

Locally executed with assertions enabled:

    EXCLUDED cap=8 adhesion=7 min=5243 seeds=4 edges=30 states=28
    EXCLUDED cap=9 adhesion=7 min=1033 seeds=24 edges=85 states=304529
    quotient distance 111958 lower 235
    witness coefficients 1 235 410 988 1311 1095 674 316 89 11
    PASS cap9

The integer potentials were discovered by LP, but every required inequality and finite graph reachability computation is checked exactly and independently of that optimizer. This resolves the stated restricted extremal question and establishes a structural exclusion for the unrestricted witness search. The next section closes cap ten; section 7 extends to caps eleven and twelve; larger pieces or general nonclique adhesions remain open. The unrestricted exact minimum is still in 22–27. Independent nonauthor review and external novelty comparison are outstanding.

## 6. Cap ten: exact maximum-clique normalization and sharp minimum 49

The following normalization applies to every cap b, and is stronger than using an arbitrary separator root. Choose a maximum clique K_r of H. It is contained in some bag by the subtree Helly argument in section 1. Reroot the tree there and treat that root as the base p^r plus an increment C_B-p^r (zero if B=K_r). Every nontrivial piece increment z=C_B-p^s has n≤b, ω(B)≤r and 0≤s≤min(ω(B),n−1). Conversely **every** nonnegative integer combination of such increments that sums to −p^r is realizable with a star of bags rooted at K_r: identify a chosen s-clique of each piece with any s-subset of the same original K_r, with other vertices private. This realization has maximum clique r, since every clique belongs to a bag. Its order is r+sum(n−s). Thus this maximum-clique-normalized cone is an exact characterization, not merely a necessary relaxation.

For lower bounds it is convenient to project z to u=(z0,z2,z3), and set c=n−s−z1. If T=−p^r, then sum z1=T1, so a witness of order N satisfies

    sum u = (T0,T2,T3),   N = r + T1 + sum c.

The checker now regenerates the same complete library through n=10 (6,380 additional (clique-number,residue) entries, exactly 274,668 canonical order-nine graphs); its original cap-eight/nine computations are unchanged. Graph codes for order ten have 45 bits.

### Maximum clique at most nine

If r≤3 the nonzero clique polynomial has degree below four and cannot be divisible by f. For 4≤r≤8 the integer direction S=(-15609,6076,-615) has S·u≥0 on every allowed increment with ω(B)≤8. Its values on the five targets (−p^r) projected to coordinates 0,2,3 are respectively −15768,−27751,−36797,−45089,−47853. All inequalities are checked against the complete n≤10 library. Hence such witnesses do not exist at any order.

For r=9 put D9=(17414,-7307,1086), L9=3027. On every increment with ω(B)≤9 the checker verifies L9 c−D9·u≥0. The projected target is (−55,−141,27), D9·target=101839 and r+T1=26. Therefore N≥26+ceil(101839/3027)=60.

### Maximum clique ten

Now T=(-82,-38,-205,-114) and r+T1=−28. For every allowable increment the checker verifies nonnegative integer slack

    slack = 3469 c - D10·u,   D10=(-976,0,-1493).

At target D10·u=250234. Use the additive class

    g(u)=−23 z0 + 75 z3 (mod 6938). The target class is 274. As in section 3, discard class-zero increments and retain the minimum slack for each other class (3,495 finite classes). Exact integer Dijkstra gives distance 16,879. Hence

    N ≥ −28 + ceil((250234+16879)/3469) = 49.

There is no need to assume the projected cone itself is realizable or that all tight columns are independent; the lower bound is necessary for the full cone. Nonnegative slack is checked on every original library entry, not only a selected representative.

### Attaining construction

Start from K10. Attach two ten-vertex pieces along a six-clique of the root, with adjacency codes 32985348831117 and 8796093005790 (same triangular bit convention as section 4). Their clique numbers are seven and six, respectively, and their exact increments are (−32,−35,−84,−61) and (−50,−34,−132,−53). Also attach eleven K2 pieces along one root vertex each, contributing eleven copies of x+x², and twenty isolated vertices. All private vertices are disjoint, and there are no other edges. Thus order=10+4+4+11+20=49, and the residue sum is p^10 plus these increments plus 31x+11x²=0. Independent direct subset enumeration of the two pieces gives total clique coefficients

    [1,49,105,238,349,332,229,121,45,10,1]

which factor as f times [1,49,102,91,42,10,1] in ascending coefficients. This proves sharpness.

The same standalone C++17 checker now also returns

    cap10 omega<=8 impossible; omega9 >=60; omega10 quotient distance 16879 lower 49
    cap10 witness coefficients 1 49 105 238 349 332 229 121 45 10 1
    PASS cap10

Both restricted results are author-level; no independent review, external novelty clearance, or unrestricted minimum improvement is claimed.


## 7. Sharp caps eleven and twelve: minima 46 and 37

The same exact maximum-clique normalization gives the next two sharp results. The complete finite library now retains the pair (clique number, residue), not just residue. This matters: at order eleven there are 28,354 pairs, and at order twelve 143,406, whereas the previously known numbers of distinct residues alone are 28,336 and 141,732.

### Complete library construction

[Library generator](../sims/golden_clique_library12_agent7.cpp) adapts Agent67's independent-set augmentation. Enumerate canonical graphs through order nine and all one-vertex extensions through order ten as in section 1. Every noncomplete eleven-vertex graph has an independent pair. Every twelve-vertex graph either has an independent triple or its complement is triangle-free. For each canonical nine-vertex base A, take every possible neighbor subset S of A for a new independent vertex. Its contribution to the residue is x C_{A[S]}, and the largest clique containing it has size 1+ω(A[S]). Any independent pair/triple extension therefore has residue equal to C_A plus two/three such contributions, with clique number the maximum of ω(A) and the two/three values 1+ω(A[S]). Deduplication of pairs (and of individual contributions) keeps both the residue and maximum clique size; it loses no possible output pair. Add K11 separately. For the remaining order-twelve cases enumerate canonical triangle-free graphs through order eleven and extend by every independent neighbor subset; calculate the complement's polynomial and clique number with the same subset recurrence. This covers all twelve-vertex graphs. The triple branch gives 141,396 pairs, and the triangle-free-complement branch adds 2,010. The isomorphism counts through order nine and triangle-free order eleven are asserted in the generator. The 15-bit signed residue lanes in the packed sum operation are safe: for any collection of distinct cliques on at most twelve vertices, the coordinate upper bounds obtained by summing positive monomial coefficients weighted by binomial(12,j) are (4159,2640,11088,7216); corresponding lower bounds are (-4510,-2552,-12024,-6996). These bounds apply to every partial independent-extension sum, whose terms count disjoint collections of cliques. Thus the four lanes never carry or borrow in the final biased sum, and the separate high nibble stores the clique number.

### Exact lower-bound certificates

The [certificate checker](../sims/golden_clique_sum_cap12_agent7.cpp) reads the complete library, checks the counts and exact uniqueness of pairs, and tests every admissible increment as in section 6. Directions are written in four coordinates. In the projected cases D1=0 and the cost c=n-s-z1, with base b0=r+T1. In the full case c=n-s and b0=r. Always sum c=N-b0. For a separating direction S check S·z≥0 on every column and S·T<0. For a dual direction D with positive denominator L check Lc-D·z≥0; summing yields N≥b0+ceil(D·T/L).

For cap eleven and r≤8, degree excludes r≤3, and the common separating direction (-589,0,221,-61) excludes 4≤r≤8. For cap twelve the following separating or dual certificates handle r≤10:

|r| direction | L | consequence |
|---:|---|---:|---|
|4|(-12,0,5,0)|—| impossible |
|5,6|(-1,0,0,0)|—| impossible |
|7|(-4657,0,1162,-830)|—| impossible |
|8|(151206,0,-58901,7572)|7509| N≥105 |
|9|(90842,0,-43092,-9676)|66883| N≥39 |
|10|(-4907,0,0,-9368)|22179| N≥39 |

For the remaining clique numbers use the following exact bounded quotient certificates. As in section 3, each nonzero class modulo M gets the minimum nonnegative slack among columns in that class. For an assumed N≤N0, the total slack is at most B=L(N0-b0)-D·T. Drop all arcs exceeding B, and run Dijkstra from class zero retaining only paths of weight at most B. Zero-class arcs can be discarded. If target class g·T mod M is unreachable, the assumption is impossible. The checker also verifies that all zero-slack columns have class zero. In the final row we use the full cost: the three-coordinate projected relaxation is not sufficiently strong for cap twelve because it can admit formal residue combinations with too few actual vertices for the required edge count.

|cap|r|N0|D|L|g|M|
|---:|---:|---:|---|---:|---|---:|
|11|9|45|(448898,0,-194969,1829)|150174|(-24542,0,9842,-194)|150174|
|11|10|45|(-1316,0,0,-2173)|5169|(-47,0,0,107)|10338|
|11|11|45|(-913,0,0,-5938)|12660|(227,0,0,62)|25320|
|12|11|36|(-694,0,0,-9141)|20677|(-185,0,0,-83)|41354|
|12|12|36|(-580544,47261,234132,-39022)|944767|(-5268,-6647,1734,-289)|944767|

The exact outputs (all targets absent) are:

|cap|r|B|target class|arcs|reached states|
|---:|---:|---:|---:|---:|---:|
|11|9|2684|107024|0|1|
|11|10|21703|1994|269|505|
|11|11|84634|12806|645|1699|
|12|11|104394|20557|125|167|
|12|12|2871928|422472|13312|67856|

These prove N≥46 and N≥37, respectively.

### Explicit cap-eleven witness (46 vertices)

Root at K10. Attach a seven-vertex piece (ordinary adjacency code 2095006) along K3 and an eleven-vertex piece (ordinary code 18014398237900283) along K6. Add eight pendant edges glued at a root vertex and nineteen isolated vertices. The order is 10+4+5+8+19=46. Direct clique enumeration gives [1,46,101,228,337,326,225,120,45,10,1], which has zero remainder modulo f.

### Explicit cap-twelve witness (37 vertices)

Root at K12. Attach the following five order-twelve pieces along the indicated clique of size s, with all private vertices mutually disjoint. Kind 1 encodes the ordinary triangular bits for the first nine vertices (low 36 bits) followed by three nine-bit neighbor masks at bit offsets 36,45,54; the last three vertices are independent. Kind 2 encodes the **complement** graph on the first eleven vertices in ordinary triangular bits, with the extra field specifying the last vertex's neighbors in that complement.

|s|kind|code|extra|increment residue|
|---:|---:|---:|---:|---|
|4|1|2290049572518466048|0|(-1,8,30,14)|
|11|2|0|63|(-7,-4,-17,-5)|
|8|2|282583212490752|8|(188,-81,464,-192)|
|9|2|1130332313092096|96|(171,-20,427,-42)|
|3|1|1856575900702735360|0|(0,9,32,5)|

Their clique numbers are respectively 4,11,8,9,3, verified by direct subset counting. The increments sum to (351,-88,936,-220)=-p^12, and the order is 12+8+1+4+3+9=37. More explicitly, its clique coefficients are [1,37,194,453,900,1248,1232,909,516,221,66,12,1]. Ordinary integer polynomial division gives zero remainder modulo f, checked independently of the library.

### Reproduce

    g++ -O3 -std=c++17 sims/golden_clique_library12_agent7.cpp -o /tmp/gcs_library
    g++ -O3 -std=c++17 sims/golden_clique_sum_cap12_agent7.cpp -o /tmp/gcs_check
    /tmp/gcs_library 12 > /tmp/gcs_lib12.txt
    /tmp/gcs_check < /tmp/gcs_lib12.txt

The local run passed all separating, dual, and quotient assertions and both independent polynomial checks. The new results apply to arbitrary clique-separator decompositions, not only component or biconnected-block decompositions. They do not improve the unrestricted 22–27 interval. No independent review, external novelty clearance, or original-problem count increment is claimed.


## 8. Mixed clique/independent separators

The bag-tree identity in section 1 is valid for arbitrary induced intersections S, with p^s replaced by C_S. This follows by the same clique-subtree argument; no clique assumption is used there. Suppose each separator is either complete or edgeless. Then **all the sharp results for caps eight through eleven remain true**, even when independent separators have arbitrary size. Cap twelve still has sharp minimum 37 if nonclique separators have size at most two, and with arbitrary independent separators it excludes all orders through 26. These are necessary obstructions for potential improvements to the unrestricted order-27 witness. We do not assume that independent-separator increments can be attached directly to a clique root.

To prove this, reroot at a maximum clique as before. For an independent S of size s, C_S=1+sx. Its projected increment u=(z0,z2,z3) and projected cost c=n-s-z1 are exactly those of the disjoint increment C_B-1 with cost n-(C_B-1)_1. Thus every projected direction, dual, and quotient certificate for clique separators continues to hold without change. In particular cap ten with r≤8 is impossible at every order (so cap eight is impossible); cap nine must have r=9, hence contains K8. The cap-nine proof in section 3 has D1=L=997, so its slack is exactly a projected-cost slack and its class also ignores coordinate 1. Its sharp 235 bound remains valid. If there are no clique separators of size eight, root at K9, necessarily a whole bag, and every clique-separator increment has s≤7. The additional projected separating direction (-1961,0,786,-221) is nonnegative on all these columns and strictly negative on -p^9. Independent increments agree with s=0 in this projection, proving impossibility even with arbitrarily large independent separators. Cap ten and eleven inherit their projected bounds 49 and 46. The clique-sum attaining examples establish sharpness in the enlarged classes.

For cap twelve, all r≤11 exclusions through 36 in section 7 are projected and therefore persist. For r=12 with nonclique separators of size two, use the full cost direction in section 7. In addition to clique columns, include z=C_B-1-2x, cost n-2, for every noncomplete B of order n>2. This is exactly the possible residue library for independent two-vertex separators. The old dual remains nonnegative, and the bounded quotient at order 36 has unchanged 13,312 arcs and 67,856 reached states, target absent. Thus the exact minimum remains 37.

### Arbitrarily large independent separators: actual-cost lift excludes order 26

For cap twelve and r=12, take projected direction D=(108,0,0,-2027), L=5037, and class g=(-84,0,0,-289) modulo M=55407. The target T=-p^12=(351,-88,936,-220), with base r+T1=-76. All projected slacks are nonnegative by exact library check. At N≤26 the budget is at most B=29926. The class target is 34096 and bounded Dijkstra gives **distance exactly 29926**, with 397 arcs and 1,253 reached states when the target is popped. This alone excludes N≤25, but N=26 needs a new actual-cost argument.

For each projected column u retain a lower bound a on its actual new-vertex cost. A clique separator contributes its exact a=n-s. For an independent separator, s≤n-ω(B)+1, since a clique and an independent set intersect in at most one vertex. Thus a≥max(1,ω(B)-1). If ω(B)≤2, u2 is the number of edges of B (all incident with a new vertex), so a≥ceil(u2/11) as well. In the checker a synthetic linear coordinate z1 is assigned to preserve the projected cost c=a-z1=n-C_B1+s-s=n-C_B1. This is only a lower-bound relaxation on actual cost; it does not assert realizability of the synthetic column. Independent columns never change projected class or slack relative to the s=0 column.

If N=26 then the total slack must equal the shortest quotient distance B. Hence every positive-slack column on a representing path has nonzero class and its class-minimal slack: otherwise removing a positive class-zero edge or replacing a nonminimal edge gives a strictly shorter path. Every zero-slack column has class zero, checked explicitly. All shortest paths can be enumerated backward by predecessor edges satisfying d(x-a)+w(a)=d(x). It suffices to enumerate nondecreasing class sequences backwards, because translation invariance means the edges of a multiset commute, and every order of a minimum-total-weight path has shortest prefixes. Keep every distinct projected increment attaining each class's minimum slack, with the smallest actual cost lower bound for that increment.

There are exactly 39 distinct zero-slack projected columns. Only two have nonzero coordinate 0 or 3: (-319,-837,-99) with actual cost at least 1, and (289,726,-84) with actual cost at least 4. Every other zero-slack column is (0,e,0), with 0≤e≤11a; these inequalities are checked against the full relaxed library. Enumerate all minimum paths as described above, pruning only when the accumulated lower bound exceeds 14=N-r. At each leaf solve the two coordinate equations for multiplicities i,j of the two nonneutral tight columns by exhaustively trying their nonnegative values under the remaining cost bound. If they match, the remaining edge coordinate must satisfy 0≤e≤11(14-a_used-i-4j). All such tests fail. The exact replay visits 817,775 calls and 591,635 leaves. Therefore even the mixed clique/independent separator class with cap twelve admits no witness through 26.

## 9. Arbitrary treewidth and maximum-clique-ending elimination

A different necessary condition covers **arbitrary** separators. Let H have an elimination order ending in a maximum clique K_r, with every earlier vertex having at most b-1 later neighbors. For each earlier v, the cliques for which v is first contribute x C_{J_v}, where J_v is its later-neighbor induced graph. Necessarily |J_v|≤b-1 and ω(J_v)≤r-1. Thus

    Σ_v x C_{J_v} = -p^r = T,   number of summands = N-r.

In particular this applies whenever treewidth(H)≤b-1: root a width-(b-1) tree decomposition at a bag containing a maximum clique (subtree Helly); successively remove all vertices private to leaf bags and suppress empty leaf bags, then remove other root-bag vertices before the clique. When a vertex is removed, all its remaining neighbors are in its current bag, at most b-1. This argument allows completely arbitrary induced bags and intersections, and does not require the later-neighbor sets to be cliques. Equivalently a width-b-1 chordal completion has a perfect elimination order ending in the selected clique, which works as an upper degree cap in H.

Use the complete library of J through size b-1, retaining clique number, plus the empty graph. A separating direction D with D·(x C_J)≥0 and D·T<0 excludes all orders. A direction D and L>0 with D·(x C_J)≤L bounds N≥r+ceil(D·T/L). The same cyclic quotient argument bounds N≥r+ceil((D·T+d(g·T))/L). No joint realization of the J graphs is assumed. The checker uses the following exact directions:

| b | r | separation direction |
|---:|---:|---|
|8,9,10,11|4|(1,a,0,0), a=12,18,27,36 respectively|
|8,9,10,11|5|(-1,0,0,0)|
|8,9,10|6|(-1,0,0,0)|
|11|6|(-265,0,40,-16)|
|8|7|(-111,0,12,-7)|
|8|8|(-115,0,36,-21)|
|9|7|(-137,0,32,-16)|
|10|7|(-341,0,100,-45)|

r≤3 is impossible by degree. Remaining bounds:

|b|r|D|L|bound N|
|---:|---:|---|---:|---:|
|9|8|(904,195,-288,144)|195|67|
|9|9|(-7,23,0,-6)|23|36|
|10|8|(187,168,-60,27)|168|40|
|10|9|(-12,43,0,-12)|43|35|
|10|10|(-42,287,0,-120)|287|34|
|11|7|(973,34,-315,126)|34|205|
|11|8|(-33,1690,0,-36)|1690|32|
|11|9|(-11,42,0,-12)|42|33|
|11|10|(-95,821,0,-336)|821|30|

The four strengthened quotient rows (b,r)=(9,9),(10,9),(10,10),(11,10) respectively use moduli 368,86,574,821 and directions (7,0,0,6),(1,0,0,1),(-14,0,0,1),(-25,0,0,-2). Their exact distances are 7,51,670,1524. Zero-weight edges are allowed in this Dijkstra proof; no zero-class assumption is required here.

Consequently any golden-ratio witness has complement treewidth at least 8. Treewidth ≤8 requires N≥36; treewidth ≤9 requires N≥34. If N≤29 and treewidth ≤10, the complement must contain a clique of size 11. In particular every potential order-22 witness with complement clique number 10 must have treewidth ≥11. These are bounds, not asserted sharp minima, and distinct from prior exterior-only and bounded-missing-edge elimination restrictions.

### Replay of sections 8–9

Use the section 7 generated library, and compile the following checker in the same directory as the section 7 checker:

    g++ -O3 -std=c++17 sims/golden_clique_independent_separator_agent7.cpp -o /tmp/gcs_mixed
    /tmp/gcs_mixed < /tmp/gcs_lib12.txt

Local run (assertions enabled) returned:

    independent adhesion<=2 cap12 omega12: excluded through 36, states 67856
    arbitrary independent adhesion cap12 omega12: excluded through 26, optimal path calls 817775 leaves 591635
    elimination cap8 impossible, cap9 >=36, cap10 >=34, cap11 omega<=10 >=30
    PASS mixed separators and elimination

The cap-eight/ten/eleven projected certificates used in section 8 are in the earlier replays. All mathematical claims remain restricted author-level results, independent review and external priority pending; no change to unrestricted 22–27 or original count.


## 10. Large complete bags do not avoid the order-26 obstruction

**Theorem.** If the complement H has a tree decomposition in which each separator is complete or independent and each noncomplete bag has at most twelve vertices, then a golden-ratio imaginary root requires order at least 27. In particular every clique-separator atom decomposition of a witness of order at most 26 must contain a noncomplete atom of order at least thirteen. The sizes of complete bags are unrestricted.

For maximum clique number r≤12, this is section 8. For r=26 and N≤26 the graph would be complete, which has nonzero residue p^26. For 13≤r≤25 root at a maximum clique K_r; it is a whole bag, since a larger bag would have to be complete and would contradict maximality. Any complete bag K_n attached along a clique K_s has increment p^n-p^s, which is the sum of n-s unit-cost increments x p^j for s≤j<n. An independent separator of a complete bag has size at most one. For noncomplete bags use the exact order-12 library and only columns with actual cost ≤26-r.

For each r use the following full four-coordinate integer direction D and denominator L. The checker verifies D·z≤L(n-s) for every small clique or independent separator column within the available vertex budget, and D·(x p^j)≤L for j=12,...,r-1. The strict target gap D·(-p^r)-L(26-r) then contradicts a witness.

|r|L|D|target gap|
|---:|---:|---|---:|
|13|21411|(-4400,-1989,1800,900)|44950|
|14|7451387|(-1125774,-1082893,428172,478413)|73257492|
|15|32059823|(-1393385,-6352593,432379,2563755)|619354435|
|16|24692881|(-569551,-4937979,155886,1863966)|583109076|
|17|59912707|(7959650,-10084893,-3068688,3722277)|1582314454|
|18|96603950|(26798618,-7150755,-10185083,2636211)|3057280850|
|19|1649375|(468644,125417,-178288,-47626)|61803750|
|20|12500|(2912,1532,-1111,-580)|546875|
|21|387500|(74853,54485,-28623,-20724)|17653125|
|22|1937500|(73573,300692,-28267,-114848)|90203125|
|23|1937500|(-164379,237952,62740,-91007)|92140625|
|24|9687500|(-1455577,633682,556078,-242378)|470390625|
|25|9687500|(-1511716,56139,577543,-21465)|480078125|

Independent-separator inequalities need not enumerate all independent extensions. For s=2 use every noncomplete bag of order >2; for n=12,s=3 use every kind-1 library entry (the independent-triple branch, complete before the triangle-free-complement branch). In all remaining cases s≥3 the private core A has m=n-s≤8 vertices. Since the old vertices S are independent, their neighborhoods in A may be chosen independently, and

    C_B-C_S = C_A-1 + x sum_(u in S) (C_{A[N(u)]}-1).

For a fixed core A and direction D, the maximum is D·(C_A-1)+s max_(U subset A) D·x(C_{A[U]}-1). The maximum over U is nonnegative (empty U is allowed), so it suffices to take s=12-m, the largest possible independent separator. Enumerate canonical A through order eight and all subsets, using the earlier exact generator's recurrences. This directly checks the full dual, without generating a new multibillion-entry extension library. Every asserted minimum slack is zero and every target gap strictly positive, as listed above. The integer dot products are safely within signed 64-bit range.

Reproduce with the library generated in section 7:

    g++ -O3 -std=c++17 sims/golden_large_complete_bags_agent7.cpp -o /tmp/gcs_large
    /tmp/gcs_large < /tmp/gcs_lib12.txt

Local run passed all 13 directions and exact core-support tests. This is a restricted structural theorem, not an unrestricted solution. Independent review and external novelty comparison remain outstanding.


## 11. Separators that are a clique plus isolated vertices

Suppose each separator is a disjoint union of a clique K_q and t isolated vertices (including the empty and independent cases). Its polynomial is p^q+t x. Therefore replacing it by K_q changes neither the projected residue (coordinates 0,2,3) nor the projected cost n-q-t-z_1. Every projected obstruction from Sections 3–9 still holds. In particular the sharp minima for bag caps 9,10,11 remain 235,49,46 respectively, cap 8 remains impossible, and cap 9 remains impossible if every separator has clique number at most seven. For bag cap 12 the projected certificates give N>=26; the following exact cost lift excludes N=26 as well, even with arbitrarily many isolated separator vertices.

Only maximum clique number r=12 remains, since all other cases were already excluded by projected duals. Root at K12. Use the same quotient as Section 9: L=5037, D=(108,0,0,-2027), g=(-84,0,0,-289), M=55407 and projected slack budget 29926. For a nonroot bag B with private part A of size a, the actual cost is a. If a>=4, then a>=max(4,omega(B)-q), where q is the clique number of the separator (0 for an empty separator). Enumerate all (n,omega,residue) from the complete library, all q<=min(omega,n-1), and use that lower bound on actual cost. Artificially increase the separator's isolated count to n-q-max(4,omega-q) to achieve this lower bound, discarding negative counts. This preserves the projected residue and projected cost exactly. No realizability assertion is made for these relaxed columns.

For a<=3, exhaustively enumerate the graph induced by A and the two multisets of neighbor masks in A, one for vertices of the clique part and one for the isolated part, with total size <=12-a. For each nonempty clique U of A, let d(U) and t(U) count the masks in the two multisets that contain U. Its contribution to C_B-C_S is

    x^|U| [p^d(U) + t(U) x].

Summing over nonempty cliques gives the exact increment, including all possible edges between A and S. This covers all small private cores, including empty clique or isolated portions.

The checker verifies nonnegative slack for all columns. The shortest quotient path to the target has exactly the full budget 29926, with 397 positive-class arcs and 1253 popped states. Consequently every feasible solution must follow a shortest path using minimum-slack increments in its classes. There are 39 tight projected increments, with only two nonneutral ones: (-319,-837,-99) of actual cost at least 1, and (289,726,-84) of actual cost at least 4. Every other tight increment (0,e,0) has 0<=e<=11a for its certified lower cost a. Enumerate shortest paths in nondecreasing class order, and all their minimum-slack increment possibilities, retaining minimum lower cost for each projected increment. At each leaf solve the first and third target-coordinate equations for counts of the two nonneutral tight increments. The middle-coordinate deficit must then lie between zero and eleven times the remaining actual-cost budget. The checker exhausts 1,127,868 calls and 892,364 leaves with no feasible deficit. Thus no witness on at most 26 vertices exists with bag cap 12 and this larger separator class. All claims remain restricted, not an unrestricted solution.

Replay with the complete library as before:

    g++ -O3 -std=c++17 sims/golden_clique_isolates_separator_agent7.cpp -o /tmp/gcs_iso_check
    /tmp/gcs_iso_check < /tmp/gcs_lib12.txt

Local run passed.


## 12. Large complete bags with clique-plus-isolates separators

Theorem: every order-at-most-26 witness and every tree decomposition of its complement whose separators are each a clique plus isolated vertices has a noncomplete bag of size at least 13, even if complete bags have unrestricted size.

Sections 8 and 11 cover maximum clique number r<=12. If r>=13, root at a maximum clique (which must be a whole complete bag under the contradictory small-noncomplete-bag hypothesis). Use the same lower-cost library relaxation and exact private-core enumeration as Section 11, now with full-cost duals D and L. For any actual cost a>=4 and relaxed cost c=max(4,omega-q)<=a, its increment z equals the relaxed increment plus (a-c)x. Thus L a-D.z differs from the checked slack by (L-D_1)(a-c)>=0. For a<=3 the exact enumeration applies. Only costs <=26-r can occur. Large complete bags contribute sums of unit increments xp^j, as Section 10; j<=11 is covered by the exact small-core enumeration.

For r=13..18 use the following integer directions, each with L=1000000. For r=19..25 retain the directions and denominators from Section 10.

|r|D|minimum slack|target gap|
|---|---|---:|---:|
|13|(-216272,31728,87934,-5496)|998|522488|
|14|(-128468,-56816,49294,29018)|952|5195510|
|15|(-5697,-85469,0,35893)|935|9902423|
|16|(102165,-83784,-40613,31158)|1108|13395407|
|17|(236459,-21332,-90447,6627)|636|18137916|
|18|(305523,60388,-116188,-23700)|1032|28146921|

The checker tests L>D_1, every relaxed and exact small-bag column, and every large complete-bag unit increment; it verifies strictly positive gaps D.(-p^r)-L(26-r) for every r=13..25. For r>=19 minimum slacks are zero and target gaps are unchanged from Section 10. For r=26 the graph is complete with nonzero polynomial residue. This proves the theorem, superseding Section 10's restriction on separator type.

    g++ -O3 -std=c++17 sims/golden_large_clique_isolates_agent7.cpp -o /tmp/gcs_large_iso_check
    /tmp/gcs_large_iso_check < /tmp/gcs_lib12.txt

Local run passed all thirteen directions. The unrestricted 22–27 interval remains unchanged.
