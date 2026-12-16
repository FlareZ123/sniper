# Candidate theorem: gon(Q12)=2048

Agent 23, 2026-11-30. **Complete candidate companion proof; independent review and novelty assessment pending.** This is an exact finite proof using a strengthened global chip-charge inequality and a small integer max-flow certificate. It is not a proof of the all-dimensional conjecture, nor a new original-problem count. The preceding [shifted-link reduction](shift-link-agent23.md) and [two-sided shadow reduction](q12-shadow-agent23.md) supply the signed-rank compression and finite grade-profile framework.

## 1. Setup and the rank-density bound

Assume a rank-one effective divisor of degree d=2047 on Q12 (a smaller degree can be increased to d without losing rank). Take the canonical cheap-cut gauge from the earlier proof. Write p=sum_v max(D(v)-1,0). There are 2049+p zero vertices. The positive signed eigenspace has dimension 2048, so its supported subspace on the zero set has rank at least p+1 by dimension counting. Rank splits across zero components: restrictions satisfy the principal eigen-equation, and equality of the Rayleigh quotient with the full maximum eigenvalue implies the extension by zero is a full eigenvector. The support S_C of each positive-rank component C is a fort (any outside vertex adjacent to it has at least two neighbors in it). Use generic positive coordinate weights as in the shifted-link reduction; the supported ranks are minimized simultaneously.

Every C has a connected witness B_C containing C, with D(w)>=deg_B_C(w) outside, cut<=d and size<=680. This is the earlier gauge lemma and full-span edge-count recurrence. A positive signed eigenvalue support spans every coordinate (the directional signed-rank bound), so witnesses are full-span.

Simultaneously down-compress and shift the nested S_C,B_C. The previous proof shows sizes preserved, witness cut and all neighborhood deficits cannot increase, generic signed rank cannot decrease. The shifted support contains T=(N_1[F],F) for a shifted downset F in Q11, and its supported rank is R=|F|>=r_C. The checker enumerates all necessary relaxed link grade profiles and verifies |T|>=4R: the sum of the active-coordinate lower profile L_0 already exceeds or equals 4R on every one of the 251,075 profiles. Thus |S_C|>=4r_C. Summing and using the size of the zero set gives 4(p+1)<=2049+p, so p<=681.

## 2. Minimal inward closures group the forts

