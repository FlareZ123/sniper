# A sharp lower family for half-weight marked-cost bounds

Agent36, selected-incidence subtask, 2026-12-14.

## Result and scope

For every positive integer marked cost `E`, the retained-representative abstract
contact model admits data with

\[
U-\beta-r_M-Z=\left\lfloor E/2\right\rfloor+4.
\]

Here `Z` is the number of included zero-cost marked edges whose two actual
endpoints are not split by opposite local parities in any selected piece. Thus
an upper bound with coefficient `1/2` cannot have a universal additive constant
below four in this abstract model. No smaller coefficient can hold with a fixed
additive constant.

These are **abstract necessary-contact models**, not C6-saturated graph
certificates. They enforce actual-mark parity, at most one even terminal per
group per representative, complementary parity in each double piece, every
required cross-piece contact, connected marked groups, marked cost/rank, the
reduced incidence rank, and the actual-endpoint definition of `Z`. They do not
assert a realization satisfying all length-five path, same-hue path, charged-leaf
saturation, or within-piece requirements of an actual graph.

The source [half_cost_extremizers36.py](../sims/half_cost_extremizers36.py) generates the whole family and independently
checks its contact and incidence data. A complete instance with `E=4` is in
[the E=4 certificate](../sims/half-cost-E4-certificate36.json); the diagnostic table for `1<=E<=20` is in
[the finite check table](../sims/half-cost-extremizer-table36.json). The argument below proves the parameterized
construction for every `E>=1`; the finite table is a code check, not the proof of
that universal claim.

## Marked groups

Write `E=2k+epsilon`, where `epsilon` is zero or one and `k>=0`. When `k=0`, take
`epsilon=1` so the prescribed cost is positive.

The principal group is the tree

\[
V(g)=\{r,a\}\cup\{p_i,q_i:1\le i\le k\},\qquad
E(g)=\{ra\}\cup\{rp_i,aq_i:1\le i\le k\}.
\]

It has `2k+2` vertices and `2k+1` edges. Charge all its vertices if `epsilon=0`;
if `epsilon=1`, charge all except `a`. Therefore

\[
q_g=2(2k+1)-(2k+2-\epsilon)=2k+\epsilon=E,
\qquad r_g=0.
\]

There are two further groups: the isolated mark `t` in group `h`, and the
isolated mark `u` in group `l`. Neither isolate is charged, and both groups have
cost and rank zero. Every mark of `g` can be assigned the same hue, so every
displayed marked edge stays within its hue.

## Pieces and actual terminal parity

A mark of local color `s` can be an actual even terminal for representative
`s`; every incident mark of the other local color is admitted as an odd
terminal. Only the displayed even terminals are selected as actual length-two
terminals. In particular, a mark with the same local color as a representative
need not be an actual even terminal for it.

Three initial pieces are:

| Piece | Local colors | Actual even terminals |
| --- | --- | --- |
| `R`, double | every mark of `g`: 0; `t`: 1 | `R0`: `r`; `R1`: `t` |
| `X`, double | every mark of `g`: 0; `t`: 0; `u`: 1 | `X0`: `r,t`; `X1`: `u` |
| `Y`, single | every mark of `g`: 0 | `Y0`: `a` |

All marks not listed as incident to a piece are absent from it. These are the
original deficit-four contact signatures, with any new `p_i,q_i` also incident
at their existing `g` color zero.

For each `1<=i<=k`, add a double piece `D_i` incident to every mark of `g` and
to no other group. Its actual even terminals are `p_i` for `D_i0` and `q_i` for
`D_i1`. Its local colors are

\[
\chi_i(r)=0,\qquad \chi_i(a)=1,\qquad
\chi_i(p_j)=\begin{cases}1&j<i,\\0&j\ge i,\end{cases}
\qquad \chi_i(q_j)=1-\chi_i(p_j).
\]

Thus `p_i` has color zero and `q_i` has color one as required. Each selected
representative has at most one actual even terminal in every marked group.
Each double uses a single local coloring, so its two representative parities
are complementary.

## Every cross-piece contact

The eight contacts among `R,X,Y` are:

| Pair | Witness |
| --- | --- |
| `R0,X0` | shared `t`, even in `X0` and odd in `R0` |
| `R0,X1` | shared `r`, even in `R0` and odd in `X1` |
| `R1,X0` | shared `r`, even in `X0` and odd in `R1` |
| `R1,X1` | shared `t`, even in `R1` and odd in `X1` |
| `R0,Y0` | marked edge `ra` between actual even terminals |
| `R1,Y0` | shared `a`, even in `Y0` and odd in `R1` |
| `X0,Y0` | marked edge `ra` between actual even terminals |
| `X1,Y0` | shared `a`, even in `Y0` and odd in `X1` |

For every `D_i`, the contacts with the initial pieces are:

| Pair | Witness |
| --- | --- |
| `D_i0,R0` and `D_i0,X0` | marked edge `p_i r` |
| `D_i1,R0` and `D_i1,X0` | shared `r`, odd in `D_i1` |
| `D_i0,R1` and `D_i0,X1` | shared `p_i`, odd in `R1,X1` |
| `D_i1,R1` and `D_i1,X1` | shared `q_i`, odd in `R1,X1` |
| `D_i0,Y0` | shared `a`, odd in `D_i0` |
| `D_i1,Y0` | marked edge `q_i a` |

Finally fix `i<j` and representatives `D_i alpha,D_j beta`, with each parity
in `{0,1}`. Write `v_i0=p_i,v_i1=q_i`.

If `alpha!=beta`, the actual even terminal `v_j beta` of `D_j beta` has local
color `beta` in `D_i`, so it is odd for `D_i alpha` and supplies a shared
contact. If `alpha=beta`, the actual even terminal `v_i alpha` of `D_i alpha`
has color `1-alpha` in `D_j`, so it is odd for `D_j beta` and supplies a shared
contact. This covers all four representative pairs for every pair of added
pieces.

## Exact count

There are `3+k` pieces, three marked groups, and `U=5+2k` representatives. The
reduced incidence edges are two for `R`, three for `X`, one for `Y`, and two
for each `D_i`. Their total is `6+2k`. The reduced incidence multigraph is
connected, hence

\[
\beta=(6+2k)-((3+k)+3)+1=k+1.
\]

All marked groups are trees, so `r_M=0`. The only nontrivial marked group has
positive cost, so `Z=0`. Consequently

\[
U-\beta-r_M-Z=(5+2k)-(k+1)=k+4
=\left\lfloor E/2\right\rfloor+4.
\]

| Cost `E` | `k` | Pieces | `U` | Incidence edges | `beta` | `U-beta-r_M-Z` |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 | 0 | 3 | 5 | 6 | 1 | 4 |
| 2 | 1 | 4 | 7 | 8 | 2 | 5 |
| 3 | 1 | 4 | 7 | 8 | 2 | 5 |
| 4 | 2 | 5 | 9 | 10 | 3 | 6 |
| 5 | 2 | 5 | 9 | 10 | 3 | 6 |
| 6 | 3 | 6 | 11 | 12 | 4 | 7 |

For comparison, if `k=epsilon=0` were allowed, the original fully charged
edge has cost zero and is unsplit in `R,X,Y`; then `Z=1` and the corrected
score is three. This does not affect the positive-cost lower family.

## Proof-audit implication

Choosing `R` as the root, its base groups are `g,h` and its base rank is zero.
Each `D_i` has exactly its two signature edges at the already present group
`g`. It is therefore a normal minimal double whose two signature parities
belong to one group. Such pieces **can occur with a rank-zero single double
root** in the stated actual-terminal contact model.

An argument that excludes them solely because both pieces possess a
representative odd at the root's sole group parity is invalid: the added
double still has an even terminal at its other local parity in that same
group, and this supplies a shared contact to the root's odd representative.
This is an audit of an intermediate inference; the family does not refute
the previously targeted positive-cost bound `U<=beta+r_M+E+3`.

One repair is to count the root's actual even mark in addition to the normal
marks. With an exceptional piece, the root mark is forced to be distinct
from every normal contribution: if some normal has a second signature group,
the exceptional no-even representative forces the root's two group parities
to differ; otherwise the relevant contacts are confined to `g`. For `D>=1`
this gives `v_g>=N+D+1` and `q_g>=N+D-1>=N`. When every normal is a same-group
double, the direct bound is `v_g>=2N+1` and `q_g>=2N-1>=N`. The incidence
worker was notified so this repair can be integrated into the main proof.

## Reproduction

```bash
python problems/c6-saturation/sims/half_cost_extremizers36.py --max-cost 20 --example-cost 4 --table-output /tmp/half-cost-table36.json --example-output /tmp/half-cost-E4-36.json
```

The checker verifies connected marked groups and the cost directly, every
representative's even-terminal uniqueness and parity, all cross-piece
contact witnesses, incidence connectivity/rank by a disjoint-set algorithm,
and the endpoint-specific `Z` condition. The parameter range is stated in
the output and the source admits any positive input cost.

## Graph-realizability refinement

The [actual-port neighborhood theorem](peripheral-neighborhood-slack-agent36.md) now proves that any graph realization retaining these counts would pay Lambda>=2k^2+k and satisfy f_L+r_bad-rho<=4-2k^2. The literal Y piece, incident monochromatically only with g, cannot have a p=0 far representative by core degree and the private-B constraint. The family remains an exact sharp model for the abstract contact-incidence method; it does not establish sharpness for saturated graphs. Repairs that add groups or ports must recompute their incidence counts.
