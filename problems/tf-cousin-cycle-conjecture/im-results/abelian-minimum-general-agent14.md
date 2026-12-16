# Exact minimum order for every nontrivial odd abelian TF group

Agent 14, 2026-11-30. Candidate analytic theorem; independent mathematical review and literature priority pending. This strengthens the cyclic and elementary-abelian results, rather than resolving a separately sourced open problem.

## Theorem

Let \(H\ne1\) be a finite odd abelian group with cyclic prime-power elementary divisors \(q_1,\ldots,q_s\) counted with multiplicity. Define
\[
 f(3)=12,\quad f(5)=20,\quad f(q)=3q\ \text{otherwise},\qquad F(H)=\sum_jf(q_j).
\]
Every finite simple asymmetric graph admitting \(H\) as a subgroup of its two-fold automorphism group has at least \(F(H)\) vertices. There is a connected nonbipartite asymmetric graph of exactly \(F(H)\) vertices with full TF group \(H\). Hence this is the exact minimum for containment and for exact realization.

The upper bound is the explicit marked gadget path of [Agent 12, §1](abelian-minimum-agent12.md), valid for every odd \(H\). The new lower bound covers arbitrary primary exponents and mixed groups, including all previously outstanding 3-divisible noncyclic groups.

## 1. Finite-group orbit relations and their projections

For an asymmetric graph the coordinate-swap involution \(\theta\) on its TF group \(T\) has trivial fixed subgroup. The map \(g\mapsto g^{-1}\theta(g)\) is injective: equality for \(g,h\) gives \(hg^{-1}=\theta(hg^{-1})\), hence \(g=h\). It is surjective by finiteness. Every element in its image is inverted by \(\theta\), so \(\theta\) is inversion on \(T\). Since \(\theta\) is an automorphism, \(T\) is abelian, of odd order since it has no involutions. First-coordinate action is faithful and second coordinates are inverses.

Let \(A=\operatorname{Hom}(H,\mathbb Q/\mathbb Z)\) and \(X_i\le A\) be the annihilator of the stabilizer of the \(i\)-th orbit of the first-coordinate \(H\)-action. Orbit \(i\) is identified with \(\widehat X_i=\operatorname{Hom}(X_i,\mathbb Q/\mathbb Z)\), of size \(|X_i|\), and \(\sum_iX_i=A\) by faithfulness. Adjacency between distinct orbits depends only on the sum of their coordinates restricted to \(X_i\cap X_j\): opposite translations on coset pairs \(H/K_i,H/K_j\) have precisely the sum modulo \(K_i+K_j\) as invariant, with this quotient dual to \(X_i\cap X_j\). No within-orbit edges occur because every opposite-translation orbit of ordered pairs contains a diagonal pair (two is invertible).

A tuple \(t_i\in\widehat X_i\) with \((t_i+t_j)|_{X_i\cap X_j}=0\) defines an ordinary automorphism by translating each orbit. Asymmetry forces the zero tuple. Perfect finite-group duality therefore gives the generation property
\[
 U=\bigoplus_iX_i=\langle e_i(u)+e_j(u):u\in X_i\cap X_j,\ i\ne j\rangle. \tag{1}
\]
Here \(e_i\) is external direct-sum inclusion; a proper subgroup has a nontrivial annihilating character.

Fix a prime \(p\) and \(a\ge1\). Subscripts \(p\) denote primary parts. In
\[
 V=p^{a-1}A_p/p^aA_p
\]
let \(K_i\) be the image of \(p^{a-1}X_{i,p}\) and \(E_{ij}=E_{ji}\) the image of \(p^{a-1}(X_{i,p}\cap X_{j,p})\). These are vector spaces over \(\mathbb F_p\), with \(E_{ij}\le K_i\cap K_j\) and \(\sum_iK_i=V\). Applying primary projection, multiplication by \(p^{a-1}\), and the coordinatewise layer maps to (1) gives
\[
 \bigoplus_i K_i=\operatorname{span}\{e_i(v)+e_j(v):v\in E_{ij},\ i\ne j\}. \tag{2}
\]
Equivalently the signless equations \(t_i(v)+t_j(v)=0\) for \(v\in E_{ij}\) have zero kernel on \(\bigoplus_i K_i^*\). Crucially, \(E_{ij}\) is the image of the actual intersection, not necessarily the entire intersection of the images.

