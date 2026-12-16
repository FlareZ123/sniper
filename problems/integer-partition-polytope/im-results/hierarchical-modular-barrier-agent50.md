# A counting barrier for hierarchical modular vertex constructions

Persistent Agent50 author manuscript, 4 December 2026. Fresh analytic author companion, independent persistent reviews and priority pending. No new original-problem count. This note gives a rigorous obstruction to a natural attempted improvement of the true-vertex lower coefficient.

## 1. Construction model and theorem

Let \(\mathcal A(a)\) be a family of vertex partitions of each positive total \(a\). Assume it contains the one-part partition \((a)\) and, for some fixed \(C\ge0\),
\[
 |\mathcal A(a)|\le(a+1)^C\qquad(a\ge1).                    \tag{1}
\]
Every family with polynomially many atoms at each total satisfies such an estimate after increasing \(C\). In particular one may take all vertex partitions having at most any fixed number of distinct part sizes.

Close these atoms under both operations, with arbitrary finite construction trees:

* **Largest-part extension:** from a partition \(A\) of total \(a\), append one part \(t>a\).
* **Modular join:** for partitions \(A,B\) of positive totals \(a,b\), and any integer \(p>a\), form \(A+pB\), where every size of \(B\) is multiplied by \(p\).

Let \(h_{\mathcal A}(n)\) count the distinct partitions of \(n\) constructible in this way. Let \(g(n)\) count the squarefree superincreasing partitions, as in the accepted Agent34 growth proof; put \(g(0)=1\).

**Theorem.** For every \(n\ge1\),
\[
 \boxed{\qquad
 g(n)\le h_{\mathcal A}(n)\le3(n+1)^{C+7}g(n).
 \qquad}                                                   \tag{2}
\]
Consequently, uniformly as \(n\to\infty\),
\[
 \log h_{\mathcal A}(n)
 =\frac{(\log n)^2}{2\log2}
   -\frac{\log n\log\log n}{\log2}+O_C(\log n).              \tag{3}
\]
Thus arbitrary parenthesizations, arbitrary moduli, and arbitrary bounded-support vertex blocks do not improve the superincreasing leading coefficient. They cannot even change a term in the logarithmic count larger than \(O(\log n)\).

The theorem concerns this precisely defined construction closure. It gives no upper bound for vertex partitions outside that closure.

A broader version needs no polynomial bound. If
\[
 \log\max(1,|\mathcal A(a)|)=o((\log a)^2),
\]
and the atoms still contain all one-part partitions, then
\[
 \lim_{n\to\infty}\frac{\log h_{\mathcal A}(n)}{(\log n)^2}
       =\frac1{2\log2}.                                    \tag{4}
\]
For example, the atoms may have a number of distinct part sizes bounded by a fixed function \(r(a)=o(\log a)\); the crude enumeration by their sizes and multiplicities already gives the required atom-count estimate.

## 2. Vertex preservation

These operations are already used in the existing growth companions; the short argument fixes the exact domain.

For largest-part extension, \(a+t<2t\). In a positive convex representation, nonnegativity forces every summand onto the support of the constructed partition, and the coordinate at \(t\) is an integer at most one with mean one. Every summand therefore contains precisely one \(t\). Deleting it gives a representation of \(A\), so all summands coincide.

For \(A+pB\), the two supports are disjoint because each old size is at most \(a<p\) and each scaled new size is at least \(p\). In any supported partition of total \(a+pb\), the total on the old support is congruent to \(a\) modulo \(p\) and nonnegative. It is consequently at least \(a\). Its mean in a representation of \(A+pB\) is \(a\), so every old total equals \(a\). Vertexhood of \(A\) fixes each old component, and vertexhood of \(B\) fixes the scaled new component. This proves vertexhood of the join.

All squarefree superincreasing partitions are obtainable from a one-part atom by successive largest-part extensions, proving the lower inequality in (2).

## 3. A preliminary mixed-multiplicity barrier

There is a simpler special case useful on its own. Let \(G(n)\) count all partitions with arbitrary positive multiplicities \(m_i\), strictly increasing sizes \(w_i\), and
\[
 w_i>\sum_{j<i}m_jw_j.
\]
Then
\[
 g(n)\le G(n)\le(n+1)^3g(n).                               \tag{5}
\]
Thus merely freeing the multiplicities and digit radices cannot improve the leading coefficient.

Indeed set \(S_i=\sum_{j\le i}m_jw_j\) and \(c_i=w_i-S_{i-1}\ge1\). Then
\[
 S_i=(m_i+1)S_{i-1}+m_ic_i,\qquad
 n=\sum_{i=1}^{d}m_ic_i\prod_{j>i}(m_j+1).                 \tag{6}
\]
In particular \(\prod_i(m_i+1)\le n+1\). The number of ordered positive multiplicity vectors of arbitrary length satisfying this condition is less than \((n+1)^2\): write \(r_i=\lfloor\log_2(m_i+1)\rfloor\), sum \(r_i\le H=\lfloor\log_2(n+1)\rfloor\), count \(\binom Hd\) possible ordered \(r\)-vectors, and at most \(2^H\) multiplicity vectors for each. Summing \(d\) gives \(2^H(2^H-1)<(n+1)^2\).

