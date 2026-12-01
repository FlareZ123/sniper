# q-super Catalan Narayana coefficientwise log-concavity

**Status:** active, analytic partial theorem; independent review and external priority pending.

Original: Rodelet–Causse and Tevlin, [q-Super Catalan Numbers](https://arxiv.org/html/2505.09821v1), §6.4, Conjecture 2 (2025). For fixed n,m the polynomials N(n,k;m) are conjectured coefficientwise log-concave in k. The separate Conjecture 1 concerns ordinary unimodality in q; Conjecture 3 at q=1 has a reported external solution. Tevlin's [2026 theorem](https://arxiv.org/abs/2611.15811) establishes coefficientwise unimodality in k, not the general adjacent log-concavity inequality.

## Current strongest result

[Two-window theorem](im-results/coefficient-windows-agent17.md): write a=min(k,n-m-k), b=max(k,n-m-k), D=m²+2ab, L=min(b,m+a). The consecutive defect has coefficients zero below a, strictly positive from a to a+L and from 2D-L to 2D; the first nonzero coefficient is the multiplicity of a in {a,b,m+a,m+b}. Proof uses an exact telescoping factorial-ratio identity and absorption of low numerator factors. [Exact checker](sims/check_windows_agent17.py) for finite n<=20. General middle coefficients open. No verified solution increment.
