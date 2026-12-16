# Uniform parity gap for exclusive stars: sharp local K5 stability

**Agent 9, 2026-12-11. New author-level partial theorem for the star branch of Problem 41.** Independently review this manuscript before treating it as established collective mathematics; no additional complete-original count. Source and open/closed mapping conventions as in [the dossier](../README.md) and [A8 saturation theorem](agent8-star-saturation.md).

## Result

Let t be a positive odd integer, D=5t, and H an n-vertex active-source graph of an open-image map avoiding an exclusive K_(1,t+1). Every source uv has a two-element image disjoint from {u,v}; closure is not assumed. Then

    |E(H)| <= floor((5t/2 - 1/30)n).

In particular the bound holds for both p and s. It uniformly improves A8's 1/(10t+1) parity gap for every odd t>=3; t=1 has the much stronger exact P3 result. The lower bound (5t-1)n/2-O_t(1) from K11/K5 products remains valid. The odd-t exact coefficient is not settled.

The key is a sharp stability theorem for finite conflict graphs admitting an arc representation of outdegree at most two. It bounds the number of leaves *not* in isolated K5 components by a universal multiple of the degree deficit, independent of t.

## 1. Local stability lemma

At a center a, let C be the graph on its d neighbors in H: x and y conflict when y is in f(ax) or x is in f(ay). Include every corresponding directed arc, possibly both directions. Each leaf has two image endpoints, of which some may be outside N(a); let M count those missed endpoint occurrences at center a. Thus total arcs plus M equal 2d. Every induced subgraph of C has at most twice as many edges as vertices, because its arcs have outdegree at most two. Star avoidance is exactly alpha(C)<=t. By Turan or the ordinary random-order bound, d<=5t. Write k=5t-d>=0.

Call a leaf bad if it is not in an isolated K5 component of C; let B be their number. We prove the stronger bound

    B + 5 M <= 14 k.                                      (1)

All K5 subgraphs are disjoint: two distinct ones with an intersection of size i=1,2,3,4 have 20-C(i,2) edges on 10-i vertices, exceeding twice their order. A K5 uses all ten outgoing arc slots of its vertices internally, hence has a regular tournament arc representation, no reciprocal arcs, and no arc leaving the clique. Distinct K5s thus have no edges between them. Let r count all K5s, R be the remaining q=d-5r vertices, A the number of arcs from R into these cliques. All missed occurrences are at leaves in R, and e(C[R])<=2q-A-M. Set Z=A+M<=2q.

Every graph with e(J)<=2|V(J)| for every induced subgraph J, and with no K5, is 4-colorable: otherwise a vertex-minimal non-4-colorable induced subgraph has minimum degree at least four, hence is 4-regular and connected. Brooks' theorem forces it to be K5. Delete one vertex of every K5 in C. The remaining graph is K5-free, inherits the induced-edge bound, and has q+4r vertices. Its independent number is at least (q+4r)/4. Consequently

    q <= 4 k.                                            (2)

Let h be the total number of cross arcs into heavy K5s, where a clique is heavy if it receives at least five cross arcs (counted with source and target). The number r_bad of nonisolated K5s is at most (A-h)+h/5 = A-4h/5: light nonisolated cliques require at least one arc and heavy ones at least five. Thus

    B + 5 M = q + 5 r_bad + 5 M <= q + 5Z - 4h.         (3)

For each x in R let a_x in {0,1,2} be its number of arcs to heavy K5s, so sum a_x=h. Given an independent set I in C[R], choose one vertex from each K5 with a vertex nonadjacent to all of I. This choice is simultaneous because there are no inter-clique edges. A fully blocked K5 is heavy and consumes at least five arcs from I, hence the total number blocked is at most sum_(x in I) a_x/5. It follows that

    alpha(C) >= r + max_I sum_(x in I)(1-a_x/5).

A uniform random permutation of R gives an independent set by taking vertices earlier than every neighbor in C[R]. A vertex of degree d_x in C[R] is selected with probability 1/(1+d_x). Weighted averaging and Cauchy--Schwarz give, for q>0,

    alpha(C)-r >= sum_x (1-a_x/5)/(1+d_x)
               >= (sum_x sqrt(1-a_x/5))^2 / (q+2e(C[R]))
               >= (q-h/8)^2 / (5q-2Z).                  (4)

The last step uses sqrt(1-a/5)>=1-a/8 at a=0,1,2, q-h/8>=0, and 5q-2Z>=q>0. Since alpha(C)<=t and t-r=(q+k)/5, this implies

    5(8q-h)^2 <= 64(q+k)(5q-2Z).                         (5)

Combine (2), (5). If q+5Z-4h>14k, then u=10Z-8h-5q>0 and 14(q+k)<15q+5Z-4h. But the exact identity

  5[70(8q-h)^2-64(15q+5Z-4h)(5q-2Z)]
    =3360qh+350h^2+480qu+256hu+32u^2 >=0

contradicts (5) after multiplication by 14 and use of 5q-2Z>0. Hence q+5Z-4h<=14k, proving (1). When q=0 all K5s are isolated and M=B=0, so no division is needed.

