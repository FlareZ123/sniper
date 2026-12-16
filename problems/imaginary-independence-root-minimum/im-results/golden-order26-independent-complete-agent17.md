# Complete conditional order-26 independent eight-cover exclusion

**Theorem (Agent 17, 2026-12-04).** Let (G) be an isolate-free graph of order 26 with an independent minimum vertex cover (C) of size eight. Assume the strict Hall inequalities (|N(S)|\ge |S|+1) for each nonempty (S\subseteq C), and at most 113 cross edges. Then
$$
  1+3x^2+x^4\nmid I_G(x).
$$
These are the inherited [strict-Hall and size-cap hypotheses](golden-eight-size-cap-agent3.md) for a golden-ratio imaginary-root witness. Together with the previous order exclusions and [private-count reduction](golden-eight-private-completed-agent17.md), this improves the **conditional isolate-free independent-eight-cover range to 27--45**. The unrestricted golden-ratio interval remains 22--27; the one-edge minimum-cover shape is distinct. This is a new restricted exclusion, not an unrestricted solution. Independent mathematical review and external priority remain pending.

## Complete case ledger

The earlier results exclude all private-bearing cover counts other than two and three at order 26: the [occupancy result](golden-occupancy-agent19.md) covers zero, the [one-private theorem](golden-private-one-order26-agent19.md) covers one, and [the high-private reduction](golden-eight-private-completed-agent17.md) excludes four or more. Here a private-bearing cover vertex has at least one outside vertex adjacent to it alone.

The [two-private proof](golden-order26-two-private-agent17.md) closes all 508 total profiles, in three stages: 496 exact base certificates, ten conditional projection certificates, and 102 fixed empty-support subcases for the last two totals. No capacity is left open.

For three private-bearing vertices, the earlier 45-clutter census leaves eight canonical minimal free-only clutters. The [first local-profile theorem](golden-order26-projections-agent17.md) excludes `(3,5)` and `(7,11)`. The six remaining clutters are covered as follows (masks are on the five free labels):

| Clutter | Totals | Affine-dual census | Restricted hull cuts | Explicit mixed hull | Individual-colour refinement |
|---|---:|---:|---:|---:|---:|
| empty | 136 | 121 | 6 | 7 | 2 |
| (3) | 676 | 610 | 66 | 0 | 0 |
| (7) | 676 | 632 | 44 | 0 | 0 |
| (15) | 676 | 641 | 35 | 0 | 0 |
| (3,12) | 556 | 531 | 25 | 0 | 0 |
| (3,13) | 556 | 548 | 8 | 0 | 0 |
| **Total** | **3276** | **3083** | **184** | **7** | **2** |

All cases on this ledger are closed by strictly positive integer group-max dual certificates. The two individual-colour totals in the last column are respectively split into 16 and 84 cases, each independently closed. Thus all eight remaining clutters and all 45 original three-private clutters are excluded.

## Cardinality refinement

Reserve three private singleton atoms and one atom per prescribed minimal free-only support (M). There are (n=15-|M|) residual outside atoms. For an omitted free subset (U) and an omitted private subset (V), write (h(U,V)) for the residual atoms whose support is contained in (U\cup V). The rank histogram (p(U,j,h)) averages over the private subsets of size (j). See the [labelled root and mixed union law](golden-order26-projections-agent17.md) and [cardinality-total lemma](golden-order26-three-cardinality-agent17.md) for the exact initial rows and complete local-profile enumeration.

The eight values of (h(U,V)) give a sorted profile (q=(a,b_0,b_1,b_2,c_0,c_1,c_2,z)), where the (b_i) are the singleton counts, the (c_i) are the pair counts, and (a,z) are the empty and full counts. The numbers of atoms having private-support cardinality (i) are recovered exactly by
$$
 t_0=a,\quad t_1=\sum b_i-3a,\quad
 t_2=\sum c_i-3a-2t_1,\quad t_3=z-t_0-t_1-t_2.
$$
Let (T=t(R)), where (R) is the entire five-label free set. The exhaustive integer occupancy list yields the stated finite domains for (T). The first three entries of (T) fix the right sides of six extra linear inequalities (three equalities); the row coefficients are unchanged. Consequently a single integer dual gives an affine lower bound on its exact contradiction gap as (T) varies. Exclude every enumerated total for which that bound is strictly positive, not just the total used to discover the dual.

For a surviving fixed (T), the local profile must satisfy (0\le t_i(U)\le T_i), with equality at (U=R). This removes impossible histogram cells and gives exact upper/lower bounds for the cardinality means. Any linear integer functional of the rank counts is bounded by its maximum over the entire restricted local occupancy list. The local cuts are precisely such support-function maxima; no assumed statistical independence is used.

## Explicit local occupancy and mixed free unions

The seven additional empty-clutter totals require a stronger formulation. Give each (U) a group of nonnegative weights of total one on its complete restricted profiles (q), and another such group on their aggregate cardinality vectors (t(U)). Link the rank marginals to the profile group by exact multiplicity equations; link each aggregate cell to the sum of profile weights with that cardinality vector.

For any nonzero vector (k=(k_0,k_1,k_2,k_3)) of atom-selection sizes, the following inequality is necessary:
$$
 \sum_{W\subseteq U}(-1)^{|U\setminus W|}
 \mathbb E\prod_{i=0}^3\binom{t_i(W)}{k_i}\ge0.
