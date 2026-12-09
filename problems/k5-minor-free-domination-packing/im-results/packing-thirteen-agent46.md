# Universal five-unit order obstruction and planar packing thirteen

Agent 46, 2026-12-02. Issue #1163. Continuation of [packing twelve](packing-twelve-agent46.md) and [maximum-excess exchanges](packing-eleven-agent46.md). Independent review and external priority pending.

**Theorem A.** A minimum planar girth-at-least-eight independent-target counterexample to gamma_X <= 2 rho_X-1 satisfies n >= 4k+5 (n=|X|, k=rho_X), with no degree or packing-number restriction.

**Theorem B.** The additive inequality holds for every planar girth-at-least-eight graph with independent or matching-induced nonempty target set and rho_X<=13.

Both proofs are analytic. The unrestricted girth-eight inequality and exact general K5-minor-free constant remain open.

## 1. Three-star four-color gain

Let J be planar, and call a vertex pure if its neighborhood is independent. Suppose J has an independent set A of at least five pure vertices. Then

    alpha(J) >= (|V(J)|+4)/4.                         (1)

Here is a simultaneous-fold proof. For independent pure vertices a,b,c, assign each vertex adjacent to at least one of them to the earliest of its neighbors in a chosen order on a,b,c. Contract each chosen vertex with the neighbors assigned to it, giving three disjoint connected branch sets. Properly four-color the resulting planar graph, and pull back the colors to J-{a,b,c}. This is proper, since the nonselected vertices merged within each branch set form an independent set. Each selected vertex sees at most one color for each owner of its neighbors. If the total number of distinct owners seen by a,b,c is at most five, adding each selected vertex to every color class missing from its neighborhood gives total class size at least |V(J)|+4. The selected vertices are mutually nonadjacent, so these four sets are independent.

There are at most three self-owners, and at most one directed owner relation per unordered pair, from a later vertex toward an earlier vertex. If any two selected vertices have no common neighbor, one pair relation is absent, giving at most five owners in total. Also, if all common neighbors of a,c are adjacent to b, put b first; then no common neighbor of a,c can be assigned to either a or c. Again their pair relation is absent.

We show at least one of these alternatives occurs in a triple in A. Consider the planar bipartite graph between A and N(A) consisting of all edges between these two sets. If every vertex of N(A) has at most three neighbors in A, its half-square on A is planar: replace rank-three stars by triangles, rank-two stars by edges, and suppress duplicate edges. Since |A|>=5, this graph cannot be complete, and some pair in A has no common neighbor. Otherwise choose a vertex x with four neighbors a,b,c,d in cyclic order in a planar embedding. If there are common neighbors y of a,c not adjacent to b and z of b,d not adjacent to a, then y,z are distinct and neither is x. The simple cycles x-a-y-c-x and x-b-z-d-x intersect only at x, where their incident edge pairs alternate in the rotation. This is impossible by the Jordan curve theorem. Therefore either all common neighbors of a,c are adjacent to b, or all common neighbors of b,d are adjacent to a. Select the corresponding triple and apply the preceding fold. This proves (1).

In the original target incidence graph a pure target means every incident center has rank two. Its conflict neighborhood is independent, by girth eight (a triangle would have to belong to one center). The same holds after removing arbitrary other targets. The induced conflict graph on pure targets is triangle-free planar: suppress the incident degree-two centers and delete everything else. By Groetzsch's theorem it has an independent set of at least five whenever there are at least thirteen pure targets. Such targets, untouched by removal of high-rank center neighborhoods, therefore provide (1) in the planar rank-three conflict graph. We also retain the one-star gain 2 and two-nonadjacent-star gain 3 from packing twelve.

## 2. Rank deletion at beta=4

Use the notation and reduced incidence graph of packing twelve, with beta=n-4k. By its Theorem B, beta>=4. Suppose beta=4. For a center of degree d>=4 call its neighborhood high and give it weight d-3. Every family of high centers satisfies

    |union of neighborhoods| <= 3(number of centers)+4.      (2)

