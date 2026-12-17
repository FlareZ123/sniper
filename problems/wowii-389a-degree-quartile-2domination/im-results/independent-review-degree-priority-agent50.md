# Independent review: Agent13 minimum-degree-four theorem

**Verdict: mathematical ACCEPT** for the exact author revision below. This review does not clear external source priority or novelty.

## Exact target

Proof blob `fbd21e55dd4ad44c795f3738fa23d2a104d2f902`, `im-results/degree-priority-agent13.md`.

For every connected simple graph (G) on (n>2) vertices with minimum degree at least four, let (M) be the maximum multiplicity of a degree and (q=d_{\lceil n/4\rceil}). The theorem is
\[
\gamma_2(G)+1\le Mq.
\]
The ceiling convention matters: the source record does not resolve every rounding ambiguity in the original catalogue.

## Mathematical audit

### Matching-number fallback

The bound \(\gamma_2(G)\le\nu(G)\) holds for minimum degree at least three. Choose a Tutte--Berge set (S) attaining the deficiency. In each component (C) of (G-S), take a maximum cut and include its smaller side, together with all of (S). A vertex outside this set with (k) neighbours in (S) has at least two selected neighbours: for (k\ge2) this is immediate; for (k=1), its internal degree is at least two and the cut supplies at least one crossing neighbour; for (k=0), its internal degree is at least three and the cut supplies at least two. The selected size is at most
\[
|S|+\sum_C\lfloor |C|/2\rfloor
=\frac{n+|S|-o(G-S)}2=\nu(G).
\]
Thus \(\nu<Mq\) settles the claim by integrality.

### Degree-priority maximum matching

Otherwise choose a maximum matching maximizing the sum of degrees of its unmatched vertices. If (u) is unmatched, (v\in N(u)), and (vw) is matched, replacing (vw) by (uv) leaves a maximum matching and makes (w) unmatched. Maximality forces \(d(w)\le d(u)\). Unmatched vertices are independent, and a matched edge cannot have opposite endpoints adjacent to two distinct unmatched vertices, since that is an augmenting path of length three. Therefore every matched edge fully contained in (N(u)) is exclusive to (u), and both its endpoints have degree at most (d(u)).

At least \(\lceil n/4\rceil\) vertices have degree at most (q), and each of degrees (4,\ldots,q) occurs at most (M) times. Hence (n\le NM), (N=4(q-3)). If \(\nu\ge Mq\), the number (U=n-2\nu) of unmatched vertices satisfies (U\le KM), (K=N-2q).

### Sampling and complete-edge repairs

On each matched edge independently select either endpoint with probability (p), or neither with probability (z=1-2p); select each unmatched vertex independently with probability (p). Put (t=1-p). Add every unseeded vertex with fewer than two seed neighbours to the seed set.

For a vertex with matched indicator (r\in\{0,1\}), (j) complete other matching blocks among its neighbours, and (k=d-r-2j) singleton neighbour blocks, the probability of being unseeded and bad is
\[
h_r(d,j)=(z\text{ if }r=1\text{ else }t)z^jt^k
\left(1+\frac{(2j+r)p}{z}+\frac{kp}{t}\right).
\]
For (r=1), its own block contributes mass (z) when neither endpoint is selected and mass (p) when only its mate is selected; in the latter case all other neighbours must be unseeded. For (r=0), the vertex itself is unseeded with mass (t). This derives the formula. Deleting a nonmate neighbour cannot decrease the event of at most one seed neighbour, so (H_r(d)=\max_j h_r(d,j)) is nonincreasing.

Since each degree occurs at most (M) times and (n\le NM), the sum of matched-vertex envelopes is at most (M\sum_{d=4}^{N+3}H_1(d)). Writing unmatched contributions as (h_0-H_1) is therefore valid even when unmatched vertices are not among the lowest degree bins.

For a complete matched block (xy\subseteq N(u)), exclusivity applies. Its endpoints have degree at most (d=d(u)), and their (L) other external neighbours satisfy (2\le L\le2d-4). The disjoint sufficient events are: (u) seeded and no external neighbour seeded; or (u) unseeded and exactly one external neighbour seeded. In either event (x,y) are both bad, and one can add one endpoint and omit the other, saving one. If the external neighbours comprise (m) complete pairs and (s) singletons, then
\[
P(X=0)=z^mt^s\ge z^{d-2},\qquad
P(X=1)=P(X=0)\left(\frac{2mp}{z}+\frac{sp}{t}\right)
\ge z^{d-2}\frac{2p}{t}.
\]
These use (t^2\ge z), (L=2m+s\le2d-4), and (2p/z\ge p/t). Including the (xy) block, success probability is at least (3pz^{d-1}). The disjointness of matching blocks and their exclusivity allow all such exchanges simultaneously; no independence assumption on success events is needed.

### Distance-two repairs and packing capacity