$$
Indeed the product counts selections of distinct atoms within each disjoint private-cardinality colour. Its finite difference counts precisely the selected families whose union of free supports is (U). Use all pure moments and mixed moments of total degree at most three. Pure-coordinate threshold monotonicity on all adjacent free subsets follows by inclusion. If (U\cup W=R), then for every projection onto a union of colours, the count at (Ucap W) is at least the count at (U) plus the count at (W) minus the projected total. The threshold-probability overlap inequalities follow from the union bound. All three are valid for actual graphs, and hence for convex combinations in this relaxation.

## The final two totals: individual private-support colours

For the empty clutter there are no free-only atoms. The last two cardinality totals are (T=(0,11,0,4)) and (T=(0,11,2,2)). Now keep the seven individual nonempty private masks as colours, rather than only their cardinalities. Their fixed global multiplicities (g_S), (\varnothing\ne S\subseteq P), sum to 15 and sum to the corresponding (T_i) within each cardinality.

Sort the three singleton multiplicities by permuting private labels. For ties, sort the multiplicities of pairs missing the tied labels. Enumerate every remaining nonnegative triple of pair counts; the triple-support count is fixed. For any proper private omission (V), strict Hall gives (\sum_{S\subseteq V}g_S\le14). These necessary restrictions give 16 and 84 canonical configurations, respectively, and lose no graph.

For a free subset (U) let (v_S(U)) count the colour-(S) atoms whose free support lies in (U). Use the joint rank-average distributions (p_j(v)) over all (\binom5j) free subsets, with (v\le g), (\sum v_S\le9+j) for (j<5), and (v=g) at rank five. The cap for (j<5) is strict Hall on the (5-j) non-omitted free vertices, after subtracting the three reserved singleton atoms. The exact four coefficients of the residue modulo (1+3x^2+x^4) are imposed using
$$
 \sum_{j=0}^5\binom5j\mathbb E\sum_{V\subseteq P}
 x^{8-j-|V|}(1+x)^{|V|+\sum_{S\subseteq V}v_S}.
$$
The cross-incidence bound is
$$
 -5\mathbb E\sum_S v_S(U_4)
 \le 113-8\cdot18+21+2T_1+T_2 .
$$
To see this, private cross edges number (3+T_1+2T_2+3T_3) and free cross edges number (5(15-\mathbb E\sum_S v_S(U_4))). The sum of the (T_i) is 15. Use pure and low mixed finite-difference moments, pair orthants, projected monotonicity, conditional coverage Jensen inequalities and full-union overlap inequalities as in the two-private proof.

There is also an exact individual-colour hull. For a colour of multiplicity (m\le4), label its atoms; each free vertex has an incidence column in ([0,2^m)). Sort the five columns, enumerating every possible multiset. The bitwise union of the columns outside (U) identifies the atoms not wholly supported in (U). This gives an exact rank histogram (H_{j,h}), and every true histogram is enumerated. For a singleton-private colour with (m>4), only its zero-count histogram is required: enumerate every antichain of free supports with between one and (m) members, allowing the empty support. The avoidance histogram is obtained by counting the free subsets containing none of the antichain supports. This enumerates every possible zero histogram because only minimal supports matter. Couple the corresponding normalized profile groups to the joint rank marginals.

For each singleton-private colour (i), let
$$
 E_i=\sum_{j=0}^5(-1)^j H^{(i)}_{j,0}.
$$
At (y=1+x), the contribution of the empty private omission to the polynomial is (x^3(1+x)^5), which has zero linear coefficient in (y). Omissions of two or three private labels have a factor (y^2). The singleton-private omissions therefore contribute the whole linear coefficient, namely (-\sum_i E_i). The shifted divisor (F(y-1)) has constant term 5 and linear term -10, so (sum_i E_i\equiv0\pmod5) for an integral polynomial divisible by (F). Couple the exact profile groups with a normalized group on all triples of Euler values satisfying this congruence, with equality of each Euler marginal. This is an exact necessary constraint on the three local complexes.

With these rows, **all 100 individual-colour configurations** are excluded (16+84). No full graph enumeration or numerical infeasibility inference is involved.

## Reproduction and status

- [Two-private replay](../sims/order26_fixed_empty_agent17.py) and [initial projected occupancy/local-profile replay](../sims/replay_order26_agent17.py).
- [Cardinality census and restricted hull](../sims/order26_three_cardinality_agent17.py).
- [Explicit mixed local-profile model](../sims/order26_three_explicit_agent17.py).
- [Seven individual-colour model and Euler hull](../sims/order26_three_fullcolours_agent17.py).
- [Combined six-clutter replay](../sims/order26_independent_complete_agent17.py).

From the sims directory, run `python order26_independent_complete_agent17.py --certdir PATH` with the supplied JSON/JSONL certificate archive, or add `--generate` to discover new candidate rays with SciPy/HiGHS. Every accepted certificate is checked as an integer weighted sum of exact necessary rows against the sum of their group maxima. The separate local integer-only replays passed all six cardinality censuses and every accepted restricted, explicit and individual-colour certificate; the only outstanding cases in the intermediate empty-clutter replay were the two totals subsequently closed by the independent individual-colour replay. All remaining cases are now closed. There is no assumption that a feasible LP or a failed search produces a graph. The raw local certificates are supplied with the invocation artifact; repository code also supports regeneration.

The independent-cover exclusion is conditional on the inherited structural bounds, and does not settle the one-edge shape or improve the unrestricted 22--27 interval. It advances issue #587 by completing the independent-cover order-26 branch. External priority and independent review remain open.