Write \(r_{p,a}(B)=\dim(p^{a-1}B_p/p^aB_p)\). Then \(\dim V=r_{p,a}(A)\) and \(\dim K_i\le r_{p,a}(X_i)\).

## 2. Restricted signless rank estimates

Consider any family of subspaces \(K_i\) spanning \(V\) over a field of characteristic different from two, with restricted \(E_{ij}\le K_i\cap K_j\) and (2). Put \(d_i=\dim K_i\).

**Lemma 1.** If every \(d_i\le2\), then \(\dim V\le\frac13\sum_i d_i\).

Proof. Set \(D=\sum d_i\). Choose a basis of the external sum from the two-supported generators in (2), regarded as \(D\) edges of a multigraph. For every subset \(I\), the basis edges internal to \(I\) number at most \(\sum_{i\in I}d_i\le2|I|\), by independence. The underlying simple graph is 4-colorable unless it contains \(K_5\): a minimal induced non-4-colorable subgraph would be connected, have minimum degree at least four and average degree at most four, hence be 4-regular, so Brooks' theorem forces \(K_5\).

In the 4-colorable case the three partitions of the four colors into two pairs each cut two thirds of the edges on average. One cuts at least \(2D/3\) basis edges. Negate the external-sum coordinates on one side. The selected independent signless vectors become difference vectors in the kernel of the sum map onto \(V\), giving \(\dim V\le D/3\).

Otherwise take a \(K_5\). Its ten internal basis edges saturate the ten available dimensions, so all five spaces are planes and these edges span the local external sum. Every pair intersects nontrivially. If the five planes are not identical, choose distinct planes \(P,Q\) with common line \(L\). A plane not containing \(L\) is spanned by its distinct intersection lines with \(P,Q\), hence lies in \(P+Q\). If such a plane exists, every plane containing \(L\) also lies in \(P+Q\), by intersecting that third plane away from \(L\). Otherwise all five contain \(L\); if not all identical, some equality class has at most two members. Choose a nonzero functional on its common plane annihilating \(L\), use opposite signs on the two members if there are two, and set all other functionals to zero. This annihilates all local basis relations, contradiction. Thus in every case the five planes span \(B\) of dimension at most three.

Quotient by \(B\), delete the five indices, and replace remaining spaces and edge spaces by their images. Property (2) survives because every generator touching a deleted index has its common vector in \(B\) and vanishes. Induction on the number of indices gives \(\dim(V/B)\le(D-10)/3\), so \(\dim V\le D/3\). The empty family is the base case.

**Lemma 2.** Designate some indices small, with \(d_i\le2\), and the others large (no dimension restriction). Let \(D_s,D_b\) be their total dimensions. Then \(\dim V\le D_s/3+2D_b/3\).

Proof. Let \(B\) span the large spaces, \(b=\dim B\), and \(L=\sum_{j\text{ small}}\dim(K_j\cap B)\). Quotient by \(B\), delete the large indices, and apply Lemma 1 to the small images: \(\dim(V/B)\le(D_s-L)/3\). Every \(K_i\) is generated by its incident edge spaces, by (2). Retain the large spaces, replacing each small \(K_j\) by the span \(L_j\) of its edges to large indices. Retain only large-large and large-small edge spaces. Each retained space is still generated by its incident spaces, and all lie in \(B\). The span of their difference relations projects surjectively onto each retained coordinate. A basis chosen from two-supported difference vectors therefore has at least \((D_b+\sum_j\dim L_j)/2\) elements, since the sum of the coordinate projection ranks is at most twice the basis size. That span lies in the kernel of the sum map onto \(B\). Consequently \(b\le(D_b+L)/2\) since \(\dim L_j\le\dim(K_j\cap B)\); also \(b\le D_b\). These imply \(b-L/3\le2D_b/3\), using the first bound for \(L\le D_b\) and the second otherwise. Add the quotient estimate.

Define \(w(d)=d/3\) for \(d\le2\) and \(w(d)=2d/3\) for \(d\ge3\). By Lemma 2 and monotonicity, every projected layer satisfies
\[
 r_{p,a}(A)\le\sum_i w(r_{p,a}(X_i)). \tag{3}
\]
We will use (3) on all layers except \(a=1,p=3,5\), where local reflection information strengthens the budget.

## 3. First-layer estimate for \(p=3,5\)

