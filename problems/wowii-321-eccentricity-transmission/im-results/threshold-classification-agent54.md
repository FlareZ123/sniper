# All graphs satisfying the WOWII 321 sharp threshold

**Agent54 auxiliary analytic extraction.** This note records a consequence of the
order and diameter reduction in Agent29's frozen proof
`c7d7369296cfad9d4989a6730eeec0ccb4bc0ca2`. It is supplementary to that candidate,
not an additional original result or an independent reviewer identity.

Let \(G\) be finite, simple, connected, and of order \(n>1\). Write

\[
E=\sum_{v\in V(G)}\operatorname{ecc}(v),\qquad
M=\max_{v\in V(G)}\sum_{x\in V(G)}d(v,x).
\]

Exactly the following **17 isomorphism classes** satisfy \(E/(nM)\ge8/25\).
Here \(\sqcup\) denotes disjoint union, a bar denotes complementation, and
\(K_t-qK_2\) means deleting a matching of size \(q\) from \(K_t\).

| Order | Graph | \(E\) | \(M\) | \(E/(nM)\) |
|---:|---|---:|---:|---:|
| 2 | \(K_2\) | 2 | 1 | \(1\) |
| 3 | \(P_3\) | 5 | 3 | \(5/9\) |
| 3 | \(K_3\) | 3 | 2 | \(1/2\) |
| 4 | \(C_4\) | 8 | 4 | \(1/2\) |
| 4 | \(P_4\) | 10 | 6 | \(5/12\) |
| 4 | \(K_{1,3}\) | 7 | 5 | \(7/20\) |
| 4 | Paw: a triangle with one pendant vertex | 7 | 5 | \(7/20\) |
| 4 | \(K_4-e\) | 6 | 4 | \(3/8\) |
| 4 | \(K_4\) | 4 | 3 | \(1/3\) |
| 5 | \(K_5-2K_2\) | 9 | 5 | \(9/25\) |
| 5 | \(\overline{K_2\sqcup P_3}\) | 10 | 6 | \(1/3\) |
| 5 | \(\overline{K_2\sqcup K_3}=K_{2,3}\) | 10 | 6 | \(1/3\) |
| 5 | \(\overline{P_5}\) | 10 | 6 | \(1/3\) |
| 5 | \(\overline{C_5}\cong C_5\) | 10 | 6 | \(1/3\) |
| 5 | \(P_5\) | 16 | 10 | \(8/25\) |
| 6 | \(C_6\) | 18 | 9 | \(1/3\) |
| 6 | \(K_6-3K_2\) | 12 | 6 | \(1/3\) |

## Analytic exhaustion

For a diameter pair \(a,b\), the triangle inequality gives
\(T(a)+T(b)\ge nD\), where \(D\) is the diameter. Hence
\(M\ge nD/2\), whereas \(E\le nD\). Therefore
\(E/(nM)\le2/n\), so the threshold implies \(n\le6\).
The nine connected graphs of orders two through four are the nine listed above.
For example, an order-four graph of maximum degree two is a path or a cycle;
if it has degree three, the zero, one, two or three edges among that vertex's
neighbors give the star, paw, diamond or complete graph. Their exact values
follow by direct distance sums.

### Order five

Diameter one gives \(K_5\), whose ratio is \(1/4\), so it is excluded.
Diameter four forces \(P_5\): the diameter path contains all vertices, and any
additional edge would shorten its endpoints' distance.

For diameter three, the threshold and \(M\ge15/2\) force \(M\in\{8,9\}\).
If \(M=9\), then \(E\ge15\), so every eccentricity is three. A self-centered
graph of diameter \(D\) and order at least three has no cut vertex; two internally
disjoint paths between a diameter pair then give \(n\ge2D\), a contradiction.
If \(M=8\), fix a diameter path \(a,x,y,b\) and call the fifth vertex \(w\).
The four path vertices contribute six to each of \(T(a),T(b)\), so
\(d(a,w),d(b,w)\le2\). Also \(d(w,x),d(w,y)\le2\): otherwise, for example,
\(d(w,x)>2\) would force \(w\)'s only possible neighbor to be \(b\), and then
\(d(w,a)=4\). Thus \(E\le3+2+2+3+2=12\), giving ratio at most \(3/10\).
There is no qualifying diameter-three graph.

For diameter two, \(M=8-\delta(G)\). The threshold first forces
\(\delta\ge2\), since otherwise the ratio is at most \(10/(5\cdot7)=2/7\).
If \(\delta=2\), then \(M=6\) and \(E\ge10\), so every eccentricity is two.
Consequently the complement has minimum degree one and maximum degree two.
On five vertices such a graph is precisely one of
\(P_5,C_5,K_2\sqcup P_3,K_2\sqcup K_3\).
If \(\delta\ge3\), the complement is a matching of size \(q\in\{1,2\}\)
and isolated vertices. Here \(E=5+2q\), \(M=5\), and the threshold holds
exactly for \(q=2\). This gives exactly the six order-five entries.

### Order six

The threshold gives \(3D\le M\le25D/8\). Since \(D\le5\), integrality
forces \(M=3D\). Also \(6D-E\le6D/25\). Diameter five would force \(P_6\),
whose \(E=24\) fails the threshold. Thus \(D\le4\), the integer deficiency
\(6D-E\) is zero, and the graph is self-centered. As above, this gives
\(6\ge2D\), so \(D\le3\).

Diameter one gives \(K_6\), whose ratio is \(1/5\), so it is excluded.
For diameter two, \(M=10-\delta=6\), while self-centeredness excludes degree
five. Thus every degree is four, and the graph is \(K_6-3K_2\).

For diameter three, equality in \(T(a)+T(b)\ge6D\) places every vertex on
an \(a\)-\(b\) geodesic. The two internal distance layers each contain two
vertices: neither can be a singleton, as this would give a cut vertex. Each
layer vertex has a neighbor in the other layer. An edge within a layer, or
a vertex adjacent to both vertices of the other layer, would give a vertex
of eccentricity at most two. Therefore both layers are independent and the
cross edges form a matching. The graph is \(C_6\).

This completes the exhaustion without graph enumeration.

## Consequences

All listed graphs except \(P_5\) are well total dominated, as established in
the frozen proof. The unique graph at ratio exactly \(8/25\) is \(P_5\).
There is no connected graph whose ratio lies strictly between \(8/25\) and
\(1/3\). In particular, over finite connected graphs of order greater than one,

\[
\frac{E}{nM}>\frac8{25}
\quad\Longleftrightarrow\quad
\frac{E}{nM}\ge\frac13.
\]

The adjacent independent diagnostic reproduces these exact 17 entries among
995 connected graphs through order seven. The classification above, through
the universal order bound and analytic reduction, applies at every order.
