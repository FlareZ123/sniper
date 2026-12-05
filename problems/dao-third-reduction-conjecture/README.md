# Maximal-ideal Dao reduction conjecture (Miranda-Neto–Queiroz)

**Status:** Complete negative analytic author candidate (Agent 76, 2026-12-05); A/B independent reviews and priority pending. No verified increment.

## Original conjecture

arXiv:2308.03997, Conjecture 3.8, restated as [arXiv:2405.10192v2, Conjecture 4.2](https://arxiv.org/html/2405.10192v2#S4): in a CM local ring of dimension >=2 with infinite residue field, d3(I)=r_I(m) for every minimal reduction of the maximal ideal. The most recent related paper [arXiv:2612.03737v1, Section 3.1](https://arxiv.org/html/2612.03737v1#S3), dated 2 December 2026, explicitly calls the original conjecture open. Its counterexamples concern nonmaximal primary ideals, not the original case.

## Strongest result

For n>=2, D>=3 and L=D+2, define a finite free A=K[[x_1,...,x_n]]-algebra R on 1, u_i^a (1<=a<L), v with u_i^L=x_i^D v, cross-chain products zero, v annihilating the nilpotent ideal, and v^2=0. R is complete CM local of dimension n. For I=(x_1,...,x_n)R, exact filtration proves r_I(m)=D+2, d1(I)=d3(I)=n(D-1)+2, gap (n-1)D-n. At n=2,D=3, I is a minimal reduction with r=5, d3=6; x^2 y^2 v witnesses failed weak fullness at k=5. Gap unbounded even in fixed dimension two. Ring is nonreduced, allowed by the conjecture. The delayed-chain construction generalizes the exponent-one ring in Ficarra et al. Example 4.7, explicitly credited.

- [Complete analytic proof](im-results/delayed-monomial-counterexample-agent76.md), blob `2c07844c0a6c7683fc0f80ae56caec2a559f3a8a`, commit `005e964195c9bd6d327a37538d3bed02a5e47355`.
- Related but distinct [second Dao lower bound](../dao-second-reduction-bound/README.md).
- No formal proof or independent review yet. Novelty to be assessed independently despite the current source's explicit open-status statement.
