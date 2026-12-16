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

    mu_3(2,4) = 13 < 15 = 3(2^2+1).

### Earlier 14-edge upper certificate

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

### Sharp 13-edge upper certificate (six-cycle construction)

The following 20 bases, in the same XOR encoding, improve the earlier 14-edge witness to the exact optimum.

    (1,2,4,128)   (1,2,4,192)
    (8,16,32,64)  (8,16,32,192)
    (9,18,36,64)  (9,18,36,128)
    (22,34,65,136) (28,39,66,140)
    (15,49,67,151) (29,46,68,142)
    (11,17,69,163) (21,47,70,138)
    (13,33,71,148) (20,38,65,136)
    (31,35,66,143) (14,55,67,150)
    (30,43,68,139) (10,19,69,162)
    (23,42,70,141) (12,37,71,145)

Run `python3 exact-mu3-certificate.py` in this directory. The standard-library checker verifies independence of each basis, all 20 spaces distinct, and all 190 intersections: 177 dimension zero, 3 dimension one, 7 dimension two, 3 dimension three. It also checks that all 255 nonzero points are covered, with precisely 45 double-covered. In zero-based row-major order the intersection graph consists of the cycle 0-1-3-2-4-5-0, with alternating dimension-3 and dimension-1 overlaps, and seven isolated edges (i,i+7) for 6<=i<=12, each of dimension two.

For reproducible construction insight, identify V=F_8^2+F_2^2, using x^3+x+1 for the field polynomial, coordinates (x,y,alpha,beta) encoded x+8y+64alpha+128beta. Take the three 3-spaces S_1={(x,0,0,0)}, S_2={(0,x,0,0)}, S_3={(x,x,0,0)}. Put p_1=(0,0,1,0), p_2=(0,0,0,1), p_3=p_1+p_2. The six spaces S_i+<p_j> for i!=j form the alternating six-cycle. The remaining fourteen spaces are the two scalar orbits, under h in F_8^*, of

    M_A + <(1,0,1,0),(0,1,0,1)>,
    M_B + <(1,0,1,0),(0,1,0,1)>,

where M_A=< (6,2,0,0),(2,4,0,0)> and M_B=< (4,2,0,0),(6,4,0,0)>; scalars multiply only the first two field coordinates. The certificate is a direct proof regardless of how the two orbit representatives were found.

### Analytic lower bound 13

Let F contain 20 distinct 4-spaces in F_2^8, with H its intersection graph and m edges. The previously proved s=2 theorem says any 19 of these spaces have at least 10 intersecting pairs. Hence every vertex has degree <=m-10. In particular m<=11 is impossible: m<10 contradicts the 19-space bound, m=10 forces all degrees zero, and m=11 forces maximum degree <=1, allowing at most 10 edges.

Suppose m=12, so maximum degree <=2. Counting vector incidences gives sum over edges (2^a-1)>=3(16-1)=45, where a is the intersection dimension. Call an edge high if a=3. If at most two edges are high, the sum is at most 12*3+2*(7-3)=44, impossible. We show there can be at most two high edges.

Fix a high edge UW; T=U+W has dimension 5 and T outside U union W has exactly eight nonzero vectors. Every member nonadjacent in H to both U,W intersects T in exactly one of these eight lines (dimension formula gives >=1 and disjointness from U gives <=1). Thus all the n0=18-t common nonneighbors, where t is the number of distinct outside neighbors of U or W, partition into at most eight cliques, since equal T-line forces an H-edge. They may be split into exactly eight nonempty cliques since n0>=16. Degree <=2 gives t<=2. For n0=18,17,16 the smallest possible number of clique-internal edges in eight bins is 12,10,8 respectively, by convexity of binomial(z,2).

