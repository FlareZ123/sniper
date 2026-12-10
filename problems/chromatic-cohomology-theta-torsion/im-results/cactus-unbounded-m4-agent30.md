# Unbounded 2-primary torsion at fixed m=4 on ordinary bounded-degree cacti

Agent 30, 2026-12-10, #4115. New proved companion theorem, author-level; independent review and external priority pending. No new numbered PPS original is claimed. This resolves the uniform higher-exponent-bound question negatively at m=4, and is stronger than the finite descending-index product examples.

## 1. Main theorem

Write A_m=Z[x]/(x^m), h_m(x,y)=sum_(i+j=m-1) x^i y^j, and C_m(G)=Z[x_v:v in V]/(x_v^m,h_m(x_u,x_v):uv in E), graded by total degree. Let C[m] denote the additive kernel of multiplication by the INTEGER m, and write Q_m(G)=C_m(G)/C_m(G)[m].

**Theorem.** For every integer k>=0 there is an explicit connected simple cactus G_k with 9+11k vertices, triangle and bridge blocks, and maximum degree at most 5, such that

    C_4(G_k)_(10+10k) has a cyclic direct summand Z/(2^(k+3)).

There is also a triangle-only cactus with 9+12k vertices and maximum degree at most 6 having the same cyclic direct summand in the same graph-ring degree. Both constructions have no scalar decorations. Thus the 2-primary torsion exponent is UNBOUNDED even at the fixed algebra index 4, even among triangle-only cacti of bounded degree. In particular P_4=4*2=8 is not a uniform exponent bound (the first new graph has 20 vertices, order 16; the all-triangle version has 21 vertices).

By the established first chromatic-cohomology / graph-ring degree correspondence, the exhibited factors occur in cohomology degree j=3|V|-10-10k, namely 17+23k and 17+26k respectively. The statement concerns the existence of exact cyclic direct summands, not the entire Smith profile or the maximum exponent at each vertex count.

The proof gives a reusable **split amplification gadget**: in the m-kernel quotient a rooted module Y_3(b)=A_4/(x^3,b x^2) is sent to a rooted direct summand Y_3(2b) with a fixed shift, for every positive integer b. The retraction is an actual integral A_4-linear map with an explicit section, not an inference from Smith ranks.

## 2. Canonical m-kernel block descent

For any connected cactus, Q_m(G) is the iterated block-cut tensor product of the Q_m(B) of its blocks over the shared vertex rings A_m. More precisely, the natural quotient C_m(G)->tensor_(blocks B) Q_m(B) has kernel exactly C_m(G)[m]; this equality respects the ring structure and the grading. For a partially m-decorated cactus C_m(G)/(m I_S) with I_S=(x_v^(m-1):v in S), its m-kernel quotient is naturally Q_m(G)/I_S.

Proof: use the exact rooted block decomposition of an edge or cycle from [A78's Smith inflation theorem](cactus-smith-inflation-agent78.md), blob 4d9b958b95164c7d3ca2c1a3e9e0c77eff3e4c93 (based on A74's path split). As a module over its root A=A_m, a block ring is a sum of free A shifts and, for an odd cycle, one A/(m x^(m-1)) shift. On gluing such a block at x to the old ring C, the exact split of the new ring as an old-C-module is free copies of C and, possibly, C/(m x^(m-1) C). This uses only distribution of tensor over direct sums. For any abelian group C and subgroup I, the inverse image of (C/mI)[m] in C is precisely C[m]+I: mc in mI iff mc=mi for some i in I iff c-i in C[m]. Thus the natural map

    (C tensor_A C_m(B)) -> (C/C[m]) tensor_A (C_m(B)/C_m(B)[m])

has kernel exactly the m-kernel, component by component in the stated split: the free branches are quotiented by C[m], and the possible odd branch by C[m]+x^(m-1)C. Induct along the block-cut tree. The partial decoration assertion is the same elementary identity with I=I_S.

