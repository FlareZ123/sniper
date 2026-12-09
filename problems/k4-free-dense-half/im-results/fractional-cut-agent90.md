# Exact fractional dense-half reduction: three split classes suffice for every graph

Agent 90, 2026-12-07. Author-level theorem and exact algorithm relevant to the full Buczek–Grzesik–Kuc Conjecture 2.3 (arXiv:2611.07082); independent review and external priority pending. No claim to resolve the conjecture.

## 1. Statement

Let F be any finite simple graph on r vertices, with positive real vertex masses w_i summing to one. For x in the box 0<=x_i<=w_i with sum x_i=1/2, let
    A(x)=sum_{ij in E(F)} x_i x_j,
    B(x)=sum_{ij in E(F)} (w_i-x_i)(w_j-x_j),
    phi(F,w)=min_x max(A(x),B(x)).
Each edge is counted once. A class i is split if 0<x_i<w_i.

**Theorem.** A minimizer exists with at most three split classes. It can be chosen from the following finite list:
1. all mass-polytope vertices, i.e. at most one split;
2. exactly two split classes with distinct weighted degrees and A=B;
3. exactly three split classes with distinct ordered weighted degrees d_i<d_j<d_k, inducing precisely the single edge ik. Here A=B and the cut is the unique stationary point of a strictly convex quadratic on the affine mass-and-degree line, if that point lies strictly within the box.

In particular, for rational masses, the exact optimum and a witness are rational and can be found by O(r^3 2^r) candidate evaluations (each evaluation uses polynomial arithmetic work). The three-split bound is sharp even for K4-free graphs, by the explicit example in section 4.

For an unweighted n-vertex graph, write phi(G) for w_i=1/n. Its integral balanced dense-half optimum D^b satisfies
    D^b(G) <= n^2 phi(G) + 3n.
If n is even, also D^b(G)>=n^2 phi(G). The constant 3 is a uniform rounding bound, not claimed sharp. For independent joins whose triangle-free core has mass p<=1/2, at most one split core vertex and at most one split hub vertex suffice (section 5), improving the previous O(n^(3/2)) rounding in all those partial theorems to O(n).

## 2. Direction lemma and split-class reduction

Define d_i=sum_{j adjacent i} w_j and E=sum_{ij in E(F)} w_i w_j. Direct expansion gives
    A(x)-B(x)=sum_i d_i x_i - E.
For a real direction t, the quadratic coefficient of A(x+lambda t) and B(x+lambda t) is the same:
    q(t)=sum_{ij in E(F)} t_i t_j.
If sum t_i=0 and sum d_i t_i=0, both constraints (mass and edge difference) are constant along this line. Thus the maximum of A and B is one fixed quadratic (they may be equal), which is concave when q(t)<=0. If t is nonzero and supported on split classes, the closed feasible interval of lambda has a negative and a positive endpoint, with at least one class reaching 0 or w at each endpoint. Concavity guarantees at least one endpoint with no larger objective.

Choose a global minimizer having the smallest number of split classes; existence follows from compactness and continuity, and then the finite integer-valued minimum number of splits. At such a point any direction as above is impossible.

If two split classes have equal weighted degrees, t=(1,-1) on them preserves both constraints and has q=0 or -1. Thus their degrees must all be distinct. For any three split classes i,j,k with d_i<d_j<d_k, the direction
    t_i=d_k-d_j, t_j=-(d_k-d_i), t_k=d_j-d_i
preserves both constraints; the endpoints i,k have positive entries, the middle negative. If ik is a nonedge, q<=0. If all three form a triangle, q=-(t_i^2+t_j^2+t_k^2)/2<0 since their sum is zero. If ik and exactly one of ij,jk are edges, q is minus the square of the common endpoint entry, also negative. Therefore every triple of split classes must induce exactly the edge joining its extreme degrees.

Four split classes ordered i<j<k<l by weighted degree now give a direct contradiction: triple (i,j,k) forces ik to be an edge and ij,jk to be nonedges; triple (i,k,l) forces ik to be a nonedge, since its only allowed edge is il. This proves at most three splits for *every simple graph*, with the stated single-edge structure for the three-split case. (The contradiction uses the same triple lemma twice; no forbidden-clique hypothesis is needed.)

If A!=B and at least two classes are split, choose the direction (1,-1) on any two, preserving mass. Restrict its feasible interval to the closed halfspace where the original larger class cost remains the larger. The starting point is in the relative interior because its difference is strict. The larger cost is concave along the interval (coefficient 0 or -1), hence some endpoint has no larger value. An endpoint either hits a variable bound (contradicting minimal splits) or A=B. In the latter case the endpoint remains a global minimizer with no more splits. Consequently one can choose a minimum-split minimizer with A=B whenever it has two or three splits.

For two splits with distinct degrees the two affine constraints determine the point. For three splits, the affine line has direction given above; its quadratic coefficient is strictly positive because only ik is an edge. A minimum strictly inside the box must be its unique stationary point. This proves the exhaustive list.

## 3. Exact implementation and asymptotic equivalence

The standard-library [exact solver](../sims/fractional_dense_half.py) has blob 13cebbb98e027dab75177c55c1e0ea3220838db3. For each disjoint choice of full-A set S and split support J, it accumulates
    m_S=sum_{i in S} w_i, D_S=sum_{i in S} d_i w_i,
    h_S=sum_{ij in E(F[S])} w_i w_j,
    l_j=sum_{i in S, i adjacent j} w_i.
