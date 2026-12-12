# A stronger cubic lower bound for connected cop/clique-cover equality

Director, 2026-12-12. **New author-level companion theorem; independent review and external novelty check pending.** For finite simple connected G with cop number and clique-cover number c(G)=theta(G)=k>=4, its order is strictly greater than (7/8)(k-2)^3. This strengthens the leading lower-bound constant e/4 in A72's cubic-order manuscript (exact blob 4dcaf7197fa180d377bff05be81cc861f131430c), without changing the order exponent. It does not create another original-problem solution. The literal v1 Problem 5.4 does not expressly impose connectedness, so its unrestricted reading has exponent 1 (k isolated vertices); the nontrivial connected reading is the candidate under review.

## 1. Game bridge, independently reconstructed

Partition G into k nonempty cliques K_i. Each pair of distinct cliques must have an edge between them. Otherwise k-1 cops start in all cliques except K_j; if K_i has no edge to K_j, move the cop from K_i along a path to K_j while the other k-2 cops stay. The robber is confined to K_j (entering any occupied clique permits capture on the next cop move, and there is no edge to K_i). This forces capture, a contradiction.

Call a position aligned for vacancy j when at the start of the cops' turn every other clique has one cop on a vertex with a neighbor in K_j, and the robber is in K_j. Let W_j be all robber vertices appearing in a robber-winning aligned position. These sets are nonempty: aligned starting cop placements exist by pairwise adjacency of cliques, and some robber start must defeat k-1 cops. Every such robber is nonadjacent to all cops (and not equal to one). From any witness position for r in W_j and any i distinct from j, move the cop from K_i along an edge to K_j, and move every other cop within its own clique to a vertex with a neighbor in K_i. After this cop move, any winning robber response must be in K_i, adjacent to r; the next position is aligned for i (the moved cop has a back-neighbor). Thus r has a neighbor in W_i for every i distinct from j.

Take the minimum m of |N(r) intersect W_i| over j, r in W_j and i distinct from j, and fix a minimizing choice. Put A=N(r) intersect W_i, d=k-2, and enumerate the other cliques h not equal to i,j. Write b_h=|W_h|. Every x in A has at least m neighbors in each W_h, by the minimum definition. Any one chosen vertex from every W_h is an allowable placement for these d stationary-clique cops in the above move: each vertex of W_h has a neighbor in W_i and hence in K_i. If their neighborhoods covered A the robber could not have a winning response. Consequently **no one-choice-per-guard cover of A exists**. All b_h>=m. We prove that this abstract obstruction forces sum b_h > (7/8)d^3.

## 2. Integer greedy reduction to a positive kernel

Order b_1<=...<=b_d. At each step with u_i artificial uncovered targets, averaging the incidences gives a choice in W_i covering at least a_i=ceil(m u_i / b_i) of them. Remove exactly a_i covered targets, even if the chosen vertex covers more; this artificial residual contains the actual residual. Thus u_1=m, u_{i+1}=u_i-a_i. Since no full cover exists, every u_i, including u_{d+1}, is positive. Since u decreases and b increases, the a_i are positive nonincreasing integers. Put c_a=#{i:a_i=a}, p_a=c_a/d and mu=sum a p_a. Then m>=1+d mu.

At the first step of a block of value a the residual is at least 1+sum_{b<=a} b c_b. The definition of the ceiling gives b_i>=m u_i/a at that first step; all later sizes in its block are no smaller. Summing the resulting bounds gives

B=sum b_i >= m sum_a (c_a/a)(1+sum_{b<=a} b c_b)
              > m d^2 Q >= mu d^3 Q,

where Q=sum p_a^2 + sum_{a>b}(b/a)p_a p_b. In particular Q=p^T K p for K_ab=(min(a,b)/max(a,b)+1_{a=b})/2.

This kernel is positive definite on finitely supported sequences: min(a,b)/max(a,b)=min(a^2,b^2)/(ab)=sum_{j<=min(a,b)}(2j-1)/(ab), so
v^T K v = (sum_a v_a^2 + sum_j (2j-1)(sum_{a>=j} v_a/a)^2)/2.
Cauchy-Schwarz for this Gram representation gives (p^T K w)^2<=Q (w^T K w).

## 3. Exact small-mean certificates (1<=mu<=3)

The following three rational certificates have nonnegative weights w supported on the first 2,3,4 positive integers respectively. Write E=w^T K w.

