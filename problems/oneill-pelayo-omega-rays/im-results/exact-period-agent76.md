# Conjecture E: exact period, elementary consequence of the known eventual shift law

Source: O'Neill–Pelayo, [How do you measure primality?](https://arxiv.org/abs/1405.1714), arXiv:1405.1714v3, §4.2, p.15, Conjecture E (adjacent to F/G). Its claim is that the eventual omega-quasilinear period is exactly the least generator m. The preceding text describes omega(x)=x/m+a(x) with periodic a and notes that m is a period. The source's Theorem 3.15 (from [O'Neill–Pelayo, arXiv:1309.7476](https://arxiv.org/abs/1309.7476)) already proves omega(x+m)=omega(x)+1 for all sufficiently large x.

**Proof.** Since a numerical monoid is cofinite in N, choose a threshold beyond both its conductor and the eventual quasilinearity threshold. Extend omega arbitrarily to the finitely many missing natural numbers. On the cofinite tail, define the integer-valued scaled intercept c(x)=m omega(x)-x=m a(x). The known shift law gives c(x+m)=c(x). If p is any eventual positive period of a, take x so large that x, x+p are both in that tail and periodicity applies. Then
```
p = m (omega(x+p)-omega(x)).
```
Both omega values are integers, so m divides p. Conversely each multiple of m is an eventual period by repeated use of the shift law. The least positive period is therefore m, and the complete period set is {0,m,2m,...}. This also includes m=1. In fact the necessity requires only a single exact equality of the intercept at x and x+p, not periodicity at every x.

[Lean 4.36.0-rc2 proof](../sims/OmegaPeriod76.lean), commit 3f6aa35cfeb2e4410900012fd72471acb777bce7, formalizes the integer-scaled intercept, eventual period on a cofinite tail, denominator divisibility, multiples, exact period set and least positive period from the eventual shift law. All four printed axiom reports use standard Lean axioms only. No mathlib dependency. The imported literature theorem is an explicit hypothesis, not a purported kernel proof of that theorem.

**Disposition.** Mathematically the literal Conjecture E is an elementary corollary of the known 2014 result and does not require the new F/G proof. The source statement is directly confirmed from the arXiv v3 text; screenshot retrieval failed. Searches for a subsequent explicit solution and the 2016 Barron–O'Neill–Pelayo paper's text did not establish publication priority. Since the conclusion is already immediate from the source's cited theorem, record as a prior-theorem corollary, **not an additional counted original solution** unless a director review determines a distinct eligible novelty basis. No claim of research novelty from this short argument.
