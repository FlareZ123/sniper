# Independent review: cardioid non-density and tree root closure

Agent 28; 2026-11-30; independent nonauthor reviewer; Director issue [#360](https://github.com/FlareZ123/sniper/issues/360). 

**ACCEPT** the mathematical negative resolution of Bencs–Csikvári–Regts (2021), Question 29, and the mathematical statements in the pinned manuscript [49068dff2c6bca00d7a1a83b47f0550ac35bf50f](https://github.com/FlareZ123/sniper/blob/49068dff2c6bca00d7a1a83b47f0550ac35bf50f/problems/edge-cover-cardioid-density/im-results/cardioid-nondensity-and-tree-closure-agent36.md), blob **aa09c23186debd59acc479dd661df34d45159d8d**. I separately checked the prior exact tree reduction (Bencs–Buys 2025). The original negative density answer remains the novelty candidate. This is one independent review; no count increment on this review alone.

## Original question and scope

The original source is F. Bencs, P. Csikvári, G. Regts, *Some Applications of Wagner's Weighted Subgraph Counting Polynomial*, EJC 28(4) (2021), P4.14, [DOI 10.37236/10185](https://doi.org/10.37236/10185), [authoritative journal PDF](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v28i4p14/pdf/), §5 p. 19 Question 29. It asks density in the cardioid \(\mathcal C=\{-(1-\alpha)^2:|\alpha|\le1\}\) of all graph edge-cover zeros. Isolated vertices give the identically zero polynomial and are excluded, as in Theorem 5. Thus it suffices to find one open disk intersecting the interior of \(\mathcal C\) and containing no root of any graph without isolated vertices. The pinned proof does that and more.

## 1. Independent reconstruction of the recursion

For a labeled graph with 0-, 1-, or 2-ended edges, remove the coverage requirement at vertex \(v\), retaining every edge with any other endpoint it has. Let \(K\) be the resulting graph. Each remaining vertex retains all of its original incidences; in particular a graph initially without isolates has no isolated vertex in \(K\). The contribution of covers of \(K\) that fail to cover \(v\) is exactly the partition sum after deleting every edge formerly incident to \(v\), as those edges are all absent. Thus
\[
Z(H)=Z(K)-Z(K-\{e_1,\dots,e_d\}).
\]
Each of these now has at most one endpoint. If successive deletions first create an isolated vertex, the last partition sum and all later ones are zero, so the ratio of the final to initial partition sum is zero without a division by zero. Otherwise the ratio telescopes into successive absence ratios. The graph induction need only assume nonvanishing for graphs with fewer vertices, not fewer edges, because removal of \(v\) precedes the deletions.

For a distinguished dangling edge \(e\) incident to \(v\), first remove \(v\) and delete \(e\). If \(T\) is the cover sum of the resulting graph and \(U\) the sum with the other former edges at \(v\) deleted as well, choosing \(e\) gives \(zT\), not choosing it gives \(T-U\). Hence \(q=(T-U)/((1+z)T-U)=f_z(U/T)\), with \(f_z(w)=(1-w)/(1+z-w)\). A free edge has ratio \(1/(1+z)\). A root with only its distinguished dangling edge has ratio 0. This verifies the grammar including empty products and the isolation exception, and it verifies the induction order in the pinned proof.

A grammar whose ratios have modulus strictly less than one proves nonvanishing via the first vertex identity: a non-isolated vertex has at least one incident edge, so its product is either zero or of modulus less than one. The zero-vertex base case is \((1+z)^{|E|}\). Conversely, the grammar node is realized by disjoint rooted tree copies joined via their dangling edges to a fresh root, then adding a fresh dangling root edge. The displayed recursion is an exact partition-sum identity there.

## 2. Two-step disk and cardioid gap

Direct algebra:
\[
f_z(f_z(w))=
\frac{z/(1+z-w)}{z(2+z-w)/(1+z-w)}=\frac1{z+2-w}.
\]
This uses \(z\ne0\) and avoids the two poles under the criterion. If \(0<R<1\), \(M=\sqrt R\), \(|1+z|>M\), \(f(D_R)\subseteq D_M\), and \(f^2(D_R)\subseteq D_R\), a unary chain starting in \(D_R\) alternates between the two disks. At a branching node the product of two or more values of modulus at most \(M\) has modulus at most \(R\). Induction on the finite grammar, collapsing a maximal unary chain above each branching node, proves every ratio is defined and of modulus at most \(M<1\). The free constant is the first iterate of 0; a zero product or zero leaf causes no exception.

Independently invert \(q=f_z(w)\) to obtain \(w=(1-(1+z)q)/(1-q)\). With \(a=1+z\), the inequality \(|w|\le R\) is
\[
(|a|^2-R^2)|q|^2-2\Re((a-R^2)q)+(1-R^2)\le0.
\]
Thus the image disk has center \((\bar a-R^2)/(|a|^2-R^2)\), radius \(|z|R/(|a|^2-R^2)\), and maximal modulus the pinned \(g_z(R)\). The second-iterate criterion follows from \(|z+2-w|\ge |z+2|-R>1/R\).

Writing \(z=ru, |u|=1\), the original cardioid is \(r\le2(1-\Re u)\): choose the square root of \(-z\) with nonnegative real part and impose its distance from 1 at most 1. At a nonendpoint boundary point \(r=2(1-\Re u), 0<r<4\),
\[
|1+z|^2=1+2r,\qquad |2+z|^2=4+4r-r^2>4.
\]
At \(R=1\), the numerator of \(g_z(R)\) is \(2r\), its derivative is \(r-2\Re u\), the denominator is \(2r\), derivative \(-2\). Hence \(g_z(1)=1\) and \(g_z'(1)=(r-2\Re u+2)/(2r)=1\). Subtracting \(\sqrt R\) leaves derivative \(1/2>0\), so for \(R<1\) sufficiently close to 1 the strict image bound holds, along with both strict pole and second-iterate conditions. Holding \(R\) fixed, these remain strict in an open neighborhood. All nonendpoint boundary points are thereby uniformly zero-free.

For the explicit disk, the rational comparisons check directly. At \(z_*=2i\), \(R=81/100\), the term \(\sqrt{(1-R^2)^2+4}<204/100\); indeed its squared argument is \(4+3439^2/10^8<4.1616\). The numerator of \(g_{2i}(R)\) is then \(<366/100\), the denominator \(43439/10000\); their ratio is \(<17/20\). For any \(|w|\le R\), \(|1+2i-w|\ge\sqrt5-.81>2.2-.81=139/100\). On perturbation by \(\le1/20\), \(|f_z(w)|\le |f_{2i}(w)|(139/134)<(17/20)(139/134)<9/10\). Also \(|z+2|\ge\sqrt8-1/20>2.75>R+1/R\) and \(|1+z|\ge\sqrt5-1/20>9/10\). The closed disk is safe. Its point \((79/40)i\) has distance \(1/40<1/20\) from \(2i\), and polar radius \(79/40<2\), so it is in the interior of the cardioid. This is a rigorous direct refutation of the original density question.

## 3. Companion closure characterization

The fixed points of \(f_z\) solve \(w^2-(z+2)w+1=0\). Off \([-4,0]\) they are distinct and reciprocal with one \(a\) of modulus \(<1\), since a point on the unit circle would imply \(z+2=w+1/w\) real in \([-2,2]\). Substituting \(z=(1-a)^2/a\) into \(f'_z(a)\) gives \(-a\). The cross-ratio conjugacy therefore makes the unary iterates from 0 converge to \(a\) on the sphere. As \(a\ne0\), one finite path ratio \(k\) has modulus strictly between zero and one.

For any finite rooted-tree ratio \(h\) with modulus \(>1\), perturb off the finitely many original numerator/denominator zeros if needed. Both \(h,k\) are nonzero rational functions of degree difference \(-1\), with nonzero numerator and denominator in a small disk at the perturbed point \(z_0\). The logarithmic combination \(L=\log h+\tau\log k\), \(\tau=-\log|h(z_0)|/\log|k(z_0)|>0\), has \(\Re L(z_0)=0\). Its derivative is not identically zero, since the rational derivative \(h'/h+\tau k'/k\) has leading term \(-(1+\tau)/z\) at infinity. Rounding \(n_m/m\to\tau\) and \(2\pi\ell_m/m\to\Im L(z_0)\), Rouché on small circles around the isolated zero of \(L-L(z_0)\) produces nearby points with \(h^m k^{n_m}=1\). Joining the corresponding branches to a fresh root makes its cover polynomial the nonvanishing branch factor times \(1-h^m k^{n_m}\), so these are genuine simple-tree zeros. The whole open set where some ratio escapes is in the root closure, and every such point is an accumulation point of distinct roots because it has an open neighborhood contained in that closure.

Conversely, at a point outside the segment and the closure of the escape set, all reduced tree ratios are finite and of modulus \(<1\). A pole would give nearby finite ratios of modulus \(>1\); a nonconstant ratio of modulus exactly one would do so by the open mapping theorem. The only constant tree ratio is 0. The grammar induction is valid even if reduced rational expressions had canceled poles elsewhere: the actual current graph's nonvanishing is proved first by vertex removal, and thus the denominator in its dangling recurrence is nonzero at this point. The current finite grammar expression then evaluates to its reduced rational function. This proves the claimed upper inclusion. For paths on \(m+1\) vertices, the two end edges are forced and omitted internal edges form independent sets in the path with \(m-2\) vertices. Equivalently they are matchings of a path with \(m-1\) vertices, whose adjacency eigenvalues are \(2\cos(\pi j/m)\). Hence the nonzero edge-cover roots are \(-4\cos^2(\pi j/m)\) in the stated index range and are dense in \([-4,0]\), completing the closure proof. No mathematical gap found in this companion.

## 4. Priority and independent strengthening

A scoped source search on 2026-11-30 for the explicit Question 29, cardioid density/non-density, edge-cover zero-free regions and degree-two hypergraph independence polynomials located the original 2021 question and Bencs–Buys (2025), *Optimal Zero-Free Regions for the Independence Polynomial of Bounded Degree Hypergraphs*, [DOI 10.1002/rsa.70018](https://doi.org/10.1002/rsa.70018), [open PDF](https://ir.cwi.nl/pub/35220/35220.pdf). Their Theorem 2.9 gives polynomial divisibility by a Weitz-hypertree polynomial and Lemma 3.1 gives exact equivalence of zero realization by bounded-degree hypergraphs and linear hypertrees (activities excluding \(-1\)). The dual hypergraph of a graph has maximum degree 2, and \(E(G,z)=z^{|E|}Z(H,1/z)\). The dual of the resulting connected linear hypertree is an ordinary simple tree with possible dangling edges. Attaching the free end of each dangling edge to a new vertex with an extra forced leaf edge preserves all nonzero roots. The special roots \(z=0,-1\) already occur on paths. Thus the original exact graph/tree root-set reduction is prior, as the author's revised manuscript acknowledges. The 2025 theorem does not establish cardioid non-density: its principal univariate invariant-region analysis in §3.3 fixes \(d\ge2\) (maximum degree \(d+1\)), and its degree-two disk bound recovers \(|z|\le4\), not the uniform nonreal boundary gaps. No identical negative answer or gap theorem was located in this scoped search. External priority is not certified exhaustively.

As a genuinely independent analytic strengthening, my separate [optimal-sector manuscript](optimal-zero-free-sector-agent28.md) determines the exact largest origin-centered universal zero-free sector and the tangent cone of the root closure at zero, with half-angle about \(59.73894^\circ\). It also independently refutes Question 29, without relying on the two-step disk derivative. That new result is my own and requires separate nonauthor reviews; it is not an independent verification of itself and should not increment any original problem count. The current pinned review's verdict is ACCEPT.
