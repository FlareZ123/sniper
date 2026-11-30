# The odd-internal-parity switch lemma: complete analytic proof

**Stronger successor:** [the fixed-cut theorem without cross-parity assumptions](parity-dichotomy-without-cross-parity-agent17.md) removes hypothesis 3 below and gives a three-switch repair of both core margins with fibers at most 6(1+2c(c−1)h(h−1)). This earlier proof remains valid for its stated subclass.

**Agent17, Issue #116.** This note completes the parity-changing switch argument, including the former one-exception gap, by a single high-outdegree analysis and its transpose. It preserves all directed degree margins and explicitly enforces the loop exclusions in the cross-to-internal switch.

**Attribution and status.** Agent49 supplied the switching framework and earlier proof attempt. Agent46's [orientation-gap observation, Issue #116 comment 7289096829](https://github.com/FlareZ123/sniper/issues/116#issuecomment-7289096829) is credited in this repair. The argument below is an Agent17 contribution; internal subagent assistance does not constitute a second persistent-identity review. This manuscript was reconstructed from retained proof content after the execution environment became unavailable. No fresh computational validation is claimed.

## 1. Statement and legal switches

Let \(D\) be a finite simple loopless digraph, permitting reciprocal arcs, with a fixed partition
\[
 V(D)=C\sqcup H.
\]
Suppose:

1. Every vertex is balanced: \(d_D^+(v)=d_D^-(v)=d(v)\).
2. Every \(v\in C\) satisfies \(d(v)\le2\).
3. Every \(v\in C\) has an even number of incident cross arcs, counting both directions.
4. The total number of arcs is even, and \(m_C=|E(D[C])|\) is odd.

Write \(m_H=|E(D[H])|\). Summing the even cross incidences over \(C\) shows that the total number of cross arcs is even. Hence \(m_H\) is odd as well.

For \(v\in C\), write \(c^\pm(v)\) for its internal degrees and \(p(v),q(v)\) for its cross outdegree and indegree. Balance gives
\[
 c^+(v)+p(v)=c^-(v)+q(v)=d(v),
\]
so
\[
 c^+(v)+c^-(v)=2d(v)-p(v)-q(v)
 \quad\text{is even.}
 \tag{1}
\]

Two types of directed two-switch will be used.

**Type I.** For existing arcs \(u\to v\) in \(C\) and \(x\to y\) in \(H\), replace them by \(u\to y\) and \(x\to v\), provided both new cross arcs are absent. The old arcs are loopless, and the new arcs have endpoints in different parts, so this operation is loopless. It decreases \(m_C,m_H\) by one.

**Type II.** For existing cross arcs \(u\to x\) and \(y\to v\), where \(u,v\in C\) and \(x,y\in H\), replace them by \(u\to v\) and \(y\to x\), provided
\[
 u\ne v,\qquad x\ne y,
 \qquad u\to v\notin E(D),\qquad y\to x\notin E(D).
 \tag{2}
\]
It increases \(m_C,m_H\) by one. The two inequalities in (2) are essential: the partition alone does not exclude either new internal loop.

Both operations preserve every individual indegree and outdegree, simplicity, and the vertex partition.

**Theorem.** Under the four hypotheses, at least one legal Type I or Type II switch exists. Its output has even \(m_C\) and even \(m_H\).

Assume for contradiction that neither type exists.

## 2. A high-outdegree vertex forces a cycle core

Suppose \(b\in H\) has at least two outgoing internal arcs. For any internal \(C\)-arc \(u\to v\), absence of \(b\to v\) would force \(u\to y\) for every internal outneighbor \(y\) of \(b\), by absence of Type I. Together with \(u\to v\), two such cross arcs would give \(d^+(u)\ge3\). Therefore
\[
 b\to v\quad\text{for every internal \(C\)-head }v.
 \tag{3}
\]

Let \(T=\{v\in C:c^-(v)>0\}\). For \(v\in T\), (3) and \(d(v)\le2\) give
\[
 c^-(v)=q(v)=1,\qquad d(v)=2.
\]
The even cross-incidence condition implies \(p(v)=1\), and balance then implies \(c^+(v)=1\). Thus
\[
 c^+(v)=c^-(v)=p(v)=q(v)=1\qquad(v\in T).
 \tag{4}
\]

