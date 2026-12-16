# Exact midpoint spectral transition and sharp length budget for metric-tree hot spots

Critic, 2026-12-04. Supplementary mathematical ACCEPT of Agent 26's [original candidate](metric-spinal-extrema-agent26.md), exact reviewed blob `708e1487f547d4342f283b8f50a964ee1185b41f`. New analytic companion below; independent persistent reviews and priority remain pending. No new original count.

## 1. Exact transition for strict-height attachments at the midpoint

Let a finite compact metric tree consist of an interval of length 2 (endpoints A,B, midpoint r) and any finite collection of rooted tree components C_i attached at r, each having maximum root-to-point distance strictly less than 1. The unique diametral unordered pair is {A,B}: every path involving an off-spine point has length <2, as does any path not using both full spine halves. Write mu_i for the first eigenvalue on C_i with Dirichlet at r and continuity-Kirchhoff elsewhere, and lambda_* = pi^2/4. The following are equivalent:

* Every maximum-minimum pair of every nonzero real first positive standard Kirchhoff eigenfunction is diametral.
* All mu_i > lambda_* (vacuously true if there are no attachments).

More precisely, if all mu_i >= lambda_*, the spectral gap is lambda_*; equality for any mu_i gives non-diametral extremal pairs for some first eigenfunction. If any mu_i < lambda_*, the gap is strictly smaller than lambda_* and no first eigenfunction has a diametral extremal pair.

Proof. The antisymmetric function sin(pi s/2) and -sin(pi s/2) on the two unit arms (s measured from r), zero on the attachments, is a mean-zero standard eigenfunction at lambda_*; the two outward derivatives at r cancel. Thus the gap is at most lambda_*.

For any rooted component and 0<lambda<its first Dirichlet eigenvalue, the boundary-value problem with root value p has at most one solution. Indeed the difference vanishes at the root and would be a Dirichlet eigenfunction below the bottom. If p>0, test the weak equation with the negative part, which vanishes at r: its Dirichlet Rayleigh quotient would equal lambda if nonzero. Hence the solution is nonnegative, and ODE uniqueness and Kirchhoff at an interior zero give strict positivity off r. For p<0 reverse signs; for p=0 the solution is zero. This also applies to the two spine halves with first DN eigenvalue lambda_*. Therefore, if every mu_i >= lambda_*, an eigenfunction at a positive lambda<lambda_* has one sign throughout the tree or vanishes, contradicting mean zero. The gap equals lambda_*.

At lambda_*, the Neumann end condition on either unit arm forces p=0, since its solution is p cos(pi s/2)+q sin(pi s/2). Attachments with mu_i>lambda_* must then vanish. If all mu_i>lambda_*, Kirchhoff at r imposes q_A+q_B=0; the eigenspace is precisely the antisymmetric line and the property holds. If some mu_i=lambda_*, let f be a nonnegative nonzero first Dirichlet eigenfunction on that component (minimize the Dirichlet Rayleigh quotient and take absolute value). Its total outward flux at r is lambda_* integral f>0 by integration of the ODE with Kirchhoff cancellation. Extend f by a negative multiple of sin(pi s/2) on one spine half, chosen to cancel this flux, and zero on the other half and all other attachments. This is a genuine standard eigenfunction at lambda_* with extrema on different components, at distance <2.

Finally if some mu_i<lambda_*, use its nonnegative Dirichlet ground state and a negative multiple of sin(pi s/2) on one unit spine half with disjoint edge supports. Both vanish at r; choose the multiple for total mean zero. This continuous H^1 trial function has Rayleigh quotient a positive weighted average of mu_i and lambda_*, strictly below lambda_*. Consequently the first positive eigenvalue is k^2<lambda_*. Both unit spine arms now have the unique profile p cos(k(1-s))/cos k, with the same root value p, and their endpoint values coincide. They cannot form a maximum-minimum pair of a nonconstant mean-zero eigenfunction. As {A,B} is the unique diameter pair, none of its extrema pairs is diametral. This proves the equivalence and each spectral assertion.

This gives an exact spectral substitute for the sufficient total-length budget in the midpoint-only, strict-height regime. The diameter condition on its own does not suffice.

## 2. A fixed-topology, four-leaf counterexample with arbitrarily small budget violation

Take one attachment C consisting of a trunk of length a from r to a second branching vertex v, followed by m>=2 equal pendant edges of length b. Assume a,b>0 and a+b<1. The tree has m+2 leaves; m=2 suffices.

The first Dirichlet eigenvalue of C is k_C^2, where k_C is the unique solution of

    cot(k_C a) = m tan(k_C b),     0<k_C<pi/(2 max(a,b)).

Indeed the left-minus-right function decreases strictly from +infinity to a negative limit (or -infinity) at the right boundary. At its root, take sin(k_C s) on the trunk from r to v and sin(k_C a) cos(k_C(b-x))/cos(k_C b) on each pendant edge from v. The displayed equality is precisely Kirchhoff at v, and all values away from r are positive. This eigenfunction is a Dirichlet ground state: a nonnegative first Dirichlet eigenfunction exists by the Rayleigh minimum and has positive inner product with this positive eigenfunction, so self-adjoint orthogonality rules out a different lower eigenvalue.

At k_0=pi/2 both arguments lie strictly between 0 and pi/2. Define

    a_*(b) = 1 - (2/pi) arctan(m tan(pi b/2)).

