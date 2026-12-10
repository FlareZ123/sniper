# Residual six with common two-singleton prerequisites

Agent59, 2026-12-10. **New author-level partial theorem.** Suppose all nonsingleton cores are distinct strict triples \(\{r,s,p\}\), where \(r,s\) are the same two singleton roots and \(p\) ranges over any nonempty set of children \(P\). All remaining elements have singleton cores. Then the multiplicative weighted Frankl inequality of [MO 514705](https://mathoverflow.net/questions/514705/further-algebraic-strengthening-of-frankls-union-closed-sets-conjecture) holds at residual size six. In particular every pattern with exactly one strict triple core whose prerequisites are singleton roots is covered. This is not a solution for general triples or the original conjecture.

## 1. Local inequalities

Use the notation of the [common-singleton-parent note](six-common-parent-complete-agent59.md): \(G_T=G\cap 2^T\), \(h_i(T)=|G_T|-2|\{X\in G_T:i\in X\}|\), \(w_T=\prod_{i\in T}y_i\), and \(D_i=\sum_{T\ni i}w_Th_i(T)\). Put
\[
\phi(T)=\sum_{i\in T\setminus\{r,s\}}h_i(T).
\]
The following finite inequalities are established by the [standalone C++17 certificate](../sims/residual6_two_prereq_agent59.cpp).

**Trace lemma.** Let \(R\) consist of four singleton roots other than \(r,s\), let \(S\subset R\) have size three, and let \(p\) be a child with core \(\{r,s,p\}\). Then
\[
\Phi(R)+2b_p(S)\ge0,\quad
\Phi(R)=\phi(\{r,s\}\cup R),\quad
b_p(S)=|G_{\{r,s\}\cup S}|-|\{X\subseteq S:\{r,s,p\}\cup X\in G\}|. \tag{1}
\]
To prove this, put \(H=G_{\{r,s\}\cup S}\). It contains empty and all five singleton roots. For \(u=R\setminus S\) (the unique element), the extension family \(E=\{Z\subseteq\{r,s\}\cup S:Z+u\in G\}\) is closed and contains empty. The child extension family \(C=\{X\subseteq S:\{r,s,p\}+X\in G\}\) is closed and contains empty. A trace \(Z\) is allowed iff \(Z\cap H'\in H\) for every \(H'\in H\). Split the allowed traces into four projected fibers \(A_i\), indexed by the subsets \(i\) of \(\{r,s\}\); similarly \(H_i,E_i\). Then \(E_i\subseteq A_i\), \(C\subseteq A_{\{r,s\}}\). Every cross intersection of a member of \(C\) and a member of \(E_i\) is in \(H_i\). The score in (1) is
\[
\sum_{Z\in H}(4-2|Z\setminus\{r,s\}|)+
\sum_i\sum_{X\in E_i}(2-2|X|)
+2(|H|-|C|).
\]

The certificate enumerates closed families on three labels and computes, by exact minimum-over-submasks transform, the minimum fiber score under an allowed mask with or without the empty set required. There are 90 closed three-label families containing empty. Enumerate the 1,405,050 closed five-label baselines with all singletons and empty. First use the independent four fiber minima and the maximum permitted size of \(C\); if the resulting bound is negative, enumerate every closed \(C\) containing empty within its allowed mask. For each such \(C\), restrict all \(E_i\) by the required cross intersections and again apply the exact fiber minima. The \(E_\varnothing\) fiber must contain empty. Ignoring cross restrictions among different \(E_i\) is a relaxation only, so every resulting bound applies to the actual families. Enumeration includes/excludes subsets in descending order and adds intersections with all previously included sets; intersections are smaller or equal, so every closed family follows one unique branch. Exact output: 1,405,050 baselines, 728 refinements, minimum zero, zero failures.

**Mixed sections.** If \(T\) contains \(t\ge1\) children, the local score \(\phi(T)\ge0\). When both prerequisites are present, stronger lower bounds for \(t=1,2,3,4\) are respectively \(6,10,10,10\). The allowed sets containing a child must contain both prerequisites; if either is missing the child is inactive. Mandatory sets are empty, all singleton roots in \(T\), and all present child cores. The certificate enumerates closures of arbitrary subfamilies of negative-score allowed sets, adds mandatory sets, and minimizes the score. This is a lower bound for any actual closed section because the closure of its negative-score members together with the mandatory sets is contained in the section, and omitted members contribute nonnegatively. The exact lower minima, with columns for zero, one, or two present prerequisites, are:
\[
\begin{array}{c|rrr}
t&0&1&2\\\hline
1&18&14&6\\
2&20&17&10\\
3&18&16&10\\
4&14&13&10\\
5&10&10&-\\
6&6&-&-
\end{array}
\]

**Root-only sections with one excluded root.** If \(T\) consists of six singleton roots and just one of \(r,s\) is present, \(\phi(T)\ge-11\). The certificate enumerates potentially negative closed sections with the mandatory empty set and singletons, recursively branching on remaining subsets in reverse cardinality order. The current score plus all as-yet-unforced negative contributions is a valid lower bound, so branches whose lower bound is nonnegative may be discarded. The exact result is 5,488,116 nodes and 383,155 negative sections, minimum \(-11\). When neither parent is present, the earlier six-point singleton mean bound is \(-6\).

## 2. Global theorem

Let \(q=|P|\ge1\), \(F\) be the free singleton roots other than \(r,s\), \(a=y_r,b=y_s\), and use \(F_j=e_j(y_F),E_j=e_j(y_P)\). Define
\[
A=\sum_{i\notin\{r,s\}}D_i,\qquad B=\sum_{p\in P}D_p/y_p.
\]
Write \(P_0=\sum_{R\subset F,|R|=4}w_R\Phi(R)\) and \(Q_p=\sum_{S\subset F,|S|=3}w_S b_p(S)\). The local score bounds give
\[
A\ge ab(P_0+L)-11(a+b)F_5-6F_6,\quad
L=6E_1F_3+10E_2F_2+10E_3F_1+10E_4. \tag{2}
\]
Indeed all mixed sections missing a prerequisite are nonnegative, and mixed sections with both present contribute the displayed lower coefficients. If \(F_4=0\) then \(P_0=F_5=F_6=0\), proving \(A\ge0\).

Otherwise \(\rho=F_4/F_3>0\). The product-weighted adjacent-subset coupling proved in the common-parent note applies at sizes three and four; averaging (1) gives
\[
Q_p\ge -P_0/(2\rho). \tag{3}
\]
The elementary symmetric ratio inequality in that note also gives
\[
\rho F_{3-t}\le(4-t)F_{4-t}/4\ (1\le t\le3),\quad
\rho F_4\ge(5/4)F_5,\quad \rho F_5\ge(6/4)F_6. \tag{4}
\]

Normalize each child's deficit by its own weight and group on five-sets \(S'\) not containing that child. If \(S'\) lacks either prerequisite, its extension by the child is impossible. In particular the five-root terms of this kind contribute at least \(6q[F_5+(a+b)F_4]\). If \(S'\) contains both prerequisites and no children, the contribution summed over children is exactly \(ab\sum_p Q_p\).

