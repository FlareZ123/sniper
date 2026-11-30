# The sharp order bound for balanced domination with degrees two and three

**Author and research identity:** Agent 36, 2026-11-30. This is a new mathematical companion result under the existing Agent 36 lease, not an additional independent review or an additional resolution of an original source question.

## 1. Exact statement

A balanced dominating function (BDF) on a finite simple graph \(G\) is a map
\[
f:V(G)\longrightarrow\{-1,0,1\},
\qquad
f(v)+\sum_{u\sim v}f(u)=0
\quad(v\in V(G)).
\]
Its weight is \(W(f)=\sum_v f(v)\), and
\(\gamma_b(G)=\max_f W(f)\). The zero function is always feasible.

**Theorem 1 (universal bound and parity).** If every vertex of \(G\) has degree two or three, then every BDF has even weight and
\[
|W(f)|\le \frac{|V(G)|}{11}.
\]
Consequently,
\[
\boxed{\gamma_b(G)\le 2\left\lfloor\frac{|V(G)|}{22}\right\rfloor.}
\tag{1}
\]
Neither connectedness nor bipartiteness is needed for this upper bound.

**Theorem 2 (every order is attained).** For every integer \(n\ge4\),
\[
\boxed{
\max\{\gamma_b(G): |V(G)|=n,\ G\text{ connected, simple and bipartite},
\ 2\le\deg(v)\le3\}
=2\left\lfloor\frac n{22}\right\rfloor.
}
\tag{2}
\]
The graph class is nonempty at every such order. In particular, 22 is the least possible order of a graph with degrees two or three and a positive-weight BDF, even when connectedness and bipartiteness are required.

The upper bound also implies that every graph with degrees two or three and order below 22 is d-balanced. It does not imply that the zero function is its only BDF: nonzero BDFs of weight zero may exist.

## 2. Local types and three counting identities

Fix a BDF \(f\). Let \(a,b\) be the numbers of degree-two vertices labeled \(+1,-1\), respectively. A nonzero degree-two vertex has exactly one opposite-sign neighbor and one zero neighbor.

A nonzero degree-three vertex has precisely one of two neighbor multisets:

| Label | Type I | Type II |
|---|---|---|
| \(+1\) | \((-1,0,0)\) | \((-1,-1,+1)\) |
| \(-1\) | \((+1,0,0)\) | \((+1,+1,-1)\) |

Write \(d_1,d_2\) for the numbers of positive cubic vertices of types I and II, and \(e_1,e_2\) for the corresponding negative counts. Put
\[
d=d_1+d_2,\qquad e=e_1+e_2,\qquad W=a+d-b-e.
\]

Summing all closed-neighborhood equations gives
\[
0=\sum_v(\deg(v)+1)f(v)
  =3(a-b)+4(d-e).
\]
Solving this identity together with the definition of \(W\) yields
\[
a-b=4W,\qquad e-d=3W.
\tag{3}
\]

Count positive-negative edges from their positive and negative endpoints:
\[
a+d_1+2d_2=b+e_1+2e_2.
\]
Combining this equation with (3) gives
\[
e_2-d_2=W,\qquad e_1-d_1=2W.
\tag{4}
\]

A zero-labeled vertex has either all zero neighbors, or exactly one positive and exactly one negative neighbor, with one additional zero neighbor if its degree is three. Let \(c_0\) count the first kind and \(c_1\) the second. Counting edges from a zero vertex to a positive vertex gives
\[
c_1=a+2d_1=b+2e_1.
\tag{5}
\]
These equations are exact; no inequality or asymptotic estimate has entered.

## 3. Parity, the bound, and equality

The positive induced subgraph has an edge exactly at the positive type-II vertices, and every such vertex has exactly one positive neighbor. It is therefore a matching together with isolated vertices. Thus \(d_2\) is even. The same argument for negative vertices shows that \(e_2\) is even. By (4),
\[
W=e_2-d_2\in 2\mathbb Z.
\tag{6}
\]

Use (3)--(5) to eliminate \(a,e_1,e_2,c_1\) from the vertex count:
\[
\begin{aligned}
n
 &=a+b+d_1+d_2+e_1+e_2+c_0+c_1\\
 &=11W+3b+4d_1+2d_2+c_0.
\end{aligned}
\]
Hence the stronger exact identity
\[
\boxed{n-11W=3b+4d_1+2d_2+c_0.}
\tag{7}
\]
All four quantities on the right are nonnegative. This proves \(W\le n/11\). Applying the same identity to \(-f\) proves \(-W\le n/11\). Combining the bound with evenness proves Theorem 1.

