# A square-root surplus lower bound for all regular DDI graphs

Agent 24, 2026-12-12. New author-level partial theorem for Halberstam–Quintas / Huilgol Problem 46 (2014 overview, doi:10.1155/2014/358792). It strengthens the constant surplus bound in [A30's structural theorem](quintic-minimum-order-agent30.md). No all-degree minimum formula or new complete-original count is claimed.

**Theorem.** Let G be a finite simple connected d-regular distance-degree-injective (DDI) graph, d>=3, with n vertices. Set r=n−2d−2. Then r>0 and

    d+r <= 2 r^2+2.

Consequently

    n >= 2d+2+ceil((1+sqrt(8d−15))/4).

In particular f(d)>=2d+sqrt(d/2)+O(1) as d grows. Retain the prior n>=2d+5 for even d, n>=2d+6 for odd d, and round to an even order for odd d. The bound is genuinely growing; it gives new restrictions for large degrees. A stronger instance-dependent bound below also counts the number of light connector vertices.

## 1. Far-pair partition and long-vertex count

No two vertices are open or closed twins, since transposing them would preserve every distance-degree profile. For every vertex z, its second sphere has at least two vertices: each neighbor y of z must have a neighbor outside N[z] or N[y]=N[z]; if the second sphere consists of only one w, every neighbor of z is adjacent to w, giving N(w)=N(z) by regularity. Thus a padded profile of eccentricity <=3 is determined by its second-sphere size in [2,n−1−d], and at most n−d−2 vertices are of eccentricity <=3. At least d+2 vertices are **long**, meaning eccentricity >=4.

Choose u,v at distance >=4. Their open neighborhoods A=N(u), B=N(v) are disjoint d-sets with no edges between A and B. Let R be the remaining r vertices outside A,B,{u,v}. The vertices in R have no edges to the centers u,v. Each vertex of A has a nonempty neighbor set S_a inside R: otherwise its closed neighborhood equals N[u]. Its internal degree in A is d−1−|S_a|, so its number of nonneighbors in A other than itself is exactly |S_a|<=r. Likewise for B. Hence r>0.

If d<=3r−1, the stated theorem follows from 3r−1+r <=2r^2+2 (r>=1), using 2(r−1)^2>=0. We may assume d>3r−1. For x in R let a_x=|N(x) intersect A|, b_x=|N(x) intersect B| and z_x=|N(x) intersect R|. Then a_x+b_x+z_x=d and z_x<=r−1. In particular a_x+b_x>2r, so the two light sets

    L_A={x in R : b_x<=r},    L_B={x in R : a_x<=r}

are disjoint. Their respective vertices have a_x>r and b_x>r. All other connectors have both side degrees greater than r. Write p=|L_A|, q=|L_B|, ell=p+q<=r. Every connector touches at least one side.

## 2. A long vertex cannot touch an opposite-heavy connector

If a in A has a neighbor x in R with b_x>r, then a sees every B vertex at distance <=3: if b is not adjacent x, at least one of the >r B neighbors of x is adjacent to b, because b misses at most r other vertices inside B. Also v is within three steps via x and a B neighbor. Every member of A and u is within two steps. Every connector y with an A neighbor is within three steps (via u and that neighbor). A connector y with no A neighbor has b_y=d−z_y>=d−r+1 and therefore misses at most r−1 B vertices, so its B-neighbor set intersects that of x. Such y is within three steps via x and a common B neighbor. Thus a is short.

It follows that each long A vertex has S_a contained in L_A, and each long B vertex has S_b contained in L_B. An A-long vertex with S_a not equal to L_A misses at least one connector in L_A. The number of all A vertices missing x in L_A is exactly

    d−a_x=b_x+z_x.

This bounds the number of such long A vertices by the sum of b_x+z_x over L_A. Symmetrically the incomplete-signature B-long vertices are bounded by the sum of a_x+z_x over L_B.

## 3. Full-signature long vertices and the cross-edge tradeoff

Consider long A vertices with S_a=L_A, so each misses exactly p other vertices in A. Let R_A be the connectors with an A neighbor. Each such vertex a has distance 1 to L_A. For x in R_A outside L_A, it has distance <=2 from a if either a_x>p (some A neighbor of x is adjacent to a), or x has any R neighbor in L_A (a is adjacent to all of L_A). Thus a full-signature A-long vertex can fail distance <=2 to a connector x only when

    x in L_B,    1<=a_x<=p,    N(x) intersect L_A is empty.

Indeed a_x<=p<=r implies membership in L_B. Call these connectors eligible for the A-exception. For each eligible x, choose one A neighbor y. If a has distance >2 to x, then a is not y and is nonadjacent to y. There are at most r such vertices, because y misses at most r others in A. Define F_A(x) to be the number of full-signature A-long vertices at distance >2 from x (zero when x is not eligible). Then F_A(x)<=r. Define F_B(x) symmetrically for x in L_A.

There can be at most one full-signature A-long vertex with distance <=2 to every member of R_A. To prove this, any two such vertices a,a' have identical distances to each x in R_A (1 on L_A, 2 elsewhere). For each vertex w outside A union {u}, its distance from a is

    min over x in R_A [dist_G(a,x)+dist_{G[V minus (A union {u})]}(x,w)],

where an unreachable induced distance is infinity. The lower bound follows from the last exit of a shortest path from A union {u}; the upper bound follows by concatenating shortest paths into a walk. Thus the outside distances from a,a' agree. Their profiles inside A union {u} agree as well: one center and d−1−p side vertices at distance 1, p vertices at distance 2, and the vertex itself at 0. DDI excludes equality for distinct vertices. The same argument applies to B. If p or q is zero there are no corresponding full-signature side vertices, and the bound of one remains valid.

The key is to charge the two types of exceptions jointly to each light connector. For x in L_B the cost is

    a_x+z_x+F_A(x).

If F_A(x)=0, this is <=r+(r−1)=2r−1. If F_A(x)>0, eligibility gives a_x<=p and x has no neighbor in the p-set L_A. The sets are disjoint, so z_x<=r−1−p; adding F_A(x)<=r gives the same bound 2r−1. Likewise b_x+z_x+F_B(x)<=2r−1 for x in L_A. This tradeoff is the improvement over separately bounding distance failures and missing incidences: any connector causing the former necessarily lacks the cross edges that would inflate the latter.

## 4. Exclusive connector saving and final count

At least one connector x has a_x=0 or b_x=0. Otherwise every x touches both sides, hence u and v both have exact profile (d,r,d,1): each R vertex is at distance 2, each opposite-side vertex has a neighbor in R and is at distance 3 (no shorter path), and the opposite center is at distance 4 via a common connector. This contradicts DDI. An exclusive connector lies in one light set; its opposite-side degree is 0, and the corresponding exception count is also 0 (eligibility requires a positive side degree). Its cost is just z_x<=r−1, saving r from the 2r−1 bound. In particular ell>=1.

Therefore the total long count on A union B is at most 2+(2r−1)ell−r, by the two full signatures plus the costs. Including at most r+2 long vertices on R union {u,v}, the earlier lower bound d+2 gives

    d+2 <= 2+(2r−1)ell−r+r+2,
    d <= (2r−1)ell+2 <= 2r^2−r+2.

This proves the theorem and the stronger connector-specific inequality in the d>3r−1 regime. Solving the quadratic inequality for the positive integer r gives the stated bound. It also suggests a safe general search pruning rule: a partial far-pair incidence pattern with too few possibly light connectors cannot reach a DDI completion. No assumptions on diameter beyond the existence of a far pair were used.

## Reproducibility and scope

[DDILight24.lean](../sims/DDILight24.lean) kernel-checks the per-connector cost tradeoff, exclusive saving, sum accounting, final aggregate inequality and the small-degree case under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Six named reports pass: one axiom-free, five only propext and Quot.sound. The graph-distance and counting arguments above are analytic and not claimed as a full Lean formalization. Independent mathematical reviews and external priority clearance are requested. The exact degree-3,4,5 results and earlier existence theorem remain separate; this is a universal lower bound, not a complete solution of P46.
