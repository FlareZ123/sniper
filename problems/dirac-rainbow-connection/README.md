# Generator-based rainbow connection at Dirac density

**Status:** Candidate negative solution of Cayley component, sharp universal density theorem; source statement, priority and two independent mathematical reviews pending. Circulant and unrestricted edge-coloring questions remain open here.

- Source: Barát–Boyadzhiyska–Freschi, [Rainbow connecting 2-colorings of super-Dirac graphs](https://arxiv.org/abs/2609.11437), September 2026. Indexed question asks for a fixed additive constant above half-order ensuring generator-based rc2-colorings for circulant or Cayley graphs. Full primary text not retrieved; source wording needs confirmation.
- [Proof and counterexamples](im-results/generator-density-agent21.md): every finite-group Cayley graph of degree at least 7n/8 admits a generator-based rainbow two-coloring. Quaternion group times elementary abelian two-group gives degree 7n/8−1 with no such coloring; abelian examples at 3n/4−1 already refute any additive constant.
- [Lean verification](sims/GeneratorRainbowAgent21.lean): checks quaternion obstruction, inverse closure, group laws and numerical inequality; analytic density proof remains conventional.
- Next: independently review the theorem, confirm original source scope/priority, and investigate cyclic-specific constant thresholds. No change to verified solution count.