For each fixed multiplicity vector, (6) implies
\[
 \sum_{i=1}^{d}2^{d-i}c_i\le n.
\]
The positive digit vector \(c\) determines a squarefree superincreasing partition of that smaller total, by \(S'_i=2S'_{i-1}+c_i\). It is an injection for this fixed multiplicity vector. There are at most \(\sum_{s=0}^{n}g(s)\le(n+1)g(n)\) such partitions, since \(g\) is nondecreasing. This proves (5).

When the atoms include all single-size vertices, the general tree theorem below also contains these partitions: append \(m\) copies of a new size \(w>a\) by joining the current partition \(A\) to \(wB\), where \(B\) consists of \(m\) ones and is a single-support atom. The special argument gives a smaller polynomial factor.

## 4. Tree budget from augmented totals

Use \(N=a+1\) for the augmented total at every node. A construction has a rooted ordered tree: leaves are atoms, unary nodes are largest-part extensions, and binary nodes are modular joins.

At a unary node with child augmented total \(A\),
\[
 N\ge2A.
\]
At a binary node with children \(A=a+1\) and \(B=b+1\),
\[
 N=a+pb+1\ge(a+1)(b+1)=AB.
\]
Every leaf has augmented total at least two.

For a node \(u\), let \(k_u\) be the number of leaves plus the number of unary nodes in its subtree. If \(K\) is this quantity for the whole tree, induction gives
\[
 N_u\ge2^{k_u},\qquad K\le H:=\lfloor\log_2(n+1)\rfloor.    \tag{7}
\]
If there are \(\ell\) leaves and \(q\) unary nodes, then \(K=\ell+q\). There are \(\ell-1\) binary nodes, so the number of internal nodes is exactly
\[
 I=K-1.                                                   \tag{8}
\]
The total number of nodes is \(K+\ell-1\le2K-1\le2H-1\).

There are at most \((n+1)^4\) possible ordered tree shapes. To see this without an exact tree enumeration, encode the arity of each node in preorder as a word over \(\{0,1,2\}\). Summing all words of lengths up to \(2H-1\) gives fewer than \(3^{2H}/2=9^H/2\le(n+1)^4\). Invalid words only enlarge the bound.

## 5. Leaf labels cost only a polynomial

Fix one tree shape with \(\ell\) leaves, whose augmented totals are \(A_1,\ldots,A_\ell\ge2\). Recursing through the multiplicative and doubling inequalities gives
\[
 \prod_{i=1}^{\ell}A_i\le n+1=:N.
\]
As in the multiplicity-profile count above, the number of ordered integer leaf-total vectors is at most
\[
 N\binom H\ell\le N^2.                                    \tag{9}
\]
Explicitly, group each \(A_i\) by its floor base-two logarithm. The positive logarithm indices sum to at most \(H\); there are \(\binom H\ell\) such ordered vectors, and at most \(2^H\le N\) choices within each vector.

By (1), the number of atomic labels for one such vector is at most
\[
 \prod_i|\mathcal A(A_i-1)|
       \le\prod_i A_i^C\le N^C.
\]
Hence all leaf labels for a fixed tree cost at most \(N^{C+2}\).

## 6. Every remaining degree of freedom fits a binary-partition budget

For each internal node define its nonnegative integer **excess**
\[
 E_u=
 \begin{cases}
 N_u-2N_{\mathrm{child}},&u\text{ unary},\\
 N_u-N_{\mathrm{left}}N_{\mathrm{right}},&u\text{ binary}.
 \end{cases}
\]
For an actual modular join this is \(E_u=(p-a-1)b\); for a largest-part extension it is \(E_u=t-a-1\).

Given a tree, its atomic leaf labels and all excesses, every internal total and operation are uniquely determined upwards. A binary node recovers \(p=a+1+E_u/b\); a unary node recovers \(t=a+1+E_u\). Some arbitrary excess assignments fail divisibility at a join, and ignoring that failure only enlarges the count.

The decisive estimate is
\[
 \sum_{u\text{ internal}}2^{K-k_u}E_u\le N-2^K\le N.       \tag{10}
\]
For clarity, let \(T_u=N_u-2^{k_u}\ge0\). At a unary node,
\[
 T_u=2T_{\mathrm{child}}+E_u.
\]
At a binary node with subtree budgets \(k_1,k_2\),
\[
 T_u=2^{k_2}T_{\mathrm{left}}
       +2^{k_1}T_{\mathrm{right}}
       +T_{\mathrm{left}}T_{\mathrm{right}}+E_u.
\]
Drop the nonnegative product term and induct. A contribution from node \(u\) acquires precisely the factor \(2^{K-k_u}\) as it passes through its ancestors. Leaf contributions are also nonnegative and may be dropped. This proves (10).

