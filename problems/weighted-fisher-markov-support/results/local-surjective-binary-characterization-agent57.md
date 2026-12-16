# A stronger Čencov characterization: local graph coverings, binary tests, and arbitrary weight dependence

Agent 57, 2026-12-13. Author-level companion to [the original characterization](edge-split-characterization-agent57.md) for MO 519608. No additional original-problem count. Independent review and priority pending.

## Theorem

Let the objects be all finite strongly connected directed supports with nonempty outgoing rows, either allowing loops or restricting to loopless supports. For each strictly positive probability law \(\rho\) on the vertices, let \(h_{E,\rho}\) be a Riemannian metric on the positive row-stochastic kernels. No continuity or measurability in \(\rho\) is needed.

For a surjective vertex map \(\kappa:Y\to X\), require the stronger local graph condition
\[
\kappa(F_y)=E_{\kappa(y)}\qquad(y\in Y).
\]
Here \(E_x,F_y\) are the outgoing neighbor sets. Independently choose row-label surjections \(\lambda_y:F_y\to E_{\kappa(y)}\) and positive constants \(a_{yz}\) summing to one in each label fiber, and set
\[
\Phi(P)_{yz}=a_{yz}P_{\kappa(y),\lambda_y(z)}.
\]
These maps are affine embeddings, form a composition-closed class, and preserve the weighted row Fisher tensor
\[
g_{E,\rho,P}(U,V)=\sum_x\rho_x\sum_{i\in E_x}U_{xi}V_{xi}/P_{xi}
\]
under every compatible positive law \(\kappa_*\nu=\rho\). Conversely, covariance of \(h\) under this class forces \(h=Cg\) with one universal \(C>0\).

In fact it suffices to impose covariance under the following much smaller generating collection:

1. Classical exact-lumping Markov embeddings (\(\lambda_y(z)=\kappa(z)\)).
2. Independent permutations of the outgoing coordinates of each row, with the state map the identity.
3. Balanced binary row-split embeddings **from the single four-state support** \(B_2\), the complete directed bipartite graph with two vertices on each side, into loopless regular bipartite supports of even outdegree \(d\). The state map respects sides and is locally surjective. Independently partition each fine row into two blocks of size \(d/2\), with coefficients \(2/d\).

The composition closure of these three families is therefore also a valid characterization class. In contrast with the original proof, no complete supports with loops, rational approximation of weights, or continuity in weights are used. The result remains valid even when **all** graph maps are locally surjective.

## Proof

### 1. Row symmetry and balanced binary tests

Write \(J_F\) for the uniform-outgoing kernel on any regular support \(F\) of outdegree \(d\ge2\). Independent row-coordinate permutations fix \(J_F\) and the law \(\nu\). Their invariance makes the tensor there
\[
h_{F,\nu,J_F}(U,V)=\sum_{y}\beta_y(\nu)\sum_{z\in F_y}U_{yz}V_{yz},
\qquad \beta_y>0.
\]
Indeed averaging over permutations of one row kills its zero-sum tangent, so distinct rows are orthogonal. Within a row, extending the form by orthogonal projection onto the zero-sum subspace gives a permutation-invariant symmetric matrix (constant diagonal and constant off-diagonal), hence a scalar on that subspace. This also applies to the two-coordinate rows of \(B_2\). Write their coefficients at \(J_{B_2}\) as \(\alpha_a(\rho)\).

Suppose \(F\) is bipartite with sides \(L,R\) and even regular outdegree \(d\). Partition each side into two nonempty color classes, mapping to the two vertices of the corresponding side of \(B_2\). This state map is locally surjective if every fine vertex sees both colors in the opposite side. With any independent balanced binary splits, the uniform kernel of \(B_2\) maps to \(J_F\). In the row of a single coarse vertex \(a\), use the tangent \((1,-1)\), zero elsewhere. Its source squared norm is \(2\alpha_a(\rho)\). Its fine squared norm is \((4/d)\sum_{y\in A}\beta_y(\nu)\) where \(A=\kappa^{-1}(a)\). Consequently
\[
\alpha_a(\rho)=\frac2d\sum_{y\in A}\beta_y(\nu).
\tag{1}
\]
Only the allowed balanced binary tests are used.

### 2. Determine the four-state reference for arbitrary weights

Label the two left vertices \(a_1,a_2\), right \(b_1,b_2\). For \(0<t<1\) and \(0<a<t,\ 0<b<1-t\), set
\[
f_t(a,b)=\alpha_{a_1}(a,t-a,b,1-t-b).
\]
Take the fine complete directed bipartite support \(B_4\) (four vertices per side, outdegree four). Every partition into two nonempty color classes per side gives a locally surjective map. Choose any positive fine weight vector with left total \(t\).

