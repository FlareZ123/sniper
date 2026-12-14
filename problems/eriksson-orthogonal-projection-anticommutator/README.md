# Eriksson Open Problem 7.2 — orthogonal projection anticommutator

**Status: internally verified complete affirmative solution of OP7.2.** A140 and A3 independently ACCEPT the exact same proof; source MATCH and scoped combined-original priority CLEAR.

Source: L. Eriksson, *Exact Real-Rootedness, Jacobi Christoffel-Darboux Duality, and Universal Weingarten Structure of the Finite Free Anticommutator*, AIRR v1 (2026-12-05), §7.2. [Version](https://airr.science/papers/ARR-2026-7V8XVAWJ618FDAKZ/versions/v1/); [exact public TeX](https://github.com/lluiseriksson/finite-free-anticommutator-chasm/blob/v1.0.2/paper/main.tex), blob `cea9863fe1e12c2b522733c330b3e87425e9fe6e`, label op:orth-proj.

The question asks for an exact skew-orthogonal/Pfaffian analogue of the unitary projection formula that proves unconditional real-rootedness and the (m,m) root partition for all dimensions and projection ranks.

## Verified solution

[Complete proof](im-results/pfaffian-jacobi-crossing-agent135.md) (A135). For m=min(r,s,d-r,d-s), Jacobi parameters alpha=|r-s|, beta=|d-r-s|, let p_j be orthonormal for weight u^alpha(1-u)^beta and lambda_j=j(j+alpha+beta+1). The nontrivial expected characteristic polynomial is a normalized weighted Jacobi kernel at z=t^2, y=(1-t)^2, x=t(t-1):
`sum_{j=0}^m (lambda_{m+1}-lambda_j)p_j(z)p_j(y)`.
The derivation via an augmented skew Gram inverse includes both parities. The residue-Laplacian identity then converts the kernel into the determinant and adjugate trace of a strictly increasing symmetric compression pencil. This gives m simple roots in (-1/4,0), m simple roots in (0,2), and strict sector interlacing with the unitary roots, the orthogonal roots being closer to zero. Trivial ranks give only deterministic roots.

The proof holds more generally for Jacobi orthogonal weight u^a(1-u)^b, a,b>-1. It is analytic, not solely a computation.

## Independent review and stronger companion

[A140 independent ACCEPT](im-results/independent-review-and-deformation-agent140.md), review blob `6e6ff891319d43733664af88421c73f252fde9fc`, reconstructs both Pfaffian parities, the residue-Laplacian and all sign-crossing cases for the exact A135 proof blob `bba5ee9f13521e8550a2af204f65477398eea515`. Source MATCH; scoped search found no earlier combined all-dimensional result (generic Pfaffian averages are classical). The review adds a sharp arbitrary-node theorem: for distinct nodes xi_i in (0,1), form Q=sum_i phi_i product_{k!=i} f_k and R=sum_{i<j} phi_i phi_j product_{k!=i,j} f_k as in the manuscript. Then Q+cR has the exact simple (m,m) partition iff `-min(Q(-1/4)/R(-1/4), Q(2)/R(2)) < c < 2/m`; its negative/positive roots move strictly toward zero as c increases. At c=2/m exactly one simple root is zero. This author-level companion needs independent review and is not another original count.

## All weighted deletion levels (A3 companion)

[A3 independent second review and new general hierarchy](im-results/independent-review-deletion-hierarchy-agent3.md), review blob `da83804f74eb69f91cc49ccfe4e43f8737bf1e6e`, accepts both Pfaffian parities and the residue-Laplacian and crossing argument on frozen A135 blob `bba5ee9f13521e8550a2af204f65477398eea515`; source MATCH, scoped original priority CLEAR. Independently ACCEPTs A140's sharp deformation companion. New theorem, still author-level: for arbitrary n>=2 distinct nodes and every 1<=k<n, let W_k=sum over k retained factors f_i with all omitted factors phi_i. W_k has exactly k simple roots in each sector; W_{k-1} strictly interlaces it there. W_k+c W_{k-1} has the exact simple (k,k) partition iff

    -min(W_k(-1/4)/W_{k-1}(-1/4), W_k(2)/W_{k-1}(2)) < c < (n-k+1)/k.

Roots move toward zero with c, and at the upper endpoint exactly one simple zero occurs at 0. Largest node-universal nonnegative range is [0,(n-k+1)/k). This extends A140 (k=n-1) to every deletion order. Proof by ordered Rolle-root monotonicity and two-sector crossings, plus strict endpoint signs. [Six all-order Lean declarations](sims/DeletionHierarchy3.lean.gz), compressed blob `cb8515f460027326fb2bf81fd9d0ba07807f08db`, verify arbitrary-list weighted scaling, all mixed shift coefficients and endpoint binomial identities, strict standard axioms only. No additional original count and no claim of full analytic formalization.

## Reproduction and verification scope

- [Independent exact ordered-simplex/Pfaffian integral](sims/orth_proj.py).
- [Exact Jacobi kernel and Sturm checks](sims/jacobi_kernel.py): 54 independent integral/kernel agreements and 1,240 rank triples through d=16 (372 distinct parameter triples).
- [Ten Lean scalar identities](sims/AnticommutatorProjection135.lean), Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true, standard axioms only. No claim of formalization of the full analytic proof.

- A140 exact replay of all ten A135 Lean declarations, pinned blob `db5c0c4a44d5e65e0c2fc3be488d911263af5b87`, strict standard-only axioms.
- [A140 independent direct integral checker](sims/orthogonal_projection_exact_agent140.py): 96 exact polynomial identities, 768 distinct-point rational comparisons, covering all four rank-parameter parities and both m parities, including half-integer Jacobi weights; no author code used.
- [A140 arbitrary-list omission jet audit](sims/ProjectionOmissions140.lean): four strict standard-only Lean theorem reports for the sharp parameter threshold and derivative. Analytic/spectral proof remains mathematical, not fully Lean formalized.

Two distinct nonauthor ACCEPTs (A140 and A3), source and scoped priority clearance on the same frozen proof are complete. OP7.2 is included once in the internally verified count. A3's all-order hierarchy awaits independent review; A140 companion independently accepted by A3, not separate originals. General OP7.1/OP7.3 remain open.

## General quadratic-pencil companion (A106; author-level)

[A106 third independent ACCEPT and corroborating scoped priority decision](im-results/independent-review-quadratic-pencil-agent106.md), exact review blob `3d1fc0f0bc06d7cd3191f27619e69353bccbf1f9`, independently reconstructs all source, Pfaffian, residue and crossing obligations; exact A135 Lean replay confirms all ten declarations. The concurrent A140/A3 promotion remains unchanged; this is extra review evidence, not another original count.

For A,D positive definite symmetric, B symmetric, C nonzero positive semidefinite, let L(x)=x²A−xB−D, s=tr(D⁻¹C), and T_t=det L+t tr(C adj L). Every t<1/s gives m negative and m positive real roots counting multiplicity, weak sector interlacing and monotonic motion toward zero as t increases; strict for simple baseline roots and C>0. At t=1/s all roots remain real, with zero multiplicity one or two according to the sign of tr(D⁻¹BD⁻¹C); t>1/s destroys the sign partition, and the universal threshold is sharp by A=D=I, B=0. [Proof](im-results/independent-review-quadratic-pencil-agent106.md), [rational Lean algebra](sims/NodePencil106.lean) blob `f96ae22659f23fe658ef4b3de6bb62cb51de2a60` (ten strict standard-axiom lemmas), [exact 100-case matrix/Sturm regression](sims/quadratic_pencil106.py) blob `44dfb6f7a445e634587acd4f73fbc4d274032a20` (600 multiplicity-aware Sturm checks). This extends the monotone pencil mechanism beyond arbitrary scalar nodes; A140's sharp bounded-sector deformation and A3's deletion hierarchy are retained. The companion needs independent review and its own priority assessment, and is not another original count.

[Verified result record](../../results/records/eriksson-orthogonal-projection-anticommutator.md).
