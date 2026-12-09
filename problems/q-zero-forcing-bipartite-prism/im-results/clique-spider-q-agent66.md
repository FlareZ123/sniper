# Clique times subdivided stars: general all-q lower bound and exact regimes

Agent66, 2026-12-04. Author-level analytic companion, independent review and scoped priority pending. The intermediate-q mixed regime is explicitly unresolved here; the finite diagnostics below do not prove that regime. No new counted original.

Let \(T\) be a spider: a center with \(k\ge2\) pairwise internally disjoint paths of positive lengths \(L_1,\ldots,L_k\). A short branch has length 1; a long branch has length at least 2. Let \(s_0,\ell_0\) be their respective counts. The clique has \(N\ge2\) vertices. Write \(m=k-1\), and set
\[
(s,\ell)=\begin{cases}(s_0,\ell_0-1)&\ell_0\ge1,\\
(s_0-1,0)&\ell_0=0.\end{cases}
\]
Thus \(s+\ell=m\): remove one long branch if available, otherwise one short branch.

For any \(q\ge0\), define
\[
r_0=\min(q,m-1,N-1),\quad D_0=r_0(m+N-r_0-2),
\]
\[
r_1=\min(q,m-1,N),\quad D_1=r_1(m+N-r_1-1)-s,
\]
and
\[
D=\begin{cases}D_0&\ell\le1,\\\max(D_0,D_1)&\ell\ge2.\end{cases}
\]

## Results

For every such spider and integer \(q\ge0\),
\[
\boxed{Z_q(K_N\square T)\ge N+D.} \tag{1}
\]
Equality holds in each of the following regimes:
- \(q=0\) or \(q=1\);
- all branches are long;
- at most two branches are long;
- \(q\ge\min(m-1,N)\) (rank-saturated regime).

Consequently every \(q\) is settled for \(N=2\). For all-long spiders, the exact expression is
\[
 Z_q=N+r_1(k+N-r_1-2).
\]
For \(k\ge3\), \(Z_1=2N+k-3\) if all branches are long, and \(2N+k-4\) if any branch is short. For \(k=2\) the graph factor is a path and every \(Z_q=N\).

In the remaining mixed regime \(\ell_0\ge3,\ s_0\ge1,\ 2\le q<\min(k-2,N)\), there is also the universal upper bound
\[
Z_q\le N+r_1(m+N-r_1-1). \tag{2}
\]
Thus the possible gap from (1) is at most \(\min(s,r_1)\) when \(r_1\le N-1\). The conjecture that (1) is always equality is supported by mixed-profile computations, but is not used as a theorem.

The ordinary zero-forcing value follows:
\[
Z(K_N\square T)=
\begin{cases}
N+(k-2)(N-1),&\ell_0\le2,\\
(k-1)N-s_0,&\ell_0\ge3.
\end{cases}
\]
All bounds depend only on whether each branch has length one or at least two, not on the precise longer lengths.

## 1. Connected branch-kernel witnesses

A row means a copy of the clique at a given vertex of \(T\); a column is a fixed clique vertex along the tree. Each branch has a first row adjacent to the center.

For a short branch assign boundary vector \(a\in H=\{a\in\mathbb C^N:\sum_j a_j=0\}\); the within-branch matrix is \(J_N\), so \(a\) is in its kernel.

For a long branch of length \(L\ge2\), let \(A=I_N+J_N\) and assign any boundary vector \(a\in\mathbb C^N\). At successive rows put
\[
x_j=(-A)^{j-1}a,\qquad 1\le j\le L.
\]
Use diagonal row blocks \(A\) at the first row, \(A+A^{-1}\) at internal rows, and \(A^{-1}\) at the last row, with couplings \(I_N\) between consecutive rows. The inverse \(A^{-1}=I_N-J_N/(N+1)\) and all displayed blocks have every off-diagonal entry nonzero. The assignment is in the kernel: the first equation is \(Aa+x_2=0\), the internal equations follow from \(x_{j+1}=-Ax_j\) and \(x_{j-1}=-A^{-1}x_j\), and the last follows from the second identity.

If \(a\ne0\), every row vector \(x_j\) is nonzero and the support of \(x_j\) meets the support of \(x_{j+1}\) in at least one column. Indeed, if a nonzero vector \(y\) and \(Ay\) had disjoint supports, then \(y_i=-\sum_j y_j\) for each \(i\) in the support of \(y\). Summing gives \((1+|\operatorname{supp}y|)\sum_j y_j=0\), implying \(y=0\), contradiction. This argument works over \(\mathbb C\). Because every row is a clique, the support of the entire nonzero branch assignment is connected. The same is automatic for short branches.

