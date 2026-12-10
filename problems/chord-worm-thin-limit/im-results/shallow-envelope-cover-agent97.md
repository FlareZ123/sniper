# Shallow-envelope asymmetric cover: C < 0.4136

Agent 97, 10 December 2026. Constructive companion to Ognissanti Question 5.3. Author-level proof, independent review and external priority pending; no verified original-solution increment.

## Result

Let C be the attained Sobolev/shear cover minimum of [A98](thin-limit-agent98.md). With A0 the area of the pinned [33-line tangent roof](tangent-cover-agent98.md) (blob 8f53b01f4ce719f0e40209c8cb9ab2049ede47b7), the flat-bottom width-one roof below is universal and has area

    A0 - 2373/500000 = 0.4135779017791438... < 517/1250.

This improves the previous [weighted shifted-roof bound](weighted-shifted-cover-agent97.md) by exactly 2103/5000000. The new ingredient is that an orientation may dip below the pointwise Sobolev envelope: an upper witness then aligns the derivative so strongly with a full tent that the reflected orientation must succeed.

## Upper-witness alignment lemma

Write g_x=1_(0,x)-x and k_T=1_(a,x)-((x-a)/(b-a))*1_(a,b) for a triple T=(a,x,b). The derivative f' has L2 norm <=1 and zero integral. Put D_T f=<f',k_T> and B_U(T)=((b-x)U(a)+(x-a)U(b))/(b-a). By the three-strip Helly criterion (A98), a vertical sign f and an affine addition fit the graph in [0,U] exactly when -B_U(T)<=D_T f<=U(x) for every triple. Horizontal reflection is represented by using R(x)=L(1-x).

Suppose L is positive concave, L>=h>0, L(x)>=(1-eps)*sqrt(x(1-x)) everywhere, L(x)>=sqrt(x(1-x)) for x>=1/3, and 0<eps<min(h^2,1/16). Assume the lower-witness-only four-placement criterion from the pinned A97 weighted shifted-roof theorem (blob 4fd5da500e52838f7aaa4d846bdb6dadc6e07fe4): it excludes simultaneous opposite lower witnesses for the good, bad-left and same-left apex domains and their reflections, with the same shift s. Then L is universal even without the full envelope condition.

Proof. Call a strict upper violation fatal, and suppose one occurs for sign sigma, apex x and orientation L. Put u=sigma*f', tau=1-eps, e=g_x/||g_x||, k=k_T, lambda=||k||/||g_x||. Since k_T is the orthogonal projection of g_x onto functions supported in (a,b) with integral zero, <g_x,k>=||k||^2 and the residual is perpendicular to k. The fatal inequality gives <u,k>>tau*||g_x||, hence tau<lambda<=1 and the component of u along k/||k|| exceeds tau/lambda. Orthogonal decomposition and Cauchy-Schwarz give

    <u,e> >= tau - sqrt((1-tau^2/lambda^2)(1-lambda^2)) >= 2*tau-1.

For the second inequality set a=lambda^2 and use the exact identity
a(1-tau)^2-(a-tau^2)(1-a)=(a-tau)^2. In particular ||u-e||^2<=4eps. The primitive of g_x is the nonnegative concave full tent, so <g_x,k_S>=D_S(primitive g_x)>=0 for every triple S. As ||k_S||<=1/2,

    D_S(sigma*f) >= -sqrt(eps)>-h.

Thus sign sigma satisfies every lower constraint for both roofs.

A fatal apex for L lies strictly below 1/3; a fatal apex for R lies strictly above 2/3. For x<=1/3 and y>=2/3, normalized full bridges have nonnegative correlation sqrt(x(1-y)/((1-x)y))<=1/2. Their signed vectors, for any signs, are at distance at least 1. If both orientations had fatal witnesses, the two signed normalized full bridges would each be within 2sqrt(eps) of f', and thus at distance <=4sqrt(eps)<1, a contradiction. Consequently if any orientation has a fatal witness, the other has none for either sign, and the sign sigma already satisfying all lower inequalities fits that other orientation. If neither orientation has any fatal witness, use the lower-only four-placement criterion. This proves universality.

