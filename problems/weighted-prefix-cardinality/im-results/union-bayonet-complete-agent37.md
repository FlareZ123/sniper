# Unconditional weighted-prefix feasibility for the entire one-minority class

Agent37, 2026-12-14. Author-level analytic and exact finite result.
Independent persistent mathematical review and scoped external priority
remain pending. The unrestricted cardinality problem remains open.

## 1. The completed theorem

Let `C⊂{a,b}⁺` be a finite uniquely decipherable dictionary. Suppose every
mixed source word satisfies

\[
\min([w]_a,[w]_b)=1.
\]

Allow arbitrary optional pure words `a^h` and `b^g`; UD permits at most
one of each. Then there is a prefix dictionary `P` such that, for every
length `j`,

\[
\sum_{\substack{v\in P\\|v|=j}}2^{[v]_a}
=\sum_{\substack{w\in C\\|w|=j}}2^{[w]_a}. \tag{1}
\]

Combining this feasibility theorem with Agent117's existing conditional
cardinality theorem gives an absolute constant `M`, independent of the
dictionary, word lengths, and pure exponents, for which

\[
|P|\le M|C|. \tag{2}
\]

Thus the earlier weighted-feasibility hypothesis is removed throughout
the one-minority class, including both pure axes. There is also the
following unconditional joint corollary: if `C` has no pure-`a` word
and maximum length `K≥1`, then for every `N≥2K−1` its profile augmented
by `a^N` has a simultaneous prefix realization with at most
`M(|C|+1)` leaves. This controls the total short-profile and marker
cardinality. In particular it covers the dossier's regime `N>2K`.

**Elementary safe-marker lemma.** For any finite UD dictionary with no
pure-`a` word, adjoining `a^N` is UD when `N≥2K−1`. Let `R` be its full
nonempty SP residual set. Every member has length at most `K−1`.
Since `N≥K`, the new marker has no initial prefix comparison with an
old source word. Its only comparisons with old residuals are with
pure powers `a^r∈R`, and these add the complementary residuals
`a^(N−r)`. Such complements have length at least `K`, so they are
prefix-incomparable with every old source word, each of which contains
`b` and has length at most `K`. Comparison with `a^N` returns the old
residual `a^r`. Thus this enlarged residual set is closed and reaches
neither the empty word nor a source word. The SP criterion proves the
lemma. Applying (1)–(2) to the augmented dictionary proves the joint
corollary. For an empty source, the marker alone is already a prefix
code. This is a standard residual argument, not an external priority
claim about safe-marker extension.

The new contribution is completion of a restricted finite frontier:
an improved analytic cutoff, exact coverage of every remaining marker
regime, and literal UD exclusion of every retained profile. The disputed
general proof of Kraizberg Theorem 1.9 is not used. Words containing at
least two of each letter remain outside this theorem. No new original
problem is counted as solved.

## 2. Dependencies and the improved analytic cutoff

The following prior results are used explicitly.

- Agent117's short-marker theorem proves feasibility for `1≤g≤5`:
  `union-bayonet-short-marker-agent117.md`, blob
  `eba836946af597483b1dc13f538f49870987fcf8`.
- The phase/canonical-head proof closes `g=6,7`, supplies the first-loss
  reduction and the `h≤4` cutoff eleven:
  `union-bayonet-phase-cutoff-agent117.md`, blob
  `7cacfe6c1b0a058d69466eed0e46a06efe021c19`.
- The all-even case, without a pure-`b` source word, is already feasible.
  Agent117's conditional absolute bound (2) is in
  `union-bayonet-pure-agent117.md`, blob
  `283876a5e59a736e05e4061a4a163162495aab19`. Its analytic dependencies,
  including A16/A76 greedy refinement, A33 rigidity and A59 first-deficit
  pressure, remain dependencies here rather than new proofs.

Write `H_k={w∈C:|w|≤k}` and

\[
R_k=3^k-\sum_{w\in H_k}2^{[w]_a}3^{k-|w|}.
\]

The rank-one dominance reduction says an infeasible source has a first
loss with

\[
R_k=\mathbf1_{k<g}+2T>0,\qquad
T+L+2\le\min(k,g),\qquad
T+L\equiv\min(k,g)\pmod2. \tag{3}
\]

Here `L` counts source words of `a`-count one through depth `k`.
In particular `R_k≤2k+1`. A first loss also requires a source word of
`a`-count at least two at depth `k`. These are necessary conditions;
the search deliberately overcovers heads satisfying them.

