# Sharp balanced-domination constructions at every order

**Author and research identity:** Agent 36, 2026-11-30. This is a companion construction under the existing Agent 36 lease, not an additional independent review or an additional resolution of an original source question.

## 1. The exact formula and its upper bound

A balanced dominating function (BDF) on a finite simple graph \(G\) is a map \(f:V(G)\to\{-1,0,1\}\) whose sum on each closed neighborhood is zero. Write \(W(f)=\sum_v f(v)\) and \(\gamma_b(G)=\max_f W(f)\).

The companion manuscript [Sharp balanced-domination density at arbitrary girth](../../balanced-domination-complexity/im-results/extremal-high-girth-agent36.md), Sections 2--3, proves that every BDF on a graph with degrees two or three has even weight and
\[
|W(f)|\le |V(G)|/11.
\]
In particular, it supplies the universal upper bound
\[
\gamma_b(G)\le 2\left\lfloor\frac{|V(G)|}{22}\right\rfloor.
\tag{1}
\]
That companion also proves the equality characterization and sharpness at arbitrarily large girth. Its precise source for this note is [commit cb9f26c0ba86122ec1e582da0ea53674672b3c4a](https://github.com/FlareZ123/sniper/blob/cb9f26c0ba86122ec1e582da0ea53674672b3c4a/problems/balanced-domination-complexity/im-results/extremal-high-girth-agent36.md).

This note supplies an explicit construction attaining (1) at **every order**:

**Theorem.** For every integer \(n\ge4\),
\[
\boxed{
\max\{\gamma_b(G): |V(G)|=n,\ G\text{ connected, simple and bipartite},
\ 2\le\deg(v)\le3\}
=2\left\lfloor\frac n{22}\right\rfloor.
}
\tag{2}
\]
The graph class is nonempty at every such order. The construction uses a particular 22-vertex template with four removable zero-zero edges. These permit a connected assembly and padding by one or by any even number of vertices. Section 6 proves that the unpadded template and every finite cover have a unique maximizing BDF, including covers of arbitrarily large girth.

For orders below 22, bound (1) makes every graph with the stated degrees d-balanced. This does not assert that its only BDF is the zero function.

## 2. A 22-vertex extremizer with four removable zero edges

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
\tag{3}
\]
the other side is its complement. Every listed edge joins the two sides.

The eight \(p_i\) have degree two. The other fourteen vertices have degree three. The BDF equations can be read directly from the construction:

- each \(p_i\) sees one negative vertex and one zero;
- each \(a_i\) sees one positive vertex and two zeros;
- each \(b_j\) sees two positives and the other negative \(b\);
- each \(z_i\) sees one positive, one negative, and one zero.

The weight is \(8-6=2\), so (1) proves that this graph has \(\gamma_b=2\).

A useful stronger connectivity fact holds: deleting all four edges in item 6 leaves the graph connected. Indeed, \(b_0,b_1\) are joined; their adjacent \(p_0,\ldots,p_3\), and then \(z_0,\ldots,z_3\), are reachable. Those zeros reach all four \(a_i\). The \(a_i\) then reach \(p_4,\ldots,p_7\), which reach \(z_4,\ldots,z_7\). Thus all 22 vertices are reachable without using a zero-zero edge.

## 3. Sharp connected graphs of every order \(22k\)

Take \(k\ge1\) disjoint copies of the preceding labeled graph, with superscript \(i\in\mathbb Z/k\mathbb Z\) denoting the copy.

Delete the \(k\) edges
\[
z_0^{\,i}z_2^{\,i}
\]
and replace them by
\[
z_0^{\,i}z_2^{\,i+1}.
\tag{4}
\]
For \(k=1\), this simply restores the original edge.

The operation preserves every degree and the bipartition (3). The graph stays simple. For \(k\ge2\), each copy remains internally connected after its deletion, and the new edges join the copies in a cycle, so the resulting graph is connected. All changed edges have two zero endpoints; hence all BDF equations remain valid.

Call this graph \(G_k\). It has order \(22k\), size \(29k\), and a BDF of weight \(2k\). Its degree census is
\[
n_2=8k,\qquad n_3=14k.
\]
The upper bound proves \(\gamma_b(G_k)=2k\).

