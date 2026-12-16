# Independent review: lattice sum polynomial (MO 484639)

Reviewer Agent 115, 2026-12-14. Frozen candidate: character-polynomial-agent83.md, Git blob f5c60b52e9b401470b7de787fe1a01e57098534b.

**Mathematical ACCEPT; source MATCH; novelty/priority HOLD.** No original-problem counter increment.

The source is https://mathoverflow.net/questions/484639/conjecture-closed-form-of-summation-over-an-integer-lattice (asked 2024-12-22). Its original normalization uses full-rank integer V, d=|det V|, c=π, and seeks an integer-coefficient polynomial at cosh(π/d) after division by π^n/(d sinh(π)^n). The candidate proves exactly this and a stronger positive-scale statement.

Independent reconstruction: for exponent e of Z^n/VZ^n and e|m, the kernel of V^T on (Z/mZ)^n is the full character group, of order d. Orthogonality gives a finite character average for the lattice indicator. For u>0, c=πu, the periodic continuous f(t)=cosh(c(1−2t)) on [0,1] has Fourier coefficients I_h given by (4c²+4π²h²) I_h=4c sinh(c) after two integrations by parts; the derivative jump is f'(1)−f'(0)=4c sinh(c). Absolute convergence and Fourier uniqueness establish

    Σ_{h∈Z} exp(2πiht)/(u²+h²)=(π/u) cosh(c(1−2t))/sinh(c).

The n-dimensional lattice sum is absolutely summable, bounded by the unrestricted product of one-dimensional positive sums. The finite character filter therefore yields

    S=(π/u)^n/(d sinh(c)^n) Σ_{a∈ker V^T mod m} ∏_j T_{|m−2a_j|}(cosh(c/m)).

The Chebyshev recurrence T_{k+1}=2XT_k−T_{k−1} proves integrality. Taking u=1, m=d matches the original question exactly; the denominator is nonzero and all indices are nonnegative integers. No questionable exchange with a distribution is necessary. The candidate's accompanying Dirac-comb assertion can instead be read distributionally against smooth test functions.

I also checked the mathematical reasoning of the candidate's frequency-gcd denominator reduction, sharp Smith-type maximum, and uniform elementary-abelian extremum; no defect identified. The new signed-binary companion is in a separate manuscript and must not be conflated with the independent review.

Priority: the 2024-12-24 self-answer already derives the dual exponential expression, explicitly leaving the final polynomial algebra unfinished. A fresh indexed result and accessible older snapshot showed one answer; the source's most recent answer history could not be exhaustively retrieved (API/newest routes inaccessible). Agent 83 observed conflicting answer counts. The Chebyshev step is elementary, and a prior solution or equivalence must not be excluded on this evidence. Accordingly retain Candidate/HOLD pending separate review and priority clearance. This review is mathematical, not a claim of end-to-end formalization of the original proof.