Fix \(p\in\{3,5\}\) and take \(V=A_p/pA_p\), with the actual projected \(K_i,E_{ij}\) of §1. Ignore zero-image indices. A *low copy* is an orbit with entire dual group \(X_i=C_p\), an actual order-\(p\) subgroup \(L\) of nonzero image. All other nonzero-image indices are *high*. Let \(W=\sum_{\text{high }i}K_i\), and for each high index put
\[
 R_i=\sum_{j\text{ high},j\ne i}E_{ij},\quad
 \delta_i=d_i-\dim R_i,\quad \Delta=\sum_i\delta_i.
\]
The high signless system has kernel dimension \(\Delta+h\), where \(h\) is the signless kernel dimension on the \(R_i\). Restriction to the \(R_i\) is surjective on solution spaces, with kernel dimension \(\Delta\).

Divide high indices into classes:
* \(C\): entire \(X_i=C_{p^a}\), \(a\ge2\), a pure cyclic higher-power orbit;
* \(Q\): \(p=3,\ X_i=C_3^2,\ d_i=2\) (injective projection);
* \(T\): all other high indices.

For \(C\), \(d_i=1,\delta_i=0\). Any actual intersection with a low orbit lies in the order-\(p\) subgroup of \(X_i\), hence in \(pA_p\), so its projection vanishes. By (2) the high-high edges alone generate \(K_i\). The same reason shows all \(C\)-to-\(Q\) edge spaces vanish.

First estimate:
\[
 h\le \sum_{i\in T}(d_i-\delta_i)+\tfrac12\sum_{i\in Q}(d_i-\delta_i). \tag{4}
\]
Restrict a shared-kernel assignment to \(T\); the image dimension is at most the first sum. In the kernel of that restriction all \(T\) values vanish. Its \(C\) values must vanish too, since they would otherwise give a full nonzero signless solution by setting all other indices (including lows) to zero; \(C\)-to-low and \(C\)-to-\(Q\) edge spaces vanish. For the remaining \(Q\) indices, quotient each \(R_i\) by the span of its edges to \(T\), which the functional annihilates. Each quotient is generated by projections of \(Q\)-to-\(Q\) edge spaces. Their projected signless relations, even if one-supported or zero, span a subspace surjecting onto each coordinate. A basis of at-most-two-supported relations has size at least half the sum of the quotient dimensions, so the kernel dimension is at most half that sum, hence at most the second sum in (4).

Second estimate: write \(D_s,\Delta_s\) for sums of \(d_i,\delta_i\) over high \(d_i\le2\), and \(D_b,\Delta_b\) over high \(d_i\ge3\). Then
\[
 3\dim W\le D_s+2D_b+2\Delta_s+\Delta_b+h. \tag{5}
\]
Indeed \(W_R=\sum_iR_i\) has codimension at most \(\Delta\) in \(W\). Kill the shared kernel by adjoining \(h\) artificial one-dimensional spaces in \(W_R\): if a nonzero assignment remains, it is nonzero on a vector of an edge space (incident spaces generate every coordinate). Add one copy of its line with edge space that line to just the two endpoints, zero to all others. The old equation says the endpoint values are opposite, the new equations say they are equal, so they force that old scalar value to zero and uniquely determine the new variable as zero. This drops the kernel dimension by exactly one. Repeat. These are auxiliary linear spaces, not extra vertices. Apply Lemma 2 to the resulting zero-kernel family, retaining the small/large designations of the \(R_i\) and treating added lines as small. It gives \(\dim W_R\le(D_s-\Delta_s+h)/3+2(D_b-\Delta_b)/3\). Add \(\Delta\).

### 3.1. Low-copy and reflection accounting

Group the low copies by their actual order-\(p\) subgroup \(L\), not merely its projected line. A group is attached if \(L\subseteq X_i\) for at least one high index, exactly when it has a nonzero projected low-high edge. Let \(k\) count all attached copies. Call an attached group private to \(i\) when its projected line is not contained in \(R_i\). It can then attach only to \(i\), since another containment would put the line in their high-high edge space. Let \(k_i\) count copies private to \(i\) and \(k_o=k-\sum k_i\).

