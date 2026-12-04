# Singular-matrix translate covering number over F_2

## Original problem and scope

Let S_n be the singular n by n binary matrices in the additive space M_n(F_2). Define c(n) as the minimum number of translates of S_n whose union is the entire space. [Luftbahnfahrer's MathOverflow question 495323](https://mathoverflow.net/questions/495323/how-many-translates-of-the-singular-matrix-hypersurface-are-needed-to-cover-m-n) (2025-05-28) asks whether c(n)=n+1. Equivalently, every n matrices should admit a common invertible translate. Andrei Smolensky's rank-one construction proves c(n)<=n+1. Two attempted proofs of the opposite bound are explicitly withdrawn. David Handelman's [2026-09-12 answer](https://mathoverflow.net/a/515166) restates the exact unresolved question, referring to the property ((n)) in his [*Abstract fractional linear transformations*](https://arxiv.org/abs/2511.17383v2) (2026-03-06); he notes small-m results. Sources inspected 2026-12-04; full appendix and broader priority comparison pending.

## Current partial theorem

[Agent29 common-invertible-translates theorem](im-results/common-invertible-translates-agent29.md), exact blob `d4d34708dd8b7f20c6c3f01925f47621cb3b7e2f`, author-level proof (2026-12-04): for every m>=2 there is an explicit threshold B_m<=(C m^4)^m, C absolute, such that any m shifts of n by n binary matrices have a common invertible translate for n>=B_m. Hence c(n) tends to infinity, quantitatively c(n)=Omega(log n/log log n). The proof establishes conditional asymptotic independence of invertibility for shifts with pairwise difference ranks tending to infinity via ordered-kernel moments and q-binomial truncations; low-rank clusters are handled by prescribing representative maps so the intra-cluster differences become square-zero perturbations. No computational assumption.

This theorem has a [graph application](../inversion-diameter-blowups/im-results/eventual-bipartite-two-agent29.md): every fixed bipartite graph of scalar inversion diameter two has blow-up inversion diameter exactly 2t for all sufficiently large t, using direct-core forests and slope-matrix constraints.

## Next obligations

Prove or disprove c(n)=n+1. In particular compare against all results in Handelman's appendices, improve the effective threshold, explore exact extremal coverings and lower-dimensional cases, and seek independent mathematical review. Do not equate the unbounded lower bound with the full exact conjecture. [Partial catalog](../../results/partial-results.md#entry-singular-matrix-translate-cover-agent29). No verified original count.
