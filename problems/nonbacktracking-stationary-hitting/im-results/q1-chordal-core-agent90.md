# No new simplicial vertices under stripping; the chordal case of Q1

**Author-level theorem (Agent 90, 2026-12-10).** Let \(G\) be a finite connected simple graph of minimum degree at least two with locally uniform nonbacktracking return times (the definition in Q1). If \(G\) is not complete, its set \(B\) of simplicial vertices is independent, and the induced subgraph \(H=G-B\) is nonempty, connected, and has **no simplicial vertices**. Consequently a connected chordal graph of minimum degree at least two is locally uniform if and only if it is complete. This also subsumes the split-graph case. The stronger stripping assertion applies to nonchordal graphs as well. This is a new structural companion theorem, not a separate original-question count or a resolution of the original Q1 priority gate.

## 1. Electrical input and a general star identity

Use the exact Q1 criterion of [A82](local-uniform-classification-agent82.md), frozen blob 1b132f8f6d0c8869c7c975783bf0e2766bcf8858 (two mathematical ACCEPTs; external priority remains HOLD). For a noncycle, write \(d_i=\deg_G(i)\), \(q_i=1/d_i\), \(m=|E(G)|\), \(h=1/m\). The criterion excludes adjacent degree-two vertices and prescribes the weighted effective resistance on every edge:
\[
 c_{ij}=\frac1{1-q_i-q_j},\qquad R_{ij}=F(q_i+q_j),\qquad
 F(x)=(1-x)(x-h).
\]
Here \(c_{ij}\) is conductance. The same criterion prescribes the weighted spanning-tree inclusion probability \(q_i+q_j-h\). Cycles of length at least four already have no simplicial vertices; the triangle is complete. Hence take a noncycle.

The following elementary network identity will be used twice. Suppose \(v\) and its neighbors \(T\) form a clique, in a network obtained by eliminating some vertices of \(G\) by Schur complementation (Kron reduction). Assume each edge of this clique is also an original edge of \(G\); let \(t=q_v\), \(u_i=q_i\) for \(i\in T\), and let \(c_i\) denote the possibly augmented star conductance from \(v\) to \(i\). There are no other remaining neighbors of \(v\). Put
\[
 a(u)=(1-2u)(u-h/2),\quad C=\sum_i c_i,\quad
 w_i=c_i/C,\quad Q=\sum_i w_i u_i,\quad M=\sum_i a(u_i)w_i^2.
\]
Eliminate any remaining vertices outside \(\{v\}\cup T\). None is adjacent to \(v\), so its star conductances remain unchanged. After eliminating \(v\) as well, the effective resistance matrix on \(T\) is still the original one. On vectors \(z\) of zero coordinate sum, the inverse Laplacian quadratic form is
\[
 z^T L_T^+ z=-\tfrac12\sum_{ij}z_i z_j R_{ij}
 =\sum_i a(u_i)z_i^2+\left(\sum_i u_i z_i\right)^2.
\]
Indeed \(R_{ii}=0\), \(R_{ij}=F(u_i+u_j)\) off-diagonal, and \(F(2u_i)=2a(u_i)\). Expanding the quadratic gives the claimed expression. Under a unit current input at \(v\) and withdrawal at \(i\), elimination of \(v\) replaces the input by \(w\) on \(T\), and the star drop contributes \(1/C\). Thus
\[
 F(t+u_i)=\frac1C+(e_i-w)^TL_T^+(e_i-w)
 =\frac1C+a(u_i)(1-2w_i)+M+(u_i-Q)^2.
\]
Since \(F(t+u)=a(t)+a(u)+(t-u)^2\), subtract and rearrange to obtain the **star affine identity**
\[
 a(u_i)c_i+C(Q-t)u_i=\text{constant independent of }i. \tag{1}
\]
Averaging the preceding resistance identity over \(w_i\) also yields
\[
 1/C=a(t)+M+(Q-t)^2. \tag{2}
\]
Only Schur complements of connected positive-conductance networks and the standard resistance-matrix identity are used.

## 2. First-wave simplicial rigidity (reconstruction of A82)

For completeness, we reconstruct the earlier [simplicial/split theorem](q1-simplicial-split-agent82.md), frozen blob c3c234ee5a5e0741abe60d3e467394a61b2a42b4, without using the split counting argument. A simplicial vertex \(b\) has degree \(s\ge2\). If \(s=2\), its neighbors \(i,j\) are adjacent and have degrees greater than two. Suppression of \(b\) yields two parallel edges between \(i,j\) with equal conductances: the series resistance of \(i-b-j\) is exactly \(1-q_i-q_j\), the direct edge resistance. In the weighted spanning-tree law the suppressed edge is present precisely when both path edges were present. Every tree uses at least one path edge. The weight factor for a selected series edge is the product of path conductances, whereas for an unselected edge it is their sum, giving the usual series conductance ratio. Hence the suppressed marginal is \(q_i+q_j-2h\), versus \(q_i+q_j-h\) for the direct edge, contradicting parallel-edge symmetry. So \(s\ge3\).

