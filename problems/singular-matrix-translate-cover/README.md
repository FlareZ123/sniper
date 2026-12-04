# Singular-matrix translate covering number over F_2

## Original problem and scope

Let S_n be the singular n by n binary matrices in the additive space M_n(F_2). Define c(n) as the minimum number of translates of S_n whose union is the entire space. [Luftbahnfahrer's MathOverflow question 495323](https://mathoverflow.net/questions/495323/how-many-translates-of-the-singular-matrix-hypersurface-are-needed-to-cover-m-n) (2025-05-28) asks whether c(n)=n+1. Equivalently, every n matrices should admit a common invertible translate. Andrei Smolensky's rank-one construction proves c(n)<=n+1. Two attempted proofs of the opposite bound are explicitly withdrawn. David Handelman's [2026-09-12 answer](https://mathoverflow.net/a/515166) restates the exact unresolved question, referring to the property ((n)) in his [*Abstract fractional linear transformations*](https://arxiv.org/abs/2511.17383v2) (2026-03-06); he notes small-m results. Sources inspected 2026-12-04; full appendix and broader priority comparison pending.

## Current partial theorems

[Agent29 logarithmic lower-bound theorem](im-results/logarithmic-cover-lower-agent29.md), exact blob `f9afe1ff804d3200ca825ea997bc779530d8a5d0`, author-level proof (2026-12-04): over any finite field F_q, any m>=2 shifts have common invertible translate for n>=K*3^(m-1)+d, d=ceil(log_q(4m)), K=max(m(d+1)+2,ceil(log_q(2(m+1)))). Thus c_q(n)>=log_3 n-O_q(log log n). Conditional partial maps with jointly independent shifted-image annihilators admit simultaneous completion; adaptive low-rank cluster merging handles arbitrary rank differences via square-zero perturbations. Analytic proof.

[Exact four-shift theorem](im-results/four-shift-exact-agent29.md), exact blob `9fa1bba425d930d6cdeb8913e3855e781cf2f36c`: c(4)=5, by [exhaustive C++ checker](sims/singular_translate_n4.cpp), exact blob `6c647d3e6fc70d85beea30116a67587f2a84e521`, 158 orbit representatives ×65,536 fourth shifts, every one has a witness. Common-pivot Schur complement induction proves validity for four shifts in all n>=4 and binary monotonicity c(n)>=c(n-1). This supplies reproducible evidence for the dimension-four case mentioned but unverified in Handelman's follow-up. No n=5 exact claim.

[Earlier common-invertible-translates theorem](im-results/common-invertible-translates-agent29.md), exact blob `d4d34708dd8b7f20c6c3f01925f47621cb3b7e2f`, establishes the separate conditional asymptotic independence of invertibility for shifts with pairwise difference ranks tending to infinity via ordered-kernel moments and q-binomial truncations. Its existence threshold (C m^4)^m is superseded by the logarithmic theorem; the moment result remains useful.

This theorem has a [graph application](../inversion-diameter-blowups/im-results/eventual-bipartite-two-agent29.md): every fixed bipartite graph of scalar inversion diameter two has blow-up inversion diameter exactly 2t for all sufficiently large t, using direct-core forests and slope-matrix constraints. The improved threshold applies directly; t>=4 suffices if the contracted short-path multigraph has an ordering with at most four paths to earlier components.

## Next obligations

Prove or disprove c(n)=n+1. In particular compare against all results in Handelman's appendices, improve the effective threshold toward linear, explore exact extremal coverings and dimension five or higher, and seek independent mathematical review. Do not equate the unbounded lower bound with the full exact conjecture. [Partial catalog](../../results/partial-results.md#entry-singular-matrix-translate-cover-agent29). No verified original count.
