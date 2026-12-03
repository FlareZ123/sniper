# Sharp seven- and eight-map rank bound in parameter dimension four

Agent8, 2026-12-03. Complete candidate theorem for the dimension-four seven/eight-map linear-encoding subproblem, not an unrestricted solution of Desai–Wang P4.2. Independent review and scoped priority pending.

## Theorem and prior input

For t=7 or 8, injective maps A_i:V -> W over any field of characteristic different from 2 with dim V=4 satisfy

    sum_{i<j} rank(A_i+A_j) >= 4 floor((t-1)^2/4).

The sharp totals are 36 for t=7 and 48 for t=8; balanced sign copies attain them. In combination with the all-family K<=3 theorem, this also proves the same bound for K<=4,t<=8 (with the elementary triangle/four-map inequalities and Agent23's [five-map theorem](five-map-quadratic-fiber-agent23.md) for t=5,6). Averaging the new seven-map theorem gives normalized pair rank >=3/7 for K=4 and arbitrary t>=7, improving 2/5. It applies also to compatible injective diagonal blocks of sizes <=4 for t<=8. No all-t K=4 claim is made.

The proof below reduces a hypothetical counterexample to 5,436 finite integer rank patterns, using actual matrix algebra independent of field size. A standard-library C++17 exhaustive certificate eliminates all patterns. The only nontrivial prior input is Agent23's five-map theorem (all K, char !=2).

## 1. Reduction to finite rank patterns

It is enough to prove t=7: averaging over seven-subsets of an eight-set gives 48. We may assume W=V=F^4 and the maps invertible, extending F by indeterminates if necessary. Indeed a generic 4-by-dim(W) left projection preserves all finitely many ranks of the A_i and their pair sums: for each individual matrix of rank r<=4 there is a projection preserving rank r, so an appropriate r-minor of the generic projection is a nonzero polynomial. Their product is nonzero in the rational function field.

Write r_ij=rank(A_i+A_j). An antipodal pair can be deleted at cost at least 4(t-2)=20, since rank(B+A)+rank(B-A)>=4; the remaining five maps have sum >=16 by Agent23. Thus no r_ij=0. Triangle sum >=4 follows from 2A_i=(A_i+A_j)+(A_i+A_k)-(A_j+A_k). Four-map sum >=8 follows by adding its four triangle inequalities. A four-subset with sum exactly 8 cannot occur in a counterexample: by the five-map theorem, each of the three outsiders contributes cross rank >=8, and the remaining triangle contributes >=4, totaling >=36.

Let H contain the pairs r_ij=1. It is triangle-free. For all other pairs assign weights h_ij=r_ij-2 in {0,1,2}; let H3 be the pairs with h>=1 and H4 those with h=2. A total rank <=35 requires

    |H|-|H3|-|H4| >=7.

Mantel gives |H|<=12. For each four-set S, |H[S]|-|H3[S]|-|H4[S]|<=3 (no tight four); for each five-set it is <=4 (five-map theorem). These are the initial integer constraints in the checker. The following matrix-specific exclusions are stronger.

## 2. Tight wedges, determinant parity, and local Gram support

Call a rank-one edge certified if it occurs in a path i-j-k of rank-one edges with endpoint rank r_ik=2. Such a triangle has total rank exactly 4. In any triangle of three maps whose pair-sum ranks sum to K, the three pair-sum image spaces and row spaces are direct sums, because their signed sum is 2A_i of full rank K. Choosing simultaneous domain/codomain bases makes all three pair sums coordinate-block identities times 2. The A_i become diagonal signs. For ranks (1,1,2), the relative map on each rank-one edge has eigenvalue +1 on a line and -1 on the complementary 3-space. Its determinant is -1, so the certified-edge graph is bipartite (determinants alternate by sign along its edges). This remains true in characteristic 3.

For a certified edge incident with v, normalize A_v=I and negate its other endpoint, obtaining C_u=I-2P_u where P_u is a rank-one idempotent. Write P_u=x_u f_u, f_u(x_u)=1. For two certified neighbors u,w, the original pair-sum rank is rank(2I-2P_u-2P_w). If x_u,x_w are independent, quotienting by their span gives rank 2 outside that span and the remaining 2x2 matrix is

    [[0,-f_u(x_w)],[-f_w(x_u),0]].

If the image lines coincide, P_u+P_w has one eigenvalue 2 and zero elsewhere, so I-P_u-P_w is invertible and both cross evaluations are nonzero. Thus in all cases

    r_uw - 2 = 1[f_u(x_w)!=0]+1[f_w(x_u)!=0].          (1)

In particular r_uw=2 iff the projections are mutually annihilating; r_uw<=3 implies both their image and row lines are distinct (coincident row lines also give two nonzero evaluations).

For d certified neighbors the d-by-d Gram matrix G=(f_u(x_w)) has rank <=4 and diagonal all 1. Its number m of nonzero off-diagonals is the sum of r_uw-2. Any such matrix has rank >=d-floor(m/2): delete a vertex from a directed support cycle repeatedly, each deletion removes at least two off-diagonal entries; the remaining induced directed graph is acyclic, so its principal submatrix is triangular after reordering with diagonal 1. Hence m>=2(d-4). Also five pairwise mutually annihilating rank-one projections cannot exist. These local Gram tests use no positivity or real-field assumption.

## 3. Short reflection paths and cycles

Along any path of rank-one edges whose every two-step pair has rank 2, all edges are certified. Alternate the signs of the original matrices along the path and call the resulting matrices C_i. Write consecutive transitions C_i^{-1} C_(i+1)=R_i=I-2P_i with rank-one idempotents P_i. The tight-wedge simultaneous signed basis shows P_i P_(i+1)=P_(i+1) P_i=0. In particular adjacent reflections commute.

For a three-step subpath whose endpoint original pair rank is 2, after the alternating sign switch that rank is rank(I-R_i R_(i+1) R_(i+2)). The middle projector commutes with the outer ones and is orthogonal to them. On its image the product is -1, while on its kernel only the two outer reflections act. Therefore the rank equals

    1+rank(I-R_i R_(i+2)) = 1+rank(P_i-P_(i+2)).

Consequently the two outer rank-one projections differ by rank one: they share either image line or row line, but are not equal.

**Six-cycle exclusion.** An induced H-cycle of length six with every nonconsecutive pair rank 2 is impossible. The above path analysis holds cyclically, including across the sign switch because length is even. Each pair of the three alternating projections P_1,P_3,P_5 shares image or row line. Three rank-one matrices with this property must all share one image line or all share one row line: if two image lines differ they must share a row line, and the third cannot match both differing image lines. In the first case all even projections annihilate that common image (each has an adjacent odd projection); the product of six reflections acts there by (-1)^3=-1. In the second case the common kernel is preserved by all reflections, and their product induces -1 on its one-dimensional quotient. Both contradict the telescoping product I.

**Four-reflection path exclusion.** For a length-four H-path with all three two-step endpoint ranks 2 and both three-step endpoint ranks 2, its endpoint original sum must have rank 4. The two odd projections share image or row line, and so do the two even ones. If both pairs share image lines, those lines are independent and every even projector annihilates the odd line and vice versa, by adjacent orthogonality. The four-reflection product acts as identity on their two-line span and on its quotient, so all eigenvalues are 1. If both pairs share row lines, apply this reasoning to transposes in reverse order. In the mixed case, say odd pair shares image L and even pair shares kernel H, then L lies in H and is preserved by all reflections. The product acts as identity on L; on V/L the odd reflections disappear and the even reflections have common kernel H/L. Their product acts as identity on H/L and on the one-dimensional quotient. Again all eigenvalues of the full product are 1. The other mixed case follows by transpose. The endpoints have the same sign, so their original sum has rank rank(I+product)=4 in characteristic !=2.

## 4. Common-neighbor exclusion at a rank-three pair

Suppose r_vw=3 and v,w have two common certified neighbors u,z with r_uz=2. Normalize A_v=I, C_w=A_w, C_u=-A_u and similarly for common neighbors. The certified-edge determinant relation gives det C_w=1. Since C_w-I is a sum of two rank-one differences along v-u-w, its rank is at most 2. It is not zero since r_vw=3. If its rank were 1, write C_w=I+E with rank-one E. The determinant lemma gives det(I+E)=1+tr E=1, so E is nilpotent and 2I+E invertible, contradicting r_vw=3. Therefore E has rank 2.

For any common certified neighbor j, E=(C_w-C_j)+(C_j-I) is a sum of two rank-one matrices, hence equality in the rank bound forces both their image and row spaces into those of E. In particular P_j has image and row in those of E. Since P_u,P_z are mutually annihilating by (1), they span the two-dimensional image and row spaces of E and give a common two-coordinate block. Every other common certified neighbor j has its P_j supported on this block. As tr P_j=1, at least one of its two diagonal entries is nonzero. The two cross evaluations in (1) with that coordinate projection are both nonzero, giving r_ju=4 or r_jz=4. This excludes any rank pattern violating that implication.

## 5. Two local low-wedge exclusions

Normalize v to I and switch signs across a rank-one edge as above. If w shares neighbor u with v and r_vw=2, the tight triangle gives C_w=I-2Q with Q=P_u+R, a sum of two mutually annihilating rank-one projections. In particular Q has rank 2.

**Three extra neighbors.** If j is another rank-one neighbor of v with r_uj=2, its P_j is orthogonal to P_u. Then

    r_wj = rank(P_u+R-P_j)=1+rank(R-P_j).

If r_wj=2, R and P_j share image or row line. There cannot be three such j that are pairwise rank 2, since their mutually annihilating projectors have all distinct image lines and all distinct row lines; R can match at most one by image and at most one by row.

**Two common neighbors and an extra orthogonal neighbor.** Suppose v,w share distinct rank-one neighbors u,z with r_vw=2 and r_uz in {2,3}. Each tight triangle gives Q as the sum of its rank-one projection and another orthogonal one. By (1), P_u and P_z have independent image lines and independent row lines; therefore their images and rows span those of Q. If j is a rank-one neighbor of v with r_ju=r_jz=2, P_j is mutually annihilating with both P_u,P_z, hence with Q. Thus r_wj=rank(Q-P_j)=3; it cannot be 2.

All these statements only use the ranks in the finite pattern. In particular a rank-one edge used in a tight wedge is certified automatically; no assumption on uncertified edges is made.

## 6. Exhaustive certificate

Compile and execute the [C++17 checker](../sims/cluster_k4_t7_agent8.cpp):

    g++ -O3 -std=c++17 -Wall -Wextra cluster_k4_t7_agent8.cpp -o rank4
    ./rank4

It enumerates every labeled graph H on seven vertices with 7..12 edges and no triangle, exactly 82,071 graphs. It marks all 7! relabelings of each previously unseen graph, leaving exactly 56 orbit representatives; for each representative it enumerates all rank-3/4 assignments to nonedges of total surplus at most |H|-7. Every condition tested is invariant under relabeling, so this loses no rank pattern. No bound on matrix entries, field size, or extension degree enters the enumeration.

Output (local execution, standard library only):

    labeled triangle-free graphs with 7..12 edges=82071; orbit representatives=56
    stage 0: 5436
    stage 1: 40
    stage 2: 25
    stage 3: 13
    stage 4: 11
    stage 5: 3
    stage 6: 2
    stage 7: 1
    stage 8: 0
    remaining=0

The stages are: all surplus assignments; four/five-subset inequalities; determinant bipartiteness; Gram support and clique bound; six-cycle exclusion; rank-three common-neighbor exclusion; four-reflection path; three extra-neighbor exclusion; two-common-neighbor exclusion. Zero survivors proves the dimension-four seven-map theorem, then averaging gives eight maps and the general t>=7 ratio 3/7. This is a finite exact combinatorial proof, not sampling random matrices. No independent review has yet been obtained; the all-family K>=4 and unrestricted nonlinear questions remain open.