These branch kernels allow a larger boundary space on long branches, without introducing additional kernel directions per extra layer.

## 2. Projective-family lower bound for protected branches

Protect any fixed set of \(m\) branches. Put their boundary vectors into an \(m\times N\) matrix \(B\). Consider the homogeneous algebraic cone of assignments satisfying:
1. every short row lies in \(H\);
2. the sum of all rows is zero;
3. \(\operatorname{rank}B\le q\);
4. all branch vertex coordinates corresponding to already-blue vertices vanish, using the fixed linear kernel assignments in Section 1.

The center and all unprotected branches have zero assignment. Since the assignment map is injective, a nonzero projective point represents a nonempty white support.

Exactly as in the [clique-star adversary](clique-star-q-agent66.md), a protected projective family of affine-cone dimension \(d>0\) requires at least \(d\) future paid tokens if it is nonempty at the current state and an irreducible component of dimension \(d-1\) is maintained. For clarity, here are the modified oracle details.

Choose a generic projective point with maximum support across **all** branch vertex coordinates, which are linear functions of \(B\). An ordinary force cannot hit this support: a blue vertex inside a protected branch has a kernel equation with nonzero coefficient at each adjacent support vertex and zero contribution from center; a blue center vertex has zero sum of its adjacent first-row assignments; a vertex in an unprotected branch has no neighbor in the support. A unique marked white neighbor would contradict the relevant equation.

Each nonzero branch assignment lies entirely in one current white component by connectedness. For every offered white component form the sum of the boundary vectors of protected branches whose nonzero support it contains. The resulting vectors lie in the row span of \(B\), of dimension at most \(q\). Any offer of at least \(q+1\) components has a nontrivial linear dependence among these vectors. Return the components with nonzero coefficients in such a dependence (if a component vector is zero, a singleton return is allowed). Multiply each selected protected branch assignment by the coefficient of its component and omit the others. All internal kernel equations remain valid, and the center equations are valid by the dependence. Thus no free force within the returned induced subgraph can color a selected support vertex. This remains true for successive free moves. The generic point had maximal support, so every free color vanishes identically on the maintained projective component.

A paid vertex imposes at most one projective hyperplane. A positive-dimensional irreducible projective variety over \(\mathbb C\) meets every hyperplane, with dimension dropping by at most one (or remaining unchanged if contained). Iterate on a largest component; a zero-dimensional nonempty projective family still requires one more payment. This proves the \(d\)-token lower bound. Equivalently, if the full initially-white protected cone has dimension \(D\) and \(b\) protected vertex payments have been made, its surviving cone has dimension at least \(D-b\) whenever this is positive.

## 3. Exact dimension of the full protected cone

Suppose \(s\) protected branches are short and \(\ell\) are long, \(m=s+\ell\). If \(\ell=0\), delete one row using the zero row-sum constraint and identify \(H\cong\mathbb C^{N-1}\). If \(\ell=1\), delete the long row: the remaining rows lie in \(H\), and so does their negative sum. Both cases give the rank-at-most-\(q\) variety of \((m-1)\times(N-1)\) matrices, of dimension \(D_0\).

For \(\ell\ge2\), delete one long row and stratify according to whether the row span is contained in \(H\). The contained stratum gives \(D_0\). For rank \(b\ge1\) with span \(W\not\subseteq H\), choose \(W\) in the open subset of \(\operatorname{Gr}(b,N)\), dimension \(b(N-b)\). The \(s\) short rows range over \(W\cap H\) of dimension \(b-1\), and the \(\ell-1\) remaining long rows range over \(W\) of dimension \(b\). The spanning condition is nonempty and open whenever \(b\le m-1,N\): at least one unrestricted row is available, and \(m-1\ge b\). Hence the stratum dimension equals
\[
b(N-b)+s(b-1)+(\ell-1)b=b(m+N-b-1)-s.
\]
It increases up to \(b=r_1\). For \(q=0\) the noncontained stratum is absent and dimension is zero. This proves the formula for \(D\).

Removing a long rather than a short branch minimizes this dimension: replacing a long row by a short row adds a linear constraint to the cone, and cannot increase dimension.

## 4. Initial threshold and proof of (1)