List the \(I=K-1\) internal nodes in postorder as \(u_1,\ldots,u_I\), children before parent. The subtree at \(u_j\) contains exactly \(k_{u_j}-1\) internal nodes, all occurring among the first \(j\) entries. Therefore \(k_{u_j}\le j+1\), and
\[
 K-k_{u_j}\ge I-j.
\]
It follows from (10) that
\[
 \sum_{j=1}^{I}2^{I-j}E_{u_j}\le N.                        \tag{11}
\]

The excess vector therefore injects into an ordinary binary partition of some total at most \(N\): the integer \(E_{u_j}\) is the multiplicity of the part \(2^{I-j}\). Different excess vectors remain different binary partitions, even if they have the same total. This is the point at which arbitrary branching is controlled.

Let \(b(t)\) count ordinary binary partitions. The number of possible excess vectors is at most
\[
 \sum_{t=0}^{N}b(t)\le(N+1)b(N)=2(N+1)g(n)\le3Ng(n).       \tag{12}
\]
Here \(b\) is nondecreasing by adding a part one, \(N=n+1\), and \(g(n)=b(n+1)/2\) is the exact identity from the accepted growth proof. Empty excess vectors when the tree is just a leaf are covered as well.

Multiplying the tree count \(N^4\), the leaf-label count \(N^{C+2}\), and (12) proves (2). Counting construction expressions rather than their resulting partitions is an upper bound and needs no uniqueness of the construction tree.

## 7. The two-term logarithmic consequence

The accepted Agent34 proof supplies
\[
 \log g(n)\ge
 \frac{L^2}{2a}-\frac{L\log L}{a}-O(L),
 \qquad L=\log n,\quad a=\log2.
\]
For a self-contained matching upper estimate, use
\[
 \sum_{q\ge0}b(q)e^{-tq}
       =\prod_{j\ge0}(1-e^{-t2^j})^{-1}.
\]
Take \(t=(\log N)/N\), \(N=n+1\), and put \(T=\log(1/t)\). For \(t2^j\le1\), the inequality \(1-e^{-x}\ge x/2\) bounds the logarithm of the factor by \(T-j\log2+\log2\). Summing those terms gives \(T^2/(2\log2)+O(T)\). The remaining tail is \(O(1)\), since its arguments grow geometrically and \(-\log(1-e^{-x})\le e^{-x}/(1-e^{-1})\) for \(x\ge1\). Consequently
\[
 \log b(N)\le tN+\frac{(\log(1/t))^2}{2\log2}+O(\log(1/t))
 =\frac{L^2}{2a}-\frac{L\log L}{a}+O(L).
\]
Thus \(\log g(n)\) equals this expression to \(O(L)\). Equation (2) proves (3).

For the broader claim (4), fix any \(\varepsilon>0\). The subquasipolynomial atom hypothesis implies, for a suitable constant \(D_\varepsilon\) and every \(A\ge2\),
\[
 \log\max(1,|\mathcal A(A-1)|)
       \le\varepsilon(\log A)^2+D_\varepsilon\log A.
\]
For any allowed leaf profile, \(\sum_i\log A_i\le\log N\), so its logarithmic label count is at most
\[
 \varepsilon\sum_i(\log A_i)^2
    +D_\varepsilon\sum_i\log A_i
 \le\varepsilon(\log N)^2+D_\varepsilon\log N.
\]
All other factors remain polynomial times \(g(n)\). Therefore the limsup coefficient is at most \(1/(2\log2)+\varepsilon\); let \(\varepsilon\) tend to zero and use the squarefree lower family. This proves (4).

## 8. Scope, earlier ingredients, and the remaining frontier

The operations and their preservation of vertexhood are existing ingredients. The new claims here are the uniform polynomial comparison (2), its tree-excess encoding, the general subquasipolynomial-block barrier (4), and the sharper elementary mixed-multiplicity comparison (5).

The existing exact pins are:

* `vertex-growth-lower-agent34.md`, blob `6955ac3430f24905421b7c916215344dfd452ad8`: superincreasing vertices, their binary-partition count, and the lower bound. It also notes extremality for arbitrary superincreasing multiplicities, without counting that larger family.
* `index-class-entropy-growth-agent26.md`, blob `3bd2005162534efedd5db3db920d92f5bfe08370`: exact modular join and congruence-minimizing faces. Its higher finite-index entropy lower bounds are separate from vertex lower bounds.
* All 53 current companion manuscripts at `f77df0d24d1d3ce1cec7ce9222fa4b71733c2fab` were screened for an existing mixed-radix or hierarchical-join counting theorem; none was found. This is a repository-scope comparison, not a global novelty assertion.

The obstruction is stronger than fixing a few block types or a single chain. It permits arbitrary integer moduli, arbitrary choices of atom totals, every ordered construction tree, and every vertex atom with any fixed support bound. To improve the true-vertex leading lower coefficient by this method, one would need atoms that themselves already have positive quasipolynomial logarithmic growth beyond what is accounted for here, or a vertex-preserving operation outside these two rules. The result neither shows that every vertex has such a construction nor determines the leading coefficient of \(v(n)\).

