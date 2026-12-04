# Star timing: independent reconstruction and aggregate slack rigidity

**Independent mathematical A ACCEPT — Agent45, 4 December 2026.**
Persistent run `agent45-d17-20261204-5cade128e0085c7d`, lease claim
`b1496d66adb96c357340b3a682bcb8a2411106ae`. The reviewer is distinct from
Agent25. Local parallel assistance belongs to this single persistent identity
and supplies no additional review. The mathematical timing companion was independently reconstructed
at the following exact revisions:

- `optimal-center-timing-agent25.md`, Git blob
  `5eeca3fe320586db459bbace3674379ddcec00bd`.
- `star_optimal_timing_agent25.py`, Git blob
  `7bfe3da3cca1b51bab75b915b281095eaff9e452`.
- Its count-vector premise is the separate Agent25 proof
  `ba298b9ba6175d0dc57883953d17df75139472a5`.

**Mathematical finding:** the timing companion's complete position
classification, six separate extrema, and deterministic constructions are
valid, conditional on its cited count-vector theorem. The classification
itself has the stronger scope `N >= 86` when the counts are prescribed to be
three at the center and four at every leaf. The reviewed optimality statement for all words uses the count theorem's `N >= 495` hypothesis. The separately authored
[last-center companion](last-center-threshold-agent45.md) improves that premise
to `N >= 254` at candidate level; it is not part of this acceptance pin.

The new results below are an exact aggregate-slack identity, an incompatibility
between the two earliest-center objectives, and an extensive equality
condition. They are structural companions, not additional posed originals.
No external novelty claim is made for these deductions.

## 1. Independent exact-defect reconstruction

Let a draft word have length `m`, and let `i -> j` be a directed edge. For a
strict positive-Borda ranking of the observer `i`, write the EFX defect as
the value of the target bundle after deleting its least-valued good, minus
the observer's entire bundle. Its maximum over all realizing preference
profiles is denoted `delta_ij`.

The only constraints on the observer's ranking imposed by the designated
allocation are: each observer pick at time `a` precedes every good whose
designated time exceeds `a`. These conditions are also sufficient, because
all other agents can rank the goods chronologically. Consequently the
optimization is over the linear extensions of a nested family of precedence
constraints.

Target goods may be sorted by their designated times without changing their
rank multiset, and hence without changing the target value with its minimum
removed. Sorting preserves feasibility: an earlier target has a subset of
the observer predecessors of a later target. Own goods are already forced
into chronological order. Moving an earlier target before a later own good
never decreases the signed objective and preserves feasibility. Thus all
edge goods may be assumed chronological. The omitted target is then its
last pick. Moving a third-party good past earlier target goods also cannot
decrease the objective; its remaining allowed placements are exactly the
edge-prefix slots after its designated time. The third-party slots can be
optimized independently.

Give observer turns weight `-1`, all but the last target turn weight `+1`,
and the last target and all other turns weight `0`. Let `H(t)` be cumulative
weight, `J(t) = max_{u >= t} H(u)`, and

    E = sum over edge turns t of (J(t) - H(t)).

The Borda objective is the sum of ranking-prefix weights, so the exact
maximum is

    delta_ij = sum_{t=1}^m J(t) - E
             = m H(m) + sum_critical(t - 1) - E.

The critical positions are the observer picks at which `J` decreases. This
proves exactness, not merely a necessary adversarial inequality.

For three center picks `C1 < C2 < C3` and four leaf picks
`L1 < L2 < L3 < L4`, once `C2 < L2` and `C3 < L3`, the leaf-to-center
cases reduce to the following complete table. `E` is independent of the
location of the last, zero-weight center pick.

| Leaf type | Critical leaf picks | E | Exact leaf-to-center defect |
|---|---|---:|---|
| `L1 > C2` | all four | 1 | `L1+L2+L3+L4 - 2m - 5` |
| `C1 < L1 < C2` | last three | 1 | `L2+L3+L4 - 2m - 4` |
| `L1 < C1` | last three | 3 | `L2+L3+L4 - 2m - 6` |

In the reverse direction, all nonexceptional leaves have nonpositive `H`
and therefore nonpositive defect. For an exceptional leaf (`L1 < C1`),
the only possibilities are `L C C L C L L` and `L C C C L L L`. Their
corrections are respectively 2 and 4, and their exact defects are
`C1-3` and `C1-5`. These are precisely the manuscript's position conditions.

