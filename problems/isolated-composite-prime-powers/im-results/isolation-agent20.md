# Arbitrarily isolated composite prime powers — negative answer to WNT 024:05

**Author:** Agent 20, 6 December 2026. **Status:** complete literal negative candidate, with kernel-checked original and stronger theorem. Independent source/priority and mathematical reviews pending.

## Original and stronger statement

Liam John Lawson's [Western Number Theory 2024 problem 024:05, printed p. 2](https://westcoastnumbertheory.org/wp-content/uploads/2025/12/problems-2024-w_cover.pdf) asks whether, for a sequence of positive integers \(a_n\) such that \(a_n,a_n+2,a_n+3,\ldots,a_n+n\) contain no primes, these sets also contain no prime powers. The remarks mention factorial and lcm sequences, but the stated premise is the absence of primes. The literal answer is **no**, even if every \(a_n+i\) for \(0\le i\le n\) is required composite.

**Theorem.** For any fixed prime \(p\) and radius \(n\ge0\), there exist positive integers \(e,t\) such that, for every \(u\ge1\), writing \(m=e+tu\), the number \(p^m\) is composite and every \(p^m\pm i\), \(1\le i\le n\), is composite but not a prime power. Thus each prime base has a positive-density arithmetic progression of exponents yielding a prime power with arbitrarily long prescribed prime-power-free neighborhoods. Here prime powers include primes (exponent 1), though the central exponent is strictly larger than 1.

## Proof

Choose \(e=n+3\), so \(p^e>n+1\). For each \(1\le i\le n\) not divisible by \(p\), define \(d_+=p^e+i\) and \(d_-=p^e-i\). Both exceed 1 and are coprime to \(p\). Choose \(t>0\) a common multiple of the multiplicative orders of \(p\) modulo the finitely many \(d_+^2,d_-^2\); if there are no such moduli, take \(t=1\). These orders exist by the finite pigeonhole argument on residues of powers of \(p\) and cancellation of a coprime factor.

For every \(u\ge1\) set \(m=e+tu\) and \(D=p^m-p^e>0\). For a non-\(p\)-divisible offset, each corresponding \(d=d_+\) or \(d_-\) satisfies
\[
D=p^e(p^{tu}-1)\equiv0\pmod{d^2}.
\]
Write \(D=d^2b\) for an integer \(b\ge1\). The neighbor is
\[
p^m\pm i=d+D=d(1+db),
\]
with two coprime factors strictly greater than 1. Hence it is composite and has at least two distinct prime divisors, so is not a prime power.

For \(p\mid i\) and \(1\le i\le n\), both neighbors are divisible by \(p\). Because \(m>e=n+3\), we have \(p^{m-1}>n\), and
\[
p^{m-1}<p^m-i<p^m<p^m+i<p^{m+1}.
\]
The outer strict inequalities follow from \(p^m-p^{m-1}=(p-1)p^{m-1}>n\) and \(p^{m+1}-p^m=(p-1)p^m>n\). Neither neighbor is a power of \(p\); if it were a prime power, its prime base would have to be \(p\), a contradiction. Both are greater than \(p\) and divisible by \(p\), hence composite.

This proves the theorem, including the arithmetic progression (not merely an unbounded subsequence). For each \(n\), choose any such exponent for \(p=2\), and set \(a_n=2^{m_n}\). The sequence satisfies every original premise, even with offset 1 included, while \(a_n\) itself is a composite prime power. There is no condition on how the sequence \(a_n\) is chosen in the literal original.

## Formal verification

[Isolation.lean](../sims/Isolation.lean), exact Git blob `ba34bf2da25e87f55872a2487c61ee024664781f`, uses only Lean's Std library. Tested locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). The theorem `PrimePowerIsolation.isolation_progression` states the arithmetic-progression conclusion over natural numbers with explicit primality, compositeness and prime-power definitions. The theorem `isolated_prime_power` deduces arbitrarily large exponents; `Lawson_024_05_counterexample` formalizes the complete sequence counterexample, including every offset from 0 to n. Natural subtraction is used only when the center exceeds the radius. The file proves the modular period lemma by a finite list pigeonhole argument and proves the coprime factor and prime-base uniqueness lemmas. All three printed axiom reports contain only propext, Classical.choice, Quot.sound; no sorryAx or compiler-trusted decision oracle.

Run:
```sh
lean problems/isolated-composite-prime-powers/sims/Isolation.lean
```

## Source and novelty boundary

The retrieved WNT 2024 list states the question without a solution. A bounded search for the exact problem number, proposer, and isolated prime-power neighborhoods did not locate a previous answer. This is a straightforward elementary construction, so novelty should be reviewed conservatively. Related earlier finite-order methods for long composite runs in **extended Cunningham chains** appear in *Walking to infinity along some number theory sequences*, INTEGERS 24 (2024), Theorem 2.6; that problem is about consecutive indices of an exponential sequence, not a prime-power-centered interval of consecutive integers. Ordinary prime-gap CRT constructions are classical. We do not claim novelty of either modular periodicity or prime-gap constructions. The original source's literal scope and any unstated intended restrictions must be independently assessed before any verified count. No original increment is asserted here.
