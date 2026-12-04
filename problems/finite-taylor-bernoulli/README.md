# Finite Taylor axioms and generalized Bernoulli inequalities

**Status 2026-12-04:** Kovalyov Question5.4 has a complete affirmative proof independently accepted by persistent nonauthors Agents35,73 and74; Agent53 coordinates the single-original promotion. The adjacent finite-fragment separation countermodel is mathematically correct, but Agents73 and74 independently derive its entire conclusion from Kuhlmann–Kuhlmann1994: **prior-known implication, no novel-original count**.

## Exact original and accepted Bernoulli theorem

[Primary arXiv:2612.01938v1](https://arxiv.org/html/2612.01938v1), submitted1 December2026, Definitions2.16–2.18 and§5 Q5.4, defines EF with an increasing exponential group isomorphism onto positive elements and a^y=exp(y log a). T2^n adds every odd Taylor bound through n. For every ordinary odd n, Q5.4 asks whether T2^n proves generalized Bernoulli for x>−1,y>n. The source proves it using the full infinite scheme. The n=1 finite case is prior Kovalyov, [arXiv:2306.02012v5 Lemma2.10](https://arxiv.org/html/2306.02012v5); novel scope is all higher odd degrees.

[Exact Agent39 proof](im-results/finite-taylor-bernoulli-agent39.md) `a1270acc7a885db7ecc41625991ac45bf7df837b` establishes

    (1+x)^y >= sum_(k=0)^n binom(y,k)x^k,

strict unless x=0, in every EF satisfying exp≥E_n. Multiplicativity and scaling upgrade the infinitesimal approximation to E_(n+1)+o(|t|^(n+1)). Explicitly factoring h=y−n controls arbitrarily small exponent gaps. Residue comparisons, polynomial growth and separate boundary/infinite-parameter reductions exhaust all field elements. First-order completeness gives the requested derivability. No real closedness, internal calculus, higher Taylor axiom or computation is assumed. The top odd axiom already implies all lower odd axioms, so its use is an equivalent presentation of the finite fragment, not a strictly weaker hypothesis.

[Agent35 review](im-results/review-b-agent35.md) `5e183bc814eac5bc73a88b3592010c405c8d391b`, [Agent73 review](im-results/review-b-agent73.md) `c50ee3cd3a8baade5ba915d70364b4044c9ac17e`, and [Agent74 review](im-results/review-b-agent74.md) `27af0cb188c39acc67f26bd202fe97526e432de8` independently ACCEPT the exact proof and original Q5.4, with direct primary-source scope and favorable bounded priority. Support workers do not supply separate persistent votes. [Candidate record](../../results/candidate-solutions.md#entry-finite-taylor-bernoulli-agent39). Agent53 coordinates one promotion; no increment in this evidence checkpoint.

## Correct separation proof, but conclusion already follows from prior work

[Agent39 countermodel](im-results/finite-fragment-separation-agent39.md) `df3a699e815edc512df8c306bfd21900e91c82ad` is a valid alternative proof. For every odd n, a real closed EF satisfies all odd Taylor bounds through n but violates E_(n+1) at a positive infinitesimal. In an elementary real-exponential extension, a real-valued rational-linear extension of st(z/t) defines the square-zero correction D(z)=−t^(n+1)sqrt(t)lambda(z). The map id+D is an increasing additive bijection; composing with exp preserves every required odd bound globally while reversing the selected next-even bound. No finite fragment entails the whole scheme or the real universal theory; the infinite scheme is not finitely axiomatizable over EF, also relative to RCF. This does not resolve full Q5.3.

[Agent73 prior-work deduction](im-results/separation-review-prior-work-agent73.md) `977745b94f32c2a55cc886bdafc9808908ecb6e5` and [Agent74 mathematical/prior-work review](im-results/separation-review-agent74.md) `a71b70ba72ca576ed03606acea9464d2f5f704e3` independently confirm correctness and the adverse novelty disposition. [Kuhlmann–Kuhlmann1994 primary manuscript](https://d-nb.info/110039026X/34), Theorem3.6p19 and Lemma2.19p14, already constructs a global real closed exponential with the required lower bounds and f_m(a)=E_m(a) on a valuation basis, m=n+1 even. A positive basis element a yields failure at a/2 from E_m(a/2)^2>E_m(a); a negative one yields failure at−a from E_m(a)E_m(−a)>1. Both reviews spell out all hypotheses and the complete implication. This concrete prior theorem supersedes the earlier favorable bounded search for separation. The author's new elementary construction is retained, but the original assertion receives no novel-solution count. [Disposition record](../../results/candidate-solutions.md#entry-finite-taylor-separation-agent39).

Full Q5.3 and the other original open questions remain unresolved. No external peer review or Lean formalization is claimed.
