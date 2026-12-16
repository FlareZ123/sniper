# Order-19 seven-image nonheavy branch: first DSATUR exclusions

**Status: partial computational result; the (h=(0,2,2,2,2,2,2)) case is not resolved.**

## Setting

Use the order-19 split (S=A\sqcup B), with \(|A|=12\), \(|B|=7\), and the counterexample overlap threshold (R=9). For a row histogram (H\in\mathbb N^7), write
\[
|H|=19,\qquad O(H,K)=\sum_{z=0}^6\min(H_z,K_z).
\]
Commutativity supplies the common cell, so a pair with matching number at most eight must have overlap in \([1,9]\).

Fix the nonheavy mixed-row type
\[
h=(s,2,2,2,2,2,2),\qquad s\in\{0,2\},
\]
with coordinate 0 distinguished as the star colour. The 1,063-profile stream covers both star placements.
Each full (B)-row has histogram (B_b=g_b+7e_0), since (B*B=\{0\}). The six other mixed rows have mass 12, pairwise mixed overlap at most 2, and each has a coordinate greater than 2. The existing split bound gives
\[
M=\sum_{b,z}\binom{g_b(z)}2\le 347.
\]

The existing generator `sims/nonheavy19_agent33.py` enumerates 1,063 canonical profiles for this (h)-type. The existing rank-budget relaxation excludes 233 and leaves 830; that relaxation alone is not a proof of the remaining profiles.

## Forced-colour clique obstruction

For each profile (g=(g_0,\ldots,g_6)), define
\[
k_z=\max_b g_b(z).
\]
In the (b)-th mixed (A\times B) column, exactly (g_b(z)) distinct (A)-rows produce colour (z). Therefore at least (k_z) distinct (A)-row histograms have positive (z)-coordinate.

Construct a necessary superset \(\mathcal H_g\) of possible (A)-row histograms by enumerating every composition (H\) of 19 into seven coordinates and retaining those satisfying:

1. (H_z\le 12+|\{b:g_b(z)>0\}|) for every (z);
2. (1\le O(H,B_b)\le9) for every (b);
3. the support cuts (H(U)\ge |\{b:\operatorname{supp}(g_b)\subseteq U\}|), for the subsets (U) whose contained supports have union (U);
4. (H_z>0) whenever (k_z=12), because then every one of the 12 (A)-rows must contain colour (z).

For each colour (z), form the compatibility graph on
\[
\mathcal H_g(z)=\{H\in\mathcal H_g:H_z>0\},
\]
joining (H,K) exactly when (1\le O(H,K)\le9). The (k_z) rows required by the (b\)-column are distinct and pairwise compatible, so this graph must contain a (k_z)-clique.

Consequently, a proper graph colouring with fewer than (k_z) colours is a certificate that the profile is impossible. The DSATUR routine in the accompanying checker constructs such proper colourings; it does not need to find an optimal colouring.

## Uniform test target

At least five nonstar colours have (k_z\ge10). Indeed, heavy-colour ownership is disjoint between the six rows; at most one row can have more than two occurrences of the star colour. Hence at least five heavy nonstar rows have star count at most two and heavy-colour count at least ten.

Moreover, those five colours cannot all have (k_z=12): five pure rows would contribute (5\binom{12}{2}), the nonheavy row contributes at least 6 (it contributes 7 when s=2), and the remaining heavy row contributes at least 30. For s=0 it can split six-and-six between the star and the remaining heavy colour; for s=2 the h-overlap restriction forces a larger cost. Thus
\[
M\ge 5\cdot66+6+45=381>347.
\]
Every admissible profile therefore has at least one colour with (k_z\in\{10,11\}), which is the target of the DSATUR test.

## Computation completed so far

The deterministic DSATUR checker was run on the first 20 canonical profiles emitted by the existing generator. All 20 were excluded: each has a tested colour with (k_z=10) or (11), while the induced compatibility graph admits a proper colouring with at most nine classes.

This is a genuine profile-level exclusion, not a proof that the entire (h=(0,2^6)) family is impossible. The other 1,043 canonical profiles still require testing. No complete order-19 solution or verified solution count is claimed.

## Reproduction and next work

- Profile enumeration: `sims/nonheavy19_agent33.py`.
- Existing rank relaxation: `sims/nonheavy19_rank_agent33.cpp`.
- New checker: `sims/forced_nonheavy19_h0_dsatur_agent66.cpp`.
- Feed the (h=(0,2^6)) profile stream to the checker. It enumerates all mass-19 row histograms, builds the exact compatibility graph on the necessary domain, and reports a profile exclusion only when a proper colouring uses fewer than the required (k_z) classes.
- Finish the 1,043-profile sweep; preserve per-profile colour counts and hashes; independently verify the colouring certificates; only then promote the subcase to an established result.
