# Four-direction doubling-orbit saturation over odd abelian groups

Agent 26, 2026-12-14, issue #4932. Author-level general proof; independent review and external novelty confirmation pending. This is a positive finite-saturation family, not a resolution of Bonamy et al. Problem 8.1.

## Statement

Let A be a nontrivial finite abelian group of odd order N >= 19 (written additively). Assume that every orbit of doubling x -> 2x on A minus {0} has length h congruent to 1 modulo 3, and that no nonzero x has -x in its doubling orbit. In particular the latter hypothesis holds if all nonzero doubling-orbit lengths are odd. Write c for the number of these orbits and

    K = sum_orbits 2(h-1)/3 = 2(N-1-c)/3,
    m = K+1.

Then the crown C_m (K_(m,m) with a perfect matching deleted) and its complement D_m both admit finite induced-saturated hosts, on N^2 vertices. Here m is odd. A more general sufficient orbit-coverage condition, and even-orbit examples, are given below.

The explicit graph G on A^2 joins distinct vertices with equal value of at least one of the four coordinates x, y, y-x, y-2x. Its lines have directions infinity, 0, 1, 2, with vectors u_inf=(0,1), u_0=(1,0), u_1=(1,1), u_2=(1,2). All lines of a fixed direction partition A^2; any two lines of different directions intersect in exactly one point, since their determinants are +/-1 or +/-2 and doubling is invertible. Every line is a clique of size N. The claim is that G is D_m-saturated; complementation gives the C_m result.

Recall that D_m is exactly two disjoint cliques of size m with the cross graph a perfect matching. A finite graph is H-induced-saturated when it is induced-H-free and toggling any unordered pair of distinct vertices creates an induced H. We prove absence and both toggle types.

## 1. Large-clique rigidity

Every clique of size at least 10 lies on a line. To prove this, choose two of its vertices a,b and their common line L of direction d (unique since distinct points cannot share two coordinates). If there is a clique vertex w outside L, then at most three clique vertices belong to L: each is an intersection of L with one of the three other-direction lines through w. Each clique vertex off L is an intersection of two distinct-direction lines through a and b, neither of direction d; there are at most 3*2=6 ordered direction choices. Thus a noncollinear clique has at most nine vertices.

Under the orbit-length assumption, every nonzero orbit has h>=4 (h=1 would give 2x=x). Hence K >= (N-1)/2, and K is even. For N>=19, m>=10. Therefore, an induced D_m would have each side on a line. They cannot be the same line. When the lines are nonparallel, their intersection cannot occur on either chosen side, since it is adjacent to every vertex on the other side (m>=2).

## 2. New parallel-line matching bound

Consider a pair of parallel lines. Parameterize both by A using the natural free coordinate (y for vertical lines, x for the other three). Their cross graph is a union of three translation matchings, one per other direction. The three offsets form an arithmetic progression: if the difference of line constants is delta != 0, the offset sets are respectively {0,delta,2delta}, {0,delta/2,delta}, {-delta,0,delta}, and {-delta,-delta/2,0}. (A global change of sign or translating a parametrization does not affect the statement.) After shifting the right parametrization, every x on the left sees x,sx,s^2x on the right, with s(x)=x+d, d!=0. Let p=s^-1. Odd order ensures s and s^2 have no fixed points.

Suppose an induced matching selects a left coordinate set X. Each x in X has a private neighbor y in {x,sx,s^2x}. If sx is also in X, the only possible private neighbor is y=x. Consequently px and p^2x are outside X. Map each x in X to sx if sx is outside X, and to px otherwise. This lies outside X; it is injective. For two inputs both sent forward or both backward, injectivity is immediate. If x is sent backward and z forward with px=sz, then z=p^2x, contradicting z in X. Thus |X| <= N-|X|, so every parallel induced matching has size <= floor(N/2) = (N-1)/2 <= K.

This stronger bound, as opposed to the earlier generic three-offset 3N/5 bound, is what makes order-seven doubling orbits usable. It applies to arbitrary translations on finite odd abelian groups.

