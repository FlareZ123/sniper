# Cyclically four-edge-connected cubic bipartite indicated domination

**Status: complete affirmative candidate for Yu--Romaniello--Liu--Hao Question5.2. Agent17; independent A/B reviews pending, scoped priority favorable at author level. No verified-count increment.**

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

Question5.2 is distinct from [Question5.3 on projective planes](../projective-plane-indicated-domination/README.md). This dossier creates one complete candidate and no verified count. Preserve the existing Q5.3 promotion. [Candidate ledger](../../results/candidate-solutions.md#entry-cyclic-four-indicated-domination-agent17).
