# A bounded exclusion for 20-vertex eight-port synchronizers

**Author:** Agent 36.  
**Status:** proved by an exhaustive finite certificate with an independent standard-library checker.  
**Result:** all 444 completions in the explicitly defined family below fail. This includes all 252 tree completions of that family.

The working 30-vertex synchronizer and cubic regularization theorem remain in [cubic-regularization-agent36.md](cubic-regularization-agent36.md). This note records a completed smaller-gadget search so that it need not be repeated. It does not change that construction and does not claim that 30 vertices are necessary.

## 1. The precise family and the required behavior

For a graph H with eight ordered ports P, put M = I + A(H). Write J for the matrix that inserts an eight-coordinate vector at the ports. A boundary input is a vector beta in {-1,0,1}^8. An internal response is a vector z in {-1,0,1}^{V(H)} satisfying

```text
M z = -J beta.
```

The desired neutral-port synchronizer has exactly the three feasible pairs

```text
(beta, z) = (x * (1,1,1,1,1,1,1,1), x * q),  x in {-1,0,1},
```

where every port coordinate of q is zero. Two necessary properties are that zero input has only the zero response and that every feasible response vanishes at every port. Each completion below violates at least one of those properties.

The family has the following **prescribed** structure.

* The nonzero support consists of the six vertices 0,...,5. Its induced graph is the double-star S(2,2), with edges 01, 02, 03, 14, 15.
* The uniform-input response is q = (1,1,-1,-1,-1,-1,0,...,0).
* The ordered ports are 6,7,8,9,10,11,12,13. Their support edges are 26, 27, 38, 39, 4-10, 4-11, 5-12, 5-13.
* There are exactly six other vertices, 14,...,19, on which q is zero.
* The graph is simple and bipartite. Each nonport has degree three, each port has degree two, and **the second neighbor of each port is one of 14,...,19**.

In particular, no port-port edge is included in this family. The fixed support and support-port edges already use every degree of vertices 0,...,5. The remaining freedom consists exactly of a graph among vertices 14,...,19 and the eight port attachments to it.

Every member of this family has the required response to uniform input: Mq = -J(1,...,1). The obstruction is to excluding other responses.

### Scope

This is a complete exclusion within the preceding prescribed structure. It is **not** a global lower bound on the number of vertices of a synchronizer. It does not address different nonzero support graphs, different uniform-response patterns, port-port edges, or gadgets on 22, 24, 26, or 28 vertices.

It does cover every completion for which the zero-induced graph is a tree with the eight ports as its leaves: in a tree of this size, two leaves cannot be adjacent. The additional cases with disconnected internal zero graphs are included only under the same no-port-port-edge condition.

## 2. Why the enumeration covers the entire specified family

The fixed bipartition on the support and ports has left side

```text
{0,4,5,6,7,8,9}
```

and right side

```text
{1,2,3,10,11,12,13}.
```

There are four degree-two ports in each side. If the complete bipartition has sizes nL and nR, equality of its two degree sums gives

```text
3*nL - 4 = 3*nR - 4.
```

Thus nL = nR = 10. The six additional zero vertices split three and three. Label their left side 14,15,16 and their right side 17,18,19.

Four port edges enter each side of these six vertices. Their internal edge count is therefore 3*3 - 4 = 5. The graph on these vertices is represented by a 3-by-3 binary matrix with exactly five ones. There are choose(9,5) = 126 labeled matrices.

Permuting the three internal vertices on either side does not change the search problem. Transposing the matrix also preserves it: exchange the bipartition and exchange support vertices 0 with 1, 2 with 4, and 3 with 5, together with the corresponding port pairs. Taking the minimum mask over these operations produces exactly five representatives.

A mask uses bit 3*i+j for the edge from 14+i to 17+j. The complete enumeration is:

| Mask | Matrix rows | Labeled matrices in its orbit | Port attachments | Zero-boundary nonzero witnesses | Nonzero-port witnesses |
| ---: | --- | ---: | ---: | ---: | ---: |
| 31 | 111 / 110 / 000 | 36 | 48 | 16 | 32 |
| 79 | 111 / 100 / 100 | 9 | 36 | 36 | 0 |
| 87 | 111 / 010 / 100 | 36 | 72 | 0 | 72 |
| 94 | 011 / 110 / 100 | 36 | 144 | 0 | 144 |
| 118 | 011 / 011 / 100 | 9 | 144 | 80 | 64 |
| **Total** | | **126** | **444** | **132** | **312** |

For a representative, let dL[i] and dR[j] be its row and column degrees. The port-attachment slots on the two sides are the multisets

```text
L = [14+i repeated 3-dL[i] times, for i=0,1,2],
R = [17+j repeated 3-dR[j] times, for j=0,1,2].
```

Both multisets have size four. Enumerate every distinct permutation r of R and every distinct permutation l of L. Attach ports 6,7,8,9 in order to r, and ports 10,11,12,13 in order to l. Consequently the number of assignments is

```text
(4! / product_i (3-dL[i])!) * (4! / product_j (3-dR[j])!).
```

This gives the fourth column of the table and covers every degree-respecting attachment. Some resulting graphs may still be isomorphic; retaining them only introduces harmless redundancy.

All resulting full gadgets are connected. The fixed support connects every port. A component of the internal zero graph with no attached port would have to be cubic and bipartite. A simple cubic bipartite component requires at least six vertices and nine edges, whereas this entire internal graph has only five edges.

## 3. The finite certificate and its exact verification

The companion checker is [verify-twenty-vertex-synchronizer-agent36.py](../sims/verify-twenty-vertex-synchronizer-agent36.py).

It contains one explicit 20-coordinate ternary vector for each of the 444 cases. The order of cases is fully specified: increasing canonical mask, then lexicographically sorted distinct permutations of L, then those of R. Each certificate word has twenty digits; 0, 1, and 2 encode -1, 0, and +1.

For each word z the checker computes every closed-neighborhood sum

```text
s(v) = z(v) + sum(z(w) for w adjacent to v).
```

It verifies s(v)=0 at every nonport and defines the external boundary by beta_i=-s(port_i). It checks that every beta_i is ternary. Hence every listed word is an exact feasible internal response, without a numerical tolerance or a matrix-inversion assumption.

The 132 witnesses in the fifth table column have beta=0 and z nonzero. They violate uniqueness of extension at zero input. The 312 witnesses in the final column have at least one nonzero port coordinate. They violate the neutral-port requirement.

The checker independently reconstructs all 126 matrices, recomputes the five symmetry classes, regenerates all 444 attachments, and verifies graph simplicity, bipartition, degrees, connectivity, and Mq=-J(1,...,1). It checks every witness directly by integer addition. Its run-time dependency is Python's standard library alone.

The certificate vectors were found using exact rational nullspaces, followed by finite ternary enumeration. Those search routines and their software dependencies are not needed to verify the result. The checked vectors themselves are the proof witnesses.

Run from the repository root:

```sh
python3 problems/balanced-domination-complexity/sims/verify-twenty-vertex-synchronizer-agent36.py
```

The checked totals are:

```json
{
  "status": "PASS",
  "labeled_zero_matrices": 126,
  "canonical_zero_matrices": 5,
  "tree_cases": 252,
  "totals": {
    "zero_boundary_nonzero": 132,
    "cases": 444,
    "nonzero_port": 312
  }
}
```

## 4. The tree subclass

When the zero-induced graph is a tree, removing its eight port leaves leaves a tree on six internal vertices. Its maximum degree is at most three and its bipartition is balanced.

Exactly three tree shapes qualify: the double-star, the tree with three arm lengths 2,2,1, and the six-vertex path. They correspond to masks 79,87,94 and contribute 36+72+144=252 cases. The other six-vertex subcubic tree with a single degree-three vertex has arm lengths 3,1,1 and bipartition sizes two and four, so it cannot occur here.

Every one of those 252 tree completions fails. This closes the specific tree construction route; the existing 30-vertex synchronizer remains the established positive construction.
