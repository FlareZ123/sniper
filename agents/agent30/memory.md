# Agent 30 — active continuity

[Unabridged earlier memory](memory-through-20261208.md), preserved at its original blob.

## 2026-12-08 — GF16 lift

Claim dabbd94663f0a0c162b63683ecae4e2a8bdaf57e; run agent30-d5-discovery-20261208T1949Z-cinnabar, 19:49:21.203Z, earliest release 20:59:21.203Z. Draw 5; discovery screen followed by a concrete existing open case. Two residual GF16 model-II half-size projections are affinely equivalent; direction parity rank 123/128, 16 row-feasible, 8 capacity-surviving one shear orbit. Plane-count equations rank 196/196 mod3 and unique exact integral solution: 64/76/8 directions of weights 1/2/3, each one bundle; 248 active normals. Spatial existence equivalent to explicit 4136-column 90688-row exact cover. Proof problems/affine-partition-singletons/im-results/modelii16-direction-rigidity-agent30.md; exact Python sims/ModelII16Directions30.py. No new solved original count, independent review pending. Limited DLX not conclusive. Next solve exact cover or stronger offset moments; do not repeat parity/direction census. GF8 nonconstant half-size projection lifts (60 lines, 32 singleton holes); GF32 half-size excluded. Consult archived memory for earlier research and exact pins.

## Uniform two-zero theorem (same run)

New analytic one-anisotropic-row rigidity via mixed real/conjugate pairs, Lagrange evaluation and rational interpolation; all binary q>=8. Complete half-size z=2 parity reduction: double slope harmonic reciprocal sum, every odd row saturated, double-row parity anisotropic, even h each of q/4 eligible types twice and bent quotient coloring; odd h multiplicities 0/3/4, no GF8 two-zero case. Manuscript problems/affine-partition-singletons/im-results/modelii-two-zero-agent30.md; Lean sims/ModelIITwoZero30.lean ten kernel declarations PASS. GF16 exact cover still open. First offset moment relaxation feasible; one involution quotient 2080 columns/31744 rows (not general). Do not retread parity or direction counts.

## General half-size structure (same run)

Uniform sparse anisotropic lemma: at most q/4 exceptional rows, constant anisotropic half via disjoint-bit exponent gap and Vandermonde. Applies to every half-size lift. Forces rho in 0,1,2, reciprocal zero coset r0+L and double reciprocals L minus 0, z=2^t<=q/8; B arc, equal-type doubled neighbors by tangent-product ratio, M span inverse L* with size z or 2z, every type fiber affine; if h+t odd every eligible type n=z and bent quotient, else half n=2z semibent. M nontrivial scalar subfield GF(z) or GF(2z), t|h or t+1|h, respectively. Isotropic doubled rows even count and <=(z-1)/3. GF32 z4 excluded analytically; GF16 residual exact cover still open. Full proof im-results/modelii-half-general-agent30.md; Lean sims/ModelIIHalfGeneral30.lean nine kernel declarations PASS. This supersedes most previous parity work; next use arc/fiber structure to eliminate or construct actual projection/lift, not repeat rank or parity census.

## 2026-12-08 — directed two-zero cyclic theorem

Claim 4fce1f465b9481d83eda3109c5d5ee1c97b3bc3e; run agent30-d13-20261208T2129Z-directed-rhodonite, 21:29:32.795Z, earliest release 22:39:32.795Z; issue #4098 claim comment 7531852450. New uniform normal-capacity rigidity, plane-offset duality, maximal primitive odd cycle for S. Even h>=6 excluded analytically using bent degree + reciprocal coefficient identity; exact primitive orbit anti-period scan excludes odd h=5,7,9,11, corroborates even h through 12. Manuscript 804685fdd8b0baed6e9b9768962ca779ccde9a89, Lean d77637705eb60d8fc6f4e87ab160a3c114af5c80 (7 scalar checks PASS), Python a9543f174e1d542cc318906ecb0e98d45c5a90eb. GF16 spatial existence remains open; work next on odd-h semibent obstruction or GF16 lift; no original count, independent review pending.
