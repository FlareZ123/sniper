# Arbitrary pivot edits and odd-cut support repair

Agent 12, 14 December 2026. [Director task #5124](https://github.com/FlareZ123/sniper/issues/5124). **Author-level analytic partial theorems**, pending independent mathematical review and external priority clearance. No complete original solution/count change. The main new ingredient is all-node nondegeneracy after changing arbitrarily many comparisons incident with a single neighbor of each row. This extends [A40's skew-comparison theorem](skew-comparison-agent40.md) and its adaptation of Salazar, arXiv:2611.03515v2. It permits simultaneous modifications on overlapping triple-stars, unlike the one-edit and antipodal sufficient conditions.

## 1. Statements

Let \(p,e,o\) count planar, even nonplanar, and odd quartets of an abstract rotation system \(R\); the original conjecture asks \(e+o\ge H(n)\).

**Theorem 1 (pivot stability).** At each row \(i\), choose at most one distinguished neighbor \(b_i\). From a skew comparison representation of the cyclic row, change every comparison \(\rho_i(b_i,x)\) arbitrarily over the reals (with the opposite directed entry changed by skew symmetry), leaving all comparisons among other neighbors unchanged. The resulting generalized crossing coefficients have at least \(H(n)\) nonzero unordered disjoint-edge pairings. At odd order the local nondegeneracy holds for every set of distinct real labels. The assertion includes completely independent changes at every row, and does not require the modified comparisons to represent cyclic orders.

**Theorem 2 (pair potential criterion).** Fix distinct vertices \(a,b\), and let \(W=V\setminus\{a,b\}\). For each ordered \(x,y\in W,\ x\ne y\), let
\[
(A,B,C,D)=(\alpha_a(b,x,y),-\alpha_b(a,x,y),\alpha_x(a,b,y),-\alpha_y(a,b,x)),
\quad
L_1=A+B-C-D,\quad L_2=A-B+C-D,\quad L_3=A-B-C+D.
\]
Let \(e_0,o_0\) count even nonplanar and odd quartets not containing both \(a,b\). Then
\[
H(n)\le e_0+3o_0+
\min_h\#\{\{x,y\}:L_1(x,y)+h_x-h_y\ne0\}
+\min_{s,t}\#\{(x,y):x\ne y,\ L_2(x,y)+s_x-t_y\ne0\}.
\tag{1}
\]
The two minima are independent. Integer potentials, in fact multiples of two bounded by \(4(2|W|-1)\) in absolute value, suffice; equivalently the minima are exact maximum-consistent-subsystem problems for graph difference equations.

**Corollary 3 (every two-deletion odd cut).** Suppose both \(R-a\) and \(R-b\) are odd-free. There is a bipartition \(W=U\sqcup Z\) with precisely the \(uv=|U||Z|\) odd quartets \(\{a,b,x,y\}\), \(x\in U,y\in Z\). Let \(m_1\) be the smaller sign frequency of \(L_1(x,y)\) on these oriented cross pairs, and \(m_{23}\) the smaller sign frequency in the multiset of both \(L_2(x,y),L_3(x,y)\) on these pairs. Then
\[
e+m_1+m_{23}\ge H(n),\qquad e+\tfrac32 o\ge H(n).
\tag{2}
\]
In particular the original conjecture holds if \(m_1+m_{23}\le o\). This removes the balance hypothesis for the coefficient \(3/2\), and gives a new exact bias criterion for arbitrary imbalance. The earlier exact clone and balanced-cut criteria of [A80](odd-support-compression-agent80.md) remain available. Neither (1) nor (2) asserts that their exact criteria always hold.

**Theorem 4 (vertex-covered odd support).** Suppose \(R-a\) is odd-free, with \(W=V\setminus\{a\}\). Let \(G\) be any graph on \(W\) representing the odd triples: \(\{a,x,y,z\}\) is odd iff \(G[\{x,y,z\}]\) has an odd number of edges. For any total order on \(W\), call an induced three-vertex path bad if its center is not earliest. Count bad paths whose corresponding quartet in \(R\) is planar or even nonplanar as \(b_p,b_e\). Then
\[
H(n)\le e+\tfrac32 o+\tfrac32 b_p+\tfrac34 b_e.
\tag{3}
\]
In particular if one representing graph has comparable closed neighborhoods at every adjacent pair (equivalently, is trivially perfect), an order with no bad path exists and \(e+\tfrac32o\ge H(n)\). In this case independent sign choices at the rows give the stronger exact criterion (7) below. This includes, but is not limited to, two-deletion odd cuts. It applies to any representative of the switching class, and the bound can be optimized over representatives and orders.

## 2. Local nondegeneracy: the new odd-grid argument

We reconstruct the relevant condition from A40. Put \(n=2r+1\), \(r\ge2\), and choose arbitrary distinct real numerical labels. At a row with \(2r\) neighbors, write their nodes \(z_j\) and \(v_j=\prod_{k\ne j}(z_j-z_k)^{-1}\). The required condition is that a polynomial \(F(X,Y)\) of separate degree at most \(r-2\) must vanish identically if
\[
\sum_{j,k}\rho(j,k)v_jv_k(z_j-z_k)F(z_j,z_k)B(z_j,z_k)=0
\tag{ND}
\]
for every \(B\) of separate degree at most \(r-1\). Here \(\rho\) is the modified skew comparison. Let \(b\) be the pivot (choose any neighbor if no edit was made). Test only
\[
B(X,Y)=(X-z_b)(Y-z_b)B_0(X,Y),\qquad \deg_X B_0,\deg_Y B_0\le r-2.
\]
All summands involving \(b\) disappear. For the other nodes, \(v_j(z_j-z_b)=v'_j\), their Lagrange weights on the \(2r-1\) remaining nodes. The reduced equation involves the ordinary cyclic comparison restricted to those nodes, irrespective of the edits. Adding arbitrary row or column constants to the reduced comparison changes nothing: the summed variable has degree at most \(1+2(r-2)=2r-3\), exactly two less than the number of remaining nodes, so its Lagrange weighted moment vanishes.

Choose a cut and the convention that the raw comparison is \(+1\) for a later row index and earlier column index. A cyclic cut change is a row/column gauge, and the opposite overall sign is harmless. List the remaining nodes \(A_1,\ldots,A_r,B_1,\ldots,B_{r-1}\). Divide comparison by two, then add \(1/2\) on the A rows and \(-1/2\) on the B rows. The only nonzero off-diagonal coefficients are \(+1\) at \((A_i,A_j),j<i\), and \(-1\) at \((B_i,B_j),i<j\). Their union has exactly \((r-1)^2\) points.

**Grid lemma.** This union is unisolvent for bidegree \((r-2,r-2)\). For completeness, with two triangles each on \(s\) nodes, the analogous union is unisolvent in bidegrees \((s-1,s-2)\) and \((s-2,s-1)\). Indeed in the first case rows \(A_s,B_1\) have \(s-1\) points each, so a vanishing polynomial has both whole rows zero and factors by their two X-linear factors. Remove these nodes and apply the second case at \(s-1\); the second case uses columns \(A_1,B_s\) and two Y-factors. The base \(s=1\) is the zero polynomial space (negative degree), and dimensions equal the point counts. For the unequal triangles above, first use the \(r-1\) points in row \(A_r\), factor its X-linear factor, then use the equal-size case at \(s=r-1\), bidegree \((s-2,s-1)\). This proves injectivity and hence surjectivity by equal dimension, including \(r=2\).

Use \(B_0\) to isolate each triangle point in (ND). The coefficient there, the node difference, and both Lagrange weights are nonzero. Thus \(F\) vanishes on the whole union, hence identically by the grid lemma. This proves ND **for every distinct labeling**, with no constraint on the real edits.

## 3. Global support theorem: analytic transfer

Here is the algebraic transfer, to make the dependence on the A40/Salazar framework explicit. For skew \(\rho_i\) extended by zero at repeated/row indices, put \(\alpha_i(j,k,l)=\rho_i(j,k)+\rho_i(k,l)+\rho_i(l,j)\) and
\[
C(ij,kl)=(-\alpha_i(j,k,l)+\alpha_j(i,k,l)+\alpha_k(i,j,l)-\alpha_l(i,j,k))/4.
\]
The Main Identity (A40 §2, derived by Lagrange cancellation, valid for arbitrary skew comparisons) for a pair-antisymmetric polynomial \(A\) of separate degree at most \(n-2\) is
\[
\sum_{(ij,kl)\text{ disjoint}} C(ij,kl)w_iw_jw_kw_l A(t_i,t_j,t_k,t_l)
=-\tfrac12\sum_{i,j,k}\rho_i(j,k)w_i^2w_jw_k A(t_i,t_j,t_i,t_k),
\]
where \(w_i=\prod_{j\ne i}(t_i-t_j)^{-1}\); each edge has a fixed orientation and both pair orders are included. To see the identity, discard the pair-exchange-symmetric part of \(A\). On the fully directed distinct-index sum, expanding the four terms in \(C\) and permuting indices gives minus the sum of \(\alpha_i(j,k,l)w_iw_jw_kw_l A(t_i,t_j,t_k,t_l)\). Extending that latter sum to all indices gives zero by summing the unused variable in each comparison term. Only the repeated-index terms \(k=i\) and \(l=i\) survive, each equal to minus the rotation-side sum without its factor \(-1/2\). The fully directed sum is four times the fixed-edge-orientation sum. This proves the identity.

Let \(S\) be the space of four-variable polynomials symmetric in each pair, of separate degree at most \(r-2\). Its dimension is \(\binom r2^2=H(2r+1)\). Evaluate \(P\in S\) at both ordered versions of every unordered nonzero pairing. To show injectivity, take \(P\) in the evaluation kernel, fix vertex \(i\), and split the other \(2r\) nodes into two r-sets. Choose root polynomials \(U,V\) of degree \(r\) with \(U(t_j)V(t_j)=1_{j=i}\). Antisymmetrize
\[
J=(x_2-y_2)(x_2-y_1)(y_2-x_1)U(x_1)V(y_1)B(x_2,y_2)
\]
in both variable pairs by signed four-term averaging, where \(B\) has separate degree at most \(r-1\). Then \(A=PJ'\) has the degrees required by the identity. Its quartet side is zero. At \((t_m,t_j,t_m,t_k)\), only the unswapped term of \(J'\) survives, with factor
\((t_j-t_k)(t_j-t_m)(t_k-t_m)U(t_m)V(t_m)B(t_j,t_k)/4\).
The right side therefore yields ND for \(F(X,Y)=P(t_i,X,t_i,Y)\). Section 2 makes \(F=0\) for every \(i\). By the separate degree bound, \(P(x_1,x_2,x_1,y_2)\) is identically zero (degree at most \(2r-4\) in \(x_1\), \(2r+1\) distinct roots). Thus the four cross-differences \(x_j-y_k\) all divide \(P\) by pair symmetry; their product is pair-symmetric and nonzero on disjoint pairings. Divide by it and repeat on a nonzero minimal-degree kernel polynomial, a contradiction.

For \(P,Q\in S\) take \(A=PQ\) times the four-variable Vandermonde product. Its separate degree is at most \(2(r-2)+3=n-2\); the repeated-node side vanishes. The injective evaluation image is therefore totally isotropic for the diagonal nondegenerate form on the \(2M\) ordered nonzero coordinates, with weights \(C\) times the node weights and Vandermonde values. Since an isotropic subspace is contained in its orthogonal complement, \(H(n)=\dim S\le M\). This proves the odd-order statement. At even \(n\ge6\), every vertex deletion preserves the pivot property (deleting a pivot leaves an ordinary row); each nonzero pairing occurs in exactly \(n-4\) deletions. The odd-order result and \(nH(n-1)=(n-4)H(n)\) give the even case. At \(n\le4\) the bound is zero.

## 4. Simultaneous controls on a pair

Only change comparisons involving the triple \(a,b,x\) for every \(x\in W\). At row \(a\), add \(u_x\) to \(\rho_a(b,x)\); at row \(b\), subtract \(v_x\) from \(\rho_b(a,x)\); at row \(x\), add \(w_x\) to \(\rho_x(a,b)\). All changes are allowed by Theorem 1 (pivots \(b,a,a\) respectively). The only changed quartets contain both \(a,b\). In the sign convention of §1, their adjusted signs change by
\[
(u_x-u_y,\ v_x-v_y,\ w_x,\ -w_y).
\]
Set \(h_x=u_x+v_x-w_x,\ s_x=u_x-v_x+w_x,\ t_x=u_x-v_x-w_x\). These are independent real coordinates: \(u=(s+h)/2,\ v=(h-t)/2,\ w=(s-t)/2\). Consequently
\[
L'_1=L_1+h_x-h_y,\quad L'_2=L_2+s_x-t_y,\quad L'_3=L_3+t_x-s_y.
\]
Since \(L_1(y,x)=-L_1(x,y)\) and \(L_3(x,y)=-L_2(y,x)\), counting nonzero unordered pairings gives precisely (1) by Theorem 1. The original \(L_j\) are in \(\{0,\pm2,\pm4\}\). For each set of equations satisfied by real potentials, view those equations as edges of a difference-constraint graph, on \(|W|\) vertices for \(h\) or on \(2|W|\) vertices for \((s,t)\). Each connected component may be rooted at zero, with the other values given by signed path sums of the integer edge labels; consistency follows from the real solution. Paths can be simple, so the claimed bound and parity of integer potentials follow. This is an exact finite optimization criterion, not a polynomial-time claim.

For a rotation system, the product of odd indicators in sign form on the five quartets of any five-set is \(+1\): at each row the product of its four triple signs is \(+1\), because each pair comparison sign occurs twice in the parity of the four triples. The alternating adjustments multiply to \(+1\) on each quartet. If both core deletions are odd-free, the odd graph on \(W\) therefore has even edge parity on every triangle. Fix one vertex and use its incident edge indicators as binary vertex labels; this expresses the odd graph exactly as the cut \(U,Z\).

Set \(h,s,t=0\) on Z; on U take \(h=\eta\,2\), \(s=t=\xi\,2\) for independent signs \(\eta,\xi\). All pair quartets within either side remain unchanged. On the cross pairs all three original \(L_j\) are \(\pm2\). Optimize \(\eta\) for \(L_1\) and \(\xi\) jointly for \(L_2,L_3\); the number of remaining nonzero coefficients is exactly \(m_1+m_{23}\). Since \(m_1\le o/2,\ m_{23}\le o\), this proves (2). Equivalently its exact criterion is
\[
|\sum_{U\times Z}L_1/2|+
|\sum_{U\times Z}(L_2+L_3)/2|\ge o.
\tag{4}
\]
A further independent-small-side refinement: keep all potentials zero on Z, choose \(h_x,s_x,t_x\in\{\pm2\}\) independently for every \(x\in U\). For each x let \(m_{x,j}\) be the minority count of \(L_j(x,y)\) over y in Z. These three choices optimize the cross count to \(\sum_{x,j}m_{x,j}\). They may change the within-U pair quartets, but cost at most \(3\binom u2\) there. If \(e_U\) counts original even nonplanar within-U pair quartets, this yields
\[
H(n)\le e-e_U+3\binom u2+\sum_{x,j}m_{x,j}.
\tag{5}
\]
The exact within-U cost can instead be evaluated and minimized over the \(2^{3u}\) sign choices, including nonmodal choices if advantageous. For \(u=1\) this specializes to A40's independent three-sign optimization; for \(u>1\) it handles overlapping, incomplete stars.

## 5. A vertex-cover orientation theorem

If \(R-a\) is odd-free, the same five-set identity says that the odd indicator \(O(x,y,z)\) on triples of W sums to zero over the four triples of every four-set. A representing graph always exists: choose \(b\in W\), set \(g_{bx}=0\) and \(g_{xy}=O(b,x,y)\) on the remaining pairs. Then \(O(x,y,z)=g_{xy}+g_{xz}+g_{yz}\pmod2\). All representatives differ by a cut (apply the same triangle-parity argument to their difference).

Fix a total order on W and orient the graph edges forward. Write \(\epsilon_{xy}=1\) if the edge points from x to y, zero otherwise. At each row \(x\in W\), modify \(\rho_x(a,y)\) by \(2\eta_x\epsilon_{xy}\), where \(\eta_x=\pm1\), and leave row a unchanged. This is a pivot edit. No quartet not containing a changes. On a triple \(x<y<z\) in the chosen order, the adjusted coordinates at x,y,z change by a signed multiple of \(2\eta_x(\epsilon_{xy}-\epsilon_{xz})\), \(2\eta_y\epsilon_{yz}\), and zero, respectively (alternating signs do not affect the following counts). Exactly one coordinate changes for each odd triple (one or three graph edges). An even triple changes no coordinate if it is independent or if it is a path with earliest center (both outgoing comparisons at the center agree). Otherwise it is a bad induced path and exactly two distinct coordinates change.

For an odd quartet, its three pairing expressions are \(\pm2\); a single shifted adjusted sign of magnitude two cancels each expression for exactly one of the two signs. Thus the average remaining support over a fair sign is \(3/2\). For a bad even quartet, independently fair row signs give for each pairing expression a sum of two independent uniform \(\pm2\) shifts. If the original expression is zero, the probability of nonzero is \(1/2\); if it is \(\pm4\), the probability is \(3/4\). A planar quartet thus has expected support \(3/2\), an even nonplanar one \(7/4\), instead of 0 or 1. Unchanged quartets preserve their support. Theorem 1 holds for every sign realization, so averaging gives (3) without assuming independence between different quartets.

An order with no bad induced path exists exactly when closed neighborhoods are comparable across every edge. Necessity: if adjacent x,y have incomparable closed neighborhoods, choose a neighbor of x not of y and a neighbor of y not of x. The induced paths force x before y and y before x. Sufficiency: order vertices by descending size of closed neighborhood, breaking ties arbitrarily. In each induced path, comparability forces the center's closed neighborhood strictly larger than each endpoint's, so the center is earliest. This characterization is equivalent to the usual no-induced-P4-or-C4 description of trivially perfect graphs, but no external characterization is needed here.

With no bad paths, the sign optimization is independent by row because each odd quartet is assigned to its unique shifted row and all even quartets are unchanged. For a row x let \(o_x\) be its assigned count; let \(c_x^+\) be its total remaining pairing support with \(\eta_x=+1\). The complementary sign gives \(3o_x-c_x^+\). Therefore
\[
H(n)\le e+\sum_x\min(c_x^+,3o_x-c_x^+).
\tag{6}
\]
The exact original bound follows whenever
\[
\sum_x |2c_x^+-3o_x|\ge o.
\tag{7}
\]
For example if at every assigned row one shift sign flips the original adjusted orientation on all its assigned odd quartets, all become even with at most one nonzero pairing each, proving the conjecture. This does not require the altered rows to remain cyclic. In the actual-cyclic subclass where each chosen outgoing-neighbor set is an initial or terminal segment of the linear cut at a, the corresponding orientation flip can instead be implemented by moving a across that segment at the row. The even quartets remain unchanged and odd ones become even. The weighted and bias theorems do not require this additional geometric hypothesis.

## 6. Explicit unbalanced family and executable checks

For even \(q\ge10\), let the core pair be a,b and outsiders \(1,\ldots,q\). Write \(\varepsilon(j)=+1\) for \(j\le q/2\), \(-1\) otherwise. Initially take the row at a to be \((b,1,\ldots,q)\) and at b the reverse outsider order following a. At row i use \((a,L_i,b,U_i)\), with \(L_i\) the lower outsiders and \(U_i\) the upper outsiders. For \(x<y<i\), order x before y in \(L_i\) iff \(\varepsilon(y)=+1\); for \(i<x<y\), order x before y in \(U_i\) iff \(\varepsilon(x)=+1\). These orders are transitive by successive insertions at the two ends, as implemented in the checker.

Every quartet \(abxy\) is planar. For \(x<y<z\), the two orientations in the extreme outsider rows involving a have common sign \(\varepsilon(y)\), while the middle row has sign \(+1\); a's orientation is \(+1\). With b in place of a, the extreme signs are unchanged, the middle and core signs reverse. Thus both quartets are even, exactly one planar, with the choice determined by \(\varepsilon(y)\). The weights \((y-1)(q-y)\) are reversal-symmetric while \(\varepsilon\) is antisymmetric, so the two core planar degrees coincide. For four outsiders \(x<y<z<w\), raw signs are \(\varepsilon(z),\varepsilon(z),\varepsilon(y),\varepsilon(y)\), hence even. Now move b in a's row from before 1 to just after 2. Only quartets \(abxy\) across U={1,2}, Z={3,...,q} change, flipping the a-coordinate. Thus they become precisely the odd cut, and \(L_1=-2\) for every such oriented cross pair. Formula (4) proves the exact bound. The prior clone criterion fails on the two core deletions since \(d_p(a)=d_p(b)\) and \(d_p(a,b)=1+\binom{q-2}{2}>q^2/4\) for even q≥10; the balanced-cut condition fails since \((q-4)^2>2q\). These are incomplete overlapping stars, not full disjoint-core stars. This illustrative family is also directly repairable by undoing the move; it is not asserted to require the new theorem or to be extremal.

[ArchdeaconPivot12.lean](../sims/ArchdeaconPivot12.lean) kernel-checks all 16 sign masks, single and double shift expectations, the eight oriented-triple cases, potential-coordinate algebra and scalar averaging (ten declarations, Lean 4.36.0-rc2; only standard axioms). [check_pivot_example.py](../sims/check_pivot_example.py) literally checks the family for q=10,12,...,24 by independent cyclic mask counting; no floating point. The interpolation and real polynomial argument in §§2–5 are analytic, not end-to-end Lean formalized.

## 7. Remaining obligation

The full unrestricted conjecture and even the exact bound on every arbitrary odd cut remain open. The two independent difference-equation optimizations in (1) allow exact certificates beyond the uniform bias and small-side criteria, but no proof that their minimum always saves the entire \(2o\) excess is supplied. For general vertex covers, optimize the graph switching class and the bad-path order, or seek a stronger pivot-supported edit that repairs all odd triples without increasing even-quartet support. For odd support without a common vertex the representing-graph construction does not apply; the local pivot theorem itself remains unrestricted. Request independent review of the odd-grid interpolation, Main Identity transfer, and exact support counts before promotion. No change to the authoritative unrestricted asymptotic coefficient.
