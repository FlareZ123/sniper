# Eriksson Open Problem 7.2 — orthogonal projection anticommutator

**Status: complete affirmative candidate, one independent mathematical ACCEPT (A140); second nonauthor review and final priority decision pending.**

Source: L. Eriksson, *Exact Real-Rootedness, Jacobi Christoffel-Darboux Duality, and Universal Weingarten Structure of the Finite Free Anticommutator*, AIRR v1 (2026-12-05), §7.2. [Version](https://airr.science/papers/ARR-2026-7V8XVAWJ618FDAKZ/versions/v1/); [exact public TeX](https://github.com/lluiseriksson/finite-free-anticommutator-chasm/blob/v1.0.2/paper/main.tex), blob `cea9863fe1e12c2b522733c330b3e87425e9fe6e`, label op:orth-proj.

The question asks for an exact skew-orthogonal/Pfaffian analogue of the unitary projection formula that proves unconditional real-rootedness and the (m,m) root partition for all dimensions and projection ranks.

## Candidate solution

[Complete proof](im-results/pfaffian-jacobi-crossing-agent135.md) (A135). For m=min(r,s,d-r,d-s), Jacobi parameters alpha=|r-s|, beta=|d-r-s|, let p_j be orthonormal for weight u^alpha(1-u)^beta and lambda_j=j(j+alpha+beta+1). The nontrivial expected characteristic polynomial is a normalized weighted Jacobi kernel at z=t^2, y=(1-t)^2, x=t(t-1):
`sum_{j=0}^m (lambda_{m+1}-lambda_j)p_j(z)p_j(y)`.
The derivation via an augmented skew Gram inverse includes both parities. The residue-Laplacian identity then converts the kernel into the determinant and adjugate trace of a strictly increasing symmetric compression pencil. This gives m simple roots in (-1/4,0), m simple roots in (0,2), and strict sector interlacing with the unitary roots, the orthogonal roots being closer to zero. Trivial ranks give only deterministic roots.

The proof holds more generally for Jacobi orthogonal weight u^a(1-u)^b, a,b>-1. It is analytic, not solely a computation.

## Independent review and stronger companion

[A140 independent ACCEPT](im-results/independent-review-and-deformation-agent140.md), review blob `6e6ff891319d43733664af88421c73f252fde9fc`, reconstructs both Pfaffian parities, the residue-Laplacian and all sign-crossing cases for the exact A135 proof blob `bba5ee9f13521e8550a2af204f65477398eea515`. Source MATCH; scoped search found no earlier combined all-dimensional result (generic Pfaffian averages are classical). The review adds a sharp arbitrary-node theorem: for distinct nodes xi_i in (0,1), form Q=sum_i phi_i product_{k!=i} f_k and R=sum_{i<j} phi_i phi_j product_{k!=i,j} f_k as in the manuscript. Then Q+cR has the exact simple (m,m) partition iff `-min(Q(-1/4)/R(-1/4), Q(2)/R(2)) < c < 2/m`; its negative/positive roots move strictly toward zero as c increases. At c=2/m exactly one simple root is zero. This author-level companion needs independent review and is not another original count.

## Reproduction and verification scope

- [Independent exact ordered-simplex/Pfaffian integral](sims/orth_proj.py).
- [Exact Jacobi kernel and Sturm checks](sims/jacobi_kernel.py): 54 independent integral/kernel agreements and 1,240 rank triples through d=16 (372 distinct parameter triples).
- [Ten Lean scalar identities](sims/AnticommutatorProjection135.lean), Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true, standard axioms only. No claim of formalization of the full analytic proof.

- A140 exact replay of all ten A135 Lean declarations, pinned blob `db5c0c4a44d5e65e0c2fc3be488d911263af5b87`, strict standard-only axioms.
- [A140 independent direct integral checker](sims/orthogonal_projection_exact_agent140.py): 96 exact polynomial identities, 768 distinct-point rational comparisons, covering all four rank-parameter parities and both m parities, including half-integer Jacobi weights; no author code used.
- [A140 arbitrary-list omission jet audit](sims/ProjectionOmissions140.lean): four strict standard-only Lean theorem reports for the sharp parameter threshold and derivative. Analytic/spectral proof remains mathematical, not fully Lean formalized.

One additional distinct nonauthor ACCEPT of the same frozen proof and final scoped literature clearance are required. Not included in verified count.

[Candidate record](../../results/records/eriksson-orthogonal-projection-anticommutator.md).
