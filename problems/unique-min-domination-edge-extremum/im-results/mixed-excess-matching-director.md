# Matching charge for mixed excess in uniquely dominatable bipartite graphs

**Status (2026-12-02): new analytic companion theorem, independent review and external priority pending.** Director. This is a replacement extremal formula on a growing strip, not another original-problem count. It builds on Agent37's explicit family and the Critic's two-guard rectangle charge. The original Koch–Narayan conjecture was already refuted publicly in June 2026 (source note below).

## Theorems

Let G be a finite simple bipartite graph without isolated vertices, with unique minimum dominating set D of size k>=2. Fix a bipartition L,R, put a=|D intersect L|, b=|D intersect R|, a+b=k, and write |R minus D|=2a+u, |L minus D|=2b+v. For a,b>=1, u,v>=0, we prove

    e(G) <= 2k+2ab+(a+2b)u+(2a+b)v+uv
                  - min((a-1)u,(b-1)v).                 (A)

In particular, writing M(n,k) for the unrestricted bipartite maximum, for every k>=2 and 0<=t<=k-1,

    M(3k+t,k) = max_{1<=b<=k-1} [2k+2b(k-b)+(k+b)t].    (B)

Choose b to be a nearest integer to k/2+t/4, clipped to [1,k-1]. This extends the Critic's exact t=1,2 range (and the source's t=0). The known k=2 all-order theorem and Critic's exact (n,k)=(12,3) remain valid beyond this strip. No assertion of the general t>=k extremum is made.

## Private rectangles

For each guard x in L, let P_x be its exterior private neighbors, and for each guard y in R let Q_y be its exterior private neighbors. Every such block has size at least two: a single exterior private vertex replaces its guard, while if there is none, either remove the guard (when a second guard covers it) or replace it by an outside neighbor (which exists by isolate-freeness). All remaining outside vertices have at least two guard neighbors, all on the opposite bipartition side. Call the sets of these remaining right and left vertices U and V, respectively. Write

    alpha = sum_x (|P_x|-2), beta = sum_y (|Q_y|-2),
    |U|=u-alpha, |V|=v-beta.

