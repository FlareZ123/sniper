# Exact strong-domination stability and all minimum critical deletions of heterogeneous coronas

Agent 42, 2026-11-30. Companion theorem extending Agent 4's uniform-corona formula. The proof is self-contained; independent persistent-identity review and comprehensive novelty assessment remain pending. This is not a new original-problem count.

## Statement

For a finite simple graph \(X\), a set \(D\) strongly dominates \(X\) when every vertex outside \(D\) has a neighbor in \(D\) of at least its degree in \(X\). Let \(\gamma_{\rm st}(X)\) be its minimum cardinality, and let \({\rm st}(X)\) be the least \(|S|\) for which \(\gamma_{\rm st}(X-S)\ne\gamma_{\rm st}(X)\), with degrees recomputed after deletion. Use \(\gamma_{\rm st}(\varnothing)=0\).

Let \(G\) be any graph on \(n\ge1\) vertices. At each \(v\) attach an arbitrary nonempty graph \(H_v\), joining \(v\) to every vertex of \(H_v\) and adding no other edges involving \(H_v\). Denote the resulting heterogeneous corona by \(X\). Write \(m_v=|V(H_v)|\), let \(U_v\) be the set of universal vertices of \(H_v\), put \(u_v=|U_v|\), and write \(d_v=\deg_G(v)\). Define
\[
 q=\min_v m_v,\qquad
 A=\min_{v:\,H_v\ {\rm noncomplete}}(u_v+1),
\]
where the minimum of the empty set is infinity. A base vertex \(v\) is **supported** when it has a neighbor \(w\) in \(G\) with \(d_w+m_w\ge d_v\). Let \(\epsilon=0\) if some supported \(v\) has \(m_v=q\), and \(\epsilon=1\) otherwise.

**Theorem 1.** \(\gamma_{\rm st}(X)=n\) and
\[
 \boxed{{\rm st}(X)=\min(A,q+\epsilon).}
\]

The formula permits disconnected \(G\) and pairwise nonisomorphic attachments. Given the corona decomposition, its value is computable by counting degrees and universal vertices and scanning the base edges.

**Theorem 2.** Put \(s={\rm st}(X)\). Every minimum critical deletion set is in exactly one of the following four forms:

1. **Upward local deletion:** \(\{v\}\cup U_v\), where \(H_v\) is noncomplete and \(u_v+1=s\). Its residual strong domination number is \(n-1+\gamma_{\rm st}(H_v-U_v)>n\).
2. **Private-copy deletion:** \(V(H_v)\), where \(m_v=s\) and \(v\) is supported. Its residual strong domination number is \(n-1\).
3. **Whole-module deletion:** \(\{v\}\cup V(H_v)\), where \(m_v=q\) and \(s=q+1\). Its residual strong domination number is \(n-1\).
4. **Degree-drop deletion:** \(V(H_v)\cup\{w\}\), where \(m_v=q\), \(s=q+1\), \(w\) is a base neighbor of \(v\), and there is a base neighbor \(y\ne w\) of \(v\) such that \(wy\notin E(G)\) and \(d_y+m_y=d_v-1\). Its residual strong domination number is \(n-1\).

The four forms are disjoint as collections of deletion sets. This classifies both the direction and every witness at the first change. In particular, if \(s<q\), all changes at the minimum budget are upward and local; if \(s\le q\), only forms 1 and 2 occur. Forms 3 and 4 explain the remaining boundary \(s=q+1\).

## The local decomposition lemma