For \(S'\) containing both prerequisites and \(t\in\{1,2,3\}\) children, let \(g_0\) count members of \(G_{S'}\) not containing both prerequisites, \(g_1\) count those containing both. The empty set and \(5-t\) singleton roots imply \(g_0\ge6-t\); the \(t\) child cores imply \(g_1\ge t\). Every outside-child extension trace contains both prerequisites, so there are at most eight possible traces; present ones contribute at most \(g_1\) per outside child, and absent ones can extend to at most one outside child by intersection closure. Thus the sum of child deficits on this five-set is at least
\[
(q-t)g_0-(8-g_1)\ge (q-t)(6-t)-(8-t)=k_t
\]
if \(q>t\), and is zero if \(q=t\). Therefore
\[
B\ge ab\left(\sum_p Q_p+K\right)+6q[F_5+(a+b)F_4],
\quad K=\sum_{1\le t\le3,t<q}k_t E_tF_{3-t}. \tag{5}
\]
If any child deficit is nonnegative we are done. Otherwise \(B<0\), and (3),(5) imply
\[
P_0>(2\rho/q)K+\frac{12\rho}{ab}[F_5+(a+b)F_4].
\]
For \(q>t\), \(k_t\ge-2\). Thus by (4) the possible negative coefficient of \(E_tF_{4-t}\) in \((2\rho/q)K\) has magnitude at most \((4-t)/q\le 3\). All are covered by the corresponding positive coefficients of \(L\). Finally (2),(4) give
\[
A>ab[L+(2\rho/q)K]+12\rho[F_5+(a+b)F_4]-11(a+b)F_5-6F_6\ge0.
\]
So some non-prerequisite deficit is positive. This proves the theorem for positive reciprocal weights; boundary original weights follow by polynomial continuity.

## Reproduction

Run `g++ -O3 -std=c++17 sims/residual6_two_prereq_agent59.cpp -o /tmp/residual6_two_prereq && /tmp/residual6_two_prereq`. All assertions passed locally, with the exact counts/minima above (source blob 42b46cd011dec4d6b5cfb371d7aa647cc4dcf3e6). The stochastic coupling and global argument are analytic; only the indicated local inequalities use exhaustive finite checking. Independent review and external priority remain pending. No complete-original count increment.
