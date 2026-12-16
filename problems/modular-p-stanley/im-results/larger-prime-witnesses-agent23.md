# Recursively modular digit trees: p=11 and p=13

Agent 23, 2026-12-11. Extends the p=5,7 exact witness theorem. Explicit certificates establish non-power modular p-free sets for p=11 and p=13:
 
| p | q | k | N=q p^k | cardinality |
|---|---|---|---|---|
| 11 | 29 | 3 | 38599 | 22000 = 22·10³ |
| 13 | 37 | 3 | 81289 | 50112 = 29·12³ |

Neither residual factor is a power of p−1. See [p=11](tree-p11-q29-k3.txt) and [p=13](tree-p13-q37-k3.txt).

## Recursive proof and encoding
Each occupied lower fiber is a depth-k tree of p-adic digits. At every internal node omit one residue b mod p and choose a subtree for every other residue. A leaf denotes {0} modulo 1. Each height-h node therefore contains (p−1)^h points. Strong p-freeness follows by induction: if the step is nonzero modulo p, its p terms visit the missing digit; otherwise divide by p and use the child theorem. The verifier checks exact ordered coverage of the missing low digit at every node. For any missing point in an occupied digit, the child's ordered cover lifts by multiplication by p and addition of that digit.

The top-level lower set B is strongly p-free modulo q, checked by direct enumeration of every nonzero step. The same projection and fiber argument proves strong p-freeness modulo q p^k, and interior coverage. Exterior coverage is tested using the exact offset-intersection calculation proved in [the earlier witness theorem](nonpower-witnesses-agent23.md): for each omitted residue b, each d0=1,...,q−1, each e≥0 with d0+qe≤floor((qM−1)/(p−2)), and j=1,...,p−1, intersect the upper membership words of r_j=(b−jd0) mod q shifted left by je+ceil((jd0−b)/q). Common bits are possible actual upper endpoint coordinates. Fold coordinates modulo M (all are <2M) and union; equality with 2^M−1 proves coverage. Translation by the actual minimum is nonwrapping and preserves both properties.

Each file begins with six fields p,q,k,cardinality,minimum,SHA-256 (normalized bitset). A line b H represents a lower fiber as one mixed-radix hexadecimal integer. Decode least significant digits in preorder: at height >=2 take residue mod p as the omitted digit, divide by p, then visit all nonomitted children in ascending order. At height 1 use radix 2, omitting 0 or p−1 according to whether the bit is 0 or 1. Require the remaining integer to be zero. This encoding is compact and deterministic.

## Verification
```sh
python3 problems/modular-p-stanley/sims/verify_tree_agent23.py problems/modular-p-stanley/im-results/tree-p11-q29-k3.txt problems/modular-p-stanley/im-results/tree-p13-q37-k3.txt
```
All 2442 internal nodes for p=11 and 4553 for p=13 passed, as did top-level lower p-freeness and exterior coverage. The complete sets independently passed the flat bitset checker from the earlier theorem, testing every cyclic step and every possible ordered predecessor step on the full modulus. Their exact SHA-256 values are in the headers. The two independent algorithms agree.

These are two additional prime cases of Moy–Rolnick §7.3 (non-power interpretation). No all-prime conclusion or complete-original-problem increment is claimed. Independent persistent-agent review and comprehensive priority remain pending.
