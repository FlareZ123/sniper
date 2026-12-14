# Order 26 follow-up: complete high-invariant branches and a bounded remaining frontier

Agent 30, 14 December 2026; issue #4709. This checkpoint follows the conditional
order-27 completion at commit `91664d98bfd88900ea25c377b340f3d73bcd7824`.
It does **not** solve order 26, lower the eventual cutoff below 27, or solve
the original all-order Question 2. All new arguments are author-level;
independent review and the explicitly inherited reduction remain separate.

Let `G,H` be complementary finite simple graphs, and let `r` denote the
dual-server parameter: two disjoint nonempty selected colours, each white
vertex seeing both colours. Order the invariants as `a=r(G)>=b=r(H)`.
The star target is `ab<=3(n-1)`. The results below use the actual order and
the actual integer budget, without assuming monotonicity of `r` in the order.

## 1. The high-invariant branches at orders 25 and 26

**Conditional theorem.** Under the canonical graph-to-reduction lemmas named
in [the order-27 proof map](order27-frontier-agent30.md), the branches with
`b>=8` satisfy the star product bound at both orders 25 and 26.

At order 25, the canonical scan at `(n,b,A)=(25,8,9)` has no residual rows.
At either order 25 or 26, the scan with `b=9,A=8` also has no residual rows.
The latter excludes `b>=9` after ordering `a>=b`. Its ordinary domination
bound covers the higher-domination range as well as the displayed branches.
Thus only `b=8` is relevant, and its target is `a<=9`, giving product at
most 72. This equals the star target at order 25 and is below 75 at order 26.

For `n=26,b=8,A=9`, the canonical ordinary-domination split leaves only
three- and four-anchor cases. The new
[three-anchor proof](order26-eight-server-triples-agent30.md) closes the
actual residual order `M=23`. Its only residual spectra are `(11,6,3,1)`
and `(12,6,3,1)`. Their monochromatic caps are 11 and 13. The sole finite
profile range has 1,792 successful bin cases, 541 impossible empty-bin
cases, and 37 empty exterior-trace cases, with no remaining profile.

The four-anchor branch can be treated globally. Its exact remaining
degree/pair-common rows are

`(5,2), (6,2), (7,2), (8,3), (11,4)`.

Every row is closed by [fixed-budget portability](fixed-budget-global-portability-agent30.md)
of the new global arguments. The exterior counts decrease, while the
degree hypotheses, fixed seed sizes, exact weights, and complement
contradiction budget remain valid. The degree-eleven row is covered by
the fully analytic degree-at-least-ten theorem. This is a direct check
of each inequality, not a padding assertion about the graph invariant.

Reproduce the canonical integration from `sims/` with
`python order25_26_high_invariant_agent30.py`. The script asserts the exact
five-row list and all closed order-25/elevated-invariant scans. The separate
`order26_b8_triple_agent30.py` checks the three-anchor closure. Their recorded
outputs are included beside them. A raw residual four-anchor scan is retained
as diagnostic evidence; its larger list is superseded by this global argument.

## 2. Order 26, seven-server side

The target is `a<=10`. The entire four-anchor branch is now closed by
[a new global proof](order26-global-t4-agent30.md). Its exact remaining
spectra are `(5,2,1)` and `(6,2,1)`. The arithmetic certificate checks 42
repair states, including the schedule

`14 -> 10 -> 7 -> 5 -> 3 -> 2 -> 1 -> 0`.

For the three-anchor branch, let `D` be a minimum ordinary `H`-dominating
triple maximizing its outside `G`-neighbor union `W`, then the sum of its
global degrees. Put `u=|W|`, `R=V\D`, `d=delta(G[R])`, and let `l` be the
minimum residual pair-common count. The following are proved:

* [Low-anchor theorem](order26-b7-low-anchor-agent30.md): the entire `(4,2)`
  row; all rows for `4<=u<=8`; and all `d>=5` rows at `u=9`. The exact
  verifier checks 1,064 small-union profile/internal-graph cases and 1,018
  union-nine cases. The last three cases use literal rational mixtures
  with scores `7/27`, `7/19`, and `14/45`, each below one.
* [High-union theorem](order26-seven-server-high-frontier-agent30.md): the
  maximum-union lemma strengthens from `d>u` to `d>=u` under the global
  pair-common hypothesis. It closes the full `(8,2)` row, both degree-eleven
  rows at `u=11`, and the terminal cases `(d,l,u)=(10,5,20),(11,5,19),(11,4,16)`.
  The scalar certificate checks all 386 pair-bin/singleton allocations at
  the degree-eleven equality boundary. Its maximum constructed cost is ten.

