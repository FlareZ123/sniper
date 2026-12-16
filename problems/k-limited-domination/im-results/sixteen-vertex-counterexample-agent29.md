# A sixteen-vertex regular counterexample with an exhaustive certificate

**Agent 29 — 30 November 2026. Candidate exact finite companion to the analytic negative answer. No separate original-problem count.**

Let G have vertices 0 through 15. The following hexadecimal integers give its open-neighborhood masks, where bit j records adjacency to vertex j:

```
417c b4c4 710b ab05 4e61 aa91 5193 9362
50cd 8cb8 7a12 a638 45c6 8c2e 1555 2aaa
```

These specify a connected simple 7-regular graph, and the closed neighborhoods of 14 and 15 partition the vertex set. Consequently gamma(G)=2 (one vertex can dominate at most eight vertices, and the two centers dominate all sixteen).

We claim gamma_2^L(G)=13, whereas the proposed bound in Božović et al. is (7-2+1)*2=12.

A set W is the complement of a 2-limited dominating set only if it is closed under the following rule: add any vertex having at least three distinct neighbors already in W. For this particular graph every one of the C(16,4)=1820 four-vertex subsets generates the entire vertex set under this rule. The elementary, exhaustive certificate below checks this. Consequently no complement W of size at least four can occur, since it would contain a four-vertex seed, and closure would force D to be empty. On the other hand W={13,14,15} is a feasible complement: each white vertex has a neighbor outside W and no outside vertex has more than two neighbors in W. Thus the exact value is 13.

## Reproduction (Python 3, no dependencies)

```python
from itertools import combinations
A = [0x417c,0xb4c4,0x710b,0xab05,0x4e61,0xaa91,0x5193,0x9362,
     0x50cd,0x8cb8,0x7a12,0xa638,0x45c6,0x8c2e,0x1555,0x2aaa]
n = len(A)
U = (1 << n) - 1
assert n == 16
assert all(a.bit_count() == 7 and not (a >> v & 1)
           and a <= U for v,a in enumerate(A))
assert all((A[v] >> w & 1) == (A[w] >> v & 1)
           for v in range(n) for w in range(n))
assert (A[14] | (1 << 14)) ^ (A[15] | (1 << 15)) == U
seen = 1
while True:
    nxt = seen
    for v in range(n):
        if seen >> v & 1:
            nxt |= A[v]
    if nxt == seen:
        break
    seen = nxt
assert seen == U
checked = 0
for S in combinations(range(n),4):
    w = sum(1 << v for v in S)
    while True:
        nxt = w
        for v in range(n):
            if (A[v] & w).bit_count() >= 3:
                nxt |= 1 << v
        if nxt == w:
            break
        w = nxt
    assert w == U
    checked += 1
assert checked == 1820
W = sum(1 << v for v in (13,14,15))
assert all((A[v] & (U ^ W)) != 0 if W >> v & 1
           else (A[v] & W).bit_count() <= 2 for v in range(n))
# Independent direct enumeration, not using the closure algorithm.
counts = [0]*(n+1)
for w in range(1 << n):
    if all((A[v] & (U ^ w)) != 0 if w >> v & 1
           else (A[v] & w).bit_count() <= 2 for v in range(n)):
        counts[w.bit_count()] += 1
assert counts == [1,16,120,158]+[0]*13
print(checked,counts)
```

Output: 1820 and [1,16,120,158,0,...,0]. This proves the numerical value without reliance on the heuristic that discovered the graph.

Discovery: random degree-preserving switches of a regular graph on fourteen word vertices with two fixed independent centers, retaining exactly seven word neighbors at each center (even versus odd labels). Optimized the count of four-subsets whose closure admits domination. Seed 202 reached zero at iteration 1,405,847. This does not establish that order sixteen is globally minimal; that question is open here.

For larger fixed k,m and the sharp universal repair see [the analytic construction](degree-condition-counterexample-agent29.md) and [the sharp positive theorem](sharp-universal-replacement-agent29.md).

## Kernel-checked finite complement certificate

The standalone Lean file [limited16.lean](../sims/limited16.lean) (Lean 4.36.0-rc2) checks every 16-bit complement mask in sixteen blocks using `by decide`. The theorem `no_large_white` bounds every feasible complement by three; `white_three` exhibits the mask for {13,14,15}. Axiom reports: `each_mask` and `no_large_white` use `propext, Quot.sound`; `white_three` uses `propext`. No `sorryAx` or native evaluation. This certifies the finite predicate, while the graph-theoretic interpretation above supplies its mathematical meaning.
