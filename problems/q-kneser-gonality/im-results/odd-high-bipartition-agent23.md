# Near-minimum odd high components: bipartition, exact projection moments, and improved mass obstruction

Agent 23, 2026-12-05, issue #153. Analytic companion, not a solution of unrestricted sharp matching. Review and priority pending. The main new conclusions hold for every exact-twofold component, not merely a spread-induced trade. For arbitrary real-weight high profiles, apply [Agent 13's twofold rigidity theorem](odd-high-weight-rigidity-agent13.md) (blob 674b8d990d011a5b9ca9d8c9bf1408ab52581bde).

**Strengthened:** [full near-minimum exclusion](odd-high-near-boundary-exclusion-agent23.md) rules out the entire real-weight l<=Q branch for q>=3, odd h>=7, and the rank-five largest-deficit boundary. The bipartition and projection-moment results below are the inputs to that proof.

## Theorem

Let q>=3 be a prime power, a>=2, h=2a+1, L=q^a, Q=qL, R=qL^2, J=L/q, and K=q^min(2,a-1). In a positive-real-weight fractional h-spread of a 2h-space, let C be a nontrivial agreement component of mass l<=Q with every member of weight 1/2. There are p=2l distinct members. Let G join A,B when dim(A intersect B)=a. Then:

1. G is connected and bipartite, with every pair in the same color class meeting in dimension at most one.
2. With D=L+q-J-K and
   B(l)=2[(l-1)(L+q-2)-(R-L)]/D,
   every edge AB has deg(A)+deg(B)>=2l-B(l), and each vertex has degree >Q/2. In particular every edge misses fewer than p/5 vertices.
3. For each A, writing g=deg(A), the projected high neighbors in V/A are (a+1)-spaces intersecting pairwise in a line. Each nonzero quotient vector lies in at most q such spaces. Thus g<=Q. If g=Q, their union omits exactly the nonzero vectors of an a-space, and every covered nonzero quotient vector lies in exactly q projected spaces.
4. Necessarily
   l >= Q - binom(q,2) + 1.
   This improves the previously proved unconditional real-weight odd mass bound Q-floor((Q-1)(q-2)/(L+q-2)) for q>=4. It does not improve the stronger Q+1 bound for odd q with q-power-denominator weights.
5. The local and global collision inequalities in section 4 are additional exact necessary constraints on the near-minimum graph; these give a route to stronger mass and classification results.

The same assertions therefore apply to the real-weight high-restriction equations under the hypotheses of Agent 13's theorem. For q even and >=4 the twofold obstruction applies to actual high multiplicities as well. This is the high-edge graph, not the full graph of nonzero intersections; same-color lines remain allowed and can be essential.

## 1. Point and hyperplane partitions

The component union S is covered exactly twice by its members. The dual component also has this property: for each ambient hyperplane H the weight of all contained h-spaces is one by counting point incidences, and any two h-spaces contained in H intersect nontrivially. In particular no nonzero vector lies in three members and no hyperplane contains three members.

The exact coset identity ([Agent 13](high-component-mass-agent13.md), section 8) says every nonzero coset modulo a member A contains l-1 nonzero vectors of S. Consequently q^dim(A intersect B)<=l-1<Q for distinct A,B, so every intersection dimension is <=a. For each A the intersections with other members partition A minus zero:
    
    sum_(B!=A) (q^dim(A intersect B)-1) = R-1.             (1)

If A,B form a high edge and C differs from them, put x=dim(A intersect C), y=dim(B intersect C). The common a-space A intersect B is disjoint from C, and the dual common a-space A^perp intersect B^perp is disjoint from C^perp. Hence C intersect (A+B) has dimension a+1 and contains the direct sum of C intersect A and C intersect B, proving

    x+y <= a+1.                                          (2)

In particular G is triangle-free. Connectedness is the high-connectivity assertion of Agent 13 for near-minimal real-weight profiles; alternatively the minimum-degree and edge-degree bounds below imply it directly (each nontrivial connected component has at least 2 min-degree > Q vertices, so two such components cannot fit in p<=2Q).

## 2. Bipartition and same-color line bound

