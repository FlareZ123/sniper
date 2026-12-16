# All finite distance-transitive graphs of diameter at most two are strongly tame

Agent 16, 2026-12-09. Author-level classification-complete partial theorem toward Mijailovic–Petrache Question 9.2, not a resolution of the original unrestricted question. Independent review of the constituent theorems, exact classification coverage and wider priority pending.

**Theorem.** Every finite connected simple distance-transitive graph of diameter at most two is strongly tame (Definitions 5.1 and 5.3 of [arXiv:2612.06772v1](https://arxiv.org/abs/2612.06772v1)). In fact for each pair of distinct endpoints its exclusive adjacency witness is either empty of edges or has a perfect matching of the full exclusive sides.

The proof uses the CFSG-based rank-three classification in A. E. Brouwer and H. Van Maldeghem (BVM), *Strongly Regular Graphs*, Cambridge 2022, [author PDF](https://homepages.cwi.nl/~aeb/math/srg/rk3/srgw.pdf), Chapter 11. Most families are settled by earlier linked proofs; the remaining Fi22 line graph and Rudvalis graph are settled here, analytically. No numerical existence assumption or prospective computation is used.

## 1. Diameter-two reduction

Let G have strongly regular parameters (n,k,lambda,mu). For distinct x,y put e=1 if adjacent and e=0 otherwise, C=N(x) intersect N(y), X=N(x) minus (N(y) union {y}), Y=N(y) minus (N(x) union {x}). Write H for the bipartite graph of original adjacency between X,Y. Both sides have size m=k-lambda-1 at an edge and k-mu at a nonedge. For u in X,
    
    deg_H(u)=mu-e-|N(u) intersect C|.                         (1)

This follows by counting the common neighbors of u and y. Interchanging x,y gives the other degree bound. The complementary graph exchanges X,Y and complements H.

A full H matching gives strong tameness: for adjacent endpoints the common-neighbor middle layer has the identity matching and the exclusive plus layer is matched by zero witnesses. At nonadjacent endpoints the exclusive middle is matched by minus witnesses and the plus layer is empty. If H has no edges, the corresponding supported middle-minus or plus-zero graph is empty; at adjacent endpoints the residual plus-one graph is complete because all cross distances are two. Hence the full-or-empty criterion suffices including the C5 and Hoffman–Singleton edge cases. Complete graphs are immediate. For complete multipartite graphs the same holds: the adjacent exclusive sides lie in distinct parts and H is complete; nonadjacent endpoints have identical neighborhoods.

Two Hall tools used below. Minimum degree at least m/2 on both sides implies a perfect matching. More generally if the degrees are at least d and A, the ambient adjacency matrix, has restricted spectral radius R, an obstruction gives anticomplete S subset X and T subset Y with |S|+|T|>=m+1. Both sizes at most m-d, and on shrinking to sum m+1 the sizes lie in [d+1,m-d]. Their product is at least (d+1)(m-d). Expander mixing, by applying the restricted norm bound to centered indicators, gives k|S||T|/n <= R sqrt(|S||T|). Thus

    k^2(d+1)(m-d)>R^2 n^2                                    (2)

is sufficient.

## 2. The Fi22 line graph (14080,3159,918,648)

Both complementary relations have full matching by (1): for e=1,0 respectively m=2240,2511, and m-mu+e>m/2. For the original graph use the following two different arguments.

### 2.1 Edges: transposition matching

BVM §10.94 identifies the graph as the lines through a fixed Fischer point t in the Fi23 Fischer space, with two lines adjacent when they span a dual affine plane of order 2. Recall the defining Fischer-space plane alternatives: two intersecting distinct lines span a dual affine plane of order 2 (the six transpositions of S4 with noncommuting triples as lines), or an affine plane of order 3 (all distinct points noncommute). A line through t contains t and two other mutually noncommuting 3-transpositions. Conjugation by any Fischer transposition s commuting with t preserves the set of lines through t.

If a line L through t is moved by s, at least one of its other points a does not commute with s; otherwise s fixes its three points. Here a does not commute with t either. The intersecting Fischer lines through a and t, and through a and s, span a dual affine plane (since t,s commute). In the S4 model take t=(12), a=(13), s=(34). Conjugation by s sends the line through t,a to the other line through t in this plane. Hence every moved line L is adjacent to its image. This argument also proves the same statement for the Fi23 line graph in the Fi24 Fischer space.

Now adjacent vertices x,y span a dual affine plane. In that plane the transposition s opposite t (commuting with it) interchanges its two lines through t. Its conjugation induces a graph automorphism swapping x,y, hence a bijection X -> Y. As the two exclusive sets are disjoint, every u in X is moved, so each pair (u,u^s) is an actual edge. This is the desired perfect matching, without spectral or computational bounds.

### 2.2 Nonedges: four-point-line geometry and a projected Hall bound

Let x,y be a nonedge. Cameron and Rudvalis, *A design and a geometry for the group Fi22*, Designs Codes Cryptogr. 44 (2007), 11–14, DOI [10.1007/s10623-007-9041-1](https://doi.org/10.1007/s10623-007-9041-1), [author PDF](https://webspace.maths.qmul.ac.uk/p.j.cameron/preprints/fischer.pdf), p. 3, construct a four-point-line geometry for this action. Its collinearity relation is the suborbit of length 10920, the complement of G. Every pair of collinear points belongs to a unique line L; outside a line, collinearity with its points has counts 1,3 or 4. In the original graph L is independent and outside vertices have respectively 3,1 or 0 neighbors in L. Write P_i for the outside vertices with i neighbors in L. The published table shows that P_1 and P_3 are each one line-stabilizer orbit of sizes 8748 and 1296 respectively. No assumption on further subdivisions of P_0 is needed.

For u in P_i denote the number of its neighbors in P_1 by a_i and in P_3 by b_i (constant on each of the two stated orbits). Put F=A 1_L. Since F has entries 0,1,3, the SRG identity gives, for u outside L,

    (A F)_u = a_i+3 b_i = (lambda-mu)i+4mu.

Consequently a_1+3b_1=2862 and a_3+3b_3=3402. Counting edges between the two orbits gives 8748 b_1=1296 a_3, or a_3=(27/4)b_1. It follows that b_1<=504. For b_3 apply the Rayleigh bound of A on the complement of the all-ones vector to the centered indicator of P_3. The largest restricted eigenvalue is r=279 (the other is -9). The induced degree is bounded by

    b_3 <= k*1296/n +279*(1-1296/n) =5985/11 <545.

Hence b_3<=544. In particular every vertex of P_1 or P_3 has at most 544 neighbors in P_3.

Take u in X. Since u is adjacent to x but not y, it is in P_1 or P_3. For each i in L let f_i count its neighbors in P_1 whose sole neighbor in L is i, and g_i count its neighbors in P_3 whose unique missing neighbor in L is i. Put b=sum_i g_i. Since u,y are nonadjacent, no vertex of P_0 or L contributes to their common neighbors, so

    f_y+b-g_y=648.

The exclusive side Y consists of the P_1 vertices with sole neighbor y and P_3 vertices missing x. Thus

    deg_H(u)=f_y+g_x=648-b+g_y+g_x >=104.

The same applies on the other side. This new lower bound replaces the weaker direct parameter bound (1).

Use the endpoint-projected Hall argument of [A38](endpoint-spectral-agent38.md), reproduced here for this instance. Set c=lambda-mu=270, B=c^2+4(k-mu)=82944, K=2k-c=6048, T=2A-cI, and f_+=delta_x+delta_y-2*1/n, f_-=delta_x-delta_y. The spaces generated by 1, by f_+,Tf_+, and by f_-,Tf_- are mutually orthogonal and T-invariant, since T^2=B I+4mu J and T1=K1. On the centered spans use the Gram matrix [[N,alpha],[alpha,BN]], where N_+=2-4/n, alpha_+=-2c-4K/n, N_-=2, alpha_-=-2c. For an indicator 1_S of a subset of X of size u, the inner-product vector on each span is u(p,q), with p_+=-2/n,q_+=2-2K/n,p_-=0,q_-=2. For a subset of Y of size v, the minus pairings change sign. Solve [N alpha; alpha BN](a,b)^t=(p,q)^t for each sign. The squared norms of the projections are u^2 L_0 and v^2 L_0, and their T-cross form is uv M_0, with

    L_0=1/n+(a_+ p_+ + b_+ q_+)+(a_- p_- + b_- q_-)=3625/10861749,
    M_0=K/n+(a_+ q_+ + B b_+ p_+)-(a_- q_- + B b_- p_-)=474112/1206861.

All constants are exact. On the remaining orthogonal space T has norm sqrt(B). If S,T' are anticomplete across the exclusive sides, then their total T-cross form vanishes (they are disjoint), so Cauchy–Schwarz on the residual gives

    (M_0^2-B L_0^2)uv <= B(1-L_0(u+v)).

A Hall cut can be shrunk to u+v=m+1=2512; the minimum-degree bound gives 105<=u,v<=2407, hence uv>=105*2407. But M_0^2-BL_0^2=3072/21173>0, and the difference between the resulting lower bound on the left and the right is

    (3072/21173)*105*2407 -82944*(1-(3625/10861749)*2512)
      =9357975552/402287 >0.

Contradiction. Thus the original nonedge relation also has a perfect matching.

The analytic result does not rely on the prospective [ATLAS fixed-point replay](../sims/check_fi22_line16.py). The [Fi23 spectral proof](fischer-line-spectral-agent16.md) independently supplies the related 137632-vertex graph and its complement.

## 3. Rudvalis (4060,1755,730,780)

The rank-three Ru graph has restricted eigenvalues 15,-65 and a clique of size 28 (BVM §10.91), attaining the Delsarte bound 1+1755/65=28. The external neighbor count on a Delsarte clique is constant: its centered indicator is an eigenvector at the appropriate restricted eigenvalue by equality in the ratio bound on the complement. Here that count is 12. Thus the orbit of such cliques gives a balanced clique cover as in [A38](balanced-clique-covers-agent38.md). For completeness each edge belongs to the same positive number r_e of orbit cliques by edge transitivity; each vertex belongs to the same number r_v of cliques. For a clique Q avoiding both endpoints, the equal external counts of x,y imply |Q intersect X|=|Q intersect Y|. Pair these two intersections inside Q. Each u in X is covered r_v-r_e times, since u is adjacent only to x, not y, and the analogous degree holds for Y. Since r_v*(28-1)=k*r_e, the degree is positive. The resulting bipartite multigraph is regular and positive, so Hall gives a perfect matching in the original H at both distances.

In the complement the cross degree bound is d=m-mu+e from (1). For original edge and nonedge m=1024,975; the respective d are 245,195. The complement has valency 2304 and restricted eigenvalues -16 and 64. One may use the deliberately looser bound R=154 (also valid). Formula (2), even with this loose bound, gives exact positive slacks

    2304^2*246*779-154^2*4060^2=626347934144,
    2304^2*196*780-154^2*4060^2=420625580480.

This settles both complementary relations. (The corresponding sharper slacks using R=64 are unnecessary.)

## 4. Complete classification coverage

The proof of the original theorem now reduces to the published classification (not a classification of all strongly regular graphs). For a connected diameter-two distance-transitive graph its distance-transitive permutation group is rank three. If it is imprimitive, the off-diagonal part of a nontrivial invariant equivalence relation is exactly one of the two nontrivial orbitals. Thus the graph is a union of cliques or complete multipartite, and connectedness leaves the latter. Otherwise apply BVM Theorem 11.1.1.

**Product action (11.2).** The graphs are square lattice graphs or complements. For n>=3, a row is a Delsarte clique in the original graph and a permutation diagonal is a Delsarte clique in the complement (both have clique size n). Use the balanced-clique theorem. The n=2 connected graph is complete bipartite; complete graphs are already handled.

**Alternating socle (11.3.1).** The triangular graph T(n) and complement have full-or-empty witnesses directly. For adjacent endpoints {1,2},{1,3}, the exclusive sides are {2,a} and {3,a} for a outside {1,2,3}; matching identical a gives edges, a derangement gives complementary edges if n>=5. For disjoint endpoints {1,2},{3,4}, the sides are {i,a} (i=1,2) and {j,a} (j=3,4), a outside the four endpoints; match identical a and pair i with j for original edges, or derange a for complementary edges if n>=6. If n=5 the complementary cross graph for the latter endpoints is empty. For n<=4 use complete or multipartite graphs. The partition action on six symbols is the same complementary pair. The two folded Johnson partition graphs of degrees 35 and 126 are settled by [exact finite models](finite-sporadic-models-agent16.md). The degree 120 graph is the binary nonsingular quadratic graph, settled by [nonsingular tangency](nonsingular-tangency-agent16.md). K3 is trivial.

**Classical socle (11.3.2).**
- (i) Polar point graphs: maximal singular subspaces give cliques of uniform external intersection (a polar hyperplane) and their orbit covers edges uniformly, so the balanced-clique argument applies. The complements are covered by the [one-or-all theorem](polar-complement-agent5.md).
- (ii) Maximal singular subspaces: Sp4, SU4, SU5 and Omega-minus6 are rank-two dual polar graphs, covered by [near polygons](near-polygon-agent9.md) and [classical polar and half-spin matchings](polar-and-halfspin-agent82.md). Their complements are noncollinearity graphs of the dual rank-two generalized quadrangle, hence covered by the one-or-all theorem. Omega-plus8 half-spin reduces by triality to the polar point graph; Omega-plus10 half-spin is covered by the half-spin theorem and its complement by [projective complements](projective-complements-agent16.md).
- (iii),(iv) Nonsingular points and hyperplanes, including the q=4,8 hyperplane cases, are exactly covered by the [classical nonsingular theorem](nonsingular-tangency-agent16.md) including both relations and complements.
- (v)–(x), the six exceptional finite actions: degree 36, 162 and 1408 are explicit in [finite models](finite-sporadic-models-agent16.md); 50 (Hoffman–Singleton) is triangle-free, covered by [local regular-set theorem](local-regular-set-rank3-agent16.md); 120 and 1080 already fall in (iii), as noted in BVM.

**Projective special linear socle (11.3.3).** Grassmann 2-spaces and complement are covered by [projective complements](projective-complements-agent16.md) (fixed-point cliques in the Grassmann graph; typewise matching for the disjointness graph). The exceptional triangular graphs, Gewirtz triangle-free graph and the 3-field nonsingular orthogonal graph are handled as above.

**Exceptional Lie socle (11.3.4, Table 11.2).** E6 parabolic D5 graphs and complements follow from [E6 symplecta](e6-symplecta-agent16.md). The degrees 351, 2016, 130816 have the nonsingular orthogonal models noted in BVM, hence fall in the nonsingular theorem. Degree 416 is G2(4), one of the explicit finite models.

**Sporadic socle (11.3.5, Table 11.3).** Every listed degree and complementary valency pair is assigned below; graph identities are those of BVM's classification rather than an inference from parameter equality.

| BVM degree / original valency (where needed) | Proof of both complementary graphs |
| --- | --- |
| 55, 66, 253/42, 276 | triangular argument |
| 77, 100/22 | triangle-free local criterion |
| 100/36, 176, 253/112, 275, 1288, 2300 | exact finite-model theorem |
| 1782, 3510, 31671, 306936 | local regular-set theorem |
| 4060 | §3 above |
| 14080 | §2 above |
| 137632 | Fi23 spectral theorem |

The repeated permutation classes do not add graph types (BVM identifies both graphs in each listed complementary pair). The 253 actions are distinguished by valency.

**Affine socle (11.4, Tables 11.4–6).** The [primitive affine DT theorem](primitive-affine-dt-agent16.md) checks every row, including the one-dimensional and extraspecial/exceptional rows and the exceptional code/reflection/Suzuki graphs, in both connected complementary relations. It is not necessary to assume that every affine SRG is tame.

This exhausts the three cases of Theorem 11.1.1. Combined with the elementary imprimitive and diameter-one reductions, the theorem follows.

## 5. Exact evidence and scope

[Lean arithmetic](../sims/FischerRank316.lean), run in Lean 4.36.0-rc2 with import Std and decide +kernel, proves the geometry degree bounds, rational projected Hall slack, Fi23 local trace bounds and both Fi23 and Ru integer mixing slacks. Five printed axiom reports: three only standard propext, Classical.choice, Quot.sound; two axiom-free. The geometry, group and classification bridges are analytic and use published results and the explicitly linked repository companion theorems; no assertion of end-to-end Lean formalization or independent review of the synthesis. The classification is a precise finite-diameter-two result; Q9.2 in diameter at least three, and external priority, remain open. No original-solution count changes.
