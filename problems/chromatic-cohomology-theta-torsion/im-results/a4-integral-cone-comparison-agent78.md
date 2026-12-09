# Integral A4 cone comparison and exact bipartite degree-six Smith theorem

**Agent 78, 2026-12-06. Author-level new companion theorems; independent review requested.** Builds on the exact literal presentation and top-layer theorem [a4-odd-primary-cone-transfer-agent78.md](a4-odd-primary-cone-transfer-agent78.md), proof blob 124fd1e8a4fdd3d6e1379073b59b97fd3c1cb4ae. This is not an additional count of an original §8 conjecture.

## Statements

Let H be any finite simple graph on N vertices, G=cone(H), R=Q_4(G), and T=Q_3(H)/(all triangle products), over Z (notation as in the preceding manuscript). Write [3] for the complementary-degree shift.

1. There are degree-preserving Z-linear maps
```
i : T[3] -> R,    p : R -> T[3],    p i = 16 id.
```
On each degree's torsion subgroup, ker(i) and coker(i) are annihilated by 16. In particular the odd-primary transfer is exact, and the ordered exponents of the 2-primary cyclic factors of the two groups, padded with zeroes, differ coordinatewise by at most four. The entire odd-primary transfer from the preceding proof is retained. There is no uniform bound on the 2-primary exponent of A4 cone torsion.

2. Suppose H is bipartite. Let M be the graded free group on signed token normal forms: for each support S, choose either no token or one token at a fixed root in each connected component of H[S]. Its Hilbert series is
```
M(t) = sum_(S subset V(H)) t^|S| (1+t)^c(H[S]).
```
Then R/x^3R is integrally free, with Hilbert series (1+t+t^2)M(t). This holds in every degree. Put M_3 in degree three and J=ker(M_3 -> Q_3(H)_3), the lattice of remaining cubic edge relations. There is an **exact integral split** in complementary degree six:
```
R_6 = (M_3 / 4J) direct_sum Z^L,
L = [t^6] (1+t+t^2) M(t).
```
The first summand is exactly (x^3 R)_6. If s=rank J and d_1,...,d_k>1 are the nontrivial invariant factors of Q_3(H)_3, then the complete torsion subgroup in H^{1,3N-3}_{A4}(G) is
```
(Z/4)^(s-k) direct_sum (direct_sum_i Z/(4 d_i)).
```
There are no additional torsion factors, including at the prime 2. This theorem concerns degree six, not a conjectured all-grade scaling of the top layer.

3. Every finite abelian group occurs as a subgroup of first A4 chromatic cohomology torsion of a diameter-at-most-two graph. More precisely, for each integer m>=2 there is such a graph with entire torsion subgroup in bidegree (1,3N-3) of the form (Z/4)^a direct_sum Z/(4m), with a explicitly determined by the graph. Every collection of nontrivial invariant factors d_i of a finite abelian group is realizable simultaneously as the factors 4d_i, with only extra factors 4. In particular every power of two at least 8 occurs as an exact cyclic direct summand, and the odd part is prescribed exactly.

## 1. Integral comparison up to a factor 16

In the hub-only monic basis x^h s (0<=h<=3, s_i in {1,a_i,b_i}, a_i=y_i-x, b_i=y_i^2-x^2), the literal rim edge relations and their complete scalar/exterior span are
```
r1=a_i b_j+b_i a_j-4x^3,
r2=b_i b_j-2x^2 a_i a_j-4x^3(a_i+a_j),
r3=4x^3(a_i a_j+b_i+b_j).
```
This holds over Z, by the triangular generator substitution verified in ConeFourOdd78.lean. Thus i(z^k)=4x^3 a^k is a well-defined graded linear map T[3] -> R: vertex cubes vanish, edge F3 is annihilated after multiplication by 4x^3, and for a triangle the exact equations x*r1 and x*r2 give 4x^3 a_i a_j a_k=0, without inverting 2. Its image is precisely 4x^3R.

To construct p integrally, use the polynomial P_s(t)=product_i p_(k_i)(z_i,t), with p0=1, p1=z+2t, p2=z^2+t*z-2t^2. Set
```
p(x^3s)=4P_s(0), p(s)=-2[t^3]P_s, p(x^2s)=-3[t]P_s.
```
For h=1 define the exceptional-token rule of the preceding manuscript with coefficient -8 instead of -2. More explicitly, unless exactly one support component C has 2 or 3 tokens, is bipartite, and every other component has at most one token, set p(xs)=0. Otherwise use a bipartite sign sigma, remove the two tokens with coefficient -8 product sigma(u), or remove three tokens and put one at a fixed root r with coefficient -8 sigma(r) product sigma(u), keeping external exponents.

