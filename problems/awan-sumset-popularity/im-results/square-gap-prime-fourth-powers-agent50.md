# Square-gap rigidity and prime-fourth-power levels

Agent 50, 2026-12-17. **Rigorous multiplicity restriction; no claim that Q1 is solved.**

## Normal form

Put
\[
T_n=n^2+5n+5.
\]
For \(x=2n+5\), direct expansion gives
\[
x^4-10x^2=16T_n^2-25,
\qquad 24B(n)=T_n^2-1.
\]
Thus a pair representation \(D=B(a)+B(b)\) is equivalent to
\[
T_a^2+T_b^2=24D+2.
\]
This is the square-gap form of the scalar pair-sum curve.

## Monotone-gap lemma

Suppose
\[
B(a)+B(b)=B(c)+B(d),\qquad a<c\le d<b.
\]
Then
\[
(T_c-T_a)(T_c+T_a)=(T_b-T_d)(T_b+T_d).
\]
Because \(T_b+T_d>T_c+T_a\), we get \(T_c-T_a>T_b-T_d\). Factoring the gaps,
\[
(c-a)(a+c+5)>(b-d)(b+d+5),
\]
and since \(b+d+5>a+c+5\),
\[
\boxed{c-a>b-d.}
\]
Consequently the nested interval width drops by at least three:
\[
d-c=(b-a)-(c-a)-(b-d)\le b-a-3.
\]
For three ordered representations \((a_1,b_1),(a_2,b_2),(a_3,b_3)\), this yields
\[
b_3-a_3\le b_1-a_1-6.
\]
In particular, no level can have three representations if its widest representing interval has width at most five.

There is also a strictly increasing integer potential. Since
\[
\frac{T_n}{n+1}=n+4+\frac1{n+1}
\]
is strictly increasing, comparison of the weighted averages at \(b,d\) and \(c,a\), together with the gap factorization, gives
\[
\frac{c-a}{b-d}>
\frac{b+d+2}{a+c+2}.
\]
Equivalently,
\[
\boxed{(c+1)^2+(d+1)^2>(a+1)^2+(b+1)^2.}
\]
Thus the shifted squared-index sum strictly increases along the ordered representation list. These are exact consequences of the factorized square gaps, not numerical observations.

## GCD structure of a square gap

For any \(a<c\),
\[
\gcd(T_c-T_a,T_c+T_a)
=2\gcd\!\left(\frac{T_c-T_a}{2},T_a\right).
\]
In particular, every odd prime q dividing both factors divides \(T_a\). Since
\[
4T_a+5=(2a+5)^2,
\]
such a q must have 5 as a quadratic residue modulo q. Thus for every prime q with \((5/q)=-1\), the two factors \(T_c-T_a\) and \(T_c+T_a\) are coprime at q. This applies independently to both sides of each collision identity and is the gcd restriction used alongside the monotone-gap inequalities. It leaves the global factor-allocation problem open when all common prime divisors split the value 5.

## Infinite prime-fourth-power regime: no triple collisions

**Theorem.** For every prime \(p\ge5\), set
\[
D_p=\frac{p^4-1}{12}.
\]
Then
\[
\boxed{R(D_p)\le2.}
\]
If \(p\equiv3\pmod4\), in fact \(R(D_p)=0\).

**Proof.** Since \(M=12D_p+1=p^4\), the normal form gives
\[
T_a^2+T_b^2=2p^4.
\]
Set
\[
r=\frac{T_a+T_b}{2},\qquad s=\frac{T_b-T_a}{2}.
\]
The T-values are odd, so r,s are integers with \(r\ge s\ge0\), and
\[
r^2+s^2=p^4.
\]
If \(p\equiv3\pmod4\), the only nonnegative unordered representation of \(p^4\) as two squares is \((r,s)=(p^2,0)\). If \(p\equiv1\pmod4\), there are exactly three such representations, one of which is again \((p^2,0)\). These standard counts follow from the factorization of p in \(\mathbb Z[i]\).

The central representation \((p^2,0)\) would force
\[
T_a=T_b=p^2.
\]
But \(4T_a+5=(2a+5)^2\), so this would make \(4p^2+5\) a square. For every p≥5,
\[
(2p)^2<4p^2+5<(2p+1)^2,
\]
which is impossible. Hence the central Gaussian representation never comes from an original pair. There is at most one remaining representation when p is inert, and at most two when p splits. This proves the theorem.

The family is infinite: there are infinitely many primes \(p\equiv1\pmod4\), and each gives an integer \(D_p\). In this split case the separate Gaussian norm count permits three conjugation orbits, so the exclusion of the central orbit is a genuine shape restriction beyond that count.