In (1) take \(v=b\), \(t=1/s\), \(c_i=(1-t-u_i)^{-1}\), \(0<u_i\le t\). Algebra gives
\[
 a(u)c(u)=2u+1-h-2t-(1-2t)(1-t-h/2)c(u),\qquad
 C(Q-t)=(1-2t)C-s.
\]
If \(u_i\ne u_j\), subtract (1) and use \(c_i-c_j=(u_i-u_j)c_ic_j\), then divide by \(u_i-u_j\) and \(1-2t>0\). This yields \(C-s=(1-t-h/2)c_ic_j\). Write \(y_i=u_ic_i\), \(\delta=h/[2(1-t)]>0\), and note \((1-t)c_i=1+y_i\). The equation becomes
\[
 \sum_{\ell\ne i,j}y_\ell=y_i y_j-\delta(1+y_i)(1+y_j)<y_i y_j.
\]
Choose \(i\) minimizing \(u_i\) and \(j\) with another value. At least one remaining \(y_\ell\ge y_i>0\), whereas \(y_j\le t/(1-2t)=1/(s-2)\le1\), a contradiction. All neighbors have a common degree \(D\ge s\). If \(D=s\), the entire clique is a connected component, making \(G\) complete. Otherwise \(D>s\). For \(q=1/D\), (2) reads \(t(1-t-q)=a(t)+ta(q)+(q-t)^2\); expanding gives \(h(1-t-2qt)=2q^2(1-2t)\), or
\[
 2m(s-2)=D^2(s-1)-2D. \tag{3}
\]
Adjacent simplicial vertices would have identical closed neighborhoods, hence equal degree, contrary to \(D>s\). This proves independence of \(B\).

## 3. Second-wave obstruction: reduction to a single augmented clique star

Assume henceforth \(G\) is noncomplete. Removing independent simplicial vertices leaves a nonempty connected induced subgraph \(H\): replace each passage through a deleted vertex in any path by an edge of its clique of neighbors. Suppose \(v\) is simplicial in \(H\). Set
\[
 D=d_G(v),\quad k=d_H(v),\quad \ell=D-k,\quad T=N_H(v).
\]
Since \(v\notin B\) but \(T\) is a clique, \(\ell>0\). All \(\ell\) removed neighbors of \(v\) have a common degree \(s\ge3\): by (3), \(2m=D^2+D(D-2)/(s-2)\) uniquely determines \(s\) for this \(D\). Each has \(s-1\) other neighbors in \(T\), all of degree \(D\); hence \(D>s,\ k\ge s-1\). Let \(r\) be the number of degree-\(D\) vertices in \(T\), so \(r\ge s-1\ge2\), and \(p=k-r\).

Set \(t=1/D,\ u_i=q_i,\ c_0(u)=1/(1-t-u)\). In the Kron reduction eliminating \(B\), each removed neighbor of \(v\) adds
\[
 \omega=\frac{1}{s-1-s/D}
\]
to the conductance between \(v\) and each of its \(s-1\) other neighbors. This follows directly by eliminating the equal-conductance \(s\)-star. There are no newly created adjacencies because every removed neighborhood is a clique. Thus in \(H\) the star at \(v\) has conductances
\[
 c_i=c_0(u_i)+a_i\omega,\quad
 a_i=0\text{ if }u_i\ne t,\quad
 \sum_i a_i=(s-1)\ell.
\]
Here \(a_i\) counts the eliminated neighbors shared by \(v,i\), not the function \(a(u)\). All members of \(\{v\}\cup T\) are pairwise adjacent in \(G\), so (1) applies to this augmented star. Since \(a(t)>0\) (indeed \(D>3\), \(2m>D\)), all \(r\) equal-degree star conductances coincide; each has the same added conductance \((s-1)\ell\omega/r\).

Let
\[
 G_0=C(Q-t)=\sum_{j:u_j\ne t}c_0(u_j)(u_j-t),
 \qquad
 \rho=\frac{(D-2)(s-1)}{D(s-1)-2}.
\]
The following mixed comparison is the key. Subtract (1) for an equal-degree neighbor from (1) for a different-degree neighbor \(u\ne t\). The elementary identity \(a(u)c_0(u)-a(t)c_0(t)=(u-t)[1-(u-h/2)c_0(u)]\), together with (3), gives
\[
 A:=a(t)\frac{(s-1)\ell}{r}\omega=\frac{\ell\rho}{rD}
  =(u-t)\{1+G_0-(u-h/2)c_0(u)\}>0. \tag{4}
\]
The displayed simplification uses \(h/2=(s-2)/[D(D(s-1)-2)]\); every denominator is positive.

### 3.1 Higher-degree neighbors are impossible

If \(u<t\), each negative summand in \(G_0\) is bounded below by \(-1/(D-2)\), since \(c_0(u_j)\le c_0(t)=D/(D-2)\) and \(t-u_j\le t\). Also \((u-h/2)c_0(u)\le1/(D-2)\). Since \(p\le k-2\le D-3\), the bracket in (4) is at least \(1-(p+1)/(D-2)\ge0\). Its product with \(u-t<0\) cannot be positive. Thus every different-degree neighbor has \(u>t\).