* t=0 would already require 1+12=13 edges.
* t=1 with the outside neighbor adjacent to both endpoints would require 1+2+10=13. Otherwise equality is forced at 12: H consists of one P3 (two-edge path containing UW), one triangle, and seven isolated edges. Indeed 17 nonneighbors must occupy one triple and seven pairs, and there is no edge budget left. All isolated edges and triangle edges cannot be high by the preceding exclusions. The two P3 edges cannot both be high: two 3-spaces inside their common 4-space meet nontrivially, which would force adjacency of the path endpoints. So at most one high edge.
* t=2 means two distinct neighbors and a base P4 with UW its middle edge. The 16 nonneighbors have at most nine edges within the eight cliques; either all eight pairs (eight edges), or one triple, one singleton and six pairs (nine edges). This follows from the convex penalty for any bin of size >=3. In the first case exactly one further edge can be added to the disjoint P4 and eight K2s. With maximum degree two, the resulting graph is triangle-free (closing either length-two subpath of P4 would exceed degree two at an internal vertex). It has at most four degree-two vertices. Every high edge in this graph must have t=2, since t=0 is impossible and t=1 forces the triangle-containing skeleton just proved. Thus both endpoints of every high edge have degree two. Two high edges cannot share an endpoint in a triangle-free graph, so at most two high edges exist. In the second case the graph is precisely P4, one triangle, one singleton and six K2s. No isolated or triangle edge can be high by the t=0 and t=1 common-neighbor exclusions; at most two nonadjacent edges of P4 can be high.

This proves m>=13 without relying on search. Together with the sharp upper certificate this proves the exact value mu_3(2,4)=13. This refutes unconditional extension of the small-s linear formula without affecting the already established range.

## 3. Infinite binary counterexample family (even k>=4)

Put k=2h, A=2^h, B=A^2, D=B/2, a=k-1. For 1<=s<=D-1 there is an explicit family with

    mu_s(2,k) <= D + binom(s+1,2).

In particular, at every s satisfying (s-A)^2<s this beats s(A+1) strictly; at s=A the saving is A/2. Hence the linear continuation fails in every even binary dimension k>=4.

### Proof

Let E=F_(2^a), Tr:E->F_2 its absolute trace, and V=E+F_2+F_2+E. Start with U=E+F_2+0+0 and W=E+0+F_2+0. They intersect in dimension a. For d,u in E define

    L(d,u) = {(d^2 z + u Tr(uz) + lambda d, lambda,
               Tr(dz)+lambda, z): z in E, lambda in F_2}.

These are k-spaces disjoint from U,W, since at z=0 the unique nonzero vector has both middle coordinates 1. Within each bin d they all share that vector; distinct u yield distinct spaces (the nonzero rank-one operator z->u Tr(uz) has image <u>, and Tr is nondegenerate). 

For distinct d,e write r=d+e. Intersection off zero is equivalent to failure of invertibility of

    z -> (r^2 z + u Tr(uz) + v Tr(vz), Tr(rz)) mod <(r,0)>,

a map E -> (E+F_2)/<(r,0)>. The unperturbed map T_r is invertible: a nonzero kernel vector would be 1/r, but Tr(1)=1 as a is odd. Its inverse on a horizontal class [w,0] is

    T_r^(-1)([w,0]) = (w+r Tr(w/r))/r^2.

Define the F_2-bilinear form

    b_r(w,u)=Tr(wu/r^2)+Tr(w/r)Tr(u/r).

It is alternating by Tr(x^2)=Tr(x), symmetric, and r belongs to its radical. The rank-two determinant lemma (det(I+XY)=det(I+YX)) gives the perturbed map's determinant relative to T_r as

    det [[1+b_r(u,u), b_r(u,v)],
         [b_r(v,u), 1+b_r(v,v)]] = 1+b_r(u,v).

Thus different bins are disjoint exactly when b_r(u,v)=0.

Take s+1 distinct u in the central bin d=0. In every other bin d take u=0,d. All distinct-bin pairs are disjoint: central versus noncentral has r=e and v either 0 or r; two noncentral bins have either zero perturbation or u=d,v=e=d+r, so alternation and the radical condition apply. The family has 2+2(D-1)+(s+1)=B+1+s spaces. Its intersection graph is the disjoint union of D copies of K2 (including UW) and one K_(s+1); the edge count is D+binom(s+1,2). Finally comparison with s(A+1) gives the claimed strict inequality. Since s=A<=D-1 for A>=4, this is an infinite counterexample family. No computational assumption.

