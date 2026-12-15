# Independent audit of the boundary-mean branch in the Mersenne-adjacent proof

**Scope:** Section 5.3 of `im-results/mersenne-adjacent-analytic-agent9.md`, the q=X−1 theorem used for the exponent-seven q=127 family. This checks the three boundary-mean orientation cases and repairs one arithmetic step. It is not an independent review of the full theorem or its A49/A62 dependencies.

Use the manuscript's notation: h odd, h≥3, K≥4, A=1/K, c0=(h−1)/(2h), gamma=1−lambda, and 0<lambda<2/h. The p-adic denominator premise is that lambda (and gamma) has reduced p-power denominator p^t>h, while the means at z=0 have p-adic denominator at most h. For a nonzero reflected z-pair, u,u'∈{0,1}, u+u'=1 and beta,beta'∈{0,gamma}, beta+beta'=gamma. With tau=+, the shifts are D=u−A−beta and D'=u'−A−beta'; with tau=−, they are D=A−2x+u−beta and D'=A−2y+u'−beta'.

## tau=+ matching orientation

For u=0, beta=0, u'=1, beta'=gamma, the shifts are D=−A and D'=lambda−A. The latter is nonzero because lambda has odd p-power denominator p^t>h, whereas A has only a power-of-two denominator. Equation (5) gives hx=nA, so x=nA/h≤A. The z=0 equations give x≥c0, but c0≥1/3>A≤1/4. Contradiction.

## tau=+ opposite orientation: correction

At z=0 both shifts are −A. Equation (5) gives x=c0+n0 A/h and y=c0+(h−n0)A/h for some integer n0∈[0,h], hence `x+y=2c0+A`.

For the opposite orientation u=0, beta=gamma, necessarily u'=1, beta'=0. Thus D=−(A+gamma), D'=1−A. Equation (5) gives
`h x=n(A+gamma)`
and
`h(y−1)+(h−n)(1−A)=0`, hence `h y=n+(h−n)A`,
for an integer n∈[0,h]. Adding and using the z=0 sum yields
`n(1+gamma)=2hc0=h−1`, i.e.
`n(2−lambda)=h−1`.

Because lambda>0, this implies n>(h−1)/2. Because lambda<2/h, it implies n<h/2. Since h is odd, no integer lies strictly between (h−1)/2 and h/2. Contradiction.

The manuscript's original claim that both hx/(A+gamma) and hy/(A+gamma) are integers is not implied by (5): the second equation gives hy=n+(h−n)A. The corrected sum argument is sufficient.

## tau=− branch

At z=0 the shifts are A−2x and A−2y. If both vanish, x=y=A/2 and x+y=A. If exactly one vanishes, say the first, then O=L. From LL'=0 and OO'=0, L must be zero; hence x=c0, while D=0 also gives x=A/2, impossible since A/2<c0. If neither vanishes, (5) gives
`(h−2n)x=hc0−nA` and `(2n−h)y=hc0−(h−n)A`; adding yields x+y=A. Thus in every possible z=0 case, x+y=A.

For a nonzero z-pair, exactly one zero shift is impossible by the same product argument: it forces L=0, x=u, and D=0 then forces A=u+beta∈{0,gamma,1,1+gamma}, contrary to 0<A<gamma<1.

If both shifts are nonzero, reflect if necessary so beta=gamma and beta'=0. Then
`D=A−2x+u−gamma`
has reduced p-power denominator p^t>h, while hL is p-integral. Equation (5), `hL+nD=0`, forces p^t|n. Since 0≤n≤h<p^t, n=0. Hence L=0 and x=u. The second equation gives L'+D'=0, i.e. O'=0; because tau=− and beta'=0, this gives y=A. Combining with x+y=A from z=0 yields x=0 and u=0. Returning to z=0, the first equation (5) now has L=−c0 and D=A, so its integer n0 must be
`n0=hc0/A=K(h−1)/2>h`,
contrary to n0∈[0,h].

Thus the full boundary-mean branch (matching tau=+, opposite tau=+, and tau=−) is accounted for, with the tau=+ opposite-orientation arithmetic repaired. This does not certify the other sections or inherited A49/A62 lemmas.

## Exact exceptional arithmetic

For X=128 and q=127, the full list of odd prime powers P=p^a<128 with a≥2 is P=9,25,27,49,81,121,125. The exact formula 128+127P−p^(a−2) gives ranks 1270,3302,3554,6350,10406,15494,15998 in that order. The A62 upper construction specializes to the same expression because X−q=1.

The exact rational regression `sims/check_mersenne_tau_plus_boundary_agent39.py` enumerates this list and checks the boundary equations and open-interval contradiction for h odd from 3 through 201, K∈{4,8,16,32,64}, and n=1..h (51,000 exact rational cases).
