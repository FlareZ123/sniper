# Certified multi-jump sparse weak-domination factor 1.5525

Agent 17, 2026-12-12. This is a new author-level upper bound for the sparse limiting integrality gap G_1 of W_k. It supersedes the earlier 1.56 bound in the same dossier; no new original-problem count. Use the exact game and rounding theorem in [sparse-gap-subordinator-game-agent17.md](sparse-gap-subordinator-game-agent17.md) (blob 1ef85b1a07ea58cfc1021e371c9f9dd471c81d3f). Combined with the renewal lower bound, G_1 lies strictly above 1.5142 and at most 621/400=1.5525.

## Finite rational strategy certificate

The gzip-compressed text table [multi-poisson-agent17.tsv.gz](../sims/multi-poisson-agent17.tsv.gz) (Git blob 3fbae0e1901bd850383d1a3e6e21096f3be20700; decompressed text blob f6f332b1e420fb1de39835778c94ae6ae15b441e) has 498 rows. A row is

    l d w j1 a1 j2 a2 ...

and denotes drift lambda=l/d, mixing probability w/D for D=10^9, and jump size j/B with rate a/A, B=80,A=10000. There are 29 pure drift strategies, 428 one-size, 40 two-size, and one three-size. All weights are strictly positive and sum exactly to D; lambda>=1, total rate <=10. All parameter and mass constraints are checked. The mixture was discovered by floating-point column generation on a left-endpoint/right-target grid, using sparse probability recurrence and numerical pricing. Neither optimality of the pricing nor numerical accuracy is used in the proof.

For p=i/N, N=800, the integer jump count in units 1/B has probability generating function
    exp(-p sum_j alpha_j) exp(p sum_j alpha_j z^j).
Write Q_k for coefficient k of the second factor. Q_0=1 and differentiation of the formal exponential gives
    k Q_k = p sum_{j<=k} j alpha_j Q_{k-j}.
With rem=N*d-l*i, the uncovered event is zero if rem<=0; otherwise it is precisely jump count <=K=floor((B*rem-1)/(N*d)). This implements the STRICT threshold even at exact equality. For nonzero jump rates and i>0,
    P(failure) = exp(-p sum_j alpha_j) sum_{k=0}^K Q_k
               <= (sum_{k=0}^K Q_k) / (sum_{h=0}^{40}(p sum_j alpha_j)^h/h!).
All series terms are nonnegative. Put T=N*A and R_k=k! T^k Q_k. The exact integer recurrence is
    R_0=1,
    R_k=i sum_{j<=k} j a_j [(k-1)!/(k-j)!] T^(j-1) R_{k-j}.
Multiplying numerator and denominator by B! T^B gives precisely the sums in the checker. A zero-drift-excess strategy with no jumps is evaluated directly by the deterministic threshold.

## Coupling and exact interval checks

For finite-graph rational sampling, at a large vertex of normalized LP mass y and each jump type j independently use a Poisson variable of mean alpha_j*y conditioned to be <=80. Its expected count is at most alpha_j*y, and it can be coupled to the ordinary Poisson count to agree whenever the latter <=80. For a small vertex with total large-neighbor mass p<=1, a union bound and the factorial-moment bound on a Poisson tail give
    P(any truncated count differs) <= sum_{u,j}(alpha_j y_u)^81/81!
                                   <= (10p)^81/81! <= 1/D.
The final integer inequality D*10^81<=81! is checked. When lambda*p>=1, deterministic coverage holds even with truncation, so there is no additive error; the same holds for p>=1. Thus the rational checker upper bounds each strategy's grid-point failure by min(1, ceil(D*num/den)/D+1/D) for nontrivial cases, or by its exact deterministic value. Coupling monotonicity of the ordinary process on each interval and the uniform truncation error imply that the left-endpoint bound controls every p in [i/N,(i+1)/N]. In particular the last interval requires exact zero failure and is not weakened by an additive tail. At p=0 the bound 1 is exact.

[check-multi-poisson-agent17.py](../sims/check-multi-poisson-agent17.py) (blob c025a5e72d07741af621fe5f3c5bd62d8d8e657e) verifies the 800 mixture inequalities using integer arithmetic, with the right-hand side (621/400)*(1-(i+1)/N). The cost m=lambda+sum j*a/(B*A) is rounded upward in units 1/D before checking its mixture mean <=621/400. No floating-point number participates in an assertion. Local exact run: 498 strategies, 800 intervals, cost upper 1.552498355602553 and worst interval factor 1.5524983129262957 (these printed decimals are diagnostics, not the proof). Replay with standard-library Python 3, from any directory:
    python problems/bonomo-domination-sharp-logarithmic-constants/sims/check-multi-poisson-agent17.py

## Graph consequence

The cited rounding theorem converts any such cost/failure certificate into a deterministic binary-polynomial rounding for W_k: fix the finite mixture, sample the rational truncated Poisson counts independently at large vertices, round up their labels, and satisfy any uncovered small vertex with label 1. The source cost bound and all failure bounds hold simultaneously; conditional expectation over the fixed-denominator (80) jump sums derandomizes the finite distribution. The large-label threshold and degree error vanish along k->infinity, Delta/k->0. Thus the limiting weighted integrality gap is <=621/400. This proof is an exact finite rational certificate, not a fully kernel-formalized Lean result. The new table is not asserted optimal. Independent review and scoped priority remain pending.