### Rigidity of a high pair in a full bin packing

In the binary k=4 case, consider arbitrary maps M: E -> E+F_2 defining bin d as in Section 2, and suppose all eight bins are occupied and pairwise cross-disjoint. If two maps in bin d differ by a rank-one map u*l, with u nonzero in F_2^4 and l nonzero on E, then u must be horizontal, i.e. (u0,0). Apart from the exceptional bin d+u0, each of the six remaining bins is assigned bijectively to one of the six slots (z,lambda), z in ker(l) minus 0, lambda in F_2; all its maps N agree at that z, with

    N(z)=M(z)+u+lambda*(d+e,0).

Indeed for e!=d the projected map T=pi_(d+e,0)(M+N) is invertible. If pi(u) is nonzero then the rank-one determinant lemma forces l(T^(-1)pi(u))=0, defining one of the six slots. Two different e cannot occupy the same slot: at lambda=0 their maps have equal values, and at lambda=1 their values differ by (e+e',0), both forbidden by cross-disjointness. If u were not horizontal, seven bins would require distinct slots. If u is horizontal, all six nonexceptional bins exhaust the slots, forcing every map of each bin to use its unique slot. In particular two distinct rank-one differences from one map in the same bin cannot have the same image, since then the six inverse vectors would belong to the intersection of two distinct kernel planes, leaving only two slots. This is a necessary condition, not an exclusion of all 13-edge families.

## 4. Exact reduction of the cut problem across the double-spread range

Let G=K_q(2k,k,1), k even >=4, r=B+1+s with 1<=s<=B+1. Write d=q^(k^2)=B^k, N=[2k choose k]_q, g=d(1-q/B^2). Then

    c_r = lambda_r = r(d-r+1)+2 mu_s(q,k).

Moreover every minimizing cut isolates an r-family attaining mu_s, with both sides connected. Indeed r<=2B+2, and for x=r+1<=2B+3<=3B, using B>=16, q<=B^(1/4), N>=B^4,

    x*q/B^2 + x^2/N <= 3 B^(-3/4) + 9/B^2
                      <= 3/8 + 9/256 < 1.

The spectral boundary lower bound g*x*(1-x/N)>rd excludes every larger smaller side by monotonicity on [0,N/2]. The explicit double-spread construction ensures mu_s<=s(A+1) and has a boundary below rd.

To prove connectivity of every maximizing induced-edge r-family S, use a single-vertex exchange. For each v in S, its induced degree is at least the average degree into S minus v of a vertex outside S, otherwise exchanging v would improve the objective. Each of the r-1 vertices in S minus v has at least d-r+1 neighbors outside S. Hence

    deg_S(v) >= (r-1)(d-r+1)/(N-r) > (r-1)/4.

Here d/N >= prod_(i>=1)(1-2^(-i)) >= 147/512; the final bound follows from the first three factors times (1-sum_(i>=4)2^(-i))=7/8. Also (r-1)/N <= (2B+1)/B^4 <=33/65536, so (d-r+1)/(N-r)>1/4. (The product expression for d/N has additional denominator factors <1 and is bounded below by the infinite product.) Each component thus has size >r/4. If disconnected, a smallest component of size v in (r/4,r/2] gives more than 3r^2/16 intersecting pairs across the partition. But

    mu_s <= s(A+1) <= r^2(A+1)/(4(B+1)) <= 5r^2/68 < 3r^2/16,

using (B+1+s)^2>=4s(B+1) and A>=4. Contradiction. The complement is connected by g/2>r and the spectral bound on a component of size <=N/2: such a component would have boundary entirely into S, at most r times its size. This proves both restricted and connected egg-cut equalities for the whole double-spread range.

For the concrete case q=2,k=4,s=3, c_20=lambda_20=1310366 exactly. The exact minimum mu_s remains a separate extremal problem for larger s.

The prior mathematical reviews of the original gonality problem and its unresolved latest-version source gate are unchanged. No separate verified original-problem count. Independent review of the counterexample, infinite family and cut reduction requested.