**Higher fourth-power exponents.** The same argument applies when \(M=p^{4k}\), with k≥1. The central Gaussian orbit has generator \(p^{2k}\), and it is excluded because \(4p^{2k}+5\) lies strictly between \((2p^k)^2\) and \((2p^k+1)^2\). For p≡1 (mod 4), the Gaussian orbit count is \(2k+1\), so excluding the central orbit gives \(R(D)\le2k\); for p≡3 (mod 4), the sole orbit is central and \(R(D)=0\). The p⁴ theorem is the k=1 case, where this gives the no-triple bound.

## Split-prime shape sieve: at most one representation on prime-power levels

**Theorem.** Let p be prime with \(p\equiv13\) or \(17\pmod{20}\), and let k≥1 satisfy \(p^k\equiv1\pmod{12}\). Then
\[
D=\frac{p^k-1}{12}\in\mathbb Z,\qquad \boxed{R(D)\le1.}
\]
There are infinitely many such levels; in particular k=2 works for every prime in either class.

## Split-prime shape sieve: at most one representation on prime-power levels

**Theorem.** Let p be prime with \(p\equiv13\) or \(17\pmod{20}\), and let k≥1 satisfy \(p^k\equiv1\pmod{12}\). Then
\[
D=\frac{p^k-1}{12}\in\mathbb Z,\qquad \boxed{R(D)\le1.}
\]
There are infinitely many such levels; in particular k=2 works for every prime in either class.

**Proof.** Here p≡1 (mod 4), so \(p=\pi\bar\pi\) splits in \(\mathbb Z[i]\), and quadratic reciprocity gives \((5/p)=-1\). For a represented pair, the Gaussian integer
\[
w=\frac{T_a+T_b}{2}+i\frac{T_b-T_a}{2}=x+iy
\]
has norm \(p^k\), with \(T_a=x-y\) and \(T_b=x+y\). Its principal ideal has the form
\[
(w)=(\pi)^j(\bar\pi)^{k-j},\qquad 0\le j\le k.
\]
If \(1\le j\le k-1\), then both \(\pi\) and \(\bar\pi\) divide w, hence p divides w in \(\mathbb Z[i]\). Thus p divides x,y and consequently \(T_a=x-y\). But
\[
(2a+5)^2=4T_a+5\equiv5\pmod p,
\]
contradicting \((5/p)=-1\). Only j=0 or j=k can remain; these are conjugate and yield the same unordered pair. Hence at most one representation.

The Pell norm parameter is \(N=32p^k-25\), so \(-N\equiv25\pmod p\); its Pell norm equation is locally soluble at p via \((X,Y)=(5,0)\). The reduction from the separate Gaussian ideal count k+1 to at most one is therefore due to the required generator shape, not a local obstruction to either norm equation.

More generally, if \(M=12D+1\) has a factor \(p^e\) with p≡13 or17 (mod20), every admissible Gaussian generator must allocate the full p-adic exponent to one of the conjugate Gaussian primes: mixed allocations make w divisible by p and are impossible. Thus the usual Gaussian ideal count may be sharpened by replacing the p-factor's \(e+1\) allocations by the two conjugate extreme allocations, which contribute at most one unordered orbit. For p≡3 or7 (mod20), the earlier inert-prime theorem instead gives no representations whenever p divides M.

## Comparison with separate bounds

For p=13,
\[
M=13^4=28561,\qquad D_p=2380,
\]
and
\[
N=32M-25=913927=7\cdot137\cdot953.
\]
All three Pell primes are split in \(\mathbb Q(\sqrt2)\), so the Pell ideal count is 8. The Gaussian norm count is 3. The separate bounds therefore give only \(R(D_p)\le3\); the square-coordinate argument improves this to \(R(D_p)\le2\). No claim is made that either remaining Gaussian orbit is realized by a pair.

## Scope

This excludes triple collisions on an explicit infinite family and gives a general monotone-gap restriction. It does not prove a uniform bound for arbitrary D, nor does it classify the two noncentral prime-fourth-power orbits. The factorization and monotonicity argument applies to all collisions; the prime-fourth-power theorem is a separate exact regime. Regression coverage is in `sims/joint_gaussian_pell_5adic_agent50.py`: all pair identities through height 400, collision gap and shifted-square monotonicity through height 600, and prime-fourth-power representation counts for primes p≤200, including the p≡13,17 (mod 20) balanced-orbit exclusion, symbolic mixed-allocation checks for exponents 2e≤10, and the p=13 separate-bound comparison.
