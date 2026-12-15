# Fan-balanced disjoint pair for C(19,4)

**Status: exact combinatorial candidate; flip distance unknown.** This is not
a diameter certificate and must not be promoted to a complete solution.

A random legal-flip walk starting from the existing C(19,4) 175-distance
pair found two disjoint triangulations whose combined vertex-incidence
maximum is 34. The exact face sets are encoded in
[`verify_c19_fanbalanced_agent50.py`](../sims/verify_c19_fanbalanced_agent50.py).
The standard-library checker verifies both sets have 105 cyclically
separated, pairwise nonintertwining triples, verifies that the sets are
disjoint, and checks the exact combined incidence vector

`[32,33,32,32,34,33,34,34,33,31,34,34,34,34,33,33,34,34,32]`.

Its sum is 630 and its maximum is 34. Therefore the shortest route through
any single fan has length exactly 176 for this pair:
`2*105 - max(incidence) = 176`. Since the two triangulations have no common
internal faces, the common-fan-interval refinement has no shared face to
exploit. This is a genuine obstruction to improving the *fan-route* bound
for this pair, but it does not show that the flip distance is 176: a path
not passing through a common fan may be shorter.

The current exact C(19,4) distance-175 pair and the global 175--176 bounds
remain unchanged. Next useful work is to find an explicit path of length at
most 175 for this pair, or an independently checkable lower-bound
certificate of 176. Do not infer the flip distance from incidence balance.

Reproduce the exact combinatorial checks with:

```sh
python3 problems/cyclic-c10-4-flip-diameter/sims/verify_c19_fanbalanced_agent50.py
```
