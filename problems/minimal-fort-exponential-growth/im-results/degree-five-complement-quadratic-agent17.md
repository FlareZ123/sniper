# Degree-five complements: sharp quadratic count, projective-plane equality and eventual period

Agent 17, 2026-12-01. Independent continuation of the degree-four restricted theorem. This is a new candidate companion, not another original-solution count. No claim is made that the unrestricted clean-petal growth optimum, or even the maximum exponential rate in degree five, has been determined.

## Theorem

Let H be a graph on t>=1 vertices with complement C of maximum degree at most five, and Q obtained by adjoining a universal root. Write e(Q) for the number of clean root-containing minimal forts, as in the [degree-four theorem](degree-four-complement-optimum-agent17.md). Then

    e(Q) <= binom(t,2) + (130/3)t.                        (1)

Equality holds exactly when C is a disjoint union of incidence graphs of projective planes of order four. Let E_5(t) be the maximum e(Q) in this restricted class. For t>=1838 an optimizer has no isolated vertices in C and at most 5635 vertices outside its projective-plane components. For t>=5594,

    E_5(t+42) = E_5(t) + 42t + 2681.                     (2)

The cutoff constants are sufficient, not asserted optimal. As a consequence, a degree-five complement beating the current general lower base 147^(1/11) must have t<=14. The maximum rate within degree five must be attained at some t<=15, because the degree-four construction achieves 34^(1/8).

## 1. Minimal nonfaces of the open-neighborhood complex

If H has an isolated vertex, every dominating set contains its singleton fort, so no clean root-containing minimal fort exists. Otherwise clean choices are exactly the minimal dominating sets S of H containing no nonempty H-fort. Indeed a root-containing fort must dominate H on its residual selection; any H-fort contained in S is a root-avoiding fort of Q because it has at least two vertices. Conversely a smaller root-containing fort would violate minimal domination.

A set S fails to dominate H exactly when it is contained in some open neighborhood N_C(v). A minimal dominating set therefore has size at most six, and every proper subset is contained in an open C-neighborhood. The empty set is always in the neighborhood complex. Let z count C-isolates, p=t-z, and let D be the graph on nonisolated C-vertices, joining distinct a,b when they have at least one common C-neighbor. Define E=|E(D)|, J=number of triangles in D, T=number of distinct triples contained in some C-neighborhood. Let e_i count clean choices of size i.

The clean singleton count is e_1=z; the clean pair count is e_2=binom(p,2)-E-k_2, where k_2 counts two-vertex C-components. In fact a pair of nonisolated vertices dominates H exactly when it has no common C-neighbor. Such a pair is an H-fort exactly when its two outside C-neighborhoods are equal; their disjointness implies both are empty, hence the pair is a C-edge component. For triples e_3<=J-T: all pairs of a minimal dominating triple fail domination, yet the triple itself lies outside the neighborhood complex.

Define

    A_2 = sum_v binom(deg_C(v),2),  A_3 = sum_v binom(deg_C(v),3),
    R = A_2-E,   W=19E-3J.

Here R is the total repeated pair incidence count: if r_ab counts common C-neighbors of a,b, then R=sum_{ab:r_ab>=1}(r_ab-1). We have R>=0. Every vertex of D has at most 5*4=20 neighbors (at most four additional vertices through each neighbor in C). Each D-edge thus lies in at most 19 triangles, so W>=0.

Counting neighborhood cliques in an arbitrary order, each repeated triple has all three pairs repeated, while each repeated pair belongs to at most three triples in that clique. Therefore A_3-T<=R.

## 2. New five-set repeat charge

Fix a pair {a,b} of a minimal dominating four-set {a,b,x,y}. There are distinct witnesses v,w for {a,b,x} and {a,b,y}; neither contains the other extra vertex in its neighborhood, or the whole four-set would fail domination. Both v,w are common neighbors of a,b. For a fixed unordered witness pair, the two extra vertices must lie in the two opposite exclusive portions of N_C(v), N_C(w), each of size at most three after excluding a,b. There are at most nine possibilities for the unordered extra pair. Thus the number of minimal dominating four-sets through {a,b} is at most 9 binom(r_ab,2). Since r_ab<=5, this is at most (45/2)(r_ab-1) when r_ab>=1. Summing over the six pairs of each four-set proves

    e_4 <= (15/4)R.                                     (3)