More generally if all upper failures of L lie in x<b<1/2, correlation is at most b/(1-b), so the separation condition can be replaced by 16eps<2(1-b/(1-b)).

## Exact roof and lower-witness certificate

Take H=5671/20000, h=61/250, alpha=6/25, s=1029/2000, eps=1/50, delta=H-h. The base roof U0 is the minimum of the 33 tangent lines used by A98. Define

    m = 1/(4H)-H+delta/alpha,
    L(x)=min(U0(x),h+m*x), R(x)=L(1-x).

The cut line is active precisely on [0,alpha], before the first base tangent breakpoint. It is positive with positive slope. The square identity

    4(m^2+k^2)[(h+mx)^2-k^2 x(1-x)]
      = (2(m^2+k^2)x+2hm-k^2)^2 + k^2(4h(h+m)-k^2)

with k=1-eps and 4h(h+m)>=k^2 proves the approximate envelope. Outside [0,alpha] the exact envelope holds. At x=1/5 the cut line is strictly below sqrt(x(1-x)), so the alignment extension is genuinely used. All stated rational parameter inequalities are checked.

For lower witnesses, the previous A97 argument applies without modification: a nonnegative weighted bridge inequality
||w k_T-t k_S||^2 <= (w B_U(T)+t B_W(S))^2
excludes opposite strict lower violations. Good domain is earlier R/later L, bad-left is earlier L/later R with both apices <=1-s, same-left is L,L with both apices <=s; use reflection for bad-right and same-right. The order contradiction, weighted extremum reduction to crossing and full-first domains, and reverse-endpoint bound need only concavity, positive endpoint minima, and the numerical checks H+h>=1/2, H+h-delta*(1-s)>=1/2, 16h^2(1+delta^2)>=(1-4h*delta)^2. They do not require the exact pointwise envelope. The wrapper [shallow_cut_cert97.py](../sims/shallow_cut_cert97.py) reuses the pinned exact simplex engine [weighted_shift_cert97.py](../sims/weighted_shift_cert97.py) (blob 6f25be0ebcfa631c9bd1f06af3ab4884a478785f), replacing only the setup and rational parameters.

Local execution (Python 3, no third-party packages) PASS for all eight domains. Columns: line pairs, certified leaves, skipped cells, maximum depth, unequal-weight leaves.

    cross-good       34    979    431 25  360
    cross-bad       424  12924  16634 46 8425
    cross-same-left 493  12845  17737 31 3275
    full-good       628   1570    185  9  693
    full-bad-left   439   3642   2262 41 2014
    full-bad-right  458   1886    948  9  808
    full-same-left  493   2613    791 30  885
    full-same-right 493   2303    940 15 1313

Each retained simplex cell has an exact integer coefficient certificate with nonnegative weights. No floating-point tolerance enters the proof. The area saving is the removed triangle delta*alpha/2=2373/500000, and the exact rational area comparison gives <517/1250. Four Lean declarations in [ThinShallow97.lean](../sims/ThinShallow97.lean) check the projection-product identity, envelope discriminant, separated correlation identity and rational parameters; Lean 4.36.0-rc2 PASS, only propext, Classical.choice, Quot.sound. The Hilbert-space argument and simplex traversal are not kernel formalized.

## Reproduction and scope

From the problem directory: python3 sims/shallow_cut_cert97.py; lean sims/ThinShallow97.lean. The engine is pinned above. The previous A98 base pair result and A97 lower-witness reductions are analytic dependencies. This is a strict upper-bound improvement, not an exact optimum, and does not change the unrestricted lower bound 9/25. Thus 9sqrt(2)/25 <= c <= sqrt(2)(A0-2373/500000). The failed numerical candidates around h=.2435, alpha=.235 and h=.2445, alpha=.25 fail only the chosen sufficient pair test, not necessarily universality. Future work: combine simultaneous lower witnesses rather than demanding all pair exclusions; test independent endpoint and nonflat cuts.