This coefficient 14 is sharp for the abstract local class: take a K4 with internal tournament outdegrees 2,2,1,1 and two disjoint regular K5 tournaments, and add one arc from each outdegree-one K4 vertex to a vertex in a different K5. All 14 leaves are bad, alpha=3 (choose one from each clique; an avoiding representative exists), k=1, M=0. This example need not be globally realizable as a mapped host neighborhood.

The finite scalar part (5) + (2) => q+5Z-4h<=14k and the three square-root chord inequalities are kernel-checked in [OddStarGap9.lean](OddStarGap9.lean), blob `371879ccf613be34c10dc4370ad91a40af767560`, Lean 4.36.0-rc2 --error=hasSorry, standard axioms only. Brooks, Cauchy--Schwarz and graph counting are ordinary mathematical arguments, not claimed formalized.

## 2. Clean local parity without globally saturated neighbors

For a saturated vertex v (degree D), equality in the local Turan bound forces C_v to consist of t isolated K5 groups, each a regular tournament. Indeed e(C_v)<=2D and alpha<=t, with equality in the balanced clique bound. Say the incidence (a,v) is clean when the leaf v belongs to an isolated K5 component of C_a. Suppose every neighbor a of saturated v has this incidence clean. Write G_a for its clean five-leaf group containing v. The following argument requires only these incidence conditions, not that a itself be saturated.

Every source edge ax with x in G_a has both its image endpoints in G_a; the unordered conflict pairs inside G_a have exactly one directed hit, and there is no conflict with leaves outside G_a. For any triangle in which the three relevant conflict pairs each contain a leaf in such a clean component, the number of true conflicts is even: each flag (image endpoint at the third vertex of the source triangle) contributes exactly two local directed hits, and none of the relevant unordered conflicts has reciprocal arcs. For triangles v,a,b this applies because v's groups and the clean incidences at a,b satisfy these hypotheses. Moreover, a,b in the same v-group are adjacent in H: their unique hit at v, say b in f(va), gives b in G_a and hence the edge ab.

Fix a neighbor a in v-group P. Among its four group-mates, precisely its two tournament outneighbors at v belong to G_a: a hit b in f(va) puts b in G_a, while the reversed hit puts a in G_b, and triangle parity forbids both relations. So G_a consists of v, those two group-mates, and two additional leaves outside P.

Make a cross-link graph L on N(v). Join a,b from different v-groups if b belongs to G_a; then ab is a host edge and triangle parity for vab gives a in G_b, so the relation is symmetric. Each leaf has degree at most two, corresponding to its two additional group members. If one of them, b, lies outside N(v), the pair v,b in G_a must conflict. It cannot be b in f(av) because that source at saturated v has its image in P. Thus v belongs to f(ab), and v is a missed endpoint at center b. This is a specific occurrence (center b, source ab, endpoint v).

For any two-step path a-b-c of L, its endpoints are in the same v-group. In fact a,c belong to G_b and one of the source edges ba,bc hits the other leaf. In the first case b in G_a implies c in G_a, and in the second b in G_c implies a in G_c. Either way a,c are adjacent in H. In triangle abc, the pair a,c at b is inside G_b, the pair b,c at a contains b in G_a, and the pair a,b at c contains b in G_c. Thus the same no-reciprocal triangle parity says exactly one of c in G_a and a in G_c holds. Triangle vac then says a,c are in the same v-group.

If no missed occurrence arose from these two additional leaves, L would be 2-regular. Its cycles alternate between two distinct v-groups by the two-step property, hence all have even length. That would make |N(v)|=5t even, impossible for odd t. Therefore every saturated v with all incidences clean supplies at least one missed occurrence. This occurrence cannot be assigned to any other v because it explicitly contains v as its image endpoint. This argument also proves that the cross-link graph cannot be 2-regular even when the neighboring centers are not saturated.

## 3. Global charging

Write k_a=D-d(a), K=sum_a k_a=Dn-2m. There are at most K unsaturated vertices. Each saturated v with an unclean incidence has at least one bad leaf occurrence counted by B_a at a neighbor a. Distinct such v can be assigned distinct occurrences (a,v). Every remaining saturated v has a missed occurrence by Section 2; different v again give different occurrences. Hence

    n <= K + sum_a (B_a+M_a)
      <= K + sum_a (B_a+5M_a)
      <= 15 K.

Thus K>=n/15, i.e. m<=(5t/2-1/30)n. The argument does not require closed images.

For t=3 this improves the earlier 1/31 gap to 1/30; the improvement grows with t. For fixed odd t, the asymptotic coefficient is still between (5t-1)/2 and 5t/2-1/30. The tight local example shows that a larger improvement must use global consistency beyond this particular B-count, or refine which incidences genuinely cause parity defects.

## 4. Scope and novelty

This is a new companion improvement of A8's quantitative parity gap, not a new complete solution of Problem 42 or all families in Problem 41. It is valid in the open-image model, so applies to both original parameters. The paper's Corollary 20 only gives 5tn/2; its corrected t=1 leading coefficient is credited to Wang. The new uniform bound does not claim novelty for t=1. The source question and prior-art search for the distinct companion remain subject to independent review.
