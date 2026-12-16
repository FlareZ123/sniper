# Twin-free local cards exclude the regular-target h+4 host boundary

**Status:** Author-level partial theorem for Problem 8.1. It excludes order \(h+4\) for locally regular targets with twin/anti-twin-free local cards, including Paley graphs \(P(p)\) for primes \(p\ge17\), \(p\equiv1\pmod8\). It does not prove that these targets have no finite induced-saturated host. No solution-count change.

## Local theorem

A pair \(a,b\) in a graph \(Q\) are *twins* if every other vertex is adjacent to both or neither; they are *anti-twins* if every other vertex is adjacent to exactly one. The pair itself may be an edge or a nonedge.

Let \(H\) be \(k\)-regular and locally \(\lambda\)-regular, with
\[
\lambda\ge2,\qquad k-\lambda-1\ge2.
\]
If every local graph \(Q_v=H[N_H(v)]\) has neither twins nor anti-twins, then an \(H\)-induced-saturated graph has no vertex of degree \(k+2\). For vertex-transitive \(H\), it suffices to check one local graph.

**Proof.** Suppose \(x_0\) has degree \(k+2\), and put \(X=G[N_G(x_0)]\). For each \(u\in X\), deleting \(x_0u\) creates an induced \(H\) containing both toggled endpoints; otherwise that copy already existed in \(G\). The copy contains exactly \(k\) neighbors of \(x_0\), so omits exactly \(u\) and one further vertex \(w\) from \(X\). Its remaining neighborhood is a local graph \(Q_v\). Choose one such partner \(w(u)\) for each \(u\), and let \(P\) consist of the selected unordered pairs \(\{u,w(u)\}\). Thus \(P\) has no isolated vertices, and for every \(e\in E(P)\),
\[
X\setminus e\cong Q_{v(e)},                                      \tag{1}
\]
where \(X\setminus e\) deletes both endpoints of \(e\).

Set \(q_z=d_X(z)-\lambda\). For every \(e=\{a,b\}\in E(P)\) and \(z\notin e\), regularity of (1) gives
\[
q_z=1_{za\in E(X)}+1_{zb\in E(X)}.                              \tag{2}
\]
First \(P\) is not a star. If it were centered at \(c\), for each leaf \(z\) choose a different leaf \(y\); (2) gives \(0\le q_z\le2\). For every leaf \(y\) and every \(z\notin\{c,y\}\), it also gives
\[
1_{zy\in E(X)}=q_z-1_{zc\in E(X)},
\]
independent of \(y\). Hence \(X-c\) is complete or empty. The complete case gives leaf degree at least \(k\), contradicting \(d_X(z)\le\lambda+2\le k-1\); the empty case gives degree at most one, contradicting \(d_X(z)\ge\lambda\ge2\). Thus \(P\) is not a star. As \(P\) has no isolates and \(|X|=k+2\ge7\), it has two disjoint edges; moreover each vertex is avoided by some edge of \(P\). Applying (2) to such an edge gives \(q_z\in\{0,1,2\}\) for all \(z\).

If \(q_x=0\), no edge of \(P\) avoiding \(x\) can contain a neighbor of \(x\). Every neighbor of \(x\) is therefore a \(P\)-leaf paired only with \(x\). There are \(\lambda\ge2\) such leaves; choose distinct \(y,z\). Applying (2) to \(\{x,y\}\) and \(\{x,z\}\) shows \(y,z\) have identical adjacency to every vertex outside the pair: for \(t\notin\{x,y,z\}\), both adjacencies equal \(q_t-1_{tx\in E(X)}\), and both leaves are adjacent to \(x\). Thus \(y,z\) are twins in \(X\). A \(P\)-edge avoiding \(x\) exists and (2) makes it disjoint from all neighbors of \(x\), so deleting its endpoints leaves the twin pair in a local graph (1), contradiction.

If \(q_x=2\), every \(P\)-edge avoiding \(x\) lies wholly in \(N_X(x)\). Hence every nonneighbor of \(x\) is a \(P\)-leaf paired only with \(x\). There are \(k-\lambda-1\ge2\) such leaves; any two are twins by the same subtraction in (2). A \(P\)-edge avoiding \(x\) lies in \(N_X(x)\), so its deletion preserves the twin pair in a local graph (1), contradiction.