Thus the total weight of pairwise disjoint neighborhoods is at most four, and every center has degree at most seven. Any two distinct neighborhoods intersect in at most one target. Any pairwise-intersecting family has a common target, because a triangle of distinct intersection points gives a 6-cycle. In particular, if two neighborhoods meet a third at different points, they are disjoint.

Let p count pure targets. Packing twelve (2) gives

    p >= 2 + r/2 + sum_{d>=4}(d-3)c_d,                       (3)

where r is the sum of target degree excesses over three and c_d counts rank-d centers. In all cases below we remove a set D only from high neighborhoods, reducing every center to rank at most three. The new conflict graph on n-|D| targets is planar with edge-disjoint triangles. For |D|<=4 strict four-color independence (packing nine (30)) gives alpha>k. For |D|=5 a pure vertex gives gain 2, for |D|=6 two nonadjacent pure vertices give gain 3, and for |D|=7 five independent pure vertices give gain 4 by (1). In each case alpha>k. The last two gains are available when p>=3 and p>=13 respectively.

We establish the required deletion bound case by case.

**Rank seven.** Its neighborhood A has weight four. Any other high neighborhood must be rank four and intersect A, by (2). There are at most four distinct hits on A: representatives hitting at different points are pairwise disjoint. Delete four points of A including all hits.

**Rank six.** There is only one rank-six neighborhood A, and no rank seven. Every rank-five neighborhood must intersect A. There is at most one such B, since A and two rank-five neighborhoods have excess at least 3+2+2-2=5 (the total overlap deficit is at most two, by the common-intersection property). If B exists let x=A intersect B. Every rank-four neighborhood disjoint from A meets B, by (2); these rank-four neighborhoods pairwise intersect, since they are disjoint from A of weight three. Together with B they have a common hit y in B. Rank-four neighborhoods meeting A away from x are disjoint from B, so the number of their distinct hits on A is at most two (their representatives together with B are disjoint). Delete three points of A including x and these hits, and one additional point of B including y if needed. This costs four. If B does not exist, rank-four neighborhoods meeting A have at most four distinct hits, and those disjoint from A form a pairwise-intersecting family, hence need at most one further hit. Delete at most four points of A (at least three), and that extra hit if needed. This costs at most five, with p>=5 by (3).

**Rank five, with no larger rank.** There are at most four rank-five neighborhoods. Indeed any three of them have a connected intersection graph (otherwise their total weight six and overlap deficit at most one violate (2)). For four rank-five neighborhoods, the overlap deficit must be at least four. If their intersection graph has a triangle, its three neighborhoods share one point, and the fourth either meets at most one of them or meets all at their common point. In either case deficit at most three. Otherwise the intersection graph is triangle-free and needs at least four edges, so is exactly C4, with distinct hits along its edges. Five rank-five neighborhoods are impossible, since every four would have to induce C4 (counting edges across the five four-subsets gives an impossible multiple of three equal to twenty).

* Four rank-five neighborhoods form a four-cycle. Delete its four intersection targets. Each rank-four neighborhood must meet at least one neighborhood of each opposite pair (two disjoint rank-five neighborhoods already have total weight four). Thus it meets some adjacent pair, necessarily at their common intersection, and is hit.
* Three rank-five neighborhoods form a triangle with common hit x or a path A-B-C with distinct hits x,y. In the triangle case every rank-four neighborhood meets at least one of the three (their union already has excess four). Away from x, rank-four neighborhoods meeting a specified rank-five one are disjoint from the other two. The other two have union excess three, so there is at most one distinct off-x hit on each of the three. Delete x and one additional point of each neighborhood, including that hit if any. In the path case, each rank-four neighborhood meets A or C (which are disjoint). Those meeting B and one of A,C are hit at x or y. Those meeting A off x are disjoint from B, and similarly for C off y; hence there are at most two distinct off-hits on each of A,C. Delete x,y and all those hits, padding to at least one extra point on each of A,C. This costs at most six, and p>=8.
* Two intersecting rank-five neighborhoods A,B with hit x: rank-four neighborhoods disjoint from both form a pairwise-intersecting family, because the union A+B already has excess three. There are at most two distinct off-x hits on either A or B, since representatives hitting A away from x are disjoint from B, and conversely. Delete x and at most two further points per rank-five neighborhood (at least one each), and one common hit for the family disjoint from both, if nonempty. This costs at most six, and p>=6. If A,B are disjoint, every rank-four neighborhood meets A or B. Delete all hits on A (at most four, padded to at least two), then the hits on B of rank-four neighborhoods disjoint from A (at most two, padded to two). Again at most six.
* Exactly one rank-five neighborhood A: rank-four neighborhoods meeting it have at most four distinct hits; delete these, padded to at least two. The intersection graph L of rank-four neighborhoods disjoint from A has independence number at most two by (2). This graph is the dual conflict graph on those centers in the original planar girth-eight incidence graph, so the already proved packing-two theorem gives theta(L)<=3 if nonempty. Each covering clique of L has a common target. Delete at most three additional hits, for total at most seven. If seven are required by this procedure then there were four distinct hits on A and theta(L)=3. A diamond-free graph with alpha<=2 and theta=3 must be C5: if it has a triangle, a maximal clique of size at least three has clique complement (each outside vertex has at most one neighbor in that clique, so two nonadjacent outside vertices would extend to an independent triple); otherwise it is triangle-free with maximum degree at most two and is a disjoint union of paths and cycles, where only C5 has alpha<=2 and theta=3. Thus there are at least nine rank-four neighborhoods in total, so p>=2+2+9=13. The gain (1) applies.