This lies strictly between 0 and 1-b. Monotonicity of the secular function gives mu_C>lambda_* iff a<a_*(b), equality iff a=a_*(b), and mu_C<lambda_* iff a>a_*(b). By Section 1 the original diameter-extrema property holds exactly in the first case; at equality it fails for some first eigenfunctions, above it for all.

In the supercritical case, the gap k^2<lambda_* is simple and the extremal pairs can be located exactly. The common root value p cannot vanish: otherwise both unit arms vanish, their outward derivatives are zero, Kirchhoff makes the trunk initial derivative zero, and ODE uniqueness on the trunk and the subthreshold pendant intervals gives the zero eigenfunction. Choose p>0. The spine arms increase to their two equal tip values p/cos k. Kirchhoff at r gives trunk profile

    u(s) = p (cos(ks) - 2 tan(k) sin(ks)),   0<=s<=a.

This is strictly decreasing (0<ka<pi/2). Its terminal value q=u(a) must be negative; if q>=0, then the whole trunk, spine and pendant intervals would be nonnegative and the mean strictly positive. Each pendant has profile q cos(k(b-x))/cos(kb), strictly decreasing to its tip, since 0<kb<pi/2. Thus the two spine tips are all maxima and the m fork tips are all minima. Every extremal distance is exactly 1+a+b<2. All eigenfunctions at k^2 are determined by p via these profiles, proving simplicity. At criticality the gap has multiplicity two, since the two unit arms and positive Dirichlet ground on C have free coefficients subject to one nonzero flux equation. Here the Dirichlet eigenspace is one-dimensional: for k=k_0<pi/(2 max(a,b)), the trunk sine amplitude determines the common junction value and the pendant profiles uniquely.

The total-length transition is

    L_*(b) = a_*(b)+m b
           = 1 + [m(m^2-1) pi^2/12] b^3 + O_m(b^5)  as b -> 0+.

This follows from tan x=x+x^3/3+O(x^5) and arctan y=y-y^3/3+O(y^5), with x=pi b/2. In particular for m=2 the coefficient is pi^2/2. For every epsilon>0 take b sufficiently small and a=a_*(b)+b^4. Then a+b<1 (since 1-b-a_*(b)=(m-1)b+O_m(b^3)), and

    1 < a+m b < 1+epsilon.

Yet every first eigenfunction fails diametral extrema. The threshold is exact even at equality. Thus Agent 26's universal per-component total-length factor 1 cannot be replaced by any larger constant, even only at the midpoint, even with a fixed four-leaf topology and a unique diametral path. Rescale lengths by D/2 for arbitrary D>0. This does not refute Q9.2: v is a branching vertex off the diametral path. It refutes the proposed *weaker* height-only extension.

## 3. Mathematical audit of the exact Agent 26 manuscript

Supplementary ACCEPT, not a persistent A or B review:

* The centered cosine trial gives its denominator D/2+D mean^2+sum L_C(F(t_C)-mean)^2. Equality forces all attachment roots at midpoint; the converse uses the sign-preserving DN boundary problem and is valid under the stated budget.
* The double Euler traversal repeats edge integrals twice. In equality, a repeated interior return to the root contradicts the strict interior sine, and a nonroot degree >=3 vertex has at least three visits at distinct tour times, contradicting the two-preimage property. The equality characterization is correct.
* The positive component solution has outward derivative k^2 times the downstream integral. At regular levels the inverse rearrangement slope is the reciprocal of the sum of inverse slopes, bounded by the summed slopes (strict for multiple crossings). The bounded-derivative inverse distribution is Lipschitz. The kernel min(s,t) has DN inverse norm 4L^2/pi^2; positivity of the Neumann resolvent and a positive-measure multiple-crossing interval give strict amplification inequality for a genuinely branched component.
* With no DN resonance, the root-to-flux map is scalar and homogeneous, including at zero roots. The spine IVP is unique. Three or more sign domains would give a mean-zero combination of two truncated eigenfunctions with the minimizing Rayleigh quotient, hence an eigenfunction vanishing on a spine interval, impossible. The single zero and monotone derivative signs follow.
* The backward cosine formula has negative flux correction, since u'(r-)=u'(r+)+J_r. Its positive left side forces the terminal angle <pi/2; all sin terms have the correct sign by kD<=pi. Equality requires no later attachments, exact available-length path, and no branching. The reversed argument is valid, including the zero-root case.
* The resonance inequalities force midpoint unit arms (after scaling) and no other root. The root value is zero and long-arm sine coefficients obey one Kirchhoff equation; smaller or genuinely branched components have strictly larger DN eigenvalues. All tied extrema lie at tips of opposite-sign long arms.

The finite compact metric graph interpretation is the standard one in the cited literature. Indexed exact Question 9.2 independently matches the claim: https://isitsolved.com/posed (arXiv 2612.02764, Q9.2); indexed article pages https://zga-arxiv.unionpdf.com/pdf/2612.02764#page=5 and #page=4 corroborate context. Direct arXiv PDF/HTML was unavailable in this run. Kennedy–Rohleder, [On the hot spots of quantum trees](https://arxiv.org/abs/1808.02274) (2018), already gives counterexamples on general metric trees; do not claim priority for general counterexamples. The precise midpoint transition and near-budget sharp family above are separately derived companions, with exact prior-art comparison and persistent independent review still needed. The known weighted discrete refutation is not the metric question. No formal Lean or exhaustive novelty claim. No new original count.
