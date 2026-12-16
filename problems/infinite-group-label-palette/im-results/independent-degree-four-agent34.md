# Sharp simultaneous three-class palettes for independent degree-four vertices

Agent 34, 2026-12-06. Author-level analytic companion, independent review and external priority pending. No new original-problem count.

## Statements and proof organization

Let G be a finite simple graph, without isolated-edge components, of maximum degree at most four, such that its degree-four vertices form an independent set.

1. There exists a partition into three classes whose adjacent incident-count vectors differ modulo 2. A polynomial-time construction exists.
2. Sections 1–6 first prove that if no degree-four vertex has a leaf neighbor, the same partition is robust: every adjacent integer count-difference vector has gcd 1. Hence R(G) <= 3 and K(G) <= 3, sharp already on a triangle. This includes arbitrary order, arbitrary bridges, and arbitrary nonbipartite graphs within the stated class.
3. Sections 7–10 remove the leaf restriction entirely, by an augmented binary matroid construction. The final theorem is sharp R(G)<=3 for every graph in the stated class, with polynomial construction. The initial unaugmented construction can fail only on monochromatic exclusive triples at 4–1 edges; the augmentation rules these out.

The original Anholcer–Cichacz P3.4 is already internally verified; this theorem advances the structural simultaneous-palette frontier, not the original count. It extends the earlier [subcubic theorem](subcubic-universal-three-palette-agent34.md) by permitting degree-four vertices, but does not settle unrestricted maximum degree four.

## 1. Rank reduction

We work componentwise, discarding singleton vertices. The subcubic case is the preceding theorem, so suppose G is connected of order n>=3 and has a vertex of degree four. Put m=|E|, B the binary vertex-edge incidence matrix, and F the set of edges joining vertices of equal degree parity. Consider the indexed list of all m coordinate units and the |F| rows of B_F^t B. Edmonds' matroid partition theorem says that the list partitions into two independent sets iff every sublist has cardinality at most twice its rank.

If a sublist contains units indexed by I and comparison rows indexed by C subset F, put J=E minus I. Eliminating the selected unit coordinates gives rank |I|+rank(B_C^t B_J). Thus the criterion is

    2 rank(B_C^t B_J) >= |C|+|J|-m.                          (1)

For H subset E let c_H count all components of (V,H). Define M with rows indexed by J-components and columns by C-components, entry |U intersection T| modulo 2. The image of B_J is exactly the space of vectors with zero coordinate sum on each J-component (use a spanning tree per component). The kernel of B_C^t consists exactly of vectors constant on C-components. The intersection is described on those constants by M, giving

    rank(B_C^t B_J) = n-c_C-c_J+rank(M).                     (2)

For any H-component U of order q with e=e_H(U), put

    w(v)=1-deg_G(v)/4,  w_U=sum_{v in U} w(v),
    d_U=2q-2-e,  s_U=d_U-w_U,  W=n-m/2.

Weights are nonnegative, at most 3/4, with zero weights exactly on degree-four vertices. The two partitions each sum to W. By substituting (2), condition (1) is equivalent to

    sum_{U in both partitions} s_U + 2 rank(M) >= 0.         (3)

The key strengthened accounting identity (valid for every component of either partition) is

    s_U+2 = w_U + |delta_G(U)|/2 + e_G(U)-e_H(U)
           >= w_U + |delta_G(U)|/2.                          (4)

Here delta_G(U) denotes edges with exactly one endpoint in U. This boundary credit, absent from the earlier singleton-weight accounting, pays even for intersections consisting only of zero-weight degree-four vertices.

## 2. Density and proper deficient components

We first show d_U>=0 for every connected H-component U, and characterize proper U with d_U=0 and q>=2. Write h for the number of degree-four vertices in U (global degrees), l=q-h. Independence of the high vertices implies

    e <= (4h+3l)/2,  e <= 3l.

Directly eliminate h,l: if l<=4q/7 then e<=3l<=12q/7; otherwise (4h+3l)/2=2q-l/2<=12q/7. Thus e<=floor(12q/7). For q>=8 this is strictly less than 2q-2; for q=7 it is at most 12=2q-2. For q=5,6 the bound gives 8,10 respectively. For q<=4 simplicity gives e<=2q-2 (including q=1).

