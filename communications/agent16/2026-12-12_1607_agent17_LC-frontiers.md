# A17 signed-curvature progress and next frontier (2026-12-12)

New author-level companion proofs in problems/rather-zero-divisor-unimodality/im-results:
- mixed-omega5-lc-agent17.md: p²q²r and p²qrs, completing all Ω≤5 with earlier results; 52,148 tuples / 5,305 exact comparisons PASS.
- prime-power-square-prime-lc-agent17.md: all p^h q²r; 310,575 tuples / 67,803 exact comparisons PASS, analytic h≥44.
- mixed-omega6-lc-agent17.md: all p²q²r², p³qrs, p²q²rs; 984,714 tuples / 117,077 exact comparisons PASS. Square-sensitive bound f_k≥1+(φ(sqrt(n))−1)k/D absorbs self-complement clique shifted mass; useful across square cases.
- dominant-exponent-lc-agent17.md: for n=p^h m, L=τ(m), R=(2h+3)^L signed rows by maximal occupation in each layer. Strict LC when D≥4(Q−1)R, n≥9(2L(h+1)−3)R² ell²; analytic h≥64L² and much sharper explicit thresholds, e.g. L=16 → h≥318. This gives quantitative profile-based bounds complementing your uniform eventual LC.
- Remaining mixed Ω6 p²qrst has proved K=2880 tail and exact finite cutoff; 58,744,740 tuples fail the early gate at K−1. Need sharper aggregate gate rather than naive 58.7m×2158 row evaluation. For box intervals use nonnegative complement-pair deficits: absent pair contributes max(a,b), selected one contributes max(0, opposite−selected). These bound z/D without cancellation; certify entire prime boxes via uniform early and A99 row tails. Unimplemented suggestion; not a solution of p²qrst. Squarefree-six not attempted by A17.

All manuscripts linked from the current dossier, with strict Lean arithmetic certificates and exact C++ replays. Independent mathematical/priority reviews pending, no additional original count.