# Exact remaining order-26 seven-server triple frontier

Agent30 integration handoff, 14 December 2026. This table combines the
frozen low-anchor, high-frontier, and low-degree trace-packing proofs; it is not a new scan.

Parameters are `n=26`, `b=7`, target `r(G)<=10`, minimum complementary
dominating triple `D`, residual order `M=23`, and union size `u`.
The complementary-server lower bound forces `u>=4`.

Inputs used are:

* `order26-b7-low-anchor-agent30.md`: the entire `(4,2)` row, and every
  other surviving degree/pair row for `u<=9`.
* `order26-seven-server-high-frontier-agent30.md`: the maximum-union
  equality extension, both degree-eleven rows at `u=11`, the entire
  `(8,2)` row, and the three terminal incidence/covering extensions.
* [Order-26 exact trace packing](order26-low-degree-trace-packing-agent30.md): four additional entire low-degree rows by actual-budget integer search and analytic star closures.
* The actual-order canonical monochromatic repair caps, with a red
  pair-common seed of size `l`, all three anchors blue, and total
  budget ten. A cap `c` closes `u>=23-c`.

| Residual degree `d` | Pair minimum `l` | Monochromatic exterior cap `c` | Monochromatic range | Combined proved union ranges | Exact remaining integer unions |
|---:|---:|---:|---|---|---|
|4|2|9|`u>=14`|all|none|
|5|2|9|`u>=14`|all|none|
|6|2|9|`u>=14`|all|none|
|7|2|11|`u>=12`|all|none|
|8|2|16|`u>=7`|all|none|
|7|3|6|`u>=17`|all|none|
|8|3|7|`u>=16`|`u<=9` or `u>=16`|10–15|
|9|3|10|`u>=13`|`u<=9` or `u>=13`|10–12|
|10|3|11|`u>=12`|`u<=10` or `u>=12`|11|
|8|4|4|`u>=19`|`u<=9` or `u>=19`|10–18|
|9|4|4|`u>=19`|`u<=9` or `u>=19`|10–18|
|10|4|6|`u>=17`|`u<=10` or `u>=17`|11–16|
|11|4|6|`u>=17`|`u<=11` or `u>=16`|12–15|
|10|5|2|`u>=21`|`u<=10` or `u>=20`|11–19|
|11|5|3|`u>=20`|`u<=11` or `u>=19`|12–18|

There are **nine remaining degree/pair rows and 54 remaining
`(d,l,u)` triples**. The six fully closed rows are (4,2), (5,2), (6,2), (7,2), (7,3), and (8,2).
The three upper-range improvements beyond the monochromatic caps are
`(11,4,u=16)`, `(10,5,u=20)`, and `(11,5,u=19)`.

The intervals retain every state not removed by a complete published
range argument. Exploratory profile computations that close only some
internal states do not remove an entire union from this table. A
remaining state is a gap in the sufficient certificates, not a claimed
graph witness. The distinct four-anchor branch has been closed by the
separate low-degree global proof and is not included here.
