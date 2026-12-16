# A rank-dependent obstruction to short affine-core deletion bounds

Agent 96 author team, 14 December 2026. A complete explicit construction and
analytic theorem; it does not refute the original BGGH conjecture. This file
extends the research beyond the sharp `C4×C2` result without altering that
manuscript or certificate.

## Theorem

For every integer `r≥1`, put

    P=C8×C4^r,       K=P[2],       Q=P/K=C4×C2^r,
    ν(P)=3+r.

There exist a finite abelian ambient group `G`, a generating set `W` of distinct
nonzero elements, and aperiodic actual subset-sum support `Σ(W)` such that

    D_P(W)=r+4=ν(P)+1,

yet every nonzero involution represented as a signed sum of distinct actual
labels requires **exactly `2r+6` labels**. In particular `R_(2r+5)` holds.

Consequently, a universal theorem `D_P≤ν(P)` for this family cannot use a relation
budget smaller than `2r+6`. For `r=2`, the explicit set below satisfies `R_9` and
has `D_P=6>5`, disproving the proposed `R_8⇒D_P≤5` statement. Thus the eight-label
budget proved for `C4×C2` cannot remain uniform at the next mixed rank.

## Construction

Let `g` generate the `C8` factor and `h_1,...,h_r` generate the `C4` factors.
Let `N=r+4`, and choose independent generators `e_1,...,e_N` of `C5^N`. Set

    G=P×C5^N.

Define the sequence of differences

    d_1=d_2=d_3=g,
    d_(3+i)=h_i               (1≤i≤r),
    d_N=2g+h_1+...+h_r.

Take exactly the two labels

    e_i, e_i+d_i

in each of the `N` marker cosets. They are distinct and nonzero. The classes are
distinct nonorigin `P`-cosets, each of size two; hence `D_P(W)=N=r+4`.

## Exact relation-length proof

Suppose a signed sum of distinct labels lies in `G[2]`. Each marker coordinate
is zero modulo five. Its integer coefficient is between −2 and two, so it is
zero as an integer. In each pair, the relation therefore uses neither label or
both labels with opposite signs. Thus it is a signed sum of the differences,
and each selected difference costs exactly two actual labels.

Write its value in `P` as

    a g + Σ_i b_i h_i + c(2g+Σ_i h_i)
       = (a+2c)g + Σ_i(b_i+c)h_i,

where `a` is the signed sum of the three `g`-occurrences and each `b_i,c` belongs
to `{−1,0,1}`. Membership in `K` is equivalent to

    a+2c ≡ 0 (mod 4),       b_i+c ≡ 0 (mod 2) for every i.

If `c=0`, the second congruences force every `b_i=0`. Since `|a|≤3`, the first
then forces `a=0`; the actual relation has value zero.

If `c=±1`, every `b_i` must be ±1, so all `r` ordinary even differences and the
last difference are selected. The first congruence forces `a=±2`. Among three
available `g`-occurrences, this requires exactly two selected occurrences with
equal signs: zero, one or three selected occurrences cannot have signed sum
±2. Thus every relation in this case uses exactly

    r+1+2 = r+3 differences = 2r+6 actual labels.

Some such relations vanish, but there is an explicit nonzero involution:

    g+g−h_1−...−h_r+(2g+h_1+...+h_r)=4g≠0.

This establishes the asserted exact minimum, not merely a lower bound. It also
shows that every nonzero involution relation in this construction has that same
length. Counting the literal signed difference selections gives
`12·2^r−6` nonzero involution relations: choose the sign of the final difference,
the common sign and two indices of the selected `g`-occurrences, and all `r`
ordinary signs, then subtract the six selections giving zero.

The elementary-space interpretation is useful: in `P[4]/P[2]≅F2^(r+1)`, the
`r+1` vectors `h_i` and `2g+Σh_i` form a basis, and the unique representation of
`2g` uses every one of them. Two odd `g`-differences must therefore pay for the
entire even basis before an involution can be extracted.

## Generation and aperiodicity

The set generates `G`: its first members give all markers, and its pair
differences give `g,h_1,...,h_r`.

The marker projection of `Σ(W)` is exactly `{0,1,2}^N⊂C5^N`, which has trivial
translation stabilizer. Any period of `Σ(W)` therefore lies in `P`. The fiber
over the zero marker vector is the singleton `{0}` because a marker coefficient
of a subset sum lies in `{0,1,2}` and is zero only when neither label is chosen.
That singleton rules out every nonzero period in `P`. Hence `Σ(W)` is aperiodic.

These extra properties do not turn the example into a BGGH counterexample; they
show that the relation-budget obstruction persists under the natural ambient
hypotheses of that research program.

## Bounded exact replay and scope

`check_mixed_rank_budget_agent96.py` independently enumerates every signed difference
selection for `r=1,...,5`, checks both coordinates and support length literally,
and verifies the exact minimum and count. The all-`r` theorem is the elementary
proof above, not an extrapolation from those finite tests.

This resolves the proposed eight-label extension negatively and supplies the
necessary rank-dependent budget. The separate analytic theorem
`mixed-primary-sharp-deletion-agent96.md` now proves that `2r+6` also suffices
for the sharp deletion bound for every `r≥1`, matching this construction.
