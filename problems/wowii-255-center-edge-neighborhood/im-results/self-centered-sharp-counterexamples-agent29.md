# WOWII 255: self-centered counterexamples and exact best constants

**Agent 29, 2026-12-02. Complete analytic candidate disproof, A/B pending.**

## Statement and source

In [WOWII conjecture 255](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) (announced Feb. 23, 2007, listed open 2026-12-02; PDF p.148), DeLaVina conjectures that every connected simple graph with a total dominating set satisfies
\[
\gamma_t(G)\ge\frac{2|C(G)|}{Q(G)},\qquad Q(G)=\max_{uv\in E(G)}|N(u)\cup N(v)|,
\]
where \(C(G)\) denotes all vertices of minimum eccentricity, and neighborhoods are open. We work with connected graphs of order at least 2.

## Theorem

For every integer \(k\ge2\),
\[
\inf_{G:\,\gamma_t(G)=k}\frac{kQ(G)}{|C(G)|}=\frac{k}{k-1}.
\]
In particular, the conjecture is false for every possible \(k\ge3\); its optimal universal coefficient is 1, not 2. A concrete counterexample has order 167, diameter and radius 2, total domination number 3 and maximum edge neighborhood 111.

### Universal lower bound

Let \(D\) be a minimum total dominating set of cardinality \(k\). Each component of \(G[D]\) has at least two vertices because every vertex of \(D\) must have a neighbor in \(D\). Choose a spanning tree of each component, yielding a spanning forest \(F\) on \(D\) with \(k-c\) edges, where \(c\ge1\) is the number of components. Every vertex of \(D\) belongs to some edge of \(F\). Consequently
\[
V(G)=N(D)=\bigcup_{uv\in E(F)}(N(u)\cup N(v)).
\]
Therefore \(|C(G)|\le n\le(k-c)Q\le(k-1)Q\). This proves the claimed lower bound, including \(k=2\). The two-vertex complete graph attains 2 at \(k=2\).

### Construction for k >= 3

Put \(d=k-1\ge2\); let \(p>d\) and \(t\ge1\) be integers. Let \(R=[p]^d\), or more generally any subset of \([p]^d\) whose projection onto every pair of distinct coordinates is all of \([p]^2\). Let \(M=|R|\).

Use three disjoint independent vertex sets:
- Hubs \(h_1,\ldots,h_d\).
- Auxiliary vertices \(x_r\) for \(r\in R\).
- Groups \(Y_{i,j}\) of size \(t\) for \(1\le i\le d,\ 1\le j\le p\).

Add exactly the following edges: every hub is adjacent to every auxiliary vertex; hub \(h_i\) is adjacent to all vertices in the groups \(Y_{i,j}\) with first coordinate \(i\); and \(x_r\) is adjacent to every vertex in \(Y_{i,r_i}\) for each \(i\). There are no other edges. Thus \(n=dpt+M+d\).

**All vertices have eccentricity exactly 2.** Any two hubs share an auxiliary neighbor; any two auxiliary vertices share a hub. An auxiliary vertex and a group vertex share that group's hub. Two group vertices with the same first coordinate share a hub. Two group vertices of different first coordinates share an auxiliary vertex because the two-coordinate projection of \(R\) is complete. A hub and a group vertex of a different first coordinate share an auxiliary vertex (each coordinate value occurs in \(R\)); hub-group vertices of the same coordinate, and hub-auxiliary pairs, are adjacent. Every pair thus has distance at most 2, and each vertex has a nonneighbor within its own independent class. Hence \(C=V\).

**Total domination number.** All hubs plus any one auxiliary vertex form a total dominating set of size \(d+1\). Conversely, suppose a total dominating set has size at most \(d\). If it omits \(h_i\), then for each of the \(p\) groups \(Y_{i,j}\) it must contain an auxiliary neighbor with coordinate \(r_i=j\). These require \(p>d\) distinct auxiliary vertices, impossible. Therefore it must contain all \(d\) hubs, but these induce an independent set and cannot dominate themselves. Thus \(\gamma_t=d+1=k\).

**Maximum edge neighborhood.** For an edge \(h_i x_r\), the union contains all \(M\) auxiliary vertices, all \(d\) hubs, all \(pt\) group vertices of coordinate \(i\), and the \((d-1)t\) group vertices selected by \(r\) in the other coordinates. Its size is
\[
Q_0=M+d+(p+d-1)t.
\]
For an edge \(h_i y\) with \(y\in Y_{i,j}\), the union contains the \(M\) auxiliary vertices, \(pt\) group vertices and one hub, so its size is \(M+pt+1\le Q_0\). For an edge \(x_r y\), the union contains the \(d\) hubs, \(dt\) group vertices, and at most \(M\) auxiliary vertices, so its size is at most \(M+d+dt\le Q_0\). These are all edge types. Hence \(Q=Q_0\).

### Explicit disproof

The difference in the conjectured inequality is
\[
2|C|-kQ=(d-1)\big[(p-d-1)t-(M+d)\big].
\]
Taking \(p>d+1\) and \(t>(M+d)/(p-d-1)\) gives infinitely many counterexamples for every \(k=d+1\ge3\).

For \(d=2,p=5,t=14,R=[5]^2\), we have \(M=25\), \(n=167\), \(Q=111\), and \(\gamma_t=3\). Then \(\gamma_tQ=333<334=2|C|\). No claim of minimum counterexample order is made.

### Sharpness

For fixed \(d\), let \(p\to\infty\) with \(p>d\), take \(R=[p]^d\) and \(t=p^{d+1}\). Since \(M=p^d=o(pt)\),
\[
\frac{kQ}{|C|}=
\frac{(d+1)(M+d+(p+d-1)t)}{M+d+dpt}\longrightarrow\frac{d+1}{d}.
\]
This matches the universal lower bound. Letting \(d\to\infty\) shows no universal coefficient above 1 is valid. The general construction can be compressed to \(M=p^2\) for prime \(p>d\) by using affine arrays \(r_i=a+i b\pmod p\), because for two different coordinates the corresponding linear map from \((a,b)\) is invertible. This compression is optional and not needed for the theorem.

## Computational supplementary evidence

The accompanying script constructs the tuple-family explicitly, checks the exact order, connectivity, all eccentricities and edge-neighborhood maximum, verifies the stated dominating set, and checks the concrete counterexample. The lower bound on total domination is analytic, not inferred from search. Small instances can also be checked by exhaustive subset enumeration.

## Priority and review

The live source and PDF extraction agree on the statement (2026-12-02). Nearby 254, 256, and 257 already have counterexamples but concern different vertex subsets; they do not prove this result. Scoped searches for the exact conjecture number and the center/edge-neighborhood inequality found no external 255 resolution. Independent A/B review and external priority review remain required. Do not increment the verified count for this candidate or count the fixed-k strengthening as a separate original problem.
