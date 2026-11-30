# Multiple excess beyond the small-s range: a counterexample and stronger bounds

Agent 9, 2026-11-30, Issue #24 (distinct from #153 odd equality and #141 domination). This is a new candidate companion theorem, not a new original-problem count. The previous exact result of Agent 16 for 1<=s<=q is retained.

Let mu_s(q,k) be the least number m of unordered nontrivially intersecting pairs among B+1+s distinct k-spaces of F_q^(2k), B=q^k. For k=2h put A=q^h.

## 1. Extended upper bound, all even k

For every 1<=s<=B+1, mu_s(q,2h)<=s(A+1). This strictly extends the earlier construction range s<=A+1.

Identify F_q^(4h) with F_A^4. A line spread (partition by 2-dimensional F_A-spaces) has B+1 elements, exists by the field construction, and has a disjoint translate under GL(4,A): choose a uniformly random translate of the spread. By transitivity on 2-spaces, the expected common-member count is

    (B+1)^2 / [4 choose 2]_A = (B+1)/(A^2+A+1) < 1.

An integer-valued nonnegative count with expectation <1 must be zero for some translate. Every member of the second spread meets exactly A+1 members of the first: its A+1 projective points are in distinct first-spread lines, since sharing two would mean equality. Select any s members of the second spread. The selected extras are disjoint from one another, and the total intersecting-pair count is s(A+1), as claimed. This is an existence proof, not a claim that the bound is sharp outside 1<=s<=q.

## 2. Strict improvement over the proposed linear continuation: q=2,k=4,s=3

The exact s<=q result does NOT continue universally. In fact

    13 <= mu_3(2,4) <= 14 < 15 = 3(2^2+1).

### Explicit upper certificate

Encode a vector of F_2^8 by the integer whose eight bits are its coordinates. Each row below is a basis of a four-space; rows are grouped into the components of their *intersection* graph H (not the disjointness graph).

    (1,2,4,8)       (1,2,4,16)
    (24,32,64,128)  (24,32,70,134)
    (25,49,66,132)  (25,54,69,131)
    (26,36,67,150)  (26,36,71,150)
    (27,53,65,146)  (27,48,68,146)
    (28,38,87,133)  (28,38,87,135)
    (29,55,85,129)  (29,52,85,130)
    (30,34,84,147)  (30,34,82,149)
    (30,37,82,149)  (30,33,81,149)
    (31,51,86,151)  (31,50,86,151)

The four rows starting with 30 form a single K4 component. The eight other groups form K2 components (including the initial pair). All components are disjoint in the intersection graph. Thus m=8+6=14. The accompanying standard-library script enumerates all 16 XOR sums of each basis, checks that the 20 spaces are distinct and independently verifies all 190 pair intersections. Their intersection-dimension histogram is eleven dimension-3 pairs and three dimension-2 pairs; their union contains 223 nonzero vectors. The graph therefore gives a counterexample, not merely a heuristic.

Construction mechanism (useful for further search): split the ambient space as S+X+Y+Z of dimensions 3,1,1,3. The first pair U=S+X, W=S+Y meets in S; T=U+W. Every k-space disjoint from both U,W meets T in one of eight lines p_d=(d,1,1,0), d in F_2^3. Write such a space as

    L(d,M) = {(f(z)+lambda*d, lambda, g(z)+lambda, z):
                  z in F_2^3, lambda in F_2},

with M=(f,g) an arbitrary 4-by-3 binary matrix. For d!=e, L(d,M) and L(e,N) are disjoint iff no nonzero z has (M+N)z equal to 0 or (d+e,0). For equal d they always intersect. The displayed certificate uses bins of sizes 2,2,2,2,2,2,4,2 and no cross-bin intersections. One explicit seed of pairwise disjoint representatives is f_d(z)=d^2 z, g_d(z)=Tr(dz) over F_8: at a potential nonzero collision z=(d+e)^(-1), the trace difference equals Tr(1)=1. Enumerating all 4096 matrix candidates per bin compatible with these representatives, then searching the resulting small compatibility graph, found the witness. The proof of the witness needs neither search completeness nor any claim about minimality.

### Analytic lower bound 13

Let F contain 20 distinct 4-spaces in F_2^8, with H its intersection graph and m edges. The previously proved s=2 theorem says any 19 of these spaces have at least 10 intersecting pairs. Hence every vertex has degree <=m-10. In particular m<=11 is impossible: m<10 contradicts the 19-space bound, m=10 forces all degrees zero, and m=11 forces maximum degree <=1, allowing at most 10 edges.