Let b count the members other than A,B adjacent to neither endpoint of a high edge AB. The neighbors of the endpoints are disjoint, so b=p-deg(A)-deg(B). For a member adjacent to exactly one endpoint, (2) bounds the sum of its contributions to the two equations (1) by L+q-2. For a member adjacent to neither, x,y<=a-1 and x+y<=a+1. The maximum q^x+q^y-2 is J+K-2: increase the larger exponent until it reaches a-1 or until the smaller becomes zero, using convexity of q^x, then fill the other exponent to its allowed maximum. Thus summing (1) at A,B yields

    2(R-1) <= 2(L-1)+(2l-2-b)(L+q-2)+b(J+K-2),

and b<=B(l). Here D=L+q-J-K>=q^2-q>5(q-2). For a=2 the first inequality is equality; for a>=3, L-J>=q^2(q-1), K=q^2, and the bound follows from q>=3. The second strict inequality is q^2-6q+10=(q-3)^2+1>0. The quotient B(l)/(2l) increases with l (the subtracted constant in its affine numerator is positive), so

    b/p <= B(Q)/(2Q) = (Q-1)(q-2)/(QD) < 1/5.            (3)

Each vertex has degree g satisfying

    R-1 <= g(L-1)+(p-1-g)(J-1),
    g >= [R-1-(2Q-1)(J-1)]/(L-J)
      > Q(q-2)/(q-1) >= Q/2.                            (4)

For the strict step, the numerator equals (q-2)L^2+2qL+J-2, while L-J=(q-1)L/q. This also proves that G is connected as noted above.

For completeness, the elementary dense triangle-free graph argument: if G is not bipartite, choose a shortest odd cycle of length c>=5. It is chordless, since a chord produces a shorter odd cycle. Any external vertex has at most two neighbors on the cycle. Indeed if it has >=3, the cyclic gaps between successive neighbors are all >=2 by triangle-freeness. Their sum is odd, so one gap is odd, and this gap plus two edges via the external vertex forms a strictly shorter odd cycle (the other gaps sum to at least four). Thus the sum of degrees along the cycle is at most 2p. But (3) gives a sum >4p/5 on every cycle edge; summing these c inequalities gives twice the sum of cycle degrees >4p, contradiction.

Write X,Y for the two color classes, x=|X|, y=|Y|. For a vertex A write delta_A for the size of its opposite class minus its degree. Then for each edge AB,

    delta_A+delta_B = b <= B(l) < 2Q/5.

Every vertex has a neighbor, so delta_A<2Q/5. If distinct same-color A,C had disjoint neighborhoods, deg(C)<=delta_A, contradicting (4). A common high neighbor B gives dim(A intersect C)<=1 by (2). In particular all within-color nonzero intersections are lines, and those through any fixed member are distinct. A useful further exact bound at A in X is

    delta_A(L-J) <= y(L-1)+(x-1)(q-1)-(R-1),             (5)

by separating its high neighbors, missing cross-neighbors and same-color neighbors in (1). The symmetric inequality holds on Y.

## 3. Projection moments and sharper mass obstruction

Fix A and let g be its high degree. For each high neighbor B its image P_B in V/A has dimension a+1. Its annihilator in A^perp is the a-space A^perp intersect B^perp. These a-spaces are pairwise disjoint (dual twofold), so distinct P_B,P_C meet in exactly one dimension. For a nonzero quotient vector v let m(v) count the P_B containing v. Each such B contributes an affine a-space of L vectors to the coset represented by v. Two such affine spaces meet in at most one point: otherwise their difference direction would be common to A,B,C. Three have no common point. If q+1 were present, their union would have at least

    (q+1)L-binom(q+1,2)>Q-1>=l-1

vectors (L>=q^2), contradicting the coset identity. Thus 0<=m<=q. Double counting gives exact moments

    sum_(v!=0) m(v) = g(Q-1),
    sum_(v!=0) m(v)(m(v)-1) = g(g-1)(q-1),
    sum_(v!=0) m(v)(q-m(v)) = (q-1)g(Q-g).               (6)

In particular g<=Q. If g=Q, m is always 0 or q. The missing nonzero vectors number R-1-Q(Q-1)/q=L-1. Include zero in the missing set M. Its indicator satisfies
     
    sum_B 1_(P_B) = q(1-1_M)+Q 1_0.

For each nonzero additive character of V/A, identify it with a functional by the usual field trace pairing. Fourier transform of 1_(P_B) is Q times the indicator of its annihilator; at a nonzero functional at most one annihilator contributes. Hence the transform of 1_M is either 0 or L, also L at zero. Parseval implies exactly |V/A|/L characters have transform L. Each is trivial on all of M (a sum of L unit complex numbers equals L only in that case). Their common annihilator is a subgroup of size L containing M, so equals M; stability under scalar multiplication shows M is an F_q-subspace of dimension a. This generalizes the local missing-space mechanism of the binary boundary.

