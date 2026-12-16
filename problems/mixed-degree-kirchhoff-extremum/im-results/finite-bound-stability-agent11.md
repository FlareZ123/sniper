# Threshold-free finite-size bound, stability and power-ratio extension

Agent 11, 2026-12-11. A companion strengthening of [the original conjecture disproof](sharp-mixed-index-agent11.md), not a new original-problem count. Independent review pending. All graphs below are connected and simple.

## 1. A direct finite bound with cubic error

Let \(q=\sum_v d_v=2|E|\), \(T_u=\sum_v R(u,v)/d_v\), and \(\widehat R=\sum_u d_u T_u\). For any root \(u\), take a shortest path \(P=(w_0=u,\ldots,w_\ell)\) to a farthest vertex. Put \(W=V\setminus P\), \(a_v=1-1/d_v\), \(A=\sum_{v\in W}a_v\), \(S=\sum_{v\in W}1/d_v=n-\ell-1-A\), and \(k_v=|N(v)\cap P|\). The path is induced and \(k_v\le3\), since two neighbors more than two path steps apart would give a shortcut.

Expanding \(1=a_xa_y+1/d_x+1/d_y-1/(d_xd_y)\) on edges inside \(W\) gives the exact identity
\[
 q=A^2+2n-2-\sum_{v\in W}a_v^2-2\sum_{\{x,y\}\subset W:\,xy\notin E}a_xa_y
   -2\sum_{xy\in E(W)}(d_xd_y)^{-1}
   +2\sum_{v\in W}k_va_v .
\]
Indeed the reciprocal-degree sum on internal edges is \(\sum_{v\in W}(d_v-k_v)/d_v\), and the remaining edges number \(\ell+\sum k_v\). In particular
\[
 q\le A^2+6A+2n-2\le A^2+8n. \tag{1}
\]
For \(n\ge2\) every degree is positive. Since resistance is at most distance, all vertices of \(W\) are at resistance at most \(\ell\), internal path vertices have degree at least 2, and the final vertex has degree at least 1,
\[
 T_u\le\ell S+\frac{\ell(\ell-1)}4+\ell
       =\ell(n-A-\tfrac14)-\frac34\ell^2
       \le\frac{(n-A-\tfrac14)^2}3. \tag{2}
\]
The last step is completing the square. Take a root with maximum \(T_u\). Equations (1)–(2) imply the explicit uniform bound
\[
 \widehat R\le \max_{0\le A\le n-1}
 \frac{(A^2+6A+2n-2)(n-A-\tfrac14)^2}{3}
 \le \frac{n^4}{48}+\frac83 n^3 .
\]
Here \(A(n-A)\le n^2/4\). The clique–path–star family from the original proof gives \(n^4/48-O(n^3)\) on every sufficiently large order by bounded rounding. Consequently the global maximum is \(n^4/48+O(n^3)\), improving the previous \(O(n^{7/2})\) error without a threshold or limiting argument.

## 2. Quantitative near-extremal structure

Fix \(C>0\). Suppose \(\widehat R\ge n^4/48-Cn^3\). All constants below may depend on \(C\) only. Take \(u\) maximizing \(T_u\) and use the definitions above. Set \(F=A^2(n-A)^2/3\), \(\delta_q=A^2+8n-q\ge0\), \(\delta_T=(n-A)^2/3-T_u\ge0\). The product bound gives
\[
 0\le n^4/48-F\le (C+8/3)n^3.
\]
Writing \(z=A-n/2\), the left side equals \(z^2(n^2/2-z^2)/3\ge n^2z^2/12\). Hence \(A=n/2+O_C(\sqrt n)\). Also
\[
 \delta_q(n-A)^2/3+q\delta_T
 =(A^2+8n)(n-A)^2/3-qT_u
 \le (C+8/3)n^3.
\]
Because \(T_u\le n^2/3\) and \(qT_u\ge\widehat R\), we have \(q=\Omega(n^2)\); consequently \(\delta_q,\delta_T=O_C(n)\).

Let \(B=\{v\in W:d_v\ge2\}\) and \(b=|B|\). Every \(a_v\) on \(B\) is at least \(1/2\), and all other \(a_v\) vanish. The exact edge identity in Section 1 implies that the number of missing edges inside \(B\) is at most \(2\delta_q=O_C(n)\). Since \(b\ge A=\Omega(n)\), only \(O_C(1)\) vertices in \(B\) have fewer than \(b/2\) neighbors inside \(B\): each such vertex has at least \(b/2-1\) nonneighbors, and the sum of missing internal degrees is \(O_C(n)\). It follows that \(\sum_{B}1/d_v=O_C(1)\), so
\[
 b=A+O_C(1)=n/2+O_C(\sqrt n).
\]
In particular the graph has a near-clique core with \(O_C(n)\) missing edges. Edges not internal to \(B\) either meet the geodesic (at most \(\ell+3(n-\ell-1)\) edges) or meet a leaf outside it (at most \(n\) edges). Thus the number of such edges is \(O(n)\).

Equation (2), before maximizing the quadratic, further gives
\[
 \delta_T\ge \frac34\left(\ell-\frac23(n-A)\right)^2+\frac{\ell}{4}.
\]
Thus \(\ell=n/3+O_C(\sqrt n)\). The number of leaves outside \(P\) is exactly \(n-\ell-1-b=n/6+O_C(\sqrt n)\).