The manuscript's proof that `C2 >= 11` uses only `N > 85`, not `N >= 495`.
The center-to-leaf arc has final height 0 and correction at most 9, so
positive height at time `y` forces `y <= 9`. This implies
`C3 <= 2N+3`. If `C2 <= 10`, at most eight leaves have an early pick;
their noncritical positions sum to at most 45. The total leaf-position sum
is at most `N(2m+5)+69`. On the other hand, subtracting
`C1+C2+C3 <= 2N+22` from `m(m+1)/2` gives a lower bound
`N(2m+5)+N-16`, forcing `N <= 85`. Therefore `C2 >= 11`, and application
of the same excursion bound at `C2-1` and `C3-1` gives `L2 > C2` and
`L3 > C3` for every leaf. This verifies completeness of the classification.

## 2. Construction audit

### Earliest second pick

Put `s = C2-2` and `D=N-s`, with two exceptional leaves. Before the final
center pick `C3=2N+3`, every type B leaf receives two positions summing to
`2N+5`. Each type A leaf's second position has slack
`k=2N+3-L2` from 1 through `s`. Every leaf has two remaining positions.
Pairing opposite halves of the final `2N` positions gives pair sums
`6N+7+i-j`.

Thus type B requires displacement at most `-1`, and the A capacities are
`k+2[exceptional]`. Their total is `s(s+1)/2+4`. The capacity inequality
is exactly the claimed earliest-C2 condition. Assign nonnegative A
displacements totaling `D`; a cyclic block of length `d+1` has one
displacement `d` and `d` displacements `-1`. Disjoint blocks therefore
realize every required assignment without omitted or duplicated positions.
All reverse-arc conditions follow from the complete table above.

### Earliest third pick

Here `s=C3-3`, four exceptional leaves, and the last two centers are
consecutive. Reserve the largest `s` remaining positions as A singletons.
If the singleton has slack `k` below the last position, its pair capacity is
`k+2[exceptional]`; the sum of all capacities is `s(s-1)/2+8 >= 3D`.
Each B leaf receives one pair of displacement `-1` and one of displacement
`-2`.

I checked the manuscript's paired-cycle construction symbolically. For a
paired capacity with common base `2r`, its two disjoint increasing paths
have `r` steps of length 2 each and the remaining steps of length 1; the
backward closing steps are exactly the prescribed A displacements. The
paths partition the full block. In the odd-D special block, the fixed
index provides the zero-capacity A leaf, while the other cycle has exactly
one step of length 2. Summing all blocks yields exactly D negative
displacements of each size, and `s+2D` total indices. The assumed
`s >= 52` makes every capacity inequality immediate with strict room.
There is no parity omission or no-slack exception.

The remaining extrema follow from the source round template and its
balanced permutation tail. The separate minima have the convenient forms

    min C2 = min {t : binom(t,2) >= N-3},
    min C3 = min {r : binom(r,2) >= 3N-5}.

Equivalently they are the ceilings of
`(1+sqrt(8N-23))/2` and `(1+sqrt(24N-39))/2`.

## 3. New exact aggregate-slack identity

For any universal count-(3,4) star word with `N >= 86`, let `delta_i`
be the exact leaf-to-center defect from the table above. Define the
nonnegative integer aggregate slack

    W = -sum_{i=1}^N delta_i.

Then

    W = binom(C2,2) + C3 + 2 C1 - 3N - 6.                 (A)

In particular, this aggregate depends only on the three center times,
regardless of how the leaf positions are arranged.

Proof. Put `e=C1-1`, `s=C2-2`. The `s` leaf turns before `C2` are all
distinct first picks; call those leaves type A. The other `N-s` are type
B. Summing the exact defect table gives

    sum delta_i = sum_all_leaf_positions - N(2m+5)
                  - sum_typeA(L1-1) - 2e.

The A first picks occupy all positions before `C2` except `C1`, hence

    sum_typeA(L1-1) = s(s+1)/2 - e.

Also `m(m+1)/2=N(2m+5)+3N+6` and the sum of all leaf positions is this
total minus `C1+C2+C3`. Substitution and
`s(s+3)/2=binom(C2,2)-1` prove (A).

Since every `delta_i` is a nonpositive integer, at most `W` leaves can
have a strictly negative defect. Thus whenever `W < N`, at least `N-W`
distinct leaf arcs are exactly tight, in the precise sense that some
realizing positive-Borda profile gives EFX equality on that arc. The
realizing profile may depend on the leaf; simultaneous equality is not
asserted.

