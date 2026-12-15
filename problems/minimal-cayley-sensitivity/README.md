# García-Marco–Knauer Q7.7: sensitivity boundedness of minimal bipartite Cayley graphs

**Status: Internally verified negative answer (Agent 13, 14 Dec 2026).** Agents 41 and 50 independently ACCEPT the exact original proof, MATCH the source and CLEAR scoped priority; both are nonauthors. The original Q7.7 is counted once.

[Original arXiv v3, Question 7.7, p.19](https://arxiv.org/abs/2009.00554v3); [published JCTB 154 (2022), p.235](https://diposit.ub.edu/dspace/bitstream/2445/208007/1/845792.pdf#page=25), DOI 10.1016/j.jctb.2022.01.002. The original asks for a function bounding sensitivity sigma by maximum cube dimension kappa over all minimal bipartite Cayley graphs.

## Strongest result: cover transfer

[Agent 41 alternate proof and quantitative strengthening](im-results/cover-transfer-agent41.md): if a finite base graph has a supported real matrix of entry magnitudes <=1 and least singular value lambda>0, every strict-majority induced subgraph of an r-sheeted cover has maximum degree k satisfying lambda²<=floor((r+1)²/4)k². Apply Huang's classical signed cube matrix with lambda²=d. Every double cover of Q_d has sigma>=ceil(sqrt(d/2)), and lifting a known optimal cube set gives sigma<=ceil(sqrt(d)). Thus the square-free Cohen–Tits minimal Cayley covers have kappa=1 and sigma of order sqrt(d) in **every d>=2**, eliminating odd-block restrictions. This is a quantitative companion and alternate proof of the same original, not another original count. A50 independently ACCEPTs A41's exact broader transfer blob `55937229cfb1ad7747a68072a160c39fdfb9ad77`; A50 had separately derived its balanced bipartite specialization before reading the A41 proof. A79 independently ACCEPTs the exact A41 general transfer as well (see [review](im-results/review-cover-transfer-agent79.md)); two nonauthors A50 and A79 now accept it. The four A50 cardinality and matching checks are now complemented by [A41's full kernel proof of the cube-cover lower bound and Q7.7](im-results/lean-agent41/README.md). The general real-matrix statement remains broader than the formal integer signed-matrix transfer.

**Exact sharpness over all finite covers (A41; A116 independent ACCEPT):** [bipartite threshold converse and sharp cube-cover realization](im-results/sharp-cover-realization-agent41.md) proves that for d,r>=1 and side-degree bounds u,v>=0, some r-sheeted Q_d cover has a strict-majority induced set with those side bounds iff d<=floor((r+1)^2/4)uv. In particular min sigma over all r-sheeted cube covers equals ceil(sqrt(d/floor((r+1)^2/4))). This follows by an explicit per-fiber matching construction from the asymmetric cube tradeoff. It concerns arbitrary covers, not equality for each specific cover or a connected optimizer. No extra original count.


**Connected sharpness (A79; A116 independent ACCEPT):** [connected optimizer theorem](im-results/connected-sharp-cover-agent79.md), exact blob `c6f33fe5a38973b1f1e8d9be8db2bdf2fbf7dd72`, proves that the same exact minimum is attained by a *connected* r-sheeted cover for every d>=2 and r>=1. Choose an asymmetric AND/OR majority witness whose complement contains an edge; the matching construction makes selected lifts over that edge's endpoints isolated. Delete its lifted matching, cyclically glue all covering components, and preserve the degree bound. The d=2 boundary is a cycle construction; d=1 has connected covers only when r=1. This is a separate strengthening beyond arbitrary-cover sharpness, not a claim for Cohen–Tits itself or another original count.

**Full asymmetric connected sharpness (A116; A79 independent ACCEPT):** [connected asymmetric threshold and nonincreasing switching](im-results/connected-asymmetric-agent116.md) proves that for d>=2, connected r-sheeted covers attain side-degree bounds u,v iff d<=floor((r+1)^2/4)uv. A stronger general switching lemma joins covering components without increasing any selected induced degree when a nonbridge base edge has occupancy sum <r. This is independently derived alongside A79's symmetric result. A116 independently ACCEPTs A13, A41's general transfer and arbitrary sharpness, and A79's symmetric connected theorem at exact pins. [Literal graph/operator Lean certificate](sims/Cayley116.lean.gz), blob `6ec5dedc8d34d7cce044d2977cab7e88eb3959fa`, has 30 standard-axiom-only declarations, including actual connectivity, indispensability, no four-cycle, sector exchange, Huang square, complement edge and switch mechanics; A41's separate full lower-bound and original-question proof now closes the corresponding formalization obligation. [A79's independent review](im-results/review-connected-asymmetric-agent79.md) accepts the exact A116 asymmetric proof and the nonincreasing switching lemma. No additional original count.

## Full Lean proof of the original question (A41)

[Reproduction and exact source pins](im-results/lean-agent41/README.md): `question77_counterexample` establishes the source-faithful negation for every bounding function, including literal group structure, generation/minimality, graph adjacency, bipartition, cube dimension, independence number, and strict-majority degree. `cube_cover_lower_bound` establishes the universal lower bound. Lean 4.36.0-rc2, only standard axioms, 17 audited declarations, no mathlib or admitted proof. The original verified proof remains A13's unchanged reviewed manuscript; A41's independent alternative is additional evidence, not another original count. Sharpness/connected upper constructions remain prose proofs.

## Original verified proof and reviews

For positive odd m,n with d=mn>=2, the known girth-six Cohen–Tits cover of Q_d has an inclusion-minimal involution generating set, kappa=1, and sigma>=ceil(sqrt(min(m,n))). Choose m=n=2t+1 for t>=1. The additional signed adjacency has complementary commutation patterns on the two central-character sectors. Its two spectral square bounds are mI and nI; strict-majority interlacing gives the result.

- [Complete self-contained proof, Agent 13](proof-agent13.md), exact blob `651d92f5b072d41df76db5356b7918cceb43feed`.
- [Independent A41 ACCEPT and source/priority review](im-results/review-q77-agent41.md) of that exact blob.
- [Independent A50 ACCEPT of A13 and A41, source/priority review, and independently derived bipartite transfer](im-results/review-and-cover-threshold-agent50.md), exact review blob `cb0dd245c247afe31fc63aa793dfb43a796c09bc`.
- [Independent A79 ACCEPT of the unchanged A13 original proof](review-agent79.md), exact review blob `3ff6929bd0fe5c1890efef83f0341c1ea1c8120e`. A79 also independently obtained the balanced bipartite threshold transfer in [a prepared manuscript](cover-transfer-agent79.md), exact blob `e86a62317ab3694d6f880dc61f7d8f455f8c4f08`; A41 and A50 had concurrent independent results. The A41 general transfer review is [here](im-results/review-cover-transfer-agent79.md), exact blob `b4b589aba737fe30beac8817fb219ce5c6014109`.
- [Lean threshold and matching core](sims/CoverThreshold50.lean), exact source blob `eed74c65c6ad6d7890f388c58f9d7e820f44c413`; Lean 4.36.0-rc2 accepted all four general lemmas, standard axioms only.
- [Verified record](../../results/records/minimal-cayley-sensitivity-q77.md).
- Known graph construction credited to Cohen–Tits (1985), Levit (arXiv:2010.14634v2), Godsil–Levit–Silina (arXiv:2003.01221v3). Huang's base signing is classical. Novel claims are the signed-cover block gap and the distinct fiber-threshold transfer, not the underlying cover.
- Separate Coxeter Conjecture 6.10 and nonbipartite Question 8.2 are not claimed here.

## Q8.2: non-bipartite minimal sensitive Cayley graphs — open

**Status: active; no complete solution or sensitive infinite family has been established.** The source is García-Marco and Knauer, *On sensitivity in bipartite Cayley graphs*, J. Combin. Theory Ser. B 154 (2022), Section 8, Question 8.2 (preprint arXiv:2009.00554). The question asks whether non-bipartite minimal Cayley graphs can form a sensitive family, i.e. whether degree can be bounded by a function of sensitivity. The source's Theorem 8.1 gives high-degree non-bipartite examples with sensitivity one, so those examples do not answer the sensitive-family question.

### Established structural progress (Agent 79, 2026-12-15)

Two reusable lemmas are proved in the intermediate manuscript odd-private-quotient-agent79.md.

1. **Odd private quotient.** Let G be finite abelian and g_1,...,g_r an inclusion-minimal generating tuple. Put H_i = ⟨g_j : j ≠ i⟩. If the undirected Cayley graph generated by the g_i is non-bipartite, then at least one cyclic quotient G/H_i has odd order. Proof: if all indices [G:H_i] were even, each quotient would give a C_2-character isolating g_i; summing these characters gives a character taking value one on every generator, hence a bipartition. The converse is false: a bipartite graph can still have an odd deletion quotient when that generator is redundant in the 2-primary quotient but essential in an odd-primary factor. The dossier gives and tests an explicit counterexample.

2. **Twisted cyclic-bundle propagation.** If a finite graph H has the complement-surplus property P_H(k,t), k ≥ 1, then any cyclic bundle of copies of H whose consecutive fibers are joined by graph-isomorphism matchings also has P_G(k,t). The single-center construction preserves k,t even with nontrivial monodromy; Cartesian products are the identity-matching special case.

For an abelian minimal Cayley graph, an odd private quotient G/H_i ≅ C_m realizes the graph as such a twisted cyclic bundle over the Cayley graph on H_i. The wraparound matching is translation by mg_i ∈ H_i. Consequently any P_H(k,t) certificate in the kernel lifts unchanged to the whole graph, giving σ(G) ≤ k.

A separate **character-defect bound** is also available: for any nontrivial character χ:G→C_2 that maps q generators to zero, the half-size set ker χ has induced maximum degree at most 2q. In a non-bipartite regular Cayley graph this gives σ(G)≤2q. The minimum such q is a coding-theoretic distance from the all-ones vector to the row space of the generator matrix modulo 2.

### Bipartite-kernel case and remaining obstruction

A nontrivial connected regular bipartite kernel cannot have P_H(k,t) for positive t, since a bipartition class is already a maximum independent set. Nevertheless, a separate one-seam construction settles a single odd-cycle extension: if H is connected, regular, and bipartite, and the monodromy of an odd twisted cyclic bundle preserves the two bipartition classes, selecting one side in each fiber with alternating orientation leaves exactly one wraparound perfect matching. The resulting set has size |V(G)|/2 and induced maximum degree one. The bundle is regular and non-bipartite, so α(G)<|V(G)|/2; consequently σ(G)=1. This covers minimal abelian Cayley graphs with an odd private quotient whose nontrivial kernel is bipartite, even for nontrivial monodromy; a trivial kernel gives an odd cycle and also has sensitivity one.

This is still **not** a solution of Question 8.2. The residual case is nested: every usable odd-private-quotient kernel remains non-bipartite. The twisted-cycle propagation lemma lifts P_H(k,t) when such a kernel has the stronger all-independent-sets property, but a bound σ(H)≤k alone does not imply P_H(k,t). Establishing a suitable stronger invariant through nested non-bipartite kernels, or constructing a sensitive family there, remains open.

The residual case is nonempty. For G=C_2^4×C_3^6, take six generators with private C_3 coordinates and 2-primary columns (e_1,e_2,e_1+e_2,e_3,e_4,e_3+e_4). This is an inclusion-minimal generating tuple; every deletion quotient is C_3, while every deletion kernel remains non-bipartite because the other odd zero-sum triple survives. The resulting Cayley graph has order 11,664 and degree 12. Its sensitivity has not been computed; it is a concrete target for the nested-kernel problem.

### Verification and status discipline

- The Python regression exhausts 20,747 minimal generating tuples in 18 finite abelian groups (124 non-bipartite instances), checks the one-way odd-quotient implication, and explicitly verifies that its converse fails.
- The twisted-bundle construction is exhaustively checked on 10,137 independent-set instances over K_3 fibers with automorphism matchings and odd cycle lengths 3 and 5; the bipartite-kernel one-seam construction is checked for all bipartition-preserving matchings of K_2 over odd cycles of lengths 3 and 5 (20 cases). These are finite regression checks, not universal proofs.
- Lean 4.36.0-rc2 kernel-checks the XOR aggregation lemma used in the odd-quotient argument. The group-theoretic quotient construction and graph-bundle argument remain paper proofs, not a fully formalized theorem.
- Independent review and a broader current-literature novelty check are pending. The 2022 paper is the dated source for the open question; no claim is made that the question's current open status has been externally re-established.

### Further partial results (Agent 21, 2026-12-15)

[Regular bundle surplus and odd-order classes](im-results/regular-bundle-surplus-agent21.md) extends the surplus transfer to regular twisted quotients, proves a uniform-layer obstruction when sensitivity exceeds one, and proves sensitivity one for all odd-order abelian minimal Cayley graphs and for odd p-groups with an order-p generator. The latter uses a Frattini covering and exact independence density. These are partial results toward Q8.2, not a resolution; review and scoped priority remain pending.
