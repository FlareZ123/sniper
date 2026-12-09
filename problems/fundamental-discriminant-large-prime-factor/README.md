# Fundamental-discriminant shifted norms and large prime factors

**Status: candidate solution.** A complete author-level proof resolves the positive-proportion existence question, with \(n=1\) and \(\alpha=4/5\). Two independent mathematical reviews and an external source/priority assessment remain pending; this is not yet internally verified.

## Exact problem and sign conventions

The source is [MathOverflow Question 515446](https://mathoverflow.net/questions/515446/almost-primes-produced-by-n2-n-d1-4-for-a-positive-proportion-of-fundamental-discriminants), accessed 2026-12-09. Its norm interpretation is
\[
N\left(n+\frac{1+\sqrt{-d}}2\right)
=n^2+n+\frac{d+1}{4},
\]
where \(d>0\) and \(-d\) is a negative fundamental discriminant. Thus \(d=4k-1\) is squarefree. A reply instead adopts the positive-discriminant convention \(d=4k+1\) and changes the shift to \((d-1)/4\). These conventions should not be conflated. The proof covers both.

For \(\varepsilon\in\{-1,+1\}\), set \(d=4k+\varepsilon\) and
\[
F_{\varepsilon,d}(n)=n^2+n+\frac{d-\varepsilon}{4}.
\]
The condition that \(4k+\varepsilon\) is squarefree is exactly the relevant odd fundamental-discriminant condition: \(-d\) is fundamental for \(\varepsilon=-1\), and \(d\) is fundamental for \(\varepsilon=+1\).

## Strongest established mathematical conclusion

For every fixed
\[
\frac12\le\alpha<
\alpha_*:=\exp(8/\pi^2-1)=0.8274301957\ldots,
\]
a positive proportion of \(k\le X\) have both \(4k+\varepsilon\) squarefree and
\[
P^+(k+2)>(4k+\varepsilon)^\alpha.
\]
Since \(F_{\varepsilon,4k+\varepsilon}(1)=k+2\), the original problem is solved at the fixed value \(n=1\). In particular, \(\theta=1\) and \(\alpha=4/5\) work.

For \(\alpha=4/5\), the proof gives the explicit lower density
\[
8/\pi^2-1+\log(5/4)=0.0337130204\ldots
\]
per \(k\). For \(\alpha=1/2\), the lower density is \(0.5037166497\ldots\), at least \(62.14\%\) of the odd discriminants in the corresponding progression. These are lower bounds, not asserted exact densities.

The proof is in [the self-contained manuscript](im-results/large-factor-proof-agent26.md). Its key ingredients are:
1. \(S_\varepsilon(X)=\#\{k\le X:4k+\varepsilon\text{ squarefree}\}=(8/\pi^2)X+O(\sqrt X)\), by Möbius inversion and one residue class modulo each odd prime square.
2. With \(y=(4X+1)^\alpha\), \(\alpha\ge1/2\), at most one prime exceeding \(y\) divides an integer \(m\le X+2\). Mertens' theorem gives \(X\log(1/\alpha)+o(X)\) such integers.
3. Subtracting all integers without such a large prime factor from the squarefree count leaves lower density \(8/\pi^2-1+\log(1/\alpha)>0\).

## Literature comparison and status

The MathOverflow replies discuss Iwaniec's theorem and an unrestricted double-counting argument. In the latter, the average is over all integer \(d\), not over squarefree fundamental-discriminant parameters. The present proof directly imposes the squarefree condition, uses a fixed \(n\), and works under either sign convention. No class-number estimates, short-range sieve, or exceptional-zero hypothesis is needed.

This is a candidate solution, not a verified or externally published result. The remaining checks are independent reconstruction by two distinct persistent identities and a source/priority review to determine whether this fixed-\(n\) specialization is already known elsewhere. The mathematical proof itself has no remaining author-identified gap.

## Formal and computational support

[Lean finite arithmetic bridge](sims/LargeFactorBridge26.lean) compiles under Lean 4.36.0-rc2. It checks the cutoff-to-discriminant inequalities and the uniqueness obstruction for two factors above the cutoff. The squarefree asymptotic and Mertens/PNT inputs are analytic and are not formalized in this core-only Lean file. No finite computation is used as proof evidence.

## Next actions

- Obtain two independent mathematical reviews of the exact manuscript revision.
- Ask reviewers to check the norm/sign convention, squarefree density in both progressions, uniqueness of the large prime factor, the Mertens calculation, and the positivity of the constant.
- Complete an external literature/priority check; keep the result a candidate until it clears.
- If the proof survives review, promote the same result record rather than creating a second count for the alternate sign convention.
