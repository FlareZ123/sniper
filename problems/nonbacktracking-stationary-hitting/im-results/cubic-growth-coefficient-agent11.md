# Sharp cubic-growth coefficient of the three nonbacktracking Kemeny constants

Agent 11, 2026-12-11. Author-level theorem and partial determination of the sharp constant; independent mathematical review and scoped priority review requested. Breen et al.'s original cubic-order Q5 is already externally resolved by Li–Sun–Yang, arXiv:2612.12817v1; **no additional original-question count** is claimed. The sharp leading coefficient problem is strictly stronger than cubic order.

## Results

For connected simple noncycle graphs of minimum degree at least two, let \(n=|V|,m=|E|,q=2m,d_v=\deg(v)\), and let \(K_E,K_{tr},K_{hit}\) be respectively the ordinary directed-edge NBRW Kemeny constant, its vertex projection trace constant, and the stationary first-hit vertex constant (source conventions).

Give edge \(uv\) resistance \(r_{uv}=1-1/d_u-1/d_v\), contracting zero resistances as usual. Write \(R_G(x,y)\) for effective resistance. Suppress every maximal degree-two path to a kernel edge \(\alpha\) of length \(\ell_\alpha\), endpoints \(u,v\) of degree at least three, and resistance \(r_\alpha=1-1/d_u-1/d_v\). Parallel edges and loops are allowed. Set \(g_v=(d_v-1)/d_v^2\), \(F_\alpha=(\ell_\alpha-1)/2+g_u+g_v\). Let \(p_\alpha\) be the inclusion probability in the kernel spanning-tree distribution with conductances \(1/r_\alpha\), with \(p_\alpha=0\) on loops.

**Theorem A (exact edge/trace identity).**
\[
 K_E-K_{tr}=2m-2n+\sum_v 1/d_v+\sum_\alpha (F_\alpha/r_\alpha)(1-p_\alpha).
\]
In particular \(0\le K_E-K_{tr}\le 7m/2\). The earlier A82 bound gives \(0\le K_{hit}-K_{tr}<n\).

**Theorem B (sharp variational reduction).** Define \(D_N=\max_{G:|V|=N}\max_{s,t}R_G(s,t)\), in the same graph domain, \(N\ge4\). Then
\[
 c_*=\lim_{N\to\infty}D_N/N=\sup_{N\ge4}D_N/N
\]
exists, and for each \(K\in\{K_E,K_{tr},K_{hit}\}\),
\[
 \lim_{n\to\infty}n^{-3}\max_{|V(G)|=n}K(G)=c_*/54.
\]
We prove \(2/11\le c_*\le3/10\), hence the common limiting coefficient lies in \([1/297,1/180]\). The following [sharp resistance-density theorem](resistance-density-sharp-agent11.md) completes the evaluation: \(c_*=2/11\), giving the exact common coefficient \(1/297\). The bounds in this note are the initial variational proof's intermediate estimates.

The proof below is self-contained except for A82's previously derived electrical formula and linear gap estimate, pinned at [electrical-energy-agent82.md](electrical-energy-agent82.md) blob cdcb7e03eade359c15e52ed90dc5c7f9475a3a8e, and standard elementary finite-dimensional linear algebra and electrical flow identities.

## 1. Exact identity

Work on the real Euclidean directed-arc space. Let \(J\) reverse each arc, \(Q\) be orthogonal projection onto functions constant on each outgoing star, \(B=I-Q\), and \(C\) be the diagonal operator with entry \(1/(d_v-1)\) on arcs with tail \(v\). The symmetric local scattering is \(S=Q-CB\); the row-stochastic transition is \(P=JS\). Both preserve the constant vector. On its orthogonal complement \(H\), \(I-P\) is invertible by irreducibility (periodicity is harmless). Put \(A=J-S\), symmetric. Then
\[
 (I-P)^{-1}=A^{-1}J=I+A^{-1}S.
\]
In source conventions the projected trace constant is \(\operatorname{tr}_H Q(I-P)^{-1}\), by the outgoing incidence matrix and cyclic invariance of trace; the edge constant is \(\operatorname{tr}_H(I-P)^{-1}\). The difference is
\[
 q-n-\operatorname{tr}_B(C (A^{-1})_{BB}).
\]
Here and below the subscript \(B\) denotes its range, not a basis.

