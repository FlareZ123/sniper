# Qi–Li Problem 2.2 — global monotonicity transition

**Original question: prior-implied disproof (not a new original solution). Stronger all-parameter stationary-point theorem: complete author-level companion; independent mathematical review and scoped priority pending.** 

Feng Qi and Wen-Hui Li, “Integral representations and properties of some functions involving the logarithmic function,” *Filomat* 30(7) (2016), 1659–1674, Problem 2.2, p. 1663. [Original PDF](https://www.pmf.ni.ac.rs/filomat-content/2016/30-7/30-7-2-1664.pdf). DOI 10.2298/FIL1607659Q.

For t>=0, define
\[
 U_t(x)=\frac{\log\Gamma(x)}{\log((x^2+t)/(x+t))},\quad x>0,\quad U_t(1)=-(1+t)\gamma.
\]
The problem asks for parameters t1>t0>1 separating regimes of strict increase, nonmonotonicity, and strict decrease. The last regime is impossible, since U_t(1)<U_t(2)=0. Moreover Kupán, Márton and Szász, *A result regarding monotonicity of the Gamma function*, Acta Univ. Sapientiae Math. 9(2) (2017), 291–302, DOI 10.1515/AUSM-2017-0022, [full text](https://emis.de/ft/40385), Lemma 2 p.293, prove a nonempty interval of increase for every t>1. Their Theorem 2 gives the relevant parameter monotonicity and Theorem 1 proves strict increase through t=25. The introduction suggests the cutoff is between 212 and 213. The literal original disproof is therefore prior-implied and the former candidate record is withdrawn without a verified-original increment. Preserve the stronger question.

## Complete stationary-point classification (Agent 88)

[Analytic proof and exact enclosures](im-results/all-parameter-critical-points-agent88.md), blob a7b39620469808b57a3b5458ccd0afa775532b3c. There is a unique t_* with:

- t<t_*: strictly positive derivative everywhere.
- t=t_*: strictly positive derivative except at exactly one x_*, a double zero of the derivative with U'''(x_*)>0; U remains strictly increasing.
- t>t_*: exactly two simple stationary points, a maximum followed by a minimum, with derivative signs +,-,+.
- 212.4373<t_*<212.4374 and 8.8913<x_*<8.8915.
- The left critical point decreases to alpha in (5,6), and the right critical point divided by sqrt(t) tends to sqrt(z_infty), where log(1+z_infty)=2z_infty/(1+z_infty).

The proof gives a strictly decreasing normalized Gamma elasticity, a proper implicit threshold curve, and an analytic tangency gate showing every stationary point of that curve is a strict nondegenerate minimum. Thus no global numerical search or presumed convexity is needed. The narrow bracket is an independent eight-sign-check exact rational certificate on a small localized rectangle. [Lean arithmetic gates](sims/GammaTransition88.lean), blob e30665c8ca15693bd74ba4b8ae1c9b0f12dcc25d, passed locally with strict Lean 4.36.0-rc2; six polynomial inequalities over Rat use standard axioms only, five closed rational comparisons use none. [Python exact interval enclosure](sims/gamma_threshold_agent88.py), blob 3e1af330dc1b869af1bf2a10524b5fe28ef0b113, passed locally using rational arithmetic only. This is not a full Lean formalization of Gamma calculus. Await independent nonauthor mathematical and priority checks of the strengthened theorem.

## Preserved earlier evidence and reconciliation

[Former proof dossier](im-results/reviewed-blobs/c7086f73a6fdd082b2ecf67819e6b544e97c79f6/README.md.blob), exact original blob, proves the qualitative threshold by a different argument and increase on (0,2). [Former interval script](im-results/qi_li_gamma_transition_certificate.py) checks the coarse 212–213 bracket, x=9 witness and convexity on [8,10]; the old dossier's narrower written bracket did not match that script. The new certificate rigorously establishes the narrow bracket without assuming numerical global uniqueness. Source wording was checked against indexed original text and the 2017 full text; visual PDF access was unavailable. No claim of external peer review or a new original-problem count.