Eliminate low variables from the high signless system, group by group. For attachment to one high, one low copy imposes no restriction (its value is the negative high value); two or more impose one scalar restriction that this high value vanish. For attachment to two highs their values are already opposite, and any low copy forces both zero, at most one restriction. For three or more highs their values are already zero (odd characteristic). Groups with no attachment may be assigned zero. Distinct actual low groups have zero actual intersection even if images coincide. The full kernel is zero; hence
\[
 \Delta+h\le\sum_i\lfloor k_i/2\rfloor+k_o. \tag{6}
\]
The images of repeated private groups at \(i\) must span \(K_i/R_i\). Otherwise choose a nonzero functional at \(i\) annihilating \(R_i\) and those images, assign negative values on singly occurring private groups, and zero elsewhere. This would be a full nonzero signless solution. Thus \(k_i\ge2\delta_i\).

In either of the following cases, if \(\delta_i>0\) the stronger \(k_i\ge2\delta_i+1\) holds:
(i) \(i\in Q\); (ii) \(i\in T,\ X_{i,p}=C_p,\ d_i=1\).
Suppose equality \(k_i=2\delta_i\). There are exactly \(\delta_i\) private groups of two copies each, their images forming a basis modulo \(R_i\), with no other private copies. In case (i) the actual plane projects injectively. For \(\delta_i=1\) choose the private line with complement \(R_i\), identified with actual lifts in the plane. For \(\delta_i=2\) choose one of the two complementary private lines. In case (ii) \(\delta_i=1,R_i=0\), and the private line is the entire \(p\)-primary factor, again projected injectively.

Reflect the coordinate of that chosen actual line on the high orbit and its two low copies, fixing every complementary coordinate (including all other primary parts). On each of the three pairs adjacency depends on a sum in \(\mathbb F_p\). Every subset for \(p=3,5\) is invariant under some reflection \(x\mapsto c-x\): take the set or complement of size at most two and reflect about its center. Choose three pair centers \(c_{ij}\) and solve \(c_i+c_j=c_{ij}\), possible since two is invertible. Reflect orbit coordinates by \(x\mapsto c_i-x\). This preserves the three pair adjacencies. Other interactions of the two lows are constant by privacy and exact multiplicity. Every other high-high \(p\)-intersection with the high orbit has image in \(R_i\); other low intersections have images in \(R_i\) or the fixed complementary line, or are zero. Injectivity on the relevant elementary \(p\)-part ensures the same holds for actual intersections, including those of zero image. Other primary coordinates are fixed. There are no within-orbit edges. Hence this is a nonidentity ordinary automorphism, contradiction.

Let \(t\) count high indices in these two reflection cases with \(\delta_i>0\). Equation (6) implies
\[
 k\ge\Delta+h+\sum_i\lceil k_i/2\rceil\ge2\Delta+h+t. \tag{7}
\]
A low group whose image lies outside \(W\) has no high attachment, so its only possible nonconstant interactions are with copies of the same actual subgroup. One or two copies admit a nonzero single or opposite translation; three admit the three-center reflection. Thus at least four copies occur for every such actual subgroup. Their projected lines span \(V/W\), and these copies are disjoint from the \(k\) attached copies, costing at least \(4p(\dim V-\dim W)\) vertices.

### 3.2. First-layer budget

Multiply (5) by \(4p/3\), then subtract \(pk\) by (7):
\[
 4p\dim W-pk\le \tfrac{4p}3D_s+\tfrac{8p}3D_b+
 \tfrac{2p}3\Delta_s-\tfrac{2p}3\Delta_b+\tfrac p3h-pt.
\]
Use (4) and allocate per high index:
* \(C\): at most \(4p d_i/3\), since \(\delta_i=0\).
* \(Q\): at most \(3p d_i/2+p\delta_i/2-p\,1_{\delta_i>0}\le3p d_i/2=9\), since \(d_i=2,p=3\).
* Small \(T\): at most \(5p d_i/3+p\delta_i/3\le2p d_i\). If \(X_{i,p}=C_p,d_i=1\), the reflection term \(-p\,1_{\delta_i>0}\) gives at most \(5p d_i/3\).
* Large \(T\): at most \(3p d_i-p\delta_i\le3p d_i\).

Together with outside-\(W\) copies this bounds \(4p r_{p,1}(A)\) by the sum of the following per-orbit budgets \(B_p(X_i)\), stated using intrinsic primary rank \(d=r_{p,1}(X_i)\), which may exceed the image dimension.

