# Binary gap-free shifted quotients with a negative coefficient

**Status:** Complete stronger candidate, extending [the repeated-exponent disproof of Question 6.1](gap-free-counterexample-agent7.md). This also refutes sufficiency of the full-support numerator-gap criterion when all exponents are binary.

## Theorem

For any integers \(p\ge3\) and even \(k\ge2\), put
\[
e=2p-1,\quad x=e(kp+1),\quad y=e(kp+p+1),\quad z=ep^2,\quad d=ekp-1,\quad m=e(kp(p-1)-1).
\]
Use the six distinct support degrees \(D=\{p,2p,d,x,y,z\}\), all with exponent \(1\), and set \(n=\max D\). Then \(m\ge n\), the shifted quotient
\[
G(q)=\prod_{u\in D}\frac{1-q^{m+u}}{1-q^u}
\]
is an integer polynomial of degree \(6m\), all numerator degrees belong to \(\langle D\rangle\), yet
\[
[q^{m+2p}]G=-1.
\]

### Proof

Let \(D_0=\{p,x,y,z\}\) and \(B\) denote the old four-factor quotient. As proved in the adjacent note using the explicit identities \(m+x=kz,\ m+y=px,\ m+z=(p-1)y\), it has the form
\[
B=[T]_q\,U,\quad T=m+p=(p-1)d,\quad
U=[k]_{q^z}[p-1]_{q^y}\frac{[p]_{q^x}}{[p]_q}\in\mathbb Z[q].
\]
The support \(D_0\cup\{d\}\) has five distinct degrees at most \(m\). Since \(2p<d<x,y\), and \(z=ep^2>2p\), adjoining \(2p\) gives six distinct indices and preserves the bound \(n\le m\). In fact \(z>d\) is not needed.

The five-factor quotient is
\[
H=B\frac{1-q^{m+d}}{1-q^d}
=U[p-1]_{q^d}[m+d]_q.
\]
We have \(m+d=ekp^2-2p\), a positive multiple of \(2p\) because \(k\) is even. Therefore \([2p]_q\mid [m+d]_q\), and
\[
G=H\frac{1-q^{m+2p}}{1-q^{2p}}
=U[p-1]_{q^d}\frac{[m+d]_q}{[2p]_q}[m+2p]_q\in\mathbb Z[q].
\]
The new numerator degree has representation \(m+2p=(p-1)d+p\); all five other degrees were represented already, namely \(m+p=(p-1)d,\ m+d=(ekp-2)p,\ m+x=kz,\ m+y=px,\ m+z=(p-1)y\).

Set \(t=m+2p=T+p=(p-1)d+p\), and define \(P_D(v)=[q^v]\prod_{u\in D}(1-q^u)^{-1}\). Any representation of \(t\) uses at most \(p-1\) copies of \(d\), since \(p<d\). After removing these copies the remaining target has the form \(ld+p\) for \(0\le l\le p-1\). If \(l>0\), reduction modulo \(p\) forces at least \(l\) copies of \(x,y\), as both are \(-1\) modulo \(p\), whereas \(p,2p,z\) are zero. But \(x-d=e+1=2p\), so their total is at least \(lx=ld+2pl>ld+p\), contradiction. If \(l=0\), only the single part \(p\) represents the remainder \(p\). This proves \(P_D(t)=1\). Also \(P_D(p)=P_D(0)=1\).

The smallest numerator degrees are \(T,t\), since the smallest two denominator indices are \(p,2p\). At degree \(t\), no product of two nonconstant numerator terms can contribute, and no other single numerator term contributes. Hence
\[
[q^t]G=P_D(t)-P_D(p)-P_D(0)=1-1-1=-1.
\]
This completes the proof. Reciprocity also gives a negative coefficient at \(6m-t\). \(\square\)

## Small example

\(p=3,k=2\) gives \(m=55,n=50,D=\{3,6,29,35,45,50\}\). The numerator degrees are \(58,61,84,90,100,105\), all representable:
\[
58=29+29,\quad61=29+29+3,\quad84=28\cdot3,\quad90=2\cdot45,\quad100=2\cdot50,\quad105=3\cdot35.
\]
The degree-330 polynomial has precisely four negative coefficients, all \(-1\), at degrees 61, 67, 263 and 269 (exact computational observation; only degree 61 is needed for the theorem). See [binary finite Lean certificate](../sims/BinaryGapFreeShiftedQuotient.lean).

Choosing even \(k\) with \(k=p+O(1)\) gives \(m\sim2^{-1/3}n^{4/3}\). This remains strictly weaker as a growth exponent than the unrestricted gap-allowing \(n^{3/2}\) lower-bound family, but is a new lower-bound sequence under the binary **and** gap-free restrictions. Independent review and scoped priority checks pending.
