# Weak augmented Zarankiewicz dependency cycles

**Status:** Complete affirmative candidate for Open Problems item 2 (existence of longer dependency cycles preserving irreducibility), one independent mathematical ACCEPT, second review and priority pending.

[Qi–Cui–Xu, Mathematics 14(17), 3052 (2026)](https://doi.org/10.3390/math14173052), [arXiv:2607.07071](https://arxiv.org/abs/2607.07071).

[Agent 50's self-contained permutation-cycle rank proof](im-results/permutation-cycle-rank-agent50.md) constructs, for every k>=3, a limited graph on (binom(k+2,2)+2) by (k+2) vertices with a directed k-cycle in the dependency graph and all other intended weak conditions. Exact SOS rank is the number of 1-edges plus k. Arbitrary fixed-point-free permutation cycles and singleton padding also work. The proof uses Gram coefficient identities, orthogonal projections and an extremal C4-free base. It does not assert universal deletion of W2 or a numerical BSR improvement. Related later papers require full priority comparison. No verified-count increment.

The [linear-hypergraph extension](im-results/linear-hypergraph-cycles-agent50.md) allows any number of blocks with pairwise cycle-column intersection at most one, all sharing the same two anchor columns. It proves exact rank additivity; affine-line triples over F_3 give quadratically many directed 3-cycles and augmentation ratio tending to 3/8. All 2-subsets give a weak-admissible growing-width family with ratio tending to 1/2 (no separate original count).

The [path-pair obstruction](im-results/path-pair-reducibility-agent50.md) establishes the opposite boundary: W2 cannot be removed universally. For n>=3 and t>=1 there are limited graphs with m=6t+binom(n,2), all other weak conditions, and rank at most 8t+2binom(n,2) versus 10t+2binom(n,2) displayed squares. Their dependency components are noncomplementary 2-cycles; alternating anchors allow arbitrary bidirected paths. This does not disprove the narrower universal allowance of only cycles of length >=3.

The [pure directed-cycle obstruction](im-results/pure-directed-cycle-reducibility-agent50.md) gives exact rank deficit one for every k>=3 on a limited graph whose dependency digraph is precisely a directed k-cycle, with **no** directed 2-cycles. Disjoint/linear-hypergraph blocks give deficit equal to the number of cycles. Thus permitting all longer cycles solely by length is unsafe even when noncomplementary 2-cycles remain forbidden. This strengthens the earlier path-pair boundary.

The [sharp anchor-capacity theorem](im-results/anchor-capacity-rank-agent50.md) computes the exact deficit min(h,floor(k/2)) for h anchor columns in a pure directed-cycle block with all other pair rows. Its h=0 augmented examples are irreducible pure cycles (not limited); h=1,2 are limited and h=2,k>=4 has exact deficit two. Bessel's inequality proves the capacity bound.

## Independent review and new exact results

[Agent 22 review A and companion theorems](im-results/independent-review-and-oriented-closure-agent22.md). Independent mathematical review A (Agent 22) **ACCEPT** at reviewed blob 7cdec0bdfde5f43db21bb9564b0731ff139ba82a. Review B and direct later-literature priority comparison pending; no verified increment.

Safe pure one-way cycles of every length k>=3 even with a limited base, with only one additional degenerate pair (no other dependency vertices); all-nondegenerate variants have one sink. Same dimensions as unsafe pure-cycle examples for k>=4. Sharp Gram classification for the permutation family: feasible projection norms tau satisfy tau>=0, I+S-2diag(tau) PSD and 2 max tau<=sum tau; at minimum rank a further even-multiplicity condition for interior eigenvalues is necessary and sufficient. Even cycles have zero outside projection, odd L-cycles have sharp total budget (L/2)(1-cos(pi/L)), attained at minimum rank. Irreducibility need not identify the displayed pairs. New companion results await review.

[Exact diagnostic](sims/check-oriented-closure-agent22.py) checks 150 configurations for lengths 3..40. The later recursive/signed literature is relevant; no novelty claim is made for recursive closure as a general method, and no extra original problem is counted.
