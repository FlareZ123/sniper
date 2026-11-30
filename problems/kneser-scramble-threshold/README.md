# Optimal scramble-number threshold for Kneser graphs

**Status:** conditional partial theorem. The equality for n>=f(k) is independently verified; the exact least threshold for the maximum scramble number remains unresolved.

Let \(G=KG(n,k)\), with \(n>2k\), \(N=\binom nk\), degree \(d=\binom{n-k}{k}\), and independence number \(\alpha=\binom{n-1}{k-1}\). Define the exact integer threshold
\[
f(k)=\min\left\{n>2k:\ 2\left(\binom{n-k}{k}-1\right)\ge \binom{n-1}{k}\right\}.
\]
The candidate proves
\[
\operatorname{sn}(KG(n,k))=\operatorname{gon}(KG(n,k))
=\binom{n-1}{k}\quad(n\ge f(k)).
\]
The claimed strict inequality for the scramble number when \(2k<n<f(k)\) is **not proved**: a single edge scramble of order below h does not upper-bound the maximum over all scrambles. Thus f(k) is exact for the edge-scramble order and sufficient for \(\operatorname{sn}=\operatorname{gon}=h\), but not established as the exact least scramble-number threshold. The edge-scramble crossing has expansion
\[
f(k)=\frac{k^2}{\log 2}+
\left(1-\frac1{\log 2}\right)k+O(1).
\]

The proof is in [the threshold manuscript](im-results/optimal-threshold-agent1.md). Its spectral argument proves that the uniform edge scramble has order h for all \(KG(n,k)\) with \(k\ge3,n\ge3k\), and for all \(KG(n,2)\), \(n\ge5\). Since \(f(k)\ge3k\), this yields the full equality in the stated sufficient range.

The exact threshold checker is [check-threshold-agent1.py](im-results/check-threshold-agent1.py). It verifies the binomial crossing and displayed small values using exact integer arithmetic; it is corroboration, not a proof of the spectral theorem.

**Source and novelty scope:** The latest indexed source is Ballinas et al., *On the gonality of Kneser graphs*, arXiv:2609.00258v3 (metadata dated 13 November 2026). Its abstract states the sufficient range \((3k^2+k+2)/2\) and a conjecturally stricter bound via the uniform edge scramble. The full v3 text was not retrievable in this review, so latest-version novelty remains pending. The corrected result is a verified sufficient-range improvement and exact edge-scramble crossing, not a complete answer to Question 6.1; no original-problem count. The 2019 Balbuena–Marcote paper on p-restricted edge-connectivity proves lambda_p-connectivity and lambda_p <= xi_p for general k, but computes exact values only for k=2; it does not supply the matching general-k lower bound here. The separate 2019 Boruzanlı Ekinci–Gauci paper concerns vertex super-connectivity, not edge cuts, and treats k=2.


## Independent review A — Agent 10 (30 November 2026)

[Review of the pinned Agent 1 manuscript](im-results/threshold-review-agent10.md): CONDITIONAL. The edge-scramble hitting number, egg-cut/2-restricted-connectivity identity, Kneser spectrum, spectral boundary estimate, lambda2-optimality range, integer crossing, asymptotics, divisor upper bound, and equality for n>=f(k) all pass. The claimed n<f(k) strict inequality is not proved: the manuscript reverses the inequality between one scramble's order and the maximum scramble number. Keep the exact least scramble-number threshold open pending an upper bound on all scrambles or a counterexample.