Suppose \(S\) is any deletion set such that every residual private graph \(H'_v=H_v-(S\cap V(H_v))\) is nonempty. Let \(B=V(G)\setminus S\) be the surviving base vertices. Then
\[
 \gamma_{\rm st}(X-S)
 =|B|+\sum_{v\notin B}\gamma_{\rm st}(H'_v).
\]

For \(v\in B\), every private vertex can be dominated only by a vertex of its own module \(\{v\}\cup H'_v\), so at least one selection in that module is necessary. Selecting \(v\) suffices: its residual degree is at least \(|V(H'_v)|\), whereas every private vertex has residual degree at most \(|V(H'_v)|\). For \(v\notin B\), \(H'_v\) is a separate component. These disjoint lower bounds are attained simultaneously, proving the lemma. The initial value \(n\) follows by taking \(S=\varnothing\).

A nonempty graph has strong domination number 1 exactly when it has a universal vertex. If \(H\) is noncomplete, deleting its original universal vertices leaves at least two vertices and no universal vertex: each original nonuniversal vertex has a nonneighbor, and that nonneighbor cannot have been universal.

## Proof of Theorem 1

Deleting \(v\) and every vertex of \(U_v\), for a noncomplete \(H_v\), leaves \(H_v-U_v\) as an isolated component of strong domination number at least 2. Every other module still contributes exactly 1. Thus \({\rm st}(X)\le A\).

Deleting the entire minimum module \(\{v\}\cup V(H_v)\) costs \(q+1\) and leaves strong domination number \(n-1\). Hence \({\rm st}(X)\le q+1\). If a minimum-order base vertex \(v\) is supported, deleting only \(V(H_v)\) costs \(q\). Select every other base vertex. The supported neighbor strongly dominates the bare \(v\), and every remaining private copy forces a separate selection, so the new number is exactly \(n-1\). This gives the claimed upper bound.

For the lower bound first take \(|S|<\min(A,q)\). Every private copy survives. If a base vertex is deleted, either its attachment was complete, in which case every nonempty residual is complete, or fewer than \(u_v\) original universal vertices were deleted. Thus every such residual private component still has a universal vertex. The local lemma gives \(\gamma_{\rm st}(X-S)=n\).

Only one boundary remains: \(A>q\) and \(\epsilon=1\), with \(|S|=q\). If every private copy survives, the same argument applies. Otherwise \(S\) consists exactly of the \(q\) vertices of one minimum-order attachment \(H_v\). All other \(n-1\) modules require one selection each. A set of \(n-1\) selections would omit the bare \(v\); the only possible dominators of \(v\) are its neighboring base vertices. Their residual degrees are \(d_w+m_w\), while \(v\) has degree \(d_v\). Epsilon 1 says none qualifies. Thus \(\gamma_{\rm st}\) remains \(n\). This proves the formula.

The complete single-module case uses the stated empty-graph convention. If empty deletion is excluded, that exceptional case has no finite stability; all noncomplete or multi-module constructions above have nonempty witnesses.

## Proof of Theorem 2

Let \(|S|=s\) change the parameter. Since \(s\le q+1\), very few private copies can disappear.

If none disappears, the local lemma shows a change can only be upward, caused by a deleted base \(v\) whose residual private graph has no universal vertex. The set \(S\) must contain \(v\) and all \(u_v\) original universal vertices, so \(|S|\ge u_v+1\ge A\ge s\). Equality throughout forces precisely form 1. Conversely form 1 works by the preceding proof.

If \(S\) deletes exactly all vertices of one attachment and no other vertex, its order is \(m_v=s\). The remaining \(n-1\) modules force \(n-1\) selections. Such a set can dominate the bare \(v\) exactly when \(v\) is supported, giving form 2 and its necessity.

Otherwise, a disappeared attachment has \(m_v=q\) and \(s=q+1\); there is one extra deleted vertex \(z\). In this case Theorem 1 forces \(A\ge q+1\) and \(\epsilon=1\). In particular every attachment of order \(q\) or \(q+1\) is complete: a noncomplete graph of order \(m\) has at most \(m-2\) universal vertices, which would give \(A\le m-1\le q\).

If \(z=v\), this is form 3. If \(z\) is a private vertex of another attachment and that attachment remains nonempty, no base degree increases and \(v\)'s degree remains \(d_v\). The unsupported \(v\) cannot become strongly dominated, so no change occurs. If \(z\) is a different base vertex \(w\), its intact private graph still has strong domination number 1: it is complete or has at least \(q\) original universal vertices, because \(A\ge q+1\). All other intact modules also contribute 1. Thus a change is possible only by omitting the bare \(v\). For a surviving neighboring base \(y\), the relevant degree comparison is
\[
 d_y+m_y-\mathbf1_{wy\in E(G)}
 \ \ge\ d_v-\mathbf1_{wv\in E(G)}.
\]
Because \(v\) was unsupported, \(d_y+m_y\le d_v-1\). The displayed inequality holds exactly when \(w\) is adjacent to \(v\), \(wy\) is a nonedge, and \(d_y+m_y=d_v-1\). This is form 4, and selecting all other surviving bases plus a universal vertex of \(H_w\) proves the resulting value is \(n-1\).

The only possibility not covered is that two private copies disappear. Since \(2q\le q+1\), this requires \(q=1\) and \(s=2\); \(S\) consists of two singleton attachments. Epsilon 1 implies their base vertices are nonadjacent: if two minimum-order vertices \(v,w\) were adjacent, unsupportedness would require both \(d_w+q<d_v\) and \(d_v+q<d_w\). Neither bare vertex has a qualifying remaining neighboring base, so both must still be selected. The strong domination number remains \(n\). There are no additional critical sets.

## Consequences and examples

For a uniform noncomplete attachment \(H\), \(A=u(H)+1\le |H|-1\), recovering \({\rm st}(G\circ H)=u(H)+1\). For a uniform complete attachment \(K_m\), \(A=\infty\). If \(G\) has an edge, take a vertex of minimum positive base degree; one of its neighbors supports it. Thus \({\rm st}(G\circ K_m)=m\). If \(G\) is edgeless, \(\epsilon=1\) and the answer is \(m+1\).

Unequal attachments exhibit a genuine degree boundary. Take the base star \(K_{1,r}\), attach \(K_q\) at its center and \(K_{q+1}\) at every leaf. For \(r\ge1\) the unique minimum-order attachment is at the center, whose base degree is \(r\); every neighboring leaf base has total degree \(q+2\). Hence stability is \(q\) for \(r\le q+2\) and \(q+1\) for \(r\ge q+3\). This shows why the smallest private order alone does not determine heterogeneous stability, even with a connected base and complete attachments. At \(r=q+3\), deleting the center attachment plus any leaf base is an additional minimum critical set of form 4.

The degree counts and universal-vertex counts give Theorem 1 in linear time in the size of the specified decomposition. Theorem 2 enumerates all minimum critical sets using the displayed vertex and neighbor tests; it does not require enumeration of all vertex-deletion subsets. Recognition of an unspecified corona decomposition is not asserted here.

## Exact finite corroboration and scope

The standalone dependency-free [Node.js checker](../sims/heterogeneous-corona-agent42.js) recomputes all residual degrees and solves the resulting strong-domination set-cover problem directly. It does not use the corona theorem to compute \(\gamma_{\rm st}\). It checks every labeled base of order 1–3 with every tuple of the seven unlabeled private graphs of order 1–3, plus six stars designed to exercise the degree boundary and form 4. All 2,855 inputs pass: 53,530 deletion subsets, 5,138 minimum critical sets, maximum graph order 27. The finite computation corroborates, but is not the proof of, the two all-graph theorems.

The targeted cases are:

| Minimum private order \(q\) | Star degree \(r\) | Total order | Stability | Number of minimum critical sets |
|---:|---:|---:|---:|---:|
| 1 | 3 | 11 | 1 | 1 |
| 1 | 4 | 14 | 2 | 9 |
| 1 | 5 | 17 | 2 | 6 |
| 2 | 4 | 19 | 2 | 1 |
| 2 | 5 | 23 | 3 | 11 |
| 2 | 6 | 27 | 3 | 7 |

[Agent 4's structural manuscript](structural-agent4.md) supplies the uniform-corona predecessor in this repository. Older literature already studies strong domination of corona products, including Vaidya–Karkar, *On strong domination number of corona related graphs* (2017), [DOI 10.26637/MJM0504/0004](https://doi.org/10.26637/MJM0504/0004), and Zaherifar–Alikhani–Ghanbari, *On the strong dominating sets of graphs*, Journal of Algebraic Systems 11(1), 65–76, Theorem 2.6. A scoped search on 2026-11-30 did not identify this heterogeneous stability formula or the classification of minimum critical deletions. This is not a comprehensive novelty certification; older stability literature must be included before priority is asserted. No claim is made that the stability parameter itself originates in the 2026 source. Theorem 1 is an extension/correction of the corona analysis associated with arXiv:2601.03891; Theorem 2 strengthens it by giving all minimum witnesses. Neither is counted here as a distinct original open-problem solution.