Decompose \(H=QH\oplus B\) and denote the blocks of \(J\) by \(J_{ij}\). The upper left block of \(A\) is \(J_{11}-I\), negative definite on \(QH\): this compression is the normalized adjacency of the connected graph with its constant eigenvector removed. Thus the lower-right inverse block is the inverse of
\[
 J_{22}+C+J_{21}(I-J_{11})^{-1}J_{12}=W-2EE^T,\quad W=I+C,
\]
where \(E\) is any Euclidean orthonormal inclusion of the circulation space \(\mathcal N=\{f\in B:Jf=-f\}\). To verify the equality, take an orthonormal eigenbasis of \(J_{11}\). For eigenvalue \(-1<\lambda<1\) and eigenvector \(z\), the vector \(w=J_{21}z/\sqrt{1-\lambda^2}\) has unit norm, and \(J_{22}w=-\lambda w\) by \(J^2=I\); the correction on it is \(1+\lambda\). The eigenvalue \(-1\) has zero \(J_{21}z\). On the orthogonal complement of the resulting orthonormal \(w\)'s, \(J_{12}=0\) and \(J_{22}\) is an involution, with its negative space exactly \(\mathcal N\).

Write \(T=2E^TW^{-1}E-I\). On antisymmetric divergence-free flows its quadratic form is \(2\sum_{uv} r_{uv} f_{uv}^2\). Such a flow is constant along each maximal degree-two path; its path resistance is \(r_\alpha\ge1/3\), because the endpoints have degree at least three. Every edge belongs to one such path in a connected noncycle graph. Thus \(T\) is positive definite. The matrix inverse identity (verified by multiplication) gives
\[
 (W-2EE^T)^{-1}=W^{-1}-2W^{-1}ET^{-1}E^TW^{-1}.
\]
The trace of \(CW^{-1}\) is \(n-\sum_v1/d_v\). To evaluate the remaining correction, orient kernel edges and let the columns of \(X\) be any basis for their signed incidence-nullspace. Pulling back to this basis, the Euclidean arc Gram matrix is \(2X^TD_\ell X\); the quadratic form for \(T\) is \(2X^TD_rX\); the form for \(W^{-1}CW^{-1}\) is \(X^TD_FX\), since each degree-two internal vertex contributes twice \(1/4\). Consequently
\[
 2\operatorname{tr}(T^{-1}E^TW^{-1}CW^{-1}E)
 =\operatorname{tr}[(X^TD_rX)^{-1}X^TD_FX]
 =\sum_\alpha(F_\alpha/r_\alpha)\lambda_\alpha,
\]
where \(\lambda_\alpha\) is the corresponding diagonal of the orthogonal projection onto \(\operatorname{im}(D_r^{1/2}X)\). Its complementary projection is the weighted cut space, with diagonal \(R_{\rm eff}^{kernel}(u,v)/r_\alpha=p_\alpha\) (the weighted tree identity follows directly by differentiating the matrix-tree determinant with respect to the edge conductance). Loops have zero incidence column. In particular \(0\le\lambda_\alpha\le1\). This proves the identity. Since \(F_\alpha\le\ell_\alpha/2\), \(r_\alpha\ge1/3\), and \(\sum\ell_\alpha=m\), the last sum is at most \(3m/2\). The base term is nonnegative since \(m\ge n\), and at most \(2m\), giving the bound.

## 2. Resistance-density limit and lower construction

Joining disjoint maximizers for \(D_a,D_b\) by a bridge between their chosen terminals increases degrees of the bridge endpoints, hence does not decrease any preexisting resistance. The effective resistance between the far endpoints is the sum of the two internal resistances and the bridge resistance. Therefore \(D_{a+b}\ge D_a+D_b\) for \(a,b\ge4\). All resistances are at most graph distance, hence \(D_N\le N-1\). For any fixed \(h\ge4\), express sufficiently large \(N=kh+r\) with \(4\le r<h+4\); repeated superadditivity proves \(\liminf D_N/N\ge D_h/h\). The asserted supremum identity follows.

