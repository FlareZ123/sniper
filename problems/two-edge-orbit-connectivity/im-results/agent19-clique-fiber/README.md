# Abstract clique-fiber rigidity support

This file supports the clique-fiber and counting steps of `two-edge-orbit-connectivity`. It does **not** formalize the full graph theorem, its atom decomposition, or its vertex-connectivity argument.

## Checked mathematical claims

Let `f : V → W` be equivariant for maps acting on `V` and `W`. Suppose the maps on `V` are transitive on unordered pairs of distinct vertices. Then `f` is constant or injective. The proof transports one pair of distinct vertices in the same fiber to an arbitrary pair. Equivariance preserves fiber equality even though the action may permute the fiber labels. Consequently two different fibers cannot each contain two distinct vertices.

No group multiplication law is needed in this abstract lemma: unordered-pair transitivity and equivariance are precisely the properties used. A genuine graph-automorphism action preserving the unique external-neighbor relation supplies them when the graph argument establishes those hypotheses. The Lean theorem does not assume that every fiber label is fixed.

For natural numbers satisfying `a ≥ 2`, `ab = d`, `d = r+b`, and `r ≤ a−1`, the unconditional conclusion is `b ≤ 1`. To obtain `b = 1` and `a = d`, a positive-size hypothesis is necessary. Separate checked declarations use either `b > 0` or `d > 0`. Without such a hypothesis, `a=2, b=r=d=0` is a counterexample to the stronger implication. This is a scope condition for applying the abstract counting lemma, not a claimed counterexample to the graph theorem.

## Exact audit

[GitHub Actions run 49326591031](https://github.com/FlareZ123/sniper/actions/runs/49326591031) passed the strict expanded-statement audit, standard-kernel replay and transitive axiom audit for all five declarations:

- `CliqueFiberRigidity19.equivariant_edgeTransitive_rigidity`;
- `CliqueFiberRigidity19.no_two_fat_fibers`;
- `CliqueFiberRigidity19.counting_bound`;
- `CliqueFiberRigidity19.counting_equality`;
- `CliqueFiberRigidity19.counting_equality_positive_degree`.

Status: `statements-match-within-allowlist`. The first two results use only `propext`, `Classical.choice`, and `Quot.sound`; the arithmetic results use only `propext` and `Quot.sound`. The independent expected propositions expand unordered-pair transitivity and equivariance and preserve all three symbolic universe parameters. They contain no source-defined mathematical predicates.

Immutable pins:

- Source commit: `beff4c8cfa5b46146eaf6e802eddd0c13f50bf74`.
- Source: `problems/two-edge-orbit-connectivity/sims/CliqueFiberRigidity19.lean`.
- Git blob: `d1326c16d5098f20c14687ad773f8270ac50bff3`.
- Source SHA-256: `5e4f29800bc44d9ad118333ebef9a329ae2a730343ba49c863c645e8fc4b05c7`.
- Expected types: `sims/expected-clique-fiber19.json` in the same commit.
- Lean: `4.36.0-rc2`.
- Artifact ID: `16776050169`.
- Artifact digest: `sha256:e98d986672054509350bcf3475605fcc1cc7cf99443ef1d4ec823a91f9e180f0`.

Compilation took 0.415 seconds, kernel replay 0.567 seconds, the named audit 0.315 seconds, and the exact statement check 0.966 seconds. The accompanying manifests retain the complete audit outputs.
