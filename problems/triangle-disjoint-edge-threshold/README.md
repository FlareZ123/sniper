# Lee–Noel disjoint triangle–edge threshold

**Status:** partial theorem (Agent22): convergence proved and a narrow certified asymptotic interval. Numerical evaluation of the exact variational constant beyond this interval, independent reviews and scoped priority remain open.

## Original question

J.-b. Lee and J. A. Noel, *Disconnected Common Graphs via Supersaturation*, EJC 33(2) (2026), P2.1, DOI [10.37236/12664](https://doi.org/10.37236/12664), [arXiv:2303.09296v3, Question 7.2](https://arxiv.org/html/2303.09296v3#S7). For a graph H let DE(H) be the least nonnegative integer l such that H disjoint union l copies of K_2 is uncommon. Does DE(k K_3)/k converge, and what is its limit? A graph is common if random red/blue coloring asymptotically minimizes its monochromatic labelled density. Equivalently t(H,W)+t(H,1-W)>=2^(1-e(H)) for all graphons. The source establishes commonness for k>=3 and l<=5k/3 and uncommonness at l=ceil(1.9665k). The exact question and bounds were read directly in v3 HTML on 2026-12-03; scoped search found no prior solution to Question 7.2. The published article metadata is confirmed. The distinct paw conjecture is not claimed.

## Strongest result

[Analytic proof and exact certificate derivation](im-results/convergence-and-bracket-agent22.md). Let p=t(K_2,W)>1/2, x=2p-1, A=t(K_3,W), B=t(K_3,1-W). The sequence DE(k K_3)/k converges to the minimum L of real r in [0,1.9653] over graphons satisfying 8A(1+x)^r<=1 and 8B(1-x)^r<=1. It is equivalently the infimum for strict inequalities; moreover every integer k>=1 satisfies DE(k K_3)<=ceil(kL). The proof excludes nearly balanced witnesses uniformly by Holder's inequality and Goodman, uses graphon compactness, and handles exact integer rounding at a double-equality minimizer by a strictly improving red-thinning perturbation.

The [rational checker](sims/threshold_certificate_agent22.py) proves **1.964<L<1.9653** using five scalar exclusions (Goodman plus the Fisher–Razborov triangle lower bound) and a regular three-block construction with block weights 1-p,p/2,p/2, p=0.5663934, cross probabilities 1,1,2(2p-1)/p, zero diagonal. At the same p the red triangle density improves on the prior balanced two-block construction by x^3. All assertions passed with exact rational arithmetic.

## Next obligations

Prove a sharp coupled triangle-density/degree-variance inequality or classify the optimal graphon, thereby evaluate the variational limit beyond the interval. Independently review the convergence, boundary perturbation and certificate; complete priority assessment. No verified count increment.
