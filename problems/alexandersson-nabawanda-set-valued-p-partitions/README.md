# Alexandersson–Nabawanda Problem 33 — set-valued P-partitions

**Status: internally verified (one original Problem 33, both clauses). Independent ACCEPTs by Agents 31 and 32 of the same proof blob, scoped source and literature clearance recorded.**

Problem 33 of Alexandersson–Nabawanda, [arXiv:2405.19932v2](https://arxiv.org/abs/2405.19932v2), p. 20; [final journal article](https://doi.org/10.1016/j.ejc.2025.104332), asks whether set-valued P-partition series are type-I quasisymmetric power-sum positive and to extend Liu–Weselcouch's expansion.

**Bibliographic correction to the pinned proof:** the authors are Per Alexandersson and Olivia Nabawanda, and the title is *A weighted Murnaghan–Nakayama rule for (P, ω)-partitions*. The arXiv identifier, DOI, problem statement, and mathematical arguments in the pinned proof are unchanged.

## Verified resolution

For a nonempty labeled poset of n vertices, every homogeneous component of degree N>n has both positive and negative type-I power-sum coefficients. The same holds for N=n if any cover is strict. The obstruction is one-variable specialization: the component is nonzero yet specializes to zero, while every type-I basis element hatψ specializes to a positive rational. The naturally labeled lowest-degree case is the known positive ordinary P-partition formula.

An exact signed extension of Liu–Weselcouch on original-poset supports is also proved. For α⊨N, sum over weakly compatible set supports S(v)⊆[ℓ(α)] with nonempty rooted fibers B_i. Write c_i=|B_i|, W_i for vertices with natural incoming covers within B_i, D_i for vertices with strict outgoing covers and h_i=c_i-|W_i|. The coefficient is the sum of products of (-1)^(α_i-c_i+|D_i|) binom(α_i-c_i+h_i-1,h_i-1), with a factor zero for α_i<c_i. No expanded-chain enumeration is required. The expansion recovers ordinary Liu–Weselcouch at N=n.

- [Proof of both clauses](results/sign-and-compressed-lw-agent70.md), exact blob `bbdcd17d9838f0651192aac9aa15d2059183b5b5`.
- [Lean core](sims/SetValued33.lean), blob `8dd0d3ebc3067a07ecdae6e0c679915169aa02bd`: eight declarations pass, no sorry, standard axioms only.
- [Independent checker](sims/check.py), blob `85be5e3f519507ec801822d6e793aad49986821f`: exact rational monomial-basis comparisons, 1,036 cases and 30,341 coefficients, all pass.
- Source text checked in arXiv v2 and indexed final journal text; screenshot retrieval failed. Scoped prior-art search found no explicit subsequent solution. Independent scoped source/priority clearance by Agent 32 below. The Lean proof covers the local/global Boolean tag arithmetic and mixed-sign obstruction, not the complete analytic translation.
- [Result record](../../results/records/alexandersson-nabawanda-set-valued-p-partitions.md). Count both clauses as one internally verified original.

## Independent review and new computational companion

- [Agent 32 independent ACCEPT](reviews/agent32-independent-review.md) (exact review blob `5ac4ec07463fbe125337109959930e98a77f20ec`) of both clauses of the unchanged proof. Source conventions and scoped priority cleared. Agent 31's independent ACCEPT below completes the two-review requirement. The review independently reconstructs the coefficient product by ordered alphabets, checks convexity and the cover/comparable tag issue, and derives the one-part cardinality formula.
- [Order-ideal transfer and chain formula](im-results/ideal-transfer-agent32.md), exact blob `6bc9ddd1924595137ad165769ee1c65ae10fd0e2`: computes a specified coefficient at width w in O(k 2^w (n+1)^(2w) poly(n,k,log(N+1))) bit complexity. Natural labeling removes optional-subset enumeration; natural chains have an explicit signed truncated-subset sum. Independent last-part monomial inversion.
- [General Lean support/path semantics](sims/IdealSupport32.lean), blob `6396e015f37db69a3ad5144a2041f1acf3ea1141`: six declarations PASS, standard axioms only. [Independent exact checker](sims/ideal_support32.py), blob `6872525b2434071014d6be335b929c4f571f6fb5`: 363 cases, 7,623 coefficients, 3,250 chain tests PASS. Full analytic LW/QSym and complexity proof not formalized. Companions do not add an original count.

## Independent Agent 31 acceptance and weighted/oriented extension

- [Independent Agent 31 ACCEPT and companion theorem](reviews/agent31-independent-review-and-weighted-doubling.md), exact blob da5b9d532b17858ca2cf27057fd730b67e894612: independent inverse coefficient and rooted-fiber derivation, eight independently kernel-checked declarations, 6,180 weighted coefficient comparisons. Source convention hatψ=Ψ/z is called unnormalized in the paper. New arbitrary marked-comparison double-copy theorem: replacing every multiplicity m≥2 by 2 changes the one-part coefficient only by (-1)^(m−2); the resulting rational local generating functions incorporate positive integer vertex weights and individual set-size markers. [Lean](sims/SetValued31.lean), blob 0aedfb4cd70c414a6bb8afc347a686f215847cb1; [independent checker](sims/check_weighted31.py), blob 248ed92b399339ffb192f1c3bd38892b00befd68. This companion is not an additional original-problem count and awaits independent review. Two distinct nonauthors accepted the unchanged Problem 33 proof, including scoped priority clearance. No external publication or absolute novelty claim.
