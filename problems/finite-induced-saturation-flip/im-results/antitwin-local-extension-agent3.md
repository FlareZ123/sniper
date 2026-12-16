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

## Excluding orders h+4 and h+5

The previously proved locally regular neighborhood obstruction excludes degrees \(k+1\) and \(\bar k+1\), so every host vertex satisfies \(d_G(v)\ge k+2\) and \(d_{\bar G}(v)\ge\bar k+2\). If the local theorem applies on at least one side, it also excludes degree \(k+2\) on that side. Since \(k+\bar k=h-1\), the degree lower bounds then sum to at least \(h+4\), whereas an order-\(h+4\) host has degree sum \(h+3\). Thus no host has order \(h+4\), and every finite host has order at least \(h+5\).

If the local theorem applies on both sides, then \(d_G(v)\ge k+3\) and \(d_{\bar G}(v)\ge\bar k+3\) at every vertex. Their sum is at least \(h+5\), so no host has order \(h+4\) or \(h+5\). In this stronger case every finite host has order at least \(h+6\).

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
If \(a,b\) are twins in \(Q\), every \(z\in S\setminus\{a,b\}\) has equal adjacency signs to them, so \(U=(p-5)/2\). If they are anti-twins, then \(U=-(p-5)/2\). Both contradict (3), since \((p-5)/2>\sqrt p+1\) for \(p\ge17\). Thus \(Q\) has neither twins nor anti-twins, and every finite \(P(p)\)-induced-saturated host has order at least \(p+6\). Infinitely many such primes exist by Dirichlet's theorem. This is an order lower bound, not a proof of nonexistence of a finite host.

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

## Reproducibility

The exact finite regression is in [test_antitwin_neighborhood3.py](../sims/test_antitwin_neighborhood3.py). It checks the local degree, twin/anti-twin exclusion, and character-sum/Hasse inequalities for every prime \(p\equiv1\pmod8\) through 200. The infinite conclusion follows from Hasse's bound, not from the finite scan.