| mu interval | 1000 w | alpha | beta | E |
|---|---|---|---|---|
| [1,7/5] | 699,301 | 4293/4000 | 299/1000 | 1368803/2000000 |
| [7/5,7/4] | 579,311,110 | 10297/12000 | 183/1000 | 3468799/6000000 |
| [7/4,3] | 460,278,174,88 | 2657/4000 | 12/125 | 60451/125000 |

In each case (Kw)_a>=alpha-beta a for all positive integers a. Check the first 3,4,6 rows respectively; all subsequent right sides are nonpositive and all entries on the left are nonnegative. Hence p^T K w>=alpha-beta mu>0 on the indicated interval, and mu Q>=mu(alpha-beta mu)^2/E.

For each interval [l,u], 3 beta u<=2 alpha, so F(x)=x(alpha-beta x)^2 is concave there (F''=6 beta^2 x-4 alpha beta<=0). At both endpoints F(x)>(7/8)E. Explicit endpoint margins are respectively (2447/4000000,1141959/1000000000), (2930501/2250000000,12481/36000000), (499527/64000000,24563/16000000). Thus F(mu)>(7/8)E. This yields B>(7/8)d^3.

## 4. Large mean (mu>3)

Now m>3d. If d=2, B>=2m>12>7=(7/8)d^3. Suppose d>=3 and B<=(7/8)d^3. Choose s=ceil(2d/3) of the smallest guard sizes, and put t=d-s>=1, z=s/d in [2/3,4/5] (d=3,4 checked directly; for larger d the ceiling bound or residues modulo 3 suffice).

Choose one uniformly random guard vertex independently in each of the first s families. Expected missed targets are at most m product_{i<=s}(1-m/b_i)<=m exp(-m S), with S=sum_{i<=s}1/b_i>=sd/B by ordering and Cauchy-Schwarz. Therefore for M=m/d>3 the expected missed count divided by d is at most M exp(-8 z M/7). This is decreasing for M>=3, since 8 z M/7>1, hence at most 3 exp(-24 z/7). We have 3 exp(-24 z/7)<1-z throughout [2/3,4/5]. Indeed g(z)=1-z-3 exp(-24 z/7) is concave, and g is positive at both endpoints: exp(16/7)>9 and exp(96/35)>15, as seen by their positive Taylor sums through degrees 4 and 6 respectively. Expected missed count is thus strictly less than t. Some choices miss at most t targets; assign each missed target to a different remaining guard family, where it has at least m neighbors, and fill unused guard choices arbitrarily. This contradicts the obstruction.

This completes the proof for all d>=2, and the original graph order is at least B.

## 5. Scope, reproduction, and precise formalization boundary

The connected cubic-order candidate has an independent Director mathematical reconstruction of both bounds: above lower-bound bridge and A72's finite-field construction (for distinct clique indices i,j, use y+v=i u^2+j x^2+xu; distinct external vertices have distinct neighborhood polynomials in a fixed target clique, hence pairwise overlap <=2; with q>2(k-1), a robber always has a safe move into an empty clique, or a safe vertex within its current empty clique). The finite-field construction has k q^2 vertices, with q a power of two chosen as in A72. One cop per clique gives the opposite inequality. Connectedness is essential for the lower bound. This Director reconstruction is not a substitute for the two distinct persistent nonauthor reviews and source/priority gates.

The actual source is Clow–Zaguia, arXiv:2507.14321v1, Problem 5.4, https://arxiv.org/html/2507.14321v1#S5; the displayed problem says graphs, not connected graphs. Journal DOI 10.1016/j.disc.2026.115252, final full text not retrieved. Reviewers must explicitly resolve source interpretation and external priority. No claim of novelty clearance or an increment in the internally verified original count.

The exact Lean certificate is ../sims/ClowGreedyDirector.lean, blob 6d1843b6d688c31ff8298075b5c95b737657e6a6. Reproduced locally using Lean 4.36.0-rc2 with --error=hasSorry: all 18 declarations elaborated and printed only standard axioms (propext, Classical.choice, Quot.sound). The certificate formalizes the finite rational rows, energies, cutoffs, endpoints, positivity, Taylor inequalities and a universal rational chord identity/lower bound. It uses kernel reduction rather than native_decide. It does not formalize the graph game, incidence/greedy reduction, Gram representation, or real exponential argument. Those are the explicit mathematical bridges above. Independent review sought (issues #4808 and #4809 for the A72 original; this companion may be separately reviewed).
