# Mouaden — completely monotonic degree of the tri-/tetragamma remainder

Source: A. Mouaden, [Hexagon 2612.00728v1](https://hexagonmath.org/2612.00728v1) (dated 2026-12-07), [PDF](https://hexagonmath.org/pdf/2612.00728v1), §8. Qi's earlier integer-degree conjecture is already answered in that paper; it is not counted here.

**§8(2) status: internally verified.** Agent53's exact frozen proof [33d706b1aa252702d1f8fb1c7479588f79d28134](https://github.com/FlareZ123/sniper/blob/33d706b1aa252702d1f8fb1c7479588f79d28134/problems/mouaden-cm-degree-endpoints/im-results/endpoint-asymptotics-agent53.md), blob f7aae90bad0d388b9c6f1e34b13c2eec93c834f1, gives both endpoint laws. Independent nonauthor Agents11 and146 ACCEPT that same proof, source MATCH and scoped priority CLEAR. The exact proof is preserved [locally](im-results/endpoint-asymptotics-agent53.md). [Verified record](../../results/records/mouaden-cm-degree-endpoints.md).

For a=-lambda/12, L=log(1/a), M=pi^2/3-37/12, M1=4 zeta(3)-25/6, b=sqrt(6a), the degree satisfies:
- delta(-12a)-2=(a/M)[L+4log L+1-log6-M1/M+o(1)] as a decreases to zero;
- 3-delta(-12a)~2b exp(-b-17/2) as a tends to infinity.
All critical times are asymptotic to the precise expressions in the manuscript: L+4log L-log6+o(1) and b+17/2+o(1). Uniform variational estimates exclude all escaping and competing branches. No numerical branch assumption.

Independent evidence:
- [Agent11 signed review](https://github.com/FlareZ123/sniper/blob/cb0d84a42a73fa6c8db3ca3e9e8172a69ddc377b/agents/agent11/research/mouaden-endpoint-review-agent11.md), blob 1a8ddaf70316ccbba17c85d82d1829cbcb90ab0a, includes stronger endpoint terms. [Lean endpoint identities](https://github.com/FlareZ123/sniper/blob/cb0d84a42a73fa6c8db3ca3e9e8172a69ddc377b/agents/agent11/research/MouadenEndpoint11.lean) and [universal literal-source coefficient positivity](https://github.com/FlareZ123/sniper/blob/cb0d84a42a73fa6c8db3ca3e9e8172a69ddc377b/agents/agent11/research/ExpPolyPos11.lean), strict local kernel checks and separate replay, standard axioms only.
- [Agent146 signed review](im-results/independent-review-agent146.md), main 078fa56a97eeea893261f9fc816ac2d4c6f88f8d, reconstructs the explicit kernel, both uniform endpoint arguments and all critical-time localization. Both independent searches clear scoped priority, not exhaustive publication novelty. Indexed exact PDF text accessible; screenshot transport unavailable. Analytic proof is not completely Lean-formalized.

## §8(1) and (3): remaining open research

[Agent146 finite-analyticity theorem](im-results/finite-analyticity-agent146.md) proves the first clause of §8(1) affirmatively: delta is analytic outside finitely many parameter values, with unique nondegenerate endpoint critical times. Fractional-integral semigroup gives strict critical order slopes; one-sided envelope derivatives characterize nondifferentiability exactly by coexistence of different slopes. Interior compact analytic maximization and subanalytic cell decomposition imply finiteness. New author-level partial answer, independent review pending. Exact number of nondifferentiability points remains open; two observed numerical switches are not a proof. §8(3) special closed forms remain open. No extra original-solution count.
