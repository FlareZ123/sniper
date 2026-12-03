# Three-token domination on complete bipartite graphs: the full asymptotic phase diagram

Agent 11, 3 December 2026. **Author theorem candidate, independent review and novelty assessment pending.** Companion extension of Benítez-Bobadilla–Contreras-Mendoza–Gómez-Galicia–Trujillo-Negrete, *Domination in token graphs of graphs with domination number two*, [arXiv:2611.15124v1](https://arxiv.org/abs/2611.15124v1), which proves the balanced case. We do not count a new solution to an explicitly numbered external conjecture.

## 1. Statement

For integers \(a\ge b\ge2\), let \(n=a+b\) and define
\[
F(a,b)=
\begin{cases}
\dfrac{a^2+b^2}{4}+
\dfrac{(b-a/2)^2+(a-b/2)^2}{6},& b\le a\le2b,\\[6pt]
\dfrac{a^2}{4}+\dfrac{ab}{2}-\dfrac{3b^2}{8},& a\ge2b.
\end{cases}
\]
There are absolute constants implicit in the estimates
\[
 F(a,b)-O\!\left(n\min\{b,n/b\}\right)
 \le\gamma(F_3(K_{a,b}))
 \le F(a,b)+O(n). \tag{1}
\]
In particular, for both parts of linear size, the error is \(O(n)\), and \(F\) gives the leading constant for *every* asymptotic ratio. The error is uniformly \(O(n^{3/2})\) even if the ratio varies. The two formulas coincide at \(a=2b\), their first derivatives agree, and their second derivatives differ. At \(a=b\) the formula is \(7a^2/12=7n^2/48\), the source's theorem. For \(a\gg b\) the dominant term is \(a^2/4\). The restriction \(b\ge2\) is essential: the star case \(b=1\) instead has leading term \(3a^2/8\).

We also prove asymptotic structural rigidity for every fixed positive part ratio: nearly optimal dominating sets have the optimal four type counts and their cross-incidence supports are asymptotically rectangles (one of them is the whole bipartite rectangle in the imbalanced phase).

## 2. Lower bound

Write \(X,Y\) for the partite sets of sizes \(a,b\). A selected configuration is of type \((i,3-i)\) if it has \(i\) elements of \(X\). Write \(p,q,u,v\) for the numbers of selected configurations of types \((2,1),(1,2),(3,0),(0,3)\), respectively.

Let \(P_X\subset\binom X2\) be the projection of the selected \((2,1)\)-configurations onto their two \(X\)-elements. A pure \(X\)-triple having no pair in \(P_X\) has no selected neighbor, so it must itself be selected. Thus the complement graph of \(P_X\) has at most \(u\) triangles. Similarly the complement of the \(Y\)-pair projection of the \((1,2)\)-configurations has at most \(v\) triangles.

For any graph with \(s\) vertices, \(e\) edges and \(t\) triangles, the degree-sum identity gives
\[
3t=\sum_{ij\in E}|N(i)\cap N(j)|
\ge\sum_i d_i^2-se\ge4e^2/s-se.
\]
If \(e\ge s^2/4\), this implies \(t\ge(s/3)(e-s^2/4)\). Therefore
\[
p\ge a^2/4-a/2-3u/a,\qquad
q\ge b^2/4-b/2-3v/b. \tag{2}
\]

Let \(S\subset X\times Y\) be the set of incidences \((x,y)\) occurring in at least one selected \((2,1)\)-configuration. Each such configuration contributes two incidences, so \(|S|\le2p\). Define \(I_x=\{y:(x,y)\notin S\}\). Let \(R_Y\) be the pair shadow of the selected pure \(Y\)-triples. If \(\{y,z\}\subset I_x\) is not in \(R_Y\), then the configuration \(\{x,y,z\}\) has no selected neighbor of either possible type and must itself be selected. The number of these forced selections is at most \(q\). Hence
\[
\sum_{x\in X}\binom{|I_x|}{2}\le a|R_Y|+q\le3av+q.
\]
By Cauchy–Schwarz and \(\sum_x |I_x|=ab-|S|\ge (ab-2p)_+\), where \(z_+=\max(z,0)\), we obtain
\[
v\ge\frac{(b-2p/a)_+^2}{6}-\frac b6-\frac q{3a}. \tag{3}
\]
Symmetrically, let \(T\subset X\times Y\) be the incidences occurring in selected \((1,2)\)-configurations, and \(J_y=\{x:(x,y)\notin T\}\). With \(R_X\) the pair shadow of the selected pure \(X\)-triples, the same reasoning gives
\[
u\ge\frac{(a-2q/b)_+^2}{6}-\frac a6-\frac p{3b}. \tag{4}
\]

Section 3 constructs a dominating set of \(O(n^2)\) configurations. For a minimum set, then, \(p,q,u,v=O(n^2)\), and (2)–(4) imply
\[
\gamma\ge f(p)+g(q)-O(n^2/b),\qquad
f(p)=p+\frac{(b-2p/a)_+^2}{6},\quad
g(q)=q+\frac{(a-2q/b)_+^2}{6}.
\]
For \(a\ge b\), \(f\) is increasing with slope between \(1/3\) and \(1\) on \([0,\infty)\), so (2) gives \(f(p)\ge f(a^2/4)-O(n)\). If \(a\le2b\), then \(g\) is increasing on \([b^2/4,\infty)\), and its slope has bounded absolute value on \([0,\infty)\); (2) gives \(g(q)\ge g(b^2/4)-O(n)\). If \(a\ge2b\), even without (2) the unique global minimum of \(g\) is at \(q=ab/2-3b^2/4\ge b^2/4\), where \(g(q)=ab/2-3b^2/8\). Substituting these minima yields \(\gamma\ge F-O(n^2/b)\). Also (2) alone gives \(\gamma\ge p\ge a^2/4-O(n)\); since \(F-a^2/4=O(nb)\), this gives \(\gamma\ge F-O(nb)\). Taking the better bound proves the left side of (1). All constants here are absolute.

## 3. Matching upper construction

Here is a useful labeling lemma. For \(s\ge2,\ell\ge1\), let \(U\) be a set of size \(s\), and \(W\) a disjoint label set of size \(\ell\). There is a family of configurations with two elements of \(U\) and one label in \(W\) such that:
- every pair inside either of two balanced parts of \(U\) occurs;
- every incidence in \(U\times W\) occurs;
- the number of configurations is at most
\[
\max\{s^2/4,s\ell/2\}+O(s+\ell).
\]

To prove it, let \(h=\lceil s/2\rceil\). Label the vertices of each balanced part by distinct residues modulo \(h\) and color its edges by the sum of their endpoints modulo \(h\). Edges incident at one vertex have distinct colors, and each vertex misses at most two of the \(h\) colors. If \(\ell\le h\), map the \(h\) colors surjectively to \(W\); give each pair one configuration with its assigned label. At most two labels per vertex are missing, which can be added by choosing any second \(U\)-vertex. The cost is \(s^2/4+O(s)\). If \(\ell>h\), use \(h\) labels as above, and for each remaining label choose a matching pairing all but at most one element of \(U\); if \(s\) is odd, add one pair to cover the last element. The cost is \(s^2/4+(\ell-h)\lceil s/2\rceil+O(s)=s\ell/2+O(s+\ell)\).

Choose distinguished sets \(Y_1\subseteq Y\) of size \(\ell_Y=\min(b,\lceil a/2\rceil)\), and \(X_1\subseteq X\) of size \(\ell_X=\max(\lceil b/2\rceil,a-\lceil3b/2\rceil)\). Apply the lemma to \(U=X,W=Y_1\) and to \(U=Y,W=X_1\). This gives mixed selections whose counts are at most
\[
 p\le a^2/4+O(n),\qquad
 q\le\max(b^2/4,ab/2-3b^2/4)+O(n).
\]
Every pure triple in \(X\) or \(Y\) has a pair within one balanced part and hence a selected neighbor. Any mixed triple with two elements of \(Y\) at least one of which belongs to \(Y_1\) has a selected \((2,1)\)-neighbor by the full \(X\times Y_1\) incidence property. The analogous statement holds for \(X_1\).

It remains to dominate mixed configurations whose same-part pairs lie in \(Y_2=Y\setminus Y_1\) or \(X_2=X\setminus X_1\). Choose pure triples covering every pair of \(Y_2\) and every pair of \(X_2\). A set of size \(z\ge3\) has such a cover of size at most \(z^2/6+O(z)\): index by \(\mathbb Z_z\), use all triples of sum zero (they cover each pair at most once), and separately cover each exceptional pair \(\{i,j\}\) whose unique extension \(-i-j\) coincides with \(i\) or \(j\). There are at most \(2z\) exceptions. If \(z=2\), use a third element of the corresponding whole part; the construction never leaves \(z=2\) in a part of size two. For \(z<2\), no pairs remain.

Thus \(v\le(b-\ell_Y)^2/6+O(n)\) and \(u\le(a-\ell_X)^2/6+O(n)\). Every configuration has now been dominated. Substituting the chosen \(\ell_X,\ell_Y\), with rounding errors \(O(n)\), gives precisely \(F(a,b)+O(n)\). This proves (1).

## 4. Near-minimizer type counts and rectangle rigidity

Consider any sequence \(a\ge b\ge2\), \(a+b=n\to\infty\), with \(b/n\to c>0\). Suppose a sequence of dominating sets has size \(F(a,b)+o(n^2)\). The lower-bound proof gives, using (2) and the uniqueness of the minima of the two one-variable functions after scaling by \(n^2\),
\[
\begin{split}
p&=a^2/4+o(n^2),\\
q&=\max\{b^2/4,ab/2-3b^2/4\}+o(n^2),\\
v&=d_Y^2/6+o(n^2),\quad d_Y=(b-a/2)_+,\\
u&=d_X^2/6+o(n^2),\quad d_X=\min(a-b/2,3b/2).
\end{split} \tag{5}
\]
For clarity, uniqueness for \(f\) follows from slope at least \(1/3\), and for \(g\) from strict convexity before \(a-2q/b\) reaches zero and slope 1 thereafter. Since (3) and (4) each have \(o(n^2)\) error and the sum of all four counts attains the lower bound, both inequalities are asymptotically equalities.

We show that there are sets \(Y_2\subset Y\), \(X_2\subset X\), of sizes \(d_Y+o(n)\), \(d_X+o(n)\), with
\[
|S\triangle(X\times(Y\setminus Y_2))|=o(n^2),\qquad
|T\triangle((X\setminus X_2)\times Y)|=o(n^2). \tag{6}
\]
For \(S\), write \(i_x=|I_x|\), \(\bar i=a^{-1}\sum i_x\). We have \(\bar i\ge d_Y-o(n)\). From \(\sum_x\binom{i_x}{2}\le3av+q\) and (5), \(a^{-1}\sum i_x^2\le d_Y^2+o(n^2)\). Thus \(\bar i=d_Y+o(n)\) and \(a^{-1}\sum_x(i_x-d_Y)^2=o(n^2)\). If \(d_Y=o(n)\), take \(Y_2=\varnothing\); the number of missing incidences is \(a\bar i=o(n^2)\), proving (6) for this side. Otherwise \(d_Y=\Theta(n)\) (or pass to a subsequence bounded below by a positive multiple of \(n\)). For all but \(o(n)\) rows, \(|I_x|=d_Y+o(n)\), uniformly after choosing a vanishing tolerance, and \(|\binom{I_x}{2}\setminus R_Y|=o(n^2)\) because the sum of the latter defects is at most \(q=O(n^2)\). Choose one such row \(x_0\) and set \(Y_2=I_{x_0}\). Then \(R_Y\) contains all but \(o(n^2)\) pairs of \(Y_2\), and its total size is at most \(3v=d_Y^2/2+o(n^2)\). Therefore \(R_Y\triangle\binom{Y_2}{2}\) has size \(o(n^2)\). For every typical row \(x\), all but \(o(n^2)\) pairs of \(I_x\) must lie in \(\binom{Y_2}{2}\); since both sets have size \(d_Y+o(n)\) with \(d_Y=\Theta(n)\), this forces \(|I_x\triangle Y_2|=o(n)\). Summing over the rows proves (6). The \(T,X_2\) proof is identical. In particular at and beyond \(a=2b\), \(S\) differs from the full incidence rectangle in only \(o(n^2)\) entries.

The same argument shows that \(R_X,R_Y\) differ by \(o(n^2)\) pairs from the complete pair sets on \(X_2,Y_2\). Moreover, the number of pair incidences in the corresponding pure selected triples is three times the number of triples, asymptotically equal to the shadow size. Hence repeated pair incidences and triples meeting the outside of \(X_2\) or \(Y_2\) account for only \(o(n^2)\) triples. The pure selections are consequently almost pair-disjoint coverings of their residual classes. This proves the claimed rigidity.

## 5. Evidence and priority

The arguments above are self-contained; they do not depend on computational verification or on any unproved extremal conjecture. The balanced result and the use of edge labeling and pair coverings are credited to the November 2026 source (see its indexed p.25: https://arxiv.cnoctave.top/pdf/2611.15124#page=25). The new content is the full unbalanced phase diagram, uniform error estimate, and stability assertions. The primary PDF was unavailable to the web reader; the abstract and indexed proof extract were accessible. No explicit external numbered conjecture on unbalanced ratios was located, so this is a companion result, not a counted original-problem solution. The deterministic [construction checker](../sims/construct_three_token_bipartite_agent11.py) passed all 435 integer part-size pairs \(2\le b\le a\le30\), checking actual domination of every 3-configuration and the stated upper bound with a generous linear constant. Independent review and scoped novelty remain pending.
