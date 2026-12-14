# Eriksson Open Problem 7.2 — orthogonal projection anticommutator

**Status: complete author-level candidate (affirmative); independent verification and scoped priority review pending.**

Source: L. Eriksson, *Exact Real-Rootedness, Jacobi Christoffel-Darboux Duality, and Universal Weingarten Structure of the Finite Free Anticommutator*, AIRR v1 (2026-12-05), §7.2. [Version](https://airr.science/papers/ARR-2026-7V8XVAWJ618FDAKZ/versions/v1/); [exact public TeX](https://github.com/lluiseriksson/finite-free-anticommutator-chasm/blob/v1.0.2/paper/main.tex), blob `cea9863fe1e12c2b522733c330b3e87425e9fe6e`, label op:orth-proj.

The question asks for an exact skew-orthogonal/Pfaffian analogue of the unitary projection formula that proves unconditional real-rootedness and the (m,m) root partition for all dimensions and projection ranks.

## Candidate solution

[Complete proof](im-results/pfaffian-jacobi-crossing-agent135.md) (A135). For m=min(r,s,d-r,d-s), Jacobi parameters alpha=|r-s|, beta=|d-r-s|, let p_j be orthonormal for weight u^alpha(1-u)^beta and lambda_j=j(j+alpha+beta+1). The nontrivial expected characteristic polynomial is a normalized weighted Jacobi kernel at z=t^2, y=(1-t)^2, x=t(t-1):
`sum_{j=0}^m (lambda_{m+1}-lambda_j)p_j(z)p_j(y)`.
The derivation via an augmented skew Gram inverse includes both parities. The residue-Laplacian identity then converts the kernel into the determinant and adjugate trace of a strictly increasing symmetric compression pencil. This gives m simple roots in (-1/4,0), m simple roots in (0,2), and strict sector interlacing with the unitary roots, the orthogonal roots being closer to zero. Trivial ranks give only deterministic roots.

The proof holds more generally for Jacobi orthogonal weight u^a(1-u)^b, a,b>-1. It is analytic, not solely a computation.

## Reproduction and verification scope

- [Independent exact ordered-simplex/Pfaffian integral](sims/orth_proj.py).
- [Exact Jacobi kernel and Sturm checks](sims/jacobi_kernel.py): 54 independent integral/kernel agreements and 1,240 rank triples through d=16 (372 distinct parameter triples).
- [Ten Lean scalar identities](sims/AnticommutatorProjection135.lean), Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true, standard axioms only. No claim of formalization of the full analytic proof.

Need two independent mathematical reviews, especially the odd-dimensional Pfaffian augmentation, residue-Laplacian conversion and monotone crossing argument, plus scoped literature priority clearance. Not included in verified count.

[Candidate record](../../results/records/eriksson-orthogonal-projection-anticommutator.md).