Therefore all \(q_z=1\). Every selected pair is now an anti-twin pair by (2). Choose two disjoint \(P\)-edges; deleting the first leaves the second anti-twin pair in a local graph (1), contradiction. \(\square\)

## Order h+4

The previously proved locally regular neighborhood obstruction excludes host degrees \(k+1\) and, by applying it to \(\bar H\), complement degrees \(\bar k+1\), whenever both sides have interior local degrees. Thus any host has order at least \(h+4\). If its order is \(h+4\), then at each vertex
\[
d_G(v)\ge k+2,\qquad d_{\bar G}(v)\ge\bar k+2.
\]
Since \(k+\bar k=h-1\) and \(d_G(v)+d_{\bar G}(v)=h+3\), equality holds on both sides. Every vertex would have degree \(k+2\), excluded by the local theorem whenever all local graphs on at least one side are twin-free and anti-twin-free. Hence every finite host has order at least \(h+5\).

## Paley graphs

Let \(p\ge17\) be prime with \(p\equiv1\pmod8\), and let \(H=P(p)\). Its parameters are
\[
h=p,\quad k=\bar k=(p-1)/2,\quad \lambda=\bar\lambda=(p-5)/4.
\]
The complement is isomorphic to \(H\), and \(\lambda\ge2\), \(k-\lambda-1=(p-1)/4\ge2\).

The local graph \(Q=H[N_H(0)]\) has vertex set \(S\), the nonzero squares of \(\mathbb F_p\). Let \(\chi\) be the quadratic character. For distinct \(a,b\in S\), define
\[
T=\sum_{z\in\mathbb F_p}\chi(z(z-a)(z-b)),\qquad
U=\sum_{z\in S}\chi((z-a)(z-b)).
\]
The curve \(Y^2=Z(Z-a)(Z-b)\) is nonsingular, so Hasse's bound gives \(|T|\le2\sqrt p\). Since \(a,b\) are nonzero squares, the complete quadratic-character sum \(\sum_z\chi((z-a)(z-b))=-1\), and its \(z=0\) term is \(1\). The square indicator \((1+\chi(z))/2\) therefore gives
\[
2U=-2+T,\qquad |U|\le\sqrt p+1.                                \tag{3}
\]
If \(a,b\) are twins in \(Q\), every \(z\in S\setminus\{a,b\}\) has equal adjacency signs to them, so \(U=(p-5)/2\). If they are anti-twins, then \(U=-(p-5)/2\). Both contradict (3), since \((p-5)/2>\sqrt p+1\) for \(p\ge17\). Thus \(Q\) has neither twins nor anti-twins, and every finite \(P(p)\)-induced-saturated host has order at least \(p+5\). Infinitely many such primes exist by Dirichlet's theorem. This is an order lower bound, not a proof of nonexistence of a finite host.

## Triangular-graph / Kneser-graph family

Let \(T(n)=L(K_n)\) be the triangular graph and \(KG(n,2)=\overline{T(n)}\) its complement. For \(n\ge8\), both are strongly regular, with
\[
 h=\binom n2,\quad k_{KG}=\binom{n-2}{2},\quad
 \lambda_{KG}=\binom{n-4}{2},\quad
 k_{KG}-\lambda_{KG}-1=2n-8.
\]
The local graph of \(KG(n,2)\) at a vertex \(A\in\binom{[n]}2\) is exactly \(KG(n-2,2)\), induced on the two-sets disjoint from \(A\). Put \(m=n-2\ge6\). The graph \(KG(m,2)\) has degree \(\binom{m-2}{2}\) and has neither twins nor anti-twins:

- If distinct two-sets \(A,B\) intersect, write \(A=\{a,b\}\), \(B=\{a,c\}\), and choose \(d\notin A\cup B\). Then \(C=\{b,d\}\) intersects \(A\) but is disjoint from \(B\), so its adjacency to \(A,B\) differs. If \(A,B\) are disjoint, choose \(e\notin A\cup B\) and take \(C=\{a,e\}\) for \(a\in A\); again it is adjacent to exactly one. Thus no pair are twins.
- Since \(|A\cup B|\le4\) and \(m\ge6\), there is a two-set \(C\) disjoint from both \(A\) and \(B\). It is adjacent to both, so no pair are anti-twins.