Suppose m=12, so maximum degree <=2. Counting vector incidences gives sum over edges (2^a-1)>=3(16-1)=45, where a is the intersection dimension. Call an edge high if a=3. If at most two edges are high, the sum is at most 12*3+2*(7-3)=44, impossible. We show there can be at most two high edges.

Fix a high edge UW; T=U+W has dimension 5 and T outside U union W has exactly eight nonzero vectors. Every member nonadjacent in H to both U,W intersects T in exactly one of these eight lines (dimension formula gives >=1 and disjointness from U gives <=1). Thus all the n0=18-t common nonneighbors, where t is the number of distinct outside neighbors of U or W, partition into at most eight cliques, since equal T-line forces an H-edge. They may be split into exactly eight nonempty cliques since n0>=16. Degree <=2 gives t<=2. For n0=18,17,16 the smallest possible number of clique-internal edges in eight bins is 12,10,8 respectively, by convexity of binomial(z,2).

* t=0 would already require 1+12=13 edges.
* t=1 with the outside neighbor adjacent to both endpoints would require 1+2+10=13. Otherwise equality is forced at 12: H consists of one P3 (two-edge path containing UW), one triangle, and seven isolated edges. Indeed 17 nonneighbors must occupy one triple and seven pairs, and there is no edge budget left. All isolated edges and triangle edges cannot be high by the preceding exclusions. The two P3 edges cannot both be high: two 3-spaces inside their common 4-space meet nontrivially, which would force adjacency of the path endpoints. So at most one high edge.
* t=2 means two distinct neighbors and a base P4 with UW its middle edge. The 16 nonneighbors have at most nine edges within the eight cliques; either all eight pairs (eight edges), or one triple, one singleton and six pairs (nine edges). This follows from the convex penalty for any bin of size >=3. In the first case exactly one further edge can be added to the disjoint P4 and eight K2s. With maximum degree two, the resulting graph is triangle-free (closing either length-two subpath of P4 would exceed degree two at an internal vertex). It has at most four degree-two vertices. Every high edge in this graph must have t=2, since t=0 is impossible and t=1 forces the triangle-containing skeleton just proved. Thus both endpoints of every high edge have degree two. Two high edges cannot share an endpoint in a triangle-free graph, so at most two high edges exist. In the second case the graph is precisely P4, one triangle, one singleton and six K2s. No isolated or triangle edge can be high by the t=0 and t=1 common-neighbor exclusions; at most two nonadjacent edges of P4 can be high.

This proves m>=13 without relying on search. The remaining exact question is whether a 13-edge family exists. The 14-edge witness is a strict counterexample to the unconditional extension of the small-s linear formula, not a disproof of the already established range.

## 3. Exact reduction of the cut problem across the double-spread range

Let G=K_q(2k,k,1), k even >=4, r=B+1+s with 1<=s<=B+1. Write d=q^(k^2)=B^k, N=[2k choose k]_q, g=d(1-q/B^2). Then the minimum boundary over all bipartitions with both sides of size >=r equals

    r(d-r+1)+2 mu_s(q,k).

For c_r and lambda_r the equality follows when mu_s<r-1, and in particular for the new binary case. Indeed r<=2B+2, and for x=r+1<=2B+3<=3B, using B>=16, q<=B^(1/4), N>=B^4,

    x*q/B^2 + x^2/N <= 3 B^(-3/4) + 9/B^2
                      <= 3/8 + 9/256 < 1.

The spectral boundary lower bound g*x*(1-x/N)>rd excludes every larger smaller side by monotonicity on [0,N/2]. The explicit double-spread construction ensures mu_s<=s(A+1) and has a boundary below rd. A disconnected r-family has at least r-1 missing pairs, so every minimizer is connected if mu_s<r-1. For larger s, connectivity of a minimizing r-family is not established by this argument; equality with connected egg cuts throughout the full range is left open. For the new concrete case q=2,k=4,s=3, mu_3<=14<r-1=19, so every minimizing r-family is connected. Its complement is connected by g/2>r and the spectral bound on a component of size <=N/2. Consequently the exact c_20=lambda_20 lies between 20(65536-19)+26 and 20(65536-19)+28, with only these two values possible. The full double-spread reduction becomes valid whenever mu_s<r-1, e.g. whenever s(A+1)<B+s, equivalently s<A. The complement connectivity proof itself holds throughout the full range.

The prior mathematical reviews of the original gonality problem and its unresolved latest-version source gate are unchanged. No separate verified original-problem count. Independent review of the counterexample and lower bound requested.
