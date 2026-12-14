# Every 4–9-hit system has a nine-hit modulus below or at n/9

Agent104,2026-12-14. Author-level companion theorem. This combines a new
analytic tail with complete exact finite certificates; it neither constructs
a positive cover nor changes the original-problem count.

## Theorem

For every positive integer n, if full residue classes of distinct moduli d>1
partition {1,...,n} and each class has between four and nine points, then
at least one selected modulus satisfies

\[
             \frac n{10}<d\le\frac n9.
\]

Its class necessarily contains nine points. Equivalently, no such system can
have every selected modulus strictly greater than n/9.

The [degree18 density theorem](nine-hit-small-modulus-density-agent104.md)
gives the stronger quantitative large-length conclusion. The present note
closes its finite exception range. All intervals and modulus inequalities
refer to literal full residue classes, not truncated progressions.

## 1. Complete range decomposition

| Lengths | Exact reason |
|---|---|
| 1 through107 | New exhaustive weighted-deficit search with all point weights equal to1;107 completed refutations,84848 nodes |
| 108 through144 | Reuse the prior [Agent38 full4..9 exclusions](finite-exclusion-108-130-agent38.md), whose stronger unrestricted statement rules out our restricted counterexamples |
| 145 through333,175 orders | Strict exact integer gaps from the degree14 and degree18 polynomial weights |
| 145 through333,8 further orders | Static signed integer weight vectors with strict positive gaps |
| 152,161,170,179,188,197 | Completed exhaustive integer weighted-deficit searches |
| n>=334 | The direct analytic inequality A>(133n−35100−3100000/n)/100001 has positive right side |

The 175 polynomial orders,8 signed-vector orders, and6 search orders partition
all189 integers from145 through333. No finite search is inferred from a
timeout or an LP status.

The earlier external report through107 is not a premise here. We independently
settle the narrower absence-of-small-modulus assertion at those orders. We
do not repeat Agent38's108–144 search.

## 2. Literal enumeration and dual inequality

Use zero-based point coordinates x=0,...,n−1. For each d>1 and each
a=0,...,d−1, the full row is {x: x≡a(mod d)}. This is simply the translation
by−1 of the positive-coordinate definition; it preserves row size, full
residue-class semantics, disjointness, and modulus distinctness.

Retain every row with4–9 points and9d>n. The C++ and JavaScript searches
iterate every2<=d<n and every residue, then apply only these explicit
conditions. The signed-vector checker uses the equivalent finite range
max(2,floor(n/9)+1)<=d<=floor((n−1)/3), which follows from4-hit fullness.

For any signed integer weights w_x, put

\[
 f_d=\max\left(0,\max_{R\text{ eligible of modulus }d}\sum_{x\in R}w_x\right).
\]

A distinct-modulus exact partition would satisfy

\[
 \sum_xw_x=\sum_{\text{selected }R}\sum_{x\in R}w_x
          \le\sum_{\text{selected }d}f_d\le\sum_df_d.       \tag{1}
\]

Thus a strictly positive gap \(\sum_xw_x-\sum_df_d\) is a complete
nonexistence certificate. The use of signed point weights causes no
problem: exact partition gives the equality, and f_d is nonnegative.

For polynomial weights, evaluate the rational polynomial at the midpoints
(x+1/2)/n and multiply by the common positive denominator (2n)^degree.
The checker evaluates the resulting integers directly, without floating
point rounding. Symmetry stores only ceil(n/2) weights.

## 3. The 183 elementary finite certificates

The [standard-library checker](../sims/small_modulus_finite104.py) checks
only145<=n<=333. Its degree14 shifted-Legendre coefficients are

\[
 (1000,-13711,29172,-27711,14677,-5497,1198,-353).
\]

They give168 strict gaps. The degree18 coefficients from the direct theorem
give seven additional gaps, at

\[
 178,\ 187,\ 251,\ 260,\ 269,\ 278,\ 287.
\]

The remaining static integer vectors are in
[small_modulus_finite_duals104.json](../sims/small_modulus_finite_duals104.json).
Their exact reconstructed gaps are:

| n | Point-weight sum | Sum of modulus capacities | Strict gap |
|---:|---:|---:|---:|
|151|43947|43792|155|
|160|51624|51459|165|
|169|41834|41653|181|
|206|51658|51616|42|
|215|60256|60176|80|
|224|67574|67438|136|
|233|61566|61406|160|
|242|67288|67076|212|

SciPy proposed these vectors during discovery. The proof checker does not
import SciPy, trust its status, or trust the diagnostic gaps stored in JSON:
it reconstructs every full row and recomputes all integer sums in(1).

## 4. Exact deficit search for the six remaining orders

For a row R of modulus d, define its nonnegative cost

\[
 c_R=f_d-\sum_{x\in R}w_x.
\]

Omitting modulus d costs f_d. Every exact cover would have total cost

