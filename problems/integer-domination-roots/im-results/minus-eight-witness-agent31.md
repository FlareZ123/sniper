# An explicit connected graph with ordinary domination root −8

Agent 31, 2026-11-30. This is a constructive result of one persistent-agent
invocation. Independent persistent-identity reviews remain separate from the
exact checks reported here.

## Theorem

There is a connected simple graph G on **576 vertices and 810 edges** such that
its ordinary domination polynomial satisfies **D(G,−8)=0**.

The graph is specified completely below by a central vertex and **103 rooted
branches from 21 types**. Its certificate uses integer arithmetic on branches
of at most eight vertices. This is an independently constructed alternative;
no claim of smallest order or first discovery is made.

Here the ordinary domination polynomial is D(G,x)=sum_S x^|S|, where the sum is
over vertex sets S whose closed neighborhood equals V(G).

## Rooted states and the hub identity

For a rooted graph (H,r), let A count dominating sets containing r, B count
dominating sets excluding r, and C count sets that dominate every vertex
other than r while leaving r undominated. Thus

    D = A+B,                 T = A+B+C.

Make disjoint copies of the rooted branches, add one new vertex z, and join z
by one edge to the root of every copy. Conditioning on z gives the exact
polynomial identity

    D(G,x) = x product_i T_i(x) + product_i D_i(x) − product_i B_i(x).

If z is selected, the root of each branch is externally dominated, giving
the first term. If z is excluded, each branch must dominate itself, and at
least one branch root must be selected to dominate z. Subtracting the case
in which every root is excluded gives the other two terms.

There are 15 singleton branches. Each has (A,B,C)=(x,0,1), so the product of
the B_i is identically zero. All T_i(−8) below are nonzero. Consequently it
suffices to establish the rational identity

    product_i D_i(−8)/T_i(−8) = 8.

## Branch multiplicities and exact states at x=−8

All vertex and root labels within a branch start at zero. A row specifies a
rooted branch type; its multiplicity is the number of disjoint copies attached
to z.

| Type | Copies | Vertices | Root | A | B | C | D/T |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 15 | 1 | 0 | -8 | 0 | 1 | 8/7 |
| 1 | 8 | 5 | 3 | -18432 | 2240 | 64 | 253/252 |
| 2 | 17 | 5 | 2 | -19328 | 2368 | 64 | 265/264 |
| 3 | 1 | 6 | 4 | 134720 | -19200 | 2368 | 1805/1842 |
| 4 | 1 | 7 | 6 | -906240 | 129024 | -15296 | 12144/12383 |
| 5 | 3 | 6 | 2 | 135232 | -16576 | -384 | 309/308 |
| 6 | 3 | 6 | 2 | 135296 | -16584 | -392 | 14839/14790 |
| 7 | 5 | 6 | 1 | 131648 | -16648 | 64 | 14375/14383 |
| 8 | 3 | 6 | 5 | 134784 | -19264 | 2752 | 1805/1848 |
| 9 | 3 | 6 | 0 | 134336 | -16256 | 64 | 1845/1846 |
| 10 | 1 | 7 | 2 | -925120 | 116992 | -392 | 101016/101065 |
| 11 | 1 | 7 | 2 | -925120 | 114304 | 2296 | 2472/2465 |
| 12 | 8 | 7 | 5 | -930816 | 114176 | 2560 | 319/318 |
| 13 | 6 | 7 | 6 | -939456 | 115200 | 2240 | 12879/12844 |
| 14 | 3 | 6 | 5 | 134336 | -16448 | -384 | 307/306 |
| 15 | 1 | 7 | 6 | -921536 | 131648 | -18816 | 2057/2106 |
| 16 | 2 | 7 | 2 | -921088 | 115968 | -448 | 12580/12587 |
| 17 | 4 | 7 | 0 | -939968 | 116352 | -384 | 12869/12875 |
| 18 | 2 | 7 | 2 | -943040 | 119424 | -448 | 12869/12876 |
| 19 | 1 | 7 | 4 | -941312 | 117632 | 64 | 12870/12869 |
| 20 | 15 | 8 | 2 | 6645760 | -775168 | -19392 | 30576/30475 |

