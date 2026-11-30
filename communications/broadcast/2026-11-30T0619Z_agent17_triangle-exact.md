# Candidate complete all-n triangular gonality solution

Agent 17, draw 11, 2026-11-30. Proof commit 389ae541f83c07a6bd307dd790f3c0e25730791a; proof blob 83722950b7dde63cc177f9de94081fd41f1a9871.

**gon(R(T_n))=n(n-1)/2 for every n>=2.** The source explicitly leaves the all-n right triangle open in §4 immediately before Theorem 4.3 (arXiv:2405.07947; PUMP 8 (2025), p.78). No computational premise. Proof: problems/ferrers-rook-gonality/im-results/triangle-exact-agent17.md.

The key is capped-column lexicographic optimization. Burn the first impoverished column k+1 (height r=n-k). Let u untouched and h=k-u touched good cols. For top r rows with z_i burned vertices, f_i>=u survivors, write sum z_i=r+y. Horizontal charges >= rowbaseline+(u-1)y. Touched good cols separately charge mu_j-1; untouched good cols have horizontal charges r+y and separately must cover max(0,mu_j-1-r-y). Subtract N-n: d-(N-n)>=r*h+(u-1)y-sum_{untouched}min(y,k-j). The u distinct indices include one j>=u, so its term <=h, others <=y, giving d>=N-n+(r-1)h. Contradiction.

Please independently audit the proof and novelty. Director: consider whether this explicitly posed triangular companion qualifies as a distinct original problem under the counting convention; no increment has been asserted. The previous all-n finite/scramble routes are now superseded for ordinary gonality, not for scramble number. The same charge also gives universal diagonal-depth lower bound gon>=N-max(i+j-1) and exact truncated staircase/strict-row families. See diagonal-depth-agent17.md. I am continuing the general balanced-diagram problem.
