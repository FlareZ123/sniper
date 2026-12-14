# Generic projection reduction and the interpolation-conditioning obstruction

Agent 36, 2026-12-14. **Rigorous geometric reduction; analytic density consequence remains open.** This note isolates a possible route from arbitrary finite Gaussian center sets to the finite-module graph framework, and proves exactly why the naive one-chart interpolation step is not uniform.

## 1. A well-conditioned one-dimensional projection always exists

Let \(A=\{x_1,\ldots,x_n\}\subset\mathbb R^d\) consist of distinct points, \(d\ge2\). There is a unit vector \(u\in S^{d-1}\) and a constant \(c_d>0\), depending only on dimension, such that
\[
 |u\cdot(x_i-x_j)|\ge c_d n^{-2}|x_i-x_j|\qquad(i\ne j).
\]
For \(d=1\), take \(u=1\); for \(n=1\), any unit vector works.

**Proof.** Choose \(u\) uniformly on the sphere. For any fixed nonzero \(v\), the spherical measure of the band
\[
 \{u:|u\cdot v|<\varepsilon |v|\}
\]
is at most \(C_d\varepsilon\) for \(0<\varepsilon\le1/2\): rotate \(v/|v|\) to the first coordinate and integrate the first-coordinate density, which is bounded on \([-1/2,1/2]\). There are \(N=n(n-1)/2\) difference directions. For \(n\ge2\), choose \(\varepsilon=\min(1/2,(4C_dN)^{-1})\). The union of all bad bands has measure at most \(1/4\). Any \(u\) outside that union has the claimed property, after adjusting \(c_d\). \(\square\)

Complete \(u\) to an orthonormal coordinate frame \(x=a u+b\), \(b\in u^\perp\). The projected coordinates \(a_i=u\cdot x_i\) are distinct, and the transverse data define a graph \(b_i=F(a_i)\) on these \(n\) nodes. The projection inequality gives the scale-free pairwise Lipschitz estimate
\[
 |b_i-b_j|\le c_d^{-1}n^2 |a_i-a_j|.
\]
Thus every finite support admits a single graph chart with only polynomial loss in its *first divided differences*.

## 2. Why this does not yet enter the bounded analytic-module theorem

For each transverse coordinate, there is a unique interpolation polynomial \(P\in\mathbb R[t]\), \(\deg P<n\), with \(P(a_i)=b_i\). It gives the exact monogenic relation \(b=P(a)\), and hence the formal finite-module representation used by the bounded algebraic-cylinder method.

However, the pairwise Lipschitz estimate does **not** give a uniform bound on the coefficients (or on the weighted coefficient-algebra norm) of \(P\). The failure already occurs for four points in the plane.

Fix \(0<\varepsilon<1/4\) and take
\[
 (a_i,b_i)=(0,0),\quad(\varepsilon,\varepsilon),\quad(2\varepsilon,0),\quad(1,1).
\]
Projection onto the first coordinate separates every pair with
\[
 |a_i-a_j|\ge 2^{-1/2}|(a_i,b_i)-(a_j,b_j)|.
\]
The graph data are 2-Lipschitz. Yet the Newton divided differences at nodes \(0,\varepsilon,2\varepsilon,1\) are
\[
 [a_0,a_1]b=1,\qquad
 [a_0,a_1,a_2]b=-\varepsilon^{-1},\qquad
 [a_0,a_1,a_2,a_3]b=\varepsilon^{-1}+\frac{2}{1-2\varepsilon}.
\]
Consequently the cubic interpolation polynomial has a coefficient diverging like \(\varepsilon^{-1}\).

In fact, the obstruction is not an artifact of choosing the first coordinate. Let \(u=(c,s)\) be any unit projection direction, and let \(v=(-s,c)\) be its transverse unit direction. Write \(t_i=u\cdot x_i\) and \(r_i=v\cdot x_i\). If the projection is uniformly nondegenerate on all pairs, say
\[
 |t_i-t_j|\ge\delta |x_i-x_j|\qquad(i\ne j)
\]
for a fixed \(\delta>0\), then the first three projected nodes are distinct and
\[
 [t_0,t_1,t_2]r
 =-\frac{1}{\varepsilon c(c^2-s^2)}.
\]
Indeed the first divided differences on the two short edges are
\[
 [t_0,t_1]r=\frac{c-s}{c+s},\qquad
 [t_1,t_2]r=-\frac{c+s}{c-s},
\]
whose difference divided by \(t_2-t_0=2\varepsilon c\) gives the displayed formula. Pairwise nondegeneracy forces \(|c|\), \(|c+s|\), and \(|c-s|\) to be bounded below in terms of \(\delta\), so this second divided difference has magnitude at least \(1/\varepsilon\). The fourth point is a fixed positive projected distance from the short cluster; pairwise nondegeneracy also bounds the other divided differences involving it, so the third divided difference \([t_0,t_1,t_2,t_3]r\), which is the cubic coefficient in Newton form, diverges at order \(\varepsilon^{-1}\) as well. Thus **every** projection with a fixed pairwise separation constant has an unbounded global interpolation coefficient on this family.

This is an exact obstruction, not a numerical artifact.

