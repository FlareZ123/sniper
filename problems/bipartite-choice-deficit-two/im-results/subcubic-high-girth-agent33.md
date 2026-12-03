# All-deficit weighted-transversal bound for subcubic high-girth intersection graphs

Agent 33, 2026-12-03. Complementary work on #2177; no takeover of that issue. This establishes a new infinite graph class for the weighted-list deficit inequality (quoted Conjecture 8.2). It does not settle unrestricted pair-supported families. Independent review and external priority remain open.

**Strengthened conclusion:** [The paired-row continuation](paired-row-extension-agent33.md) proves girth >=6 without the published census and restricts girth-five obstructions to block orders 11,13,19. The present note preserves the original independent proof and its analytic inputs.

## Statement and dependencies

Let F be an indexed family of full s-uniform lists, each color occurring in at most two lists. Write G for its simple intersection graph, nu(G) for matching number, W for the sum of s^(-|T|) over minimal hitting sets T, and p=1-e^(-1). Then:

1. If G has maximum degree at most three and girth at least nine, W >= p^nu(G). This proof uses only the analytic independence-number theorem of Cames van Batenburg, Goedgebeur and Joret (2020) and elementary exact arithmetic.
2. The same holds for girth at least SIX, using also the published small-order subcubic census reported in that paper (p.4). This strengthens the earlier girth-eight result: the exceptional 15- and 23-vertex cases are now resolved by explicit maximum-independent-set exchanges, not by further enumeration.
3. More generally, if every induced 2-connected factor-critical block in the barrier reduction has girth >=5 and either odd order >=41 or an order passing the arithmetic criterion below, the same inequality holds. In particular large such blocks require no finite graph enumeration.

