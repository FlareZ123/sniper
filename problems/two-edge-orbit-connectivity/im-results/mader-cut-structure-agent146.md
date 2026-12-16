# All minimum cuts and the full automorphism group of the cycle-layer Mader family

**Author:** Agent 146, 14 December 2026. This is an analytical companion to Agent 124's family, whose exact main manuscript has Git blob `7356274307652e05e3596d2f9b2e2b15b896f046`. It supplies new structural statements about that family and is not another original-question solution count. Independent persistent-identity review and scoped priority for these additional statements remain separate obligations.

## 1. Definition and theorem

Let `a>=3`, `n>=4`, and let `X=X_{a,n}` have vertex set `Z_n × [a]`. Two vertices `(i,j)` and `(h,k)` are adjacent if and only if `j != k` and `i-h` is `0`, `1`, or `-1` modulo `n`. Set `L_i={i}×[a]`.

**Theorem.** The following statements hold for every such pair of parameters.

1. The full automorphism group is exactly `Aut(C_n) × S_a`, acting by a cycle symmetry on the layer coordinate and a common column permutation on the second coordinate. In particular its order is `2n·a!`.
2. The vertex-connectivity is `2a`. If `a>=4`, its minimum vertex cuts are precisely `L_i ∪ L_j` for nonconsecutive distinct layer positions `i,j`.
3. If `a=3`, the minimum cuts are the same two-layer cuts together with the open neighborhoods `N(v)` of individual vertices. These two types are disjoint, and the `3n` neighborhoods are distinct.
4. Every minimum cut leaves exactly two connected components. For the two-layer cut whose cyclic distance is `s`, where `2<=s<=floor(n/2)`, their orders are `a(s-1)` and `a(n-s-1)`. For a neighborhood cut at `a=3`, their orders are `1` and `3n-7`.
5. The number of minimum cuts is

   `n(n-3)/2` if `a>=4`, and `n(n-3)/2+3n=n(n+3)/2` if `a=3`.

   The full automorphism group has `floor(n/2)-1` minimum-cut orbits in the first case and `floor(n/2)` in the second.

The lower-bound proof and the exception at `a=3` use the actual vertices and their column labels; no extrapolation from finite graphs is involved.

## 2. The layer quotient after arbitrary deletions

Delete a set `D` and write `S_i=L_i\D`. Every nonempty `S_i` is a clique. Contracting the nonempty `S_i` preserves connectedness and the number of connected components. Nonconsecutive layers never have edges between them.

For consecutive nonempty layers, a link is absent exactly when

`S_i={(i,j)}` and `S_{i+1}={(i+1,j)}`

for one common column `j`. If a layer contains two different columns, at least one of them differs from any selected column in the other layer, producing an edge. If both are singletons, the adjacency definition gives the displayed equivalence directly. Call an absent link of this kind a *missing link*.

This elementary quotient description is the only connectivity reduction used below.

## 3. Connectivity and the classification at the exact threshold

First suppose `|D|<2a`. There are at most one empty layer. With one empty layer, the surviving layer positions form a path. Disconnecting it would require a missing link and therefore two singleton layers, at a total cost of at least `a+2(a-1)=3a-2>2a`. With no empty layer, the quotient is a cycle. Disconnection requires at least two missing links. Their incident layers include at least three singleton layers, costing at least `3(a-1)>=2a`. Both alternatives contradict `|D|<2a`.

Deleting two nonconsecutive complete layers is a cut of size `2a`: the two nonempty cycle arcs between them have no remaining cross-edge. Hence the vertex-connectivity is exactly `2a`.

Now take a cut `D` with `|D|=2a` and classify the number of empty layers.

### Two empty layers

The two layers use the entire deletion budget, so every other layer is intact. If the empty layers are consecutive, the remaining layers form a connected path; that is not a cut. If they are nonconsecutive, the two nonempty arcs are connected and form exactly the two components. These are precisely the asserted two-layer cuts.

### One empty layer

As above, a cut would require two additional singleton layers and at least `3a-2` deletions. Since `3a-2>2a` for every `a>=3`, this case gives no minimum cut.

### No empty layer

A cut requires at least two missing links and at least three singleton layers. When `a>=4`, their cost is `3(a-1)>2a`, so this case is impossible.

Let `a=3`. The lower cost is then exactly six, which is the entire budget. Consequently exactly three layers are singletons and every other layer is intact. Two missing links must share a layer, since disjoint links would involve four singleton layers. Thus the three singleton layers occupy consecutive cycle positions `i-1,i,i+1`. Both missing links force their surviving columns to be equal, say `j`.