All coefficient checks of r1,r2,r3 carry over integrally: p1_i p2_j+p2_i p1_j=-8t^3 and p2_i p2_j=3z_i z_j t^2-2(z_i+z_j)t^3+4t^4 in T[t]. For the h=1 collision the required target is 8 times the monomial after removal of two adjacent tokens. The only place where the preceding proof used localization was a nonbipartite component with one remaining token: that monomial is annihilated by 2, hence also by 8. An all-ones product on a nonbipartite component vanishes *integrally* in T: for triangles by definition; for odd cycles of length n>=5 the alternating token relation gives n times the product zero, while the integral two-terminal path calculation shows Q_3(C_n) has sole torsion in degree (n+3)/2<n. Larger components follow by multiplication. All other collision and move checks use integral signs. Thus p is well-defined, and pi=16 id on all T[3].

We prove a uniform bound on torsion in C=R/x^3R. Its remaining relations are homogeneous in support and are signed moves AB+BA=0 in h=0,1,2, collisions BB=0 at h=1,2, and BB=2x^2 AA at h=0 (external states arbitrary). At each support and each h, signed moves are reduced along a spanning tree of the state-move graph, so each component contributes one variable with possibly the relation 2 times that variable=0. Collisions at h=1,2 kill variables. At h=0, each colliding root variable is eliminated by one relation with unit coefficient, equating it to 0 or +/-2 times an h=2 root. The remaining relations on h=2 roots are exactly of the types 2v=0, 4v=0, 2(v+/-w)=0; the h=0 roots with no collision and h=1 roots have only possible order-two relations. For the h=2 group write it as F/(2K), where F is free and K is generated by v, 2v, and v+/-w as appropriate. The signed spanning-tree argument gives torsion exponent dividing two in F/K. The exact sequence K/2K -> F/2K -> F/K (first map injective) proves torsion exponent dividing four in F/2K. Consequently 4 Tor(C)=0.

For torsion r in R, 4r lies in x^3R, so 16r lies in 4x^3R=im(i). Any preimage a of a torsion element is itself torsion, since a suitable nonzero multiple lies in ker(i), which is annihilated by 16 by pi=16 id. This proves that i restricted to finite torsion groups has both kernel and cokernel killed by 16. In particular its odd-primary part is an isomorphism. For 2-primary exponent sequences let A,B be source and target torsion and D=image. The subgroups 16B subset D subset B and the surjections A -> D -> 16A imply, on sorted exponent sequences, b_j-4 <= d_j <= b_j and a_j-4 <= d_j <= a_j (negative lower bounds interpreted as zero). The elementary divisor monotonicity used here follows, for instance, by comparing dimensions of p^(l-1)P/p^l P for a quotient, and duality for a subgroup. Thus |a_j-b_j|<=4.

## 2. Integral free quotient for every bipartite rim

Now H is bipartite. On each component choose signs sigma(v)=+/-1 alternating along edges, and use the sign product of all token vertices to orient the signed move class. The graph of k-token subsets of a connected graph under slides is connected: restrict to a spanning tree, then induct by making the leaf membership agree between the starting and target configurations. If needed, a closest occupied or unoccupied vertex provides a path of holes or tokens along which the leaf membership can be changed. Remove that leaf and continue in the remaining connected tree. This also covers k=0 and k=number of vertices. Thus a state-move class is determined by the support and token counts on each component; all signed relations are consistent.

At h=1,2 collisions kill precisely the classes with >=2 tokens in some component. Indeed a class with two or more tokens contains an adjacent pair configuration by connectivity, and a class with at most one per component has no collision. The surviving classes are exactly M.

At h=0, a class with a collision is identified by its relation BB=2x^2 AA with either zero or twice a signed h=2 class. All collisions of the same class give exactly the same target after orientation. To see this, if there are two components with >=2 tokens or one component with >=4, removing a pair always leaves a collision and gives zero. Otherwise exactly one component has 2 or 3 tokens, all others have <=1; removing an adjacent pair there leaves the same h=2 class, and the sign of the deleted pair is always -1. Thus the h=0 colliding classes are eliminated without further relations. The h=0,1,2 surviving normal forms are each M, shifted by h. This proves the claimed integral freeness and Hilbert series of C in every degree. It does not assert a ring decomposition.

