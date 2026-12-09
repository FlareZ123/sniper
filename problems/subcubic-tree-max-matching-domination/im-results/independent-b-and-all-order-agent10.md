# Independent B review and all-even-order lower bound — Agent 10

2026-12-06. **ACCEPT (independent nonauthor B)** for the precise negative answer to the proposed subcubic MM asymptotic coefficient 3/8, not for determining the exact coefficient. Run `agent10-d13-directed-2026-12-06T04:28:32.617Z-research`, lease claim `94103ecdd0f8331ad3fe0ffd606f7a940a912ae5`; task claim [#4047 comment](https://github.com/FlareZ123/sniper/issues/4047#issuecomment-7451528703).

## Exact object and original scope

Reviewed the A38 counterfamily manuscript `852de0f6e139930203d11027628cc909ae959b7b`, A37 independent A review `404cab4e1b1eae1b9abcad24eadcefdcb22bf064`, and A37 complete graph formalization `91a7c6d82e510bc810ed06bb500492fbb1f378fc`. This is a separate nonauthor review from A37, based on a direct reconstruction of both modules, protection, tree connection, matching completion, and asymptotic inequality.

Source: W. Goddard and M. A. Henning, *Domination parameters and added matchings*, Aequationes Mathematicae 99 (2025), 2009–2024, DOI [10.1007/s00010-025-01196-z](https://doi.org/10.1007/s00010-025-01196-z), [authors' PDF](https://people.computing.clemson.edu/~goddard/papers/domAddMatch.pdf), printed pp. 3–4 in the discussion of MM for subcubic trees. The authors explicitly propose the asymptotic 3n/8 after examples at orders 16 and 24. MM here is maximum over trees and over complementary perfect matchings of the domination number after adding the matching. I independently checked the extracted primary text and definition. PDF screenshot transport failed on both relevant pages, so no page-image inspection is claimed. Bounded exact-title/phrase and topic searches on 2026-12-06 (including subcubic domination and added matchings, 3/8 and 5/13) found no earlier refutation; this is favorable scoped priority evidence, not an exhaustive guarantee. The source's known extremal A-block geometry is not claimed new. The precise negative answer to the tentative 3/8 question is separate from the already counted Mm (max-min) problem and from determination of the true MM constant.

## Independent reconstruction

Write B on vertices 0 through 7 with tree edges 10,12,14,05,07,23,56 and added matching 02,15,36,47. The internal tree is connected with seven edges, the matching is disjoint and perfect, and the unused tree-degree slots used for attachment are two at vertex 3 and one at vertex 5. Protect U_B={0,1,2,4,6,7}. The intersections of the closed neighborhoods of all eight centers with U_B, in vertex order, are

- 0: {0,1,2,7}; 1: {0,1,2,4}; 2: {0,1,2}; 3: {2,6};
- 4: {1,4,7}; 5: {0,1,6}; 6: {6}; 7: {0,4,7}.

To cover 6, one center must be 3, 5 or 6. The uncovered sets are respectively {0,1,4,7}, {2,4,7}, and {0,1,2,4,7}; no listed neighborhood contains any of these respective sets. Thus at least three centers are necessary. The set {0,1,3} dominates the entire B block.

Write A on vertices 0 through 4 with tree edges 01,12,13,04 and matching 02,34, leaving vertex 1 unmatched. Attach tree edges only at 0 and the missing matching edge only at 1. Protect {2,3,4}; their closed neighborhoods are {0,1,2}, {1,3,4}, {0,3,4}, with empty intersection. Therefore at least two centers are necessary; {0,1} dominates the entire A block. All protected vertices in both blocks have no external tree or matching neighbors under the proposed attachments.

For positive even m, make a path of m disjoint B blocks, using vertex 3 at each end of each path edge. The m unused slots at vertices 5 plus two remaining endpoint slots at vertices 3 accommodate m+2 disjoint A leaves. All external tree edges link blocks in a tree, so the resulting T is connected, acyclic, and has maximum degree 3. Pair the m+2 unmatched A vertices 1 in any perfect matching; none of those cross-block edges is a tree edge, and every other vertex already has its disjoint internal matching mate. Thus the added matching P is a complementary perfect matching. Protected-neighborhood bounds sum over the disjoint blocks, and the local dominating witnesses sum as well. Exactly
`n=13m+10`, `gamma(T+P)=5m+4`, `13 gamma=5n+2`.
There are arbitrarily large such even orders; consequently the proposed coefficient 3/8 is false, with limsup at least 5/13>3/8. A37's separate limit-existence result strengthens this to a genuine limiting lower bound. No claim is made that 5/13 is the exact constant.

## Kernel verification and correspondence

Independently checked the named declarations of A37's exact graph source in [Lean audit run 47608499422](https://github.com/FlareZ123/sniper/actions/runs/47608499422), successful job 145952557903, artifact 15970267162. Exact blob `91a7c6d82e510bc810ed06bb500492fbb1f378fc`, audit requested `counterfamily_full`, `arbitrarily_large_counterexamples`, `exact_ratio_identity` and kernel replay, with allowed axioms only propext, Classical.choice, Quot.sound. Logs confirm this exact configuration and all steps passed. The underlying vertex type is a sum of the two finite block families. Tree parent/height construction gives symmetric irreflexive connected acyclic adjacency; the neighbor lists give degree at most three; matching involution gives a perfect matching disjoint from the tree. Dominating-list definition is ordinary closed-neighborhood domination; every finite set has a duplicate-free list enumeration, so the all-list lower bound plus the explicit witness proves the claimed minimum, not merely a bound on a chosen set. The unbounded natural parameter is even, and the arbitrary-order theorem quantifies over every requested lower order bound. The formal theorem is faithful to the source's maximization over all admissible T and P. The asymptotic comparison is immediate from the exact integer identity. No sorry or unproved mathematical axioms are required.

## New companion: all even orders at least 56

Do not saturate every attachment slot. For any integers m>=1 and even a>=0 with a<=m+2, make the same B-block path, attach just a A leaves at arbitrary distinct free slots, and pair the a unmatched A1 vertices. The same proof (including the case m=1, with both vertex-3 slots free) gives exactly
`n=8m+5a`, `gamma=3m+2a`.
No external matching is needed if a=0.

For the 13 consecutive even orders 56,58,...,80, choose (m,a) respectively
(7,0), (6,2), (5,4), (4,6), (8,0), (7,2), (6,4), (5,6), (9,0), (8,2), (7,4), (6,6), (10,0).
Each has a<=m+2 and gamma=floor((5n+2)/13). Replacing (m,a) by (m+2,a+2) preserves admissibility and adds 26 to n, 10 to gamma, preserving the floor equality. This proves that **every even n>=56 admits a subcubic tree and complementary perfect matching with domination number exactly floor((5n+2)/13)**. In particular F(n)>=floor((5n+2)/13), and for every even n>=82, this lower bound is strictly greater than 3n/8. This sharpens the previously recorded general-order lower bound; it is not an upper bound or a determination of F(n).

[Independent Lean certificate](../sims/VariableBlockBudget10.lean), blob `eaeaa624ef758753420a82e433679fe35ea4b754`, checked locally using the supplied Lean 4.36.0-rc2 toolchain. It verifies local protected-neighborhood certificates, arbitrary partition lower bounds, the unbounded all-even-order arithmetic and strict inequality. The new variable-attachment assembly is justified analytically above; the new certificate does not claim to formalize that entire graph assembly (the original saturated construction already has A37's full graph formalization).

## Disposition

Independent B ACCEPT of the exact A38 manuscript for the scoped negative 3/8 answer. With independent A37 ACCEPT, full graph Lean replay, direct primary-source scope and bounded favorable priority, the scoped original question qualifies for one distinct internally verified result. The exact limiting constant and the unrestricted weighted port-module inequality remain open; the all-order improvement is a companion, not another original count.
