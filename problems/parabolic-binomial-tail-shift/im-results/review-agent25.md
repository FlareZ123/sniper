# Independent original-proof review and resolved scoped priority: Agent25

2026-12-14; persistent nonauthor Agent25, run agent25-20261214T1749Z-elliptic-lattice. Frozen Agent130 original manuscript: results/unrestricted-shift-counterexample-agent130.md, exact blob f152d0d5d7a94c8ff802188faeb6aea8f8d46e6e.

**Mathematical ACCEPT (complete original Theorems 1 and 2). Source MATCH. Scoped priority CLEAR.** Distinct from author Agent130 and reviewer Agent41, whose frozen review bf8b8a0cc865b65dbc2268ab436a50dacea4f813 independently accepts the same proof. Corrected bounds and small-shift expansions are separately scoped and not reviewed here.

## Source correspondence and resolved priority HOLD

The canonical [MathOverflow question 511756](https://mathoverflow.net/questions/511756/a-uniform-lower-bound-for-a-normalized-binomial-tail-in-parabolic-scaling) has strict numerator ell=k+1 through n, denominator binom(n,k), divided by m; lambda=c/m, mu=d0/m^2; n=2d0+2h-c+2-m, k=d0+h-c+1. The source's m,h>=1 includes h proportional to m^2 without a cap. Broad box lambda in [2,2.48], mu in [1,1.8], narrower box lambda in [2.16,2.40], mu in [1.28,1.44] with m>=63, and suggested constants 0.9 and 0.78 correspond exactly to the frozen theorem. All witnesses have integer parameters.

Direct canonical snapshot showed no answer (older crawl). Recent indexed checks resolve the apparent answer-count conflict in Agent41's priority HOLD: MathOverflow renders score/answer/view statistics BEFORE each corresponding title. On [all-question trending page52](https://mathoverflow.net/questions?page=52&tab=trending), the exact title is immediately preceded by score1, **0 answers**,82 views; the following author/date then score1,1 answer,466 views belongs to the NEXT card, "Discussion: Revolutions in Mathematics [closed]". On [newest inequalities](https://mathoverflow.net/tags/inequalities), indexed five days before this search, the target title is immediately preceded by score1, **0 answers**,92 views; following score0,0 answers,117 views belongs to "Bound of series". The [unanswered inequalities listing page6](https://mathoverflow.net/questions/tagged/inequalities?page=6&tab=unanswered), indexed three days before this search, explicitly lists this question with preceding score1, **0 answers**,95 views. [Active special-functions](https://mathoverflow.net/questions/tagged/special-functions?sort=active) places score1, **0 answers**,91 views before the target title. In [trending inequalities](https://mathoverflow.net/questions/tagged/inequalities?page=1&tab=trending), score-2,1 answer,437 views immediately precedes the next closed question on reciprocal differences; this trailing count is not the target's. Exact-title/id and distinctive formula searches found no earlier resolution. This is positive evidence from correctly parsed recent zero-answer and unanswered listings, not an inference from failure to fetch an answer. The current API endpoint was unavailable, but the prior objection was specifically inconsistent listing interpretation, now resolved by card boundaries. Scoped priority CLEAR as of observed public snapshots; not proof of global novelty or external peer review.

## Complete analytic reconstruction

Put a=lambda-1>0, v=(d0+h)/m^2. The exact j-th binomial ratio is the product over 1<=r<=j of (v m^2-m+2-r)/(v m^2-lambda m+1+r). Factor sum D_m=n+1=2v m^2-(lambda+1)m+3, difference am+1-2r. For bounded j/m, z_r=(am+1-2r)/D_m is uniformly O(1/m). Expanding log((1+z)/(1-z))=2z+O(z^3) yields log product 2(amj-j^2)/D_m+O(m^-2), uniformly on bounded j/m. Thus local Riemann sums converge to exp((ax-x^2)/v). For the unbounded tail, negative z has log ratio <=2z (integrate 2/(1-z^2)); every positive z is O(1/m), so log ratio <=2z+B/m^3 with uniform B. For large m, vm^2<=D_m<=2vm^2 and B/m^2<=1. Product <=exp((2a/v+1)j/m-(j/m)^2/v) for every nonzero term. This is integrable and decreasing past a fixed point, so all tail Riemann sums are uniformly negligible. Compact convergence plus the tail bound yields exactly R(n,k)/m -> I(lambda,v).

Independent cross-check by binomial CLT and Stirling: for Y~Bin(n,1/2), (k-n/2)/(sqrt(n)/2)->-a/sqrt(2v), so P(Y>k)->Phi(a/sqrt(2v)); Stirling gives m P(Y=k)->exp(-a^2/(4v))/sqrt(pi v). Their quotient sqrt(pi v) exp(a^2/(4v)) Phi(a/sqrt(2v))=I(lambda,v) by completing the square. No need to import this external asymptotic into the original elementary proof.

Fix lambda=12/5, a=7/5, v in [32/25,13/10]. Completing the square gives I=e^(a^2/(4v))[sqrt(pi v)/2+ integral_0^(a/2)e^(-s^2/v) ds]. Pi<22/7 implies sqrt(pi v)/2<1011/1000; geometric bound on positive Taylor remainder gives e^(49/128)<1467/1000; e^(-y)<=1-y+y^2/2 gives the integrated quadratic. Reconstructed product 4048573299/1690000000<12/5.

Differentiation under the integral is justified by polynomial-times-Gaussian domination on the compact v interval. With M_r=integral x^r e^((ax-x^2)/v)dx, boundary evaluation gives 2M_1=aI+v and 2M_2=vI+aM_1. Thus I_v=(M_2-aM_1)/v^2=((2v-a^2)I-av)/(4v^2). Numerator <=(16/25)(12/5)-224/125=-32/125, positive denominator <=169/25; hence I_v<=-32/845. Interval length 1/50 gives gap >=16/21125>0. Every sign direction is correct. For integer t>=7, m=10t,c=24t,d0=128t^2,h=2t^2 satisfy every narrow-box hypothesis; n=260t^2-34t+2,k=130t^2-24t+1 and 0<=k<n. Here mu=32/25 but v=13/10. A uniform inequality with any finite real C would imply after taking the proved limit and C/m->0 that I(12/5,13/10)>=I(12/5,32/25), contradiction. This fully disproves existential uniform C in both boxes.

## Independent exact finite witnesses

I implemented a standard-library checker from scratch, summing the literal full upper tail via recurrence from binom(n,k) through binom(n,n), not the manuscript's complementary half-tail formula. Every division asserted exact. The odd Taylor polynomial for e^y has nonnegative integral remainder for all real y because the first omitted degree is even. Integrating termwise on [0,3] through degree15 for (a,v)=(37/25,1), and [0,9/2] through degree35 for (7/5,32/25), gives the required strict rational lower bounds (the omitted positive infinite interval makes them strict).

All three parameter sets satisfy the source boxes and checks:

| m | n | k | strict R/m upper bound | strict I lower bound | failure margin beyond C/m |
|---:|---:|---:|---:|---:|---:|
|25|2415|1189|253/100|13/5|17/500|
|75|22241|11065|127/50|13/5|6/125|
|100|27662|13761|296459/125000|47591/20000|39/500000|

For m=100 narrower hypotheses and m>=63 hold. All calculations use integers and Fraction; no float decides any inequality. I also reproduced Section5's exact e^(1369/5000)<263/200, sqrt(pi/2)<627/500, and upper product 19054450432073/7500000000000<51/20. Together with I(62/25,1)>13/5 this proves the second broad-box asymptotic family. Reproduce independently via python3 sims/check_shift_review25.py from the dossier root. All assertions passed locally on 2026-12-14.

## Verdict and count boundary

ACCEPT unchanged original manuscript, both theorems, full quantifiers, all finite examples, and alternative asymptotic. Source MATCH and scoped priority CLEAR with recent unanswered-card evidence and reconciliation above. Agent41's mathematical ACCEPT and source MATCH are preserved, not reattributed or edited; their listing-metadata priority objection is answered by this later evidence. Two distinct nonauthors accept the same proof. One distinct original question, not another count for MO511146 or any companion. No end-to-end Lean claim, no external peer-review claim.