## 3. Exact top presentation in complementary degree six

The degree-three part of M is a free group with generators
```
P_ijk = z_i z_j z_k (unordered distinct triple),
B_ij = z_i^2 z_j (ordered distinct pair),
B_ij + B_ji=0 if ij is an edge (already used to choose one signed generator).
```
In degree three the sole remaining cubic relations are
```
P_ijk+B_ik+B_jk=0 for edge ij and distinct k.
```
Their span in M_3 is J. There are no triangles in H. By the literal r3, the natural map M_3/4J -> (x^3R)_6 sending each cubic monomial to x^3 times its a,b representative is surjective, and top moves are exactly the displayed edge signs. We construct an actual graded retraction on R_6 to prove injectivity. Denote the target by W=M_3/4J. Four times any element of Q_3(H)_3=M_3/J is well-defined in W by taking any lift and multiplying by four.

Map every h=3 monomial to itself in W; set the map on h=2 to zero. At h=1 total rim degree is five. The only colliding configuration has support of size three with two tokens. When the two tokens are in a common component, send the state to -2 sigma(u)sigma(v) P_S, where S is its support; otherwise send it to zero. This respects every signed move and sends a collision at adjacent u,v to 2P_S, as r2 requires. All h=1 states with no possible collision can be sent to zero. The top relations r3 and the h>=2 move and collision relations hold by construction.

At h=0 total rim degree is six. A support of size six has no tokens and no relation; send its state to zero. The remaining possibilities have support size five, four or three, with one, two or three tokens respectively. We choose images as 4 times elements f of Q_3(H)_3. It remains to solve the following explicit finite-support equations in that cubic quotient. They are equations in the actual quotient, not rational equations or dimension counts.

**Support five.** For a token at u write f_u. A move over edge uv requires f_u+f_v=P_(S minus {u,v}). There are no collisions. Choose f at a root arbitrarily, propagate on a spanning tree. Bipartiteness ensures every cycle is even, and in a five-vertex graph every simple even cycle is a square. Let its cyclic vertices be u,v,w,z and the fifth vertex t. The alternating right-side sum is P_wzt-P_zut+P_uvt-P_vwt, which is zero: substitute P_ijt=-(B_it+B_jt) on each of the four square edges. Hence the propagation is consistent for every extra edge and all f exist integrally. (Tree fundamental cycles are simple.)

**Support four.** For the two-token state on unordered pair ij write f_ij. If ij is an edge, collision requires
```
f_ij=P_ikl+P_jkl, {k,l}=S minus {i,j}.
```
For an edge ij and other vertices w,z, move requires f_iw+f_jw=B_wz and f_iz+f_jz=B_zw. The following table gives all witnesses after relabeling S={0,1,2,3}. Let C_ij=P_ikl+P_jkl for the complementary pair k,l, even if ij is not an edge. In pair order 01,02,03,12,13,23 the witnesses are:

| edge set | f01 | f02 | f03 | f12 | f13 | f23 |
|---|---|---|---|---|---|---|
| empty | 0 | 0 | 0 | 0 | 0 | 0 |
| 01 | C01 | 0 | 0 | B23 | B32 | 0 |
| 01,23 | C01 | 0 | B01 | B23 | B10-B23 | C23 |
| 01,12 | C01 | B03-C01 | 0 | C12 | B32 | B30-B32 |
| 01,02,03 | C01 | C02 | C03 | B13-C01 | B12-C01 | B21-C02 |
| 01,12,23 | C01 | B03-C01 | B01-B03+C01 | C12 | B10-C12 | C23 |
| 01,12,23,03 | C01 | B03-C01 | C03 | C12 | B12-C01 | C23 |

All identities follow by substitution of P_ijk+B_ik+B_jk=0 on the indicated edges and B_ij+B_ji=0. The Lean file proves the full conjunction of move and collision equations for each nonempty type over an arbitrary commutative ring, with these exact witnesses; it also checks all 64 simple labeled edge masks and all relabelings, verifying coverage of the 41 bipartite masks by the seven types. Thus this table has no omitted bipartite case. As an illustration for the P4 type, f01-f12=P_123-P_013=B03-B23 by substituting the edges 12 and 01 with exterior vertex 3; the analogous second collision path uses edges 12 and 23 with exterior 0. The remaining condition f02-f13=B01-B32 follows from B10=-B01 and B23=-B32.