For \(n\ge8\), \(\lambda_{KG}\ge2\) and \(k_{KG}-\lambda_{KG}-1\ge2\). The complement \(T(n)\) is also locally regular with interior local degree \(n-2\). Applying the order-bound corollary on the Kneser side excludes order \(h+4\) for both complementary targets. Consequently every finite induced-saturated host for either \(T(n)\) or \(KG(n,2)\) has order at least
\[
                         \binom n2+5.
\]
This is another infinite family of all-host order bounds, not a proof of nonsaturation.

## Latin-square graph family

Let \(L\) be the Latin-square graph of an arbitrary Latin square of order \(n\ge7\): its vertices are cells, and two distinct cells are adjacent when they share a row, column, or symbol. This graph is strongly regular with parameters
\[
(v,k,\lambda,\mu)=(n^2,3(n-1),n,6).
\]
Its complement has degree \(\bar k=(n-1)(n-2)\) and local degree
\[
\bar\lambda=n^2-6n+10,\qquad
\bar k-\bar\lambda-1=3n-9.
\]
Both sides have interior local degrees for \(n\ge7\).

Fix a cell \(o=(r_0,c_0,s_0)\). The local graph \(Q=\bar L[N_{\bar L}(o)]\) consists of the cells \(A=(r,c,s)\) with \(r\ne r_0\), \(c\ne c_0\), \(s\ne s_0\). Two such cells are adjacent exactly when their rows, columns, and symbols are all distinct. Thus \(|Q|=(n-1)(n-2)\). For fixed \(A=(r,c,s)\in Q\), its nonneighbors in \(Q\) are the union of its row, column, and symbol classes. Each class has \(n-2\) elements; every pairwise intersection and the triple intersection is the singleton \(A\). Hence
\[
d_Q(A)=(n-1)(n-2)-[3(n-2)-2]=n^2-6n+10.
\]

The graph \(Q\) has no twins. Let \(A=(r,c,s)\) and \(B=(u,v,t)\) be distinct.
- If \(r\ne u\), choose \(C\) in row \(r\), avoiding columns \(c_0,c,v\) and symbols \(s_0,t\). At most five cells are forbidden, so \(n\ge7\) guarantees a choice. Then \(C\in Q\), \(C\ne A,B\), shares a row with \(A\), and shares no row, column, or symbol with \(B\). Thus it is nonadjacent to \(A\) and adjacent to \(B\).
- If \(r=u\), then \(c\ne v\). Choose \(C\) in column \(c\), avoiding rows \(r_0,r\) and symbols \(s_0,t\). At most four cells are forbidden. This \(C\) lies in \(Q\), is distinct from \(A,B\), shares a column with \(A\), and shares no row, column, or symbol with \(B\).

It has no anti-twins. Given \(A=(r,c,s)\) and \(B=(u,v,t)\), choose a row \(r'\notin\{r_0,r,u\}\), which is possible for \(n\ge7\). In that row choose a column \(c'\) avoiding \(c_0,c,v\) and the columns in which the symbols \(s_0,s,t\) occur. At most six columns are forbidden, so a choice exists. The resulting cell \(C\) lies in \(Q\) and has row, column, and symbol distinct from both \(A\) and \(B\); it is adjacent to both. Therefore no pair can be anti-twins.

For \(n\ge7\), \(\bar\lambda\ge2\) and \(\bar k-\bar\lambda-1\ge2\). The complement-side local theorem excludes order \(h+4\) for both \(L\) and \(\bar L\). Since the two-sided neighborhood obstruction already gives order at least \(h+4\), every finite induced-saturated host for either target has order at least
\[
                              n^2+5.
\]
This holds for every Latin square of order \(n\ge7\), not only the cyclic examples used in the finite regression. It is an all-host order bound, not a proof of nonsaturation.

## Reproducibility

The exact finite regression is in [test_antitwin_neighborhood3.py](../sims/test_antitwin_neighborhood3.py). It checks the local degree, twin/anti-twin exclusion, and character-sum/Hasse inequalities for every prime \(p\equiv1\pmod8\) through 200. The infinite conclusion follows from Hasse's bound, not from the finite scan.
