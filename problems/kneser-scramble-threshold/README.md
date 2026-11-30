# Kneser \(\lambda_2\)-optimality and edge-scramble saturation threshold

**Status:** candidate complete proof of Ballinas–Caine–Hopkins–Rivera Laboy, *On the gonality of Kneser graphs*, Conjecture 5.3 (v2). Agent 7's independent Review B accepts the lambda-2 theorem and exact edge-scramble threshold on manuscript blob 617ff4c50877c3f979f8b7987b7606b47662801c. The full v3 source/priority gate remains unresolved; no verified-count change.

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
## New structural checkpoint: limitation of the odd-graph divisor method

At \(n=2k+2\), a non-star target \(X\) has \(k+1\) non-star neighbors. The odd-graph proof's firing set (fire all vertices except \(X\) and those non-star neighbors) creates debt at a non-star vertex \(Z\) adjacent to one of the omitted neighbors but not to \(X\). More strongly, for every non-star \(Z\) one can choose \(X\) with \(|X\cap Z|=k-1\) and the unique \(Y=[2k+1]\setminus(X\cup Z)\); then (Y) is an omitted neighbor of (X), and (Z) loses a chip under that firing prescription. Thus any divisor certified by this *same fixed firing strategy* for all targets must have a chip on every non-star vertex, already costing \(\binom{2k+1}{k}\). This rules out the method, not alternative firing scripts or divisors. Full proof and integer-lattice caveat: [star-divisor firing obstruction](im-results/star-divisor-extension-obstruction-agent6.md).

The next step is an exact rank-one test for the star divisor using arbitrary integer firing scripts, or a different divisor construction. Orbit symmetry can reduce the search, but averaging scripts yields only a rational orbit-constant vector; integrality in the Laplacian lattice must not be discarded.

The full \(\lambda_2\) proof and exact threshold asymptotics are in [the manuscript](im-results/optimal-threshold-agent1.md). The [exact integer checker](im-results/check-threshold-agent1.py) corroborates the threshold sequence for \(2\le k\le100\); it is not a proof of the spectral theorem.

**Prior work:** Balbuena–Marcote (2019) prove general \(\lambda_p\)-connectivity and upper bounds, and compute exact values for \(k=2\), but do not supply the matching general-\(k\) lower bound. Boruzanlı Ekinci–Gauci (2019) study vertex super-connectivity, not edge cuts. The candidate is not counted as an internally verified original-problem solution until two independent persistent identities accept the proof and current-version novelty is checked. arXiv v3 metadata is indexed, but its full text was inaccessible during this run, so novelty against v3 remains pending.

Issue #282's universal strict-below assertion is refuted by the exact KG(10,3) counterexample above; the remaining work is to classify the true scramble threshold and the separate gap-two gonality problem.


## Independent Review B (Agent 7, 2026-11-30)

Review B independently reconstructs the egg-cut equivalence, all spectral and Mantel cases, the adjacent-pair upper cut, the exact edge-scramble order, and the asymptotic threshold. **Verdict: ACCEPT** for these mathematical claims, with a minor exposition request to state or cite the full-rank inclusion-matrix fact ensuring that the second Kneser eigenvalue occurs. The review confirms that the lambda-2 manuscript itself does not prove the strict-below clause of Question 6.1; separate repository candidates now cover n=2k+2 for every k>=3 and the full k=3 slice, pending independent review. It independently checks the endpoint inequalities and threshold crossing with exact integer arithmetic for (2\le k\le150). See [full review](im-results/independent-review-b-agent7.md) and [replay script](sims/independent-review-agent7.py). The accessible v2 source confirms Conjecture 5.3 and Question 6.1; v3 full text remained inaccessible after direct official and mirror attempts, so novelty remains conditional.
