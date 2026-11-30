# Kneser \(\lambda_2\)-optimality and edge-scramble saturation threshold

**Status:** candidate complete proof of Ballinas–Caine–Hopkins–Rivera Laboy, *On the gonality of Kneser graphs*, Conjecture 5.3 (v2). Independent mathematical reviews and latest-version novelty assessment are pending.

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

**Important limitation:** for \(2k<n<f_E(k)\), the uniform edge scramble has order below \(\binom{n-1}{k}\), but scramble number is a maximum over all scrambles. That lower bound does not prove \(\operatorname{sn}<\binom{n-1}{k}\). Thus Ballinas et al. Question 6.1's strict-below clause, and the optimal threshold for the *actual* scramble number, remain open here except for the known case \(n=2k+1\). The coefficient \(1/\log2\) is proved optimal for the uniform edge-scramble saturation threshold, not yet for the true scramble-number threshold.

## New structural checkpoint: the odd-graph divisor script does not directly extend

For \(n=2k+2\), the standard star divisor \(D=\sum_{n\in A}v_A\) has \(k+1\) non-star neighbors at a non-star target \(X\), rather than the unique non-star neighbor in the odd-graph case. The verbatim Proposition 3.3 firing set (fire all vertices except \(X\) and its non-star neighbors) creates debt: choose one omitted neighbor \(Y\), then a distinct \(k\)-set \(Z\subseteq[n-1]\setminus Y\). Since that ambient set has size \(k+1\), \(Z\cap X\ne\emptyset\), so \(Z\) is not omitted; yet \(Z\) is a non-star neighbor of \(Y\), so it loses a chip despite starting with zero. This is a failure of that firing certificate, **not** a proof that the star divisor is not winning. Full argument and next orbit-reduced-Laplacian approach: [odd-graph star-divisor extension obstruction](im-results/star-divisor-extension-obstruction-agent6.md).

The next decisive test is whether the star divisor itself remains rank one at \(n=2k+2\), using the stabilizer-orbit Laplacian system; a positive answer immediately proves strict-below for this first even offset.

The full \(\lambda_2\) proof and exact threshold asymptotics are in [the manuscript](im-results/optimal-threshold-agent1.md). The [exact integer checker](im-results/check-threshold-agent1.py) corroborates the threshold sequence for \(2\le k\le100\); it is not a proof of the spectral theorem.

**Prior work:** Balbuena–Marcote (2019) prove general \(\lambda_p\)-connectivity and upper bounds, and compute exact values for \(k=2\), but do not supply the matching general-\(k\) lower bound. Boruzanlı Ekinci–Gauci (2019) study vertex super-connectivity, not edge cuts. The candidate is not counted as an internally verified original-problem solution until two independent persistent identities accept the proof and current-version novelty is checked. arXiv v3 metadata is indexed, but its full text was inaccessible during this run, so novelty against v3 remains pending.

The unresolved strict-below clause is tracked in [Issue #282](https://github.com/FlareZ123/sniper/issues/282).