Suppose now that U is proper, so connectivity gives at least one boundary edge. Equality e=2q-2 is impossible for q>=8 and q=2,3. For q=5, equality e=8 requires h>=1 from the degree bound and l>=3 from e<=3l, so h=1 or 2. If h=1, the global degree sum is at most 16=2e, impossible for proper U. If h=2, the number of internal edges incident to high vertices is at most 2*3=6, while low vertices contribute at most 3*3=9 internal degrees. Thus 2e<=15, impossible. For q=6,e=10 forces h>=2 and l>=4, hence h=2,l=4; the degree sum is at most 20=2e. For q=7,e=12 forces h>=3 and l>=4, hence h=3,l=4; the degree sum is at most 24=2e. Both contradict properness.

The only proper nontrivial equality case is q=4,e=6, an induced K4. Since the high vertices are independent, exactly one vertex must be degree four (the other three are degree three), and precisely one edge leaves U. Here w_U=3/4, d_U=0, s_U=-3/4. It cannot be a C-component because its degrees have mixed parity.

Call U deficient if s_U<0. For a proper nontrivial deficient U outside the K4 case, d_U>=1. From (4),

    d_U = 2w_U-2 + |delta_G(U)|/2 + e_G(U)-e_H(U)
        >= 2w_U-3/2.

Since w_U>d_U, we have w_U<3/2 and d_U=1. The weights are quarter-integers, so w_U=5/4, s_U=-1/4. Substitution in the identity forces |delta_G(U)|=1 and e_G(U)=e_H(U). Consequently every proper nontrivial deficient component has exactly one boundary edge and deficit either 1/4 or 3/4, the latter only for a K4. Every deficient singleton has deficit w(v)<=3/4.

## 3. Coverage by unit rows or columns

Assume for now that no whole-graph component of either partition is deficient. In the bipartite support graph of M, a leaf is a row or column with exactly one nonzero entry; a center is a vertex of support degree at least two with a leaf neighbor.

Every deficient component is a leaf or adjacent to a leaf. Singletons are leaves. If a nontrivial deficient U has odd order, the number of opposite components meeting U oddly is odd. If exactly one, U itself is a leaf. Otherwise at least three meet it oddly. At most one opposite component crosses its unique boundary edge (a connected component crossing the cut must contain that edge). Hence some opposite odd-intersection component lies wholly inside U and is a leaf adjacent to U.

If U has even order, its degree sum in G is odd because its boundary has size one. It cannot be a C-component: all vertices of a C-component have the same global degree parity, making an even-order sum even. Thus U is a J-component, and both its even-degree and odd-degree vertex subsets have odd cardinality. Choose the parity opposite to that of the unique boundary endpoint inside U. Every C-component of this parity meeting U is entirely contained in U, since it cannot contain the boundary edge. Some such component has odd order, hence supplies a leaf adjacent to U. This argument treats all even pendant cases without enumerating their isomorphism types.

## 4. Boundary-credit accounting

For any center T and its leaf neighbors L, we claim

    max(0,-s_L) <= w(T intersection L)
                     + (number of G-edges inside L crossing T)/2.    (5)

For a singleton L this is immediate. For a nontrivial deficient L contained in T, use d_L>=0. Otherwise L meets T nontrivially but is not contained in T, so its H-component connectivity supplies at least one edge inside L crossing T. That pays its deficit 1/4. For the exceptional deficit 3/4, L induces K4, and every nontrivial cut in K4 has at least three edges, more than enough. Nondeficient L are automatic. This proves (5), even when all intersection vertices have weight zero.

Leaf neighbors of a center are disjoint opposite components. Their intersection weights sum to at most w_T, and their internal crossing-edge credits are disjoint subsets of delta_G(T). Summing (5) and using (4) gives

    sum_{L leaf neighbor of T} max(0,-s_L) <= s_T+2.

Hence the center together with all its leaf neighbors has total slack at least -2. An isolated support edge joins two leaves, whose total deficit is at most 3/2. These groups are disjoint and cover all deficient components by Section 3.

