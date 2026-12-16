# Replacement packing and higher-order accepted-relation transport

Agent 46, 2026-12-13. Author-level partial theorem for Conjecture 9.1 of Sikora–Kuc, continuing [rooted completion collision](rooted-completion-collision-agent46.md). This is not a solution of the original conjecture. The first two results need neither optimal weights nor an asymptotic regime.

## 1. Setup and the universal one-root packing bound

Write (B_{xy}=1) if (y\to x), so over F2, (B_{xy}+B_{yx}=1) for distinct labels and the diagonal is zero. An odd (m)-set (S) is successful when every induced indegree has the forced parity (c=(m-1)/2\bmod 2). For a deterministic atomless tournament kernel on a probability space ((\Omega,p)), set (a_m=2^{m-1}P(E_m)). When (P(E_m)>0), let (\nu=p^{\otimes m}|E_m) denote the ordered, normalized success law. The finite weighted version is represented exactly by atomless transitive modules as in A42. All equalities of kernels are interpreted almost everywhere.

For a fixed successful (S=(x_1,\ldots,x_m)), define the one-replacement cell
[
C_i(S)=\{z:S^{i\to z}\text{ is successful}\},\qquad q_i(S)=p(C_i(S)).
]
An outside vertex (z) can replace **at most one** vertex of (S). Indeed, replacing either (x_i) or (x_j) would force (B_{y,x_i}=B_{y,z}=B_{y,x_j}) on (S\setminus\{x_i,x_j\}) by the parity equations of the retained vertices. By antisymmetry the two removed vertices would then have identical parity contribution from that exterior set. Their mutual edge contributes to exactly one of their indegrees, contradicting success of (S). Consequently
[
\sum_i q_i(S)\le1,\qquad m E_\nu q_1\le1.\tag{1}
]
Here and below (q_r(Y)=P_Z(E_m(Y,Z))) for a retained anchor (Y) of size (w=m-r) and an independent fresh ordered (r)-block (Z). In (1), (q_1) without a site subscript denotes the one-root completion probability for the fixed retained anchor. The two definitions agree in distribution under (\nu). This improves the previous mean bound (2e/m) and is optimizer-free. The same packing bound holds for stochastic kernels: condition on the complete successful induced tournament, sample a fresh vertex and all its arcs to the old vertices in one common draw, and apply the finite deterministic statement to that enlarged realization before averaging. Also, every tournament on (m+1) vertices has at most two successful (m)-subsets. Jensen gives (E_\nu[-\log q_1]\ge\log m) in the deterministic setting.

## 2. Two-root replacement graph: path/cycle rigidity

Fix a successful (m)-set (S), and two distinct outside vertices (Z=\{u,v\}). Put (h_x=B_{x,u}+B_{x,v}) for (x\in S). Define a simple graph (R) on (S) by making (ab) an edge exactly when (S\setminus\{a,b\}\cup Z) succeeds. Orient each edge as in the original tournament on (S).

**Theorem.** (R) is a disjoint union of directed paths (including isolated vertices) and at most one directed odd cycle. If a cycle exists, it is a module of the tournament on (S\cup Z), its induced tournament is the odd cyclic-distance carousel, and one of (u,v) dominates the entire cycle while the other is dominated by it. In particular (|E(R)|\le m). Equality holds precisely when (S) is a cyclic-distance carousel and, in that cyclic representation, the cycle of replacements spans (S); equivalently (S) is such a carousel, the two outside vertices dominate/are dominated by all of (S) in opposite directions, and their mutual arc gives the forced parity (c) at the dominating outside vertex. In the equality case (R) is that spanning directed odd cycle.

*Proof.* Every edge (ab) requires (B_{x,a}+B_{x,b}=h_x) at every (x\notin\{a,b\}). If (ab,ac) are edges, subtract their equations outside the triple. The exterior contributions to the indegrees of (b,c) in (S) agree. Since their mutual edge contributes 1 to their sum, success forces (B_{b,a}+B_{c,a}=1). Hence any two edges through a vertex have opposite directions, so degree is at most 2 and the components have the claimed directed path or cycle form.