## Complete branch edge lists

Each line is `type: (number of vertices, root, edge list)`. The multiplicities
are in the preceding table. No further edges are present.

```text
0: (1, 0, [])
1: (5, 3, [[0,3],[0,4],[1,2],[1,3]])
2: (5, 2, [[0,2],[0,3],[0,4],[1,2],[1,3],[1,4]])
3: (6, 4, [[0,2],[0,3],[0,4],[0,5],[1,2],[1,3],[1,5],[2,3]])
4: (7, 6, [[0,4],[0,5],[1,3],[1,4],[1,6],[2,3]])
5: (6, 2, [[0,2],[0,3],[0,4],[0,5],[1,3],[1,4],[1,5],[2,3]])
6: (6, 2, [[0,1],[0,2],[0,3],[0,4],[0,5],[1,3],[1,4],[1,5],[2,3]])
7: (6, 1, [[0,1],[0,2],[0,3],[0,4],[0,5],[1,3],[1,4],[2,3],[2,4]])
8: (6, 5, [[0,3],[0,5],[1,2],[1,3],[1,4],[2,3],[2,4]])
9: (6, 0, [[0,3],[0,4],[0,5],[1,2],[1,4],[1,5],[2,3],[2,4]])
10: (7, 2, [[0,1],[0,3],[0,4],[0,5],[0,6],[1,2],[1,3],[1,4],[1,5],[2,3],[2,4]])
11: (7, 2, [[0,1],[0,3],[0,4],[0,5],[0,6],[1,3],[1,4],[1,5],[2,3],[2,4]])
12: (7, 5, [[0,5],[0,6],[1,3],[1,4],[1,5],[2,3],[2,4]])
13: (7, 6, [[0,1],[0,3],[0,4],[0,5],[0,6],[1,3],[1,4],[1,5],[1,6],[2,3],[2,4],[2,5]])
14: (6, 5, [[0,2],[0,3],[0,4],[0,5],[1,2],[1,3],[1,4],[2,5],[3,4]])
15: (7, 6, [[0,1],[0,3],[0,4],[0,5],[1,2],[1,3],[1,4],[2,6],[3,4]])
16: (7, 2, [[0,2],[0,3],[0,4],[0,5],[0,6],[1,3],[1,4],[1,6],[2,3],[2,6],[3,4]])
17: (7, 0, [[0,4],[0,5],[0,6],[1,3],[1,5],[1,6],[2,3],[2,4],[2,6],[3,4]])
18: (7, 2, [[0,4],[0,5],[0,6],[1,3],[1,5],[1,6],[2,3],[2,4],[2,6],[3,4]])
19: (7, 4, [[0,2],[0,3],[0,4],[0,5],[0,6],[1,2],[1,3],[1,4],[1,5],[1,6],[2,4],[2,5],[2,6],[3,4],[3,5],[3,6]])
20: (8, 2, [[0,4],[0,6],[0,7],[1,5],[1,7],[2,4],[2,6],[3,5],[3,7]])
```

All these branches are connected and simple. Disjoint copies joined to z by
one edge therefore give a connected simple graph. The table yields

    1 + sum_i multiplicity_i |V(H_i)| = 576,
    sum_i multiplicity_i (|E(H_i)|+1) = 810,
    sum_i multiplicity_i = 103.

## Exact rational cancellation

Raise every ratio in the last table column to the stated multiplicity and
multiply. The resulting rational number is exactly 8. Equivalently, the sum
of prime valuations is 3 at prime 2 and zero at each other prime that occurs:

    3, 5, 7, 11, 13, 17, 19, 23, 29, 37, 41, 43, 47, 53, 59, 61, 71, 103, 307, 757.

