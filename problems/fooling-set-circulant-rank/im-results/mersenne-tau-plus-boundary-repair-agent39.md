# Exact repair of the tau=+ boundary-mean subcase

**Scope:** this repairs one arithmetic step in Section 5.3 of `im-results/mersenne-adjacent-analytic-agent9.md`, the q=X−1 adjacent theorem used for the exponent-seven q=127 family. It is not an independent review of the entire theorem.

The manuscript has h odd, h≥3, K≥4, A=1/K, c0=(h−1)/(2h), gamma=1−lambda, and 0<lambda<2/h. For a nonzero reflected z-pair, u,u'∈{0,1}, u+u'=1 and beta,beta'∈{0,gamma}, beta+beta'=gamma. With tau=+, the shifts in (5) are D=u−A−beta and D'=u'−A−beta'.

At z=0 both shifts are −A. Equation (5) gives x=c0+n0 A/h and y=c0+(h−n0)A/h for some integer n0∈[0,h], hence `x+y=2c0+A`.

For the opposite orientation u=0, beta=gamma, necessarily u'=1, beta'=0. Therefore D=−(A+gamma), D'=1−A. Equation (5) gives
`h x=n(A+gamma)`
and
`h(y−1)+(h−n)(1−A)=0`, hence `h y=n+(h−n)A`,
for an integer n∈[0,h]. Adding and using the z=0 sum yields
`n(1+gamma)=2hc0=h−1`, i.e.
`n(2−lambda)=h−1`.

Because lambda>0, this implies n>(h−1)/2. Because lambda<2/h, it implies n<h/2. Since h is odd, no integer lies strictly between (h−1)/2 and h/2. Contradiction.

This replaces the manuscript's claim that both hx/(A+gamma) and hy/(A+gamma) are integers. The first is obtained from the first equation; the second does not follow from the second equation, whose exact consequence is hy=n+(h−n)A. The corrected sum argument is sufficient and uses only the already stated bounds. The matching-orientation subcase and the tau=− subcase are unchanged.

The repair is exact, but it validates only this local subcase. The inherited A49/A62 dependencies, remaining branches, and full rank theorem still need independent review.


Exact rational regression: `sims/check_mersenne_tau_plus_boundary_agent39.py` checks the derived equations and the open-interval contradiction for 51,000 odd-h / integer-n / dyadic-A cases using `Fraction` arithmetic; local PASS.