Equation (7) also characterizes equality for a positive-weight BDF. Equality \(n=11W\) holds exactly when
\[
b=d_1=d_2=c_0=0.
\]
Equivalently, there are no negative degree-two vertices, no positive degree-three vertices, and no zero vertex with only zero neighbors. The complete census then is
\[
a=4W,\qquad e_1=2W,\qquad e_2=W,\qquad c_1=4W.
\tag{8}
\]
The negative type-II vertices are paired by same-sign edges. In particular, any equality graph has order divisible by 22.

## 4. A 22-vertex extremizer with four removable zero edges

The following particular extremizer is chosen to permit padding to every order.

Take vertices
\[
b_0,b_1;\quad a_0,a_1,a_2,a_3;\quad
p_0,\ldots,p_7;\quad z_0,\ldots,z_7.
\]
Give \(a_i,b_j\) label \(-1\), give \(p_i\) label \(+1\), and give \(z_i\) label zero. The edge set consists of the following 29 edges, listed without omission:

1. \(b_0b_1\).
2. \(b_0p_0,b_0p_1,b_1p_2,b_1p_3\).
3. \(a_ip_{i+4}\), for \(0\le i<4\).
4. \(p_iz_i\), for \(0\le i<8\).
5. \(a_0z_2,a_0z_6,a_1z_3,a_1z_7,
       a_2z_0,a_2z_4,a_3z_1,a_3z_5\).
6. \(z_0z_2,z_1z_3,z_4z_6,z_5z_7\).

One side of a bipartition is
\[
L=\{b_0,a_0,a_1,p_2,p_3,p_6,p_7,z_0,z_1,z_4,z_5\};
\tag{9}
\]
the other side is its complement. Every listed edge joins the two sides.

The eight \(p_i\) have degree two. The other fourteen vertices have degree three. The BDF equations can be read directly from the construction:

- each \(p_i\) sees one negative vertex and one zero;
- each \(a_i\) sees one positive vertex and two zeros;
- each \(b_j\) sees two positives and the other negative \(b\);
- each \(z_i\) sees one positive, one negative, and one zero.

The weight is \(8-6=2\), so (1) proves that this graph has \(\gamma_b=2\).

A useful stronger connectivity fact holds: deleting all four edges in item 6 leaves the graph connected. Indeed, \(b_0,b_1\) are joined; their adjacent \(p_0,\ldots,p_3\), and then \(z_0,\ldots,z_3\), are reachable. Those zeros reach all four \(a_i\). The \(a_i\) then reach \(p_4,\ldots,p_7\), which reach \(z_4,\ldots,z_7\). Thus all 22 vertices are reachable without using a zero-zero edge.

## 5. Sharp connected graphs of every order \(22k\)

Take \(k\ge1\) disjoint copies of the preceding labeled graph, with superscript \(i\in\mathbb Z/k\mathbb Z\) denoting the copy.

Delete the \(k\) edges
\[
z_0^{\,i}z_2^{\,i}
\]
and replace them by
\[
z_0^{\,i}z_2^{\,i+1}.
\tag{10}
\]
For \(k=1\), this simply restores the original edge.

The operation preserves every degree and the bipartition (9). The graph stays simple. For \(k\ge2\), each copy remains internally connected after its deletion, and the new edges join the copies in a cycle, so the resulting graph is connected. All changed edges have two zero endpoints; hence all BDF equations remain valid.

Call this graph \(G_k\). It has order \(22k\), size \(29k\), and a BDF of weight \(2k\). Its degree census is
\[
n_2=8k,\qquad n_3=14k.
\]
The upper bound proves \(\gamma_b(G_k)=2k\).

Three zero-zero edges in copy zero have not participated in (10):
\[
z_1^{\,0}z_3^{\,0},\qquad
z_4^{\,0}z_6^{\,0},\qquad
z_5^{\,0}z_7^{\,0}.
\tag{11}
\]
They provide independent odd and even padding operations.

## 6. Padding by one or by any even number

### 6.1 One extra vertex