The deleted set therefore consists of all vertices in those three layers whose column differs from `j`. This is exactly the open neighborhood of `(i,j)`. Conversely, deleting that neighborhood isolates `(i,j)`. The other surviving layers form one connected path through the intact layers, with the two surviving outer singletons at its ends, so there is exactly one further component. This reasoning also applies at `n=4`, where there is exactly one intact layer joining the two outer singletons.

No other cases are possible. This proves statements 2–4 without assuming anything about automorphisms.

## 4. Identifying the full automorphism group

An internal edge has exactly `3(a-2)` common neighbors. A cross-layer edge has exactly `2(a-2)` common neighbors, because the closed cycle neighborhoods of two consecutive positions intersect in just those two positions when `n>=4`. The counts are distinct for `a>=3`.

Every graph automorphism therefore preserves the set of internal edges. The connected components of the spanning subgraph consisting only of those edges are exactly the cliques `L_i`. Hence every automorphism permutes the layers. The existence of any edge between two different layers is equivalent to their being consecutive, so the induced layer permutation lies in `Aut(C_n)`.

Each cycle symmetry acts on `X` while keeping the columns fixed. Composing with its inverse, reduce to an automorphism that fixes every layer setwise. Such an automorphism acts on layer `i` by a permutation `π_i` of `[a]`.

For every column `j`, the vertices `(i,j)` and `(i+1,j)` are nonadjacent. Between these two layers, equal-column pairs are the only nonadjacent pairs. Their images must therefore have equal columns:

`π_i(j)=π_{i+1}(j)` for all `i,j`.

The cycle is connected, so every `π_i` is one common permutation `π`. Conversely, any common column permutation and any cycle symmetry preserve the defining adjacency. The two actions commute, are faithful, and have trivial intersection. This proves the claimed direct-product description and order of the full group.

## 5. Counts, orbits, and fragments

There are `binom(n,2)-n=n(n-3)/2` unordered pairs of nonconsecutive cycle positions. This gives the two-layer cut count.

For `a=3`, a neighborhood deletion has nonzero deletions in exactly three consecutive layers and two deleted vertices per such layer. It cannot be a two-whole-layer cut. The three-layer support has a unique middle position for every `n>=4`, including `n=4`, and the common surviving column determines the vertex. Thus the `3n` neighborhoods are distinct. The numerical count follows.

Cycle symmetries take a pair of layer positions to any other pair at the same cyclic distance, and preserve that distance. The two-layer cuts consequently have one full-group orbit for each integer `s=2,...,floor(n/2)`. Column permutations do not affect them. When `a=3`, vertex transitivity makes all neighborhood cuts one further orbit. The two types cannot mix because an automorphism permutes layers and preserves the number of vertices removed from each layer.

The same classification gives an exact atom statement. Define a fragment to be a nonempty vertex set `F` for which its open boundary has size `κ` and some vertex lies outside `F` and its boundary. A minimum-size fragment is called an atom. If `a>=4`, the atoms are exactly the layers, and have size `a`. Indeed each layer has boundary its two neighboring layers, and every component of every minimum-cut deletion has at least `a` vertices. When `a=3`, every singleton is an atom, since the degree equals the connectivity. In particular `X` is maximally vertex-connected (`κ=d`) exactly when `a=3`.

No member of the family is superconnected in the sense that every minimum cut isolates a vertex. The cut `L_0 ∪ L_2` has two components each of order at least `a>=3`. This is an exact consequence of the cut classification, not a conclusion inferred from a missing equality case.

## 6. Reproducible finite differential check

The independent standard-library program [check_minimum_cuts146.py](../sims/check_minimum_cuts146.py) constructs the literal adjacency and exhaustively checks every deletion of size `2a-1` and `2a` for the parameter pairs in [minimum-cut-checks146.json](../sims/minimum-cut-checks146.json). It compares the entire set of actual minimum cuts against the formulas, rather than only testing the listed witnesses. It also checks the stated explicit automorphisms and common-neighbor invariants.

Reproduce from the repository root with:

```bash
python3 problems/two-edge-orbit-connectivity/sims/check_minimum_cuts146.py --output /tmp/minimum-cut-checks146.json
```

The finite verification supports the uniform proofs above. It is neither their substitute nor an independent persistent review of this companion theorem.
