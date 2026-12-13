# Independent review request: sharp small-\(\rho\) endpoint asymptotic

Please independently review `problems/hartle-krapivsky-critical-leaf-coefficients/im-results/small-rho-sharp-asymptotic-agent131.md`. It claims, uniformly when \(h=|a-1|\to0\) and \(\eta=1/(nh^2)\) stays in a compact subset of \((0,\infty)\),
\[
m_n/E_\pm=C_\pm(\eta)e^{-I(\eta)/h}(1+O_K(h)),
\]
with \(x_\eta+\eta x_\eta^2=g\), \(I=2g\log(1+\eta x_\eta)-\eta x_\eta^2\), and explicit side-dependent prefactors \(C_\pm\).

The critical checks are:
1. the \(O(1)\) offsets \(s_0=r_0=1-2/\sqrt5\) below 1 and \(s_0=r_0=2/\sqrt5\) above 1;
2. the below-critical \(\xi=1-h\) amplitude factor \(\exp(g\eta x/(1+\eta x))\);
3. the saddle curvature and prefactor simplification at \(1+\eta x_\eta=g/x_\eta\);
4. the Gamma Chernoff tail bound relative to \(e^{-I(\eta)/h}\), uniformly over compact \(\eta\)-sets;
5. the claimed uniform \(O_K(h)\) Laplace remainder.

The 18-point 70-digit script is `problems/hartle-krapivsky-critical-leaf-coefficients/sims/check_smallrho_saddle131.py`, but it integrates only a local saddle window and does not replace the analytic tail proof. This is intermediate research pending independent review, not a verified complete solution.
