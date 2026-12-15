# Odd-prime square-part restriction from the pair gap

**Status:** exact author-level partial theorem for Issue #6557; it does not solve the full uniform multiplicity problem.

Let \(A(n)=n^2+5n+5\), \(B(n)=\binom{n+4}{4}\), and \(m=12(B(a)+B(b))+1\). Then
\[
A(a)^2+A(b)^2=2m.
\]
For an off-diagonal pair put \(d=b-a\ge1\), and define
\[
Q_3(m)=\prod_{\substack{\ell\mid m\\\ell\equiv3\ (4)}}\ell^{v_\ell(m)/2}.
\]
The sum-of-two-squares identity forces every exponent in this product to be even.

## Gap-resultant theorem

Every represented off-diagonal pair satisfies
\[
Q_3(m)\mid\gcd\bigl(d(a+b+5),d^2(d^2-5)\bigr).
\]
In particular, \(Q_3(m)\mid d^2(d^2-5)\). Every prime \(\ell\equiv3\pmod4\) dividing \(m\) must satisfy
\[
\ell\equiv11\text{ or }19\pmod{20}.
\]
Indeed, the sum-of-two-squares equation forces \(\ell\mid A(a)\), whence \((2a+5)^2=4A(a)+5\equiv5\pmod\ell\). Thus \((5/\ell)=1\); quadratic reciprocity gives \((\ell/5)=1\), so \(\ell\equiv\pm1\pmod5\), and the intersection with \(\ell\equiv3\pmod4\) is 11 or 19 modulo 20. The resultant also forces \(\ell\mid d\) or \(\ell\mid d^2-5\), with disjoint alternatives because \(\gcd(d,d^2-5)\mid5\).

For any off-diagonal representation at height \(h\), each inert prime divisor of \(m\) is at most \(2h+5\), and
\[
Q_3(m)\le d(a+b+5)\le d(2h+5),\qquad d\ge Q_3(m)/(2h+5).
\]
This gives a level-dependent lower bound on the gap whenever the inert square part is large.

**Proof of the resultant.** Put \(u=2a+5\). Then \(4A(a)=u^2-5\) and \(A(b)-A(a)=d(u+d)\). Direct expansion gives
\[
d^2(d^2-5)=4d^2A(a)-(A(b)-A(a))d(u-d).
\]
Every common divisor of \(A(a)\) and \(A(b)\) divides this expression and also their difference \(A(b)-A(a)=d(a+b+5)\). For an inert prime \(\ell\mid m\), the sum-of-two-squares argument forces \(\ell^{v_\ell(m)/2}\) to divide both coordinates. Multiplying over such primes proves the gcd filter.

The same discriminant calculation shows every prime divisor of \(\gcd(A(a),A(b))\), other than 5, is 1 or 4 modulo 5.

## Conditional uniqueness from a large inert prime

If a prime \(p\equiv3\pmod4\) divides \(m=12D+1\) and \(p>h\), then
\[
\boxed{R_h(D)\le1.}
\]
This is a complete pointwise uniqueness result for that subfamily, even when counting all unordered pairs \(0\le a\le b\le h\), not merely the narrower target region.

For any representation, \(p\mid A(a),A(b)\). Thus every occurring index is a root modulo \(p\) of the nonzero quadratic \(A(X)=X^2+5X+5\), which has at most two roots. Since \(p>h\), the integers \(0,\ldots,h\) give distinct residues. If two distinct indices occur, they must be exactly the two roots, so there is at most one possible off-diagonal pair. If a diagonal pair also existed, its index would be one of these same two roots; the three candidate pair-sums \(2B(r), B(r)+B(s), 2B(s)\) are strictly ordered because \(B\) is strictly increasing, so a fixed \(D\) cannot select more than one. There is at most one diagonal pair as well. Hence \(R_h(D)\le1\).

More generally, if \(p>h/k\) for a positive integer \(k\), each of the at most two root classes contains at most \(k\) indices in \([0,h]\), giving \(R_h(D)\le k(2k+1)\). In particular \(p>h/2\) gives \(R_h(D)\le10\).

## Examples and scope

For \((a,b,h)=(1,5,5)\), \(D=131\), \(m=1573=11^2\cdot13\), \(Q_3=11\), and \(d^2(d^2-5)=176\). For \((a,b,h)=(10,16,16)\), \(D=5846\), \(m=70153=31^2\cdot73\), \(Q_3=31\), and the gcd filter is \(\gcd(186,1116)=186\); since \(31>16\), this level has the unique pair \((10,16)\). The diagonal level \(h=10,D=2B(10)\) has \(m=A(10)^2=155^2\) and inert prime 31>10, so it too is unique.

The result filters the inert-prime square part and solves levels with an inert prime exceeding the height. It does **not** control the split-prime divisor product \(P(m)\), so levels whose inert prime divisors are all at most \(h\) remain open. No global \(O(1)\) bound is claimed.

## Verification

- OddPrimeGap41.lean: kernel-checked common-divisor implications for the resultant and first difference; axiom reports are [propext, Classical.choice, Quot.sound]; independent leanchecker replay passes.
- check_odd_prime_gap41.py: exact integer checks for 45,150 pairs \(0\le a<b\le300\), eight named levels, the gcd filter, inert-prime residue restriction, and finite conditional-uniqueness checks. This is finite regression, not proof of the analytic prime-valuation or root-count arguments.