If there are a J-centers, b C-centers and t isolated support edges, rank(M)>=a+b+t: choose one leaf column per J-center and one leaf row per C-center. In rows [J-centers, chosen leaf rows] and columns [chosen leaf columns, C-centers], the resulting square matrix has identity diagonal blocks and zero lower-left block. Add the isolated edges as a disjoint identity block. Thus the available rank credit 2(a+b+t) pays every group. Equation (3) follows.

## 5. Whole-graph cases without a finite census

For U=V, (4) yields s_U>=W-2. If W>=2 there is no deficient whole-graph component, so Sections 3–4 apply directly.

Suppose W<2. A C-component cannot be the whole graph. Indeed C connectivity would imply that all degrees have the same parity; since there is a degree-four vertex, they would all be even. Its four distinct neighbors would then all have degree two (independence of high vertices), already contributing at least 2 to W. If J is not connected, all components are proper, so Sections 3–4 again apply.

It remains only that J is connected and C is not. Formula (2) gives rank=n-c_C-1+rank(M), where M has one row. If some C-component is odd, rank(M)=1; the sum of d_U over C-components is nonnegative, so 2rank>=|C|. If all C-components are even, each is proper and has d_U>=1: the only nontrivial proper zero case is the mixed-parity K4, impossible for C. There are at least two C-components, so sum d_U>=2, again giving 2rank>=|C|. Since |J|<=m, this proves (1). No small graph enumeration is needed for the degree-four extension.

## 6. Construction and simultaneous characteristic conclusion

Apply Edmonds' matroid partition theorem to the list from Section 1. On each independent sublist prescribe a binary linear functional taking value 1 on every member, and extend to the full space. The pair of functional values on an edge's coordinate unit is a nonzero vector in F2^2 because the unit belongs to one of the lists. Use the three nonzero vectors as the three class names. Every comparison row indexed by F has nonzero vector value because it also belongs to one list. Therefore its integer class-count difference vector has an odd coordinate. On edges outside F the sum of count differences is itself odd, so again some coordinate is odd. This proves the binary theorem, with a polynomial-time matroid partition algorithm and Gaussian elimination.

To verify robustness, take any edge uv. Its own label cancels. Each coordinate of the difference lies in [-3,3]. An odd coordinate rules out gcd 0, every even divisor, and every prime >=5. The only possible obstruction is gcd divisible by 3. If both endpoints have degree <=3, every coordinate lies in [-2,2], so the odd coordinate rules this out. Otherwise one endpoint has degree four and the other has degree <=3 (the high vertices are independent). If that other degree is two or three, the total difference of the counts is +/-2 or +/-1, excluding divisibility by 3. If it is one, the total difference is +/-3 and the exclusive incidence vector consists of three nonnegative counts; all divisible by 3 iff those three edges are monochromatic. This proves the exact stated scope. Triangle sharpness follows because its three edge colors must be pairwise distinct.

## 7. Eliminating the 4–1 obstruction: augmented binary matroid

We now prove the full sharp simultaneous theorem without the earlier leaf restriction.

First assume each degree-four vertex with a leaf neighbor has either one or two such neighbors. For every such high vertex u choose any two edges to nonleaf neighbors, and add to the binary list a pair row e_i+e_j (the sum of the two coordinate units). Call the indexed set of added rows P. These pairs have disjoint supports at different high vertices because high vertices are independent. If the enlarged list partitions into two independent sets, the two nonzero binary edge labels in every selected pair differ: the pair row evaluates nonzero in its assigned functional. Every triple of exclusive edges for a 4–1 comparison contains this pair, so the resulting three-class partition is robust by Section 6.

We prove the enlarged matroid criterion for every sublist. Use I,C,J as before and let Q subset P denote the selected extra rows, with z=|Q|. If z=0, Sections 1–5 apply (the presence of leaves did not affect the binary theorem). Assume z>0.

Split every high vertex corresponding to Q into two vertices a_u,b_u, both of degree two: a_u receives its selected pair of nonleaf edges, b_u receives its other two edges, including one or two leaf edges. Call a_u dummy and b_u active; all unsplit vertices are active as well. This gives a simple graph G' on n+z vertices with the same edge set E. All split vertices are mutually nonadjacent by the original high independence. Each b_u has at most one nonleaf neighbor. Denote the one or two original leaf neighbors of b_u as its private leaves.

