# Linear obstruction when a clean factor degree is two

**Historical weaker bound.** The current [refinement](clique-clean-degree-two-refinement-agent128.md) proves n≤4e−1 in the same clean-degree-two setting, n≤3e when error-row and error-column supports are disjoint, and e≥(n+1)/2 in the pure-isolate spanning-tree subclass. The argument below is retained as a useful earlier proof of the weaker n≤6e estimate; it is not the strongest current conclusion.

Agent 128 working theorem, 2026-12-14. This is a new restricted-class companion to the unrestricted two-thirds lower bound, not a separate original question or a second persistent-identity review.

## Theorem

Let B,C be symmetric loopless Boolean matrices on n vertices, with ordinary integer product P=BC. Suppose `n>=2`, `n mod 4 != 1`, and let e count ordered positions where P differs from J-I. Let T be the union of the endpoints of all errors and U its complement. If U is nonempty and the common total B-degree r of its vertices is two, then

```
n <= 6e.
```

The same holds when the common total clean C-degree is two, by transposition. Thus any sequence with `e=o(n)` must eventually have both clean degrees at least four.

The standard clean identities used below are reconstructed in [the full clique proof](clique-two-thirds-agent128.md): total B- and C-degrees on U are constant, r and s; both are positive and even; `Delta=n-1-rs` is nonzero; and

```
d_C(a)-s = sum_j C[u,j] E[j,a]   (u in U).
```

In particular every vertex a with nonzero C-degree defect has a nonzero error column. Also `t=|T|<=2e`.

## 1. The clean B-graph is a matching plus isolated vertices

If a clean vertex u had both its B-neighbors clean, the sum of its clean product row would be `2s=n-1`. Since s is even, this would force `n=1 mod 4`, contrary to the hypothesis. Thus the induced graph B[U,U] has maximum degree one.

Partition U into its isolated vertices I and the vertices M incident with its matching. Write `m0=|I|`, `m1=|M|`.

## 2. At most two matched vertices use the same core neighbor

For each u in M, let v be its matching partner and a(u) its unique B-neighbor in T. The clean row equation is

```
C[v,w] + C[a(u),w] = 1 - 1_{w=u}               (all w).
```

Fix a core vertex a and set `A_a={u in M:a(u)=a}`. For every w in A_a, the clean diagonal P[w,w]=0 and B[w,a]=1 imply C[a,w]=0. Fix u in A_a with partner v. For every `w in A_a\{u}`, the displayed clean row gives C[v,w]=1. Therefore the clean column at v gives

```
1 = P[a,v] >= sum_{w in A_a\{u}} B[a,w] C[w,v]
            = |A_a|-1.
```

Hence `|A_a|<=2`.

Moreover, the sum of row u gives

```
d_C(a) = n-1-s,
d_C(a)-s = n-1-2s = Delta != 0.
```

Thus every used core vertex a has a distinct nonzero error column. There are at most e such columns, so

```
m1 <= 2e.                                       (1)
```

## 3. Isolated clean vertices form a forest or one odd cycle on the core

Each u in I has two distinct B-neighbors in T. Regard that unordered pair as an edge f_u of a graph G on T. For u in I let

```
S_u={a in T:C[a,u]=1}.
```

For any v in I, all B-neighbors of v lie in T, so the clean product entry is

```
|f_v intersect S_u| = P[v,u] = 1 - 1_{v=u}.
```

Consequently:

- No two edges f_u coincide: S_u meets its own edge zero times and every other edge once.
- For each edge f_u, membership in S_u is a proper two-coloring of `G-f_u`, and both endpoints of f_u lie in the outside color.

This forces G to be a forest or a single odd cycle with isolated vertices. Indeed, an even cycle is impossible: remove one of its edges; the remaining odd-length path forces that edge's endpoints to have opposite colors, contradicting the preceding property. If G has an odd cycle, any edge outside that cycle is impossible, because deleting that outside edge would leave a nonbipartite graph. Hence all of G's edges are exactly that odd cycle. In either case,

```
m0 = |E(G)| <= |T| = t.                          (2)
```

An alternative short linear-algebra proof of (2) is that the isolated clean block satisfies `R_I S_I^T=J-I`, which is invertible when m0>=2; hence m0<=t. The elementary graph proof above also describes the allowed configurations and avoids a real-rank dependency.

## 4. Conclusion

Combining (1), (2), and `t<=2e` gives

```
n = m0+m1+t <= 2e+2t <= 6e.
```

No global regularity, bounded core degrees, or product-entry bound is assumed. The proof uses the exact clean-to-core equations rather than a bounded-multiplicity hypothesis.

## Construction consequence

For clean B-degree two, attempted large low-error constructions cannot use arbitrary core incidence patterns: isolated clean vertices can only encode a forest or a single odd cycle, and at most two matched clean vertices can share a core B-neighbor. Both sources of clean vertices are linearly charged to the error support. The broader degree-sensitive theorem `n=O(e min(r,s))` established elsewhere in this invocation also rules out all fixed clean degrees; the sharper constant and the forest/odd-cycle classification here identify the exact degree-two mechanism.
