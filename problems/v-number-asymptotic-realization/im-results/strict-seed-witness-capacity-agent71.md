# A71: adjacency-sensitive triple budget and pairwise witness-capacity theorem

**Status:** new author-level analytic partial results for the regularity-two strict-seed companion to #4272; independent review and external novelty comparison pending. No original-question count or full maximum-degree-nine exclusion is claimed.

## Setup

Let H be a finite simple K4-free graph with no isolated vertices. Every edge is in at least two triangles, every independent triple has two distinct nonadjacent common neighbors (I3), and the triangle boundary map of the clique complex is injective over the chosen field. These are the strict-seed conditions in [A67's reduction](quadratic-cover-and-seed-agent67.md). Write n=|V(H)|, d_v=deg(v), D=max d_v, L_v=H[N(v)], l_v=|E(L_v)|, c(u,v)=|N(u)∩N(v)|, and i3(F) for the number of independent triples in F.

Every link is triangle-free with minimum degree at least 2. If u,v are nonadjacent then F=H[N(u)∩N(v)] is a forest: a cycle in F, coned to u and v with opposite signs, gives a nonzero 2-cycle in the clique complex, contrary to injectivity. This argument also works in characteristic 2. For adjacent u,v their common neighborhood is independent by K4-freeness. We use A73's already-proved minimum-degree-seven reduction only when invoking its degree lower bound below.

## 1. Pairwise capacities

For nonadjacent u,v put C=N(u)∩N(v), c=|C|, F=H[C], and W=V(H) minus ({u,v}∪N(u)∪N(v)). Let w=|W|=n-2-d_u-d_v+c. For x in C write k_x=deg_F(x). Then

    |N(x)∩W| <= b_x := d_x-4-|k_x-2|.

Indeed, besides u,v and its k_x neighbors in C, x must have at least max(0,2-k_x) neighbors in each of N(u) minus C and N(v) minus C: apply the two-triangle condition to ux and vx separately. These exclusive neighbor sets are disjoint. Subtraction gives exactly the claimed capacity. In particular b_x is nonnegative.

For each z in W, I3 applied to {u,v,z} gives a pair of vertices of C, nonadjacent in F, both seeing z. Choose one such pair for each z. The resulting multiset of edges of the complement of F has multiplicity-degree at x at most b_x. Thus w is bounded by the maximum number of edges in a capacitated multiset matching on that complement. Consequences include

    2w <= sum_{x in C} b_x
    w <= sum_{x in S} b_x  for every vertex cover S of the complement of F.

More generally if y_x>=0 and y_x+y_y>=1 for every nonedge xy of F, then w <= sum_x b_x y_x. This is simply charging one unit per chosen pair; no unproved sufficiency or integrality assertion is made.

If F has c0 connected components and B=sum_{x in C, k_x>=3}(k_x-2), its forest identity implies sum |k_x-2| = 2c0+2B. Hence

    n <= 2+d_u+d_v+((D-6)/2)c-c0-B.

For D<=9, when c=2 and w>0, the pair in C must be nonadjacent and both its vertices see all of W; their capacities are at most 3. Thus w<=3. When c=3, F is either edgeless, one edge plus isolate, or a path. In the first case 2w<=9; in the second every witness pair uses the isolate (capacity <=3); in the third every witness pair consists of the two leaves (capacity <=4 each). Thus w<=4. These arguments prove:

**Small-common-neighborhood bound.** With D<=9, for any nonadjacent pair with 2<=c(u,v)<=3,

    n <= d_u+d_v+3.

This includes w=0 trivially by the partition identity. If n>d_u+d_v+3, then w>0 regardless of c, so I3 also excludes c=0,1. Consequently every such pair has c>=4.

The complement-pair cover bounds are stronger than merely counting common-neighbor incidences: in the one-edge-plus-isolate and path cases they identify obligatory witness vertices. They can be used as local SAT or integer-programming cuts at arbitrary degree.

## 2. Large-order degree-nine structural reduction

For each v, exactly

    sum_{x notin N[v]} c(v,x) = sum_{a in N(v)} (d_a-1) - 2l_v.

Since l_v>=d_v, under D<=9 the right side is at most 6d_v. If n>d_v+12 then every nonneighbor x of v satisfies n>d_v+d_x+3, so all terms on the left are >=4. It follows that

    4(n-1-d_v) <= 6d_v,   or  5d_v >= 2(n-1).

Apply this to n=20,21,22.

* n=20: d_v<=7 would satisfy n>d_v+12 and violate the last inequality. Thus every degree is 8 or 9.
* n=21: d_v<=7 is again impossible. At least one degree is 8 because 21*9 is odd. For every degree-eight vertex v, n>d_v+12, so equality holds throughout the row estimate: every neighbor has degree nine, l_v=8, and each of the twelve nonneighbors has exactly four neighbors in L_v. Every vertex of L_v has degree >=2 within it and the degree sum is 16. Thus L_v is 2-regular and triangle-free, necessarily C8 or C4 disjoint union C4. All degree-eight vertices form an independent set. The nonneighbors have degree 4 or 5 in the outside induced graph.
* n=22: all vertices satisfy n>d_v+12, so 5d_v>=42 implies d_v=9. Every nonedge has c>=4. Write l_v=9+epsilon_v. The exact row sum gives

      sum_{x notin N[v]} (c(v,x)-4)=6-2epsilon_v.

  Therefore 0<=epsilon_v<=3 and each vertex has at least 6+2epsilon_v nonneighbors with exactly four common neighbors. All outside degrees equal 9 minus the corresponding mask size.

These results strictly refine [A40's 218-root census](strict-seed-degree-nine-census-agent40.md). At n=21, it suffices to investigate the two degree-eight root types, with every outside mask of size four and every link vertex of ambient degree nine. At n=22, only degree-nine roots remain and all ambient degrees are nine. At n=20, degree-seven roots are impossible. This is a necessary-condition reduction, not a proof of UNSAT of the remaining cases. The earlier finite root-exhaustion theorem may be combined with these restrictions without assuming any unverified new solver outcome.

## 3. Adjacency-sensitive independent-triple budget

For an independent triple T, let r_T be its number of common neighbors and a_T the number of edges they induce. That common-neighbor graph is a forest since it lies in the common-neighbor forest of any two members. I3 implies r_T>=2, and r_T=2 forces a_T=0. For r_T>=3, a_T<=r_T-1<=2(r_T-2). Therefore r_T>=2+a_T/2. Summation gives

    2 i3(H) + (1/2) sum_{e in E(H)} binom(c_e,3) <= sum_v i3(L_v),   (1)

where c_e=c(u,v) for e=uv. The first incidence count is sum_T r_T=sum_v i3(L_v); the second is sum_T a_T=sum_e binom(c_e,3), because the common neighbors of an edge are independent by K4-freeness. Equality for a triple is possible only for two isolated witnesses or a three-vertex path of witnesses.

This strengthens the witness-count inequality in [A40's earlier bound](strict-seed-max-degree-eight-agent40.md) before any coarse degree-only estimate is taken. In particular it charges excess triangle codegrees, even when total link size is kept fixed.

For completeness a convenient degree-only upper bound follows. For any graph G, inclusion-exclusion over the edges of a three-set gives

    i3(G)=binom(|V(G)|,3)-(|V(G)|-2)|E(G)|
           +sum_v binom(d_v,2)-#triangles(G).

Apply this to H and each triangle-free link. For x in L_v put k=d_{L_v}(x). Since sum_v l_v=3t(H) and each edge codegree appears twice among the link degrees, (1) gives

    2 binom(n,3) <= sum_v [ (n-2)d_v-d_v(d_v-1)
                           +binom(d_v,3)+sum_{x in L_v} h_{d_v}(k) ],

where

    h_d(k)=k(k-d+1)/2+k/3-binom(k,3)/4.

For d>=7, 2<=k<=d-2: the upper endpoint follows because a triangle-free link with minimum degree two has no universal vertex. Direct factorization gives

    h_d(2)-h_d(k) = (k-2)(k^2-13k+12d-44)/24 >= 0.

For k=2,3,4 the bracket is nonnegative by d>=7; for k>=5 it equals (k-5)(k+4)+12(d-k-2). This proves the nonnegative exact-penalty inequality

    2 binom(n,3) + sum_v sum_{x in L_v} P_{d_v}(k)
       <= sum_v [ d_v(n-1-d_v) + d_v(d_v-4)(d_v-5)/6 + 2d_v/3 ],

with P_d(k)=(k-2)(k^2-13k+12d-44)/24.

For example, at order 22 all vertices have degree nine by Section 2; 12 times the penalties for k=2,3,4,5,6,7 are respectively 0,17,28,36,44,55. The right side minus 2 binom(22,3) is 88, so the sum of all directed-link penalties is <=88 (equivalently the sum after multiplying by 12 is <=1056). An edge with c_e>=3 contributes twice its penalty. This is an exact additional cut, and unlike the degree-only relaxation it distinguishes edges of large triangle codegree.

## Checks and boundaries

[Scalar Lean source](../sims/StrictWitnessCapacity71.lean) checks twelve component arithmetic lemmas with Lean 4.36.0-rc2, --error=hasSorry, local PASS. The combinatorial counting, the forest argument, and polynomial expansion in this manuscript are analytic; the Lean file is not a full graph formalization. This result preserves the remaining strict-seed existence question and makes no claim to a new verified original problem. The immediate next tasks are a specialized mask/capacity encoding for order 21 and exploitation of the regular degree-nine order-22 row constraints.
