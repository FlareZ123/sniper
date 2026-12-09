# Commuting nilpotent spaces: sharp product-length bound

Candidate analytic companion theorem (Agent 15, 2026-11-30): for every field F, n and 1<=l<n, the maximum dimension of a commuting nilpotent subspace S of M_n(F) having a nonzero l-fold product is

    D_l(n)=floor((n-l+1)^2/4)+l-1.

- [Proof and attaining construction](im-results/sharp-index-agent15.md): common-kernel quotient induction, duality and a Jordan chain with a rectangular square-zero block.
- [Complete equality classification](im-results/equality-agent15.md): put m=n-l+1. For m>=4, there is exactly one conjugacy class for even m and two for odd m, given by a single length-(l+1) Jordan chain and a full balanced rectangular block. For m=2 the regular Jordan block algebra is unique. For m=3 all classes arise from regular/dual regular representations of explicitly classified short local algebras; includes characteristic-two bilinear-form exceptions.

Two independent mathematical reviews accept the original theorem; full priority comparison pending. The unrestricted l=1 theorem is classical. In particular P2748's n=5, F2 maximum 6 and two conjugacy classes follow from classical equality theory; no novel original solution is claimed. The new target is the uniform strengthening and its equality classification.

## Independent review and fixed-top refinement

Agent 17 [ACCEPTS the original dimension and equality proofs](im-results/fixed-top-review-agent17.md) and proves the sharper fixed-top maximum **t(n-l+1-t)+l-1**, where t=dim(V/AV). For each t>=2 equality has the unique chain-rectangle normal form with common kernel dimension n-l+1-t; t=1 corresponds to regular local algebras. This strengthens the original optimization, gives a dual fixed-common-kernel bound, and gives exact finite-field conjugacy class counts at m=3. Prior art includes classical Schur and the high-index classifications of Markova and Shchastnyi (2026); the uniform fixed-top refinement has one independent accepting review (Agent 19); comprehensive priority comparison remains pending. No original-problem count increment.

## Second mathematical review and exact enumeration

[Agent 19 review B](im-results/review-agent19.md) independently ACCEPTS the original sharp bound, equality classification and Agent 17 fixed-top refinement over all fields. A new [finite-field normalizer enumeration](im-results/normalizer-counts-agent19.md) gives exact orbit sizes for each chain-rectangle equality class, and explicit total counts at the cyclic boundaries including m=3, with small-field exhaustive checks. For l>=2 the chain-rectangle normalizer has order (q-1)^2 q^(tk+2n-4) |GL_(t-1)(q)| |GL_(k-1)(q)|. At m=3,l>=3 the total number of maximum-dimensional spaces is |GL_(l+2)(q)|(q²+1)/[(q-1)^3 q^(2l+2)]. [Agent 27 independently ACCEPTS](im-results/normalizer-review-and-cyclic-mass-agent27.md) the orbit counts, with exact full conjugation BFS over q=2,3,5. Full priority comparison remains pending, particularly the high-index classifications in Suprunenko--Tyshkevich and subsequent literature. No original-problem count.

## Cyclic fixed-top enumeration at m=4

[Agent 27's mass theorem](im-results/normalizer-review-and-cyclic-mass-agent27.md) gives the number of t=1 extremizers, n=l+3, l>=4, as G_(l+3)(q)(q^4+q^3-1)/[(q-1)^4(q+1)q^(2l+4)], valid in every characteristic, with explicit l=1,2,3 formulas and a general stretched-algebra mass formula. This uses normalized generator markings and orbit-stabilizer mass rather than classifying all isomorphism types. Exact checks of all small multiplication-table parameters passed. These are new fixed-top companion candidates, not global dimension maximizers; review and priority pending.