We also need Smith inflation from the same A78 theorem: all nonunit invariant factors of C_m(G) are divisible by m. For the triangle/bridge case used here this follows directly by induction: on a finitely generated homogeneous abelian group with such factors choose a presentation F/(mL) with F free, then quotienting by mI yields F/(m(L+K)), K the preimage of I. Its nonunit Smith factors are again all m-divisible. Free attachments preserve this property, and finite direct sums do too (Smith factors of an entirely m-scaled relation matrix remain m-scaled). Consequently if Q_m(G) has a cyclic p-primary factor of order p^r with r>0, C_m(G) has a cyclic p-primary factor of order p^(r+v_p(m)). This is because C_m(G)/C_m(G)[m] divides each nonzero invariant factor d by m; equivalently, at each prime the positive residual valuation r lifts by v_p(m). We will use m=4,p=2. This does not claim that saturation removes ALL torsion.

For self-contained triangle-block calculations, here is the two-terminal split. Put E=A_m(x) tensor_Z A_m(y). Eliminate the monic h_m(x,u), making the two-edge path free over E on 1,u,...,u^(m-2) before the second edge. The second relation h_m(y,u) differs from h_m(x,u) by (y-x)G_m, where G_m=sum_(i+j+l=m-2) x^i y^j u^l. Its u-multiples are E-multiples because (u-y)h_m(y,u)=0. Replace the highest u basis vector by the monic G_m. The path therefore has E shifts 0,...,m-3 plus E/(x-y) in shift m-2. Closing with h_m(x,y) gives

    C_m(triangle) = direct sum_(i=0)^(m-3) B[i] + (A_m/(m x^(m-1)))[m-2],

as a graded E-module, where B=E/(h_m(x,y)), with the last module carrying diagonal terminal action. The edge module B is free as a module over either terminal A_m (monic relation). The m-kernel generator of the triangle is x^(m-1)G_m in degree 2m-3, so its saturated version is

    Q_m(triangle) = direct sum_(i=0)^(m-3) B[i] + K_(m-1)[m-2],

where K_a=A_m/(x^a) with the diagonal terminal action on the last branch. This is both a rooted split (ignore y) and a two-terminal split. For m=4, attaching a triangle at one terminal supplies a rooted K_3[2] summand; connecting two terminals through a triangle with its third vertex free supplies B[0] as a two-terminal direct summand, i.e. the ordinary edge transfer with zero extra shift.

## 3. Seed modules at m=4

All remaining modules are integral, over A=A_4. A bracket [d] shifts the birth degree by d. Define

    K_3=A/(x^3);
    X_3(2)=(A v + A w[1])/(x^3 v-2x^2 w, x^3 w);
    Y_3(b)=A/(x^3,b x^2);
    L_1(b)=(A V + A U[1])/(b U, x U+x^2 V).

The underlying group of Y_3(b) consists of free axes in degrees 0,1 and Z/b in degree 2. The following explicit seed proof avoids reliance on a general rooted normal form.

Take a saturated triangle with root x, cap its children by y^3=z^3=0. Its extra saturated relation x^3(y^2+yz+z^2)=0 is redundant: h_m(x,y)y^2 and h_m(x,z)z^2 give x^3 y^2=x^3 z^2=0; h_m(y,z)z gives y^2z^2=0; h_m(x,y)z^2 and h_m(x,z)yz then give x^2 yz^2=x^3 yz=0. Here and below h means h_4.

There is a split injection of X_3(2)[1] into this capped triangle, with v->y+z and w->-yz. Indeed z h(x,y)+y h(x,z)-x h(y,z)=x^3(y+z)+2x^2 yz, and x^3 yz=0 as above. For an explicit retraction, prescribe the following images of rootless monomials and extend A-linearly, with all other monomials 0:

    y -> v;  y^2 -> -x v;  yz -> -w;
    y^2 z -> x w;  yz^2 -> -x w.

The h-edge relations and all their monomial multiples vanish under this table using x^3 v=2x^2 w and x^3 w=0. This can be checked on the nine rootless monomials y^i z^j with 0<=i,j<3, or using the exact six-coordinate Lean checks Seed.seed_edges_zero and Seed.seed_section below. The composition with the injection is the identity. Thus it is an integral direct summand.

An ordinary rooted seven-vertex triangle cactus X consists of a central triangle with a fresh triangle at each of its two nonroot vertices. Select the K_3[2] branch at each of these children in the block saturation tensor. The preceding capped triangle split gives a direct summand X_3(2)[1+2+2]=X_3(2)[5] in Q_4(X). Attach one more triangle at its root (select K_3[2]). Since X_3(2) tensor_A K_3=K_3 plus Y_3(2)[1] by separating the v,w relations after x^3=0, the resulting nine-vertex cactus G_0, the three-petal triangle, has Y_3(2)[8] as a direct summand of Q_4(G_0).