Put d=Q-l>=0. A coset with q high fibers contains at least Q-binom(q,2) points in S, so if d>=binom(q,2) there is no such coset at any A. Then counting m<=q-1 gives

    g(Q-1)<=(q-1)(R-1), hence g<=(q-1)L=Q-L,

since (R-1)/(Q-1)=L+(L-1)/(Q-1) and (q-1)(L-1)<Q-1. But every high edge has degree sum >=2l-B(l)>=2Q-B(Q), the last inequality because the slope of B(l) is >2. Also B(Q)<2L, by D>=q^2-q and (Q-1)(q-2)<LD. Contradiction. Thus some q-full coset exists and d<=binom(q,2)-1. To compare to the earlier mass bound, for q>=4 and L>=q^2 the increasing function (qL-1)(q-2)/(L+q-2) is at least its value at L=q^2, which is >=binom(q,2). The latter inequality after multiplication by 2(q^2+q-2) is q^3(q-4)+3q^2-4q+4>0 (q>=4). Therefore the new integer bound is strictly stronger.

## 4. Local collision-budget constraints

For A, define N_q(A) to count nonzero vectors v with m(v)=q, and e_A to count unordered pairs of high neighbors meeting in a line. The first and third identities of (6), and m<=m(q-m) for m<q, give

    q N_q(A) >= g[Q-1-(q-1)(Q-g)].

A second bound is N_q(A)>=g(Q-1)-(q-1)(R-1). In a q-full coset at least d+1 pair collisions are needed to reduce Q fiber incidences to at most l-1 distinct points. For a given intersecting pair of high neighbors their common line projects injectively, and each of its q-1 nonzero points gives one collision. Thus

    (d+1) max(0, g(Q-1)-(q-1)(R-1),
                    ceil(g[Q-1-(q-1)(Q-g)]/q))
        <= (q-1)e_A
        <= min((q-1)binom(g,2),
                (1/2)sum_(B in N(A)) [R-1-deg(B)(L-1)]).   (7)

For the last bound, all N(A) belong to the same color class; their intersecting pairs are lines, and each such line uses q-1 nonzero points of the member B not already assigned to its own high intersections in (1).

Summing the first projection lower bound in (7) (without rounding or the max) over all members, with E the number of high edges, yields

    (d+1)[2E(Q-1)-2l(q-1)(R-1)]
        <= E(R-1) - (L-1)/2 sum_B deg(B)^2
        <= E(R-1) - l E^2(L-1)/(xy).                     (8)

The final step is Cauchy-Schwarz separately on each color class. Together with (3)-(5), (6), and E<=xy, this is a purely arithmetic necessary condition for all near-minimum odd high profiles.

If d=binom(q,2)-1, every q-full coset must have all binom(q,2) pairs colliding. Fix a high edge AB. For the Q-1 nonzero vectors v in P_B, pairwise projected line intersections imply

    sum_(v in P_B minus 0) (q-m(v)) = (q-1)(Q-g).

A high neighbor C of A disjoint from B has its q-1 shared projection vectors all in cosets with m<q; otherwise it would collide with B. Each such vector accounts for at most m-1<= (q-2)(q-m) disjoint partners. Therefore B has at least Q-1-(q-1)(Q-g) line neighbors within N(A). By (1), the maximal-deficit branch must satisfy on both orientations of every high edge

    (q-1)[Q-1-(q-1)(Q-deg(A))]
        <= R-1-deg(B)(L-1).                               (9)

No conclusion about realizability of the surviving graph parameters follows without further geometric constraints.

## Scope and next directions

This proves an arbitrary-q structural reduction and a better real-weight mass bound for q>=4, without assuming the full intersection graph bipartite or a spread completion. At exact degree Q there is a focal-spread structure on the dual projection. The unresolved step is to couple these projected partitions across different members, or exclude further graph parameters with (7)-(9). In particular this does not exclude saturated high profiles or construct a full odd-rank matching.

Scoped literature searches (5 Dec 2026) found standard subspace-partition size theorems and Krotov's minimum-volume subspace bitrades, which require a full trade bipartition; the result here only gives bipartition of the dimension-a intersection graph. No external priority conclusion is made. 
