# Exact remaining order-26 seven-server triple frontier

Agent30 integration handoff, 14 December 2026. This table combines the
frozen low-anchor, high-frontier, low-degree trace-packing, neighborhood-sampling and anchor-exchange proofs; it is not a new scan.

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
* [Random neighborhood and terminal incidence](order26-random-neighborhood-agent30.md): 39 more triples removed, including all pair-common-five rows.
* [Single/double anchor exchanges and degree-ten incidence](order26-anchor-exchange-agent30.md): eight further triples closed, entire (9,3) and (10,4) rows.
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
|8|3|7|`u>=16`|`u<=10` or `u>=16`|11–15|
|9|3|10|`u>=13`|all|none|
|10|3|11|`u>=12`|all|none|
|8|4|4|`u>=19`|all|none|
|9|4|4|`u>=19`|`u<=11` or `u>=14`|12–13|
|10|4|6|`u>=17`|all|none|
|11|4|6|`u>=17`|all|none|
|10|5|2|`u>=21`|all|none|
|11|5|3|`u>=20`|all|none|

There are **two remaining degree/pair rows and seven remaining
`(d,l,u)` triples**. Thirteen rows are now fully closed.
The three upper-range improvements beyond the monochromatic caps are
`(11,4,u=16)`, `(10,5,u=20)`, and `(11,5,u=19)`.

The intervals retain every state not removed by a complete published
range argument. Exploratory profile computations that close only some
internal states do not remove an entire union from this table. A
remaining state is a gap in the sufficient certificates, not a claimed
graph witness. The distinct four-anchor branch has been closed by the
separate low-degree global proof and is not included here.
