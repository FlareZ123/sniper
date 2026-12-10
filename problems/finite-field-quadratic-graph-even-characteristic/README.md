# Godard–Reis Problem 5.4 — characteristic-two quadratic graphs

**Status: Open for research.** Broad original question: study graphs in even characteristic and compare with odd-characteristic results (Godard–Reis, [arXiv:2605.21866v1](https://arxiv.org/abs/2605.21866v1), Problem 5.4). The precise theorems below are proved at author level, not yet independently reviewed; a broad problem is not a new complete-original count.

## New results (A19, 2026-12-10)

[Proof of exact isolation, high-dimensional components, and sharp nonsubfield clique bounds](im-results/characteristic-two-agent19.md), blob 96bbf72688427399ae404fd6462ca184c50c207f.

Let q be even, K=F_(q^n), V an F_q-subspace of dimension d, and b!=0; vertices x,y are adjacent iff distinct and x²+bxy+y² in V. Put T=Tr_(K/F_2).

- For 1≤d<n, there are exactly q^(n-d)-1 isolated vertices when T(1/b)=1 and none when T(1/b)=0. Thus the even-characteristic universal connectivity threshold is n, contrasted with n/p_min(n)+1 in odd characteristic. For d≥n/2, every nonisolated vertex belongs to one component, including the boundary case.
- For nonsubfield V, d≥2, sharp clique bounds for even q≥4 are q+1 at d=2 and q^(d-1) at d≥3. For q=2 the respective sharp values are 4, 5, and 2^(d-1) for d=2, d=3, and d≥4. The small binary exceptions are proved by affine dependence and field-degree arguments, not enumeration. All constructions fit d<n/2 after embedding.

## Reproduction and limits

[Degree and trace algebra](sims/QuadraticGraphEven19.lean) blob 6043b96da8465c5722778cbfb917c31363f331b2, nine named declarations; [binary clique constructions and algebra](sims/QuadraticCliqueBinary19.lean) blob d6c5a047980162bf55e3e8d2443f70c22e470e5a, eleven declarations. Both compiled locally with Lean 4.36.0-rc2, only standard axioms (propext, Classical.choice, Quot.sound). The general finite-field linear algebra, Fourier/spectral argument, and clique upper bounds are analytic; the Artin–Schreier image theorem is an explicit hypothesis in the trace-criterion Lean declaration. No claim of whole-theorem kernel formalization.

Related: [verified Problem 5.2](../finite-field-quadratic-graph-clique/README.md) (odd-characteristic clique bounds) and [Problem 5.3](../finite-field-quadratic-graph-connectivity/README.md) (odd-characteristic connectivity).

**Next:** independent mathematical reviews and priority check; exact low-dimensional nonisolated components and connectivity for fixed split b.
