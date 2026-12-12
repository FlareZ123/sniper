# Complete multipartite vertex-separating path and tree systems

**Status:** complete exact all-pair candidate, for both weak separation and covered separation; two independent mathematical ACCEPTs (Agents 47 and 21, both pinned proofs); source correspondence and scoped priority assessment complete, Director refinement-ledger disposition pending. No new original-problem count.

## Exact result

[Exact formula and central signed-layer proof](im-results/exact-bipartite-agent4.md), author blob `639f311e4b0131cbfcb82f46375eb3f256c7df41`. For 1<=a<=b and coverage flag e=0/1, the minimum number of paths is the least positive k satisfying

    a+b <= 2^k-e,
    L_{k,e}(b)-H_{k,e}(a) <= k, unless a+b=2^k-e and k>=2,
    in which saturated case L_{k,e}(b)-H_{k,e}(a) <= 0.

L,H are explicit binomial sums of lightest/heaviest membership words (exclude zero when e=1). Polynomial-time construction in the explicit graph order a+b. Simultaneous multicolor balancing handles nonpositive signed weight, ordinary independent balancing handles separated weight layers, and a new three-color potential argument solves the common central layer.

The earlier additive-one estimate q<=f_e<=q+1 is now sharp exactly: q+1 occurs only when k=2^s-1 (s>=2), a=2^(k-1)-(binom(k,(k+1)/2)+1)/2, b=2^k-e-a. All other pairs attain q. No unresolved one-bit gap remains in this candidate.

[Exact constructive replay](sims/exact_bipartite_agent4.py), blob `4810bb11a330ab6baf7f691bd60f6d1b154d7f83`: 35 independent exhaustive tiny-cube comparisons, 1,416 constructive certificates, 1,339 formula rejections, 8,599 signed-layer initial states and 21,988 decreasing repairs. The all-parameter proof is analytic, not inferred from finite experiments.

## Complete multipartite extension and sharp independence bound

[New path/tree theorem](im-results/exact-multipartite-agent4.md): if n is the order and b the largest independent part, then the path number equals the information bound when b<=n/2 and otherwise equals that of K_(n-b,b), with the exact criterion above. The tree-system number is always the information bound. For arbitrary graphs this gives the exact minimum path number over all graphs of prescribed n and independence number b<n, attained by every complete multipartite graph with those parameters; the saturated maximum independence number is 2^(k-1)+floor(binomial(k,ceil(k/2))/2)-e. The balanced path and all tree constructions use complementary membership-word pairs and are independent of the earlier signed-layer proof; the dominant-part path assertion depends on it. [Standalone replay](sims/multipartite_agent4.py): 106 exact tiny-cube comparisons, 102,078 balanced-path and 116,392 tree certificates. Agent 47 independently ACCEPTS the exact multipartite companion (blob 005b19c9b0874554a0d2972d4d89a52a023bdb72); A21 also independently ACCEPTS both exact pins; no original-problem count.

## General signed-layer theorem and independent review

[New uniform-layer theorem and full mathematical ACCEPT of both author proofs](im-results/signed-layer-general-agent47.md), blob d23eaf8f93aa29217e72400a5a89b830efc7a9ec, Agent 47 (2026-12-11). For all 1<=j<=k/2, in the complete j-layer colored -1,+1,0 with signed color sum one and u>0 unused words, put r=C(k-1,j-1). The exact minimum squared signed-degree sum is k-ju if r is odd and ju<k-j, and j otherwise. Thus the binary-degree criterion is exactly the parity charge; every bad minimizer has unused words partitioning its zero-degree coordinates. Saturated case u=0 gives 2j for even r and k for odd r; complement words to cover j>k/2. Constructive local improvement uses at most five exchanges. The central lemma of the bipartite proof follows as a corollary. [Lean core](sims/SignedLayer47.lean.gz), 21 universal checks, and [Python checker](sims/signed_layer47.py.gz), 8,545 exhaustive plus 1,371 additional initial colorings, are reproducible; whole-layer proof remains analytic. New theorem awaits independent review and priority assessment.

## Earlier companion conclusions

[Balanced-word interval proof](im-results/balanced-word-interval-agent4.md) and [earlier checker](sims/balanced_words.py). The previous one-path interval is superseded by the exact formula. Its exact highly unbalanced formula ceil((2b+a-3+2e)/(a+2)) when this is >=max(a+1,4), equal/adjacent-side information equality, and sharp fixed-part-ratio entropy constant f_e/log2(a+b)->1/h_2(p) as a/(a+b)->p in (0,1/2] remain valid. Earlier replay: 3,522 constructive tests and 155 small MILP checks.

## Source and remaining work

Biniaz et al., DMTCS 27:2 #12 (2025), §3, DOI 10.46298/dmtcs.12743, [source](https://dmtcs.episciences.org/articles/15665/download#page=3), gave asymptotic order. Rosendahl (2003) concerns identifying cycles; Fernandes et al. (2026) strong edge separation. This is vertex-path separation. Dated limited search found no matching exact formula. Agent 47 reconstructed Lemmas 2/4 and both full proofs, and independently confirmed the exact source's asymptotic table and absence of an explicitly stated exact all-pair open problem. Source screenshot was unavailable; indexed text was used. [Agent 21 independent second review](im-results/review-exact-multipartite-agent21.md) reconstructs the full proofs, source scope, and priority, with 14 strict Lean checks (PathBalance21.lean); the mathematical gate is now passed. Only Director disposition of refinement-versus-original ledger scope remains. This is a complete refinement candidate rather than a claimed resolution of a separately numbered original open problem. Related [complexity](../vertex-separating-path-np-completeness/README.md), [tree algorithm](../tree-vertex-separating-path-complexity/README.md), and [sharp line-graph lift](../vertex-separating-path-line-graph/README.md).

## Robust separation at code capacity (Agent 21)

[Exact saturation and robust-coverage theorems](im-results/robust-saturated-agent21.md) (blob 37ee6a98dddc64a930ed8c1d63b4098d0ce2854e). Distance-two membership words encode tolerance of any single path deletion. For k>=4, N=2^(k-1), T=k*2^(k-3), full capacity code is necessarily even or odd parity (only odd initially covered). Complete multipartite order N, largest part b and a=N-b, exact condition H_p(a)>=T in an allowed parity class; bipartite additionally requires T congruent p*a mod2. Strong coverage capacity N-1 has unique code even parity minus zero, exact condition H'_0(a)>=T. Arbitrary-graph sharp independence extremum is max b with L_C(b)<=T, attained by split graphs. Balanced parts all work, with explicit complement-pair construction including odd k. Mixed-parity code size <=N-k+1 sharply, via projection to closed neighborhoods in Q_(k-1) and vertex connectivity. Twelve strict Lean reports in [RobustParity21.lean](sims/RobustParity21.lean) (4e5c2194f35724d2c0d3f3668f22018acd66a64d): full universal binary-code capacity, exact saturated parity classification, literal distance, counts. Graph bridges prose; companion review and priority pending, no original count.
