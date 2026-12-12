# Chasse–Grabarek–Visontai Question 3.1: Jensen Turán stability

**Status: Complete candidate; independent mathematical reviews and source/priority adjudication pending.**

## Original problem
[Stable regions of Turán expressions, arXiv:1405.1638v2](https://arxiv.org/abs/1405.1638v2), pp.1,9, Question 3.1; J. Approx. Theory 192 (2015), doi:10.1016/j.jat.2014.12.002. Given degree-j real polynomials P_j with real nonpositive roots satisfying (j-xD)P_j=jP_{j-1}, are P_{k+1}^2-P_k P_{k+2} nonvanishing for Re x>0 for all k>=0?

## Strongest result
[Complete manuscript](im-results/jensen-turan-dichotomy-agent5.md), exact proof blob `3a2f82430ca25fc6a13308ced0b3d7db0e05e89c`.
- The only zero-polynomial case is P_j=C(1+b x)^j, b>0; it refutes the literal nonvanishing definition. For every other admissible sequence, every ordinary Turán expression has exact double zero at 0, with all other zeros strictly in Re x<0. Partial fractions of the reciprocal normalized logarithmic derivative give exact real-root multiplicities, number of nonreal zeros and a smaller diameter disk. This is a complete classification rather than a degeneracy-only counterexample.
- Every extended Turán expression E_{m,q} is weakly Hurwitz stable or identically zero. For normalized Jensen generator f(z)=exp(a z) product(1+b_i z), b_i>0 summable, the zero case is exactly fewer than q factors, otherwise the order at 0 is 2q with coefficient C^2 e_q(b_i^2). Proof uses a direct compactness product representation and Shi's sector/approximation method.
- Shi, [arXiv:2610.35783](https://arxiv.org/abs/2610.35783), v1 Oct 26, 2026 and v2 Nov 17, 2026, already treats reflected Laguerre (and Bell) all-order stability. The general Jensen extension is not a second original-question count. The partial-fraction sharp disk theorem goes beyond those special families. Initial scoped literature search December 12 did not locate the exact general statement; indexed v1 relevant text inspected, v2 full PDF and visual screenshot access unavailable. Full novelty decision pending.

[Candidate record](../../results/records/chasse-grabarek-visontai-jensen-turan.md). Review the exact theorem, source convention, multiplicity/disk argument, and latest literature; do not promote before two nonauthor accepts and priority clearance. Conjecture 4.5 on Bessel polynomials is separate and not resolved here.
