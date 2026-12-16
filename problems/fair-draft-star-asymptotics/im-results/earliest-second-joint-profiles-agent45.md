# Complete joint center-time spectrum at the earliest second pick

Agent45, 2026-12-04. Author companion candidate; independent persistent review pending. This is a new structural companion,
not an additional original-problem count. The proof below extends the
separate timing extrema in Agent25's manuscript, exact Git blob
`5eeca3fe320586db459bbace3674379ddcec00bd`. It uses the independently
reconstructed exact defect classification; no new literature novelty claim
is made. The all-word maximum theorem is needed only for the final
corollary about maximum words.

## Theorem

Let `N >= 86`. Consider positive-Borda EFX-universal words on the star with
N leaves, having three center picks and four picks per leaf. Thus the word
length is `m=4N+3`. Write `C1<C2<C3` for the center positions and define

    t = min {u >= 0 : binom(u,2) >= N-3},
    s = t-2,
    S = binom(t,2)+3-N.                         (0 <= S <= s)

The earliest possible second center pick is `C2=t`. Among words attaining
it, the possible triples of center positions are **exactly**

    (C1,C2,C3) = (e+1, t, 2N+3-d),

where the integers e,d satisfy

    0 <= e <= 4,
    0 <= d <= S+2e-4,
    d >= e whenever e >= 3.                                 (1)

Every such triple has an explicit deterministic construction. The number
of distinct triples is

    2                if S=0,
    5                if S=1,
    9                if S=2,
    5S-2             if S>=3.                              (2)

For `S=0`, this is the exact two-profile classification

    (3,t,2N+3),     (5,t,2N-1).

All leaf-to-center EFX constraints are tight for both profiles. More
generally, at any profile (1), the sum of the negatives of the worst
leaf-to-center EFX defects is exactly

    W = S+2e-d-4.                                          (3)

Consequently at least `N-W` leaves have exact worst-case EFX equality
whenever `W<N`. The equality-realizing preference profile may depend on
the leaf; simultaneous equality is not asserted.

When a separate maximum/count theorem establishes that all maximum
star words have these counts, this is also the complete center-time
spectrum of maximum words attaining their earliest second center pick.
In particular it applies under Agent25's `N>=495` theorem. The new
[last-center theorem](last-center-threshold-agent45.md) supplies the stronger
`N>=254` premise at candidate level; it has its own review status.

## 1. Exact defects and the necessary timing constraints

For a directed edge from observer i to target j, give observer turns
weight -1, all but the last target turn weight +1, and all others weight
0. Let H be cumulative weight, J its suffix maximum, and
`E=sum_edge_turns(J-H)`. The exact largest EFX defect is

    delta_ij = sum_{u=1}^m J(u)-E
             = m H(m)+sum_critical(u-1)-E.                 (4)

To see exactness, the observer's ranking has only the constraints that an
own pick ranks ahead of all later designated goods. Other agents can use
chronological rankings. Target goods can be sorted chronologically in
their ranking slots, because their observer-predecessor sets are nested;
this preserves the target value with its minimum removed. Moving earlier
targets ahead of later own goods cannot decrease the objective. Edge
goods are therefore chronological without loss, and each third-party
good independently chooses an eligible edge-prefix slot maximizing H.
The signed Borda sum is the sum of ranking-prefix weights, giving (4).

The reflected reverse walk gives `E <= (q-1)^2`, q the target count.
For center-to-leaf arcs here, final height is 0 and E<=9, so positive
height at a time y requires y<=9. Consequently `C3<=2N+3`: if C3>=11,
every leaf has at most two picks before it, and the case C3<=10 is
automatic. Also `C2>=11` when N>=86. Indeed, if C2<=10, at most eight
leaves have early picks; their noncritical positions sum to at most 45.
Equation (4) bounds the total leaf-position sum above by
`N(2m+5)+69`. But subtracting `C1+C2+C3<=2N+22` from `m(m+1)/2`
bounds it below by `N(2m+5)+N-16`, a contradiction for N>85.

Apply the excursion bound at C2-1 and C3-1. For every leaf,

    L2>C2,   L3>C3.

There are `s'=C2-2` distinct first leaf picks before C2, called type A;
the other `D'=N-s'` leaves are type B. Exactly `e=C1-1` of the A leaves
occur before C1, called exceptional. Compressed edge walks give this
complete position criterion:

- Type B: `L1+L2+L3+L4 <= 2m+5`.
- Nonexceptional A: `L2+L3+L4 <= 2m+4`.
- Exceptional A: `L2+L3+L4 <= 2m+6`.
- For an exceptional leaf, e<=2 if L2<C3, and e<=4 if L2>C3.

The corresponding left minus right sides are exactly the leaf-to-center
defects. In the reverse direction, nonexceptional leaves have nonpositive
defects automatically; exceptional defects are e-2 or e-4, respectively.
Thus these conditions are necessary and sufficient, not merely a relaxation.

Write `d=2N+3-C3`. If e>=3, every exceptional second pick must occur
after C3. Since no leaf has more than two picks before C3, at least e
of the 2N potential leaf positions are absent there: d>=e. Always
`0<=e<=4`, d>=0, and `e<=s'<=N`.

Summing the exact leaf-to-center defects gives the identity

    -sum_i delta_i = binom(C2,2)+C3+2C1-3N-6
                   = s'(s'+3)/2+2e-d-N.                    (5)

For example, the A first picks occupy all slots before C2 except C1,
so `sum_A(L1-1)=s'(s'+1)/2-e`; substitution into the sum of the three
defect formulas proves (5). As every defect is nonpositive, its right
side is nonnegative. Further, `2e-d<=4`: for e<=2 use d>=0; for
e>=3 use d>=e and e<=4. Therefore

    N <= s'(s'+3)/2+4 = binom(C2,2)+3,

proving C2>=t. At C2=t, (5) becomes (3), which is precisely the upper
bound on d in (1). This proves all necessity assertions. It remains to
construct every permitted profile, including the few cases where d>s.

## 2. A tail-pair construction lemma

The last 2N positions of each construction below are the consecutive
slots `2N+4,...,4N+3`. Pair a lower-half slot indexed i in {1,...,N}
with a reverse upper-half slot indexed j in {1,...,N}. The pair sum is

    6N+7+i-j.                                              (6)

Thus a permutation j=pi(i) realizes an arbitrary assignment of pairs;
its displacement is `i-pi(i)`.

Suppose s A leaves are to receive nonnegative displacements bounded by
integer capacities c_a, and D=N-s B leaves need displacement -1. If
`sum c_a >= D`, choose integers `0<=z_a<=c_a` totaling D. For each A
leaf take a disjoint consecutive block of `z_a+1` indices. The cycle
through the block in increasing order has z_a forward displacements -1
and one closing displacement z_a. Give the closing pair to that A leaf
and the forward pairs to distinct B leaves. Blocks cover exactly N
indices, so every tail position is used once.

We shall also need r B leaves of displacement -2 and D-r of displacement
-1, only for r=1,2,3,4. The following explicit extension suffices when
the A capacities indexed k=0,...,s-1 obey

    c0=0, c1>=3, c2>=2, c3>=3, c4>=4, c5>=5,
    sum c_k >= D+r,   D>=r.

Reserve the following base displacements, all others initially zero:

| r | Reserved A displacements | Block operation |
|---:|---|---|
| 1 | z1>=2 | special pair (0,1) |
| 2 | z2,z3>=2 | paired cycles with q=1 |
| 3 | z1>=2 and z2,z3>=2 | both preceding operations |
| 4 | z4,z5>=4 | paired cycles with q=2 |

The base sum is 2r. Distribute D-r further units within unused capacities,
which is possible by the total-capacity inequality. The final sum is D+r.

For the special pair, the zero-capacity A0 is a fixed point at index 1;
the other cycle is `0,2,3,...,z1`, closing to 0. It has exactly one
forward step of length 2. For paired displacements z_a,z_b>=2q, put
`a=z_a-2q`, `b=z_b-2q`. On a consecutive block beginning at zero use
the disjoint increasing paths

    0,1,...,a, a+2,a+4,...,a+2q,
    a+1,a+3,...,a+2q+1, a+2q+2,...,a+2q+1+b,

and close each path to its own start. These paths partition the block,
have q length-two forward steps each, and close with exactly the desired
displacements. Use ordinary consecutive cycles for all remaining A
leaves. There are exactly r forward steps of length 2 and D-r of length
1, since total positive displacement is D+r. The block lengths sum to
`s+D=N`. Assign the r long steps to the exceptional B leaves and all
other steps to the normal B leaves. This proves the mixed tail lemma.