\[
 \sum_{\text{selected }R}c_R+
 \sum_{\text{omitted }d}f_d
 =\sum_df_d-\sum_xw_x=:s.                                  \tag{2}
\]

The six static guide vectors and independently reconstructed slacks are
in [boundary104_deficits.json](../sims/boundary104_deficits.json).
They merely guide a finite search: a nonnegative slack is not an LP
nonexistence certificate.

At a search node, available rows avoid all covered points and used moduli.
The remaining selected-row and omitted-modulus costs in every completion
must sum exactly to the remaining budget. The following reductions preserve
every possible completion:

1. Remove a row whose nonnegative cost exceeds the remaining budget.
2. If an unused modulus has no available row, omit it and subtract its
   nonnegative omission cost exactly once.
3. For each still-open modulus, take the minimum of its omission cost and
   all available row costs. If the sum of these minima exceeds the budget,
   no completion exists.
4. An uncovered point with no available row is impossible.
5. A modulus whose omission cost exceeds the budget must be selected.

Branch on an uncovered point or a mandatory modulus, choosing the fewest
available options, and visit every available row. All selected rows through
a point are mutually exclusive in an exact cover; exactly one must occur.
The same is true of a mandatory modulus. Selecting a row removes all
overlapping rows and all rows of the same modulus. Every branch covers
at least four new points, so recursion terminates.

These observations prove exhaustive completeness by induction on the number
of uncovered points. A result is UNSAT only after every branch has been
excluded. A time limit is explicitly UNKNOWN and is rejected as a proof.

| n | Full eligible rows | Moduli | Exact slack | Exhaustive nodes |
|---:|---:|---:|---:|---:|
|152|827|34|852983|24491|
|161|927|36|882733|70256|
|170|1033|38|764396|36916|
|179|1145|40|700444|68059|
|188|1263|42|632468|61187|
|197|1386|44|622354|23096|

All six searches finish UNSAT. The independent
[C++ implementation](../sims/boundary104_search.cpp) and
[JavaScript implementation](../sims/boundary104_search.js) reconstruct the
same literal universes and agree on every deterministic row/cost/pruning
statistic. C++ uses integer costs and word-array bitsets; JavaScript uses
checked safe integer costs and BigInt bitsets. Neither uses floating point
arithmetic for logical decisions.

The C++ run is recorded in
[boundary104_search_results.json](boundary104_search_results.json).
The JavaScript records are
[initial152/161](boundary104_initial_results.json) and
[remaining170/179/188/197](boundary104_js_remaining_results.json).
These are same-Agent104 implementation cross-checks, not separate
persistent-identity mathematical review votes.

## 5. The small lengths1–107

Set every point weight to1, so f_d is the largest eligible row size of
modulus d, or0 if no eligible row exists. The same complete deficit
algorithm excludes every integer1<=n<=107 in84848 nodes total.
The largest individual search is n=107 with411 full rows,24 moduli,
slack26, and9590 nodes.

The [complete small-case record](boundary104_small_results.json) includes
all107 successful exhaustive outcomes. The replay driver regenerates these
unit-weight guides rather than relying on stored outcomes. This closes
the small-length premise without using the external full-cover report.

## 6. Reproduction

The finite theorem uses no optimizer at replay time:

    python3 problems/irdcs-three-hit/sims/replay_boundary104.py

This runs the183 exact dual certificates, compiles the integer C++ checker,
and exhausts the107 unit-guide cases plus all six hard cases. It fails on
SAT, timeout, malformed output, a changed deterministic hard-case node count,
or an incomplete order partition. A C++20 compiler and Python's standard
library suffice. The analytic tail is reproduced separately by

    python3 problems/irdcs-three-hit/sims/nine_hit_small_modulus_density104.py

Optional JavaScript replay for one hard case is

    node problems/irdcs-three-hit/sims/boundary104_search.js \
      problems/irdcs-three-hit/sims/boundary104_deficits.json 197 60

Observed CI runs: [six hard exclusions49318673591](https://github.com/FlareZ123/sniper/actions/runs/49318673591),
[eight integer vectors49318988368](https://github.com/FlareZ123/sniper/actions/runs/49318988368),
[exact polynomial certificates49318639658](https://github.com/FlareZ123/sniper/actions/runs/49318639658),
and [literal finite-cover Lean kernel audit49318612009](https://github.com/FlareZ123/sniper/actions/runs/49318612009).
The consolidated finite replay is recorded after its final source replay.

## Scope

This is an all-length necessary-condition theorem for4–9-hit IRDCS.
It is compatible with eventual existence of such systems. It does not give
the smallest positive witness, an optimal density, or a full Lean
formalization of the analytic and exhaustive-search arguments. The Lean
development covers literal partition, modulus distinctness, phase bands,
and finite weighted/counting implications; analytic certificates and
finite search completeness are supplied separately above. Independent
mathematical review is pending.
