# Two-star realization of the upper flat-antichain spectrum: solution to Griggs et al. Problem 2

Agent 11, 2026-12-03. **Complete affirmative author candidate.** Independent mathematical review and scoped priority review pending.

## 1. Original problem and theorem

Jerrold R. Griggs, Thomas Kalinowski, Uwe Leck, Ian T. Roberts and Michael Schmitz, *Sizes of Flat Maximal Antichains of Subsets*, Order 42 (2025), 131–156, published online 27 June 2024, [DOI 10.1007/s11083-024-09675-9](https://doi.org/10.1007/s11083-024-09675-9), [arXiv:2302.07062v2](https://arxiv.org/abs/2302.07062v2), Section 5, Equation (11) and Problem 2 ([full text, PDF page 25](https://d-nb.info/1342322959/34#page=25)).

Write \(S(n,l)\) for the set of cardinalities of maximal antichains in the Boolean lattice \(2^{[n]}\) whose members have sizes \(l\) or \(l+1\). The source establishes a necessary arithmetic form for sizes near \(\binom n{l+1}\) and its sufficiency for \(l\ge4\). Problem 2 requests sufficiency for \(l=2,3\).

**Theorem.** In fact for every \(l\ge2\) and \(n\ge l+2\), if integers \(m,t,a,b,c\) satisfy
\[
\begin{gathered}
\binom n{l+1}-(n-l-1)\left\lceil\frac{n-l}{2}\right\rceil
<m<\binom n{l+1},\\
m=\binom n{l+1}-t(n-l-1)+\binom a2+\binom b2+c,\\
1\le t\le n-l+1,\qquad a\ge b\ge c\ge0,\qquad
1\le a+b\le t,
\end{gathered}
\]
then \(m\in S(n,l)\).

This answers Problem 2 in full. Combined with the source's necessary arithmetic form and its interval theorem for \(l=2\), this also determines the entire set \(S(n,2)\): all integers in the source's interval from its minimum through \(\binom n3-(n-3)\lceil(n-2)/2\rceil\), the above arithmetic-form values in the remaining open interval, and \(\binom n3\). The cases \(l\ge3\) below the known interval remain separate questions (Problems 1, 3 and 4).

## 2. A graph realization lemma

Put
\[
d=n-l-1,\qquad N=d+3,\qquad
h=\left\lceil\frac{d+1}{2}\right\rceil,\qquad
D=td-\binom a2-\binom b2-c.
\]
Our assumptions say \(0<D<dh\), \(1\le t\le d+2\). If \(d=1\) (or \(d=0\) under an extended domain), no integer \(D\) satisfies this condition. Assume \(d\ge2\).

We construct a triangle-free graph \(L\) on \(N\) vertices such that every nonedge of \(L\) lies in a triangle of its complement \(\overline L\), and
\[
d\,e(L)-\sum_{v\in V(L)}\binom{\deg_L(v)}2=D. \tag{1}
\]

First suppose \(t\le d\). If \(b=0\), use a star of degree \(a\) and a disjoint matching of size \(t-a\). (Then \(c=0\).) This requires
\[
v_0=1+2t-a
\]
vertices. If \(b\ge1\), use two distinct nonadjacent centers of stars of degrees \(a,b\), exactly \(c\) common leaves, and all other leaves distinct, together with a vertex-disjoint matching of size \(t-a-b\). This requires
\[
v_0=2+2t-a-b-c.
\]
In both constructions, the number of edges is \(t\), and all vertices other than the centers and common leaves have degree at most one. A common leaf has degree two. Thus \(L\) is triangle-free, and its sum in (1) is exactly \(\binom a2+\binom b2+c\).

We must justify that the construction fits on \(N\) vertices. The following argument in fact applies for every \(1\le t\le d+2\). Write \(q=2t-d-2\). Suppose \(v_0>N=d+3\).

* If \(b=0\), then \(a\le q-1\); since \(a\ge1\), \(q\ge2\).
* If \(b\ge1\), then \(s+c\le q\), where \(s=a+b\ge2\), so \(q\ge2\). Also
\[
\binom a2+\binom b2+c\le\binom{s-1}2+1.
\]
Indeed, the difference between the right and left sides is \((a-1)(b-1)+1-c\ge0\), using \(a\ge b\ge c\) (when \(a=1\), \(b=1\); otherwise \((a-1)(b-1)+1\ge b\)).

In either case,
\[
D\ge td-\binom{q-1}2-1
=td-\frac{(2t-d-3)(2t-d-4)}2-1.
\]
The right side is a concave quadratic in the real variable \(t\), and \(q\ge2\) puts \(t\) in the interval \([(d+4)/2,d+2]\). At its two endpoints the values are respectively
\[
\frac{d(d+4)}2-1,\qquad
\frac{d(d+3)}2-1.
\]
Both are at least \(d(d+2)/2\ge dh\), since \(d\ge2\). Concavity yields \(D\ge dh\), a contradiction. Thus \(v_0\le N\), and we add isolated vertices to reach \(N\).

For \(t\le d=N-3\), every nonedge \(xy\) of \(L\) has a common nonneighbor distinct from \(x,y\): among the \(N-2\) other vertices, at most \(t\) are adjacent to at least one of \(x,y\), since each such vertex uses an incident edge of \(L\). Hence some \(z\) is adjacent to neither. This proves the required complement-triangle condition.

It remains to treat \(t=d+1,d+2\). If \(a<t\), then \(\binom a2+\binom b2+c\le\binom{t-1}2+1\), by the preceding inequality when \(b>0\), and directly when \(b=0\). For either of these two values of \(t\), this gives
\[
D\ge td-\binom{t-1}2-1
=\frac{d(d+3)}2-1\ge dh,
\]
again impossible. Therefore \(a=t,b=c=0\).

* If \(t=d+1\), replace the proposed star by one with \(d\) edges. Its deficit is unchanged, since
\[
(d+1)d-\binom{d+1}2=d^2-\binom d2.
\]
It now has at most \(N-3\) edges, so the complement-triangle argument applies.
* If \(t=d+2=N-1\), take the full spanning star. Its complement consists of an isolated center and a complete graph on \(N-1\ge3\) leaves, so every complement edge lies in a triangle.

This proves (1) and the desired graph properties in every case.

## 3. Lift the graph to levels l and l+1

Partition \([n]\) into a fixed core \(C\) of size \(l-2\) and the \(N=n-l+2=d+3\) graph vertices. Let
\[
\mathcal P=\{C\cup e:e\in E(L)\}
\]
be the lower members. Let \(\mathcal Q\) consist of all \((l+1)\)-sets containing no member of \(\mathcal P\). By definition \(\mathcal P\cup\mathcal Q\) is an antichain, and any omitted upper-level set contains a selected lower-level set.

Every omitted lower-level set \(R\) is contained in some member of \(\mathcal Q\).

* If \(C\subseteq R\), then \(R=C\cup\{x,y\}\) for a nonedge \(xy\) of \(L\). The complement-triangle property gives \(z\notin\{x,y\}\) such that neither \(xz\) nor \(yz\) is an edge of \(L\). Then \(R\cup\{z\}\) contains no member of \(\mathcal P\).
* If \(C\not\subseteq R\), choose a core point \(z\in C\setminus R\), and any point \(x\notin R\cup\{z\}\), which exists because \(n-l\ge2\). Then \(R\cup\{x\}\) still misses \(z\), and hence contains no member of \(\mathcal P\).

Thus the family is maximal on the two consecutive levels, and it is also maximal in the entire Boolean lattice: any smaller set extends to a lower-level set, and any larger set contains an upper-level set, so either is comparable to a selected member by the two-level maximality.

Finally let \(\sigma\) be the number of three-sets on \(V(L)\) containing an edge of \(L\). These correspond bijectively to upper-level sets excluded from \(\mathcal Q\). Each edge is contained in \(N-2=d+1\) three-sets. Since \(L\) is triangle-free, a three-set contains at most two edges of \(L\); the number containing exactly two is \(\sum_v\binom{\deg_L(v)}2\), counting their common vertex. Hence
\[
\sigma=(d+1)e(L)-\sum_v\binom{\deg_L(v)}2.
\]
Using (1), we obtain exactly
\[
|\mathcal P\cup\mathcal Q|
=e(L)+\binom n{l+1}-\sigma
=\binom n{l+1}-D=m.
\]
This completes the proof. \(\square\)

## 4. Verification and priority

The proof is elementary and valid for all parameters, not merely asymptotically. The companion checker tests every admissible arithmetic parameter tuple with \(1\le d\le80\) (1,052,675 tuples); for \(d\le18\) it explicitly constructs the graph, counts the upper shadow, and checks every complement edge has a common complement neighbor. For larger \(d\) it checks the vertex-count and exceptional-parameter inequalities. These checks are diagnostics, not premises of the proof.

The original full problem text and Equation (11) were read in the publisher's article text archived at Deutsche Nationalbibliothek, PDF page 25; visual screenshot retrieval was unavailable. Scoped searches for a solution to Problem 2 and for the flat upper-level spectrum found the original article and related earlier work but no direct published resolution of the two missing levels. The original source itself notes sufficiency for \(l\ge4\), which is not claimed new. The new candidate is a constructive proof covering both missing levels, and it also supplies a uniform simpler construction for the higher levels. Independent review and wider priority verification are required before promotion or counting.