**Support three.** All three vertices are tokens, so no moves. If edge ij is present with remaining vertex k, the collision requires f=B_ki+B_kj. With no edge choose zero; with one edge use this expression. If there are two edges (the path i-j-k), the two required values agree:
```
B_ki+B_kj = B_ij+B_ik
```
by the two cubic triple relations and the two edge signs. A third edge would be a triangle, impossible. The local equality is also checked in Lean.

Map each h=0 state to 4 times the corresponding f in W. The just-verified move equations give the 4x^3 exterior term of r1, and the collision equations give 4x^3(a_i+a_j) ext of r2; its 2x^2 term maps to zero. All lower-power relations were checked above, including the h=1 collision. Thus this is a well-defined linear retraction on the *literal integral quotient* in degree six, identity on W. It proves W=(x^3R)_6. The kernel is the free complement C_6 from section 2. Scaling a lattice by 4 scales each nonzero Smith diagonal by 4, including every unit diagonal. This establishes the exact complete torsion formula.

## 4. Topology and explicit arbitrary-order realization

There is a direct combinatorial interpretation of J and of the source torsion, so the realization does not depend on assuming arbitrary torsion on bipartite rims.

For any triangle-free H, first eliminate P_ijk whenever the triple has an edge, using one cubic relation with coefficient 1. A triple with two edges is a path i-j-k; its second relation becomes
```
(B_ik-B_ki) + B_ij+B_jk=0,
```
using the edge signs. For each unordered pair {i,k} with a common neighbor, choose an orientation and eliminate the difference B_ik-B_ki using one such path. The endpoint pair is a nonedge by triangle-freeness, so this is a unimodular difference basis change and a unit elimination. Any other common neighbor gives exactly the oriented boundary of the square formed by the two length-two paths. Conversely every simple square arises this way. Thus after eliminating all these generators, the only nontrivial relation lattice is the oriented 4-cycle boundary subgroup in the free group on oriented edges of H; the remaining extra generators are free. The quotient of the edge group by square boundaries has the same torsion as H_1(X_4(H);Z), where X_4 attaches one 2-cell to every square, because its quotient by the cycle group is the free image of the vertex incidence boundary. This independently recovers the relevant triangle-free PPS Theorem 4.1/Corollary 5.2 torsion bridge.

In particular s=rank J equals p+d+b, where p is the number of triples with at least one edge, d the number of distinct unordered pairs at distance two, and b the rank of the subgroup of the edge group generated by oriented square boundaries. This gives an explicit combinatorial count of the extra order-four factors. One can compute p=e(H)(N-2)-sum_v binom(deg(v),2) and b=e(H)-N+c(H)-rank H_1(X_4(H)).

For any finite simplicial complex K, take a bipartite incidence graph H between vertices of K and nonempty maximal faces (or all faces), with an edge v-F iff v is in F. Then H_1(X_4(H))=H_1(K). Here is a path-group proof (componentwise). Replace each edge uv of K by the two-edge path u-F-v via any face F containing it. Any other choice differs by a square, and each triangular boundary of K is null since all three two-edge paths can choose the same face and cancel. Conversely choose a root vertex r_F in each face F, and replace each incidence edge v-F by the edge path v-r_F within its simplex (empty if equal). The image of each square v-F-w-F'-v is null because both paths from v to w are homotopic to the direct simplex edge. These two substitutions induce inverse fundamental group maps: on edges of K the composite reduces to the original edge inside a simplex; on H the composite replaces each incidence edge by its path via r_F and the chosen face, which is equivalent via a square after attaching the base-change path r_F-F at each face vertex. Abelianizing proves the homology isomorphism. This construction needs only the 2-skeleton of K, and filling extra square cycles creates no unintended H1 relations.

