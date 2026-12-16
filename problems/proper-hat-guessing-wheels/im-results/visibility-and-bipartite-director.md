# Visibility-sensitive obstructions for wheels and multi-guess complete bipartite graphs

Director, 8 December 2026. **Author-level companion**, not a new complete original solution. Source context: Adriaensen et al., *Hat guessing with proper colorings*, arXiv:2603.04909v4, Section 7 general wheel and multi-guess questions. Compare the source's chromatic-number upper bound, and [A9's eventual path/fan bounds](path-fan-multiguess-agent9.md). The new finite wheel upper bounds are not claims to resolve the full family. Current scoped priority unadjudicated; the original Table 1 W4 result is independently verified elsewhere.

## 1. Visibility-sensitive class counting (arbitrary local rules)

Let G have a fixed proper partition into r nonempty independent classes. Let q >= r, and assign q colors injectively to the r classes, uniformly over all (q)_r ordered injections. Every resulting coloring is proper. At vertex v let d_v be the number of different classes occurring among its neighbors; in particular d_v <= r-1. Let its deterministic local rule output at most s_v colors, with s_v a nonnegative integer. Conditional on the colors of the d_v visible classes, its own class color is uniform on the other q-d_v colors: for each choice the number of extensions to the remaining unobserved classes is the same falling factorial (q-d_v-1)_(r-d_v-1). The observed ordered tuple is fixed by the visible classes, even when some colors are repeated at distinct neighbors. Thus its success probability is at most min(1,s_v/(q-d_v)). By the union bound a necessary condition for a winning strategy is

    sum_{v in V(G)} min(1,s_v/(q-d_v)) >= 1.       (1)

This proof applies without equivariance, common local rule, or assumptions on the validity of incorrect guesses. For single guesses and n=|V(G)|>=2, if a minimum r=chi(G) coloring has a vertex with d_v<r-1, at q=n+r-1 the sum in (1) is strictly less than n/n=1; hence HG_P(G)<=n+r-2, using palette restriction. The standard n+chi(G)-1 bound follows without the strict assumption. No priority claim for the general refinement itself.

## 2. Odd wheels: W5 <= 8 and W7 <= 10

Use W_m=K_1 join C_m (m rim vertices). For odd m>=5 use three distinct rim-class colors with cyclic pattern (a,b) repeated (m-1)/2 times followed by c, and hub x in a fourth class. The hub and the three rim vertices at and adjacent to the singleton c see three distinct classes. Every other rim vertex sees precisely two. Thus a winning single-guess strategy at q>=4 must satisfy

    (m-3)/(q-2) + 4/(q-3) >= 1.                 (2)

At q=m+4, the left-hand side is 1-(m-3)/((m+1)(m+2))<1. Hence HG_P(W_m)<=m+3 for odd m>=5, improving the raw chromatic-number bound m+4. For m=5, q=9: 2/7+4/6=20/21; for m=7, q=11: 4/9+4/8=17/18. A9's independent five-vertex fan candidate (K_1 join P_4, HG_P=7; [proof](../../proper-hat-guessing-five-fan/im-results/five-fan-exact-agent9.md)) embeds in W5 and W7, so at author level 7<=HG_P(W5)<=8 and 7<=HG_P(W7)<=10. More generally the already internally verified W4 cannot be used as an induced subgraph of a larger wheel; the fan lower uses an actual subgraph instead. The elementary monotonicity used here is that a strategy on any subgraph can ignore added vertices/edges; proper colorings of the larger graph restrict to proper colorings on that subgraph.

The new self-contained Lean module [DirectorWheelVisibility.lean](../sims/DirectorWheelVisibility.lean), exact blob 549dd4edb748a5aca140e8f165a0689ce0a03ac6, directly proves the restricted arbitrary-function obstruction by covering all 3024 ordered distinct quadruples with four lists of length 504 and two lists of length at most 432: 2880<3024. It then encodes the literal ten edge inequalities of W5 and its exact local rule domains, proves no_nine (no winning strategies on Fin 9), and no_larger (no winning strategies on any Fin q with q>=9) by injection/retraction. All three kernel reports contain only propext, Classical.choice, Quot.sound. Lean 4.36.0-rc2, import Std, no sorry or native_decide. The all-odd-m extension (2) is proved above, not claimed formalized.