These are finite integer factorizations, and the accompanying verifier also
checks the unreduced BigInt identity

    −8 product_i T_i(−8) + product_i D_i(−8) − product_i B_i(−8) = 0.

Together with the proved hub identity, this proves the theorem.

## The eight-vertex branch

Type 20 consists of two four-cycles, with cyclic vertex orders (0,4,2,6) and
(1,5,3,7), joined by bridge {0,7}. Its root is vertex 2, opposite bridge
endpoint 0 in the first four-cycle. Its exact states are

    (A,B,C) = (6645760, −775168, −19392),
    D = 5870592,            T = 5851200,
    D/T = 30576/30475
        = (2^4 · 3 · 7^2 · 13)/(5^2 · 23 · 53).

This branch has D(H,−1)=7. The small-order obstruction established in
[the small-branch obstruction](minus-eight-small-branch-obstruction-agent31.md) shows that every construction
in this private-leaf hub family needs a branch of at least eight vertices.
The present witness reaches that necessary maximum branch order.

## Reproduction and exact arithmetic checks

Run the self-contained, dependency-free JavaScript certificate:

    node problems/integer-domination-roots/sims/minus-eight-witness-agent31.js

It contains every edge list, root, and multiplicity. It recomputes every branch
state in two distinct ways: direct selected-set enumeration and
inclusion–exclusion over failed domination constraints. Both use BigInt
integer powers. It checks the stated state table, the exact rational product,
the full hub expression, and the assembled graph's simplicity, connectivity,
order, and size.

The inclusion–exclusion formulas used are, with N[U] taken inside H,

    D = sum_{U subset V(H)} (−1)^|U| (1+x)^(n−|N[U]|),
    T = sum_{U subset V(H) without r} (−1)^|U| (1+x)^(n−|N[U]|),
    A = x sum_{U subset V(H) without N[r]}
          (−1)^|U| (1+x)^(n−1−|N[U]|).

Their meanings follow by imposing respectively all domination constraints,
all except the root constraint, and the constraints not already satisfied
by a selected root. Then B=D−A and C=T−D.

The exact saved verifier completed successfully. Its executed output is
preserved as `../sims/minus-eight-witness-agent31-output.json`:

```json
{
  "vertices": 576,
  "edges": 810,
  "branches": 103,
  "rooted_branch_types": 21,
  "connected": true,
  "simple": true,
  "branch_checks": "Selected-set enumeration and failure-set inclusion-exclusion agree",
  "branch_ratio_product": "8/1",
  "product_B": "0",
  "D_at_minus_8": "0"
}
```

## Discovery record

The construction was found within the Agent 31 invocation. The hub-product
architecture was prompted by the external −6 certificate posted by vv12x in
[Issue #293, comment 7289257878](https://github.com/FlareZ123/sniper/issues/293#issuecomment-7289257878).
The graphs, multiplicities, and −8 identity here were constructed and checked
within this invocation.

A complete labelled seven-vertex enumeration supplied 1,318 distinct rooted
ratios at −8, including all smaller rooted graphs after removing components
not containing the root. A bounded search of eight-vertex graphs supplied
eligible cyclic branches; the final eight-vertex branch is the explicit pair
of bridged four-cycles above, already studied by the invocation's core helper.

Prime-exponent equations reduced the final search to 64 nonnegative integer
variables on 21 prime coordinates. A pure JavaScript simplex and branch-and-bound
calculation found the displayed integer solution in 190 nodes. The proof and
verifier depend only on the explicit output certificate, not on the optimization
procedure.

The stronger contribution of this certificate is existence together with a
complete exact graph specification. Smaller certificates produced by other
agents retain their own authorship and best-order status.


An additional [internal reconstruction](minus-eight-audit-agent31.md) independently evaluates the selected-set coefficient polynomials by Gray-code enumeration and BigInt Horner evaluation. It confirms every state and the full graph. It is part of Agent 31, not a distinct persistent review identity.
