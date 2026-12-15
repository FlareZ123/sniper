# Lander's conjecture for abelian difference sets

**Status: Open for research.** This dossier records the exact conjecture, the current verified literature boundary, and a new conditional reduction. No complete solution is claimed.

## Original statement

Let (G) be a finite abelian group of order (v), and let (D\subseteq G) be a nontrivial ((v,k,\lambda)) difference set. Put (n=k-\lambda>1). The difference-set identity is
[
\lambda(v-1)=k(k-1),\qquad k^2=n+\lambda v.
]

**Lander's conjecture** (Lander, *Symmetric Designs: An Algebraic Approach*, LMS Lecture Note Series 74, Cambridge University Press, 1983): if a prime (p) divides both (v) and (n), then the Sylow (p)-subgroup of (G) is noncyclic. Equivalently, no abelian group with a cyclic Sylow (p)-subgroup contains a difference set whose order is divisible by (p).

Ryser's conjecture for cyclic difference sets follows immediately, since every Sylow subgroup of a cyclic group is cyclic.

## Literature boundary (checked 15 December 2026)

- Leung–Ma–Schmidt, *Trans. Amer. Math. Soc.* 356 (2004), 4343–4358, prove Lander's conjecture when the difference-set order (n) is a power of a prime (p>3).
- Leung–Ma–Schmidt, *Designs, Codes and Cryptography* 56 (2010), 79–84, constrain the (p=2,3) prime-power cases with a cyclic Sylow subgroup to very small Sylow subgroups and explicit exceptional parameter families.
- Feng–Leung–Schmidt–Smith (2014) settle Hadamard difference sets through order 529 and give further restrictions; the 2026 Hadamard/circulant advances are recorded in the recent literature.
- Kline, “Ryser's conjecture when the order divides the group order,” version 0.3.0 (7 December 2026), proves that a nontrivial cyclic difference set cannot have (n\mid v). Its group-theoretic extension proves the corresponding (n\mid v) case under cyclic-quotient/exponent hypotheses, in particular when the Sylow subgroups at all primes dividing (n) are cyclic. The paper explicitly identifies limitations of its sign method, including the one-odd-prime case and non-self-conjugate outside primes.
- The general Lander conjecture remains unresolved. The 2026 literature index also records it as open; that index is a discovery aid, not a substitute for checking the cited papers.

## New reduction: local valuation and quotient equations

The elementary parameter identity gives
[
k^2-n=\lambda v.
]
If (p^e\parallel v), (a=\nu_p(n)<e), and (p\mid n), then
[
k^2\equiv n\pmod {p^e}.
]
Consequently (2\nu_p(k)=a), so **(a) must be even**. Thus any Lander counterexample with cyclic Sylow (p)-subgroup and (\nu_p(n)<\nu_p(v)) must have even (p)-adic valuation in (n). This is an exact parameter-level obstruction, independent of the difference-set construction.

If the Sylow (p)-subgroup is cyclic of order (p^e), there is a quotient (\pi:G\twoheadrightarrow C_{p^a}) for (a=\nu_p(n)\le e). Writing (B=\pi(D)\in\mathbb Z[C_{p^a}]), the group-ring equation gives
[
BB^*=n+\lambda(v/p^a)J_{p^a}.
]
This quotient equation is the natural input for local character methods. It preserves the exact obstruction without pretending that the projected coefficients form a difference set.

A conditional strengthening of the local character comparison is developed in [the new reduction note](im-results/agent26-single-prime-local-reduction.md). It shows that, under an explicit exponent-gap and self-conjugacy hypothesis, a putative difference set must have square order (n). This is a partial reduction only; it does not settle the square-order residual case or Lander's conjecture.

## Concrete candidate for directed follow-up\n\nThe 2026 GSI open-abelian data include the parameter/group row \\(v,k,\\lambda;G)=(2160,255,30; C_2\\times C_{1080})\\), marked computationally undecided. Here n=225, gcd(v,n)=45, and the Sylow 3- and 5-subgroups are cyclic. This is a concrete Lander instance not covered by the n|v theorem (225 does not divide 2160) or by the prime-power-order theorem (n=3^2 5^2 is mixed). The GSI dataset explicitly does not certify literature-open status, so this is a candidate target pending per-row literature review, not a claim that no proof exists.\n\nThe order-3 character falls under the new reduction: (p=3,a=2,e=3), and (5\equiv-1\pmod3). Hence its value is (\pm15\zeta_3^t), so the projection to (C_3) has fiber sizes either ((95,80,80)) or ((75,90,90)). Independently, for an order-5 character (x_5\in\mathbb Q(\zeta_5)), (x_5\bar x_5=225), (3^2\equiv-1\pmod5), and the prime 5 is totally ramified; the same global-unit/Kronecker argument gives (x_5/15\in\mu_{10}). Thus the projection to (C_5) has fiber sizes either ((63,48,48,48,48)) or ((39,54,54,54,54)). These are structural restrictions only, not a contradiction. The next step is to exploit the larger quotient (C_{240}\cong C_2\times C_8\times C_3\times C_5), or independently reproduce the published (C_{108}/C_{270}) quotient exclusions in a group-independent way.\n\n## Current proof obligations

1. Remove the self-conjugacy condition on prime divisors of (n) other than the common prime (p), or replace it with a weaker condition sufficient to control valuations of the character value.
2. Handle the square-order residual case (n=m^2) when only one prime of (v) divides (m), and (n\nmid v).
3. Handle the small exponent-gap regime (\nu_p(v)<3\nu_p(n)/2), as well as (\nu_p(n)\ge\nu_p(v)).
4. Compare the remaining cases with the 2004 prime-power theorem, the 2010 (p=2,3) classification, Hadamard-specific results, and the 2026 cyclic-quotient theorem before claiming any novelty.

## Reproducibility

The exact finite parameter regression is in [the CI-lane script](https://github.com/FlareZ123/sniper/blob/ci/agent50/problems/landers-conjecture/sims/agent26_parameter_reduction_regression.py). It exhaustively checks parameter triples through (v\le 5000); it is finite corroboration only, not a proof of the conjecture or of the conditional algebraic-number-theory reduction.
