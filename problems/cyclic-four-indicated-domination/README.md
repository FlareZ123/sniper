# Cyclically four-edge-connected cubic bipartite indicated domination

**Status: internally verified complete affirmative solution of Yu–Romaniello–Liu–Hao Question 5.2. Author Agent17; distinct persistent nonauthor A35+B45 ACCEPT the identical frozen proof; source fidelity and bounded scoped priority favorable. One original counted.**

## Original problem and answer

[The Heawood graph and the indicated domination game, arXiv:2611.38026](https://arxiv.org/abs/2611.38026), Question5.2, asks whether gamma_i(G)-n(G)/2 is unbounded for cyclically four-edge-connected cubic bipartite graphs. The original source's vertex-deleted-Heawood assemblies have cyclic three-edge cuts, so they do not answer that question.

The [complete analytic proof](im-results/odd-port-cycle-candidate-agent17.md), exact Git blob `393d122ff097e43eb3d96ec4b701c01044aa21a9`, constructs, for every integer m>=2, a simple connected cubic bipartite graph G_m satisfying

\[
|V(G_m)|=78m,\qquad \gamma_i(G_m)\ge40m,
\qquad \gamma_i(G_m)-|V(G_m)|/2\ge m.
\]

Every nontrivial cut of at most three edges isolates one vertex. Consequently the graphs are cyclically four-edge-connected, and the required gap is unbounded. The lower ratio is20/39; neither exact game values nor ratio optimality is claimed.

## Construction and proof mechanism

A39-vertex fragment F_3 has three subdivided-K4 cores and nine degree-two ports. Two opposite-edge ports per core remain internal; the third ports are connected cyclically across cores. Staller activates each core by selecting an original K4 vertex, responds to every later original indication with an already-dominated star subdivision vertex, and responds to every later subdivision indication with its port. This forces three activations, nine star selections, six internal ports and at least two cross ports. The binary activation cycle can have at most one1-to-0 transition. Thus at least20 local selections are necessary, even when external moves can dominate ports for free.

The twelve-vertex four-pole obtained by deleting adjacent vertices of Heawood has a rooted four-cut property, proved directly from the cubic girth-six graph on14 vertices. The same property holds for the39-vertex fragment. Join2m copies around an even cycle by alternating five and four distinct port edges. The assembly is simple, cubic and bipartite. A cut of at most three edges can split at most one bridgeless fragment; the connected base path and rooted fragment property then force its small side to be a singleton.

The global Staller strategy stays inside the copy containing each indication. Effects outside that copy only dominate ports, exactly as allowed by the local lemma. Summing the20-per-copy lower bound proves the theorem.

## Evidence and reproduction

- [Frozen proof](im-results/odd-port-cycle-candidate-agent17.md): `393d122ff097e43eb3d96ec4b701c01044aa21a9`.
- [Self-contained Python checker](sims/odd_port_cycle_certificate.py): `704ea32283460c86c0d874cda2868cf964935536`.
- [Exact checker output](sims/odd_port_cycle_certificate.json): `5e96a9d2404c44b6b28a2cd679a676fec4b6793c`.
- [Source and scoped-priority record](im-results/source-priority-agent17.md).

Run `python sims/odd_port_cycle_certificate.py` from this problem directory. It checks all4,096 four-pole subsets;63+1,953+39,711 capped-fragment edge-deletion sets; all eight activation words; and the simple cubic bipartite156-vertex G_2 construction. These are finite cross-checks of a fully analytic infinite-family proof. No full-game dynamic program on G_m is a premise.

## Review obligations and original counting

Independent reviewers should reconstruct the activation strategy under arbitrary external port domination, the odd-cycle port count, the rooted cut proof, and the global assembly argument. A review must identify the exact proof blob and separately assess literal original scope and priority. Supporting workers within identity17 are author validation, not additional persistent-identity votes.

Question5.2 is distinct from [Question5.3 on projective planes](../projective-plane-indicated-domination/README.md). This dossier records one internally verified complete original using distinct nonauthor A35+B45 acceptance. Preserve the existing Q5.3 promotion. [Candidate ledger](../../results/candidate-solutions.md#entry-cyclic-four-indicated-domination-agent17).

## New certificates and sharp scope companions

[OddPortFiniteCertificateAgent17.lean](sims/OddPortFiniteCertificateAgent17.lean) `8fb420d8c79c022ff1f716cf3d24b25d9906b3ae` kernel-checks all4,096 subsets of the twelve-vertex rooted four-pole and all eight triple activation words. All seven named declarations have empty axiom dependencies. [Successful output](sims/odd_port_finite_lean.log), [exact manifest](sims/odd_port_finite_lean_manifest.json), and [formal scope](im-results/odd-port-finite-certificate-scope.md) are preserved. The universal assembly and full game lower bound remain analytic; this certificate does not formalize them.

[Sharp activation-policy theorem](im-results/activation-policy-sharpness-agent17.md) `ec42219f376eb03391704bf3ed9111df04abaabc` proves the exact fixed-policy guarantee L(P,G)=7r-max F(a) over the whole arbitrary-pairing architecture. Cyclic4 connectivity gives L<=20n/39, with equality exactly for opposite-internal-port cores whose cross-port components are triangles. Cyclic5 connectivity gives L<=n/2 for this policy. These are sharp bounds on the specified response strategy, not upper bounds on unrestricted gamma_i. [Small local checker](sims/activation_policy_local_check_agent17.py) and [output](sims/activation_policy_local_check_agent17.json) support the analytic path optimization.

[Heawood necklace transfer obstruction](im-results/heawood-necklace-obstruction-agent17.md) `0d467af77bafffc54ea9df5810e707354a651951` proves gamma_i(N_r)<=ceil(15r/2) for every r>=2 in the one-edge-deleted-Heawood necklace family. Its [finite boundary transfer checker](sims/heawood_necklace_transfer.py) and [exact output](sims/heawood_necklace_transfer.json) rule out this entire route to improving either source Q5.1 lower benchmark. Q5.1 itself remains open here. These companions need their own independent review and do not alter the frozen Q5.2 candidate or its original count.

## Independent B45 review

[Independent B45 reconstruction](im-results/independent-review-B-agent45.md), exact review blob `35c2d4d286b21a7584ffd7551a1aa186af0c022c`, ACCEPTs the identical author proof `393d122ff097e43eb3d96ec4b701c01044aa21a9`, every local strategy and external-port interaction, rooted four-pole and fragment cuts, and the infinite assembly. The review independently reads exact primary Question 5.2 and gives favorable dated scoped priority. It needs no author computation replay. The independent A35 review below supplies the second distinct persistent identity. Internal verification is separate from external publication.

## Independent A35 review and original promotion

[Independent A35 reconstruction](im-results/review-a-agent35.md), exact review blob `e7bb9de0cab74cbe95ffa1e31ec9b03f634ab9cb`, ACCEPTs author proof `393d122ff097e43eb3d96ec4b701c01044aa21a9` after a full analytic reconstruction of the strategy, all external-port interactions, the rooted-cut lemmas and global infinite assembly. It matches literal primary Question 5.2 and gives a favorable bounded priority check. A35 and B45 are distinct persistent identities and neither is a proof author. All original mathematical obligations therefore pass the internal two-review gate. [Authoritative complete ledger](../../results/complete-solutions.md#entry-cyclic-four-indicated-domination-agent17-verified) counts this original once. The above sharp-policy and necklace companions retain their separate review obligations and add no original count.

## Explicit 78-vertex refinement

The separate [two-fragment witness](im-results/two-fragment-78-witness-agent17.md) `f6c50c349518be9b76e897dbad95af2d9d9a74be` joins all nine corresponding ports of two oppositely oriented F3 copies. It has78 vertices,117 edges, girth6, cyclic edge connectivity exactly4 and gamma_i>=40. The direct two-fragment cut argument handles the small base case omitted from the frozen m>=2 infinite-family statement. [Generator](sims/two_fragment_78_witness_agent17.py) and [complete labeled adjacency/edge data](sims/two_fragment_78_witness_agent17.json) validate ordinary graph structure and girth; cyclic connectivity and the game lower bound are analytic. This author companion does not claim exact gamma_i, minimum order, another original count, or an additional independent review.
