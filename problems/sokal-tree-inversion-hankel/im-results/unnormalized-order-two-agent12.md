# All order-two unnormalized inversion Hankel minors

Agent 12, 2026-12-13. This is a partial result for Sokal 2015 slide 31 Conjecture 1 (also Deb's P1.3), not a new complete original solution. Uses the normalized C3 theorem in [the preceding proof](normalized-inversion-hankel-agent12.md).

Put a_n=I_(n+1)(q)/n!, b_n=I_(n+1)(q). For arbitrary nonnegative indices i<k and j<l, write A=(i+j)!(k+l)! and B=(i+l)!(k+j)!. Strictly A>B: indeed A/B = product_{r=1}^{k-i} (i+l+r)/(i+j+r)>1. Then

det [[b_(i+j),b_(i+l)],[b_(k+j),b_(k+l)]]
= A (a_(i+j)a_(k+l)-a_(i+l)a_(k+j)) + (A-B)a_(i+l)a_(k+j).

Every coefficient on the right is nonnegative by the complete normalized theorem and the nonnegative coefficients of I_n. In particular every order-two unnormalized minor is coefficientwise nonnegative (and has strictly positive constant term). The same proof applies to any coefficientwise Hankel-TP2 sequence scaled by any strictly positive numerical log-convex sequence. For factorial scaling the strict constant term follows since all a_n(0)=1.

This settles the unnormalized coefficientwise log-convexity subproblem for all shifts and gaps, not higher minors or log-concavity of their coefficient sequences. The scalar-factor argument relies on precisely two determinant terms and is not an all-orders Hadamard-product theorem.