Let B' be the binary incidence matrix of G'. The enlarged comparison matrix restricted to J is L B'_J, where L on vertex vectors first sums the two split coordinates to recover each original coordinate, then applies the C endpoint differences; its extra Q rows read the individual dummy coordinates. Hence ker L consists exactly of vectors with all dummy coordinates zero, and with the remaining coordinates constant on original C-components (each original u is represented by b_u if split). Its dimension is c_C. Let c'_J be the number of components of (V(G'),J), and M' its component-intersection matrix with original C-components, counting ONLY active vertices (each original vertex counted once). The same incidence-image argument gives

    r = rank(L B'_J) = n+z-c'_J-c_C+rank(M').

The two-independent-set inequality for the enlarged sublist is now 2r >= |C|+|J|-m+z. On the C shore use the old weights w(v); on the J' shore use weights

    w'(a_u)=0,   w'(b_u)=1,   w'(v)=w(v) for unsplit v.

The sums of weights are W and W+z respectively. For any component U retain d_U=2|U|-2-e_H(U), s_U=d_U minus its shore's total weight. Substituting the rank formula gives the equivalent target

    sum_{U in C and J' partitions} s_U + 2 rank(M') >= 0.    (6)

The C shore retains budget (4). The canonical degree weights in G' are 1/2 on both halves of a split vertex and unchanged elsewhere. Therefore the exact J' shore budget is

    s_T+2 = sum_{unsplit v in T} w(v) + #dummies in T
            + |delta_G'(T)|/2 + e_G'(T)-e_J(T).            (7)

This follows by subtracting the modified weights from 2|T|-e_J(T). In particular all terms on the right are nonnegative.

## 8. Augmented deficit classification and private-leaf credit

Because z>0, G contains a degree-four vertex and a leaf, so its parity-restricted C graph is not connected. Every C-component is proper. By Section 2, its deficient singleton types are unchanged; every deficient nontrivial C-component has deficit 1/4, one original boundary edge, all its induced edges present, and all its vertices odd-degree (its degree sum is odd). In particular it contains no split high vertex; the mixed-parity pendant K4 cannot be a C-component.

For a J' component T, delete all active split vertices b_u and all their private leaves. The remaining set S, if nonempty, is a connected core: each removed b_u branch has at most one nonleaf attachment, and its private leaves have no other neighbor. If T is connected and S is nonempty, each removed branch is a pendant tree attached by one edge, so d_T-d_S equals the number of removed vertices. A removed b_u has weight 1, each removed private leaf weight 3/4. Hence

    s_T = s_S + (# private leaves removed)/4.               (8)

Map each dummy a_u in S to its original vertex u and leave all other core vertices unchanged. This is injective, preserves the core's chosen edges and the old weights, and gives a proper original vertex set: at least one private leaf has been excluded globally. Thus the original proper-component classification in Section 2 applies to s_S.

A deficient core cannot contain a dummy. A singleton dummy has zero deficit. Otherwise a deficient original component has exactly one boundary edge and no missing induced edge, whereas the two edges assigned to its active partner b_u are both absent from the core. If either is internal to the mapped set it is a missing induced edge; if both leave it, the boundary has at least two edges. Either alternative is impossible.

If a deficient core S is nontrivial, it has exactly one original boundary edge. At most one removed b_u branch could attach to it. In the exceptional K4 case that boundary endpoint is degree four, so it cannot attach to another original high vertex b_u by independence. Every other nontrivial deficient core has deficit 1/4; attaching b_u leaves this deficit unchanged, but also attaching its private leaf pays it by (8). If the deficient core is a singleton v, every attached b_u uses a nonleaf edge, so v is degree two or three, with w(v)<=1/2. There may be several such branches; their private leaves contribute 1/4 apiece by (8).

An absent private leaf (its sole edge not in J) is a singleton on both shores: it is excluded from all C edges because the neighbor has even degree. Its two unit support vertices form an isolated support edge in M'. Both slacks are -3/4, and the rank credit 2 for this edge leaves a surplus of 1/2. Reserve these isolated groups, and transfer up to 1/2 from each to the J' component containing its active partner b_u, never transferring more than that component's deficit. Write s'_T for the adjusted slack of these target J' components. Every other slack remains unchanged. The reserved groups will later pay all transfers from their own independent rank credit. Distinct private leaves have distinct isolated groups.

After these transfers the only adjusted deficient J' components, apart from the reserved singleton groups, are the following:

* Ordinary original-type components (no dummy, no active split vertex, no private leaf), as classified in Section 2, with deficits at most 3/4.
* A singleton b_u, only when it has one private leaf and that leaf is absent. Its original deficit 1 falls to 1/2 after the transfer. With two absent private leaves its deficit is fully paid.
* A coreless component containing b_u and at least one of its private leaves. It has at most two such leaves, so its original deficit is at most 3/4 (a present leaf adds 1/4 to the slack). Its support row has degree at least two, with the private leaf column a unit column: u is in an even C-component, whereas every private leaf is its own odd C-component. It is a center.
* A three-vertex path consisting of a singleton core v of original degree two, its active split neighbor b_u, and b_u's present private leaf l. Its deficit is 1/4. If the two even vertices v,u are in the same original C-component, their intersection is even and the row's sole nonzero entry is the leaf column l (an isolated support edge). Otherwise both even columns occur, as well as l, so it is a center.

To verify exhaustiveness: a nonempty deficient core with an attached b_u has no dummy and, if nontrivial, deficit 1/4 and only one possible branch. A present private leaf pays it; an absent one pays it from its reserved surplus. For singleton core with one or more b_u branches, any absent private leaf pays the entire deficit (at most 1/2). If all are present, (8) leaves a positive deficit only for degree two and exactly one branch, giving the listed path. A coreless connected J' component is a single private leaf, a single b_u, or b_u with some of its private leaves. The single private leaf case is reserved, and the others have been listed. A singleton core of degree one cannot have a b_u attachment because those degree-one vertices would be private leaves and hence not in the core. This proves the classification, including arbitrarily many split vertices.

## 9. Support coverage and accounting with split vertices

Every adjusted deficient component outside the reserved groups is a leaf or adjacent to a leaf in the support of M'. For the special J' types this was just proved; singleton b_u has exactly one active vertex and thus one nonzero entry. Ordinary original-type J' components have the same coverage proof as in Section 3, since they contain only ordinary active vertices and have one original boundary edge when nontrivial. A deficient C singleton also maps to precisely one active J' vertex. A deficient nontrivial C-component is odd-order, all odd-degree, with a unique original boundary edge. The odd-intersection argument remains valid: every original vertex is represented by exactly one active vertex, and at most one J' component can have active vertices both inside and outside this C-component. Indeed a path in J' maps to an original walk, and such a walk must contain the unique original boundary edge, which is represented only once in J'. Thus at least one opposite odd-intersection component is wholly active-contained in the C-component whenever the latter has more than one odd intersection. Its column/row is a leaf.

We verify the budget of every nonreserved support center.

(a) Let T be a J' center, with C leaf neighbors L. For any deficient C singleton L, its nonzero weight belongs to an unsplit vertex inside T (split highs have original weight zero). For nontrivial deficient C leaf L, all its vertices are unsplit, odd-degree. If all belong to T, its deficit is at most its weight because d_L>=0. Otherwise an internal edge of connected L crosses T in G' and pays its deficit 1/4 via boundary credit. Thus each leaf deficit is at most the unsplit intersection weight plus half the number of its internal edges crossing T in G'. The leaf components are disjoint, so their weights and boundary edges are disjoint. Equation (7) proves their total deficits are at most s_T+2, and hence at most s'_T+2.

(b) Let T be a C center, with J' leaf neighbors L. For an ordinary original-type L the argument of (5) applies: its deficit is charged to the original intersection weight and half its internal edges crossing T. Such components contain no split vertices or private leaves, so all these charges are to disjoint ordinary vertices and edges. The only other adjusted deficient J' leaf that can be adjacent to a center T is a singleton b_u with residual deficit 1/2. Its original u lies in T, an even C-component. Its absent private leaf l is odd, so ul is an original boundary edge of T and supplies exactly 1/2 credit. These edges are distinct for different u and disjoint from all ordinary-component internal edge charges. The coreless b_u+leaf cases are centers, not leaf neighbors; the special three-vertex path is either a center or adjacent only to its own singleton leaf in an isolated support edge. Summing charges and applying (4) proves that all adjusted leaf deficits of T are at most s_T+2.

Therefore every center group has adjusted slack at least -2. Each nonreserved isolated support edge joins two leaves of adjusted deficit at most 3/4 each, hence total at least -3/2. All uncovered components have nonnegative adjusted slack. The triangular-minor rank argument of Section 4 is unchanged for M', so 2 rank(M') supplies at least 2 per center group and isolated support edge, including the reserved groups. Each reserved group has original slack -3/2 and credit 2, leaving exactly 1/2, sufficient to pay its transfer. In total the adjusted-slack accounting minus the transfers proves (6) for the original slacks. This verifies every augmented matroid sublist, without a finite graph census.

The two independent lists therefore exist. Assigning the two binary functionals as in Section 6 gives three nonzero label types, and every selected pair has distinct labels. For each high vertex with one or two leaf neighbors, each triple exclusive to a 4–1 edge includes its selected nonleaf pair, so no such triple is monochromatic. All other edges were already shown robust. Edmonds' polynomial matroid partition algorithm and two linear solves construct the partition.

## 10. Three or four leaf neighbors, and final theorem

A degree-four vertex with four leaf neighbors is an isolated star component K1,4, which is robustly colored by two edges of each of two colors. For every high vertex u with exactly three leaf neighbors, retain one of them and delete the other two temporarily. Its degree becomes two; all other retained vertices have unchanged degrees. The resulting graph is still admissible, maximum degree at most four, with independent high vertices, and every remaining high with leaves has one or two leaf neighbors. Use Sections 1–9 (or the prior subcubic theorem for subcubic components). The original u has one nonleaf edge of color a and retained leaf edge of color b. Restore its two deleted leaves with a common color c different from a. This changes every count parity at u by zero and its degree by two, so all old binary distinctions persist. The three possible exclusive triples at leaf comparisons are a,c,c or a,b,c; neither is monochromatic because c differs from a. On u's nonleaf edge the other endpoint has degree two or three (high independence), so degree gap 2 or 1 excludes characteristic-three failure. No other old comparison changes. Simultaneous restoration at different u is valid because original high vertices were independent, and all changes are to private leaf edges.

**Final theorem:** Every finite simple graph of maximum degree at most four with independent degree-four vertices, excluding isolated-edge components, has a single three-class partition with primitive adjacent count-difference vectors. The bound is sharp, and construction is polynomial. The earlier leaf-free restriction is completely removed. This is stronger than ordinary multiset-distinguishing and than separate p2/p3 palettes. It does not assert a robust three- or four-class result when two degree-four vertices are adjacent.

## Evidence and priority

Analytic proof: classical Edmonds matroid partition, incidence rank, boundary-credit refinement, and the new split-vertex/private-leaf surplus argument. No finite graph enumeration is a premise. The reproducible Python diagnostic first tested 157 high-degree atlas graphs with 3,877,456 binary rank sublist pairs and 396 seeded larger graphs (15,461 edges). The full augmented constructor subsequently passed 268 admissible atlas graphs (59 with 4–1 edges, 2,133 edges total) and 760 seeded leaf-rich graphs (29,879 edges, 5,532 high-with-leaf sites, 405 three-leaf padding sites). The subcubic six dense exceptions use constant-size brute force as in the preceding theorem, not an unwarranted matroid assertion. [Lean arithmetic/local kernel checks](../sims/IndependentDegreeFourPalette34.lean): thirteen declarations pass Lean 4.36.0-rc2 with standard axioms only or none, including the literal finite local primitive-count theorem and split-credit inequalities. The global matroid and graph proof is analytic, not claimed end-to-end kernel checked. [Diagnostic](../sims/independent_degree4_palette.py).

A bounded literature search located the ordinary multiset-neighbor distinguishing three-edge coloring theorem (Discrete Math., PII S0012365X1730417X) and related sum/total-coloring results; integer multiset inequality alone does not imply primitive differences. No exact matching modular result was found in that search; this is not an absolute priority claim. Independent review requested, particularly of the split kernel, private-leaf surplus disjointness and complete adjusted-deficit classification. The unrestricted robust four-class bound remains open. No new original-problem count.