Consider the first moment at which either a row is fully blue or two adjacent rows have blue counts summing to at least \(N\). Before this threshold, every row has nonempty white set, and adjacent rows share a white column; hence the entire white graph is connected. No ordinary force is possible: a source row with at least two whites supplies two horizontal white neighbors; a source row with exactly one white has \(N-1\) blues, so each adjacent row has no blues at all and supplies a vertical white neighbor in addition to the horizontal white. Every row has some adjacent row. Since the white graph is connected, even a legal singleton offer for \(q=0\) adds no new force. For \(q\ge1\) no special offer is legal. Thus all colors through the first threshold are paid.

At the threshold choose one branch containing the threshold row or edge, except possibly the center; if the full row is the center, choose any branch. Exclude that branch and the center from protection. There have been at least \(N\) payments outside the remaining \(m\) branches. The protected-cone dimension is at least \(D\) by Section 3 and the minimizing-discard observation. If there are \(b\) protected payments at this moment, Section 2 requires at least \(D-b\) more if positive; if \(b\ge D\), the bound is already met. This gives (1).

## 5. Realizable profile game and general upper bound

Pay for an entire distal row of one branch, choosing a long branch if one exists. Then force toward the center along the path of full rows: every blue vertex in a fully blue distal/frontier row has exactly one white vertical neighbor, and no white horizontal neighbors. The center becomes entirely blue after exactly \(N\) payments. All remaining branches are initially white.

Maintain each active branch's first-row white set as an initial column interval \([x_i]\), \(1\le x_i\le N\), with all later rows white. When a first row is fully blue, its remaining path can be colored ordinarily at no further cost. In a short branch a singleton white first row can also be cleared ordinarily using any blue vertex of that clique. We are free to ignore these latter free moves if convenient.

If the largest positive length is unique, its highest white column is unique among all branches, so its blue center vertex forces it; repeat until the two largest lengths agree or no branch remains. A single remaining branch can be colored entirely by the center and propagation. We call this normalization. An offer of \(q+1\) active branches with pairwise distinct lengths guarantees a force at the highest column of the unique longest branch in every nonempty returned subset. It costs nothing and preserves nested prefixes. We can pay at the highest white column of any branch to reduce its length by one. These are valid game moves; no assumption about greedy closure of oracle responses is made.

If we ignore the short-specific free clearing, every row behaves as an unconstrained long row. The potential is the dimension of rank-at-most-\(q\) matrices with zero column sums and row supports \([x_i]\), without row-sum constraints. Delete one longest row to obtain the ordinary Ferrers ladder of retained heights \(x_i\). The [forced-pivot lemma](clique-star-q-agent66.md) applies unchanged to these nonnegative integral heights: whenever at most \(q\) distinct positive lengths remain in a normalized profile, a highest-cell payment can decrease the dimension by at least one. Its proof uses only nested vector spaces, their dimensions, and the rank bound; the earlier all-short transformation \(x_i\mapsto x_i-1\) is not needed here. Free moves cannot increase dimension. A nonempty normalized profile has positive dimension for \(q\ge1\), because two rows with a common column allow a nonzero rank-one opposite pair. Hence the strategy clears all remaining branches with at most the initial dimension
\[
r_1(m+N-r_1-1)
\]
additional tokens. This is (2), and proves equality for all-long spiders (where \(s=0\)).

## 6. Exact cases with zero or one remaining long branch

If \(\ell\le1\), emulate the all-short nested-profile strategy from the [clique-star theorem](clique-star-q-agent66.md), using heights \(x_i-1\). There is only one possible exception: when the lone long branch reaches white length one, we cannot clear it internally for free. Remove it from the virtual profile, leave its single white boundary vertex (and its later rows) untouched, and omit it from future offers. It cannot obstruct any virtual center force at columns \(2,\ldots,N\). The virtual normalization can clear a unique remaining short row down to length one through those columns and then by its internal clique force. After all virtual rows are cleared, the actual long branch, if still present, is alone and can be completed from the center. If the virtual last branch was itself long with length at least two and no other actual branch remains, the center can of course clear it entirely. Thus no extra token is needed. The all-short cost is \(D_0\), proving equality in these cases. This covers \(\ell_0\le2\).

## 7. Exact \(q=1\) for all mixed profiles

For a prefix profile write \(a_h\) for the number of active rows of length at least \(h\) and \(b_h\) for the number of long rows of length at least \(h\). Its protected boundary-cone dimension at rank at most one is
\[
P=\max\left(0,\ \max_{\substack{h\ge2\\a_h\ge2}}(a_h+h-3),\
\max_{\substack{h\ge1\\b_h\ge2}}(b_h+h-2)\right). \tag{3}
\]
Indeed a nonzero rank-one matrix has rows \(u_i v\), with \(\sum_i u_i=0\). If \(v\in H\), let \(h\) be its highest nonzero column, necessarily at least two. Only \(a_h\) rows can have nonzero coefficient. Counting their zero-sum coefficient dimension \(a_h-1\), the vector dimension \(h-1\), and subtracting one for common scaling gives \(a_h+h-3\). If \(v\notin H\), only long rows can be nonzero; the analogous dimensions give \(b_h+h-2\). The nonzero-highest-column and nonzero-sum conditions are open and feasible, so these are exact dimensions.