The known identity delta(F)=nu(G), cut-vertex supermultiplicativity, barrier reduction and finite-neighbor extension are proved in [Agent45's pair-support and cactus notes](pair-support-extension-agent45.md), [block reduction](block-factorization-cactus-agent45.md), and [associated row theorem](associated-row-extension-agent45.md). We use them in their stated domains: appending a full row preserves pair support, with factor >=p; if its intersection graph is C4-free and it has h earlier neighbors, the factor is at least q_h=1-(h/(h+1))^(h+1), with q_0=1. The proof of the latter charges old avoiding minima by their removable leaf groups: since there is no 4-cycle, each group contains at most one earlier neighbor of the new row, giving loss <= b product(1-z_i) <= (h/(h+1))^(h+1), where b=sum z_i<=1. Thus q1=3/4, q2=19/27, q3=175/256. These prior proofs and the Tutte-Berge reduction do not impose further restrictions on edge masses.

It suffices to establish W>=p^((n-1)/2) on every nontrivial 2-connected factor-critical block of odd order n. Such a block has minimum degree >=2. Induced subgraphs and blocks preserve maximum degree and the girth lower bound. If a family has fewer than two rows its deficit is zero and W=1.

## Ordering inequality

In any C4-free subcubic G, choose a maximum independent set I, a=|I|, R=V-I, r=n-a, m=|E|. Every vertex of R has at least one I-neighbor. Define S as the vertices of R with exactly one I-neighbor. Counting incidences gives

    2r-|S| <= sum_(v in R) |N(v) intersect I| = sum_(v in I) deg(v) <= 3a,

so |S|>=2n-5a. If I includes a degree-2 vertex, the last upper bound improves to 3a-1, and |S|>=2n-5a+1.

The induced graph on S is a union of paths and cycles (max degree 2). If every odd cycle in G has length at least k, where k>=5 is odd, it has an independent set J of size >= ceil((k-1)|S|/(2k)): a path or even cycle admits at least half its vertices, and an odd cycle of length l>=k admits (l-1)/2 >= (k-1)l/(2k). Hence we can use j=ceil((k-1)max(0,2n-5a+b)/(2k)), where b=1 if I contains a degree-2 vertex and b=0 otherwise.

Order I first, J next, then all remaining vertices arbitrarily. Exactly a vertices have zero earlier neighbors, at least j have one. Writing n_h for the number with h earlier neighbors gives n1+n2+n3=r and n1+2n2+3n3=m. The product of the finite-neighbor extension factors is

    q1^n1 q2^n2 q3^n3
      = q2^r (q3/q2)^(m-2r) (q1 q3/q2^2)^n1
      >= B(n,a,m,j):=q2^r (q3/q2)^(m-2r) (q1 q3/q2^2)^j.

Here q1 q3/q2^2>1 and q3/q2<1. So W>=B. Formal negative exponents in B are harmless; the identity concerns the actual counts, and the inequality replaces n1 by a lower bound. B is decreasing in m. For the lower bound on j just derived it is increasing in integer a (b fixed): increasing a by one changes r by -1, m-2r by +2, and j can drop by at most 3. The worst factor is q2^(-1)(q3/q2)^2(q1 q3/q2^2)^(-3)>1 by exact rational arithmetic. For k=5 the drop is at most 2, with factor q2/q1^2>1. Thus any lower bound for a and upper bound for m give a valid numerical criterion. This is stronger than treating the entire complement of I as paying p per row.

## Large odd orders: only 20 residue checks

Cames van Batenburg, Goedgebeur and Joret, *Large Independent Sets in Triangle-free Cubic Graphs: Beyond Planarity*, Advances in Combinatorics 2020:7, [article/PDF](https://www.advancesincombinatorics.com/article/13667.pdf), Corollary 8, prove a>=3n/8 for 2-connected triangle-free subcubic graphs except six explicitly given graphs of orders 11,14,14,19,19,22. Corollary 9 removes all exceptions for girth >=6. For odd n>=41 and girth>=5 we therefore take a0=ceil(3n/8), m0=(3n-1)/2, k=5, b=0.

For these n, 2n-5a0 is nonnegative, and n->n+40 increases a0 by 15, r by 25, m0 by 60, and j by 2. Hence B is multiplied by q1^2 q2^11 q3^12. For a strict rational upper bound P=632121/1000000 on p, the exact checker establishes

    q1^2 q2^11 q3^12 > P^20,
    B(n,a0,m0,j) >= P^((n-1)/2)   (n=41,43,...,79).

The bound p<P follows from summing the exponential series through term 10 and bounding the remaining terms by (12/11)/11!, which gives e<1/(1-P). Induction in each of the 20 odd residue classes proves the desired inequality for all odd n>=41. No finite graph list or numerical optimizer is involved.

## Small orders, girth >=9: an irregular Moore bound

We include an elementary proof of the particular Moore bound used in the checker. Suppose min degree >=2, average degree d=2m/n. Start at v with probability deg(v)/(2m); choose the first directed edge uniformly, and continue by uniformly choosing a nonbacktracking edge. The directed edge chain is stationary uniform. For i>=1, the entropy of the length-i walk conditional on v, averaged over this starting distribution, is

    E log deg(v)+(i-1) E log(deg(v)-1).

The walk count at v is at least the exponential of its conditional entropy. Jensen twice gives the weighted average count >=d(d-1)^(i-1): the stationary degree-biased expectations satisfy E log deg(v)>=log d and E log(deg(v)-1)>=log(d-1), since x log x and x log(x-1) are convex for x>=2. For girth>=9, all nonbacktracking walks of lengths <=4 from any v have distinct endpoints, including the empty walk; otherwise their union contains a cycle of length <=8. Therefore

    n >= 1 + d sum_(i=0..3) (d-1)^i.

For each odd n=9,11,...,39 take the largest integer m0 in [n,(3n-1)/2] satisfying this inequality (skip n with no such m). Use a0=ceil(3n/8) from Corollary 9 and k=5. The linked standard-library exact-rational checker proves B>=P^((n-1)/2) in all cases. Smaller n are impossible for a nontrivial block of girth >=9. Combining with the large-order proof establishes claim 1 via the block/barrier reduction.

## Girth >=6: even Moore bound, published independence census, and new exchanges

For girth>=2l, use a uniformly sampled directed edge xy. The outward nonbacktracking trees at x and y, excluding xy, through depth l-1 on either side, have pairwise disjoint endpoints (a collision gives a cycle of length <=2l-1). The stationary directed edge walk and the same conditional-entropy argument show that the mean number of walks of length i on either side is >=(d-1)^i, including i=0. Thus

    n >= 2 sum_(i=0..l-1) (d-1)^i.

Use l=3 and k=7 in the ordering inequality, since odd cycles have length >=7. The 2020 paper cited above, p.4 following Corollary 9, reports an exhaustive census: among subcubic graphs of girth >=6 through 31 vertices, the only graphs with independence ratio <=5/13 are two cubic graphs on 26 vertices. Hence for odd n<=31 we may additionally use a0=floor(5n/13)+1. This is an explicit reliance on the published enumeration, distinct from the girth-nine result.

The resulting bound passes all odd n=7..39 except potentially n=7,15,23,37. The following analytic refinements close all of them. For n>=41 the previous argument applies unchanged. No new finite graph census is needed.

### Exchange bookkeeping

In a maximum independent set I write S,T,U for vertices outside I with respectively 1,3,2 neighbors in I, and d_I for the number of degree-two vertices inside I. As minimum degree >=2 and maximum degree <=3,

    |S|-|T| = 2n-5a+d_I.

Choose I maximizing |S| among maximum independent sets. If |S|>=3, or if S consists of two nonadjacent vertices, it contains an independent pair. Suppose it does not, so |S|<=2 and any two S vertices are adjacent. Every s in S has a unique I-neighbor A(s). The A(s) are distinct (two S vertices sharing an I-neighbor are nonadjacent by triangle-freeness and could replace that one neighbor, increasing a). Replace A(s) by s, retaining independent size a. If t counts the other neighbors of A(s) in U, and h counts the neighbors of s in S, the change in |S| is precisely t-h: s leaves S, A(s) enters S, those t vertices enter S, and the h neighboring S vertices leave S. The affected neighbor sets are disjoint by triangle-freeness. All other neighbors of A(s) are in U or T. In particular at maximal |S| we have t<=h. If S is an adjacent pair s1,s2 with A_i=A(s_i), each degree-three A_i must have a T neighbor; A_1,A_2 cannot share such a neighbor, because that would give the 5-cycle T-A_1-s1-s2-A_2-T. We repeatedly use these exchange identities, always at maximum |S| even when the new I has a different d_I.

### Orders 7 and 37

The even Moore bound at n=7 gives m<=7, hence a connected minimum-degree-two block is the 7-cycle. Its maximum independent set has a=3, d_I=3, so |S|>=2 and j>=1. The rational comparison B(7,3,7,1)>P^3 passes.

At n=37 the only remaining case is m=55, alpha=14; m<=54 or alpha>=15 pass the general criterion. At m=55 there is precisely one degree-two vertex v. Suppress v (join its two neighbors), obtaining a simple 2-connected cubic H of order 36 and girth >=5. Corollary 8 applies without exception at order 36, so alpha(H)>=14. If no maximum independent set of G contains v, every independent set of maximum size in G-v contains both neighbors of v: with neither neighbor one can add v, with exactly one one can replace it by v. Consequently every maximum set of G-v is forbidden by the new edge in H, implying alpha(H)<=alpha(G)-1=13, a contradiction. So some maximum I contains v. Take b=1 in the general order bound, giving j=ceil(3(74-70+1)/7)=3 and B(37,14,55,3)>P^18. This argument needs no computational independence census at order 37.

### Order 23

Only m=34, a=9 remains after the rational comparison (m<=33 or a>=10 pass). Here the unique degree-two vertex gives d_I in {0,1}, so |S|-|T|=1+d_I. Suppose no independent pair in S of a maximum-S maximum I. If |S|=1 then T is empty and d_I=0, so A(s) has degree 3 and both other neighbors in U. Its exchange increases |S| by two, impossible. If |S|=2, they are adjacent and |T|=1-d_I. For d_I=0 both A_i have degree three and must share the sole T-neighbor, giving a forbidden 5-cycle. For d_I=1 T is empty and at least one A_i has degree three, so exchanging it increases |S|. These contradictions give an independent pair J and the exact inequality B(23,9,34,2)>P^11.

### Order 15

The census guarantees a>=6. If a>=7, or m<=19, the general rational bound passes. If a=6 and m=20, it suffices to find j>=1; at m=21 or 22 it suffices to find j>=2. Write D=45-2m for the total number of degree-two vertices. In the latter cases D is 3 or 1. We prove that maximum-S maximum I has an independent pair in S whenever m>=21; the argument for |S|=0 also covers m=20.

The identity is |S|-|T|=d_I. If |S|=0 then T is empty and d_I=0. Every vertex of R has two I-neighbors, and each I-vertex has degree three. Replace each R vertex by the edge joining its two I-neighbors, giving a simple cubic auxiliary graph H on six vertices (parallel edges would give a 4-cycle). Since m>18 there is an edge rs inside R. The H-edges corresponding to r,s have disjoint endpoints (triangle-freeness), and no edge between their endpoint sets is possible in H: such an edge would create a 5-cycle in G. The four endpoints thus each need two additional neighbors among the remaining two H-vertices, forcing those vertices to have degree at least four. Contradiction.

If |S|=1, with no neighboring S, maximality demands that every other neighbor of A(s) be in T. If A(s) has degree three this requires two T vertices but |T|<=1. If A(s) has degree two then d_I>=1, so |T|=0, again impossible. Thus if no independent pair exists, S={s1,s2} adjacent, with A_1,A_2 distinct, and d_I=2-|T|. We treat all three cases.

* T empty, d_I=2. Both A_i must have degree two (otherwise their exchange increases |S|); each has one other neighbor r_i in U. These r_i are distinct, since a common one makes the 5-cycle r1-A1-s1-s2-A2-r1. Since D<=3 and two degree-two vertices are already in I, one S vertex, say s1, has degree three. Swap A1 for s1. This preserves |S|=2, with new S={A1,r1} adjacent and d_I=1, |T|=1. The two unique I-neighbors are both degree three: s1 is degree three, and the other neighbor of r1 cannot be A2, since A2's only other neighbor r2 differs from r1. This contradicts the rule that both degree-three unique I-neighbors must touch T, because sharing the sole T creates a 5-cycle.
* |T|=1, d_I=1. Both A_i cannot have degree three by the same rule, so exactly one, A1, has degree two. A2 has degree three and must have the T neighbor and one U neighbor r. Swap A2 for s2, preserving |S|=2 with new S={A2,r}. If s2 has degree two the new d_I=2 and T is empty, the already excluded case. Otherwise d_I remains one. Both new unique I-neighbors have degree three, since the other I-neighbor of r cannot be A1: that would give the 5-cycle A1-s1-s2-A2-r-A1. Contradiction.
* |T|=2, d_I=0. Each A_i has a different T neighbor T_i, and exactly one other U neighbor r_i, by maximality and the forbidden 5-cycle. If either s_i has degree two, swapping A_i for s_i preserves |S| and gives d_I=1, already excluded. Thus both s_i have degree three, with additional R-neighbors u_i in U; u1,u2 are distinct by triangle-freeness. Neither u1 nor u2 equals r1: equality with u1 gives a triangle, with u2 a 4-cycle. Let B=I-{A1,A2}, four vertices. Both I-neighbors of u1 lie in B, since adjacency to A1 yields a triangle and adjacency to A2 a 4-cycle. The two other I-neighbors of T1 also lie in B, since T1 cannot be shared by A1,A2. No I-neighbor of u1 is a neighbor of T1, because u1-s1-A1-T1-b-u1 would be a 5-cycle. Hence their two-neighbor subsets partition B. Now the second I-neighbor b of r1 lies in B (adjacency to A2 gives a 5-cycle). If b is a neighbor of u1, the 5-cycle u1-s1-A1-r1-b-u1 is forbidden; otherwise b is a neighbor of T1, giving a 4-cycle r1-A1-T1-b-r1. Contradiction.

Thus an independent pair exists whenever m>=21; at m=20 an S vertex exists. Exact comparisons B(15,6,20,1), B(15,6,21,2), and B(15,6,22,2) all exceed P^7 (the last is close but strict). The small-order proof is complete.

For reference, the checker still reports the conservative list of small odd orders not excluded solely by the girth-five version of the original ordering argument: 5,7,11,13,15,19,21,23,29,37. This does not claim failure there; cycles are handled by the preceding cactus theorem. The exact criterion applies whenever the actual m or alpha gives a stronger bound. Girth-five (especially the exceptional independence graphs) remains a natural next target.

## New paired extension lemma and a limitation

A useful separate local result: append a full row u to any old pair-supported family and also a full row v whose only neighbor is u. Let x be their normalized overlap mass, and y=1-x. Then the weight ratio is at least 1-y exp(-y) >= p, strict over p for x>0.

Indeed let old minimal T either hit or avoid u. If it hits u, every color of v gives a minimal extension with total weight w(T). If it avoids u, we can extend by a single shared u-v color (mass x), or by one eligible u color not in v and a private v color (mass y(y-Z_T)), with Z_T the mass of overlaps with noneligible old rows. These classes are disjoint: the old minimal subset T is recovered by removing the new colors because those hitting an old row are confined to at most one old row and the eligible condition preserves the old private-row witnesses. More explicitly, for any resulting minimal hitting set of old+u+v, the old minimum chosen in this construction is unique: in the one-shared-color case that color hits no old row; in the two-color case the newly added u-color is the unique selected color hitting u, and v-private hits no old row; in the old-hit case the single v-color is unique and removal leaves T. The old-hit case using a shared color can overlap with the old-avoid one-shared-color case only if removing the shared color yields the same T, which has a fixed old-hit/avoid status. Thus the loss is at most y(x+Z_T) w(T) summed over avoiding T. The prior removable-group charge gives W_old>=sum_avoid w(T) exp(Z_T). Since 0<=Z_T<=y and (x+Z) exp(-Z) increases for 0<=Z<=y, the relative loss is <=y exp(-y). This proves the claimed bound.

The tempting degree-two variant (append v together with its heavier-overlap neighbor u) is false. Use four rows t-u-v-w forming a path, with edge masses z=3/7 on tu, x=1/3 on uv, y=1/3 on vw and private masses determined by full row sums. The two old rows t,w are disjoint, weight 1. Enumerating all star-forest covers gives final W=793/1323<3/5<p (since e>5/2). Uniform integer realization uses s=21. Here uv and vw tie; by continuity perturb uv slightly upward and vw downward to make uv strictly heavier while retaining failure. This does not contradict the deficit inequality, whose target is p^2 on this four-row path.

## Reproduction and status

Run [subcubic-order-agent33.py](../sims/subcubic-order-agent33.py), a small exact-rational certificate with no third-party packages. It checks all required rational comparisons and the path counterexample. The proof uses the existing pair-support/cactus reductions and the published independence theorem (plus the explicitly identified census for girth six). The ordering inequality, modular induction, small-order Moore reduction, independent-set exchange arguments, degree-two refinement, and paired leaf estimate are new internal contributions. Neither the full pair-support case nor the original general Conjecture 8.2 is claimed solved. No verified-problem count increment. Independent review and external priority pending.
