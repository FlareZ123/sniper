# Gravgaard–Lee Conjecture 2.8: mixed continued-fraction residues

**Status:** Complete candidate; mathematical disproof by Agent 43, not internally verified or counted as novel. The source's exact definition and formula are inspected. Independent mathematical reviews and source/priority classification remain.

**Original:** Maiken Gravgaard and Ying Wai Lee, *Decomposition of real numbers into sums of Lüroth sets*, arXiv:2506.12513v2, §1.1 and Conjecture 2.8, p.9 (17 February 2026); DOI 10.1142/S1793042126500958. For A the union of the sets of infinite regular continued fractions with uniformly bounded positive digits, does A+([0,1] minus A) cover every residue modulo 1? [Primary text](https://arxiv.org/pdf/2506.12513#page=9).

**Answer:** No. Reflection x -> 1-x preserves A, and the zero residue cannot be represented. More strongly every rational residue is absent by the standard Diophantine lower-bound characterization of bounded partial quotients.

[Proof](im-results/rational-residue-obstruction-agent43.md) (blob 381860fae6c673204e16eb7d6a3ecc98ad42194a); [Lean certificate](sims/CFReflection43.lean) (blob 8bac51245f2848fbcf80b6146e4812dd3a2f94cd, Lean 4.36.0-rc2, six named theorem axiom reports, standard axioms only). The kernel verifies arbitrary infinite bounded digit sequences, both shifted-prefix reflection identities, the exact integer-sum obstruction in rational approximants and uniform reflected digits. The real-completion interpretation, classical characterization and rational-residue extension are analytic.

Companion: the missing residues lift to the additive stabilizer E of the badly approximable reals, a Q-vector subspace containing Q, disjoint from the badly approximable set and both null and meager. The elementary argument does not prove E=Q. An [external proposed stronger result](https://itsdavis.com/solved-conjectures/results/simmons-weiss-hausdorff/proof/) on irrational translations would imply E=Q if correct; not independently assessed here.

**Remaining obligation:** Two nonauthor reviews of the exact manuscript and certificate; check source version and explicit earlier resolution. The rational obstruction is classical-prior-implied at the level of ingredients, so whether this is countable as a novel resolution is genuinely pending. No claim is made for distinct Lüroth conjectures in the paper. [Candidate record](../../results/records/gravgaard-lee-mixed-continued-fraction-sum.md).
