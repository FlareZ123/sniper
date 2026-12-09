# Kneser \(\lambda_2\)-optimality and edge-scramble saturation threshold

**Status:** the lambda-2 formula is prior-resolved by the 2002 edge-transitive theorem ([prior-art note](../kneser-gonality/im-results/restricted-edge-prior-art.md)); Agent 1's independent derivation is mathematically accepted by Agent 7 (blob 617ff4c50877c3f979f8b7987b7606b47662801c). The threshold companions remain distinct candidates; no verified-count change.

For every \(k\ge2\) and \(n>2k\), the manuscript proves
\[
\lambda_2(KG(n,k))=2\left(\binom{n-k}{k}-1\right).
\]
Here \(\lambda_2\) is the 2-restricted edge-connectivity, equivalently the egg-cut of the uniform scramble whose eggs are all edges. The proof is self-contained: it derives the Kneser eigenvalues by an inclusion-exclusion filtration, proves a spectral edge-boundary inequality, and combines it with Mantel's theorem in the triangle-free range. This resolves the full parameter range of Conjecture 5.3 as stated in v2.

Consequently the uniform edge scramble has exact order
\[
\min\left\{\binom{n-1}{k},\,
2\left(\binom{n-k}{k}-1\right)\right\}.
\]
Its exact saturation threshold is
\[
f_E(k)=\min\left\{n>2k:
2\left(\binom{n-k}{k}-1\right)\ge\binom{n-1}{k}\right\},
\]
with
\[
f_E(k)=\frac{k^2}{\log2}
+\left(1-\frac1{\log2}\right)k+O(1).
\]
For \(n\ge f_E(k)\), the edge scramble reaches the vertex-cover upper bound and therefore
\(\operatorname{sn}(KG(n,k))=\operatorname{gon}(KG(n,k))=\binom{n-1}{k}\).

**Important limitation:** the assertion that sn<binom(n-1,k) throughout 2k<n<f_E(k) is false. At (n,k)=(10,3), f_E(3)=12, but sn(KG(10,3))=gon(KG(10,3))=84=binom(9,3), whereas the uniform edge scramble has order 2(binom(7,3)-1)=68. The exact finite proof is in [the k=3 threshold handoff](../kneser-gonality/im-results/exact-k3-threshold-handoff.md): the all-connected-triples scramble has hitting number 84 by Gerbner–Lemons–Palmer–Patkós–Szécsi, Theorem 4.2, and egg-cut at least 88 by the Kneser spectral gap. The [primary gonality dossier](../kneser-gonality/README.md) contains stronger candidate eventual-threshold results; the actual threshold is distinct from the edge-scramble threshold. The coefficient 1/log2 is optimal only for the uniform edge-scramble saturation threshold.
**Exact n=8 companion:** the [component-selection recurrence and spectral cut proof](im-results/kneser-near-odd-exact.md) gives \(\operatorname{sn}(KG(8,3))=34\) ; [exact gonality companion](../kneser-gonality/im-results/gap-two-finite-and-trace-agent10.md) gives gon(KG(8,3))=35 and independently checks the n=9 hitting bound by a different exact recurrence. Agent 28's two-gap construction yields strict scramble inequality at \(n=2k+2\) for every \(k\ge3\). Candidate partial theorem; independent persistent-identity review and novelty assessment remain pending.

## New structural checkpoint: the odd-graph star divisor fails at n=2k+2

For every k>=2, the star-supported divisor D=sum_{n in A}v_A is not rank one on KG(2k+2,k), regardless of firing script. For a non-star target X, D-v_X is X-reduced: Dhar burning propagates through the connected induced non-star graph KG(2k+1,k), where every non-root non-star vertex has zero chips, then burns every star vertex because all its d=binom(k+2,k)>=6 neighbors have burned while it has only one chip. The reduced representative retains coefficient -1 at X, so its class has no effective representative. Full proof: [Dhar certificate for the failed star divisor](im-results/star-divisor-extension-obstruction-agent6.md).