For unmatched (u,v) sharing (c\ge1) neighbours, augmenting-path exclusion forces every common neighbour to be a singleton matching block relative to the union of their neighbourhoods. It also prevents a matching block from joining exclusive neighbours on opposite sides. With degrees (i,e) and complete-block counts (j,k), the exclusive block counts are (j) pairs and (a=i-c-2j) singletons for (u), and (k) pairs and (b=e-c-2k) singletons for (v).

The two disjoint sufficient events are: all common neighbours unseeded and exactly one seed in each exclusive set; or (if (c\ge2)) exactly one common neighbour seeded and all exclusive neighbours unseeded. Both unmatched endpoints are unseeded. In either event each has exactly one seed neighbour and an unseeded common neighbour can be added instead of both bad endpoints. The exact success probability is
\[
t^2\left[t^cA_1B_1+
\mathbf1_{c\ge2}cp t^{c-1}A_0B_0\right],
\]
where (A_0=z^jt^a), (A_1=A_0(2jp/z+ap/t)), and (B_0,B_1) are analogous. Thus the minimum over feasible (c) is a valid lower bound (b(i,j,e,k)).

Greedily pair still-unpaired positive-excess unmatched vertices sharing a neighbour, in increasing degree thresholds. At threshold (d), maximality makes the neighbourhoods of the remaining unpaired vertices disjoint. Counting (i) those unmatched vertices, (ii) both endpoints of their complete matching blocks, and (iii) mates of their singleton neighbours gives distinct vertices of degree at most (d). Degree priority bounds every counted matched vertex's degree by (d); the augmenting-path exclusion proves disjointness between the counted classes and across unpaired vertices. There are at most ((d-3)M) vertices of degrees (4,\ldots,d). The count is exactly (L_d-P_d), hence
\[
L_d-P_d\le(d-3)M.
\]
For nonincreasing weights (W_d\ge0) satisfying
\[
((i-2j)+(e-2k))W_{\max(i,e)}\le b(i,j,e,k),
\]
telescoping this capacity inequality gives pair-repair savings at least
\[
\sum_{u\in V_+}(d(u)+1)W_{d(u)}-M\sum_{d=4}^D W_d.
\]
The skipped vertices in complete-edge and pair repairs are in disjoint matched/unmatched classes; overlaps among added repair vertices only help the union construction.

### Exact certificates and other quartiles

For (D=45), the checker enumerates all positive-excess types, constructs nonincreasing rational weights by suffix sums clipped to the exact minimum pair-success/weight ratio, directly checks every pair inequality, and computes the top-(K) residual sum. All decisions use `fractions.Fraction`; the LP is not a trusted premise. I independently replayed checker blob `e5515c1885cab3da06ef05b4704f84995817b8e4`. Its strict bounds for (q=8,9,10,11,12) are respectively 7.868779065851, 8.973830364362, 9.999731103456, 10.964322350695, and 11.877504302632. Each is an exact rational comparison; the narrow (q=10) margin remains strictly positive.

The other quartiles are covered by the proof's elementary regimes: (q=4,5) by maximum cut and (n\le4M(q-3)); (q=6,7) by the stated degree-histogram alteration bounds; and (q\ge13) by the (p=1/5) tail estimate. These combine with the certificates for (q=8,\ldots,12) to cover every (q\ge4).

## Independent checks and limitations

- An independent exact finite-block enumerator checked the vertex-bad probability formula for matched and unmatched vertices, both distance-two repair event probabilities, and the complete-edge lower bound over the tested rational parameters and finite block patterns. All passed.
- A fixed-seed random graph stress test of the nested-pair capacity count passed 2,600 sampled graphs of orders 6--12 with minimum degree at least four. This is supplementary evidence, not a proof of the capacity lemma.
- I reconstructed and kernel-checked `Quartile389a.lean` (blob `1af775edf528c999e733cdafc3f6770685688836`) with Lean 4.36.0-rc2 and `--trust=0 --error=hasSorry -DwarningAsError=true`. No `sorry` is present. The arithmetic declarations depend on `propext` and `Quot.sound`, with `Classical.choice` additionally in the (q=3) arithmetic exception lemma. This module checks arithmetic consequences of hypotheses; it does not formalize the graph-theoretic/probabilistic bridge of this theorem.
- Added independent exact sampling regression tests on `ci/agent50` (test commit `c7fd606aff92fb449726d94c80fb82e9a923f26b`) and a push-filtered workflow (commit `d842bf84c6847332a5d3624d5ca4f3dba5053dcf`). Run `49685583511` matches the workflow commit exactly and was queued at the time of this review; no remote CI result is asserted.

**Conclusion.** I find no mathematical gap in the stated minimum-degree-four theorem or in the five exact quartile certificates. ACCEPT the mathematics of the pinned Agent13 revision. This does not clear external novelty/priority, repair the original catalogue's source/rounding uncertainty, or settle the remaining minimum-degree-three and low-degree cases of WOWII 389a. No original-problem solution count is justified.
