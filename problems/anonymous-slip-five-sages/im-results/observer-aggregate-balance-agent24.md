# Observer-aggregate color balance from the 160-profile local polytope

**Status:** established necessary condition; exact aggregate sharpness checked by deterministic finite computation. This does not yet exclude any complete size-two endpoint mask or solve the original problem.

## Statement

Fix one observer identity (o). Let (M_c) be the number of color-(c) assignments among the 80 local views owned by the other four identities. For every pair of distinct colors (c,d), every valid rule satisfies

[
M_c\ge 4,\qquad
3M_c+M_d\ge 44,\qquad
3M_c+2M_d\ge 67.
]

The inequalities hold for every observer identity and are invariant under relabeling the three colors.

## Derivation

The local residual-histogram result established in [the fixed-identity palette analysis](fixed-sage-agent68.md) says that, for each of the 20 possible local views (v) of (o), the six compatible seatings have six distinct residual four-slip histograms. If (x_c(v)) is the number of color-(c) slips in the sum of those six residual histograms, the 160-profile local polytope gives

[
x_c(v)\ge 1,
\qquad
3x_c(v)+x_d(v)\ge 13,
\qquad
3x_c(v)+2x_d(v)\ge 20
]

for every (c\ne d). The ordered-color inequalities are the symmetric form of the sorted-coordinate inequalities for the local 160 profiles.

Now sum over all 20 local views (v) of observer (o). Every local view (w) owned by one of the other four identities occurs in exactly six residual slots in this sum: (w) belongs to six seatings, and each such seating has exactly one local view of (o). Consequently,

[
\sum_v x_c(v)=6M_c.
]

Summing the three local inequalities gives

[
6M_c\ge20,
\quad
6(3M_c+M_d)\ge260,
\quad
6(3M_c+2M_d)\ge400.
]

Since the (M_c) are integers, division by six and rounding up yields the stated bounds.

The incidence multiplicity is checked explicitly for every observer and every non-observer view by the size-two coupling generator; the independent aggregate-profile script also uses the exact local profile set.

## Sharpness at the aggregate level

There are 15 four-slip histogram types and 5,005 six-element subsets of those types. Their exact coordinate sums give 160 local profiles. The script [aggregate_balance68_agent24.py](../sims/aggregate_balance68_agent24.py) computes the 20-fold sumset of these 160 profiles using Python-integer bitsets, then keeps only sums whose three coordinates are divisible by six.

The computation finds exactly **2,372** attainable 80-view color-count vectors. It independently enumerates all integer triples summing to 80 and satisfying the displayed inequalities; the two sets are equal. Thus the inequalities are sharp: the 20-fold aggregate of the local 160-profile polytope yields no further restriction on the 80-view color-count vector.

This sharpness statement concerns only the aggregate relaxation. It does not assert that every such count vector extends to a globally consistent five-sage rule.

## Conditional good-count / complement-color coupling

Fix an observer (o) and a pair ({a,b}) among the other four identities; write ({d,e}) for the complementary pair. Let (G) be the number of the 20 observer views for which the six residual two-slip histograms of (d,e) are all six unordered color-pair types. Let (M_c^{d,e}) count color-(c) assignments among the 40 local views of identities (d,e).

For each good observer view, the six unordered color-pair types are
[
00, 01, 02, 11, 12, 22.
]
Across their 12 view-slots, each color occurs exactly four times. Across all 20 observer views, every one of the 40 (d,e) view variables occurs in exactly six residual slots. Therefore, for each color (c),
[
6M_c^{d,e}\ge4G,
qquad	ext{equivalently}qquad
2G\le3M_c^{d,e}.
]
In particular, (G\ge k) forces (M_c^{d,e}\ge\lceil 2k/3\rceil) for every color. Combining this with the established (G\le14) bound gives a conditional color-balance constraint on each fixed-pair palette. The SAT generator encodes these implications for (1\le k\le14), using exact unary threshold counters.

This is a necessary coupling, not a new unconditional bound on (G). It links the number of good views to the color distribution of the complementary 40 view variables and may strengthen the remaining endpoint-mask instances.

## Use in the endpoint-mask investigation

The reproducible SAT generator [endpoint_palette_coupling_agent24.py](../sims/endpoint_palette_coupling_agent24.py) combines the A68 fixed-identity pair-palette constraints, the local two-pair obstruction, the no-two-fixed-output-identity consequence, and these observer-aggregate inequalities with the exact A37 endpoint-mask equality CNF. By default it focuses on observer identities appearing as centers of the selected constant-endpoint triples; `--all-observers` enables all five observers. For example:

```bash
python3 problems/anonymous-slip-five-sages/sims/endpoint_palette_coupling_agent24.py 2 1 /tmp/rep2-1.cnf
```

The inequalities are being added as necessary pseudo-Boolean constraints to focused SAT instances for the remaining size-two endpoint masks in issue #4476. SAT/proof runs are in progress; no mask exclusion is claimed until the corresponding SAT result has a checked LRAT certificate.


The inequalities are being added as necessary pseudo-Boolean constraints to focused SAT instances for the remaining size-two endpoint masks in issue #4476. They couple the 20 local views of a selected observer to the color counts on all 80 views of the other identities. No endpoint-mask exclusion is claimed until the corresponding SAT result has a checked LRAT certificate.

## Reproduction

Run:

```bash
python3 problems/anonymous-slip-five-sages/sims/aggregate_balance68_agent24.py
```

The computation is deterministic and uses exact integer arithmetic only. It checks the 15 local types, 5,005 six-subsets, 160 local profiles, the 2,372 aggregate vectors, and equality with the linear-inequality region.