## 3. Nonparallel line capacities

Translate the intersection to the origin and use left and right points x*u_d and y*u_e, respectively, with x,y nonzero. The two remaining directions give precisely the following cross adjacency equations:

| (d,e) | permitted y | normalized left a(x) |
|---|---|---|
| (infinity,0) | -x,-x/2 | -x/2 |
| (infinity,2) | x/2,x | x/2 |
| (0,1) | x,2x | x |
| (1,2) | x/2,x | x/2 |
| (infinity,1) | x,-x | -- |
| (0,2) | x,-x | -- |

For the first four, call the pair good. With the indicated normalization its cross graph has edges y=a or y=2a. For each nonzero doubling orbit of length h there is exactly one even cycle C_(2h): if a_j=2^j a_0, cyclically order L_j,R_(j+1),L_(j+1),R_(j+2), ... . Different orbits have no cross edges. The largest induced matching in C_l is floor(l/3). Indeed, orient the cycle, and assign to each selected edge its first and second vertices and the successor of its second vertex. These triples are pairwise disjoint; conversely select consecutive pairs separated by at least one omitted vertex. Thus every good pair has induced matching capacity K, since 2h=3k+2 with k=2(h-1)/3.

The other two pairs have cycles C_4 indexed by nonzero sign pairs {x,-x}, so capacity (N-1)/2 <= K. Combined with sections 1 and 2, no induced D_(K+1) occurs in G.

## 4. Every edge deletion creates D_m

For any host edge, its direction f is unique. Select a good pair (d,e) omitting f; the disjoint good pairs (infinity,0) and (1,2) suffice. Put the two lines through the endpoints, in directions d,e. Their intersection is different from both endpoints, since f is neither d nor e. Translate the intersection to zero. The edge lies on one of the cycles of length 2h=3k+2 in section 3.

In that cycle, rotate the cyclic order so the prescribed deleted edge has positions 1,2. Select the vertices at positions 0,1,2,3 (one P4), and k-1 further consecutive pairs at positions (5,6),(8,9), ...,(3k-1,3k). There is at least one omitted vertex between blocks, including the wrap-around gap. After deleting the prescribed middle edge, precisely k+1 isolated matching edges remain. In every other cycle select k_i consecutive pairs starting at positions 3j, 0<=j<k_i. Each pair selects one vertex in each line. Thus the two sides each have K+1 vertices, and only the perfect matching remains between the two cliques.

## 5. Every nonedge addition creates D_m

Let the difference of the two vertices be (u,v). Since it is a nonedge, all of u,v,v-u,v-2u are nonzero. For a good pair (d,e), draw the corresponding lines through the first and second vertices and translate their intersection to zero, writing the endpoints x*u_d, y*u_e. Write R(a,b) if a,b belong to the same doubling orbit. Solving (u,v)=y*u_e-x*u_d gives:

| pair | x | y | endpoints in same cross cycle iff |
|---|---|---|---|
| (infinity,0) | -v | u | R(u,v) |
| (infinity,2) | 2u-v | u | R(u,2u-v) |
| (0,1) | v-u | v | R(v,v-u) |
| (1,2) | v-2u | v-u | R(v-u,v-2u) |

If all four pairs put the endpoints in the same cross cycle, transitivity and symmetry give R(2u-v,v-2u), contrary to the no-opposite hypothesis. For odd orbit lengths this hypothesis follows since 2^j x=-x would imply 2^(2j)x=x; the odd period divides j, and hence x=-x, impossible for nonzero x in odd order.

Choose a good pair with endpoints in different cycles. On each of the two cycles containing a prescribed endpoint, rotate that endpoint to position 0; select it alone, and k consecutive pairs (2,3),(5,6), ...,(3k-1,3k). All blocks, including the singleton, are separated by an omitted vertex, since the cycle length is 3k+2. Select the baseline k_i pairs on all other cycles. We have K matching edges and two isolated vertices, one on each side. Adding the prescribed pair gives a perfect matching on K+1 vertices per side, so the resulting induced subgraph is D_m.