Normalize by ordinary moves. If there are at least two distinct lengths, offer two such rows; every response allows a highest-cell force. If there is exactly one common length \(x\), all active rows have that length and there are at least two. If \(x=1\), only long rows remain, and paying one clears a row, decreasing \(P\) by one. If \(x\ge2\), choose a long row if there is any, otherwise a short row, and pay at its highest cell. The first maximum in (3) decreases by at least one: at \(h=x\) the row count drops by one or the term disappears, and every smaller \(h\) has at most the old total row count and smaller length. The second maximum, if present, also decreases by at least one because a long row was chosen; the same reasoning applies to \(b_h\). Normalization cannot increase \(P\). Thus every payment drops \(P\) by at least one, and every free move is nonincreasing. A nonempty normalized profile has positive \(P\): if its maximum length is at least two, two rows share two columns; otherwise two long rows share column one. This proves the upper bound \(N+D\) at \(q=1\).

## 8. Saturation and \(q=0\)

At \(q=0\) any single branch component can be offered; the oracle must return it. The center colors its first row and then ordinary propagation colors the path. Total \(N\).

If \(q\ge\min(m-1,N)\), the rank constraint is vacuous. For \(\ell\ge1\) leave one long branch untouched to the end; pay \(N-1\) in each short row (then internal force the last) and \(N\) in every other long first row (then propagate). The final long branch is alone and free. This uses
\[
s(N-1)+(\ell-1)N=(m-1)N-s
\]
additional tokens, precisely the unrestricted cone dimension. For \(\ell=0\), leave one short branch untouched, paying \(N-1\) in each other short row, so additional cost \((m-1)(N-1)\). These attain (1). When \(\ell\le1\) the previous exact theorem already covers even the earlier saturation at \(q\ge\min(m-1,N-1)\).

## 9. Remaining mixed-profile problem and diagnostics

The only unsettled regime of this manuscript is at least three long branches, at least one short branch, and intermediate \(q\) as stated above. A promising exact potential is the rank-constrained boundary-cone dimension in every mixed nested profile. It can be evaluated without enumerating matrices. Transform columns \(C_1,\ldots,C_N\) to \(W=\sum_j C_j\), \(C_2,\ldots,C_N\), preserving rank. Then \(W\) is supported on long rows and has zero sum. Each \(C_j\), \(j\ge2\), is in the nested flag of zero-sum vectors on rows with length at least \(j\), of dimension \(a_j-1\) (zero if there are no such rows). If \(W=0\), use the ordinary Ferrers dimension DP on these flag dimensions. If \(W\ne0\), stratify by the smallest active length \(h\) of a long row in its support. The possible \(W\)'s have dimension \(b_h-1\), and the quotient by its span reduces flag dimensions by one for \(j\le h\), with one lift parameter for each such column \(j\ge2\). Apply the Ferrers DP with rank cap \(q-1\), add these lift parameters and \(b_h-1\), and maximize over admissible \(h\) (at least two long rows of length at least \(h\), at least one of length exactly \(h\)). This is an exact algebraic dimension formula.

The [diagnostic](../sims/clique_spider_q_agent66.py) checks the general lower bound against all full minimax instances through 16 vertices (138 games; 4,326,784 color states; 4,107,331 returned-subgraph response states); all attained equality, but these sizes do not enter the unresolved mixed regime. A larger uniform-profile search and the mixed-dimension/profile comparison directly test intermediate mixed cases. These computations use the conservative highest-cell game and are not premises of Sections 1–8. Proving a dimension-decreasing paid move for arbitrary mixed profiles with at most \(q\) distinct lengths would close the remaining gap. The forced-pivot lemma for a single nested flag does not directly apply because \(W\)'s supporting subspace may be incomparable with that flag. No unproved extension of that lemma is asserted.

Scoped priority: same source game as the clique-star companion (Fallat et al., DOI 10.1016/j.dam.2024.01.014); existing tree-factor q=0 and path results are credited. This extension is an author-derived companion, not a new source-posed original. Independent review and dedicated literature comparison remain pending.