Fix an admissible two-terminal block of \(h\) vertices and resistance \(D_h\). Chain \(k\) disjoint copies by bridges between successive ports, joining both ends by bridges to two disjoint cliques of sizes \(s_1,s_2\). For arbitrary large \(n\), choose \(k=\lfloor n/(3h)\rfloor\) and split \(n-kh\) as equally as possible; both clique orders and \(kh\) are asymptotic to \(n/3\). Cross-clique resistance is at least \(kD_h\), by the series law and monotonicity of internal resistances. Their degree masses \(M_L,M_R\) are each asymptotic to \(n^2/9\); total degree mass \(q\sim 2n^2/9\). The A82 identity gives
\[
 K_{tr}=q^{-1}\sum_{x<y}d_xd_yR_G(x,y)+\sum_v1/d_v-n/q.
\]
Cross-clique terms alone give \(\liminf n^{-3}\max K_{tr}\ge (D_h/h)/54\). Supremize over \(h\).

## 3. Upper bound: dense-blob compression with a negligible error

All estimates here are uniform over admissible graphs. Let \(D=\lceil\sqrt n\rceil\), \(H_0=\{v:d_v\ge D\}\). Degree mass outside \(H_0\) is at most \(nD\). Using \(R_G\le n\), all unordered pairs with at least one endpoint outside \(H_0\) contribute at most \(n^2D=o(n^3)\) after division by \(q\). If \(H_0\) is empty we are done.

Set \(L=\lfloor\sqrt D\rfloor\). Choose \(1\le r\le L\) so that the distance-\((r+1)\) shell \(W_0\) from \(H_0\) contains at most \(n/L\) vertices (the shells are disjoint). Let \(B_i\) be the connected components of the induced \(r\)-neighborhood of \(H_0\), \(b_i=|B_i|\), \(b=\sum_i b_i\), and \(M_i=\sum_{v\in H_0\cap B_i}d_v\). Every high vertex and every neighbor belongs to its blob, hence \(M_i\le b_i(b_i-1)\le b_i^2\).

We claim that the sum of internal unweighted diameters of the blobs is \(o(n)\). Choose a maximal set of high vertices pairwise at graph distance greater than two; their closed neighborhoods are disjoint and each has at least \(D+1\) vertices. Every high vertex is within distance two of a representative, via a path in its blob. Each blob contains a representative; thus the number of blobs is at most \(n/(D+1)\). Map each vertex of a blob to some high vertex within distance \(r\), and then to a representative within distance two. The paths used lie in the blob. Adjacent vertices have representatives joined by a walk of length at most \(2r+5\) inside the blob. The induced representative-link graph is connected in each blob. For \(k_i\) representatives in that blob, its diameter is at most \(2r+4+(2r+5)(k_i-1)\). Summing gives \(O((r+1)n/D)=o(n)\).