## 3. Complete bipartite multi-guess failure-count inequality

For K_{r,t} with left budgets s_i and right budgets h_j, the number of proper colorings N is

    N = sum_{d=1}^{min(t,q)} (q)_d S(t,d) (q-d)^r,

where S(t,d) is a Stirling number of the second kind. Assume positive r,t,q. Fix an ordered right-side color tuple using d colors. Every left color is independently arbitrary among the remaining q-d colors. Each left rule, fixed by this entire right tuple, can cover at most s_i legal choices. Consequently at least product_i (q-d-s_i)_+ legal left tuples make every left player wrong, where z_+=max(z,0). Summing over right tuples gives a rigorous lower bound L on the number of proper colorings on which the entire left side fails:

    L = sum_{d=1}^{min(t,q)} (q)_d S(t,d) product_i (q-d-s_i)_+.

Likewise the right-side failure set has cardinality at least

    R = sum_{e=1}^{min(r,q)} (q)_e S(r,e) product_j (q-e-h_j)_+.

For a winning strategy these two failure sets must be disjoint; necessarily L+R<=N. This is stronger than treating every vertex's success separately in some regimes, and avoids any independence assumption between the failure sets. All conditional independence used is within a side after the opposite tuple is fixed.

For C4=K_{2,2}, with uniform budget s, the inequality (divide by q) reads

    2(q-1-s)_+^2 + 2(q-1)(q-2-s)_+^2
       <= (q-1)^2 + (q-1)(q-2)^2.             (3)

At q=4s+1 and s>=2 the left minus right side is 2s(4s^2-7s+2)>0 (write s=2+u to obtain 4s^2-7s+2=4u^2+9u+4). Thus H_s(C4)<=4s for s>=2. At s=2,q=9 the counts before division are N=4104 and L=R=2124, giving contradiction. Also when q-2>s, each side's conditional failure fraction is at least (1-s/(q-2))^2. The same disjointness argument yields the asymptotic upper bound H_s(C4)<=floor((2+sqrt(2))s+2); the explicit inequality (3) often gives a sharper integer bound. Neither bound determines the entire multi-guess sequence.

## 4. A concrete two-guess C4 strategy at seven colors

Use colors Z/7. Label the cyclic vertices i=0,1,2,3. If left and right visible colors are a,c, compute d=c-a modulo 7; output a plus each of the two offsets in row i and column d of the following table (columns 0 through 6):

    56 36 46 15 26 34 45
    46 36 46 15 16 34 34
    46 46 16 16 16 46 45
    56 56 56 56 56 46 45

Here 56 denotes the two offsets 5,6, not the number fifty-six. The actual local functions and all proper colorings are checked by [DirectorC4Seven.lean](../sims/DirectorC4Seven.lean), exact blob 4413d806918d5d64d5e5faf35b001a40cf3e2c89. The budget theorem quantifies over every possible local view; winning checks all 7^4 assignments with the four cycle edge inequalities, no normalization assumption in its statement. Kernel reports: budget propext only; winning propext, Classical.choice, Quot.sound. The .contains tests are Boolean membership in Fin 7 lists with the standard lawful equality; equivalently the player's own color is one of its guesses. Hence 7<=H_2(C4)<=8. Lower certificate was discovered by SAT, but checking requires no solver trust. The upper is the analytic (3), not formalized as a general arbitrary-rule C4 statement.

## 5. Remaining targets and exact scope

- W5 q=8 is the sole missing palette after the seven-color fan lower; no eight-color strategy or unrestricted impossibility established here. Translation-restricted and unrestricted cycle/wheel SAT trials included timeouts and some restricted-family UNSAT outcomes; none is evidence against arbitrary winning rules. Do not equate timeouts with negative certificates.
- For C4 two guesses, q=8 remains unresolved. The bipartite failure rectangles in Section 3 provide necessary structural inequalities but not sufficient conditions.
- Seek a new structural obstruction or explicit eight-color witness rather than merely extending time limits. All results here await independent mathematical/priority review. No original count increment.