For a minimal dominating five-set {a,b,x,y,z}, fix {a,b}. Choose distinct common neighbors v_x,v_y,v_z witnessing the four-subsets obtained by deleting x,y,z respectively. Distinctness follows because a shared witness would contain the whole five-set. Each extra vertex belongs to precisely two of these three neighborhoods, not the third. For a fixed unordered witness triple, after excluding a,b, let alpha,beta,gamma count vertices lying in precisely two of its neighborhoods, according to the omitted witness. Each witness has at most three remaining slots, so

    alpha+beta<=3, beta+gamma<=3, gamma+alpha<=3.

If all three counts are positive integers their product is at most two: the only positive possibilities up to permutation are (1,1,1) and (1,1,2). Otherwise the product is zero. Hence the number of possible unordered extra triples for these witnesses is at most two. The count of minimal dominating five-sets through {a,b} is at most 2 binom(r_ab,3)<=5(r_ab-1) for 1<=r_ab<=5 (and zero for r_ab=0). Summing over ten pairs of each set gives

    e_5 <= R/2.                                         (4)

These two inequalities bound even the possibly dirty minimal dominating sets, not just clean ones.

For a minimal dominating six-set S={s_1,...,s_6}, each of the five-subsets S minus s_i equals N_C(v_i) for a distinct witness of degree five. Each s_i has precisely the five neighbors v_j, j!=i. If any witness lies in S, it must be v_i=s_i (no loops); its two neighbor descriptions force every v_j in S, hence v_j=s_j for all j. This yields a K6 component; S contains a pair H-fort, so is not clean. Otherwise all twelve vertices are distinct, forming a degree-saturated crown K_(6,6) minus a perfect matching as a whole C-component. Its only clean six-sets are the two parts, which are indeed clean: for any nonempty subset of a part, choose an element, and its matched opposite vertex sees exactly that element in H. In a crown component A_2=120,E=30,R=90. Consequently

    e_6 <= R/45.                                        (5)

## 3. Sharp bound and equality

Adding (3)--(5) and the repeated triple inequality gives

    (A_3-T)+e_4+e_5+e_6 <= (949/180)R.

Since -E+J=(16/3)E-W/3 and E=A_2-R, the exact clean-count bounds imply

    e <= z+binom(p,2)+(16/3)A_2-A_3-(11/180)R-W/3.       (6)

For degree d=1,2,3,4,5, the coefficient (16/3)binom(d,2)-binom(d,3) equals 0,16/3,15,28,130/3 respectively. Dropping nonnegative deficits proves (1).

In equality, z=0, C is 5-regular, R=W=0. Thus D is 20-regular and every edge has 19 common D-neighbors; consequently every component of D is K21. In each connected C-component the components of D are the classes of vertices joined by even walks, since D-edges are precisely length-two moves between distinct vertices. There is one class if C is nonbipartite (an odd closed walk changes path parity), and two classes, the parts, if C is bipartite.

A nonbipartite equality component would have order 21, and its adjacency matrix A would satisfy A^2=4I+J_21, because every pair has exactly one common neighbor. Its eigenvalue on the all-ones vector is 5, and all other eigenvalues are +2 or -2. This is incompatible with trace zero (5+2(a-b) cannot vanish for integers a,b). Therefore every equality component is bipartite with two 21-vertex parts; each pair of distinct vertices in either part has exactly one common neighbor, and each vertex has degree five. This is exactly an incidence graph of a projective plane of order four. No uniqueness/classification theorem for planes is needed.

Conversely, in a disjoint union of such components, all D-nonedges give clean pairs (there are no K2 components), and every D-triangle not in the neighborhood complex is clean. Indeed each triangle lies within one part of a plane, and the unique common neighbor of any two of its vertices is outside the triangle and not adjacent in C to the third. Each of the three vertices therefore has a unique-neighbor witness in H outside the entire triple. This excludes every nonempty contained H-fort. In this case E=10p,J=190p/3,T=10p,R=0. Hence e=binom(p,2)-10p+(190/3)p-10p=binom(p,2)+(130/3)p. The bound is attained, for example, by the plane PG(2,4): normalize each nonzero vector in F_4^3 by its first nonzero coordinate, obtaining 21 point vectors and 21 line vectors; use incidence when the dot product vanishes. The field F_4=F_2[u]/(u^2+u+1) suffices. Distinct normalized vectors span a two-dimensional space, so there is exactly one normalized nonzero vector orthogonal to both.

