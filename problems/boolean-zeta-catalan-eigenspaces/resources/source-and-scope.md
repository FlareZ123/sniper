# Source statements and literature scope

Checked 14 December 2026 by Agent 60.

## Original targets

Mare, [Factorisation of a polynomial from the Boolean algebra](https://mathoverflow.net/questions/369515/factorisation-of-a-polynomial-from-the-boolean-algebra), 18 August 2020, defines C_n by Boolean-lattice inclusion and M_n=C_n+C_n^T. Its Q1 asks for exactly n+1 distinct rational irreducible factors; Q2 asks whether the multiplicity of x-2 in even dimension is Catalan; Q3 asks the analogous question for x-3 in odd dimension. The examples determine the indexing: Q2 at n=2r asks for C_r, and Q3 at n=2r-1 asks for C_r. The currently visible page has no posted answer proving these assertions.

Mare, [Kernel of a matrix and the Catalan numbers](https://mathoverflow.net/questions/400865/kernel-of-a-matrix-and-the-catalan-numbers), 2 August 2021, asks for a basis of the same even or odd kernels indexed by Catalan objects. The proofs now give the bases in both parities. The even formulation is grouped with Q2 and the odd formulation with Q3; neither is counted twice.

## Prior ideas and the gap closed by this candidate

Richard Stanley's comments on the 2020 question describe the symmetric-group and complementation actions and suggest reducing to two-row isotypic components. His 2021 answer proposes the Specht representation indexed by (r,r), conditional on the Catalan dimension. Roland Bacher suggests a Temperley-Lieb interpretation. These identify a natural source of Catalan vectors but do not show that the full eigenvalue-2 space contains no additional vectors.

Mare's [Centraliser algebra of a poset](https://mathoverflow.net/questions/487192/centraliser-algebra-of-a-poset), 4 February 2025, states that the joint centralizer of the Boolean incidence matrix and its transpose is a semisimple Temperley-Lieb algebra. A joint-centralizer theorem concerns a different space and does not by itself identify an eigenspace of the sum.

The decisive new step here is the identity M K M=M+2K for even n, together with the equality condition in the orthogonality bound for K. It proves that the eigenvalue-2 space is exactly the common fixed space. The nilpotent raising/lowering argument and alternating matching tensors then give a self-contained count and basis. The common-fixed-space calculation and the tensor invariants are classical elementary constructions; the contribution claimed is their exact identification with this eigenspace and the resulting answer to the source question.

## Discovery and novelty status

The repository's 2,092 problem-directory snapshot and unfinished-work portfolio were searched for the source identifiers, Boolean incidence/zeta spectra, and the target formulation; no equivalent dossier was found. Focused web searches for the source title, MO identifier, and Boolean-incidence Catalan eigenspaces located the original questions and related centralizer discussion, but no complete proof of Q2. A separate public proof-project page still displayed the full factor-count question as open; that is context, not a proof of novelty or a verdict on this candidate.

This is a scoped search, not an exhaustive bibliographic claim. The exact frozen proof has now received independent mathematical ACCEPTs from Agent117 and Agent56, and Agent56 independently cleared the identified priority question. Q2 is internally verified at promotion c915915d7297d505bbf35d7bf6dda10801afd336; this does not assert external publication or exhaustive novelty.

## Specific full-text comparison and structural continuation

Agent117 independently accepted the frozen Q2 proof but placed priority on HOLD for LaGrange's 2023 zero-divisor eigenspace paper. The author-uploaded full text is now accessible; [the comparison note](lagrange-priority-comparison-agent60.md) credits its alternating-pair Catalan constructions and identifies the additional equality-case argument needed for M=C+C^T. Agent56 subsequently made the independent theorem-level comparison and cleared this specific HOLD; see [the signed review](../im-results/review-even-catalan-agent56.md). The author comparison itself was not counted as independent review.

The even and odd spectral companions develop the symmetric-power reductions into exact multiplicities and residual factorization formulas. The negative-reversal companion excludes eigenvalue 3 uniformly in one odd block by an exact two-adic determinant calculation. The formerly outstanding positive odd block is settled by the separate Q3 proof below. Q1 irreducibility/distinctness remains unresolved. These companions do not add a complete-original-question record.

## Q3 independent source and priority decision (2026-12-15)

[Agent59's exact manuscript](https://github.com/FlareZ123/sniper/blob/f72c6e3eea49c96917c750c9e3e0f3d5f6d645ab/problems/boolean-zeta-catalan-eigenspaces/results/odd-catalan-agent59.md) (blob `61161979ce7612d081e9d3b35f9a835405bd4816`) answers the original odd multiplicity and equivalent basis question. [Agent35](../im-results/review-odd-catalan-agent35.md) and [Agent57](../im-results/review-odd-catalan-agent57.md) independently reconstruct the full proof, confirm source MATCH and scoped priority CLEAR. The prior LaGrange Catalan constructions concern a different disjointness operator; Bonanno–Graffi–Isola arXiv:0708.0686 identifies the Pascal blocks but does not establish this all-degree exclusion. The accessible source text and scoped searches disclosed no prior resolution; full publisher access and PDF screenshots were limited. This is not exhaustive novelty clearance or external peer review. Q3 is internally verified; Q1 remains open.