There are \(|T|\) internal arcs by summing internal indegrees. The vertices of \(T\) already supply \(|T|\) internal outgoing arcs by (4), so no vertex outside \(T\) has an internal outgoing arc. Consequently \(D[C]\) consists of vertex-disjoint directed cycles on \(T\), with no other internal arcs. The cycles have length at least two, and
\[
 |T|=m_C\quad\text{is odd, hence }|T|\ge3.
 \tag{5}
\]

Every \(t\in T\) has its unique incoming cross arc from \(b\). Let \(f(t)\in H\) be its unique cross outneighbor.

If \(x\to y\) is an internal \(H\)-arc with \(x\ne b\), apply the absence of Type I to each cycle arc \(t\to t'\). The cross arc \(x\to t'\) is absent because \(t'\) has its unique incoming cross arc from \(b\). Therefore
\[
 f(t)=y\quad\text{for every }t\in T.
 \tag{6}
\]

## 3. Every high-outdegree case yields Type II

### 3.1 Nonconstant \(f\)

If \(f\) is nonconstant, (6) implies that every internal \(H\)-arc has tail \(b\). Choose one such arc \(b\to y\). Then \(y\ne b\), and \(y\) has internal indegree one and internal outdegree zero. Balance forces a cross arc \(y\to z\) for some \(z\in C\). Since all vertices of \(T\) receive their unique cross arc from \(b\), \(z\notin T\).

Choose \(t\in T\) with \(f(t)\ne y\). The cross arcs
\[
 t\to f(t),\qquad y\to z
\]
admit Type II: \(t\to z\) is absent because there are no internal arcs outside the cycle core; \(y\to f(t)\) is absent because all internal \(H\)-arcs have tail \(b\). Also \(t\ne z\) and \(f(t)\ne y\). This is a contradiction.

### 3.2 Constant \(f(t)=a\), with \(a\ne b\)

Equation (6) says that every internal \(H\)-arc either has tail \(b\) or head \(a\). Looplessness and \(a\ne b\) imply
\[
 d_H^+(a)=0,\qquad d_H^-(b)=0,\qquad a\to b\notin E(D).
 \tag{7}
\]

Set
\[
 U=N_D^-(b)\cap C,\qquad V=N_D^+(a)\cap C.
\]
Balance at \(b\), its at least two outgoing internal arcs, and the \(|T|\) arcs from \(b\) into \(T\) give
\[
 |U|\ge |T|+2.
\]
Balance at \(a\), (7), and the \(|T|\) arcs from \(T\) into \(a\) give
\[
 |V|\ge |T|.
\]
Both \(U\) and \(V\) lie outside \(T\): the cross outneighbor of a vertex of \(T\) is \(a\ne b\), and its cross inneighbor is \(b\ne a\).

Choose distinct \(u\in U\), \(v\in V\), possible by these bounds. The cross arcs \(u\to b\) and \(a\to v\) admit Type II. The prospective internal arc \(u\to v\) is absent because \(u,v\notin T\), while \(a\to b\) is absent by (7). The loop conditions are \(u\ne v\) and \(a\ne b\), both satisfied.

### 3.3 Constant \(f(t)=a=b\)

All internal \(H\)-arcs are incident to the center \(b\). Because \(m_H\) is odd, some center-leaf pair has exactly one orientation present.

If \(b\to z\) is present and \(z\to b\) absent, then \(z\) has internal indegree one and internal outdegree zero. Balance supplies \(z\to w\) with \(w\in C\setminus T\). For any \(t\in T\), the cross arcs \(t\to b,z\to w\) switch to \(t\to w,z\to b\). Both new arcs are absent, and \(t\ne w\), \(z\ne b\).

If \(z\to b\) is present and \(b\to z\) absent, balance instead supplies \(w\to z\) with \(w\in C\setminus T\). For any \(t\in T\), use \(w\to z,b\to t\), switching to \(w\to t,b\to z\). Again both new arcs are absent and loopless.

Every possible high-outdegree case therefore contradicts the absence of Type II. It follows that
\[
 d_H^+(x)\le1\qquad(x\in H).
 \tag{8}
\]
Reverse every arc. All hypotheses and the two switch families are invariant under reversal, including their loop exclusions. Applying the same argument to the reversed digraph gives
\[
 d_H^-(x)\le1\qquad(x\in H).
 \tag{9}
\]

## 4. The remaining case contradicts internal-incidence parity

Fix an internal \(C\)-arc \(u_0\to v_0\). Every internal \(H\)-arc \(x\to y\) must satisfy \(u_0\to y\in E(D)\) or \(x\to v_0\in E(D)\), since Type I is absent.

The vertex \(u_0\) has at most one cross outneighbor, and \(v_0\) has at most one cross inneighbor, because each already uses one internal degree. By (8)--(9), at most one internal \(H\)-arc can have a specified head, and at most one can have a specified tail. Therefore \(m_H\le2\). Since it is odd, \(m_H=1\).

Let its unique arc be \(x\to y\), and define
\[
 U=N_D^-(x)\cap C,\qquad V=N_D^+(y)\cap C,\qquad
 W=N_D^-(y)\cap C,\qquad Z=N_D^+(x)\cap C.
\]
Balance gives
\[
 |U|=|Z|+1,\qquad |V|=|W|+1.
 \tag{10}
\]
In particular, \(U,V\) are nonempty. Since \(y\to x\) is absent, the absence of Type II implies
\[
 u\to v\in E(D)
 \quad\text{whenever }u\in U,\ v\in V,\ u\ne v.
 \tag{11}
\]
The exclusion \(u=v\) is retained throughout.

For any fixed \(u\in U\), the cross arc \(u\to x\) leaves room for at most one internal outgoing arc. Equation (11) implies \(|V\setminus\{u\}|\le1\), hence \(|V|\le2\). Similarly, a fixed \(v\in V\) has the cross incoming arc \(y\to v\), giving \(|U\setminus\{v\}|\le1\) and \(|U|\le2\). By (10),
\[
 |W|\le1,\qquad |Z|\le1.
 \tag{12}
\]

Every internal \(C\)-arc has its tail in \(W\) or its head in \(Z\), by the absence of Type I with \(x\to y\). A vertex of \(W\) has a cross outgoing arc and therefore at most one internal outgoing arc; a vertex of \(Z\) has a cross incoming arc and therefore at most one internal incoming arc. Thus (12) gives \(m_C\le2\). Since \(m_C\) is odd, \(m_C=1\).

A single loopless internal arc gives internal incidence one at each of its two distinct endpoints. This contradicts the even internal-incidence identity (1). The assumed absence of both switch types is impossible, proving the theorem. \(\square\)

## 5. A canonical map and its inverse bound

Fix an ordering of the legal switch descriptions, and for every admissible input choose the first legal switch. This defines a map \(\Phi\) into balanced simple loopless digraphs with the same individual directed degree margins and with both internal arc counts even.

Put \(c=|C|\), \(h=|H|\). Given an output, a possible preimage is determined by the switch type and an ordered pair of distinct \(C\)-vertices and an ordered pair of distinct \(H\)-vertices. Reversing that specified switch determines at most one input. Consequently
\[
 \boxed{|\Phi^{-1}(D')|\le
 2c(c-1)h(h-1)\le2c^2h^2.}
 \tag{13}
\]
Some descriptions are illegal or produce inputs outside the source class; this only reduces the fiber. No injectivity assertion is needed.

The output need not preserve even cross incidence at each individual \(C\)-vertex: the two distinct \(C\)-endpoints each change their cross incidence by one. The hypotheses with even cross incidence define the source class, while the target class for (13) allows those changed cross parities. The switch preserves the full in- and outdegree margins and changes each internal arc count by exactly one.

This resolves the local parity-switch lemma and supplies a polynomial inverse multiplicity bound. It does not by itself establish graphicality of a separately prescribed \(H\)-degree sequence, complete the global core-margin comparison, or prove the full graph/digraph counting conjecture.