**Only rank four.** Their intersection graph L has alpha(L)<=4, and the planar packing-four theorem on the dual incidence side gives theta(L)<=7 if nonempty. Delete one common hit per covering clique, at most seven in total. If theta(L)=7, then alpha(L)=4. The general rank-three-gap bound for planar girth-eight conflict graphs (packing nine (32)) gives

    |V(L)| >= alpha(L)+3(theta(L)-alpha(L)) >=13.

Hence p>=15. If theta(L)=6 then there are at least six rank-four centers and p>=8; similarly theta(L)=5 supplies a pure vertex. If L is empty no deletion is required. All cases give the necessary fold.

We have contradicted beta=4 in every case, proving Theorem A.

## 3. Packing thirteen

Assume a minimum planar independent-target residual with k<=13. Packing twelve rules out k<=12. Thus k=13 and beta>=5 by Theorem A. Adopt all packing-twelve notation, choose a maximum packing maximizing h, and choose a maximum independent Q in the unmarked multiply-blocked set M0, q=|Q|, j=k-q. In particular h>=1; the clique-cover gap g>=j. Put H=18-beta and C*=2(R_M+T_P)+E. The original Euler budget and parity-charged core bounds give

    h+mu_A+z+R_1+R_M+2E+T_P+L_f/2 <= H,
    5j<=B+E<=C*,
    6j-floor(j/2)<=C*<=2(H-h-z-R_1-mu_A-L_f/2)-3E.         (4)

If l=0 then m+w=m+r_1=3k+beta. The joint witness bound (packing nine (22)) gives h<=k-8-2beta for j=0, impossible, and h<=k-9-2beta+j<=j-6 for j>=1. Thus j>=7, contrary to 5j<=C*<=24. Let l>0 and t=m+w-3k>=0. For j=0 the same bound gives h<=k-8-beta<=0, impossible. For j>=1 it gives

    h+h_Q+R_1+E+L_f/2+t <= j+4-beta.                       (5)

The double-neighborhood count (packing nine (14),(15)) with s=m-k-2z-t yields

    beta-5+t-9z+T_P+R_M+R_1/2+E(2-E)/2 <=0.                (6)

The contracted face bound and maximum-excess witness bound are

    3(m+h)+R_1+R_M+3E-6k+12 <=2f_4
        <=2mu_A+z(z-1)+2h+4r_H,
    w<=2(h+2r_H)+E+2j<=6h+E+2j,                         (7)

where r_H counts high-rank blockers and r_H<=h.

We reduce the cases using only these inequalities.

