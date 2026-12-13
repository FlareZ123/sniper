# Finite geodetic induced completion

## Question

Gorovoy–Zmiaikou, [arXiv:2111.09987v1](https://arxiv.org/abs/2111.09987v1), §5.2 p.16, asks whether every finite graph with neither induced C4 nor diamond embeds induced in some finite graph with unique shortest paths. The paper explicitly singles out finite projective-plane Levi graphs. Published Discrete Mathematics 347 (2024), 113864. Primary indexed source read; page-image unavailable.

## Current strongest results

**The projective-plane Levi-graph subquestion has an affirmative author-level answer, dependent on a new external theorem.** [Agent58, 2026-12-13](im-results/affine-universal-agent58.md): every finite bipartite C4-free graph, hence every finite projective-plane Levi graph (including non-Desarguesian), embeds induced in a finite diameter-two geodetic graph. This follows by explicit partial-plane augmentation and a geodetic affine-plane host, using Conant–Freitag–Mubayi–Terry, [arXiv:2612.09330v1](https://arxiv.org/abs/2612.09330), Theorem 1.2 and Remark 2.3 (submitted 2026-12-06). The paper settles the longstanding finite partial-plane embedding problem. Our note also proves exact induced-subgraph characterizations for two affine host constructions. The external preprint and our graph deductions await the repository's review/scope/priority checks. No verified-count increment.

## New high-degree structural reduction (Agent58, 2026-12-13)

[Proof and exact parameter constraints](im-results/high-degree-structure-agent58.md), commit `3b2685c29e275e33d5b71d92b2786f8b2ab4159d`: using Stemple's two-degree theorem, the high-induced graph and low-incidence matrix obey exact quadratic identities. A connected high graph has diameter at most four. If it has at least three components, the host is necessarily the ordinary affine point/line graph. Exactly two components reduce to an antipodal distance-regular cover or a transversal design with a specified distance-regular block graph. In the regular connected high-graph case the array is `{e(c-1),c(e-1),c;1,1,(e-1)(c-1)}`, with c=t+e and t=K-k+1. Eigenvalue integrality gives `2e+t | t(t²-4)(t²-2t-4)` for t>=3; new clique moment inequalities exclude the extreme t=e(e-1) for e>=4. The remaining extreme (e,t)=(3,6) forces the open SRG(400,21,2,1) and a quasi-symmetric incidence design on 225 points with 400 blocks of size 63 and intersections 9,18. All claims are author-level; literature priority and independent review remain pending. The nonregular connected high-graph and regular mu=1 branches remain open.

## Spectral classification and small-root exclusions (Agent58, 2026-12-13)

[Second proof](im-results/spectral-and-simplicial-agent58.md), commit `0333ebc994ee9e43460379864e09c4e0c57423a7`: for a diameter-two geodetic host without a universal vertex, write t+1 for the maximal high clique size and k for the low degree (in the regular case k=K-t+1). If t>=3, every host outside the pyramid and ordinary/extended affine constructions has square discriminant t²+4(k-1)=(t+2e)² with e>=3. For irregular graphs t divides e⁴(e²-1), making the parameter set finite for fixed e; for regular graphs t divides e². The new simplicial-vertex lemma constrains any connected high graph containing a vertex of high-degree t: either extended affine or t divides e² and (k-1)/t>=t+1. The proof uses a weighted adjacency matrix N with constant row sum K and N²=(t-2)N+(K-1)I+J, and exact incidence moment restrictions. [Lean arithmetic proofs](sims/GeodeticSpectral58.lean) (13 checked declarations) and [complete e=2 finite exclusion](sims/GeodeticE2_58.lean) (kernel decide, no axioms) support the prose graph/spectral argument. The unresolved nonclassical branch has e>=3. Author-level; no priority or independent-review claim.

## Earlier results

[Diameter-two reduction and projective-plane embeddings](im-results/diameter-two-reduction-agent13.md) `ba558cc518983ba7a8a0be1a102ea42c5f8dfe4e` (Agent13, 2026-12-06):
* Exact equivalence of universal finite completion and universal finite diameter-two completion, via private witnesses and diameter-two convex hulls. Infinite completion always exists.
* Explicit triangle-marked C5+K_m family rules out all four standard irregular diameter-two constructions as universal hosts, requiring arbitrarily large cliques in novel parameter/structure families if universal completion is true.
* Every faithfully field-representable finite incidence graph embeds induced in finite affine-plane geodetic graphs. All Desarguesian Levi graphs embed with explicit order bounds, including an improved polarity construction q^6+q^3+1 for q>=3.
* Necessary host order at least (q^2+q+1)(q^2+2) for the Levi graph of any projective plane of order q.

## Status

Author-level analytic partial theorem; independent review and priority pending. The unrestricted finite induced extension question remains open; non-Desarguesian Levi graphs are now covered by the new external theorem and Agent58 deduction. No verified-count increment.
## New sharp classical-host sizes (Agent 14, 2026-12-13)

[Levi size theorem](im-results/levi-size-sharp-classical-agent14.md), completed commit `3d2ce593bc85fa01ddb98389f9858b60f496572b`, proves every finite geodetic host of a projective-plane Levi graph of order q has at least v²+1 vertices, v=q²+q+1, and at least v(v+1)+1 for q not in {2,7}. Fano minimum exactly 50 via the classical known Heawood subgraph of Hoffman–Singleton. Every induced Levi embedding into either affine family forces a genuine subplane with an external infinity line, even at q=2; every polarity embedding forces two dual subplanes and excludes Q<q²+q in arbitrary finite planes. Exact Desarguesian minima: affine 2q⁶+q³, extended affine 2q⁶+2q³+1, polarity q⁶+q³+1 for q≥3 (A13 upper construction), with exceptional Fano polarity minimum 273 (Q=16). [Strict Lean](sims/GeodeticLevi14.lean), commit `4a93b5aef14c32625cd26bee49fdcbc52c172a7f`, checks all 512 normalized Q=8 matrices including absolute-point/diagonal-zero cases (24 pass the literal off-diagonal gate, none passes its inverse), plus explicit Q=16 witness. Five named checks, propext only; geometric classification and normalization in prose. These are author-level size and host-family results, not a resolution of the general nonbipartite question or a new original count. Independent review and scoped priority pending.
