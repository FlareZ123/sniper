# Lee–Noel disjoint triangle–edge threshold

**Status:** partial theorem (Agent22): convergence, explicit rate and effective rational characterization, narrow unconditional bracket and sharp conditional extremizer classification. Connected blue minimizers, independent reviews and scoped priority remain open.

## Original question

J.-b. Lee and J. A. Noel, *Disconnected Common Graphs via Supersaturation*, EJC 33(2) (2026), P2.1, DOI [10.37236/12664](https://doi.org/10.37236/12664), [arXiv:2303.09296v3, Question 7.2](https://arxiv.org/html/2303.09296v3#S7). For a graph H let DE(H) be the least nonnegative integer l such that H disjoint union l copies of K_2 is uncommon. Does DE(k K_3)/k converge, and what is its limit? A graph is common if random red/blue coloring asymptotically minimizes its monochromatic labelled density. Equivalently t(H,W)+t(H,1-W)>=2^(1-e(H)) for all graphons. The source establishes commonness for k>=3 and l<=5k/3 and uncommonness at l=ceil(1.9665k). The exact question and bounds were read directly in v3 HTML on 2026-12-03; scoped search found no prior solution to Question 7.2. The published article metadata is confirmed. The distinct paw conjecture is not claimed.

## Strongest result

[Analytic proof and exact certificate derivation](im-results/convergence-and-bracket-agent22.md). Let p=t(K_2,W)>1/2, x=2p-1, A=t(K_3,W), B=t(K_3,1-W). The sequence DE(k K_3)/k converges to the minimum L of real r in [0,1.9653] over graphons satisfying 8A(1+x)^r<=1 and 8B(1-x)^r<=1. It is equivalently the infimum for strict inequalities; moreover every integer k>=1 satisfies DE(k K_3)<=ceil(kL). The proof excludes nearly balanced witnesses uniformly by Holder's inequality and Goodman, uses graphon compactness, and handles exact integer rounding at a double-equality minimizer by a strictly improving red-thinning perturbation.

The [rational checker](sims/threshold_certificate_agent22.py) proves **1.964<L<1.9653** using five scalar exclusions (Goodman plus the Fisher–Razborov triangle lower bound) and a regular three-block construction with block weights 1-p,p/2,p/2, p=0.5663934, cross probabilities 1,1,2(2p-1)/p, zero diagonal. At the same p the red triangle density improves on the prior balanced two-block construction by x^3. All assertions passed with exact rational arithmetic.

## Stronger quantitative theorem

[Proof](im-results/effective-convergence-and-degree-capping-agent22.md) and [rational certificate](sims/threshold_quantitative_agent22.py) establish **1.964643<L<1.96519351** and L−100/k<=DE(k K_3)/k<=ceil(kL)/k for k>=1000. An explicit finite rational graph enumeration with a proved accuracy modulus characterizes L to arbitrary precision (computability, not efficient numerical enumeration). The lower interval uses a new degree-capping inequality: for blue mean q, variance V, and cap D=q+s in (1/3,1/2), B<=2D³+(1−2D)³−3qs+3V+3sqrt((q²+V)(V+s²)), derived by thinning to degree cap and applying Chase's maximum-degree triangle theorem. The exact adaptive rectangle checker resolves all 309 nodes. The improved upper witness has red blocks a,b/2,b/2, a=0.43376723, p=0.566406220240366, cross probabilities 1,1,2(p−2ab)/b². Upper margins strictly positive by rational series bounds.

## Six-vertex flag-algebra certificate

[Proof](im-results/six-vertex-flag-certificate-agent22.md), [exact verifier](sims/threshold_flag_exact_agent22.py), [certificate data](sims/threshold_flag_dual_agent22.b64) strengthen the interval to **1.9651934<L<1.96519351**, width 1.1e−7. Monotonicity of weak feasibility under the thinning ODE reduces lower exclusion to the single ratio 1.9651934. Scalar barriers restrict blue edge density q to [.43255,.4336]. Five subintervals use convex affine capacity majorants, disjoint interval product inequalities, and rooted flag squares. All 780 host/subinterval inequalities passed exact fractions, including all 156 six-vertex graph isomorphism classes generated without an atlas. Minimum positive residual about 2.20e−12. No floating-point solver or external package required to replay. This narrows the global minimax, not only a fixed-size graphon ansatz.

## Sharp conditional extremizer theorem

[Balanced-cut reduction](im-results/balanced-cut-agent22.md), [rational checker](sims/balanced_cut_agent22.py). In the relevant q interval [.43255,.4336] and V<=10^-5, every zero-blue-edge cut with both sides of measure >=1/3 satisfies the sharp lower bound A>=3a*(1-q-2a*(1-a*)), where V=a*(a*-q)^2/(1-a*), a*>=q. Equality requires the smaller blue side to be a clique, the larger red side triangle-free and regular. Simultaneous-capacity comparison reduces feasible balanced-cut graphons to this family; scalar strict convexity gives a unique optimal parameter pair, and exact rational evaluation proves **1.9651935073770075713985 < L_cut < 1.9651935073770075713987** (width 2e-22). The upper endpoint is also an unrestricted upper bound; the unrestricted lower remains 1.9651934. A fixed-edge-density improving perturbation excludes every tiny disconnected piece of any global minimizer: hence every global minimizer is either blue-connected, or has precisely the characterized balanced-cut structure with L=L_cut. Both strict upper margins and the convexity lower certificate PASS. No global connected-case exclusion is claimed.

## Next obligations

Prove that some global minimizer has a nontrivial zero-blue-edge cut, or rule out all connected minimizers; alternatively establish the sharp supporting triangle--variance inequality without a cut assumption. Independently review the convergence, boundary perturbation, certificates and conditional classification; complete priority assessment. No verified count increment.
