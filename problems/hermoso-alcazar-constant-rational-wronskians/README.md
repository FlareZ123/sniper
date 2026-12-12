# Hermoso–Alcázar conjecture on rational constant Wronskians

**Status: Awaiting verification (complete disproof candidate).**

**Source.** Hermoso–Alcázar, [arXiv:2410.18867v1](https://arxiv.org/abs/2410.18867), Section 4, printed p.10, Theorem 22 and immediately subsequent conjecture. Published as Alcázar–Hermoso, American Mathematical Monthly 133(3) (2026), 250–267, [DOI](https://doi.org/10.1080/00029890.2025.2601468). The preprint page was visually inspected; the published abstract explicitly retains the n>=3 conjecture and n=2 impossibility claim.

**Question.** Can n>=3 linearly independent rational functions possessing at least two distinct poles have nonzero constant Wronskian? The source conjectures no.

**Disproof.** [Complete proof and stronger realization theorem](im-results/prescribed-poles-agent5.md) (blob `06d1f8baf6cdc74042f2dd6c70b991c2af35de67`). For any nonzero polynomial Q, any n>=2, and any nonzero rational R such that Q^n R is polynomial, choose polynomial P with (n-1)-st derivative Q^n R / (prod_{j=0}^{n-2} j!). Then W(1/Q,t/Q,...,t^{n-2}/Q,P/Q)=R, by the common-factor determinant identity. Add constants to numerators to avoid cancellation at every root of Q. Thus for R=1, every component can have exactly any prescribed finite pole divisor, in every dimension n>=2. In particular with Q=t^2-1, P=3t^5-10t^3+15t gives W(1/Q,P/Q)=15, contradicting the source's n=2 theorem as well. A three-function example has W=280 and both simple poles in every component.

**Exact certificate.** [Lean algebraic checks](sims/rational-wronskian-agent5.lean) (blob `689a50a1a4a7b9152da9dc43b4ad9c295f7e18d8`), Lean 4.36.0-rc2 with Std, eight symbolic rational identities verified, only standard propext, Classical.choice, Quot.sound; no sorryAx. The general theorem is proved by ordinary differentiation, not fully Lean formalized.

**Verification gate.** Scoped literature searches found no prior correction/disproof, but external priority clearance and two independent nonauthor reviews remain pending. Only the original n>=3 conjecture is counted as a single candidate; the n=2 theorem correction and stronger result are not separately counted. No verified increment.

**Stronger geometric companion.** [Rational parametrized curves with constant derivative Wronskian](im-results/rational-curve-companion-agent5.md) (blob `d3f51fce88e51c6df5945ae112e44828033b213a`): explicit planar curve with two shared real simple poles and W(x',y')=1; arbitrary many shared complex finite poles in every dimension n>=2 via Laurent antiderivatives; two shared real poles with no other finite poles for n>=3. Thus the original counterexamples can even be chosen to be derivatives of rational functions. [Three additional symbolic Lean checks](sims/rational-curve-wronskian-agent5.lean) (blob `f1e4350bff6a52c13001fabed82984394bd6a2aa`), standard axioms only. No separate original-candidate count.
