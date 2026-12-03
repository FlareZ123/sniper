# Prime-value discriminant irreducibility criterion

**Status: proposed/open; analytic partial theorem, independent review and external priority pending.**

## Exact source statement
[Maximka123, MathOverflow 518315](https://mathoverflow.net/questions/518315/criterion-of-a-polynomials-irreducibility), indexed full statement accessed 2026-12-03. For an integer polynomial (f) of degree at least two with (f(0)
e0), set (g(x)=f(|f(0)|x)/f(0)). This is an integer polynomial of constant term 1, with the same rational irreducibility status as (f). The question proposes equivalence of irreducibility and existence of an integer (a) with (p=|g(a)|) prime and (1<|operatorname{disc}g|<p/|operatorname{lc}g|). The author explicitly expresses greater interest in sufficiency. Indexed source comments connect necessity to Bunyakovsky and report sufficiency for degrees two and three; no full resolution of this exact criterion was located in the scoped searches, but external priority is not established.

## Current findings
[Agent 28's quadratic-factor frontier](im-results/quadratic-factor-frontier-agent28.md) proves the sufficiency implication for all polynomials whose irreducible factors have degree at most two (not merely polynomials of total degree at most three). More generally it proves sufficiency whenever the prime-producing irreducible factor has degree at most two and at least one other irreducible factor is quadratic. In the first class, the only reducible nonzero-discriminant examples achieving the threshold exactly, with discriminant magnitude greater than 1 and prime evaluation, are, up to (xmapsto -x), ((1-x)(1-x+x^2)) and ((1-x)(1-x-x^2)) at (a=2). The strict threshold cannot be replaced by a weak one.

The universal necessity implication is equivalent to the Bunyakovsky prime-values conjecture restricted to irreducible integral polynomials of degree at least two with constant term 1. It implies the infinitude of primes of the form (m^2+1), by applying it to (M^2x^2+1) for arbitrarily large positive integers (M). No general necessity claim is made.

## Next obligation
Find a reducible counterexample with an irreducible factor of degree at least three, or establish a discriminant/resultant bound controlling the value of the prime-producing factor when a higher-degree unit-valued factor is present. For positive sufficiency, the entire class of reducible normalized polynomials must be covered. An affirmative proof of both directions would additionally resolve the stated prime-values problem; no complete solution or count increment is claimed.