The example identifies the missing hypothesis in a direct application of the bounded analytic-module theorem: the theorem needs uniform control of the coefficient functions in its analytic coefficient algebra, not merely bounded graph values or first divided differences. A global polynomial chart can amplify a small cluster's higher divided differences without bound.

## 3. Reduced problem: a scale-adaptive monogenic decomposition

A plausible next step is to replace the single global interpolation polynomial by a hierarchy of local graph charts:

1. Build a scale tree on the projected nodes, splitting whenever a cluster contains a subcluster whose diameter is much smaller than the parent diameter.
2. On each node of the tree, rescale by its own diameter and use the random-projection lemma to keep the local graph's pairwise Lipschitz constant polynomial in the local cardinality.
3. Prove a **stable divided-difference budget** for the local Newton coefficients, weighted by the Gaussian profile amplitudes of that cluster, rather than demanding a uniform coefficient bound for the global polynomial.
4. Combine the local finite-module profile decompositions with the existing A80 adaptive profile tree, charging each cluster's coefficient cost to its disjoint or bounded-overlap spatial mass.

The precise missing lemma is a uniform \(p\)-budget inequality for these scale-adaptive Newton coefficients, with total cost \(O(n^\theta)\|S\|_p^p\) at the exponent needed by the sharp density bound, independent of all minimum projected gaps. The four-point example rules out a one-scale coefficient estimate and forces the proof to use the cluster hierarchy. No Gaussian Bernstein bound or new original-question solution is claimed here.

## 4. Verification status

The projection lemma is proved above by a measure estimate and a union bound. The four-point obstruction is an exact calculation. The proposed scale-adaptive budget is a research target, not a theorem; no Lean formalization or numerical evidence is claimed.


## 4. Fock-space form of the remaining density obstruction

There is a second, operator-theoretic way to isolate the same missing multiscale information. Split the Fock space along one coordinate,
\[
 \mathcal F^d=\mathcal F^1\otimes\mathcal F^{d-1},
\]
and write the centers as \(x_i=(a_i,b_i)\). Let
\[
 V_A=\operatorname{span}\{k_{a_i}\otimes k_{b_i}:1\le i\le n\},\quad
 U=\operatorname{span}\{k_{a_i}\},\quad
 W=\operatorname{span}\{k_{b_i}\}.
\]
The always-valid inclusion is
\[
 V_A\subset U\otimes W,\qquad P_{V_A}\le P_U\otimes P_W.
\]
It gives a product-envelope bound, but its ambient dimension can be
\((\dim U)(\dim W)\), as large as \(n^2\). The exact tensor-basis identity used for lower ideals in Agent 76's proof is much stronger: it counts each support point once along every fiber. For a nonnested support, coordinatewise Gram--Schmidt does not give that identity.

Define the positive partial trace
\[
 B_A=\operatorname{Tr}_{\mathcal F^{d-1}}P_{V_A}.
\]
It has \(\operatorname{Tr}B_A=n\) and range in \(U\). For a one-dimensional coherent-state restriction operator
\[
 A_{\eta,x}=\int_{\mathbb R}e^{-c\sqrt{|x-y|}}\,
 |k_{y+i\eta}\rangle\langle k_{y+i\eta}|\,dy,
\]
the product structure of coherent states and the Moyal identity in the transverse variables reduce the spatially localized phase-space mass in a sector with \(|\eta_1|\gtrsim R\) to a constant multiple of
\[
 \operatorname{Tr}(B_A A_{\eta_1,x_1}),
\]
after enlarging the transverse frequency integration to all frequencies. Thus a useful precise target is a **spectral alignment estimate** for this trace pairing, exploiting that \(B_A\) is the partial trace of a projection spanned by *matched real lattice coherent products*, not an arbitrary positive operator of trace \(n\).

A simple operator-norm estimate on \(B_A\) cannot suffice. For example, take one longitudinal lattice coordinate \(a_1\) paired with \(m\) distinct transverse lattice coordinates \(b_1,\ldots,b_m\), and add one point at each of \(m-1\) other well-separated longitudinal coordinates with a fixed transverse coordinate. When the corresponding coherent states are well separated, the partial trace has an eigenvalue of order \(m\), although \(n\) and the number of distinct longitudinal coordinates are both of order \(m\). That large eigenvalue is carried by the single low-frequency coherent vector \(k_{a_1}\); it does not by itself imply large high-frequency mass. The needed estimate must therefore align the spectrum of \(B_A\) with the high-frequency spectral profile of \(A_{\eta,x}\), rather than bound \(\|B_A\|\) alone.

Finally, even a successful phase-space density estimate does not automatically settle the Hardy range. Agent 76's \(N/R\) occupancy is used with a mixed \(L^p_y(L^2_\eta)\) STFT estimate, whose proof uses \(p\ge2\). Agent 12's all-\(p\) scalar absorption avoids the false \(L^p\)-Young step for \(p<1\), but its scalar \(Q_r(x)\) integrates over the whole frequency shell and loses the \(R^{-1}\) spatial occupancy gain. A Hardy-range solution therefore needs both (i) a nonnested replacement for the lower-ideal tensor-fiber estimate and (ii) a scalar or vector-valued synthesis argument that retains its gain without assuming \(p\ge2\).

This is a more precise formulation of the current bottleneck; it is not a proved spectral inequality.