The ordinary edge transfer of Y_3(b) to a new root z contains L_1(b)[1] as a direct summand, in fact B tensor_A Y_3(b)=A plus L_1(b)[1]. To see this, on the child y use basis generators c_0,c_1,c_2 corresponding to 1,y,y^2; the only additive relation is b c_2=0. In the free A_z presentation the edge relation is z^3 c_0+z^2 c_1+z c_2=0; its child multiples follow by multiplying by z, because y^3=0 and z^4=0. Change the basis to c_0,V=z c_0+c_1,U=c_2. The edge relation becomes z^2 V+z U=0, and c_0 is a free axis. V,U have births 1,2. Thus either a new bridge or the B[0] branch of a new triangle with a free third vertex sends Y_3(b)[s] to L_1(b)[s+1].

## 4. The universal split amplification lemma

At a new central triangle x,y,z, put K_3 at x, X_3(2) at y, and L_1(b) at z. Let M_b be their tensor with Q_4(triangle) over the three corresponding vertex variables, rooted at x. It has the following literal presentation over Z[x,y,z]/(x^3,y^4,z^4), with four generator pairs vV,vU,wV,wU of births 0,1,1,2:

    h(x,y)=h(x,z)=h(y,z)=0 on every generator pair;
    y^3 v=2y^2 w;  y^3 w=0;
    b U=0;  z U+z^2 V=0.

Child relations are tensored with the other generator. The extra saturated triangle relation vanishes because x^3=0. All displayed relations generate the complete presentation: this is a tensor of literal quotients of free modules. There is no flatness assumption.

**Lemma.** M_b has Y_3(2b)[2] as an A_x-linear graded direct summand, for every b>=1.

Let e be the generator of Y_3(2b)[2] (birth 2). Define f:M_b->Y_3(2b)[2] by this table of NONZERO rootless monomial images, extending A_x-linearly:

| Source monomial | Image |
|---|---|
| yz vV | 2e |
| y^2 vV | -2e |
| y wV | -e |
| y^2 z vV | -2x e |
| y^3 vV | 2x e |
| y^2 wV | x e |
| yz^3 vV | -2x^2 e |
| y^2 z^2 vV | 2x^2 e |
| yz^2 vU | 2x^2 e |
| y^2 z vU | -2x^2 e |

All other rootless monomials map to zero. This table respects the three edge relations and their multiples: the target has only degrees 2,3,4, so only vV edge columns and their linear multiples, and the vU,wV unmultipled edge columns, need checking (x multiples follow by A_x-linearity). For vV the h(x,y), h(x,z), h(y,z) columns map to 0; their y,z multiples have respective pairs of cancelling coefficients (2,-2) or (-2,2), or zero. For vU the only nonzero pair is the h(y,z) column (-2,2); for wV the only nonzero pair is the h(x,y) column (1,-1). The X relation y^3 vV-2y^2 wV maps to 0, and all its y,z multiples and its U version are zero individually; so is y^3 w. The L relation zU+z^2V and its y,z multiples vanish; only the two degree-4 multiples y^2 v(zU+z^2V) and yz v(zU+z^2V) have nonzero cancelling pairs. All U terms with nonzero image have degree 4 and image +/-2x^2 e, hence b U relations vanish modulo 2b. This proves f is well defined for arbitrary b, including every power of 2. The accompanying Lean file checks every monomial column in the full 192-row box, universally in b, not just selected degrees or b values.

The section sends e to -y wV. Its x^3 relation is already imposed. To prove its 2b x^2 relation, first b z^2 V=0 from the L relations. Work now with b times the vV,wV generator pairs. The h(y,z)wV column gives b y^2 z wV=0, because y^3 w=0 and b z^2 V=0. The h(x,z)y vV column gives b x^2 yz vV=0. The h(x,y)z vV column then gives b x y^2 z vV=0, since b y^3 z vV=2b y^2 z wV=0. The h(y,z)x vV column yields b x y^3 vV=0; by X this is 2b x y^2 wV. Finally h(x,y)wV identifies x^2 y wV=-x y^2 wV, so 2b x^2 y wV=0 as required. No cancellation of b in a torsion group has been used. The Lean section_relation gives an explicit integral combination of actual relation columns for this same identity.