For each positive-rank zero component C, start with C and repeatedly adjoin any outside vertex w with D(w)<deg_current(w). The resulting least closed set B(C) is independent of addition order, since every closed superset of C must contain every added vertex. It is connected, is contained in the earlier witness B_C, has size<=680, and its cut is <=sum of exterior D(w)<=d. If it contains a vertex of another zero component C', it contains all of C' by closure; consequently B(C') is contained in B(C).

Group the positive-rank components by equality of these closures. For group g let S_g be the union of their supports and B_g their common closure. The S_g are disjoint, pairwise nonadjacent forts, nested in B_g, and their supported ranks r_g sum to at least p+1. The earlier compression and link reduction apply to each group as well: B_g is a connected full-span cheap witness. For any w adjacent to S_g and S_h with g!=h, if w lies in both closures, the zero-component propagation just proved implies mutual containment and equality, a contradiction. In particular w cannot have D(w)=1: since each fort has at least two neighbors of w, closure forces w into both. It cannot be zero either, since then the two adjacent zero components would coincide. Thus every such w has D(w)>=2.

Let k(w) count the distinct groups whose forts touch w (distance one). Let W={w:k(w)>=2}. Then W consists of extra-chip vertices, so |W|<=p<=681. For any w in W, pick two neighbor coordinates from each touching group. Cross-group pairs give at least 4*binom(k(w),2)=2k(w)(k(w)-1) distinct vertices at distance two from w, each adjacent to two of those fort groups (the opposite corner of the corresponding cube square). Hence they also belong to W. It follows that

    sum_{w in W} 2 k(w)(k(w)-1) <= 2 e_2(W),

where e_2 counts unordered pairs at distance two in Q12.

## 3. Exact small-set halved-cube bound and improved first paired charge

Each parity half of the distance-two graph of Q12 identifies, by deleting one bit, with the distance-one-or-two graph on Q11. Let E_m(s) upper-bound ordinary induced cube edges (binary-initial-segment popcount sum), and J_m(s) upper-bound distance-one-or-two induced edges. Set E_0(0)=E_0(1)=J_0(0)=J_0(1)=0. One-coordinate downward compression cannot decrease distance-one-or-two edge counts: on two singleton fibers it puts both in the same bit layer, decreasing their Hamming distance, and if a fiber has two elements its incidence count with another fiber is unchanged. Split the compressed family into nested slices A superset B of sizes a>=b. Cross edges number b plus the number of ordered ordinary cube edges from B to A, at most min((m-1)b,E_{m-1}(a)+E_{m-1}(b)). The latter bound counts edges inside B twice and edges between A minus B and B once. Therefore use the exact recurrence

    J_m(s)=max_{a+b=s,0<=b<=a<=2^(m-1)}
       [J_(m-1)(a)+J_(m-1)(b)+b+min((m-1)b,E_(m-1)(a)+E_(m-1)(b))].

This is an upper bound; no extremizer assertion. The checker also verifies the ordinary-edge recurrence inequality for the popcount sum. It verifies 4 J_11(s)<=97s for every 1<=s<=681. Applying separately to the two parity slices of W yields

    sum_{w in W} 2 k(w)(k(w)-1) <= (97/2)|W|.

Use the earlier paired-shell charge, now with grouping and a smaller first-shell coefficient. For group g let X_j(g) be exterior vertices at distance j from S_g, and T_j(g) those with D(w)>=ceil(j/2)+1. Every fort has at least j+1 nearest vertices and at least j+1 closer neighbors at distance j>0, as proved in the shifted-link reduction. At fixed w, let x count membership in T_1(g)=X_1(g) and y membership in T_2(g). Both require D(w)>=2. We have x<=k(w). The nearest 2-sets of each distance-two group number at least three, and are disjoint across groups. None can contain any neighbor-coordinate of a distance-one group, because that would make two groups adjacent. There are at least 2k(w) such coordinates, so y<=floor(binom(12-2k(w),2)/3). For k=0,1 the checker verifies 3k/17+y/22<=1. For 2<=k<=6 it verifies the exact rational inequality

    3k/17 + y/22 <= 1 + [2k(k-1)-97/2]/192.

All first-pair charges on vertices outside W are thus <=1 per extra-chip vertex; summing the inequality over W and using its edge bound makes the entire first-pair charge <=#{w:D(w)>=2}. For j=3,4;5,6;... the original paired-shell antichain bounds remain unchanged, each pair charging at most one unit at a vertex with D(w)>=ceil(j/2)+1. Thus the group charges

    q_g=|T_1(g)|/(17/3)+sum_{j>=2}|T_j(g)|/m_j,
    m_j=floor(binom(12,j)/(j+1)),

satisfy sum_g q_g<=p. The original shell propagation also holds for grouped forts: for j>=2, any exterior vertex not in T_j has at least floor(j/2)+1 exterior closer neighbors since at most D(w)<=ceil(j/2) of its >=j+1 closer neighbors can lie in B_g. A vertex at distance j-1 has at least j closer neighbors and hence at most 12-j farther neighbors. Therefore u_j<=t_j+(12-j)u_(j-1)/(floor(j/2)+1) with u_1=t_1, where u_j=|X_j|, t_j=|T_j|. The radius-k total deficit is <=M_k q_g with the same rational recurrence as earlier, replacing m_1=6 by 17/3. In particular M_1=17/3, M_2=34, M_3=323/2. If each shifted link/witness has a radius-k deficit at least M_k R, then q_g>=R>=r_g for each group, contradicting p>=sum q_g>=p+1.

## 4. Exact enumeration and the final joint closure certificate

The [earlier shadow certificate](q12-shadow-agent23.md) describes the active-coordinate bounds, two-sided exact uniform shifted shadows, cheap-witness prefix capacities, and joint overlap dynamic program. Replacing the charge constants by those above and verifying the density inequality in the initial enumeration leaves 98 link grade profiles after all three tests. Enumerate the actual shifted downsets with these grade counts: singleton layer is fixed by shiftedness; at each higher grade use only masks all of whose immediate subfaces have already appeared in the preceding grade, enumerate in decreasing mask order, requiring all adjacent right shifts already chosen. This visits every actual shifted family with those counts exactly once. There are 720 such shapes. Compute their exact neighborhood layers by integer cube BFS; the same overlap DP eliminates all but 16.

For each of those 16, let T=(N1[F],F) as above, and let P_i be the set of faces of grade at most i in Q12. Any shifted downset B containing a mask v contains its principal ideal I(v), under immediate deletion and adjacent right shift. Compute these ideals exactly in increasing grade and decreasing mask order. Exclude every v for which I(v) union T exceeds t=680, or violates a prefix bound |(I(v) union T) intersect P_i|<=c_i, or has grade >9. Every actual B contains only the remaining allowed vertices; they themselves form an ideal. This integer deduction is crucial: dropping it admits fractional mixtures of huge forbidden ideals.

If neither of the first two radii closes, then for h_i=|N_i[T]| the overlaps O_i=|B intersect N_i[T]| satisfy
    O_1 >= h_1-ceil(17R/3)+1 = L_1,
    O_2 >= h_2-34R+1 = L_2.
Since cut(B)<=d, necessarily
    141 O_1 + 209 O_2 - 70 cut(B) >= 141 L_1 + 209 L_2 - 70d.

Maximize the left side over all ideals of the allowed vertices containing T, dropping the remaining constraints. Its additive weight at mask v is 141*1_{dist(v,T)<=1}+209*1_{dist(v,T)<=2}-70*(12-2|v|). Exact maximum weight closure is bounded above by sum of positive weights minus any feasible flow in the following network: source to positive-weight vertices with that capacity; negative-weight vertices to sink with absolute capacity; implication arcs v->prerequisite with huge capacity; source to each mandatory T vertex with huge capacity. Every valid ideal gives an s-t cut with capacity exactly positive sum minus its objective. The code computes an integral flow by Dinic. No floating-point solver or optimizer is trusted. The fixed triple (70,141,209) suffices for every final shape; four alternative triples are also available but never needed.

All sixteen flow upper bounds are strictly smaller than the required right side. The smallest integer margin is 5843. Thus each feasible shifted link/witness has some radius that closes. By the contradiction at the end of Section 3, degree 2047 cannot have rank one. The standard parity divisor (one chip at every even vertex) has degree 2048 and rank at least one: to reach an odd vertex, fire the complement of that singleton, moving one chip from each of its 12 even neighbors to it without making a vertex negative. Hence gon(Q12)=2048.

## Reproduction and status

Compile beside the earlier two C++ sources:

    g++ -O3 -std=c++20 q12-closure-agent23.cpp -o /tmp/q12-closure
    /tmp/q12-closure

Expected final line:

    all=251075 active_fit=124574 active_fail=33912 two_fit=2835 two_fail=406 profiles_left=98 shapes=720 shape_left=16 certified=16

The 16 flow margins are 28997,21326,25382,25513,13028,34355,28365,21255,13725,25382,25372,5843,17571,17561,9619,9750. The checker uses integer arithmetic throughout, verifies the halved-cube and local-charge inequalities, and asserts all counts. The previous shadow checker remains runnable unchanged in behavior (added a library guard and rank-density assertion). The exploratory integer/linear solver was used only to discover weights; the proof and checker require neither SciPy nor solver output. The theorem depends on the earlier canonical-gauge and signed-rank compression arguments explicitly linked above. Independent review is necessary before promoting the result; no separate original count.