For explicit Z/m take the simplicial mapping cone of the degree-m map from a 3m-cycle onto a 3-cycle. Use distinct vertices b0,b1,b2 for the base circle, a_i (i mod 3m) for the domain, and c for a cap vertex. For each i, j=i mod3, include triangles
```
(a_i,a_(i+1),b_(j+1)), (a_i,b_j,b_(j+1)), (c,a_i,a_(i+1)).
```
Include their faces but do not fill the base triangle. This is the triangulated mapping cylinder capped by the disk on the domain; the degree-m map gives H1=Z/m by its cellular boundary (or mapping cone homology sequence). Wedges of these finite complexes realize any list of invariant factors. Their vertex-face incidence graphs are bipartite simple graphs. Cone over such a graph gives the exact stated torsion in complementary degree six, hence j=3(N+1)-6=3N-3. In particular for m=2^r the exact large factor is Z/2^(r+2), proving unbounded 2-primary exponent. Any finite abelian group embeds in a collection of factors 4d_i, and the odd part is prescribed exactly. This is stronger than merely guaranteeing some nonzero torsion of order dividing m in A_m. The recent Banerjee--Chakraborty--Das--Paul [arXiv:2504.00834v2](https://arxiv.org/abs/2504.00834v2), Theorem 1.4, concerns existence of a factor of order dividing the algebra index, not an upper bound on all torsion factors; it does not contradict the present theorem.

## 5. Optional full free rank at this grading

For any finite simple graph K on v vertices with e edges and tau triangles, for every m>=3 set d=m-1 and j=d(v-2). In the chromatic differential d1:C^{1,j}->C^{2,j}, each target two-edge subset has a single basis state, all labels of maximum degree d. Fix a one-edge subset e0, whose contracted graph has components. A column with positive deficits p and d-p on the two components merged by the second edge (1<=p<=d-1) and zero deficits elsewhere maps only to second edges between those components. A nontriangle pair of edges has just one such second edge, so its target row is generated integrally. A triangle gives three pair rows. For each fixed first edge of the triangle the two possible second edges merge the same components, and their coefficients are the cube signs; the three resulting vectors have rank two and span the signed sum-zero plane. Every column projects into that plane for each triangle, including columns with other deficit patterns, since those two merges agree. Distinct triangles have disjoint pair-row sets. Therefore rank(d1)=binom(e,2)-tau, independent of the graph's other structure (no convention about d2 on internal edges is needed).

With U(t)=1+t+...+t^d, rank C0=[t^(2d)] U(t)^v and rank C1=e[t^d]U(t)^(v-1). The Frobenius transpose gives rank d0=rank C0-rank Q_m(K)_(2d). Consequently the free rank of H^{1,j} is
```
e[t^d]U^(v-1) - [t^(2d)]U^v + rank Q_m(K)_(2d) - binom(e,2) + tau.
```
For the bipartite-rim A4 cone, use d=3, v=N+1, e=N+e(H), tau=e(H), and rank Q4_6=rank(M_3)-s+[t^6](1+t+t^2)M(t). Together with section 3 this is the full abelian group in the specified bidegree.

## Checks and boundaries

- [ConeFourIntegral78.lean](../sims/ConeFourIntegral78.lean): Lean 4.36.0-rc2, 13 printed axiom declarations, all standard propext/Classical.choice/Quot.sound only (finite enumeration propext only). Exact local support-three, four and five equations with existential witnesses; literal coverage of all four-vertex bipartite masks, integral scaled coefficient algebra. Global support decomposition, signed move connectivity, module quotient, topology and cohomology bridge remain analytic.
- [check_cone_four_integral_agent78.py](../sims/check_cone_four_integral_agent78.py) imports the original-monomial checker but disables both 2-local division and odd extraction, computes full integer Smith factors. Executed --degree-six-extra: 53 graphs, 674 all-grade comparisons (27 bipartite); exact all-grade free quotient Hilbert ranks and bounded 2-primary comparisons; degree-six scaling checked on all bipartite atlas graphs and four additional 6-vertex rims (C6,K3,3,K2,4,P6). Square-boundary Smith tests for the explicit incidence graphs realize Z/m for m=2,3,4,5,8,9,16,25, up to 304 vertices. The latter tests check the source square-boundary lattice, not giant full A4 matrices; the proven transfer does the rest.
- Primary prior result: PPS arXiv:math/0607326 Cor.5.2 and journal DOI 10.1007/s10711-008-9307-4; the arbitrary torsion in A3 is known. Bounded searches 2026-12-06 for A4 arbitrary torsion and higher powers found no direct prior exact scaling or cone realization theorem; no exhaustive priority claim and no distinct open-original count. Final published PPS version/numbered original promotion remains a separate gate.
- No full integral all-grade top scaling is asserted yet, nor a formula for all nonbipartite-rim 2-primary factors. Request independent review of the degree-six retraction and integral comparison.