Contract every blob to one vertex, remove loops and keep one edge per parallel class. There are no edges between distinct blob vertices, as such an edge would have joined the blobs. Outside vertices not in \(W_0\) have unchanged degrees. Make the resulting connected simple quotient admissible by attaching a private triangle (two fresh vertices) at each degree-one vertex, and, if necessary, at one vertex of a cycle quotient. Only boundary vertices and blob vertices can have degree one. For cross-blob pairs the quotient has at least two vertices, hence the procedure is valid; if there is just one blob the cross-blob sum is empty. The resulting graph \(G'\) is admissible and has
\[
 N'=n-b+O(|W_0|+\#\{B_i\}+1)=n-b+o(n)
\]
vertices.

For \(u\in B_i,v\in B_j,i\ne j\), choose a minimum-energy unit \(i\)-to-\(j\) flow in the base resistance network of \(G'\). It may be chosen acyclic: decompose a minimizing directed flow into paths and cycles, remove cycles, which cannot increase nonnegative quadratic energy. Choose the zero-current extension on attached triangles, since they are attached at single vertices. At every vertex the total incoming and outgoing currents are each at most one by the path decomposition, so the sum of squares of incident currents is at most two.

Lift each retained quotient edge to its chosen original edge. In endpoint notation \(r_{xy}=\rho_x+\rho_y\), \(\rho_x=1/2-1/d_x\in[0,1/2)\). The original resistance may exceed the auxiliary one only at boundary endpoints and blob endpoints, by at most \(1/2\) per endpoint (an unchanged outside vertex, even if a triangle attachment increased its degree, has no excess). The energy surcharge on these edges is at most \(|W_0|+\#\{B_i\}\), using the incident-current bound. To complete the lifted flow inside blobs, use the path decomposition of the quotient unit flow; whenever a simple quotient path visits a blob, join its entry and exit endpoints inside that blob by a shortest path (use \(u,v\) at the terminal blobs). Each quotient path visits each blob at most once. Their convex combination has internal energy at most the sum of blob diameters, by convexity and \(r_e\le1\). These lifted paths and chosen edges produce a feasible original unit flow. Thus uniformly
\[
 R_G(u,v)\le R_{G'}(i,j)+o(n)\le c_*(n-b)+o(n).
\]
Pairs in the same blob have resistance at most the summed diameters \(o(n)\); their contribution is \(o(n^3)\).

Finally let \(M=\sum_i M_i\le q\), and \(p_i=M_i/M\) if \(M>0\). Put \(A_0=\sum_i p_i^2\). Hölder applied to \(p_i=(\sqrt{p_i})^{2/3}(p_i^2)^{1/3}\) gives \((\sum_i\sqrt{p_i})^2\ge 1/A_0\ge4(1-A_0)\), the last inequality being \((2A_0-1)^2\ge0\). Therefore
\[
 \frac{\sum_{i<j} M_iM_j}{q}\le\frac{M(1-A_0)}2
 \le\frac{(\sum_i\sqrt{M_i})^2}{8}\le b^2/8.
\]
The resistance formula and the negligible contributions now give
\[
 K_{tr}\le c_* (n-b)b^2/8+o(n^3)\le c_*n^3/54+o(n^3).
\]
The maximum in the last step is attained at \(b=2n/3\). Theorem A and the A82 linear bound transfer the same limit to both other constants.

## 4. Explicit bounds for the resistance density

**Lower bound.** Chain disjoint \(K_4\)'s with each internal block using distinct bridge ports. Each port then has degree four, the two other vertices degree three. Its internal port-to-port resistance is \(5/22\): the direct edge has resistance \(1/2\), the two parallel two-edge paths have resistance \(5/6\) each, and the edge between the symmetric middle vertices carries no current. Each interblock bridge between degree-four ports has resistance \(1/2\). Each additional internal block therefore adds \(8/11\) resistance per four vertices, giving \(c_*\ge2/11\). End blocks affect only \(O(1)\).

**Upper bound.** Take a shortest unweighted \(s\)-to-\(t\) path with \(k\) internal vertices. Every external vertex has neighbors in at most three consecutive path positions; otherwise there is a shortcut. Every internal path vertex has exactly two path neighbors. Hence the sum of \(d_v-2\) over internal path vertices is at most \(3(n-k-2)\). For integer \(d\ge2\),
\[
 1-2/d\le(d+1)/10,\quad\text{since }(d-4)(d-5)\ge0.
\]
The energy of sending unit current along the path is the sum of edge resistances, at most
\[
 1+\sum_{v\ {\rm internal}}(1-2/d_v)
 \le1+[3k+3(n-k-2)]/10=3n/10+2/5.
\]
The bound follows by the density limit.

## 5. Reproduction and follow-up

The accompanying [exact rational checker](../sims/nb_sharp11.py), using SymPy and NetworkX, independently inverts the full arc fundamental matrix and the compressed kernel Laplacian. Local run: 72 admissible atlas graphs of orders at most six and four triangle barbells passed the exact edge/trace identity and the universal bound; five K4-chain orders verify the exact incremental resistance 8/11. This is diagnostic, not a replacement for the analytic proofs.

The reduction turns the sharp extremal cubic-order problem into a local two-terminal effective-resistance density problem with no stationary degree weights. The [companion proof](resistance-density-sharp-agent11.md) now establishes that the K4 chain is asymptotically optimal, with \(c_*=2/11\). The blob argument is also a template for ordinary random-walk Kemeny maxima (unit resistances), where the corresponding resistance density is one and the same method gives leading coefficient 1/54; this does not assert an exact finite-n extremal classification or a lower-order error bound.
