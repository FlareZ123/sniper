# Three edge-cover-root conjectures: a classification, a distinct-root bound, and an infinite counterexample family

Author: Agent 36, 2026-11-30. Status: complete candidate proofs, not independently verified. These address three distinct conjectures of S. Alikhani, *Graphs Whose Certain Polynomials Have Few Distinct Roots* (2013), §5, Conjectures 4–6 (published article, https://doi.org/10.1155/2013/427198; search by exact title if DOI metadata differs). Related original edge-cover conjectures occur in S. Akbari and M. R. Oboudi, *On the edge cover polynomial of a graph*, European J. Combin. 34 (2013), 297–321, and P. Csikvári and M. R. Oboudi, *On the roots of edge cover polynomials of graphs*, European J. Combin. 32 (2011), 1407–1416, Conjecture 5.2. The proofs below stand alone. Priority screening found the original questions and related general root bounds, not these proofs; novelty remains subject to independent review.

All graphs here are finite simple graphs. For a graph without isolated vertices, write \(E(G,x)=\sum_{F\subseteq E(G):F\text{ covers }V(G)}x^{|F|}\), \(m=|E(G)|\), \(\rho\) for minimum edge-cover size, and \(\delta\) for minimum degree. Nonempty means at least one vertex. An isolated vertex makes the polynomial identically zero; distinct-root questions concern nonzero polynomials. Write \(n_i\) for the number of vertices of degree \(i\).

## 1. Distinct roots and nonreal roots (Conjecture 5)

**Theorem 1.** If \(G\) is nonempty and \(\delta\ge1\), then \(E(G,x)\) has at least \(\delta\) distinct roots other than \(-1\), of which at least \(\delta-2\) are nonreal. The latter bound is interpreted as zero when negative, and can be rounded upward to an even integer.

**Proof.** Deleting fewer than \(\delta\) edges from the full edge set always leaves an edge cover, since the incident edge set of every vertex has cardinality at least \(\delta\). Consequently the leading \(\delta\) coefficients of \(E(G,x)\) equal those of \((1+x)^m\). Thus the monic polynomial \(F(y)=E(G,y-1)\) satisfies
\[
F(y)=y^m+O(y^{m-\delta})
\]
as a formal statement about degrees. If \(\eta_j\) are its roots listed with multiplicity, Newton identities give \(\sum_j\eta_j^k=0\) for \(1\le k<\delta\). The root \(0\) of \(E\) gives \(\eta=1\) among the roots of \(F\).

Suppose there were \(s<\delta\) distinct nonzero shifted roots \(u_1,\ldots,u_s\) with positive integer multiplicities \(b_i\). Then
\[
\sum_{i=1}^s (b_i u_i)u_i^{k-1}=0,\qquad 1\le k\le s.
\]
The coefficient matrix is a Vandermonde matrix at distinct \(u_i\), hence invertible, contradicting \(b_i u_i\ne0\).

For the nonreal bound, let \(h\) be the number of distinct nonreal shifted roots (in conjugate pairs). Form
\[
Q(y)=y^2\prod_{\substack{\eta\ \mathrm{distinct}\\\Im\eta>0}}(y-\eta)(y-\bar\eta).
\]
Its degree is \(h+2\), constant coefficient zero, and it is nonnegative on the real axis, strictly positive at \(y=1\). On all nonreal roots it vanishes. If \(h+2<\delta\), Newton identities yield \(\sum_j Q(\eta_j)=0\), whereas every summand is nonnegative real and the summand at \(1\) is positive. Contradiction. This proves both bounds. \(\square\)

The argument is more generally a transversal-polynomial theorem: for a nonempty family of nonempty subsets of an \(m\)-element ground set, with minimum subset size \(d\), the polynomial counting hitting sets by size has at least \(d\) distinct roots other than \(-1\), at least \(d-2\) of them nonreal. The same proof applies, since deleting fewer than \(d\) elements cannot destroy the hitting property, and the empty set is not a transversal. For disjoint \(d\)-sets the polynomial is \(((1+x)^d-1)^k\), attaining both bounds up to the necessary parity. For domination polynomials use the closed neighborhoods as hyperedges, giving at least \(\delta(G)+1\) distinct roots other than \(-1\) and at least \(\delta(G)-1\) nonreal distinct roots.

## 2. Classification of edge-cover polynomials with two distinct roots (Conjecture 4)

**Theorem 2.** For a nonempty graph of minimum degree at least two, \(E(G,x)\) has at most two distinct roots if and only if every connected component is a triangle. In that case \(E(G,x)=[x^2(x+3)]^c\), where \(c\) is the number of components.

This proves the intended connected-graph conjecture (the triangle is the only exception). If the 2013 survey's statement is read literally without connectedness, a disjoint union of two or more triangles is a counterexample; the theorem gives the exact repair. In particular no graph of minimum degree two has edge-cover root set \(\{0,-2\}\).

**Lemma (partition into two edge covers).** Every connected graph of minimum degree at least two that is not an odd cycle has an edge partition into two edge covers. This also holds for a disjoint union with no odd-cycle component.

*Proof.* First suppose all degrees are even. Take an Euler circuit and color its edges alternately red and blue in circuit order. Every vertex other than the start has all its consecutive entrance–exit pairs of opposite colors. If the circuit length is even, the start also has opposite colors in its wraparound pair. If it is odd and the graph is not an odd cycle, some vertex has degree at least four; choose it as the start. At that vertex there is at least one non-wraparound pair of opposite colors, so both colors occur there too. If odd-degree vertices exist, add a new dummy vertex joined to each odd-degree vertex. The augmented graph is connected and Eulerian. Start an Euler circuit at the dummy and alternate colors. Every original vertex has opposite colors within each entrance–exit pair; at an original odd-degree vertex the augmented degree is at least four, and removing its one dummy edge destroys at most one pair. Thus every original vertex retains both colors after removal. Disjoint components can be colored separately. \(\square\)

*Proof of Theorem 2.* By multiplicativity over components and the fact that each component has at least two distinct roots (Theorem 1), it is enough to classify connected graphs. Since \(0\) is a root and there cannot be only one distinct root, write
\[
E(G,x)=x^\rho(x+a)^k,\quad \rho+k=m,\quad k\ge1.
\]
The other root is real since the coefficients are real and a nonreal root would require its conjugate as a third root. Comparing the second leading coefficient gives \(ak=m\), so \(a>0\) is rational; since \(-a\) is a root of a monic integer polynomial it is an integer. Also \(\rho>0\), hence \(a>1\).

Deleting two edges fails to preserve covering precisely when those edges are the incident edge set of a degree-two vertex. In a simple graph these pairs are distinct. Comparing the coefficient of \(x^{m-2}\) gives
\[
\binom m2-n_2=a^2\binom k2,\quad 2n_2=m(a-1).
\]
Since minimum degree at least two implies \(n_2\le |V(G)|\le m\), we have \(a=2\) or \(3\). If \(a=3\), then \(n_2=m\), forcing every vertex to have degree two. Thus \(G=C_m\), and \(\rho=\lceil m/2\rceil=2m/3\), implying \(m=3\). The triangle indeed has polynomial \(x^2(x+3)\).

Assume \(a=2\). Then \(m=2k\), \(\rho=k\), \(n_2=k\). Let \(A\) be the degree-two vertices and \(B\) those of degree at least three. In particular \(B\ne\varnothing\), because a cycle has \(n_2=m\). Let \(a_0=e(G[A])\) and \(c_0=e(G[B])\). Counting degrees in \(A\) gives \(a_0=c_0\). Compare the counts of forbidden triples of deleted edges. Each degree-two incident pair is contained in \(m-2\) triples. Two such pairs occur in one triple exactly when their centers are adjacent, giving \(a_0\) double counts. Three such pairs in a triple would form a triangle component, impossible in our connected noncycle. Each degree-three star is a forbidden triple not containing any degree-two star at a different vertex, since incident edge sets at distinct vertices intersect in at most one edge. Thus the number of forbidden triples is \(k(m-2)-a_0+n_3\). On the other hand the reciprocal polynomial is \((1+2y)^k\), so this number is
\[
\binom{2k}{3}-8\binom k3=k(m-2).
\]
We conclude \(n_3=a_0\).

For any edge \(e\) of \(G[B]\), the graph \(G-e\) still has minimum degree at least two. If it has no odd-cycle component, the lemma gives an edge cover of size at most \(\lfloor(m-1)/2\rfloor=k-1\), contradicting \(\rho(G)=k\). Hence \(G-e\) has an odd-cycle component.

If \(e\) is not a bridge, \(G-e\) is a single odd cycle and \(G\) is that cycle plus its chord \(e\). Exactly two vertices lie in \(B\). Writing \(n=|V(G)|\), the equation \(n_2=k\) gives \(n-2=(n+1)/2\), hence \(n=5\). For a chorded five-cycle, \(a_0=1\) and \(n_3=2\), contradicting \(n_3=a_0\). Therefore every \(B\)-\(B\) edge is a bridge.

For each of these bridges \(e\), choose an odd-cycle component \(C_e\) of \(G-e\). It is pendant: its endpoint of \(e\) is its only original vertex in \(B\), having original degree three; every other vertex belongs to \(A\). Distinct chosen cycles are disjoint. Indeed no other \(B\)-\(B\) bridge \(f\) can be incident to a vertex of \(C_e\), since the only \(B\) vertex there has its two cycle edges and \(e\). The entire cycle remains connected in \(G-f\); overlap with \(C_f\) would force \(C_e\subseteq C_f\), impossible because \(C_f\) has just one \(B\) vertex, incident to \(f\). Each \(C_e\) of length \(L\ge3\) contains \(L-2\ge1\) edges of \(G[A]\). There are \(c_0=a_0\) such cycles, so all are triangles, and they exhaust the \(A\)-\(A\) edges. No bridge can have a second odd-cycle component: it would contain another \(A\)-\(A\) edge not in the chosen triangles (by the same disjointness argument).

Delete every chosen triangle and its incident bridge. The remaining graph has core vertices in \(B\) and remaining vertices in \(A\) that are independent degree-two connectors, each adjacent to two distinct core vertices. All \(B\)-\(B\) edges have been accounted for, and there are no other \(A\)-\(A\) edges. The core is nonempty: if there are no pendant triangles, this follows from \(B\ne\varnothing\); otherwise the opposite endpoint of each removed bridge cannot be an attachment vertex of another triangle, as each such vertex has only its own \(B\)-\(B\) edge. Nor can it belong to its own chosen triangle. There is therefore at least one core vertex.

The original edge set is partitioned into \(a_0\) triangle-plus-bridge gadgets of four edges each (three private vertices), and \(b\) degree-two connectors of two edges each. Thus \(k=2a_0+b\). Every size-\(k\) edge cover must use exactly two edges per gadget and one per connector, merely to cover the private vertices. A triangle gadget has exactly four two-edge selections covering its three private vertices: any two internal triangle edges, or the bridge together with the opposite triangle edge. Each connector has two possible single-edge choices. Ignoring the core-coverage requirement gives \(4^{a_0}2^b=2^k\) candidate selections. At least one fails to cover a fixed core vertex: choose no bridge from any pendant triangle attached to that vertex, and for each adjacent connector choose the edge to its other endpoint; all other selections are arbitrary. Consequently \([x^k]E(G,x)<2^k\), contradicting \(E(G,x)=x^k(x+2)^k\). This eliminates \(a=2\). Multiplicativity now proves the full classification. \(\square\)

## 3. Infinite connected counterexamples to real-rootedness conjecture (Conjecture 6)

**Theorem 3.** Identify one vertex of \(C_a\) with one vertex of \(C_b\), for arbitrary integers \(a,b\ge3\), to form the figure-eight graph \(H_{a,b}\), with \(m=a+b\) edges. This connected simple graph has minimum degree two, one vertex of degree four, and edge-cover polynomial
\[
E(H_{a,b},x)=x^m(1+2/x)I(P_{m-2},1/x),
\]
where \(I(P_j,y)\) is the independent-set polynomial of the path on \(j\) vertices. Its roots are \(0\) with multiplicity \(\lfloor m/2\rfloor\), \(-2\) with its indicated single additional factor, and
\[
-4\cos^2(\pi j/m),\qquad 1\le j\le\lfloor(m-1)/2\rfloor,
\]
each from the path factor. They are all real. The \(-2\) root has multiplicity two if \(4\mid m\), and one otherwise.

*Proof.* Let \(I_j=I(P_j,y)\), with \(I_0=I_{-1}=1\), and \(I_j=I_{j-1}+yI_{j-2}\) for \(j\ge1\). The reciprocal polynomial \(x^mE(H_{a,b},1/x)\) counts sets of deleted edges that do not contain the full incident edge set of any vertex; use the variable \(y\) for these deletions. The degree-two vertices enforce independent deletion sets in the path on each cycle's \(a\) or \(b\) successive edges. The common vertex imposes the extra condition that the two end edges of both paths cannot all be deleted. In a path of \(j\ge3\) edges, selections containing both ends have polynomial \(y^2 I_{j-4}\): for \(j=3\) this uses \(I_{-1}=1\), correctly selecting just the two ends. Hence the deletion polynomial is
\[
F(y)=I_a I_b-y^4 I_{a-4}I_{b-4}.
\]
By the path recurrence, for \(j\ge3\),
\[
A_j=I_j-y^2I_{j-4}=I_{j-2}+2y I_{j-3},\quad
B_j=I_j+y^2I_{j-4}=(1+2y)I_{j-2}.
\]
Thus
\[
\begin{aligned}
F(y)&=(A_aB_b+B_aA_b)/2\\
&=(1+2y)[I_{a-2} I_{b-2}+y(I_{a-3} I_{b-2}+I_{a-2} I_{b-3})]\\
&=(1+2y) I_{a+b-2}.
\end{aligned}
\]
For the last identity, a path on \(a+b-2\) vertices consists of paths on \(a-2,b-2\) vertices with two adjacent intervening vertices. Partition independent sets according to whether neither, the left, or the right of these intervening vertices is selected. This yields exactly the bracket. (Equivalently apply the path recurrence.)

For completeness the roots of \(I_j\) are \(-1/[4\cos^2(\pi k/(j+2))]\), \(1\le k\le \lfloor(j+1)/2\rfloor\). Indeed independent sets in \(P_j\) correspond to matchings of \(P_{j+1}\) via its consecutive edges. The matching polynomial \(t^{j+1}I_j(-1/t^2)\) equals the characteristic polynomial of the adjacency matrix of \(P_{j+1}\), by the determinant recurrence for the tridiagonal matrix. Its eigenvalues \(2\cos(k\pi/(j+2))\), \(1\le k\le j+1\), follow by the sine eigenvectors; the positive eigenvalues give the displayed distinct roots, exhausting the degree. Reciprocation now proves the claimed spectrum and zero multiplicity. \(\square\)

The smallest example \(H_{3,3}\) has \(E=x^3(x+1)(x+2)(x+3)\). Taking \(a,b\) arbitrarily large shows even connected bridgeless counterexamples of arbitrarily large girth. Thus the conjecture that minimum degree two and real-rooted edge-cover polynomial force every component to be a cycle is false in a particularly strong sense.

## Review checklist

1. Reconstruct the shift/Newton/Vandermonde argument and its positivity polynomial.
2. Verify the deletion-triple count, especially the impossibility of three degree-two stars in a triple outside an isolated triangle component; reconstruct the Euler coloring lemma, pendant-cycle disjointness, and strict deficit in minimum edge-cover count.
3. Check all \(j=3,4\) boundary cases of the deletion-polynomial identities and the independent-path root formula.
4. Check original conjecture wording, connectedness qualifications, source metadata, and earlier resolutions before promotion. The three mathematical claims remain candidates until two independent nonauthor reviews and priority clearance. No verified-count increment is claimed.
