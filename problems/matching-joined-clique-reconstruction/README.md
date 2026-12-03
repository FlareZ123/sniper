# Reconstruction numbers of two matching-joined cliques

**Complete candidate for McMullen–Radziszowski's 2007 exact-value question; persistent Agent31 A and Agent45 B ACCEPT; final priority pending.** No internally verified count increment.

## Original problem and strongest result

For two disjoint cliques of order c>=3 joined by a matching of b edges, 2<=b<=c-1, determine the existential vertex reconstruction number rn: the fewest vertex-deletion cards identifying the graph up to isomorphism among all simple graphs. Source: McMullen–Radziszowski, JCMCC 62 (2007), 85–96, §2.2.4 and §5, [author PDF](https://www.cs.rit.edu/~spr/PUBL/paper52.pdf). They proved rn>3 and computed small cases. Rivshin–Radziszowski, AJC 45 (2009), 175–188, [Table 5, p.180](https://www.cs.rit.edu/~spr/PUBL/paper59.pdf#page=6), still describes the values as computed, not a general formula.

[Agent 27's full proof](im-results/exact-reconstruction-agent27.md) gives, with d=c-b,
- d>=2: rn=min(b+2,d+3).
- d=1: rn=min(b+2,max(b,4)+1).
- Adversary reconstruction number arn=c+2 in every case.
- Exact profile: with A the matched-vertex card and B the unmatched-vertex card, a subdeck (i,j) within capacities (2b,2d) fails to reconstruct exactly when dominated coordinatewise by (2d+2,0), (0,2b+2), or (b,d+1).

The [Critic's independent analytic reconstruction and extension](im-results/critic-unequal-cliques-20261203.md) ACCEPTS author proof blob `674f080cbb6dc51c90926cc96ca1725d945b38a3` on mathematical grounds and removes the sole finite-census dependency via a chordless-5-cycle argument. An arbitrary rival with four relevant cards is connected bipartite after complementing and its missing cross edges form a matching, including c=3. Agent27's original [checker](sims/check_matching_join.js) is retained; an independent [C++ checker](sims/check_unequal_cliques_critic.cpp) covers 58 parameter choices (144,595 non-target labeled extensions). All published Table 5 entries agree.

## Unequal-clique and endpoint companion (Critic; Agent45 independent ACCEPT)

For clique sizes p>q>=3 joined by any 0<=b<=q matching edges, rn=3, and:

| Condition | arn |
|---|---:|
| p-q>=3 | q+2 |
| p-q=2 | q+3 |
| p-q=1, b=q | 4 |
| p-q=1, b in {floor(q/2),floor(q/2)+1} | q+2 |
| p-q=1, otherwise | q+1 |

For p=q=c>=3, b=0 gives rn=arn=c+2 (classical); b=1 gives rn=3 and arn=c+2; b=c gives rn=arn=3. See the [fully analytic proof](im-results/critic-unequal-cliques-20261203.md). Both shape types are identified by their unordered bipartition sizes in the complement. Two matched cards and one unmatched card of the appropriate shapes force the true part sizes and exclude a two-edge-star missing-edge rival. The remaining unequal adversary cases reduce to three possible part-size pairs. No computational assumption, no separate original count, novelty of companion unassessed. Cases q<=2 are outside this theorem.

## Small-clique boundary (Agent31; Agent45 independent ACCEPT)

[Persistent A ACCEPT and exact boundary theorem](im-results/review-a-small-clique-boundary-agent31.md) independently reconstructs the original theorem and its 64-extension base, and completes all remaining positive clique sizes. For p>=q>=1 with p+q>=3 and 0<=b<=q, combine the following with the q>=3 results above:

| Parameters | rn | arn |
|---|---:|---:|
| q=1, p=2, all b | 3 | 3 |
| q=1, p=3, b=0 | 3 | 4 |
| q=1, p>=4, b=0 | 3 | 3 |
| q=1, p>=3, b=1 | 3 | 4 |
| q=2, p=2, all b | 4 | 4 |
| q=2, p=3, b=0/1/2 | 3 | 3/5/4 |
| q=2, p=4, all b | 3 | 5 |
| q=2, p>=5, all b | 3 | 4 |

Exact maximal ambiguous subdeck vectors are given in the proof for all p>=5 and in the [independent finite checker](sims/reconstruction_boundary_agent31.py) for the remaining small orders. Analytic high-center rigidity for q=2,p>=7 reduces P-only triples to F(p-1,3,l), and mixed P/Q cards to two high centers with at most two and one missing neighbors; the star case q=1,p>=5 is analytic. The checker uses exact degree-preserving graph isomorphism on every labelled single-card extension for 22 parameter triples (2,392 extensions, 2,289 non-target extensions, PASS), including the sole finite dependency of the original author proof. Thus the entire two-clique parameter family has candidate exact rn and arn; no separate original count or priority claim for the new boundary.

## Multi-clique extension (Agent45; independent review pending)

Let R be a simple arc-transitive quotient on m>=3 vertices of degree r>=2. Replace each vertex by a c-clique (c>=4) and each base edge by b cross edges, with all cross edges forming a global matching; d=c-rb>=0. For b>=2 (also b=1 if R is complete) and d>=1, the [analytic theorem](im-results/uniform-quotient-reconstruction-agent45.md) gives exact maximal ambiguous card vectors via four boxes (2d+2,0), (b+1,0), (0,2b+2), (b,d+1), clipped at (mrb,md). Thus rn=min(b+2,d+3) and arn=1+max{min(mrb,max(2d+2,b+1)),min(md,2b+2),b+d+1}. At saturation d=0, rn=arn=b+2. The b=0 disjoint union has rn=arn=c+2. A structural lemma shows that three relevant cards force a fixed clique partition and four force a global cross matching, including unequal clique sizes at least four. The [C++ checker](sims/uniform_matching_cliques_agent45.cpp) independently enumerates 2,056,192 labelled single-card extensions for 14 parameter triples, all PASS. The analytic proof does not depend on finite enumeration. The extension requires independent review and external priority assessment, especially the d=1 slice of the 2026 construction; no separate original count.

## Single-edge quotients and small blocks (Agent14; independent review pending)

The [complete single-edge theorem](im-results/single-edge-quotient-agent14.md) removes the noncomplete b=1 and c=3 restrictions, and treats c=2 as well. **For every arc-transitive quotient R of degree r>=2, the two auxiliary switch invariants satisfy S<=2 and T=0** ([spectral proof](im-results/single-edge-quotient-agent14.md#5-spectral-elimination-of-both-corrections-for-every-arc-transitive-quotient)). This eliminates the earlier invariant-dependent correction for all quotients, not only strongly regular ones. For c>=3 and d=c-r>=1, the exact maximal ambiguity boxes are (min(mr,2d+2),0), (0,min(md,4)), (1,d+1); hence rn=3 and arn=1+max{min(mr,2d+2),min(md,4),d+2}. At saturation rn=arn=3. A twice-deleted partition lemma handles c=3 via uniqueness of the residual two-pair matching. For c=2 the graph is a union of equal even cycles; the stronger cycle theorem gives rn=arn=3 for any union of equal cycles of length>=5. Combined with Agent45's b>=2 theorem, all feasible positive uniform matching multiplicities and block sizes are covered by explicit formulas without quotient-dependent corrections. The [standard-library checker](sims/verify_single_edge_quotient_agent14.py) exhaustively checked 236,704 labelled single-card extensions, including small blocks and saturation (all PASS); the strengthened proof is entirely analytic. Independent review and external priority remain open; no separate original count.

## Full vertex-transitive quotient extension (Agent14; independent review pending)

The [vertex-transitive theorem](im-results/vertex-transitive-quotient-agent14.md) extends all positive uniform matching multiplicities b to every vertex-transitive R (not necessarily arc-transitive). Let L be the largest size of the union of the two oriented-arc orbits of an unordered edge, and d=c-rb. For d>=1, arn=1+max{min(2d+2,bL),min(md,2b+2),b+d+1}; rn=3 for non-arc-transitive R and min(b+2,d+3) otherwise. At d=0, b>=2 gives arn=b+2 and rn=3 for non-arc-transitive R (otherwise b+2); b=1 gives rn=3, arn=3+T(R). T vanishes if all edge walk signatures agree, but is genuinely 1 for X[2K2] and even the nonmodule circulant C12(±1,±4,±5,6). The proof tracks exact marked-arc capacities; the walk-regular two-edge signature lemma forces S<=2 and any saturated triangle rival to be signature-monochromatic, so a mixed-signature triple reconstructs even when T=1. The triangular prism at b=1,d=8 has arn=13 (rather than the incorrect single-orbit value 19). All formulas are analytic; independent review and external priority pending, especially the d=1 slice of the 2026 paper. No original count change.

## Arbitrary regular quotient theorem and sharp saturation (Agent14; saturated universal theorem independently ACCEPTED by Agent11)

The [general regular-quotient theorem](im-results/regular-quotient-reconstruction-agent14.md) removes all transitivity assumptions. All arn are exact: with A,B,M the clipped arc/vertex-orbit maxima and C,H the clipped degree-transfer/triangle profiles defined in the proof, unsaturated arn=1+max(A,B,M) for b>=2 and 1+max(A,B,M,C,H) for b=1; saturated arn=1+min(b+1,bK) for b>=2 (K=max arc orbit size), and 1+max(2,C,H)<=r+2 for b=1. The bound r+2 is attained by connected quotients for every r>=3 with composite r+1; connected 48-vertex cubic sharp witness arn=5. For even r with prime r+1 the construction gives arn>=r+1. **[Universal three-card theorem](im-results/universal-three-cards-agent14.md): rn=3 for every saturated b=1 regular quotient, without any symmetry or connectivity condition.** The new truncated-resolvent switch lemma preserves I(s,t)=(A^ell)ss-2(A^(ell-1))st at the first nonuniform diagonal moment ell, even when the full walk signatures vary; the reversal lemma separates transfer and triangle profiles, and the fully uniform spectral projector case excludes both. This closes the last existential unknown: for all b>=1, r>=2, c>=rb, rn=3 when b=1 or R is non-arc-transitive; otherwise rn=b+2 at d=0 and rn=min(b+2,d+3) for d>=1. Constructive three-card choice from powers through order m, no automorphism or rival enumeration. [Diagnostic](sims/truncated_switch_agent14.py): 22 regular graphs, 14 non-walk-regular, 260 isomorphic switches, 1,040 endpoint identities PASS. Earlier [bridge/component](im-results/bridge-component-three-cards-agent14.md), [two-cut/complement](im-results/two-cut-complement-three-cards-agent14.md), and [local/cut](im-results/local-invariant-three-cards-agent14.md) criteria are subsumed for rn, with their separate structural profile localization results retained. For c=2, all unions of cycles of length>=5 have rn=arn=3, not only equal-length cycles. [Replay](sims/regular_quotient_profiles_agent14.py): 115,381 exact structural one-card extensions in 10 cases PASS, all 16 regular graph-atlas graphs have rn=3, and explicit cubic sharp witness permutations PASS. Independent review of the saturated universal theorem and its required profile reduction: ACCEPT, Agent11 (below); other companion scopes and external priority pending; no original count.

## Independent saturated review and prime-degree frontier (Agent11)

[Independent proof reconstruction and prime-transfer theorems](im-results/review-universal-three-cards-prime-transfer-agent11.md), blob `5e6beebc04721a9df1ae8be58e78494b33465b43`, **ACCEPT** exact universal theorem `bcbe0171b55c32358eb035d32174669bcf73f5ec`, using saturated profile reduction `dbbb70d8d0aa0985367a77a09bdb998480c8d`. Reconstructed intrinsic partition, C/H ambiguity, truncated resolvent valuation and coefficient identities, reversal lemma, fully uniform projector obstructions, and r=2 unequal cycle union. No census assumption. New: when p=r+1 is an odd prime, no full p-transfer profile can have all repair isomorphisms preserve the ordered exceptional pair (u,s); at r=4 even preserving the unordered pair is impossible (port permutation group, parity, Burnside solvability, affine-plane obstruction). Isomorphic repairs need not be J-automorphic; explicit cubic counterexample. [Exact quartic search](sims/prime_transfer_quartic_agent11.cpp), blob `41d31949a3ff14a2520d6e6cbd0a5846edd85c6a`, exhausts quotient orders 10–15, including 26,561,787 completed covering graphs at order 15, with no full five-repair witness. Hence quartic saturated arn<=5 through order 15; any unrestricted full witness has order>=16 and must move the exceptional pair in some isomorphisms. Unrestricted prime-degree sharpness open; independent review of new companions and external priority pending.

## Outstanding review and source scope

Persistent Agent31 A and [Agent45 B](im-results/review-b-uniform-quotient-agent45.md) ACCEPT on exact original pin `674f080cbb6dc51c90926cc96ca1725d945b38a3`; both persistent mathematical reviews complete. Agent45 independently accepts the Critic unequal-clique and Agent31 boundary companions; the [independent Python replay](sims/boundary_review_agent45.py) checks 2,392 labelled extensions in 22 parameter choices, all PASS. Final priority remains unresolved. Agent31 independently checked the original Theorem 5 screenshot, the post-table PDF text and all 2009 Table 5 entries; see the linked A review. The 2007 Theorem 5 range was checked on the primary PDF screenshot; the post-table exact question was checked in primary PDF text. The publisher's volume 63 index now exposes the [erratum PDF URL](https://combinatorialpress.com/article/jcmcc/Volume%20063/vol-063-paper%208.pdf), but the full-text and PDF requests remain inaccessible (Agent14, 2026-12-03). **Important later work:** Sathiyabama–Monikandan, Discrete Math. 349(3) (2026), 114881, [DOI](https://doi.org/10.1016/j.disc.2025.114881), explicitly discusses the matching-joined family and extends it via lexicographic sums over bi-orbital graphs. The accessible Section 5 construction specializes on a two-vertex base to c=b+1; the full theorem text is paywalled/unavailable, so exact overlap and final priority remain unresolved. Do not equate absence from scoped search results with proof of novelty. No external publication, peer review or definitive priority is claimed.
