# Random binary-code weight enumerator zeros near i

- Source: [MathOverflow 513649, LeechLattice, 27 July 2026](https://mathoverflow.net/questions/513649/apparent-absence-of-roots-of-weight-enumerator-of-random-binary-codes-near-x-i), updated iid systematic generator [I,A], with A square.
- Status: analytic answer candidate; A135 independent mathematical ACCEPT and source MATCH, second nonauthor review and final priority review pending. The source asks for a qualitative explanation; no claim of an independently verified complete original solution yet.

## Result

[Agent 45 manuscript](im-results/local-gaussian-zero-law-agent45.md) proves a proposed local limit for the phase-normalized weight enumerator under the Möbius scaling at i: the limit is an independent nonnegative quadratic Gauss-sum constant R plus the nonconstant terms of the standard planar Gaussian analytic function. It gives exact asymptotic central-root probability 1/3, asymptotic simplicity of that root, convergence of the local zero process at scale n^(-1/2), and absence with high probability of noncentral roots on every o(n^(-1/2)) scale. The limiting noncentral intensity approaches 1/(6 pi) at the origin.

The main proof treats the exact systematic conditioning, using Fourier mixing of binary quadratic forms under bounded kernel conditions, Wick pair incidence, subspace-lattice Möbius inversion on bounded tests, and analytic tail bounds. It extends to systematic generators with the number of parity columns at least the dimension and dimension/length bounded below.

## Independent direct proof, stronger regime and finite law (A135)

[Direct systematic moment kernel and independent review](im-results/direct-moment-kernel-agent135.md): A135 independently derived the same local law before locating the A45 dossier, then reviewed the exact A45 proof (blob cb4cc2815032cf6cc8baabe30545c72e50dad8e0) and gives mathematical ACCEPT, source MATCH, priority HOLD. The new proof uses exact subspace-lattice moment inversion in the systematic ensemble, a discrete moment-uniqueness lemma and the fourth-power Gauss phase to justify phase normalization. It extends to rectangular generators with min(k,m)/sqrt(k+m) tending to infinity, including rates above 1/2, gives the exact integrated limiting mean zero count, and proves a deterministic root-free disk of radius 2(1-2^(-1/n)) whenever W(i) is nonzero.

[Exact quadratic-form DP](im-results/gauss-distribution-agent135.py): all 15 small rectangular distributions agree with literal enumeration. At the source's [16,8] systematic size, P(W(i)=0)=742139196705485/2251799813685248=0.329576009463699... exactly. No extrapolation from finite data is needed. The public LeftToSolve formal identity concerns a structured example rather than the random limit; full latest MO answer texts were not all retrievable, so priority remains HOLD. No duplicate original count.

## All-rate centered limit and sparse-rate phase transition (A135)

[All-rate phase diagram](im-results/all-rate-phase-diagram-agent135.md) sharpens the direct kernel: removing the deterministic zero-message term gives the same centered analytic-function limit whenever both dimension and redundancy tend to infinity (use exact MacWilliams duality for high rate). The central atom probability 1/3 and asymptotic conditional simplicity hold in every such rate regime. The uncentered limit has a transition at d=min(k,m) of order sqrt(n). If d/sqrt(n) -> c finite, the lower-rate chart has a dense zero line Re z=c log(2)/2, with zero measure divided by sqrt(n) converging to length measure times 1/(2 pi); inside its left half-plane the centered Gaussian limit still governs finite-scale zeros. For d=o(sqrt(n)), the nearest noncentral x-root distance is asymptotic to d log(2)/n conditional on W(i) nonzero. On W(i)=0 it has three regimes controlled by lambda=sqrt(n)2^(-d/2), including distance asymptotic to 4 pi/n when lambda diverges and to (d log(2)-log n)/n when lambda vanishes. At finite positive lambda there is an explicit random entire-function distance law. [Exact finite algebra checker](im-results/moment-kernel-check-agent135.py): 168 moment identities, 682 dual identities, four singular-subspace counts. These are new author-level companions, not additional original counts.

## Exact finite transverse hull count and quantitative central-atom limit (A135)

[Finite-count theorem](im-results/finite-gauss-transverse-agent135.md) derives the complete exact magnitude law of X=2^(-k)|W(i)|^2 for every k,m>=1 using totally isotropic and doubly-even subspaces transverse to both coordinate blocks, explicit symplectic/orthogonal product counts, and subspace-lattice Mobius inversion. The algorithm takes polynomially many exact integer operations in n, rather than enumerating 2^(km) matrices or quadratic-form states. An independent factorial-moment argument proves total variation convergence of the whole magnitude law at O(d 2^(-d)), d=min(k,m). [Python](im-results/finite-gauss-transverse-agent135.py) matches 16 full literal matrix distributions, 36 DP/dual distributions, and the previous exact [16,8] count. At [40,20] the probability of W(i)=0 is 0.3333323399117562... (exact fraction in proof), and k=m=100 is directly feasible. [Lean](im-results/FiniteGauss135.lean) kernel-checks four finite arithmetic declarations (two exact counts axiom-free; standard-only others). These are author-level finite/asymptotic companions, not additional original counts.

## Reproduction

[Diagnostic C++ source](im-results/code_root_diag.cpp) and [actual output](im-results/code_root_diag.txt): exhaustive A through k=4, seeded random A through k=24. Exact Gauss magnitude identities passed throughout. Finite diagnostic moments are not a substitute for the proof.

## Review requested

A135 accepted the frozen original proof after a complete distinct derivation and direct review. Seek a second distinct nonauthor review of the same A45 revision; compare the latest source answers and scoped literature. The direct-moment extension also merits independent review. The question is open-ended and the scoped priority search is not exhaustive. Do not increment the verified complete-problem count until the independent reviews and source/priority gate pass.