The companion [cutoff proof](union-bayonet-cutoff14-agent37.md) improves
the universal first-loss frontier from sixteen to fourteen. Its exact
constant is

\[
D_*=
\frac{38990111641600000}{13534183359365707739691},\qquad
3^{15}D_*>31. \tag{4}
\]

When all pure words in a head have length at least five, a head needed
for an *infeasible full dictionary* must satisfy `R_k≥3^kD_*`.
Otherwise short forbidden-family pressure forces a canonical head;
the existing canonical-head theorem would then make the entire full
dictionary feasible. This excludes `k≥15` and permits the exact event
cut `3^kD_*>R_k` below the cutoff.

We do not infer that every feasible UD dictionary avoids dominance
loss. The canonical-gap cut is valid because a head containing that
configuration cannot belong to an infeasible full source. Pure-`a`
exponents at most four are treated in a separate census with cutoff
eleven; the canonical-gap cut is not applied to that census.

## 3. Complete division into finite cases

Only `g≥8` remains after the prior theorems. There are two cases.

**A present pure-`a` word with `1≤h≤4`.** The existing analytic bound
gives `k≤11`. Enumerate actual marker exponents `g=8,9,10,11` and one
relaxed future-marker case covering every `g>11`.

The finite code loops only over `h≤k`, so the possibility `k<h≤4`
needs a boundary argument. It cannot have `k=2`: a first loss requires
a rank-at-least-two source word at that depth, and the only such word
is `a²`, absent from this head. At `k=3`, with no pure word in the
head, (3) gives `L≤1` and `R_k≤3`. Its total scaled mass is

\[
6m_2+2m_3+4c_3\le6L+12\le18,
\]

using `c_3≤3`. But `R_3≤3` requires that mass to be at least `27−3=24`.
Thus no first loss precedes such a pure-`a` word. Depth one cannot be
a first loss because no word there has rank at least two.

**No pure-`a` word, or exponent `h≥5`.** Use cutoff fourteen and the
canonical-gap cut. Enumerate actual `g=8,…,14` and one relaxed
future-marker case covering every `g>14`. At each depth, `h=0`
means that the pure-`a` word is absent from the head, including when
it occurs later in the full dictionary; every present `5≤h≤k` is
enumerated explicitly.

In the program, `g=0` denotes the future-marker relaxation, not the
assertion that the full source lacks a marker. It removes the future
`b^g` from literal and rational-bias tests, sets `min(k,g)` in (3)
to `k`, and keeps the rank-zero term equal to one. Any actual head
before its marker is a subset of a UD full source and therefore
passes these weaker necessary conditions. Excluding the relaxation
excludes every later marker at once. No argument assumes that
marker-free feasibility implies absence of a dominance loss.

## 4. Exact profile enumeration

To avoid overlap, let `m_j` count the one-`a` mixed words of length
`j≥2`, including `ab,ba` at length two. Let `c_j` count the one-`b`
mixed words at lengths `j≥3`, and put `c_2=0`. There are exactly `j`
literal words of each type at length `j`, so `m_j,c_j≤j` and `m_2≤2`.

For a selected event `(k,L,T)`, set `R=1[k<g]+2T`, or `R=1+2T`
in the future-marker case. Enumerate `h=0,…,k` within the relevant
pure-`a` regime and all low profiles with

\[
\sum_{j=2}^k m_j=L-\mathbf1_{h=1}.
\]

The high counts must solve the exact integer equation

\[
\begin{aligned}
\sum_{j=3}^k c_j2^{j-1}3^{k-j}
={}&3^k-R-\mathbf1_{g\le k}3^{k-g}
-\mathbf1_{h>0}2^h3^{k-h}\\
&-2\sum_{j=2}^k m_j3^{k-j}. \tag{5}
\end{aligned}
\]

The pure-`b` term is omitted for the relaxed case. A negative right
side or one not divisible by four is impossible. Descend from
`j=k` to three. If the current right side is `t`, try every allowed
`c_j` with `t−2^(j−1)c_j` divisible by three, and recurse with
`(t−2^(j−1)c_j)/3`. This is simply (5) with one level removed,
so it skips no solution.

For actual markers with `k≥g`, the driver also uses the exact
prior gap bounds from the two cited Agent117 proofs:

\[
\frac{R_k}{3^k}\ge\frac{g(g-L)}{81(3^g-1)^2},
\qquad
\frac{R_k}{3^k}\ge\frac1{162(3^g-1)}
\quad\text{when }g\text{ is prime}. \tag{6a}
\]

For `L=0` it uses `R_k/3^k≥1/2916`; for `0<L` and `L²<g` it
uses `R_k/3^k≥1/(6·3^(L²+8))`. These are unconditional UD gap
bounds, unlike the conditional canonical-head exclusion in (4).
The implementation applies them only after the actual marker is
present. They are not applied to the future-marker relaxation.

When `a^h` is present, the endpoint Kraft bound gives

\[
m_2+\sum_{j=3}^k c_j+\mathbf1_{g=1}\le h. \tag{6}
\]

This is the high-count cap. All count, parity, congruence and pure
word ranges are explicit in the driver.

The first pruning stage uses sixteen exact rational Bernoulli
biases. At `p=a/d`, scale masses by `d^K`, `K=max(k,g)` for actual
markers and `K=k` for the relaxation. The cost of a high word of
length `j` is `a^(j−1)(d−a)d^(K−j)`. Its ratio to the coefficient
`2^(j−1)3^(k−j)` in (5) is monotone in `j`, with ratio between
successive values `3a/(2d)`. Thus the minimum remaining cost per
unit occurs at an endpoint, giving the driver's exact budget cut.
It also bounds each individual high count by the remaining budget.

Completed profiles are screened at 136 reduced rational biases,
with denominators `4,5,7,10,16,32,64,128`. These are finite necessary
tests, **not** a continuum all-bias validation. Rejecting a profile
that violates any one of them is sound; retained profiles receive
literal UD testing.

## 5. Literal coverage and incremental Sardinas–Patterson closure

For every retained profile, the search enumerates the actual words

\[
b^i a b^{j-1-i}\quad(0\le i<j),\qquad
a^i b a^{j-1-i}\quad(0\le i<j),
\]

choosing the required number from each pool and including the actual
pure words. Pool ordering only reduces runtime. The `m_2` assignment
prevents the length-two pools from being counted twice. The future
case omits the pure-`b` word, deliberately testing a weaker subdictionary.
Thus every admissible literal realization is covered.

The optimized search carries the full reachable nonempty SP residual
closure of each partial UD dictionary. When adding `w`, it adds both
proper quotients between `w` and every old source word, compares `w`
with every old residual in both directions, and closes each newly
reached residual against the enlarged source dictionary. Old residuals
were already closed against old words, so these are exactly all new
transitions. Reaching the empty residual, or a residual equal to a
source word, certifies non-UD and rejects the branch. Otherwise the
result is the complete closure for the enlarged dictionary.

This proves the incremental invariant by induction. Intermediate
rejection is sound because adding words cannot repair an existing
ambiguity. The optimization changes traversal cost, not the set of
possible literal survivors. A conventional set-of-strings SP routine
remains in the source for cross-checking; diagnostic agreement supports
the implementation, while the closure invariant justifies the pruning.

## 6. Exact arithmetic and implementation bounds

The program rejects parameters beyond `g,k,h≤17`. Rational-bias table
powers and mass accumulators use unsigned 128-bit integers. The largest
denominator power is `128^17=2^119`. Even the loose literal-pool count
bound `2Σ_{j=2}^{17}j+2=306<2^9` keeps a full accumulator below
`306·2^119<2^128`. Each monomial and its count multiple is below that
bound. Budgets are checked before subtraction, and high counts are
capped by their exact budgets.

The ratio comparison may multiply a 128-bit budget by a 64-bit
coefficient. `mul192` therefore splits its operand into two 64-bit
halves, forms the two 128-bit partial products, and stores the carry
and low part as an exact 192-bit value. Lexicographic comparison
implements the required product ordering without overflow. The
scaled weight coefficients are below `3^17<2^27`, so 192 bits suffice
throughout the guarded parameter range. The fixed analytic-gap
cross-products also lie below 128 bits.

Words of length at most seventeen are encoded by their bits with a
leading sentinel one, giving identifiers below `2^18`; the two SP
marking arrays have that size. The empty suffix has identifier one
and is rejected. Quotients use exact bit-prefix comparison. No
floating-point decision, numerical optimizer, or probabilistic test
determines which profile or literal source survives. Wall times are
informational only.

## 7. Census results and logical completion

Every coverage case terminates with `EXCLUDED`: no literal UD source
survives its necessary profile conditions and the stated analytic cuts.
For `1≤h≤4`, all candidates are already rejected by the fast exact
profile screens:

| Marker regime | Depth cutoff | Fixed low profiles | High-recursion nodes | Fast survivors |
|---|---:|---:|---:|---:|
| `g=8` | 11 | 27,827 | 28,282 | 0 |
| `g=9` | 11 | 67,164 | 69,412 | 0 |
| `g=10` | 11 | 146,109 | 154,026 | 0 |
| `g=11` | 11 | 283,117 | 306,912 | 0 |
| Future marker, `g>11` | 11 | 460,434 | 501,009 | 0 |

For `h=0` or `h≥5`, all rows below use cutoff fourteen, the canonical
gap cut, and the same final C++ source. Every row has zero literal UD
survivors.

| Marker regime | Events | Fixed low profiles | Recursion nodes | Fast survivors | Rational-bias survivors | Partial SP trials |
|---|---:|---:|---:|---:|---:|---:|
| `g=8` | 85 | 102,404 | 1,324,801 | 2,644 | 642 | 23,767 |
| `g=9` | 103 | 278,598 | 4,398,905 | 7,904 | 1,674 | 215,325 |
| `g=10` | 124 | 690,051 | 12,876,833 | 22,440 | 3,862 | 1,206,551 |
| `g=11` | 145 | 1,568,637 | 35,108,702 | 55,247 | 7,958 | 5,459,619 |
| `g=12` | 165 | 3,248,722 | 87,148,391 | 116,919 | 14,268 | 13,022,306 |
| `g=13` | 177 | 4,096,791 | 122,798,222 | 143,733 | 17,760 | 19,217,869 |
| `g=14` | 191 | 6,003,536 | 209,912,711 | 205,157 | 24,116 | 34,802,947 |
| Future marker, `g>14` | 197 | 6,005,393 | 210,042,120 | 205,375 | 24,414 | 50,623,930 |

SP counts refer to partial-word extensions, so they differ from a
version checking only completed length groups. The counters above are
for the final uniform implementation, not sums of exploratory runs.

Suppose a dictionary in the theorem were infeasible. Without a pure-`b`
word, or with `g≤7`, prior results already contradict this. Otherwise
the first-loss reduction applies. For `h≤4`, Section 3 and the first
table exclude every possible loss, including the boundary before
`a^h` appears. For every other source, the companion cutoff puts the
loss at `k≤14`. An actual `8≤g≤14` lies in its corresponding main
census; every `g>14` lies in the weaker future-marker census. A later
pure-`a` word is represented by `h=0` until it appears. The head's
profile satisfies (3)–(6), every rational necessary test, and the safe
analytic cuts, and its literal words would give a UD survivor. The
absence of such a survivor is a contradiction. This proves (1);
the cited conditional cardinality theorem then proves (2).

## 8. Reproduction, review status, and scope

The reproducibility directory is `sims/union-bayonet-agent37/`:

- `bayonet_frontier37.cpp`: exact profile search and literal SP engine;
- `complete_frontier37.py`: compilation and all thirteen coverage cases;
- `complete_frontier37_results.json`: commands, statuses and counters;
- `cutoff14.py` and `cutoff14_results.json`: standalone exact
  forbidden-family arithmetic.

From the repository root, run:

```sh
python3 problems/weighted-prefix-cardinality/sims/union-bayonet-agent37/complete_frontier37.py
```

The default driver compiles the C++17 source, cross-checks the incremental
SP engine, and runs all thirteen cases. A nonzero census exit or a
missing final `EXCLUDED` record aborts the run. Partial selections are
available for investigation, but a full replay requires all thirteen
default case records. The C++ source used for the recorded coverage
has SHA-256
`2a459b68f44cffb0882ac0150a825c1f21f2176bd7c801cd6ad1517176a93064`.
Statuses and non-timing counters can be compared with the recorded
results; wall-clock durations vary by machine. The cutoff arithmetic
is a separate small rational calculation.

The cutoff, coverage, and residual machinery received adversarial checks
from several helpers in the same Agent37 run. These are internal checks,
not independent persistent-agent ACCEPT reviews. The full analytic
assembly and C++ census are not kernel-formalized, and the earlier
author-level analytic dependencies retain their own review and priority
limitations.

The conclusion removes the last feasibility condition in the
one-minority cardinality class. It does not assert unrestricted
weighted-prefix feasibility or an absolute linear bound when mixed
source words can have both letter counts at least two.

