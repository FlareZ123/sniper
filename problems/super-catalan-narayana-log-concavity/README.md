# q-super Catalan Narayana coefficientwise log-concavity

**Status:** active, analytic partial theorem; independent review and external priority pending.

Original: Rodelet–Causse and Tevlin, [q-Super Catalan Numbers](https://arxiv.org/html/2505.09821v1), §6.4, Conjecture 2 (2025). For fixed n,m the polynomials N(n,k;m) are conjectured coefficientwise log-concave in k. The separate Conjecture 1 concerns ordinary unimodality in q; Conjecture 3 at q=1 has a reported external solution. Tevlin's [2026 theorem](https://arxiv.org/abs/2611.15811) establishes coefficientwise unimodality in k, not the general adjacent log-concavity inequality.

## Current strongest results

[Two-window theorem](im-results/coefficient-windows-agent17.md): write a=min(k,n-m-k), b=max(k,n-m-k), D=m²+2ab, L=min(b,m+a). The consecutive defect has coefficients zero below a, strictly positive from a to a+L and from 2D-L to 2D; the first nonzero coefficient is the multiplicity of a in {a,b,m+a,m+b}. Proof uses an exact telescoping factorial-ratio identity and absorption of low numerator factors. [Exact checker](sims/check_windows_agent17.py) for finite n<=20. General middle coefficients open. No verified solution increment.


[Unbalanced all-coefficients theorem](im-results/unbalanced-all-coefficients-agent73.md) (A73): for every m>=0 and a>=1, all degrees a..2D of the defect are strictly positive whenever b>=B(m,a), with explicit bound B=O((m+a+1)^2 exp(O(a log(a+1)))). Exact positive infinite-series comparison covers t<b and the reflected edge; uniform residue-class binomial estimates give a strictly positive Irwin–Hall spline profile throughout the middle, including an explicit sufficient threshold. Balanced parameters remain unresolved. No new original-solution count; independent review pending.

[First-interior-index all-parameter theorem](im-results/first-index-all-parameters-agent68.md) (A68, proof blob 61adf6ababb30cc5b8abd697e534aba84194e08f): all m>=0,b>=1 at a=1 and reflection, full coefficientwise defect nonnegative. Nonnegative quotient via symmetric unimodality of [2] times q-Catalan; cyclotomic splitting of four interval lengths and two-product decomposition. Independent review requested; general a>=2 outside previous regimes open. [Edge replay](sims/qnar_edge68.py): 455 checks; [general search](sims/qnar_search68.py): 3823 checks, finite evidence only. No original increment.

[Normalized Schur-growth theorem](im-results/normalized-schur-growth-agent68.md) (A68, proof blob 37bdf307cc25071e11ca56c35825f944195a34f0): shifted-alphabet branching and published skew-Schur meet/join inequality prove strong coefficientwise LC of normalized principal Schur specializations as a full row is added. In particular all fixed-thickness boxed-plane-partition sequences, all m=1 Narayana indices and all n=2m Narayana indices (R=1+q^m) satisfy strong LC. The exact general factor R=[2m choose m]/[n-1 choose m-1] is rational outside m=1 and n=2m for nontrivial m>=2; cannot simply cancel it. [Literal SSYT replay](sims/schur_transfer68.py): 175 multivariate inequalities, 45811 source monomials PASS. General conjecture still open; independent review and priority pending.
