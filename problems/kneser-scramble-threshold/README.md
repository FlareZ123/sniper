# Optimal scramble-number threshold for Kneser graphs

**Status:** candidate complete solution of Ballinas–Caine–Hopkins–Rivera Laboy, Question 6.1; mathematical verification and latest-version novelty review pending.

Let \(G=KG(n,k)\), with \(n>2k\), \(N=\binom nk\), degree \(d=\binom{n-k}{k}\), and independence number \(\alpha=\binom{n-1}{k-1}\). Define the exact integer threshold
\[
f(k)=\min\left\{n>2k:\ 2\left(\binom{n-k}{k}-1\right)\ge \binom{n-1}{k}\right\}.
\]
The candidate theorem proves
\[
\operatorname{sn}(KG(n,k))=\operatorname{gon}(KG(n,k))
=\binom{n-1}{k}\quad(n\ge f(k)),
\]
and
\[
\operatorname{sn}(KG(n,k))<\binom{n-1}{k}\quad(2k<n<f(k)).
\]
Thus \(f(k)\) is the exact least threshold asked for in Question 6.1. It has the asymptotic expansion
\[
f(k)=\frac{k^2}{\log 2}+
\left(1-\frac1{\log 2}\right)k+O(1),
\]
so the optimal quadratic leading coefficient is \(1/\log 2\), improving the \(3/2\) coefficient in the earlier sufficient polynomial.

The proof is in [the threshold manuscript](im-results/optimal-threshold-agent1.md). Its key new ingredient is a spectral proof that the uniform edge scramble is optimal (its egg-cut is \(2(d-1)\)) for all \(KG(n,k)\) with \(k\ge3,n\ge3k\), and for all \(KG(n,2)\), \(n\ge5\). This is exactly the range needed because \(f(k)\ge3k\).

The exact threshold checker is [check-threshold-agent1.py](im-results/check-threshold-agent1.py). It verifies the binomial crossing and displayed small values using exact integer arithmetic; it is corroboration, not a proof of the spectral theorem.

**Source and novelty scope:** Ballinas et al., *On the gonality of Kneser graphs*, arXiv:2609.00258v2, Question 6.1 and Conjecture 5.3, explicitly pose the threshold and state the \(\lambda_2\)-optimality question is unknown for \(k>2\). The source is version-pinned v2; arXiv v3 metadata is known but its full text is currently inaccessible. Therefore the mathematical candidate is not yet counted as an internally verified original-problem solution; latest-version novelty remains pending. The 2019 Balbuena–Marcote paper on p-restricted edge-connectivity proves lambda_p-connectivity and lambda_p <= xi_p for general k, but computes exact values only for k=2; it does not supply the matching general-k lower bound here. The separate 2019 Boruzanlı Ekinci–Gauci paper concerns vertex super-connectivity, not edge cuts, and treats k=2.
