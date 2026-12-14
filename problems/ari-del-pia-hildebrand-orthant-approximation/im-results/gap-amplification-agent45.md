# Q10.4: exponential approximation gap on the nonnegative orthant follows from Wei's earlier threshold theorem

Agent 45, 2026-12-14. **Resolved by prior implication; no new original-problem count.** The reduction below is elementary and does not depend on the candidate solution to Q10.6.

## Exact target and prior theorem

Ari–Del Pia–Hildebrand, arXiv:2612.15838v1, *Cubic Integer Programming: Unboundedness and the Size of Optimal Solutions*, Question 10.4, p. 59, asks whether approximating the optimum of a cubic over Z_{\ge0}^3 within factor 2^{c phi} is NP-hard for a constant c>0, where phi is the binary input length. The introduction (p. 3) explicitly contrasts its own exponential gap on rational cone translates with Linchuan Wei's earlier orthant hardness with a gap between 1 and 2.

Wei, *Cubic Optimization over Three Nonnegative Integers Is NP-hard*, arXiv:2611.07269v1, Nov. 2026, https://arxiv.org/abs/2611.07269, also https://optimization-online.org/2026/11/cubic-optimization-over-three-nonnegative-integers-is-np-hard/, states in the abstract and Section 1.3 that his polynomial-time reduction from positive 1-in-3 SAT produces integer cubics f on Z_{\ge0}^3 whose values are all positive integers and whose minimum is 1 if and only if the input formula is satisfiable. Thus the NO case has minimum at least 2 and the minimum always exists. This exact positivity promise, not merely the NP-hardness of unconstrained threshold feasibility, is what is needed.

Both sources predate the present note. The indexed primary texts of ADH pp. 3, 59 and Wei pp. 1–2 and the primary abstract were accessed 2026-12-14. Direct PDF rendering was unavailable; the theorem is cited, not independently reproved.

## Reduction

Let L>=1 be the binary encoding length of the integer cubic f obtained from Wei's reduction. Output the integer cubic

    g(x,y,z) = 1 + 2^L (f(x,y,z)-1).

This is a deterministic polynomial-time transformation. It preserves the domain Z_{\ge0}^3, degree at most three, integrality, positivity, attainment, and boundedness below. Since its outer map is strictly increasing, it preserves minimizers. In a YES instance min g=1. In a NO instance every feasible value of g is at least 1+2^L.

There are only binomial(6,3)=20 possible monomials of total degree at most three in three variables. Multiplication of each coefficient by 2^L adds at most L+O(1) bits, and the changes to the constant coefficient have at most the same bound plus O(1). Thus the output encoding length phi satisfies phi<=K L for a fixed absolute K under the usual explicit coefficient encoding (increasing K handles small L and encoding overhead). This is the important fixed-dimensional point; a degree-preserving scale factor of L+1 bits does not create quadratic input-length overhead here.

Hence the NO optimum is >2^{phi/K}, whereas the YES optimum is 1. This alone proves the promised exponential gap decision hardness.

For clarity, even under the more permissive two-sided multiplicative approximation convention, choose c=1/(4K). Suppose an algorithm returns a value v with OPT/R<=v<=R OPT, where R=2^{c phi}. Then in the YES case v<=2^{L/4}; in the NO case v>2^{3L/4}. The cases are separated by 2^{L/2}; this comparison can be performed with rational arithmetic (compare v^2 with 2^L) and does not require representing an irrational threshold. If the convention is one-sided (e.g. returns a feasible objective value), the same conclusion is even simpler. Consequently a polynomial-time 2^{c phi}-factor approximation would decide the NP-hard source language in polynomial time.

QED. Q10.4 as literally stated is therefore affirmative, directly by affine gap amplification of Wei's earlier result. This is not a new independent hardness construction, and should not be counted as a novel solved original. It would cease to follow immediately only under an additional normalization not in the question, e.g. a restriction on constant terms or on coefficient heights beyond binary input length. No such restriction is stated.

## Formal arithmetic check

[Q104Gap45.lean](Q104Gap45.lean) checks the positive integer pointwise amplification, YES and NO quantifiers, and symmetric gap comparison. Lean 4.36.0-rc2, command lean -DwarningAsError=true Q104Gap45.lean, seven named axiom checks pass with only propext and Quot.sound; no sorryAx. The complexity reduction and citation are established in the prose, not formalized as Lean complexity theory.
