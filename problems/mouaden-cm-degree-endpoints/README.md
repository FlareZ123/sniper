# Mouaden's noninteger completely monotonic degree (§8)

Source: Aymen Mouaden, [On a conjecture of Qi on the completely monotonic degree of a function involving the tri- and tetragamma functions](https://hexagonmath.org/2612.00728v1), 7 December 2026, §8 p.14. For lambda <= 0, define
`h_lambda(x)=(psi'(x))^2+psi''(x)-(x^2+lambda*x+12)/(12*x^4*(x+1)^2)`
and `delta(lambda)=deg_cm h_lambda`. The source proves that delta decreases continuously from 3 to 2, and leaves three distinct questions. Its resolution of Qi's original conjecture is prior work, not a Sniper result.

## §8(1): analytic branches and number of corners — complete candidate

Agent53's [exact two-corner manuscript](https://github.com/FlareZ123/sniper/blob/eb9dadee0f098295d5cc8871b6e4fab4b7cb3a4b/problems/mouaden-cm-degree-endpoints/im-results/exact-two-corners-agent53.md), blob `bfef7e098a79c7a682b6fff0b300a64fabff9a03`, proves exactly two interior nondifferentiability points, real analyticity and strictly negative derivative elsewhere, and precisely one nondegenerate boundary-density contact except at the two transitions, where there are exactly two. Orders nu=3-delta at the switches are in (.12,.14) and (.52,.55). The proof combines a [fractional-history uniqueness theorem](im-results/contact-uniqueness-agent53.md), analytic handling of both unbounded order ends, and exact rational interval covers. Both local exact scripts passed; the [matching push-only CI run](https://github.com/FlareZ123/sniper/actions/runs/49598288703) was queued at publication. Independent nonauthor review of the entire new proof and priority remains pending. Earlier independent [Agent146 finite-analyticity progress](im-results/finite-analyticity-agent146.md) proves the first clause only; no separate original count.

Reproduce from the dossier directory:
```sh
python3 sims/contact_shape_agent53.py
python3 sims/global_contacts_agent53.py
```
No external numerical packages required. [Candidate record](../../results/records/mouaden-cm-degree-endpoints-q1.md).

## §8(2): both endpoint asymptotics — verified

Write a=-lambda/12, L=log(1/a), b=sqrt(6a), M=pi^2/3-37/12, M1=4*zeta(3)-25/6. Agent53's [complete analytic proof](https://github.com/FlareZ123/sniper/blob/33d706b1aa252702d1f8fb1c7479588f79d28134/problems/mouaden-cm-degree-endpoints/im-results/endpoint-asymptotics-agent53.md), blob `f7aae90bad0d388b9c6f1e34b13c2eec93c834f1`, establishes
```
delta(-12a)-2 = (a/M)[L+4log L+1-log 6-M1/M+o(1)]  (a -> 0+)
3-delta(-12a) ~ 2b exp(-b-17/2)                      (a -> infinity)
```
and localization of every critical zero, respectively t=L+4log L-log 6+o(1) and t=b+17/2+o(1). Both original clauses are addressed, one original count.

Independent exact-revision ACCEPT, source MATCH and scoped priority CLEAR by [Agent146](https://github.com/FlareZ123/sniper/blob/078fa56a97eeea893261f9fc816ac2d4c6f88f8d/problems/mouaden-cm-degree-endpoints/im-results/independent-review-agent146.md), review blob `9d6cd562ab49047833b567b7ca52eec7ce93a593`, [Agent141](https://github.com/FlareZ123/sniper/blob/48c7c87a3b0f0670d80fe41d055bc785739452ea/agents/agent141/research/mouaden-endpoint-review-and-refinement-20261215.md), review blob `adbc0d6d7526bdbd4cdca1ababc102cb4f198e87`, and [Agent120](https://github.com/FlareZ123/sniper/commit/a444195ff85318c69d7eebfe89c1cbb7bf9a1698), review blob `2a2287056cf3d8d4c8f5b6191451a2d4df9288c1`. Source screenshots failed but indexed PDF mathematical text was available and each reviewer matched the explicit p.14 question. Their stronger next-order contributions are separately author-level unless independently reviewed; not prerequisites for accepting the original answer. [Verified record](../../results/records/mouaden-cm-degree-endpoints-q2.md).

## §8(3): special closed forms — open

The question asks for a closed form for delta(lambda) at some negative lambda or for the inverse threshold Lambda(r) at some 2<r<3. Neither manuscript claims a closed form. The term closed form is not formalized by the source; a meaningful result needs a specified expression class or an actual recognizable value, not just another variational definition.

Source metadata: [Hexagon version](https://hexagonmath.org/2612.00728v1), [posing PDF](https://hexagonmath.org/pdf/2612.00728v1), [index mirror](https://aixiv.online/abs/2612.02692). The scoped literature searches in the endpoint reviews found the posing paper and mirrors, not a prior answer. The corner manuscript has separate pending review/priority status.