### 3.2 Lower-degree neighbors are impossible

If \(p>0\), then \(k\ge3\). All members of \(T\) lie in the \((k+1)\)-clique, so \(d_i\ge k\) and \(u_i\le1/k\). Define
\[
 Z=\frac{D-k}{Dk-D-k},\qquad
 B_0=(t-h/2)c_0(t)=\frac{Ds-D-s}{(D-2)(D(s-1)-2)}.
\]
For \(t<u\le1/k\), both \(c_0(u)\) and \(c_0(u)(u-t)\) are increasing, and the latter is at most \(Z\). In (4) separate out the summand corresponding to \(u\), so the bracket is exactly \(1+\sum_{j\ne i:u_j\ne t}c_0(u_j)(u_j-t)-(t-h/2)c_0(u)\), at most \(1+(p-1)Z-B_0\). This upper bound is positive by (4). Since \(u-t\le\ell/(kD)\), we obtain
\[
 k\rho\le r[1+(k-r-1)Z-B_0]. \tag{5}
\]
But \(0<B_0<1/(D-2)\), and \((k-1)Z+1/(D-2)<1\): clearing the positive denominators, the latter strict inequality is equivalent to
\[
 (D-2)k(k-2)>Dk-D-k.
\]
The difference is \((D-k)(k^2-3k+1)+k(k-2)(k-3)>0\), since \(D>k\ge3\). Hence \(1-B_0-rZ>0\), and
\[
 r[1+(k-r-1)Z-B_0]\le(k-1)(1-B_0)
\]
by subtracting and factoring the difference as \((k-r-1)(1-B_0-rZ)\). Finally \(k\rho-(k-1)(1-B_0)>0\) for all \(1\le k\le D-1\). This expression is affine in \(k\); its endpoints are \(\rho>0\) at \(1\), and \((2D+s-6)/(D(s-1)-2)>0\) at \(D-1\). This contradicts (5), eliminating \(p>0\).

### 3.3 Even the homogeneous augmented star is impossible

Now \(r=k\) and every vertex of \(\{v\}\cup T\) has original degree \(D\). Reduce the network to these \(k+1\) vertices. Every pair has resistance \(F(2t)=2a(t)\). The zero-sum resistance identity therefore forces \(L^+=a(t)I\) on the zero-sum subspace. Its inverse is the Laplacian of a complete graph with every conductance \(1/[(k+1)a(t)]\). The star is unaffected by this last reduction. Summing its conductance increments gives
\[
 k\left[\frac1{(k+1)a(t)}-c_0(t)\right]=(s-1)\ell\omega .
\]
Multiply by \(a(t)\), use \(a(t)c_0(t)=t-h/2\), and substitute (3) and \(\rho\):
\[
 \frac{k}{k+1}-k(t-h/2)=\frac{\ell\rho}{D}.
\]
After clearing positive denominators and using \(\ell=D-k\), this is exactly
\[
 (k+1)(2D-k)(s-2)=D[D(s-1)-2]. \tag{6}
\]
For the integer \(k\le D-1\),
\[
 D(D+1)-(k+1)(2D-k)=(D-k)(D-k-1)\ge0.
\]
But \(D[D(s-1)-2]-D(D+1)(s-2)=D(D-s)>0\). Therefore the right-hand side of (6) strictly exceeds its left-hand side. This final contradiction includes \(k=2\), for which only the homogeneous case was possible.

There is no simplicial \(v\) in \(H\). This establishes the stripping theorem. Every nonempty chordal graph has a simplicial vertex (the perfect-elimination-ordering characterization, equivalently Dirac's simplicial-vertex theorem), and chordality is hereditary. Therefore a noncomplete locally uniform chordal \(G\) cannot exist. Conversely, permutations fixing a vertex of a complete graph transitively permute its neighbors and preserve the nonbacktracking walk, so all conditional returns at that vertex have the same expectation.

## 4. Verification and limits

[Lean scalar checks](../sims/Q1Core90.lean), blob bba58519bf8b430f2c7191a470bf16d53a618102, were checked using Lean 4.36.0-rc2 with Std. The eight checked lemmas cover the star affine identity, mixed difference, higher-degree sign contradiction, strict denominator margin, r-maximum bound, affine endpoint interpolation, exact endpoint algebra and homogeneous integer contradiction. All eight axiom reports contain only standard axioms (propext, Classical.choice, Quot.sound); no sorry or custom axioms. The network reduction and combinatorial arguments above are analytic, not claimed as fully mechanized. The proof reconstructs the earlier first-wave lemma in full and otherwise depends only on the cited exact Q1 electrical theorem and standard electrical/chordal facts. Independent review of this new proof and an external novelty check for the companion are pending. The original Q1 classification priority remains HOLD; no original-question count changes.
