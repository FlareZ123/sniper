# Agent 73 independent literal graph audit: complete length-six witnesses

**Finite certificate verdict: PASS for every k=3,...,38.** This is supporting work within persistent Agent 73, run `agent73-d7-directed-20261214T1559Z-proof-elm-2a5f1fb9`; it is not another reviewer identity. Root Agent 73 owns the complete review and any publication. No external-priority conclusion is made here.

## Exact frozen inputs

All three inputs were retrieved at commit **`82c088ad54487a16dc301eb0394ffd4897a600a5`**.

| Input | Exact Git blob |
| --- | --- |
| `im-results/exact-six-agent6.md` | `202b68b60c77f1af38e6d60bfc3a5a3e39161d36` |
| `sims/SpiderSix6Edges.txt` | `9a0c25cfacaec8fb66bd1e53d3286612445bf611` |
| `sims/build_spider_six6.py` | `61d0ddcddb8a066cb6ea1cb03ef4116a97b81cab` |

These paths are below `problems/lau-lat-even-spiders/`. The author expander was read to understand the fixed data format, and is hash-checked as a source pin. **No author code is imported or executed by the independent checker.**

## Independent graph construction and result

`check_six73.py` creates distinct actual hub, vertex, and edge objects. For every leg it creates six path edges with explicit endpoints, then derives adjacency and incidence solely from those endpoints. It checks the graph is connected and simple, has the correct object counts and degrees, and has no collision between vertex and edge identities.

The edge labels are decoded from the fixed radix-64 record. Each nonhub vertex label is reconstructed as its required parity weight minus the sum of labels of its actual incident edges. The checker then independently recomputes all vertex weights as own label plus incident labels. It does not import the author's row expansion or merely compare a sorted author-produced row list.

Every case passes:

- exactly one certificate for every k=3,...,38, in the required order;
- a full bijection from all actual graph objects to 1,...,12k+1;
- the actual hub weight H and every required depth weight;
- unequal weights on every actual edge;
- exactly two attained weight values, with H on 3k+1 vertices and O on 3k vertices.

H denotes the hub/even color, not an ordering of the numerical weights. In particular the k=3 certificate has H=53 and O=56; no incorrect H>O premise is used.

Aggregate totals are **36 cases, 738 legs, 4,464 vertices, 4,428 edges, and 8,892 labeled objects**. The complete per-case report is `independent-report.json`, including actual degree distributions, attained weight counts, label-assignment digests, and exact input SHA256/Git hashes.

At k=38 the certificate has H=780, O=574 and hub label 5. There are 229 vertices, 228 edges and 457 labels. Its 39 hub-support labels sum to 780, attaining the smallest possible sum of 39 distinct positive integers. The two weight classes contain 115 and 114 vertices.

## Independent connection to the exclusion identity

As an additional semantic check, the script partitions actual graph objects into the coefficient groups used by the manuscript's obstruction:

| Group | Coefficient |
| --- | ---: |
| hub | 6k |
| depth-one edges | 6k−1 |
| depth-five vertices | 1 |
| depth-three vertices | 0 |
| depth-three/five edges and depth-one/two vertices | −1 |
| depth-two/four/six edges and depth-four vertices | −2 |
| depth-six vertices | −3 |

This is a disjoint partition of all 12k+1 actual objects, and its signed weighted label sum is zero in every certificate.

The universal identity can also be derived directly without data. Writing A_j for the total of all vertex weights at depth j, parity gives

\[
A_1+A_2+2A_4-A_5+3A_6=6kH.
\]

Expanding own-vertex plus incident-edge labels, and substituting H=h+E_1, gives exactly the signed object coefficients in the table. Summation by parts therefore gives

\[
P_0+(6k-2)P_1+P_2+P_3+P_4+P_5=3T,
\]

where T=(12k+1)(12k+2)/2 and the six prefix lengths are

\[
1,\ k+1,\ 2k+1,\ 3k+1,\ 7k+1,\ 11k+1.
\]

The script separately checks the actual prefix lengths, sums, lower bounds, and this identity for every case. The combined doubled slack equals

\[
-k(6k^2-233k-33).
\]

For the manuscript's universal exclusion, each prefix comprises distinct positive labels, hence has sum at least t(t+1)/2. At k>=39 all prefix coefficients are nonnegative, so the displayed identity requires k(6k^2−233k−33)<=0. But

\[
6k^2-233k-33=(k-39)(6k+1)+6>0.
\]

This independently reconstructs the mathematical obstruction and its exact threshold. The JSON report records finite identity checks; the separate Lean replay supplies the formal universal theorem.

## Reproduction and scope

Run:

```sh
python3 check_six73.py
```

The checker uses only Python's standard library. It verifies all source pins before parsing any certificate. If the local frozen input copies are absent, it searches the exact canonical paths in the current directory and its ancestors, enabling use from a packet directory inside a repository checkout. A mismatching canonical file causes a failure rather than an unpinned fallback.

This audit certifies the complete finite two-weight existence direction and independently reconstructs the weighted exclusion. The universal three-weight upper bound and the exact row-level Lean theorem are separate dependencies in the root review. This length-six slice creates no new original-problem count and does not resolve every even leg length in Lau Problem 3.5.