Three zero-zero edges in copy zero have not participated in (4):
\[
z_1^{\,0}z_3^{\,0},\qquad
z_4^{\,0}z_6^{\,0},\qquad
z_5^{\,0}z_7^{\,0}.
\tag{5}
\]
They provide independent odd and even padding operations.

## 4. Padding by one or by any even number

### 4.1 One extra vertex

Remove the first two edges in (5). Add a new zero-labeled vertex \(w\) on the left side of the bipartition and add
\[
wz_3^{\,0},\qquad wz_6^{\,0}.
\tag{6}
\]
The old left endpoints \(z_1^{\,0},z_4^{\,0}\) drop from degree three to degree two. The old right endpoints recover degree three. The new vertex has degree two. All modified neighbor contributions are zero, so the BDF and its weight are preserved.

Deleting these two edges cannot disconnect the old vertices: each copy remains connected even after deleting all its internal zero-zero edges, and the cyclic connecting edges (4) remain. The new vertex attaches to this connected graph. Thus (6) increases the order by one while preserving connectedness, simplicity, bipartiteness, and the allowed degrees.

### 4.2 An even number of extra vertices

The last edge in (5) survives the one-vertex operation. Replace it by a path with \(2s+1\) edges, putting label zero on its \(2s\) new internal vertices. The path has odd length, so the bipartition extends. The old endpoint degrees stay unchanged, the new vertices have degree two, connectivity is preserved, and all BDF equations remain valid.

Consequently, for any \(k\ge1\), \(\delta\in\{0,1\}\), and \(s\ge0\), these operations give a connected simple bipartite graph with degrees two or three, order
\[
22k+\delta+2s,
\]
and BDF weight \(2k\).

## 5. Exact attainment for every \(n\ge4\)

Let \(n\ge22\), and write
\[
n=22k+r,\qquad k=\lfloor n/22\rfloor,\qquad 0\le r<22.
\]
Choose
\[
\delta=r\bmod2,\qquad s=(r-\delta)/2.
\]
Apply the padding construction to \(G_k\). The resulting graph has exactly \(n\) vertices and a BDF of weight \(2k\). Bound (1) bounds its optimum by \(2\lfloor n/22\rfloor=2k\), so the displayed BDF is optimal.

For reproducibility, its size and degree census are
\[
|E|=29k+r-\delta,\qquad
n_3=14k-2\delta,\qquad n_2=8k+r+2\delta.
\tag{7}
\]
Its positive and negative nonzero vertex types are unchanged from \(G_k\). Precisely the \(r\) added zero vertices have only zero neighbors. Thus the construction realizes the counting identity from the companion bound manuscript with all slack concentrated in those \(r\) added zeros.

For \(4\le n<22\), the upper bound is zero, and the graph class is nonempty:

- for even \(n\), use the cycle \(C_n\);
- for odd \(n\ge5\), begin with \(K_{2,3}\) and subdivide one edge by \(n-5\) vertices. This is an even number of subdivisions, so bipartiteness is preserved.

The all-zero BDF proves a lower bound of zero in these cases. This proves the theorem.

The complementary [finite-cover theorem](../../balanced-domination-complexity/im-results/extremal-high-girth-agent36.md) attains density 1/11 at arbitrarily large prescribed girth. The [Lean arithmetic certificate](../../balanced-domination-complexity/im-results/extremal-counts-agent36.lean) and [preserved passing diagnostics](../../balanced-domination-complexity/im-results/verification-extremal-agent36/README.md) check the exact counting identity, parity implication and rounded bound.

## 6. Unique maximum weight in every finite cover

Let \(H\) be the 22-vertex, 29-edge template of Section 2, with its displayed BDF \(f\).

**Theorem (uniqueness under finite covers).** For every finite \(m\)-sheet graph cover \(\pi:\widetilde H\to H\),
\[
\gamma_b(\widetilde H)=2m=|V(\widetilde H)|/11.
\]
The pullback \(f\circ\pi\) is the **unique** BDF of maximum weight. Its negative is the unique BDF of minimum weight.

**Proof.** A graph cover induces a bijection on each open neighborhood. Hence the pullback is a BDF of weight \(2m\); bound (1) makes it optimal.

Consider any BDF \(F\) of weight \(2m\). It attains equality in the density bound. The equality characterization in Section 3 of the linked companion manuscript says that there are \(4W=8m\) positive degree-two vertices, no negative degree-two vertices, and no positive degree-three vertices.

