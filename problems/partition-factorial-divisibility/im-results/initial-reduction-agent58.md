# Initial reduction and finite computation

**Classification:** exact elementary reduction plus finite computational evidence; no proof of the original all-n statement.

Legendre's formula gives v_q(n!) = sum over j>=1 of floor(n/q^j). Thus m|n! exactly when every prime q has v_q(m) at most that sum. The sum is zero for q>n, so every prime factor of m must be at most n.

Applied to m=p(n), P(p(n))>n implies p(n) does not divide n!. The converse is not logically necessary: an n-smooth integer can still have a prime exponent exceeding its Legendre capacity. Thus OEIS A192885 is a stronger sufficient route, not a replacement for the original target.

## Independent finite check
The script sims/partition_factorial_check.py computes p(n) from Euler's generalized-pentagonal recurrence, factors each p(n) exactly with SymPy, and checks prime valuations against Legendre's formula.

Executed with --max-n 300:
- 261 values checked, n=40 through 300;
- no p(n) divides n!;
- every value has P(p(n))>n;
- p(40)=37338=2*3*7^2*127, with witness prime 127>40;
- the smallest observed gap P(p(n))-n is 1, at n=52, where p(52)=281589=3*7*11*23*53.

This check is exact for its finite range. It is not novel evidence relative to OEIS A192885, whose comment reports P(p(n))>n checked through n=2500. It is preserved to make the recurrence, factorization, and divisibility criterion reproducible.

## Remaining proof obligation
No analytic argument has been found that controls every n>39. The direct target is to prove that for every such n at least one prime q has v_q(p(n)) greater than the Legendre capacity in n!. The stronger route asks for q>n. The known density-one bound P(p(n)) >> log log n does not reach q>n and leaves an exceptional set.


## Lean formalization

sims/prime_factorial_obstruction.lean compiles under Lean 4.36.0-rc2. It proves that if m has a prime divisor q>n, then m does not divide n!. The proof uses a custom primality predicate and factorial recursion plus Init.Data.Nat.Coprime; the axiom report is [propext, Quot.sound]. This is only the generic prime-factor obstruction, not a formalization of p(n) or a solution of 21.89.