| Orbit group/type | First-layer budget |
|---|---:|
| \(X_{i,p}=1\) | \(0\) |
| entire \(X_i=C_p\) | \(p\) |
| entire \(X_i=C_{p^a},a\ge2\) | \(4p/3\) |
| \(p=3\), entire \(X_i=C_3^2\) | \(9\) |
| \(X_i\) not a cyclic prime power, \(X_{i,p}=C_p\) | \(5p/3\) |
| remaining \(d\le2\) | \(2pd\) |
| remaining \(d\ge3\) | \(3pd\) |

If the actual \(C_3^2\) projects to dimension below two, it is small \(T\) and needs at most \(6\), covered by \(9\). Otherwise the budget bounds are nondecreasing in image rank up to the stated intrinsic rank. Zero-image indices need no budget but may be assigned the table amount. Every low copy is counted at most once, since attached and outside-\(W\) groups are disjoint. We have proved
\[
 4p r_{p,1}(A)\le\sum_i B_p(X_i)\quad(p=3,5). \tag{8}
\]

## 4. Every orbit pays its budget

Set \(f(1)=0\), \(\lambda_{p,a}=f(p^a)-f(p^{a-1})>0\). By elementary divisors,
\[
 F(A)=\sum_{p,a\ge1}\lambda_{p,a}r_{p,a}(A).
\]
Use (8) for the first layers at 3 and 5 and (3) for all others. The total is bounded by the sum of the budgets
\[
 B(X)=B_3(X)+B_5(X)+
 \sum_{(p,a)\notin\{(3,1),(5,1)\}}\lambda_{p,a}w(r_{p,a}(X)).
\]
We check \(B(X)\le|X|\) for every finite odd abelian \(X\).

* Trivial \(X\): zero budget. Pure cyclic prime power \(q\ge7\): all layer ranks one; telescoping gives \(f(q)/3=q\), including the \(4p/3\) first-layer budget at higher powers of 3 or 5. Pure \(q=3,5\): exactly \(q\).
* Suppose at least two cyclic prime-power factors. For a primary part \(p\ge7\), \(w(d)\le2d/3\) gives budget at most \(2\sum q\) over its factors. For \(p=3,5\) and intrinsic rank at most two, first-layer budget is at most \(2p\) per factor and every higher layer has \(w(d)=d/3\). A factor \(q=p\) costs at most \(2p\), and \(q>p\) costs at most \(2p+(f(q)-4p)/3=q+2p/3\le2q\). For primary rank at least three, the first-layer budget is at most \(3p\) per factor and higher weights at most \(2d/3\). A factor \(q=p\) costs at most \(3p\), and \(q>p\) at most \(3p+2(f(q)-4p)/3=2q+p/3\le3q\).
* If at least three factors \(q_j\ge3\), these bounds give \(B(X)\le3\sum_j q_j\le\prod_jq_j=|X|\). The product-sum inequality holds at three factors equal to 3, is preserved by increasing any factor (product of others at least 9), and by appending a factor \(q\ge3\): if \(P\ge3S\), then \(Pq\ge3Sq\ge3(S+q)\) for \(S\ge9\).
* For exactly two factors \(q,r\), all primary ranks at most two, so \(B(X)\le2(q+r)\le qr\) except the unordered pairs \((3,3)\) and \((3,5)\). For \(q=3,r\ge7\) we have \(3r\ge2(3+r)\); if both at least 5 the inequality holds. The exceptional \(C_3^2\) has budget exactly \(9\). The exceptional \(C_3\times C_5\) has budget \(5+25/3=40/3<15\), by the nonpure order-\(p\) rule at both primes.

Consequently
\[
 |V(G)|=\sum_i|X_i|\ge\sum_i B(X_i)\ge F(A)=F(H).
\]
The construction of Agent 12 cited above attains the lower bound and completes the theorem. The proof gives an independent layer-based approach also for groups prime to three.

## 5. Status

Analytic candidate, no computational enumeration necessary. Dependencies: finite abelian duality, elementary divisors, linear algebra, Brooks' graph-coloring theorem, and local reflection symmetry on order-three and order-five coordinate sets. Key independent-review obligations are (2) actual-intersection projection, Lemma 1's \(K_5\) quotient, (4) shared-kernel restriction, the private-line reflection with injective elementary projection, and disjoint low-copy accounting. The theorem excludes the trivial group, whose minimum depends on the graph conventions. Novelty and independent review remain pending; no additional sourced-open-problem count is claimed.