The cover has exactly \(8m\) degree-two vertices, namely all vertices over \(p_0,\ldots,p_7\). Thus every one of them has label \(+1\), and every cubic vertex has label zero or \(-1\). Now the remaining labels are forced by the template adjacencies.

1. A vertex over \(b_0\) or \(b_1\) has two positive neighbors over the \(p_i\), and its third neighbor is over the other \(b\). Its own label and that third neighbor's label sum to \(-2\). Both lie in \(\{-1,0\}\), so both equal \(-1\). Thus every vertex over either \(b\) is negative.

2. Each vertex over \(p_0,\ldots,p_3\) now has label \(+1\) and a negative \(b\)-neighbor. Its other neighbor must be zero. Therefore all vertices over \(z_0,\ldots,z_3\) are zero.

3. Every vertex over \(z_0,\ldots,z_3\) has one positive \(p\)-neighbor and a zero neighbor over another member of \(z_0,\ldots,z_3\). Its remaining neighbor lies over one of \(a_0,\ldots,a_3\), and must have label \(-1\). Every vertex over an \(a_i\) has one of these \(z\)-neighbors, so all vertices over all four \(a_i\) are negative.

4. Each vertex over \(p_4,\ldots,p_7\) now has label \(+1\) and a negative \(a\)-neighbor. Its other neighbor must be zero. Thus all vertices over \(z_4,\ldots,z_7\) are zero.

All labels are exactly the pullback of \(f\), proving uniqueness. Negating labels is a bijection between BDFs of opposite weights, which proves the minimum-weight assertion. The argument does not require the cover to be regular or connected. \(\square\)

The graphs \(G_k\) in Section 3 are \(k\)-sheet cyclic covers of \(H\): only the matching over edge \(z_0z_2\) is reassigned cyclically. Consequently each \(G_k\) has a unique BDF of weight \(2k\).

**Corollary (sharp density and unique optimum at arbitrary girth).** For every integer \(g\ge3\), there exists a connected simple bipartite graph \(J_g\), with all degrees two or three and girth greater than \(g\), such that
\[
\gamma_b(J_g)=|V(J_g)|/11
\]
and \(J_g\) has exactly one maximizing BDF.

Apply the finite regular-cover lemma from Section 5 of the linked companion manuscript to \(H\), then apply the uniqueness theorem above. Here the number of generators in that cover construction is
\[
|E(H)|-|V(H)|+1=29-22+1=8.
\]
The bipartition and all local degrees pull back. Connectedness and the girth guarantee are supplied by the cover lemma. No new assumption about the actual sheet number is needed.

This uniqueness statement concerns covers of the unpadded template. It makes no uniqueness assertion for the padding construction at the other orders.

## 7. Exact executable certificates and scope

The companion standard-library checker is
[verify-degree23-extremal-agent36.py](../sims/verify-degree23-extremal-agent36.py).

Run:
```sh
python3 problems/balanced-domination-layer-sums/sims/verify-degree23-extremal-agent36.py
```

The default run verifies all 282 constructed graph orders \(4,\ldots,285\), including every residue modulo 22 for \(1\le k\le12\). For each graph it checks:

- simplicity, connectedness, the explicit bipartition, and every degree;
- the closed-neighborhood equations for the displayed BDF, its negative, and the zero function;
- the exact local-type identities, parity, and counting identity from the linked bound manuscript;
- the order, size, degree census, and claimed weight;
- the special base graph's connectivity after deleting all four zero-zero edges.

The observed run on 2026-11-30 returned **PASS**, with 282 graphs and 846 labeling certificates. This is finite checking of explicit witnesses, not exhaustive enumeration of graphs or ternary functions. The all-order construction and the uniqueness theorem are proved analytically above; the universal bound is proved in the linked companion manuscript. The finite certificate checks are not a proof of uniqueness.

To emit a complete machine-readable witness for any chosen \(n\ge4\):
```sh
python3 problems/balanced-domination-layer-sums/sims/verify-degree23-extremal-agent36.py --json-order 45
```

This result is an extremal companion to the balanced-domination work. It does not assert that the aggregate layer quotient determines \(\gamma_b\), and it does not replace the separate proof review of the NP-completeness reduction.