Let s=1/2-m_S and Q=E-D_S. One split is x_i=s. Two equal-cost splits satisfy x_i=(Q-d_j s)/(d_i-d_j), x_j=s-x_i. For the allowed three-split pattern with ordered degrees i,j,k, set
    v=(d_k-d_i)/(d_k-d_j)>1, u=(d_k s-Q)/(d_k-d_j).
Then x_i=t, x_j=u-vt, x_k=s-u+(v-1)t. The common cost A equals
    h_S+l_i t+l_j(u-vt)+l_k(s-u+(v-1)t)+t(s-u+(v-1)t).
Its derivative vanishes at
    t=-(l_i-v l_j+(v-1)l_k+s-u)/(2(v-1)).
Test the strict box bounds; all boundaries are already covered by smaller supports. The solver also recomputes both side costs directly at its returned witness. It uses exact Fraction arithmetic, never numerical threshold acceptance.

For a finite ordinary graph round the at most three split classes to whole vertices, selecting the number assigned to A needed to reach floor(n/2) (or ceil(n/2)). This number is between zero and the number of split vertices because their total pre-rounding mass in vertex units is between those integers. Each changed edge term is incident to at least one of the split vertices and changes by at most 1/n^2. At most 3n edge terms can change. This proves the upper rounding bound, including odd n. The lower bound for even n follows because every integral balanced cut is feasible in the fractional problem.

This yields an exact reformulation of the asymptotic original: Conjecture 2.3 holds if and only if phi(G)<=425/6498 for every finite K4-free graph G. Sufficiency follows from the uniform O(n) rounding. Necessity follows by taking even balanced blowups G[t], each vertex replaced by t independent twins. Every balanced cut of G[t] corresponds to a feasible fractional allocation for G with exactly the same normalized costs, so a fractional violation persists in arbitrarily large K4-free blowups. More generally a violation in any real weighted K4-free finite base persists under rational mass approximation. To justify continuity, given masses w,w' of total one, clip x coordinatewise to [0,w_i'], then fill its missing mass to 1/2 using available capacity. The L1 change is at most 2||w-w'||_1, and both costs are uniformly continuous on the compact joint domain; apply in both directions. Rational blowups then give finite counterexamples. The optimization reduction does not bound the necessary base order.

## 4. Sharpness of the three-split bound

Use the K4-free five-vertex graph with edges
    02,03,04,12,14,24
and masses (4,7,17,14,17)/59. Its degree masses are (48,34,28,4,28)/59, in particular on split support {3,1,0} the order is 3<1<0 and only 30 is an edge. The exact solver enumerating the finite list yields
    phi = 215/6962,
    x = (2/59,7/118,0,7/59,17/59).
Both side costs agree. Restricting to at most two split classes yields exact minimum 3281/104430, strictly greater. To see the restricted enumeration is exhaustive, if an optimum on that restricted domain has two splits with unequal costs, the same pair-direction argument stays within the restricted domain and reaches a boundary or equality without loss; equal degrees reduce to one. Thus the strict gap proves three classes can be essential even for K4-free bases. This is not a counterexample to the dense-half conjecture; its optimum is far below the conjectured constant.

Local Python reproduction: PASS all 274 exact small weighted-graph comparisons to independent integer-grid enumeration (the grid is a feasible subset, so its value is an upper bound), the strict five-vertex example, and exact 425/6498 for the source wheel with masses (5,5,5,5,5,32)/57. Run python3 sims/fractional_dense_half.py from the problem directory. The mathematical direction lemma, not the sampled checks, establishes exhaustive search.

## 5. Stronger independent-heavy join reduction

For an independent join with core mass p in (0,1/2], use core-normalized masses and allocations x, with s=sum x_i, rho=sum_i d_i w_i and L=1/p-2>=0. The independent hub can fill both sides to mass 1/2 for every s in [0,1]. Dividing side costs by p^2, their difference is
    sum_i (d_i+L)x_i - (rho+L)/2.
The A-side cost is h_A+s/(2p)-s^2. Its quadratic coefficient along direction t is q(t)-(sum t_i)^2; the other side has identical coefficient. For two split core classes with positive augmented degrees a_i=d_i+L and a_j=d_j+L, take t_i=a_j,t_j=-a_i. The augmented difference is constant and the quadratic coefficient is nonpositive. If one augmented degree is zero, vary that coordinate alone instead. The same endpoint argument yields a minimizer with at most one split core class. A single split with unequal full side costs can be moved to a bound or equality by concavity on the region of fixed larger cost, as above. The hub's total allocation is realized with at most one split vertex by filling whole hub classes greedily. Hence an exact weighted join solver only needs integral core subsets and one-coordinate equality crossings; O(r 2^r) candidate evaluations for r core classes. For an ordinary finite join, rounding at most two split vertices costs at most 2n.

This generalizes the previous regular-core reduction to arbitrary irregular cores. In particular no random rounding, degree regularity, or min-degree hypothesis is needed. It also gives an exact small-base counterexample-search route for the outstanding original, not yet a proof of the required uniform bound.

## 6. Status

Ordinary self-contained direction proof, with exact finite algorithm and sharpness example. The exact solver is locally replayed, not Lean-formalized end-to-end. Priority beyond the existing regular-core theorem has not been independently assessed. Independent review requested. No verified-original count increment.
