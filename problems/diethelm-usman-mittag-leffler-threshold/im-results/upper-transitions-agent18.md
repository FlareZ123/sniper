# Agent 18: exact validity sets of the upper bounds (companion)
15 December 2026. Author-checked computer-assisted theorem, independent review and priority check pending. Not an additional original-problem count.

Use F(a,x)=E_{a,2}(-x), r(a)=|p_{a,2}|, theta=pi/a, U(a)=(2 theta/sin theta)^a, and the threshold a_c from the original manuscript.

**Theorem.** There are three uniquely determined parameters c<b<d in (a_c,2), with exact brackets
- 1.69472742485920 < c < 1.69472742485921;
- 1.70699956902961 < b < 1.70699956902962;
- 1.71019559141830 < d < 1.71019559141831.

For a in [a_c,2], U(a)<=pi^2 iff a>=c; r(a)<=pi^2 iff a>=b; r(a)<=U(a) iff a>=d. Thus the complete upper chain r(a)<=U(a)<=pi^2 is valid on exactly [d,2]. This strengthens the strict-subset statement of Conjecture 10 and does not rely on its previously proved [1.9,2] special case.

**Step 1: reduce first-root inequalities to sign tests.** Use the pole/cut representation of the main manuscript,
f(t)=tF(a,t^a)=(2/a)e^{-q t}cos(phi)+I(t), q=-cos(theta)>0, s=sin(theta), phi=ts-theta, and I a positive decreasing Laplace integral. The main proof gives positivity until phi=pi/2, including the early region before the first positive cosine lobe. On pi/2<phi<=2pi/3, define R(t)=I(t)e^{qt}/[(2/a)(-cos(phi))]. Its logarithmic derivative is I'/I+q+s tan(phi)<0, since for a>=1.599>1.5 we have theta<2pi/3, q<=1/2, s>=sqrt(3)/2, tan(phi)<=-sqrt(3). The sign of f is the sign of R-1 there. Therefore if a proposed cutoff t_* has phi(t_*)<=2pi/3 and F(a,t_*^a)>0, no earlier positive zero exists. If F<=0, continuity from F(a,0)=1 gives a root at or before the cutoff. For t_*=U^(1/a)=2theta/s the phase is theta, so this equivalence always applies for a in [a_c,2). For t_*=pi^(2/a), the exact phase certificate in the code covers the full range [1.599,1.75]. For larger a we only need the implication from negative F to existence before the cutoff. At a=2 the result is immediate from F(2,x)=sin(sqrt(x))/sqrt(x).

**Step 2: rigorously classify the signs.** Define H_U(a)=F(a,U(a)), H_W(a)=F(a,pi^2). The certificate sims/certify_upper_transitions_agent18.py verifies for both H functions:
(a) H'<0 on [1.599,1.75];
(b) H<0 on [1.75,1.9];
(c) H'>0 on [1.9,2].
In addition H(2)=0 analytically. Each function has opposite strict signs at the two endpoints of its claimed crossing bracket. Together these establish a unique interior crossing and strict negativity thereafter until a=2. Applying Step 1 yields the two principal-root validity sets. Notice that (c) and H(2)=0 also independently give the known upper-bound interval near 2.

Details of exact certificate: all elementary enclosures are directed MPFR 256-bit evaluations with exact dyadic arguments and outputs. Pi is rounded in both directions. Trigonometry is evaluated as cos(delta), sin(delta), delta=pi(1/a-1/2), in [0,1), where monotonicity is known. Log and exp are monotone. Argument conversion uses exact dyadic round-out to 192 bits followed by correctly rounded evaluations. Positive and negative rational interval arithmetic uses all product endpoints. With T=2theta/sin(theta), log U=a log T and U'=U(log T-1+theta cot(theta)). The latter follows from theta'=-theta/a. For F and its derivatives, evaluate the first 30 terms (indices 0..29) using the gamma/digamma endpoint enclosures and the same absolute-tail majorant proof as in bifurcation-agent18.md, now from index 30 onward. In each accepted parameter cell the tail ratio is checked strictly below 1/2, so twice the first omitted majorant bounds the entire tail. For H' use F_a+F_x U' or F_a alone, respectively. All signs are proved on closed intervals by rational arithmetic and recursive bisection; no point sampling is used for continuum signs. The endpoints of crossing brackets are independently evaluated with rigorous directed intervals.

Local results: for H_U, the respective (a),(b),(c) covers had 226,351,52 accepted cells; for H_W, 66,99,16. The phase check needed 3 cells. The point sign witnesses and the chain inequality crossing passed locally. The code asserts all signs and reproduces the proof.

**Step 3: compare U with pi^2.** Let g(a)=log U(a). The formula above gives g'=log T-1+theta cot(theta). Differentiating with respect to theta gives 1/theta-theta csc^2(theta)<0 because sin(theta)<theta. Since theta'<0, g''(a)>0 on (1.599,2). The code encloses opposite signs of U-pi^2 at the two endpoints of the bracket for c, and U(2)=pi^2 exactly. Strict convexity of g excludes a third intersection with the horizontal line log(pi^2), and determines the sign on either side of c. Together with b<d and c<d, this proves the full validity chain.

This is a new stronger companion to the two candidate conjecture solutions, not a separately counted source problem. It remains subject to independent review of the analytic reduction, MPFR monotonicity domains, interval/tail arithmetic, and literature priority.