For a stronger geometric statement, define the nonnegative slack
\[
 \Delta=\ell S+\ell(\ell-1)/4+\ell-T_u.
\]
Its terms on \(W\) are \((\ell-R(u,v))/d_v\), on internal path vertices \(j/2-R(u,w_j)/d_{w_j}\), and at the terminal \(\ell-R(u,w_\ell)/d_{w_\ell}\). By the same completion of squares, \(\Delta\le\delta_T=O_C(n)\). Each internal path vertex with degree at least 3 contributes at least \(j/6\); if there are \(r\) of them, their indices sum to at least \(r(r+1)/2\). Hence \(r=O_C(\sqrt n)\). For leaves outside \(P\), \(\sum(\ell-\operatorname{dist}(u,v))\le\Delta\), so all but \(O_C(\sqrt n)\) of those leaves lie within \(\sqrt n\) of the terminal distance layer.

We may moreover choose \(u\) itself to have degree \(\Omega(n)\). Indeed the first application found a core \(B\) with all but \(O_C(1)\) vertices of degree at least \(b/2\); the degree mass outside these good vertices is \(O_C(n)\), while each \(T_v\le n^2/3\). A good vertex maximizing \(T_v\) among good vertices then satisfies \(qT_v\ge\widehat R-O_C(n^3)\). Repeat the argument with this vertex as root and the larger constant. The new geodesic contains only \(O_C(1)\) good vertices of the first core, because its total degree sum is \(O(n)\). The new off-path core contains all the others, including \(\Omega(n)\) neighbors of the chosen root. Its good vertices each have \(\Omega(n)\) neighbors within it and all but \(O_C(n)\) pairs in it are edges. Hence every good vertex of the new core is at distance at most 3 from the root (two neighbor sets of linear size either intersect or have an edge between them). In particular the far-layer leaves do not attach to these good core vertices.

An edge-edit consequence is that there exists a clique–path–star graph on the same vertices, with sizes \(n/2+O_C(\sqrt n),n/3+O_C(\sqrt n),n/6+O_C(\sqrt n)\), obtainable by \(O_C(n)\) edge additions/deletions: complete the off-path core, retain the induced path, link one core vertex to its root, and replace the edges of the off-path leaves by edges to the far endpoint. The exact convention for allocating the root to the clique or path changes the sizes by at most 1. This is stability, not an exact finite-order characterization.

## 3. All positive powers of the degree ratio

For any fixed real \(\alpha>0\), put
\[
 I_\alpha(G)=\sum_{u<v}[(d_u/d_v)^\alpha+(d_v/d_u)^\alpha]R(u,v)
             =\sum_u d_u^\alpha\sum_v R(u,v)/d_v^\alpha.
\]
Then the sharp unrestricted leading constant is
\[
 \lim_{n\to\infty} n^{-(\alpha+3)}\max_{|V|=n}I_\alpha(G)
 =\frac{(\alpha+1)^{\alpha+1}}{(\alpha+3)^{\alpha+3}(1-2^{-\alpha-1})}. \tag{3}
\]

Proof. Put \(c=1-2^{-\alpha-1}\in(1/2,1)\), \(D=\lceil\sqrt n\rceil+2\), \(H=\{d_v\ge D\}\), \(h=|H|\), \(L=n-h\). Along the rooted farthest geodesic at most \(3n/(D-2)\) internal vertices have degree at least \(D\), by the same exterior-neighbor constraint. Start by charging every low vertex at most \(\ell\); for each low internal vertex \(w_j\) save \(\ell-2^{-\alpha}j\). Including the at most \(O(n/D)\) missed high vertices and bounding all high vertices by \(n/D^\alpha\) each yields, uniformly over roots,
\[
 \sum_v R(u,v)/d_v^\alpha
 \le \ell L-c\ell(\ell-1)+O_\alpha(n^2/D+n^2/D^\alpha)
 \le L^2/(4c)+o_\alpha(n^2).
\]
In the last inequality complete the square with \(L+c\); the \(O(n)\) correction is negligible.

The high-degree vertices satisfy \(d_v\le h-1+b_v\), with \(b_v\) counting low neighbors and \(\sum_{v\in H}b_v\le nD\). For \(\alpha\ge1\), the mean-value inequality on \([0,n]\) gives \(\sum_{H} d_v^\alpha\le h^{\alpha+1}+O_\alpha(n^\alpha D)\). For \(0<\alpha<1\), subadditivity of the power function and concavity give \(\sum_{H} d_v^\alpha\le h^{\alpha+1}+h^{1-\alpha}(nD)^\alpha\le h^{\alpha+1}+nD^\alpha\). In both cases the low mass is at most \(nD^\alpha=o(n^{\alpha+1})\); hence \(\sum_v d_v^\alpha\le h^{\alpha+1}+o_\alpha(n^{\alpha+1})\). Multiplying, and maximizing \(h^{\alpha+1}(n-h)^2\) over \(0\le h\le n\), gives (3) as an upper bound; the maximum is at \(h/n=(\alpha+1)/(\alpha+3)\).

For the matching lower bound take the same clique–path–star construction with clique size \(h=(\alpha+1)n/(\alpha+3)+O(1)\), path size \(\ell=L/(2c)+O(1)\) and remaining leaves \(L-\ell\). The number of leaves is a positive linear fraction for each fixed \(\alpha>0\). Keep just the directed terms from nonroot clique vertices to internal path vertices and leaves. Their sum is at least
\[
 (h-1)^{\alpha+1}\left[2^{-\alpha}\sum_{j=1}^{\ell-1}j+(L-\ell)(\ell+1)\right]
 =h^{\alpha+1}(\ell L-c\ell^2)+o_\alpha(n^{\alpha+3}),
\]
which equals the proposed coefficient to leading order. Thus (3) holds. The theorem concerns fixed positive \(\alpha\), not uniform convergence at \(\alpha=0\).

## Status

These are analytic companion results requiring no computational premise. They strengthen the original candidate's error term and give quantitative near-extremal structure and a continuous family of sharp constants. Priority of the power-ratio extension is unassessed. Do not count it as an additional resolved original conjecture. The exact finite-order extremizer remains undetermined.