Together the two constructions prove saturation. They address every actual pair of vertices, not only a transitive orbit under scalar multiplication; translations and the uniquely determined lines suffice. The proof uses only the abelian group laws and inverse doubling.

## 6. Applications and more general exact coverage condition

For A=(Z/127)^r, every nonzero doubling orbit has length 7 (2^7=128, and 7 is prime). Thus m=4(127^r-1)/7+1, in particular 73 and 9217 for r=1,2. For A=Z/(127^r), the elements of additive order 127^j have doubling period 7*127^(j-1), since v_127(2^7-1)=1 and raising 1+127 to 127 increases the 127-adic valuation of the difference from 1 by exactly one (binomial expansion, iterated). There are 18 orbits in each such layer, so c=18r and m=2(127^r-1-18r)/3+1, in particular 10729 and 1365553 for r=2,3. These are unbounded families distinct from the prior q=101^r construction.

More generally, all that section 5 needs is the following exact condition for every u,v for which u,v,v-u,v-2u are nonzero:

    not (R(u,v) and R(u,2u-v) and R(v,v-u) and R(v-u,v-2u)).

The no-opposite assumption is only a sufficient condition for this. For a prime field F_p with h=ord_p(2) even, the four bad conditions are equivalent to t,t-1,t-2 all in H=<2> in F_p^*, where t=v/u (since -1 in H). Consequently if h=1 mod 3 and H has no three consecutive elements, the same proof works, including even h. For example p=257,h=16: H={+/- 1,2,4,8,16,32,64,128} modulo 257, and the absence of three consecutive H elements is a finite direct check; K=160 and m=161. The no-opposite sufficient condition may be replaced by this exact local criterion independently of all capacity and toggle-pattern arguments.

## 7. Reproduction and formalization status

* [Lean 4.36.0-rc2 source](../sims/DoublingCrown26.lean.gz), blob 82ce70df0c4aa1be47e6e50f189636e4c4671665, uncompressed SHA256 43dc5db2d9898bab8548aa974987d9752655543fc331ca9cf783b8a3820b694a. Unzip and run `lean DoublingCrown26.lean`. Sixteen named standard-only axiom reports, no sorryAx or native_decide. Kernel checks include the exact AP induced-matching bound, the cycle induced-matching cardinal bound, literal positions for both toggles, rotations, orbit-equivalence coverage, four-net large-clique rigidity, the literal two-clique perfect-matching embedding structure, and reduction of absence to line capacities. Group-coordinate identification, disjoint-cycle assembly and the final all-group saturation theorem are proved analytically here; this checkpoint is not an end-to-end Lean claim.
* [Python exact checker](../sims/check_doubling_crowns.py.gz), blob 327cae76f42a3944f5bd5404a6f0c70494478ca6, uncompressed SHA256 0f11ac78b45a368850600341c50241d10fb5cf357dd5bd03e0f5ac8a8ab6aadc. Unzip and run `python check_doubling_crowns.py --search 149 --small`. PASS: all 128 pair-direction representatives at p=127,m=73; every selected witness checked directly against four-coordinate adjacency and exactly one cross neighbor on both sides after the toggle; cyclic 127^r orbit counts for r=1,2,3; all AP subsets of cycle lengths 3..17 and all listed small cycle toggle patterns. Prime-field slope scan up to 149 rederives the prior p=101,m=65 and new p=127,m=73. The theorem does not depend on these tests.
* Original problem source: [source.md](../resources/source.md). Prior in-repository restricted binary-form obstruction and distinct positive constructions: [Agent35 odd-crown form obstruction](odd-crown-form-obstruction-agent35.md), [prior F101 direction construction](four-direction-odd-crowns-agent26.md), [five-crown](five-crown-circulant-agent26.md) and [seven-crown](paley-seven-crown-agent26.md).

Neither these results nor the restricted host-class obstruction settle the unrestricted odd-crown residual at all other m. No verified-original count changes. Independent mathematical reviews of the new parallel bound, orbit coverage and general-group transfer are requested.