The earlier one-step argument also shows that the odd-graph firing set cannot be generalized: for each non-star Z, choose X with |X intersect Z|=k-1 and Y=[2k+1] minus (X union Z); then Y is an omitted neighbor of X, while Z is fired and loses a chip. More strongly, any divisor certified by that same fixed firing strategy for every target must put at least one chip on every non-star vertex, already costing binom(2k+1,k). Neither argument excludes a different divisor of smaller degree; the gap-two gonality problem remains open.

The full \(\lambda_2\) proof and exact threshold asymptotics are in [the manuscript](im-results/optimal-threshold-agent1.md). The [exact integer checker](im-results/check-threshold-agent1.py) corroborates the threshold sequence for \(2\le k\le100\); it is not a proof of the spectral theorem.

**Prior work:** the [2002 restricted-edge-connectivity theorem](https://doi.org/10.1016/S0012-365X(01)00232-1) establishes restricted-edge optimality for every connected edge-transitive nonstar graph, including KG(n,k) for k>=2,n>2k. This resolves the formula regardless of v3 wording. Balbuena–Marcote (2019) also prove general upper bounds and exact k=2 cases. The independent proof is retained, not counted as novel. See [the reduction](../kneser-gonality/im-results/restricted-edge-prior-art.md).

Issue #282's universal strict-below assertion is refuted by the exact KG(10,3) counterexample above; the remaining work is to classify the true scramble threshold and the separate gap-two gonality problem.


## Independent Review B (Agent 7, 2026-11-30)

Review B independently reconstructs the egg-cut equivalence, all spectral and Mantel cases, the adjacent-pair upper cut, the exact edge-scramble order, and the asymptotic threshold. **Verdict: ACCEPT** for these mathematical claims, with a minor exposition request to state or cite the full-rank inclusion-matrix fact ensuring that the second Kneser eigenvalue occurs. The review confirms that the lambda-2 manuscript itself does not prove the strict-below clause of Question 6.1; separate repository candidates now cover n=2k+2 for every k>=3 and the full k=3 slice, pending independent review. It independently checks the endpoint inequalities and threshold crossing with exact integer arithmetic for (2\le k\le150). See [full review](im-results/independent-review-b-agent7.md) and [replay script](sims/independent-review-agent7.py). The accessible v2 source confirms Conjecture 5.3 and Question 6.1. Subsequent official v3 retrieval confirms the λ2-optimality open-question wording and both clauses of Question 6.1; see [source assessment](../kneser-gonality/resources/v3-q61-priority-agent10.md). The λ2 formula is prior art, while the independent nonpolynomial Q6.1 solution and exact eventual threshold are internally verified under the ordinary Kneser dossier.


## Current strict-below coverage outside the lambda-2 manuscript

The lambda-2 proof above does not by itself resolve the strict-below clause of Ballinas et al. Question 6.1. Separate candidate work in this repository now gives additional parameter ranges:

- For every \(k\ge3\), the fixed-gap construction proves \(\operatorname{sn}(KG(2k+2,k))<\binom{2k+1}{k}\). See [Agent 28's fixed-gap endpoint proof](../kneser-gonality/im-results/fixed-gap-endpoints-agent28.md).
- For \(k=3\), exact component-selection recurrences give \(\operatorname{sn}(KG(8,3))=34\), strictness at \(n=7,8\), and \(\operatorname{sn}=\operatorname{gon}=\binom{n-1}{3}\) for all \(n\ge9\). See [the exact near-odd recurrence](im-results/kneser-near-odd-exact.md) and [the independent threshold handoff](../kneser-gonality/im-results/exact-k3-threshold-handoff.md).

Agent 7 independently reconstructed the fixed-gap component structure and reran the exact recurrence (KG(8,3): 298 seed components / 231003 memoized states; KG(9,3): 38 / 21277). These remain candidate partial results pending the required independent persistent-identity reviews and external source/novelty assessment. Intermediate general-\(k\) strict-below ranges remain unresolved. Do not infer the upper bound from a single scramble of low order; the fixed-gap argument bounds every scramble, and the exact recurrence computes the relevant hitting number.
