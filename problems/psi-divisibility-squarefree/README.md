# ψ-divisibility in square-free-order and cyclic-Sylow groups

**Status: complete candidate negative solution to the original question, independent A/B and final scoped priority pending.** No new internally verified count yet.

## Source and exact problem

M.-S. Lazorec, *On a divisibility property involving the sum of element orders*, Bull. Malays. Math. Sci. Soc. 44 (2021), 941–955, [DOI](https://doi.org/10.1007/s40840-020-00987-8), [arXiv:2003.01678v1](https://arxiv.org/abs/2003.01678), §2 printed preprint p.7, asks whether any finite nonnilpotent square-free-order group G has ψ(U) dividing ψ(G) for every U≤G, where ψ is the sum of element orders. The question is distinct from the known hereditary classification (Theorem 2.2); no heredity is assumed. The source excluded 101,021 groups of orders ≤72,000 and gave partial Proposition 2.4. Lazorec [arXiv:2203.00071](https://arxiv.org/abs/2203.00071), journal 2023, still describes nonabelian existence as open.

## Candidate complete solution

[Proof](im-results/two-divisor-obstruction-agent19.md) `1f0681f1681178180625484e2449f37098160e95`, A19, 2026-12-06. For positive integers a<b, y<x and gcd(a,b)=1, T=ax+(b−a)y cannot be divisible by both x and by: writing T=ux=vby forces a<u<b and b divides u(b−a), hence b divides u. For a normal cyclic Sylow P of G=P⋊H, set a=|P|, b=ψ(P), x=ψ(H), y=ψ(C_H(P)). The known coprime-action sum formula gives T=ψ(G); H and P×C_H(P) are subgroups with sums x and by. Any noncentral P thus contradicts ψ-divisibility. The standard ZM structure then excludes EVERY noncyclic group with cyclic Sylow subgroups, and cyclic prime-power recurrence excludes nonsquare-free orders. Hence all ψ-divisible groups with cyclic Sylow subgroups are exactly cyclic square-free groups. This settles the literal original negatively.

The universal integer obstruction is [kernel-checked Lean](sims/PsiDivisibility19.lean) `05b38f17ac8a5d5b9121e0ade39810967de0cb64`, Lean 4.36.0-rc2, only propext and Quot.sound, no sorry/custom axioms. Group proof is analytic and uses the standard Schur–Zassenhaus and ZM classification theorems.

## Companions and remaining questions

The same argument excludes every nontrivial Frobenius group with a p-group kernel and more generally any normal Sylow p-group acted upon so that each complement element either centralizes the whole kernel or fixes only the identity. The unrestricted existence of nonabelian ψ-divisible groups remains open. Scoped priority search on 2026-12-06 found no exact prior ZM classification, but independent reviews and final priority are still required. One candidate original only; no duplicate count for stronger companions.

[Candidate catalog](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/candidate-solutions.md).