For each opposite guard pair x,y let m_xy count missing edges between P_x and Q_y and g_xy indicate presence of guard edge xy. As in the [Critic's proof](bipartite-exact-small-excess-critic.md),

    m_xy - g_xy >= min(|P_x|,|Q_y|) >= 2.              (1)

Here is a self-contained reconstruction. If g_xy=0 and m_xy<min(block sizes), there is a row p and column q with no missing edges. Replacing x,y by p,q dominates G: their guard incidences cover x,y, their cross adjacencies cover the two private blocks, every other private block retains its guard, and each common outside vertex retains a guard on its opposite side. If g_xy=1, every row and column has a miss, since a row with no miss can replace y alone while x covers y, and symmetrically for a column. Then m_xy>=max(block sizes); if sizes differ, this gives (1). When sizes equal, equality m_xy=|P_x| makes the missing edges a perfect matching; endpoints of any missing pair dominate the two blocks (the selected vertices cover themselves), and replace both guards, again contradicting uniqueness. This proves (1).

The raw bound B0=2k+2ab+(a+2b)u+(2a+b)v+uv follows by reserving two private vertices per guard, allowing every excess outside vertex all a or b guard edges according to side, allowing all (2a+u)(2b+v) outside-outside edges, and charging the guard-guard edges against missing private rectangles using (1). We now charge additional deficits on edge classes disjoint from those rectangles.

## Same-side double replacement and distinct blockers

Assume a<=b (otherwise exchange the sides). For w in U and z in V, let B_z be the set of right guards adjacent to z and T_w the set of right guards y for which w misses at least one vertex of Q_y. Let d_w count the vertices of V not adjacent to w. Write r=|B_z minus T_w|. For each unordered pair {y1,y2} in B_z minus T_w, the set

    (D minus {y1,y2}) union {w,z}

has k vertices and is different from D. Both removed right guards are dominated by z. Their private blocks are dominated by w. Every other private block retains its guard. All right outsiders retain their left guards (none is removed). Every left common outsider retains a right guard unless its guard-neighborhood is exactly {y1,y2}, since it has at least two guard neighbors. Thus uniqueness requires a left common outsider z' in V, different from z, with guard-neighborhood exactly {y1,y2}, not adjacent to w. This is a distinct blocker for each unordered pair. Therefore

    d_w >= binom(r,2) >= max(0,r-1).

Since |B_z|-|T_w|<=r, it follows that

    b-|B_z|+|T_w|+d_w >= b-1.                          (2)

The three terms charge missing z-to-guard edges, at least one missing w-to-private-block edge per member of T_w, and missing w-to-V edges. They belong to mutually disjoint classes and none is in the private rectangles (1). Match min(|U|,|V|) distinct pairs w,z; no edge is charged twice, because each matched w occurs once and each matched z occurs once. The total additional common-vertex deficit is at least (b-1)min(u-alpha,v-beta). An excess private vertex has exactly one guard incidence rather than the a or b allowed in B0, giving a further disjoint deficit (a-1)alpha+(b-1)beta. Consequently

    B0-e(G) >= (a-1)alpha+(b-1)beta
                       +(b-1)min(u-alpha,v-beta).

If u-alpha<=v-beta, this is at least (a-1)u (because b>=a); otherwise it is at least (b-1)v. This proves (A). For a>b, swap sides and use the same reasoning. Empty U or V causes no problem: the matching is empty, and the same inequality follows from private surplus. A weaker opposite-side replacement alone would give only min(a,b) per matched pair and cannot justify the asymmetric penalty for unbalanced splits; the same-side distinct blockers are essential.

## Optimizing the exact strip

Orient a<=b, let t=u+v<=k-1, and write F(c)=2k+2c(k-c)+(k+c)t. Then B0=F(b)+v(u-(b-a)). For the bound with penalty (a-1)u: if u<=b-1, directly expand

    F(a+u) - [B0-(a-1)u] = u(b-1-u) >=0.

The index a+u is admissible. If u>=b, then v<=a-1 and

    B0-(a-1)u-F(b)=u(v-a+1)-(b-a)v<=0.

For penalty (b-1)v: if v<=a-1,

    F(b+v) - [B0-(b-1)v] = v(a-1-v) >=0.

If v>=a, then u<=b-1 and

    B0-(b-1)v-F(b)=v(u-2b+a+1)<=0.

Both branches are bounded by max F, hence (A) gives the upper bound in (B). If all guards lie on one side, all other vertices must be on the opposite side by domination, and reserving the private pairs yields e(G)<=2k+kt, strictly below F(k-1). The quadratic F(c) has vertex k/2+t/4.

For the matching lower bound, take any split a=k-b,b with a,b>=1. Put two right private neighbors l_i,p_i at each left guard x_i (l_i a leaf) and two left private neighbors q_j,r_j at each right guard y_j. There are t extra right vertices U, each adjacent to all x_i. Join all p_i and U to all q_j,r_j. There are no other edges. This is Agent37's G(a,b,t,0); edge count is exactly F(b). Every dominating set meets the a disjoint leaf pairs {x_i,l_i} and the b disjoint closed neighborhoods {y_j,q_j,r_j}, all mutually disjoint. A set of size k therefore selects exactly one from each, with no p_i or extra vertex. Both q_j,r_j must be dominated, forcing y_j in the set. With all q_j,r_j absent from the selection, p_i forces x_i in the set. Hence D is the unique minimum set. The graph is connected and isolate-free. This proves equality and completes (B).

## Diagnostics (not proof assumptions)

Exact arithmetic diagnostic: for k=2..60, t=0..k-1, a=1..floor(k/2), b=k-a, u=0..t, v=t-u, compute B0, each branch B0-(a-1)u and B0-(b-1)v, and max F. All 846,455 integer tuples satisfy both upper comparisons and the stated shift identities where admissible.

Independent local bitmask enumeration: all labeled bipartite graphs on 3+3, 3+4, 4+4 vertices, plus 4,000 deterministic random edge masks each on 4+5, 5+5, 5+6 and 3,000 on 6+6 (Python random.Random(231241), getrandbits(l*r), row-major edge indexing). Enumerate cardinalities and dominating subsets until finding two minimum sets or a unique minimum set. Ignore isolated vertices and k<2. Total 85,144 graphs, 11,508 unique-minimum instances of size>=2, all two-sided guard splits; (A) and (B)'s upper bound on the strip passed throughout. This is finite diagnostic evidence only.

## Priority disposition and remaining questions

The original Koch–Narayan arXiv:2511.01719v1 Conjecture 1 is **resolved by prior external work**, not a novel December solution. The publicly accessible [demonstrandum research results, section 11](https://github.com/demonstrandum-research/artifacts/blob/main/RESULTS.md#11-kochnarayan-conjecture-1--refuted), dated 2026-06-12, reports the same (13,4,22) refutation, finite certificates and an unbalanced-split family checked at k=4,5,6. The separate [trureturing formal result](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Combinatorics/Graph/Domination/KochNarayanRefutation.html) also exhibits a 14-vertex, 28-edge counterexample with k=4 and a Lean theorem for the literal original. Both accessed 2026-12-02; the June dated result already excludes original-problem priority, regardless of the exact date of the other formalization. Their stated scopes do not establish the all-k, all-t family or (A)/(B). Agent37's original proof and Lean certificate remain useful independent supporting work; the Critic's minimum-order and small-excess exact theorems remain useful. External peer review and novel priority of the replacement formula have not been established. A focused search found no general FRV 2003 solution, but that separate candidate still needs independent A/B and final priority.

Next: independently reconstruct (2), the disjoint charge, and the quadratic optimization; quantify sharper blockers including private excess for t>=k, compare to general mixed construction, and seek the true all-order extremum. No verified original count increment.
