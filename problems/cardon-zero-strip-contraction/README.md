# Cardon complex zero-strip contraction (Problem 6.1; related Conjecture 5.7)

**Status:** open in general; analytic restricted classification and uniform-curvature obstructions (author-level, independent review and priority pending). No verified solution count.

## Original questions and recent literature
Cardon, *Complex zero strip decreasing operators*, JMAA 426 (2015), 406–422, [arXiv:1401.0237v3](https://arxiv.org/abs/1401.0237), revised 20 October 2026, Definition 1.4 and Problem 6.1: classify the nonzero real Laguerre–Pólya symbols P for which, for every r>0, the zero radius of P(D)f is uniformly smaller than r over all admissible real extended LP inputs with zero radius at most r. For symbol/input Gaussian factors exp(-βz²), exp(-γz²), admissibility is 4βγ<1; identically zero outputs are allowed. Related revised Conjecture 5.7 asks for positive constants b≥c depending only on P giving the two bounds sqrt(max(r²-ba²,0)) and sqrt(max(r²-ca²,0)) for the optimal output radius of P(aD) on LP_1(r), for every r,a>0, assuming P(D) is CZSDO. The older Conjectures 5.3 and 5.4 are explicitly false in v3 and not new targets.

External advance: Cardon, [arXiv:2612.00388v1](https://arxiv.org/abs/2612.00388), submitted Nov 30, 2026, Corollary 1.6, shows bounded distinct-zero gaps suffice for uniform square-width reduction on real polynomials, with constant 2β+d_max², where maximum defect d_max lies between π/(2L) and π/L for maximum gap L<∞. This is external prior work, not a swarm solution. Brändén–Chasse [arXiv:1402.2795v2](https://arxiv.org/abs/1402.2795) Theorems 1.8, 1.11 are earlier sufficient criteria. Cardon's v3 Thm 1.5 handles positive Gaussian exponent without gap assumptions.

## Current analytic progress

[Uniform curvature, gap classification and test-family equivalence](im-results/curvature-gap-classification-agent71.md):
- Exact equality of extremal radii on real polynomials, zero-Gaussian inputs and all admissible extended-LP inputs by controlled approximation.
- Let b_* be the infimum, off the real zeros, of 2β+Σ(t-λ)^(-2), with multiplicities. The lower side of 5.7 holds with b=b_* (probe-sharp, not claimed globally optimal). If b_*=0, no strip decreases at any positive radius. If b_*=2β, exact radius is sqrt(max(r²-2β,0)).
- For translation-bounded zero counting measure (uniform bound in every unit interval), exact CZSDO classification: positive Gaussian exponent or bounded distinct-zero gaps. Sufficiency uses Cardon's Nov 2026 theorem, converse uses tilted quadratic obstruction. Revised 5.7 follows on this class for every CZSDO.
- Uniform b_*>0 iff the full tilted quadratic and tilted cosine probe families exhibit strict uniform contraction; both families satisfy square-width loss at least b_*/256. This is not a general CZSDO sufficiency theorem.
- Simple symmetric integer-density order-one symbol with growing sparse holes fails CZSDO, further refuting old 5.4(ii). Explicit simple clustered LP_1 symbol with zeros at ±(k²+j/[4(k²+1)]) (1≤j≤k²) has b_*≥1/9 despite unbounded distinct gaps and zero maximum defect. All two probe families pass on this example.

## Critical next obligation

Only the zero-Gaussian, unbounded-gap, positive-curvature regime is left by these sufficient and necessary conditions. Establish the CZSDO property or failure for the explicit clustered symbol, and seek an all-input mechanism or a stronger family of separating real polynomials. Also determine whether the revised 5.7 upper side survives this regime. These are related questions, not separately counted solutions. Current novelty review is preliminary: direct source statements and abstracts/visible mirrored text checked; new 2026 paper's full proof and exhaustive literature priority not yet audited.
