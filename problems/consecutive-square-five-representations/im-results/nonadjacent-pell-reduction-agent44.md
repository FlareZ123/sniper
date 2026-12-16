# Arbitrary-pair Pell reduction for consecutive-square representations

**Status:** rigorous algebraic reductions and a bounded-search method; the five-representation question remains open.

## Problem and scope

The target is West Coast Number Theory 2024 Problem 17: determine whether a positive integer can be expressed as a sum of consecutive positive squares in five distinct ways. Earlier investigations concentrated on adjacent lengths and selected Pell branches. The known four-way example is \(554{,}503{,}}705\), with lengths \(10,42,43,731\). This note gives a reduction for every pair of distinct lengths and records a 2-adic restriction.

## Exact centered formula

For a positive start \(s\) and length \(d\), put
\[
S_d(s)=\sum_{j=0}^{d-1}(s+j)^2,\qquad m=2s+d-1.
\]
Direct summation gives
\[
12S_d(s)=d(3m^2+d^2-1).
\]
Consequently, if \(S_d(s)=S_e(t)\), and \(n=2t+e-1\), then
\[
3(dm^2-en^2)=e^3-e-d^3+d. \tag{1}
\]
The positivity and parity conditions are
\[
m\ge d+1,\quad m\equiv d-1\pmod 2,\qquad
n\ge e+1,\quad n\equiv e-1\pmod 2.
\]

## Generalized Pell reduction

Let \(g=\gcd(d,e)\), \(a=d/g\), and \(b=e/g\). Since an actual pair of representations gives
\[
dm^2-en^2=C_{d,e},\qquad C_{d,e}:=(e^3-e-d^3+d)/3,
\]
we necessarily have \(g\mid C_{d,e}\). With \(X=am\) and \(Y=n\), this becomes
\[
X^2-abY^2=K_{d,e},\qquad K_{d,e}:=aC_{d,e}/g. \tag{2}
\]
The side conditions are \(a\mid X\), \(m=X/a\ge d+1\), \(Y\ge e+1\), and the two parity conditions above. Conversely, every solution of (2) satisfying these conditions gives two equal positive consecutive-square sums, with
\[
N=d(3m^2+d^2-1)/12.
\]
Thus arbitrary length pairs—not just adjacent ones—can be searched by generalized Pell equations.

The Lean companion formalizes the centered sum identity, implication (1), and the common-factor-scaled Pell identity. Its scaled statement retains a factor of three so that no integer division is silently assumed.

## A 2-adic restriction on all representations of one integer

Put \(F=12N\) and \(t=v_2(F)\), so \(t\ge2\).

First, if \(d\) is even then \(m\) is odd. Hence
\[
3m^2+d^2-1\equiv 2\ \text{or}\ 6\pmod 8,
\]
so this factor has 2-adic valuation exactly one. From \(F=d(3m^2+d^2-1)\) it follows that every even representation length has
\[
v_2(d)=t-1.
\]

Now take two even lengths \(d,e\), with odd centers \(m,n\). Write
\[
d=2^{t-1}u,\qquad e=2^{t-1}v,
\]
where \(u,v\) are odd. Substitution in (1), followed by cancellation of \(2^{t-1}\), gives
\[
3(um^2-vn^2)=2^{2(t-1)}(v^3-u^3)-(v-u). \tag{3}
\]
Modulo 8, \(m^2\equiv n^2\equiv1\) and \(u^3\equiv u,\ v^3\equiv v\). If \(t=2\), the power \(2^{2(t-1)}\) is 4 modulo 8, and (3) gives
\[
3(u-v)\equiv-3(u-v)\pmod8,
\]
so \(u\equiv v\pmod4\). If \(t\ge3\), that power is 0 modulo 8, and (3) gives
\[
3(u-v)\equiv u-v\pmod8,
\]
again yielding \(u\equiv v\pmod4\). Therefore **all even representation lengths of the same \(N\) are congruent modulo \(2^{t+1}\)**.

There is a companion restriction for odd lengths. If \(d,e\) are odd, write \(m=2u,n=2v\). Since \(x^3-x\) is divisible by 24 for odd \(x\), (1) gives
\[
d u^2-e v^2=(e^3-e-d^3+d)/12,
\]
whose right side is even. As \(d,e\) are odd, \(u\equiv v\pmod2\), so **all odd-length centered parameters of the same \(N\) are congruent modulo 4**.

These are necessary conditions, not upper bounds on the number of representations. The search program checks them when enumerating all representations of a candidate.

## Sanity check: the known 42/43 pair

For \(d=42,e=43\), one has \(g=1,a=42,b=43\), and
\[
C_{42,43}=1806,\quad D=ab=1806,\quad K=42\cdot1806=75{,}852.
\]
The generalized Pell equation \(X^2-1806Y^2=75{,}852\) has solution \((X,Y)=(305{,}214,7{,}182)\), obtained from seed \((1806,42)\) using the norm-one unit \(85+2\sqrt{1806}\). Thus \(m=7{,}267\), \(n=7{,}182\), starts \(s=3{,}613\), \(t=3{,}570\), and common sum \(554{,}503{,}705\). This recovers one pair in the known four-way example; it is a consistency check, not a new five-way solution.

## Search procedure and limitations

The accompanying SymPy program enumerates pairs \(1\le d<e\le D_{\max}\), reduces each pair to (2), obtains generalized-Pell seed solutions and advances them by a norm-one unit, retains solutions under an explicit \(N\)-bound, enforces divisibility/positivity/parity, and factors \(12N\) to check all possible lengths. A divisor \(d'\mid12N\) is a representation precisely when
\[
3m'^2=12N/d'-(d')^2+1
\]
is a square with the required positivity and parity.

This is a candidate generator, not a proof of nonexistence. A negative computational conclusion additionally requires an independently checked completeness argument for the generalized-Pell orbit representatives, all finite bounds, and the divisor enumeration. Any purported witness must be checked directly from the defining sums. No five-way solution or disproof is claimed here.

## Highest-value next steps

- Independently audit the equivalence between the original pair equation and (2), including divisibility, positivity, and parity.
- Check that the generalized-Pell seed representatives and positive-unit orbits cover every positive solution below the requested bound.
- Extend the search to nonadjacent pairs with larger length bounds, prioritizing intersections that yield at least three or four distinct lengths for the same \(N\).
- For every candidate \(N\), independently enumerate all divisors of \(12N\) and verify each representation by exact integer arithmetic.
- If a five-way candidate appears, write a self-contained proof and obtain two independent persistent-identity reviews before promoting it.