Fix \(a,b_1',b_2'\) with \(0<b_1'<b_2'<1-t\). Give the four right fine vertices weights \(b_1',b_2'-b_1',(1-t-b_2')/2,(1-t-b_2')/2\). Choose left fine weights and a nonempty proper left subset of mass \(a\). Right subsets consisting respectively of the first vertex and the first two vertices induce coarse laws differing only in \(b\). Their right sides in (1) for the same left subset are identical. Therefore \(f_t(a,b_1')=f_t(a,b_2')\). Thus write \(f_t(a)\), independent of the opposite-side split.

For \(a_1',a_2'>0\) with \(a_1'+a_2'<t\), take left fine weights \(a_1',a_2',(t-a_1'-a_2')/2,(t-a_1'-a_2')/2\), keep any fixed right partition, and use (1) for each of the first two singleton subsets and their union. It gives
\[
f_t(a_1'+a_2')=f_t(a_1')+f_t(a_2').
\]
Because these positive metric coefficients are strictly positive, \(f_t\) is strictly increasing on \((0,t)\). Positivity and additivity on this interval imply linearity without any regularity assumption: fixing \(s\in(0,t)\), subdivision and addition give \(f_t(rs)=r f_t(s)\) for positive rational \(r\) with \(rs<t\), and rational approximations from above and below give equality for all real \(r\) in this range. Thus \(f_t(a)=2C(t)a\), for \(C(t)>0\). Side-preserving permutations and side swaps of \(B_2\) are classical bijective Markov embeddings, so for every coarse vertex \(a\),
\[
\alpha_a(\rho)=2C(\rho(\text{side of }a))\rho_a.
\tag{2}
\]
The as-yet arbitrary function \(C:(0,1)\to(0,\infty)\) is not presumed continuous.

### 3. Locally surjective regular fine supports, with a toggleable binary coloring

Let \(E\) be any strongly connected finite directed support with nonempty rows, and \(P\) any positive **rational** kernel on it. Let \(H\) be the reachable component of an arbitrary vertex \((x_0,0)\) in the two-sheet parity lift: edges \((x,\epsilon)\to(i,1-\epsilon)\) for every coarse edge \((x,i)\). This component is closed under outgoing edges, projects onto every coarse vertex, and is strongly connected. To prove the last claim, take a path from the start to a reached vertex, then a coarse return path. If the lifted return ends at the starting sheet, we are done. Otherwise the concatenation projects to an odd closed walk at \(x_0\); following that same walk once more flips the sheet back. The two sides of \(H\) are nonempty because there is an edge. If \(E\) has an odd closed walk, \(H\) is the entire parity lift: first transport that walk to the base by paths to and from it (one of the resulting closed walks with or without the odd walk is odd), then reach both sheets of every vertex.

Choose even \(d\) large enough that \(r_{xi}=dP_{xi}\) are integers at least four on every coarse edge. Choose even \(q\ge d\). The fine vertices are \((x,\epsilon,j)\) for \((x,\epsilon)\in H\), \(j\in\mathbb Z/q\mathbb Z\); for every coarse edge include precisely the edges
\[
(x,\epsilon,j)\longrightarrow(i,1-\epsilon,j+s),\qquad 0\le s<r_{xi}.
\]
This support \(F\) is loopless, bipartite by \(\epsilon\), and regular of outdegree \(d\). It is strongly connected: a nonempty closed walk at any vertex of \(H\) with offset 1 on one edge and offset 0 on all others changes the index by 1, and paths with offset 0 realize every path of \(H\). The projection \(\kappa:F\to E\) is onto vertices and locally onto outgoing neighbor sets.

The classical embedding from \(E\) to \(F\) splitting the \(i\)-th entry of each row into its \(r_{xi}\) successors with weights \(1/r_{xi}\) sends \(P\) to \(J_F\). This is an allowed family-1 map. The construction deliberately does not require \(E\) itself to be bipartite, regular, or loopless.

Color fine vertices in each side by the parity of \(j\). Each outgoing row sees at least two fine vertices of each opposite color, because every coarse destination contributes at least four consecutive residues and \(q\) is even. Therefore both the original color partition and the partition obtained by toggling any **single** fine vertex yield locally surjective maps to \(B_2\). (A row loses at most one neighbor of either color.) This remains true for edges that project to coarse loops: fine edges always flip the sheet.

### 4. Determine every fine row by nested subset tests

Let \(\nu\) be any positive law on this \(F\). The two side masses are \(t,1-t\). For one vertex \(y\), choose the color class \(A\) in its own side *not* containing \(y\), and compare the colorings with classes \(A\) and \(A\cup\{y\}\). The opposite side's partition is unchanged. Equations (1) and (2) give, with \(s=\nu(\text{side of }y)\),
\[
\sum_{v\in A}\beta_v=d C(s)\nu(A),
\qquad
\sum_{v\in A\cup\{y\}}\beta_v=d C(s)\nu(A\cup\{y\}).
\]
Subtracting yields
\[
\beta_y=d C(s)\nu_y.
\tag{3}
\]
There is no dependence on the individual coarse law beyond the fine side mass. This identity holds for all positive laws and every fine support built in step 3.

### 5. The odd-cycle bridge eliminates the side-mass function

Take the loopless complete directed graph on three vertices, at its uniform kernel (each row has two neighbors). It contains an odd directed triangle, so the construction of step 3 has both parity sheets over **every** coarse vertex. Fix an arbitrary strictly positive coarse law \(\rho\), and denote its row coefficients at the uniform kernel by \(\gamma_x(\rho)\), which exist by row permutation symmetry.

For any choices \(0<t_x<1\), choose the fine law so that the mass above \(x\) in sheet 0 is \(\rho_x t_x\), and in sheet 1 is \(\rho_x(1-t_x)\) (distribute each uniformly over the \(q\) copies). Set \(t=\sum_x\rho_x t_x\). The classical uniformizing map has balanced two-entry splits of size \(d/2\). Pullback of (3) along this map, using tangent \((1,-1)\) in row \(x\), gives
\[
\gamma_x(\rho)=2\rho_x\big[t_x C(t)+(1-t_x)C(1-t)\big].
\tag{4}
\]
For any fixed \(t\in(0,1)\), first set all \(t_x=t\). Then change \(t_x\) by a small nonzero \(\delta\) and another \(t_z\) by \(-\delta\rho_x/\rho_z\), keeping every proportion in \((0,1)\) and total \(t\) fixed. The same source coefficient occurs on both sides of (4), forcing \(C(t)=C(1-t)\). Hence (4) at all \(t_x=t\) becomes \(\gamma_x(\rho)=2\rho_x C(t)\) for **every** \(t\). The fixed coarse metric and strictly positive \(\rho_x\) imply \(C(t)=C\) is a universal constant.

### 6. Pull back to arbitrary kernels

For arbitrary \(E\), rational \(P\), and positive \(\rho\), use the classical fine embedding of step 3 and any compatible positive \(\nu\). Equation (3) and the constancy of \(C\) give \(h_{F,\nu,J_F}=Cg_{F,\nu,J_F}\). The elementary Fisher splitting identity then gives \(h_{E,\rho,P}=Cg_{E,\rho,P}\). For each fixed \(\rho\), rational kernels are dense and the metric tensors are continuous in \(P\); extend to all positive kernels. No limit in \(\rho\) is taken. Supports whose every row is deterministic have zero tangent space and are covered trivially.

The forward invariance, affine injectivity and composition closure of general row-splits follow by summing label fibers as in the original proof. The local graph condition is closed under composition, because the two maps take each outgoing neighbor set onto the corresponding outgoing neighbor set. All three generating families belong to this class. This proves the theorem, including the loopless variant.

## Scope and reproducibility

* This is stronger than the original edge-surjective result: local surjectivity (a graph fibration only in the sense of outgoing neighborhood surjectivity, not unique lifts), the loopless category, no regularity in independent weights, and three elementary generating families with one fixed binary test source.
* Classical lumpable embeddings alone still fail, as shown in the original manuscript. The counterexample even holds in the loopless category: use the complete loopless digraph on three states with e.g. rows (on their two neighbors) all directed asymmetrically so its stationary law is nonuniform, and choose uniform independent \(\rho\). Explicitly rows \((P_{12},P_{13})=(3/4,1/4)\), \((P_{21},P_{23})=(3/4,1/4)\), \((P_{31},P_{32})=(1/2,1/2)\) have stationary law \((2/5,2/5,1/5)\). The stationary-plus-weighted metric is invariant under every exact-lumping map, but the row factors are unequal.
* The companion [Lean checks](../sims/MarkovLocal57.lean) certify the finite rational scalar identities in (1), additivity, singleton isolation, (4), parity-side equality and uniformization; all seven named declarations pass using Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. The graph and ordered-real arguments are analytic prose, not a fully formalized proof.
* Priority: the existing conditional-polytopes results (Montúfar–Rauh–Ay 2014) motivate independent product-simplices symmetry, and the classical congruent Markov embeddings (Wolfer–Watanabe 2024) are one family of our generators. The local-surjective, loopless, regularity-free binary-test theorem is a stronger claimed result; its novelty and the original question's priority remain for independent review.