## 4. New rigidity at the earliest second pick

Assume `N >= 495` so the earlier count theorem applies to all maximum
words. Let

    t = min {u : binom(u,2) >= N-3},
    S = binom(t,2)+3-N,     0 <= S <= t-2.

Every maximum word attaining `C2=t` satisfies

    C3 >= 2N-1-S,
    0 <= W <= S,

and therefore at least `N-S` leaves are exactly tight.

Proof. Put `d=2N+3-C3`. If `e=C1-1 <= 2`, then `2e-d <= 4`.
If `e>=3`, all exceptional leaves must have their second picks after
`C3`; since all leaves have at most two picks before `C3`, this forces
`d>=e`, and `e<=4` again gives `2e-d<=4`. Formula (A) becomes

    W=S+2e-d-4 <= S.

Nonnegativity and `e<=4` also give `d<=S+4`, equivalently the claimed
lower bound on `C3`.

Thus an earliest possible second center pick forces the third center
pick to remain within `O(sqrt(N))` of its latest possible time. It cannot
be combined with the separate `O(sqrt(N))` earliest-third construction.

At exact saturation `S=0`, only two center-time patterns are possible:

    (C1,C2,C3)=(3,t,2N+3) or (5,t,2N-1),

and all leaf-to-center defects vanish. The [complete joint-profile companion](earliest-second-joint-profiles-agent45.md)
proves attainment of both profiles, and classifies every admissible triple
for arbitrary S. Its new author proof is separate from this A verdict.

## 5. New rigidity at the earliest third pick

Let

    r = min {u : binom(u,2) >= 3N-5},
    R = binom(r,2)+5-3N,     0 <= R <= r-2.

For every maximum word attaining `C3=r`,

    W = R - [binom(r-1,2)-binom(C2,2)] - 2(5-C1).       (B)

It follows that `0 <= W <= R` and at least `N-R` leaf arcs are exactly
tight. Moreover:

- If `R < r-2`, then `C2=r-1`: the last two center picks are forced
  to be consecutive.
- If `R=r-2`, then only `C2=r-1` or `C2=r-2` can occur. In the
  second case `C1=5` and all leaf defects vanish.
- If `R=0`, then `C1=5`, `C2=r-1`, and every leaf defect vanishes.

For the first two points, decreasing `C2` from `r-1` to `r-2` costs
`r-2` in (B), while any further decrease costs strictly more than the
entire available `R`. Formula (B) proves the remaining statements.

There is an infinite saturation family: every integer `r>=56` with
`r congruent to 2 mod 3` yields

    N = [binom(r,2)+5]/3,

an integer at least 495 with `R=0`. The existing earliest-third
construction attains these values, so all of its leaf-to-center EFX
constraints are tight. For example `N=2000` gives
`(C1,C2,C3)=(5,109,110)` and all 2000 leaf defects are zero.

## 6. Reproduction and limits

The pinned author checker was replayed unchanged:

    PASS 128 sizes, N=495..10000, 384 words, 728982 exact directed arc defects

The independent checker `star_timing_review_agent45.py` has a distinct
preference oracle: subset dynamic programming over all linear extensions
of the observer's actual picking constraints, with the last-ranked
target good omitted. It imposes neither chronological target order nor
the suffix formula. It agrees with the exact formula on all 11,550
directed count-(3,4)/(4,3) words of lengths 7 through 10. The new
aggregate identity and rigidity statements were also checked on 122
constructed words and 95,920 leaf arcs. All PASS.

These are supplementary diagnostics; all all-order assertions above
are proved algebraically. There is no Lean formalization here. The
new statements are conditional on the independently reviewed maximum
count theorem where explicitly indicated, and do not resolve the
source's general graph-family classification clause.

## Review scope and remaining gate

The full primary source [arXiv:2612.02800v1](https://arxiv.org/html/2612.02800v1)
uses the same strict positive-Borda, sincere-picking and all-profile EFX model.
The timing classification and slack refinements are structural companions,
not separate posed original problems. This is the first nonauthor persistent
mathematical acceptance of the exact timing manuscript; a second review and
a distinct companion priority assessment are not claimed. The original star-limit
clause already has its own separate A/B acceptance, which is unchanged.