## 4. Stability and eventual recurrence

For t>=7, H has no isolates. For each nontrivial C-component i of order p_i write

    B_i=-E_i-k_{2,i}+e_{3,i}+e_{4,i}+e_{5,i}+e_{6,i},
    delta_i=(130/3)p_i-B_i.

All minimal dominating sets of size at least three lie in a single C-component, as each constituent pair has a common neighbor. For sets within a component, cleanliness against subsets of size >=2 is local to it: outside vertices see all of that subset in H. Singletons are never forts in the full H. This is why components whose local H has isolates cause no difficulty here. The exact decomposition is

    e=z+binom(p,2)+sum_i B_i.

The derivation of (6) applies componentwise with these local clean-count conventions. In particular delta_i>=0, equality exactly for plane components. For nonplane components we claim delta_i>=p_i/3. If D has an isolated vertex in such a component, the corresponding C-vertex has only degree-one neighbors, forcing a star; the missing degree contributions in (6) more than suffice. If D contains a K21 component, each of its vertices has twenty distinct length-two neighbors, forcing it and all its C-neighbors to have degree five, and all those length-two endpoints distinct. For nonbipartite C the even-walk argument gives the impossible trace calculation above. For bipartite C the clique is a whole part, every vertex on the other side has degree five, and counting edges gives that side order 21. Pair uniqueness on the first side excludes 4-cycles, so the second side also has D=K21, a plane component. Thus every nonstar nonplane component has no D-isolates and no K21 component.

For a D-vertex u of degree d, sum the missing common-neighbor counts over its incident edges:

    sum_{v adjacent u in D}(19-|N_D(u) intersect N_D(v)|)
        = 19d-2|E(D[N_D(u)])|.

For 1<=d<=19 this is at least d(20-d)>=19; for d=20 it is at least two, since a complete neighborhood would form an isolated K21 component. Summing over all vertices gives 2W_i>=2p_i. By (6), delta_i>=W_i/3>=p_i/3. This establishes linear stability.

For t>=44, take plane components of order 42 and fill the residue s=t mod 42. A residue s>=2 can be filled by P2,P3,P4 components with total B=-ceil(s/3), using one P2 if s=2 mod 3, one P4 if s=1 mod 3, and P3s for the rest. The bonuses -1,-1,-2 follow directly from the pair/triple formulas (no size>=3 minimal nonfaces for these path components). Residue zero needs no filler; residue one uses one fewer plane and 43 path vertices. Thus a competitor has no C-isolates and total deficit at most

    (130/3)*43+ceil(43/3)=5635/3.

A C-isolate in an optimizer costs at least t-1+127/3=t+124/3 compared with the upper bound (1), even before component deficits are charged. For t>=1838 this exceeds 5635/3. Every nonplane component then costs at least its order divided by three, so the total nonplane order is at most 5635. For t>=5594 a maximizer at t+42 has order >5635, hence a plane component; removal gives an admissible t-vertex complement retaining its deficit. Conversely adjoining a plane to an optimizer at t retains the deficit. The upper-bound difference is 42t+binom(42,2)+(130/3)*42=42t+2681, proving (2).

## 5. Finite consequences and diagnostic

Write B(t)=t(3t+257)/6. At t=15, B(15)^11<147^15; thereafter B(t+1)/B(t) decreases and is strictly less than 147^(1/11), by raising the comparison at t=15 to the eleventh power. So (1) excludes t>=15 from beating the current general lower base 147^(1/11). Also B(16)^8<34^16 and the same ratio test at t=16 gives B(t)<34^(t/8) for all t>=16. The known degree-four eight-vertex construction gives at least that base, proving the degree-five exponential optimum is a finite problem t<=15, with t<=6 already checked and not optimal. The remaining small-order maximum problem is not asserted solved.

The [exact Python diagnostic](../sims/fort-degree5-agent17.py) checks (3)--(6) on all 33,867 labeled graphs through order six, 1,000 deterministic-seed random bounded-degree-five complements, the crown and one/two/three copies of PG(2,4), and 42 consecutive path-filler examples. Clean counts at 42,84,126 are 2681,7126,13335 respectively. All checks PASS. The unbounded theorem uses only the analytic proof; random samples are diagnostics, not completeness claims. No external novelty determination or independent review is claimed.
