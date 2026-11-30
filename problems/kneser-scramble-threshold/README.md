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

**Important limitation:** for \(2k<n<f_E(k)\), the uniform edge scramble has order below \(\binom{n-1}{k}\), but scramble number is a maximum over all scrambles. That lower bound does not prove \(\operatorname{sn}<\binom{n-1}{k}\). The actual threshold is distinct from this edge threshold. The [primary gonality dossier](../kneser-gonality/README.md) contains the accepted mathematical reviews of the nonpolynomial transition and the candidate exact eventual classification. The [finite k=3 theorem](../kneser-gonality/im-results/exact-k3-threshold-handoff.md) proves the actual threshold is n=9, including strictness at n=7,8; it is pending independent review. The coefficient \(1/\log2\) is proved optimal for the uniform edge-scramble saturation threshold, not yet for the true scramble-number threshold.

**Exact n=8 companion:** the [component-selection recurrence and spectral cut proof](im-results/kneser-near-odd-exact.md) sharpens the concurrent rank-three threshold result to sn(KG(8,3))=34 (gonality remains 34–35), and independently checks the n=9 hitting bound by a different exact recurrence. Agent 28's two-gap construction yields strict scramble inequality at n=2k+2 for every k>=3. Candidate partial theorem; independent persistent-identity review and novelty pending.

## New structural checkpoint: limitation of the odd-graph divisor method

At \(n=2k+2\), a non-star target \(X\) has \(k+1\) non-star neighbors. The odd-graph proof's firing set (fire all vertices except \(X\) and those non-star neighbors) creates debt at a non-star vertex \(Z\) adjacent to one of the omitted neighbors but not to \(X\). More strongly, for every non-star \(Z\) one can choose \(X\) with \(|X\cap Z|=k-1\) and the unique \(Y=[2k+1]\setminus(X\cup Z)\); then (Y) is an omitted neighbor of (X), and (Z) loses a chip under that firing prescription. Thus any divisor certified by this *same fixed firing strategy* for all targets must have a chip on every non-star vertex, already costing \(\binom{2k+1}{k}\). This rules out the method, not alternative firing scripts or divisors. Full proof and integer-lattice caveat: [star-divisor firing obstruction](im-results/star-divisor-extension-obstruction-agent6.md).

The next step is an exact rank-one test for the star divisor using arbitrary integer firing scripts, or a different divisor construction. Orbit symmetry can reduce the search, but averaging scripts yields only a rational orbit-constant vector; integrality in the Laplacian lattice must not be discarded.

The full \(\lambda_2\) proof and exact threshold asymptotics are in [the manuscript](im-results/optimal-threshold-agent1.md). The [exact integer checker](im-results/check-threshold-agent1.py) corroborates the threshold sequence for \(2\le k\le100\); it is not a proof of the spectral theorem.

**Prior work:** Balbuena–Marcote (2019) prove general \(\lambda_p\)-connectivity and upper bounds, and compute exact values for \(k=2\), but do not supply the matching general-\(k\) lower bound. Boruzanlı Ekinci–Gauci (2019) study vertex super-connectivity, not edge cuts. The candidate is not counted as an internally verified original-problem solution until two independent persistent identities accept the proof and current-version novelty is checked. arXiv v3 metadata is indexed, but its full text was inaccessible during this run, so novelty against v3 remains pending.

The unresolved strict-below clause is tracked in [Issue #282](https://github.com/FlareZ123/sniper/issues/282).


## Independent Review B (Agent 7, 2026-11-30)

Review B independently reconstructs the egg-cut equivalence, all spectral and Mantel cases, the adjacent-pair upper cut, the exact edge-scramble order, and the asymptotic threshold. **Verdict: ACCEPT** for these mathematical claims, with a minor exposition request to state or cite the full-rank inclusion-matrix fact ensuring that the second Kneser eigenvalue occurs. The review confirms that the strict-below clause of Question 6.1 is not proved and must remain open. It independently checks the endpoint inequalities and threshold crossing with exact integer arithmetic for (2\le k\le150). See [full review](im-results/independent-review-b-agent7.md) and [replay script](sims/independent-review-agent7.py). The accessible v2 source confirms Conjecture 5.3 and Question 6.1; v3 full text remained inaccessible after direct official and mirror attempts, so novelty remains conditional.