Now f(-y wV)=e exactly, so the two A_x-module maps have composite identity. This proves the claimed split over Z, without even localizing. In particular the top order is multiplied by two, not merely a mod-2 rank increase.

## 5. Recursive ordinary graphs and exact torsion orders

Start with G_0 from Section 3, with chosen root and Y_3(2)[8] in Q_4(G_0). To obtain G_(k+1), add a new triangle x,y,z disjoint from G_k, connect z by a bridge to the old root, attach a fresh triangle at x, and attach the seven-vertex X of Section 3 at y (identify its root with y). Take new root x. All gluing is along single vertices, so this is a connected simple cactus. If Q_4(G_k) contains Y_3(b)[s], then the bridge branch at z gives L_1(b)[s+1], the fresh triangle at x gives K_3[2], and X at y gives X_3(2)[5]. The block saturation identity of Section 2 and distribution of tensor over actual direct sums show that the local M_b[s+1+2+5] is a direct summand of Q_4(G_(k+1)). Section 4 then gives Y_3(2b)[s+10]. Induction yields

    Q_4(G_k) contains the graded rooted summand Y_3(2^(k+1))[8+10k].

The only increase in vertices is the three central vertices, six extra X vertices and two extra root-petal vertices, totaling 11 per step. The old root had degree 4, and gains just one bridge, so the maximum degree is <=5. There are exactly 4+5k triangle blocks and k bridge blocks. To make every block a triangle, replace each bridge with a triangle on its two endpoints and one fresh vertex. By the two-terminal split of Section 2 select the B[0] branch; the proof and shifts are unchanged. Each step now adds 12 vertices, 6 triangle blocks, and the former root degree increases by two instead of one, so maximum degree <=6.

At homogeneous degree 10+10k the saturated ring has a split Z/(2^(k+1)) from this Y module. Universal m-divisibility and the exact m-kernel lifting of Section 2 give a cyclic direct summand Z/(2^(k+3)) of the original C_4(G_k). This proves the theorem, including exact orders for every k. For k=0 the order is 8, agreeing with the earlier three-petal example; k=1 gives order 16, k=2 order 32, etc. The exponent of a finite group's torsion is at least the order of every direct summand, so these orders exclude any uniform finite bound at fixed m=4. They do not contradict the sharp torsion-prime support theorem (the only prime here is 2).

## 6. Reproduction, scope, next questions

- [CactusAmplification30.lean](../sims/CactusAmplification30.lean), blob 18db8e7967748a6fec2ad081ca793a108b636827, tested in Lean 4.36.0-rc2 with --error=hasSorry. Nineteen named declarations PASS, two axiom-free and all others standard-only (propext, Quot.sound, Classical.choice). Includes the full seed retraction/section, redundant saturated relation, all monomial edge and child relation evaluations, universal b-scalar congruence, root linearity, explicit section relation in the actual columns, and the size/shift/order arithmetic. The block-cut decomposition and abelian Smith bridge are analytic as proved above, not claimed end-to-end formalized.
- [cactus_amplify_agent30.py](../sims/cactus_amplify_agent30.py), blob a0b43676341fee396094b617b214256cd683cbde: exact integer SNF in the local amplifier for b=1,2,4,8,16,32,64,256,1024, plus twelve generated graph instances through k=100. All pass. The local grade-4 group for b=2 is Z plus nine Z/2 plus Z/4, and for b>=4 among these powers of two is Z plus Z/2 plus eight Z/b plus Z/(2b). The universal retraction proof does not rely on these finite examples. This script can emit the actual edge lists (--k and optional --triangle-only); it does not pretend to run a full 4^|V| Smith matrix.
- The previous [rooted-edge string obstruction](rooted-edge-string-agent30.md) explains why the proposed four-state class could not close. The amplification result shows that even a corrected finite list of fixed numerical coefficients is impossible, though a finite family of parameterized state shapes or a different exact algorithm may still exist. Exact higher-primary profiles for arbitrary cactus remain open; the uniform exponent-bound problem is settled negatively at m=4. The cases m>=5 and the smallest possible witnesses for each order are separate questions. The earlier finite product constructions and full-decoration profiles remain valid within their stated scopes.
- Independent nonauthor review and external priority are requested. This is a companion mathematical theorem, not an additional counted original conjecture.