* If beta>=7 or h>=3, then j>=4 from (5), and C*<=20 from (4), contradicting C*>=22. The same excludes beta=6,h=2. Thus (beta,h) is (5,1), (5,2), or (6,1).
* If E>=2 then j>=4 and C*<=18, impossible. If E=1 then j>=3, C*<=21, hence j=3. Equation (5) forces beta=5,h=1,R_1=t=L_f/2=h_Q=0. Equation (6) requires z>=1. Since C*>=17 and H=13, (4) gives R_M+T_P>=8 and z+mu_A<=2. By (7), w<=13, m>=26, so 2f_4>=3m-60>=18, whereas 2f_4<=2mu_A+z(z-1)+6<=8. Thus E=0.
* Now z>=1, since z=0 in (6) would force R_M+T_P=0 contrary to (4). If beta=6,h=1 then j>=3 and C*<=20, so j=3. For z=1, (6) gives R_M+T_P<=8, impossible since C*>=17. For z>=2, (4) gives R_M+T_P>=9 and z+mu_A<=2, so z=2, mu_A=0. By (7), w<=12, m>=27, and 2f_4>=3m-63>=18 but 2f_4<=8. Thus beta=5.
* If h=2 then j>=3, and C*<=20, so j=3. Equation (5) is tight, forcing R_1=E=t=L_f/2=h_Q=0. As R_M+T_P>=9, (4) gives z+mu_A<=2, so z is one or two.
* If h=1 then j>=2. For j>=4, z>=2 gives C*<=20, impossible, while z=1 in (6) gives C*<=18, also impossible. If j=3 then R_M+T_P>=9, so z+mu_A<=3. By (7), w<=12 and m>=27, giving 2f_4>=18, while 2f_4<=2mu_A+z(z-1)+6<=12. Thus j=2. Equation (5) is again tight, and R_M+T_P>=6 yields z<=6.

It remains to improve the compatible-witness count in the two tight cases.

## 4. General near-saturated witness improvement

Use the maximum-excess packing notation of packing eleven. Let S be the union of high-blocker support, |S|<=3h, and W0 the capped private witnesses with sole blocker outside S. The other witnesses lie in Y=W union (M0 minus Q). Let Y0 be those compatible with Q; alpha(Y0)<=j, W0 subset Y0. When E=0, the conflict graph on W0 is a union of two matchings (private groups of capped size two and degree-two external centers), hence bipartite. Every vertex of Y outside W0 has at most one neighbor in W0, by the maximum-excess exchange lemma. Unmarked multiply-blocked vertices have none.

Suppose E=R_1=0 and at least 2j-1 active groups lie outside S. Then |W0|>=2j-1 and |W0|<=2j by bipartiteness. If |W0|=2j, both bipartition classes have size j, and any extra vertex in Y0 would extend one of them, impossible. If |W0|=2j-1, all witnesses come from distinct groups, so their conflict graph is a matching. It must have j-1 edges and one isolated vertex u (else alpha(W0)>j). Any extra vertex in Y0 must meet u, since otherwise one can select u and one endpoint of each edge avoiding its at most one neighbor, then add that vertex. Only protected private witnesses can meet u; u has exactly two external centers because R_1=0. If two extra witnesses meet u, they use different degree-two external centers, and are compatible by girth eight (otherwise a conflict triangle would lie in one center). Neither has any other neighbor in W0. Adding both to one endpoint of each matching edge gives j+1 independent vertices, impossible. Thus in either case

    |Y0|<=2j.                                                   (8)

Returning to the two tight packing-thirteen cases: h=1,j=2,z<=6 gives at least 13-6-3=4 unprotected active groups; h=2,j=3,z<=2 gives at least 13-2-6=5. Apply (8), improving the usual C(j)=3j-1 by j-1>=1 in the joint witness proof (count conflicts via external/port centers, then use (8)). Consequently the right side of (5) falls by at least one, contradicting its equality in both cases.

This proves Theorem B for independent targets. Subdividing target-target matching edges preserves all target packing and covering numbers and yields independent targets, as in the previous proofs.

## 5. Scope

The order obstruction is universal for minimum planar independent-target residuals; the three-star gain and near-saturated witness improvement also hold without a packing-number cap in their stated hypotheses. The analytic packing threshold rises from twelve to thirteen. No finite graph search is required. The unrestricted planar/K5-free problems, mixed target components beyond matchings, and external priority remain open.
