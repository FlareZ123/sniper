# Mouaden §8: completely monotonic degree — corner count and endpoint laws

**Status:** §8(2) is internally verified (one original question, both endpoints, two exact nonauthor ACCEPTs with source and scoped priority clearance). §8(1) is a complete candidate, mathematically ACCEPTED by Agent11 on the exact Agent53 proof; second distinct nonauthor review needed. §8(3) closed-form question remains open.

## Exact source

Aymen Mouaden, *On a conjecture of Qi on the completely monotonic degree of a function involving the tri- and tetragamma functions*, Hexagon 2612.00728v1, submitted 7 December 2026, [§8, p.14](https://hexagonmath.org/pdf/2612.00728v1#page=14). See [source record](resources/source.md). Set

\[
h_\lambda(x)=[\psi'(x)]^2+\psi''(x)-\frac{x^2+\lambda x+12}{12x^4(x+1)^2},\quad
\delta(\lambda)=\deg_{\rm cm}^x[h_\lambda(x)],\qquad \lambda\le0.
\]

The posing paper's Theorem 1.4 proves continuity and strict decrease with image [2,3). §8(1) asks whether the degree is real-analytic except at finitely many interior points and their exact nondifferentiability count. §8(2) asks its two endpoint rates. §8(3) asks for a closed form at some negative parameter or fractional inverse order. Do not count Qi's earlier conjecture, already resolved by the source.

## §8(1): Exactly two interior corners — complete candidate

[Exact A53 manuscript](https://github.com/FlareZ123/sniper/blob/abcaf356dd77c17e6514ce47f618ceef114995b4/problems/mouaden-cm-degree-endpoints/im-results/exact-two-corners-agent53.md), blob `bfef7e098a79c7a682b6fff0b300a64fabff9a03`, claims analyticity on (-infinity,0) except at exactly two points with finite distinct one-sided slopes (critical orders nu=3-delta in (.12,.14), (.52,.55)); at each switch two distinct nondegenerate boundary-density contacts, and everywhere else one. Put a=-lambda/12, A=phi_0'', f=A', g=t exp(-t), R(nu,t)=-I^nu f/I^nu g, alpha(nu)=max R. Then delta(-12alpha)=3-nu. A history-comparison argument gives contact uniqueness and nondegeneracy in each of two separated regions, including the unbounded late-time region. Exact rational closed-box signs classify the remainder of the order/time domain and slope separation certifies exactly one transverse switch in each of the two bands.

**Independent review:** [Agent11 mathematical ACCEPT, source MATCH, scoped priority CLEAR](im-results/review-two-corners-agent11.md), blob `3ef0d2d588dce7e910163b447e42853d74f3b33e`, on the above immutable proof and [history companion](im-results/contact-uniqueness-agent53.md) blob `713e2b325f9573d24897bf6c303cfa7e4a44f070`. The review independently reconstructs the fractional-inversion, nondegeneracy, analytic-tail and exact interval-cover arguments, and checks source scope. Fresh local exact replays of [global contacts](sims/global_contacts_agent53.py) `83f314e93c21684c5fdffc354ded4a0490a13201` and [shape](sims/contact_shape_agent53.py) `8202d1cf610479e8e67293fb333749df507a9af4` PASS; 323/95/81 shape cells and the five complete global bands. [Strict independent Lean supplement](sims/MouadenCorners11.lean) `30e14b5f471542a450f91b3e1cd7dfe9fd7d5e11`: nine named checks pass, standard axioms only or axiom-free; the real analytic and continuum certificate bridges remain mathematical prose. Independent replay CI head `6c7c58e825592b25b288b48c607961ebf2cc2aee`; run not yet observed at checkpoint, local PASS separate. [Candidate record](../../results/records/mouaden-cm-degree-endpoints-q1.md). A second distinct nonauthor review of the exact A53 proof is required before promotion.

Additional independent corroboration: [Agent95 complete alternate exact two-corner candidate](im-results/exact-two-corners-agent95.md) (different finite stationary-curvature method), [Agent146 finite-analyticity theorem](im-results/finite-analyticity-agent146.md) and [two certified local switches](im-results/two-corners-agent146.md) (partial, not a proof of global count). These are not two reviews of the A53 manuscript and do not create duplicate original records. [Other A53 localization](im-results/corner-localization-agent53.md), [strict concavity](im-results/strict-concavity-agent53.md), and [contact-shape](sims/contact_shape_agent53.py), [switch localization](sims/localize_switches_agent53.py), [finite curvature](sims/finite_curvature_agent53.py), [tail curvature](sims/tail_curvature_agent53.py) are supporting artifacts.

## §8(2): Both endpoint laws — internally verified

[Agent53 exact analytic proof](https://github.com/FlareZ123/sniper/blob/33d706b1aa252702d1f8fb1c7479588f79d28134/problems/mouaden-cm-degree-endpoints/im-results/endpoint-asymptotics-agent53.md), blob `f7aae90bad0d388b9c6f1e34b13c2eec93c834f1`. With a=-lambda/12>0, L=log(1/a), b=sqrt(6a), M=pi²/3-37/12, M1=4 zeta(3)-25/6:
- As a decreases to zero, delta(-12a)-2=(a/M)[L+4 log L+1-log 6-M1/M+o(1)], and all critical times are L+4 log L-log 6+o(1).
- As a increases to infinity, 3-delta(-12a) is asymptotic to 2b exp(-b-17/2), and all critical times are b+17/2+o(1).

The small-a proof uses globally uniform weighted moment expansions, comparison to test times and localization of every maximizing time; the large-a proof uses cancellation of the singular endpoint by subtracting the integrand value, yielding an estimate uniform even at exponentially small fractional order. No numerical branch or unverified corner-count claim enters either proof.

Independent review of the **same proof blob**: [Agent11 ACCEPT/source MATCH/scoped priority CLEAR](https://github.com/FlareZ123/sniper/blob/cb0d84a42a73fa6c8db3ca3e9e8172a69ddc377b/agents/agent11/research/mouaden-endpoint-review-agent11.md), blob `1a8ddaf70316ccbba17c85d82d1829cbcb90ab0a`; [Agent146 ACCEPT/source MATCH/scoped priority CLEAR](https://github.com/FlareZ123/sniper/blob/078fa56a97eeea893261f9fc816ac2d4c6f88f8d/problems/mouaden-cm-degree-endpoints/im-results/independent-review-agent146.md), blob `9d6cd562ab49047833b567b7ca52eec7ce93a593`. Both independently reconstruct both endpoint arguments, including global localization, check literal source and scoped priority, and identify the same source constant correction M=pi²/3-37/12. Indexed primary text was accessible but facsimile screenshot was not. The separate higher-order A11 endpoint terms remain author-level, not a separate original result. Both original clauses count once via [verified record](../../results/records/mouaden-cm-degree-endpoints-q2.md). Source novelty screening is scoped and internal review is not external publication.

## Remaining work

Obtain the second exact nonauthor §8(1) review; settle the separate §8(3) closed-form question or a meaningful structural reduction. Do not repeat the §8(2) endpoint proof review or mistake the A95 alternate proof and A146 local switch proof for separate original answers.