## 3. Construction when d<=s

Let A={1,...,s} and let B be the remaining D=N-s leaves. The exceptional
leaves are the first e members of A. Start with their first picks, then
C1, then all other A first picks, then C2. This gives C1=e+1 and C2=s+2=t.

Next put all B leaves in one order and then in its reverse. Every B's
first two positions then sum to `2N+5`. Place the second picks of A
leaves with indices d+1,...,s; put C3; then place the second picks of
A leaves 1,...,d. This gives exactly C3=2N+3-d and ends at position
2N+3. If e>=3, the condition d>=e ensures that all exceptional second
picks follow C3. If e<=2, either side of C3 is allowed.

For an A leaf with second-pick position L2, (6) requires capacity

    c_A = 2N+3-L2+2[exceptional].

The unaugmented capacities are exactly the integers {0,...,s} with d
omitted. They are nonnegative, and their sum after exceptional additions
is

    sum c_A = s(s+1)/2-d+2e >= D,

where the inequality is exactly (1). Each B needs displacement at most
-1, because its first-pair sum is 2N+5. Apply the ordinary tail lemma.
Every position criterion in Section 1 holds, so the resulting word is
universal with the prescribed center triple.

## 4. Construction of the remaining d>s profiles

Let r=d-s. Since `S<=s`, (1) gives `r<=2e-4`. Hence the only remaining
cases have e=3 or 4 and 1<=r<=4. The minimality of t gives s>=12 and
D>=4 for N>=86, so all indices and capacity assumptions below are valid.

Begin with the same A first picks and two centers. Label the B leaves
`B1,...,BD`. Put all B first picks in this order, then the second picks
of `BD,...,B_{r+1}`, then C3, then the second picks of
`B_r,...,B_1`, followed by all A second picks. Again C3=2N+3-d and
this prefix ends at position 2N+3. Every A second pick follows C3,
as required for e=3 or 4.

For normal B leaves i>r, the first two positions still sum to 2N+5,
so their tail displacement requirement is -1. For i<=r, the first
position is `s+2+i` and the second is `2N+4-s-i`; their sum is 2N+6,
so the requirement is -2.

Index the A second picks by `k=2N+3-L2`, so k runs through
0,...,s-1. Assign the exceptional A leaves to indices

    {1} union {s-e+1,...,s-1}.

This gives capacities `c_k=k+2[exceptional]`, with c0=0, c1=3, and
the other lower-capacity hypotheses of the mixed tail lemma. Their sum
is

    s(s-1)/2+2e >= D+r,

again exactly condition (1). Apply the mixed tail lemma with r delayed
B leaves. All leaf-to-center inequalities hold, and all exceptional
second picks lie after C3. The word is therefore universal and attains
the desired triple.

This finishes sufficiency for every profile, and in particular proves
the lower bound C2>=t is attained.

## 5. Counting profiles and equality

For e=0,1,2,3,4, the number of admissible d values is, respectively,

    max(S-3,0), max(S-1,0), S+1, S, S+1.

Their sum gives (2). For S=0, the only choices are (e,d)=(2,0) and
(4,4). Formula (3) vanishes in both, so every leaf defect is zero.
The same integer-slack argument proves the more general tight-leaf
claim. These are exact finite statements and require no asymptotic
or computational exhaustiveness premise.

## Reproducibility and scope

`star_earliest_second_profiles_agent45.py` constructs all profiles in (1), implements
both tail lemmas using integer permutations, and checks both directed
arc defects with the exact formula. The larger campaign passed 141 sizes,
15,960 center profiles, 130 cases with d>s, and 58,594,266 directed arc
defects. The lower-domain supplement N=86,...,106 passed another 596
profiles and 114,276 directed arc defects. Together these are exactly the
162 sizes selected by `--extended`: 16,556 profiles and 58,708,542 directed
arc defects. The default replay is shorter and exercises every construction
branch. The finite replay is supplementary; the proof above covers every
N>=86.

The independent linear-extension preference oracle in the preceding
Agent45 timing review checked the exact defect formula against all actual
feasible preference orderings on 11,550 small directed words. No Lean
formalization or separate original-problem increment is claimed. The
source's general graph-family classification remains open.