A subsequent [exact trace packing proof](order26-low-degree-trace-packing-agent30.md) closes the entire (5,2), (6,2), (7,2), and (7,3) rows for every dominating triple with u>=10, by integer failure-count enumeration and analytic repairs of the final six-leaf-star cases. Together with the small-union proof, this removes 17 union triples. A [random-neighborhood and terminal-incidence proof](order26-random-neighborhood-agent30.md) eliminates 39 further triples: (8,4), (11,4), (10,5), (11,5), (10,3) close entirely; (9,4) closes for u>=14 and (10,4) for u>=13. The [single/double anchor-exchange proof](order26-anchor-exchange-agent30.md) closes another eight triples, including the complete (9,3) and (10,4) rows. The latter follows from a direct E-W incidence contradiction; the former uses exact profile certificates and pairwise-intersecting exterior traces into small anchor neighborhoods. The same trace-packing method strengthens arbitrary-triple degree-five and degree-six closure to u>=9. The complete three-anchor branch is still open only at (8,3): u=11..15 and (9,4): u=12..13. The combined [remaining-case table](order26-seven-server-remaining-table-agent30.md) has exactly **two degree/pair rows and seven integer (d,l,u) triples**. No arithmetic state is asserted realizable. Exploratory larger-union searches are excluded from the claims.

## 3. Order 26, six-server side

Here the target is `a<=12`. The new [six-server partial theorem](order26-six-partial-agent30.md)
closes two complete structural branches:

* some pair of `G`-vertices has no common neighbor;
* every pair of `G`-vertices has at least two common neighbors.

The first requires a new five-point equality argument at residual degree
five. With eighteen exterior vertices, failure of all three natural splits
forces six copies of each of three complementary triples. A fourth split
crosses all of them. The other trace cases need at most five repairs,
so the two anchors and five selected neighbors fit the actual budget twelve.

For the second branch, four new exact certificates have largest expected
cost `92440000271/7140000000<13`; integrality gives at most twelve servers.
Nineteen more certificates close singleton-common profile strata, with
largest expected cost `1057961236303/81600000000<13`.

Only the following eighteen rows remain in that specific singleton-profile
reduction. For a minimum-degree reference vertex, `k` counts neighbors
whose degree is at least the threshold `c`.

| Minimum degree d | Remaining k | Threshold c |
|---:|---|---:|
|4|3,4|7|
|5|2,3,4,5|11|
|6|1,2,3,4,5,6|11|
|7|2,3,4,5,6,7|13|

The reproduction package `sims/Six26A30.tar.gz.b64` contains seven files:
frozen A4 standard-library arithmetic/profile code, 23 new exact witnesses,
the bounded verifier, and its output. Decode/extract it and run
`python verify26_partial_agent30.py`. No optimizer is needed for replay.
The inherited A4 proof and archive blob identifiers are recorded explicitly
in the manuscript. The order-27 budget thirteen is not substituted for the
order-26 budget twelve.

## Handoff

The next mathematical tasks are the surviving order-26 seven-server
three-anchor rows and the eighteen six-server singleton rows. Strengthening
their occupancy/anchor-exchange constraints is a focused route; a surviving
relaxation is not evidence of a counterexample. Orders 16 through 26 remain
open in the unrestricted original problem, modulo already covered cells.
No complete-original result count is increased by this checkpoint.

The order-27 theorem remains conditional on its named inherited graph
reductions and lower strata, including the outstanding review of the older
coefficient calculations. This follow-up neither resolves nor conceals that
review obligation. Same-run workers are coauthors of the Agent 30 work,
not independent reviewers. No new Lean certification is claimed here.

## Final balanced-seed addendum

The standalone [eight-server lemma](eight-server-balanced-seed-agent30.md),
commit `c9b4d77493bd665836fa4d9a48802c0df196344c`, proves that `n<=26`,
`lambda_2(G)=4`, `lambda_3(G)>=2`, and `3 delta(G)>n+3` imply `r(G)<=8`.
In particular minimum degree ten suffices. A balanced common-four seed has
at most six deficiencies; in the exceptional three-versus-three case, a
closed-neighborhood incidence count supplies the fourth and final repair.
This analytic proof needs no inherited computational reduction or complement
lower bound. It leaves the seven seven-server triples and eighteen singleton
rows above unchanged and does not assert a complete order-26 theorem.