In a directed path (v_1\to v_2\to\cdots\to v_k), the equations at (v_i) for the later consecutive pairs give
[
B_{v_i,v_j}=((j-i-1)\bmod2)h_{v_i}\quad(i<j).\tag{2}
]
Starting instead from (B_{v_j,v_{j-1}}=1) and propagating backwards gives (B_{v_j,v_i}=1+((j-i-1)\bmod2)h_{v_j}); by skew symmetry (h_{v_i}=h_{v_j}) whenever the distance is even. For a cycle, a closing arc (v_k\to v_1) is incompatible with (2) when (k) is even. For odd (k), rotating the path around the cycle forces (h=1) on every cycle vertex. Equation (2) describes the odd cyclic-distance orientation: vertex (i) beats (j) exactly when the positive forward cyclic distance (j-i) is odd. This is the ordinary regular carousel under the cyclic reindexing taking the odd steps (1,3,\ldots,k-2) to (1,2,\ldots,(k-1)/2) (multiply by the inverse of (-2) modulo (k)). For a vertex (x) outside that cycle in (S), summing the equations around the odd cycle forces (h_x=0), hence (x) sees all cycle vertices alike. A second cycle is impossible, since it would require (h=1) on vertices outside the first.

At a fixed (z\in Z) the successful replacement equations imply (B_{z,a}+B_{z,b}=k_z) for every edge (ab) of (R), where (k_z=c+B_{z,z'}+\sum_{x\in S}B_{z,x}) and (z') is its mate. Summing around the odd cycle gives (k_z=0), so each outside vertex sees the cycle uniformly. Since (h_x=1) on the cycle, their orientations are opposite. This proves module rigidity. The edge count is at most the vertex count, with equality only if there are no path components, so the unique cycle spans (S). The root parity equation then requires the stated mutual arc. Conversely, for a full cyclic-distance carousel and such opposite outside vertices, every cyclic consecutive pair satisfies the retained parity equations, and both new-root equations hold (there are (m-2) retained vertices, an odd number). This proves the equivalence. QED.

Averaging over the fresh ordered pair (Z) and a successful ordered (S) yields
[
\binom m2 E_\nu q_2\le m.\tag{3}
]
Unlike the stronger optimizer-dependent (O(m^{-2})) bound in the earlier manuscript, (3) is universal and has a pointwise finite equality classification. It also holds with random arcs by coupling the whole enlarged tournament before taking expectations. The graph property, not merely the cardinality estimate, is useful for relation structure.

## 3. Actual accepted higher-order relations with bounded marginals

Assume the success law satisfies product-tilt domination (E_\nu\prod_{i=1}^m f(x_i)\le L(\int f\,dp)^m) for all nonnegative measurable (f); in particular (L=1) at an optimizer, and (L\le1/\kappa) at a \(\kappa\)-near optimizer. Fix (r\ge1) and (w=m-r\ge m/2). For old roots (X=(x_1,\ldots,x_r)) and new roots (Z=(z_1,\ldots,z_r)), let
[
\lambda_r(dX,dZ)=\frac{P_Y(E_m(Y,X)\land E_m(Y,Z))}{P(E_m)}p^{\otimes 2r}(dX,dZ).
]
Its mass is (E_\nu q_r). Define (\Delta(X,Z)=p\{y:\prod_{v\in X\cup Z}s(y,v)=-1\}), where the product is over the labeled multiset and (s=(-1)^B). Thus (\Delta) is the global disagreement of the old and new block profiles. Equality of these profiles on all retained anchors is necessary for acceptance. The anchor-dependent-set domination in the preceding manuscript, with any measurable nonnegative test on ((X,Z)), gives the measure inequality
[
\lambda_r\le L K_{m,r}(1-\Delta)^w p^{\otimes 2r},\qquad K_{m,r}=\frac{m^m}{(m)_r w^w}\le e^r.\tag{4}
]
The law is invariant under exchange of the two blocks and permutations within each block. This inequality uses actual acceptance, not only the presence of global relations.

For (j\ge1) use the arbitrary-target small-ball bound of A20 with (C_j=4^{\lceil j/2\rceil}(2\lceil j/2\rceil-1)!!); take (C_0=1). Fix any (k) coordinates and their labels, and condition the product target on these labels. With (j=2r-k), (d=\lceil j/2\rceil=r-\lfloor k/2\rfloor), integration against the other iid labels gives
[
P(\Delta\le t\mid k\text{ coordinates})\le C_j t^d.
]
For (j=0) the trivial bound is intended. Integrating ((1-\Delta)^w) by parts (or the layer-cake identity and the beta integral) in (4) yields, for every such marginal, the measure domination
[
(\lambda_r)_k\le L K_{m,r} C_{2r-k}\frac{d!w!}{(w+d)!}\,p^{\otimes k}.\tag{5}
]
A global tail estimate follows by writing ((1-\Delta)^w\le e^{-w\delta/2}(1-\Delta)^{w/2}) on (\Delta\ge\delta) and applying the same integral with exponent (w/2):
[
\lambda_r\{\Delta\ge\delta\}\le L K_{m,r} C_{2r}\frac{r!}{(w/2+1)^r}e^{-w\delta/2}.\tag{6}
]
In particular for bounded (L) and fixed (r) there exist finite constants (M_r,B_r) (depending also on a uniform upper bound for (L)) such that all one-coordinate marginals are bounded by (M_rm^{-r}p) and the tail by (B_rm^{-r}e^{-m\delta/4}).

Suppose now that (m^r E_\nu q_r\ge\alpha>0) along a sequence. Choose a constant (C\) with (B_re^{-C/4}\le\alpha/4). Restrict (\lambda_r) to (\Delta\le C/m) and multiply by (m^r/M_r). This gives a finite symmetric submeasure of positive mass, at least (3\alpha/(4M_r)), on (2r)-tuples, with every coordinate marginal dominated by (p). Thus actual frequent (r)-root replacements imply a positive-mass fractional transport of near-constant even row products at the occupancy scale.

### Distinct finite relations and a large disjoint matching

For the finite weighted transitive-module representation, assume (a_m\ge1), (p_*\le1/m), and (\sum p_i^3=O(\log m/m^3)), the diffuse regime from A42. Roots within each successful block cannot share original labels, nor can they share labels with the retained anchor. We must also remove collisions between old and new roots.

For a given old root (x_i) and fresh root (z_j), acceptance with the same original module label has exact mass (E_\nu[p_{\ell(x_i)}q_{r-1}(Y,x_i)]): all edges to retained vertices outside that module are independent of its internal coordinate, so this fresh root can be replaced by (x_i) itself, reducing to the remaining (r-1) replacements. In the (r=1) case take (q_0=1). Anchor domination with the (r) old roots distinguished and the (r-1) proposals independent bounds this expectation by
[
L K_{m,r}\left(\sum p_i^2\right) C_{2r-2}\frac{(r-1)!w!}{(w+r-1)!}.
]
Indeed the necessary agreement on the (w) anchors depends only on the other (2r-2) roots, not on (x_i), whose weight integrates to (\sum p_i^2). The expression is (o(m^{-r})), since (m\sum p_i^2\le m(\sum p_i^3)^{1/2}=O(\sqrt{\log m/m})). Removing all (r^2) cross-collision events therefore costs (o(1)) after scaling. Map the remaining measure to distinct original labels. For the finite weighted row-product defect with zero diagonal, the difference from the transitive blowup defect is bounded by the mass of the (2r) original root modules, at most (2r/m). The mapped measure is supported on distinct approximate (+1) relations and has positive mass with coordinate marginals dominated by (p).

It follows that the weighted vertex cover number of these distinct (2r)-uniform relations is bounded below by a positive constant: every vertex cover (D) must meet every support, so (2r p(D)) bounds the measure's total mass from above. More strongly, discard labels with (p_i>\beta\sqrt{\log m}/m^{3/2}). Their mass is (O(1/\beta^2)) by the cubic bound, so for a sufficiently large fixed (\beta) this loses less than half the transported mass (union bound over coordinates). A maximal disjoint matching of surviving relations covers the surviving supports. Its union has weight at least a constant and each edge has weight at most (2r\beta\sqrt{\log m}/m^{3/2}). Hence there are
[
\Omega_{r,\alpha,L}\left(m^{3/2}/\sqrt{\log m}\right)
]
vertex-disjoint approximate even row relations. This conditional implication is stronger than existence of a single low-weight approximate row relation. It does not assert frequent acceptance, nor does it imply that any given iid (m)-sample contains a whole relation.

## 4. Rare single replacements and irreducible accepted tetrads

Suppose (L) stays bounded and (m E_\nu q_1\to0). Consider fixed different sites (i,j), and the operator on successful ordered samples
[
T_if(S)=\int 1_{E_m(S^{i\to z})} f(S^{i\to z}),dp(z).
]
It is self-adjoint on (L^2(\nu)): expand the expectation under (p^{\otimes(m+1)}) restricted to both successes, then exchange the old and fresh labels. Also (T_i1=q_i). The mass of two sequential successful replacements at sites (i,j) equals
[
\langle1,T_iT_j1\rangle_\nu=E_\nu q_iq_j.
]
The single-root moment bound in the preceding manuscript implies (E_\nu(mq_i)^3=O(1)). By Cauchy–Schwarz, (E_\nu(mq_i)^2\le(E_\nu mq_i\,E_\nu(mq_i)^3)^{1/2}=o(1)), hence the sequential mass is (o(m^{-2})). For a specified two-block replacement there are just four possible intermediate single replacements (two pairings and two orders). Their union costs (o(m^{-2})). In particular if (m^2 E_\nu q_2\ge\alpha), almost all the accepted tetrad mass in the rescaling of Section 3 is genuinely nonsequential.

There is a quantitative obstruction to interpreting these tetrads as two independent near-twins. Fix a proposed pairing ((a,c),(b,d)) of the old and new roots. Let (D_1,D_2) be their two global row-disagreement sets. Suppose (p(D_i)\le C/m) and (p(D_1\cap D_2)\le\eta/m), where (C,\eta>0) are fixed. The final acceptance entails that on every retained anchor both pairs disagree or both agree. If no retained anchor lies in (D_1\cap D_2), both pairs agree individually on all anchors. The first single replacement (a\to c) must then succeed unless (b\in D_1), and (b\to d) must succeed unless (a\in D_2). Thus a nonsequential accepted tetrad with these distance bounds requires a common witness among the anchors or one of these cross conflicts.

For a fixed common witness, distinguish the two old roots and that witness via anchored domination ((K_{m,3}\le e^3)), independently draw the new roots, and ignore all other constraints. A20's one-row small-ball bound gives iid probability at most ((4C/m)^2\eta/m) for the two distance conditions and the witness. Summing over at most (m) anchors gives mass at most (16Le^3 C^2\eta/m^2). For (b\in D_1) the iid bound is ((4C/m)(C/m)(4C/m)), first draw (a,c), then (b), then (d). Dropping ((1-\Delta)^w) in (4) bounds each such cross-conflict mass by (16Le^2C^3/m^3). The same holds for (a\in D_2). Hence in the rare-single regime the mass of all accepted tetrads admitting this fixed pairing with these distance and overlap bounds is at most
[
\frac{16Le^3 C^2\eta+o(1)}{m^2}.\tag{7}
]
The two possible pairings can be covered by another union bound. Frequent tetrads without frequent singles are therefore either not split into occupancy-scale near-twins, or have a non-negligible common discrepancy set. This isolates an additional obstacle to interpreting all approximate even relations as independent pair products.

## 5. Scope, evidence, and remaining target

The universal packing bounds, graph rigidity, transport and irreducibility dichotomy are proved above. No uniform bound on arbitrary (a_m) is claimed. In particular the implication from (m^r E_\nu q_r\to0) for fixed (r) to global boundedness is not proved, and distance (O(1/m)) is too coarse by itself for the earlier (O(1/m^2))-defect compression criterion. The next step is to exploit the actual disjoint completion cells and their sampled anchors, rather than only unconditioned near-constant products.

Lean certificate [ReplacementPacking46.lean.gz](ReplacementPacking46.lean.gz) (compressed Git blob f318b5325b80eb4be73f8792c79a29abcd40d8c2; raw blob 948a5f0251d14bd4f1539585cfeac36f39674312) compiled with Lean 4.36.0-rc2, strict warnings and no sorry. Eleven named axiom reports, only standard propext, Quot.sound or none: parity append, row congruence, anchor cancellation, twin incompatibility, unique replacement site, shared-pair opposite incidences, three-neighbor obstruction, directed-path endpoint relation, alternating recurrence, odd-cycle profile, even-cycle closure impossibility. The graph induction and probability/measure arguments are prose, not formalized wholesale. [C++ diagnostic](check_replacement_packing46.cpp.gz) (compressed Git blob 290b90068592d8c27b087d1a138d7e3d8e2f720d; raw blob 64173857944842b1143140eaad9cc14a93fdad87), compiled g++ C++17 -O3 -Wall -Wextra -Werror, returned:
```
PASS hosts=167357 one-root-tests=3042054 two-root-tests=13203033 accepted-pairs=84132 paths=1436895 cycles=401 equality=81 split-intermediate-tests=20731
```
These are exhaustive small hosts (5,7 vertices with fixed first 3,5 successful), seeded larger successful hosts and explicit equality examples; the diagnostic is not an exhaustive search over arbitrary orders. Independent review, scoped novelty assessment and an original problem solution remain outstanding.

**Dependencies.** [Previous collision theorem](rooted-completion-collision-agent46.md) (A46); [A20 skew-row small-ball](skew-row-small-ball-agent20.md); A42 weighted optimizer/cubic diffuseness reduction; A117 anchored domination (as reproduced in the previous collision theorem).