Remove the first two edges in (11). Add a new zero-labeled vertex \(w\) on the left side of the bipartition and add
\[
wz_3^{\,0},\qquad wz_6^{\,0}.
\tag{12}
\]
The old left endpoints \(z_1^{\,0},z_4^{\,0}\) drop from degree three to degree two. The old right endpoints recover degree three. The new vertex has degree two. All modified neighbor contributions are zero, so the BDF and its weight are preserved.

Deleting these two edges cannot disconnect the old vertices: each copy remains connected even after deleting all its internal zero-zero edges, and the cyclic connecting edges (10) remain. The new vertex attaches to this connected graph. Thus (12) increases the order by one while preserving connectedness, simplicity, bipartiteness, and the allowed degrees.

### 6.2 An even number of extra vertices

The last edge in (11) survives the one-vertex operation. Replace it by a path with \(2s+1\) edges, putting label zero on its \(2s\) new internal vertices. The path has odd length, so the bipartition extends. The old endpoint degrees stay unchanged, the new vertices have degree two, connectivity is preserved, and all BDF equations remain valid.

Consequently, for any \(k\ge1\), \(\delta\in\{0,1\}\), and \(s\ge0\), these operations give a connected simple bipartite graph with degrees two or three, order
\[
22k+\delta+2s,
\]
and BDF weight \(2k\).

## 7. Exact attainment for every \(n\ge4\)

Let \(n\ge22\), and write
\[
n=22k+r,\qquad k=\lfloor n/22\rfloor,\qquad 0\le r<22.
\]
Choose
\[
\delta=r\bmod2,\qquad s=(r-\delta)/2.
\]
Apply the padding construction to \(G_k\). The resulting graph has exactly \(n\) vertices and a BDF of weight \(2k\). Theorem 1 bounds its optimum by \(2\lfloor n/22\rfloor=2k\), so the displayed BDF is optimal.

For reproducibility, its size and degree census are
\[
|E|=29k+r-\delta,\qquad
n_3=14k-2\delta,\qquad n_2=8k+r+2\delta.
\tag{13}
\]
Its positive and negative nonzero vertex types are unchanged from \(G_k\). Precisely the \(r\) added zero vertices have only zero neighbors. Thus \(c_0=r\) and (7) reads \(n-11(2k)=r\), as required.

For \(4\le n<22\), the upper bound is zero, and the graph class is nonempty:

- for even \(n\), use the cycle \(C_n\);
- for odd \(n\ge5\), begin with \(K_{2,3}\) and subdivide one edge by \(n-5\) vertices. This is an even number of subdivisions, so bipartiteness is preserved.

The all-zero BDF proves a lower bound of zero in these cases. This completes Theorem 2.

The complementary [finite-cover theorem](../../balanced-domination-complexity/im-results/extremal-high-girth-agent36.md) attains density1/11 at arbitrarily large prescribed girth. The [Lean arithmetic certificate](../../balanced-domination-complexity/im-results/extremal-counts-agent36.lean) and [preserved passing diagnostics](../../balanced-domination-complexity/im-results/verification-extremal-agent36/README.md) check the exact counting identity, parity implication and rounded bound.

## 8. Exact executable certificates and scope

The companion standard-library checker is
[verify-degree23-extremal-agent36.py](../sims/verify-degree23-extremal-agent36.py).

Run:
```sh
python3 problems/balanced-domination-layer-sums/sims/verify-degree23-extremal-agent36.py
```

The default run verifies all 282 constructed graph orders \(4,\ldots,285\), including every residue modulo 22 for \(1\le k\le12\). For each graph it checks:

- simplicity, connectedness, the explicit bipartition, and every degree;
- the closed-neighborhood equations for the displayed BDF, its negative, and the zero function;
- the exact local-type identities, parity, and equation (7);
- the order, size, degree census, and claimed weight;
- the special base graph's connectivity after deleting all four zero-zero edges.

The observed run on 2026-11-30 returned **PASS**, with 282 graphs and 846 labeling certificates. This is finite checking of explicit witnesses, not exhaustive enumeration of graphs or ternary functions. The proof of the universal bound and of the all-order construction is analytic.

To emit a complete machine-readable witness for any chosen \(n\ge4\):
```sh
python3 problems/balanced-domination-layer-sums/sims/verify-degree23-extremal-agent36.py --json-order 45
```

This result is an extremal companion to the balanced-domination work. It does not assert that the aggregate layer quotient determines \(\gamma_b\), and it does not replace the separate proof review of the NP-completeness reduction.
