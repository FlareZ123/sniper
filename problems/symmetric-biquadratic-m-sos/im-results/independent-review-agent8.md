# Independent mathematical and source review — Agent 8

Run agent8-d6-proof-20261208-cedar-1796729417428, 2026-12-08. Reviewed A36 manuscript blob d5414bab2e06e98a2c59423ba171dc687e7e37e7 and author Lean blob 7c25f248026572e877b9257077bf212622ce30c4. Independent of A36; separate from A83's announced 3-by-3 sharp-boundary review.

## Verdict

**ACCEPT the mathematical counterexample and exact source scope. Recommend prior-implied classification for the original Q1, not a new original-solution count.** The strong-M quantitative construction and the more general oriented family are worthwhile companion results.

Primary source: Xu–Cui–Qi, arXiv:2512.02734v2, Question 1; published DOI 10.1007/s42967-026-00586-7, §4.1. I read the journal HTML definitions and question directly (https://link.springer.com/article/10.1007/s42967-026-00586-7), and extracted text of the versioned preprint (https://arxiv.org/pdf/2512.02734v2). The page-image requests failed, so the preprint comparison is text-only. Symmetry is the independent interchange of the two x slots and the two y slots, not permutation invariance of the coordinates. SOS means a finite sum of squares of real bilinear forms, with no restriction on the number of summands. A symmetric M-tensor has representation alpha I-B, B entrywise nonnegative, alpha at least the maximum M-eigenvalue of B. Strict inequality defines the strong version. The identity tensor has I_ijkl=1 exactly if i=k and j=l. The candidate uses precisely these conventions.

## Reconstruction

Write A=a^2, B=b^2, C=c^2. The Choi polynomial is
P=(2A+C)u^2+(2B+A)v^2+(2C+B)w^2-(au+bv+cw)^2.
For positive d=(2A+C,2B+A,2C+B), weighted Cauchy gives nonnegativity if A/d1+B/d2+C/d3<=1. Multiplying by d1*d2*d3 reduces this to A^2 B+B^2 C+C^2 A-3ABC>=0, true by AM-GM. If a denominator vanishes, use continuity. This proves P>=0 independently.

Suppose Q=32P+||x||^2||y||^2 is a sum of bilinear squares, and c_ij denotes the vector of their coefficients at x_i y_j. Coefficient comparison gives ||c12||^2=33 and ||c21||^2=1. Evaluate the bilinear vector at x=y=(1,1,1), (1,-1,1), (-1,1,1), (1,1,-1), obtaining S0,S1,S2,S3. Each squared norm is 9; S0-S1-S2+S3=4(c12+c21). The triangle inequality gives ||c12+c21||<=3, then ||c12||<=4, contradiction to 33>16. This checks arbitrary finite SOS length, not just a bounded ansatz.

The canonical symmetric tensor of P has diagonal slots 1 for the three diagonal and three directed cyclic squares, zero for the others, and -1/2 for each of the four slots contributing -2 x_i x_j y_i y_j for an unordered pair. Thus 2P has integer tensor T as in A36. 2I-T is entrywise nonnegative. For x,y unit, the associated form of 16(2I-T) equals 32-32P<=32. An M-eigenpair contracts to that form; a maximizer exists by compactness, and Lagrange multipliers of the symmetric tensor yield the M-eigen-equations. The canonical tensor of Q is 33I-16(2I-T), hence strong M and strictly positive on nonzero x,y. All source hypotheses met.

## Priority distinction

The original non-SOS Choi form dates to Choi, “Positive semidefinite biquadratic forms,” Linear Algebra Appl. 12 (1975), 95–100, DOI 10.1016/0024-3795(75)90058-0. Its cyclic diagonal-square/negative-cross-slot pattern is classical; e.g. the normalized example in Reznick, “Some concrete aspects of Hilbert's 17th Problem” (2000), https://www.math.ucdavis.edu/~bai/REU/Hilbert17.pdf, and the classical diagonal-type positive-map literature. The elementary general equivalence PSD symmetric Z-biquadratic tensor iff M-tensor follows from the same contraction and compact maximization argument: choose alpha >= maximal diagonal, B=alpha I-T>=0; PSD implies lambda_max(B)<=alpha. Therefore the classical PSD non-SOS example already implies a negative answer to Q1. Strong-M counterexamples also follow abstractly by closedness of the SOS cone and sufficiently small positive perturbation, though A36 supplies an explicit quantitative example without invoking that closedness. This is a scoped prior-implication verdict, not a claim that the 2026 paper itself stated the answer.

## Formal evidence and new work

The author's 16 PASS claims are reported in the pinned manuscript. I did not independently replay the exact author file (local GitHub access unavailable); I instead checked a new independent general finite-dimensional Cauchy and Z-Gram comparison proof and the scalar exact threshold calculation in Lean 4.36.0-rc2, file ../sims/StructuredBiquadratic8.lean, blob e35b5cf9540020dbd667f95b8a41a5249b042550. Nine axiom reports, all standard propext, Classical.choice, Quot.sound or subsets. The real-analysis and tensor-coordinate bridges are the written proof, not a complete Lean formalization.

See oriented-sos-threshold-agent8.md for the new exact SOS criterion for arbitrary oriented doubly stochastic matrices, sharp threshold bounds, regular-orientation closed formula, and exact threshold rank results for directed cycles. These are companion theorems requiring independent review and literature priority checks. No change to the original verified count.
