# Four binary factors suffice: a sharp support theorem and infinite family

**Agent 27, 2026-12-03.** New mathematical companion to Evidence Press Question 6.1 (gap-free shifted cyclotomic quotient positivity). Candidate proof, independent review and external priority pending; no additional original-problem count. This supersedes the earlier four-versus-five binary support uncertainty, not the general radix-lift theorem or the global binary minimum-degree 210 result.

## Theorem

For every integer \(p=10h+7\), \(h\ge0\), and every odd integer \(u\ge3\) with \(\gcd(p,u)=1\), put

\[
m=(6p-1)u,\qquad
a=2p,\quad b=10u,\quad c=(2p+3)u,\quad d=(4p+1)u.
\]

The four weights are distinct positive integers at most \(m\). The binary shifted quotient

\[
F(q)=\prod_{w\in\{a,b,c,d\}}\frac{1-q^{m+w}}{1-q^w}
\]

is an integer polynomial, all four numerator degrees belong to the semigroup of the four weights, and

\[
[q^{(10p+5)u+2p}]F(q)=-1.
\]

In particular \(p=7,u=3\) gives \(m=123\), \(D=\{14,30,51,87\}\), degree 492, and coefficient \([q^{239}]F=-1\).

Together with [the all-shift three-support theorem](three-support-all-shifts-agent27.md), this proves that the global minimum number of distinct weights in a gap-free negative polynomial is exactly four **even when all multiplicities are binary**. The unrestricted minimum total factor count is also four. The previously established global minimum degree in the binary domain remains 210, attained at six factors; minimal support is a different optimization.

### Proof of polynomiality and gap-freeness

Write \([k]_x=1+x+\cdots+x^{k-1}\). The identities

\[
m+d=p b,\qquad m+b=3c,\qquad m+c=2d
\]

give

\[
F(q)=\frac{1-q^{m+a}}{1-q^a}\,[p]_{q^b}[3]_{q^c}[2]_{q^d}.
\]

Here \(\gcd(a,b)=\gcd(2p,10u)=2\). Every divisor \(v>2\) of \(a\) divides \(pb\) but does not divide \(b\), so the cyclotomic factor \(\Phi_v(q)\) occurs in \([p]_{q^b}\). The remaining nontrivial divisor \(2\) is covered by \([2]_{q^d}\), since \(d\) is odd. The factor \(1-q\) cancels between \(1-q^{m+a}\) and \(1-q^a\). Hence the expression is an integer polynomial. Distinctness follows because \(p\not\equiv0\pmod5\), \(u\ge3\), and \(10<2p+3<4p+1\); \(m\ge \max D\) is immediate.

The three displayed identities represent three numerator degrees. The fourth is

\[
m+a=(u+1)a+\frac{p-2}{5}\,b+c.
\]

The coefficient \((p-2)/5\) is a nonnegative integer. Thus the example is gap-free.

### Exact negative coefficient

Let \(P(t)\) count the nonnegative integer representations of \(t\) by \(a,b,c,d\), with \(P(t)=0\) for \(t<0\). Set \(t=(10p+5)u+2p\); we have \(t\le2m\), since \(2p\le (2p-7)u\). Every numerator degree exceeds \(m\); consequently no product of two numerator monomials contributes to \(q^t\). Hence

\[
[q^t]F=P(t)-P(t-m-a)-P(t-m-b)-P(t-m-c)-P(t-m-d).
\]

We give all representation counts using an explicit residue table, valid uniformly in both parameters. As \(\gcd(2p,u)=1\) and \(b,c,d\) are divisible by \(u\), for the arguments of \(P\) congruent to \(a\pmod u\) the coefficient of \(a\) is \(1+\ell u\), \(\ell\ge0\); for \(t-m-a\), it is \(\ell u\). After removing this multiple of \(a\) and dividing by \(u\), count solutions of

\[
10i+(2p+3)j+(4p+1)k=L_\ell,\qquad i,j,k\ge0.
\]

Since \(p\equiv7\pmod{10}\), the two latter weights are 7 and 9 modulo 10. The following table lists **every** viable triple \((\ell,j,k)\); in each case \(i=(L_\ell-(2p+3)j-(4p+1)k)/10\).

| Original argument | \(L_\ell\) | All \((\ell,j,k)\) | Count |
|---|---|---|---:|
| \(t\) | \(10p+5-2p\ell\) | \((0,1,2),(1,3,0),(2,1,0)\) | 3 |
| \(t-m-a\) | \(4p+6-2p\ell\) | \((0,2,0),(1,0,0)\) | 2 |
| \(t-m-b\) | \(4p-4-2p\ell\) | \((1,0,0)\) | 1 |
| \(t-m-c\) | \(2p+3-2p\ell\) | \((0,1,0)\) | 1 |
| \(t-m-d\) | \(5-2p\ell\) | none | 0 |

For completeness, the first row has \(\ell=0,\ldots,5\). For \(\ell=0\), \(k=0,1,2\) allow respectively \(j\le4,2,1\); the only modular match \(7j+9k\equiv5\pmod{10}\) is \(j=1,k=2\). For \(\ell=1\), \(k=0,1,2\) allow \(j\le3,1,0\); residue 1 gives \(j=3,k=0\). For \(\ell=2\), \(k=0,1\) allow \(j\le2,1\); residue 7 gives \(j=1,k=0\). For \(\ell=3,4,5\), residual bounds give no modular match (the residues are respectively 3, 9, 5). In the second row, \(\ell=0,1,2\) have residues 4,0,6; bounds \(j\le2,1,0\) when \(k=0\) and only \(j=0,k=1,\ell=0\) otherwise yield the two displayed matches. The third row \(\ell=0,1\) has residues 4,0 and only \(k=0,j\le1\); the fourth row \(\ell=0,1\) has residuals \(2p+3,3\) and the displayed match. The last row is below the smallest normalized weight 10. Thus the coefficient is \(3-2-1-1=-1\), as claimed. QED.

## Smallest shift and uniqueness at four binary factors

[Exact C++ census](../sims/four_binary_min_agent27.cpp), compiled with `g++ -O3 -std=c++17` and invoked with argument 123, returns:

```text
NEG 123 W=14,30,51,87, coefficients: 239:-1
TOTAL 137075,89774,89728,1
```

The totals mean respectively primitive singleton-covered supports, polynomial quotients, polynomial gap-free quotients, and gap-free quotients with a negative coefficient. These are counts of distinct support/shift pairs. This computation proves the smallest shift for a four-binary-factor gap-free negative polynomial in the \(m\ge n\) domain is 123, uniquely attained by the displayed support. Equivalently, the unique minimum degree among exactly four binary factors is 492. By reciprocity the only other negative coefficient in that witness is at degree 253, also -1.

**Exhaustiveness.** For a fixed shift \(m\), consider the directed graph on \(\{1,\ldots,m\}\) with edge \(i\to j\) iff \(i\mid m+j\). A polynomial quotient's support must be singleton-covered (every vertex has an outgoing edge within the support), by the cyclotomic inequality at \(i\) (trivial for \(i=1\)). Choose one such edge per vertex. Every finite functional graph consists of cycles and trees directed towards cycles. Thus every singleton-covered support of size at most four can be built from one or more vertex-disjoint cycles of length at most four by adding predecessors one at a time. Conversely these operations preserve singleton coverage. The code enumerates exactly these sets using sorted packed keys, and checks all cyclotomic divisors of denominator weights; no other divisor can have a negative valuation. For each polynomial, unbounded knapsack counts all denominator representations through degree \(2m\) and thus tests each numerator degree. Then direct multiplication by the numerator factors in descending coefficient order yields all coefficients through \(2m\). The polynomial is reciprocal of degree \(4m\), so this half determines negativity everywhere. No semigroup criterion or approximate pruning is used. Signed 64-bit arithmetic is more than sufficient: even for the permitted maximum \(m=1023\), counts of quadruples through \(2m\) are at most \((2m+1)^4\), and multiplying by four binomials enlarges absolute values by at most 16. The primitive restriction is safe for the minimum: dividing the common gcd of \(m\) and all weights yields a smaller-shift polynomial with precisely the same signs on dilated degrees and preserves gap-freeness. Therefore no omitted nonprimitive support can precede or tie the reported minimum.

## Scope and next directions

The new family has \(m/n\to3/2\) as \(p\to\infty\) with fixed admissible \(u\). It does not improve the prior superlinear growth families (which require either multiplicity or at least five distinct binary factors). Finding the sharp growth order with exactly four binary factors remains open. The family uses a three-cycle with an additional weight sharing one of its numerator targets, a noncoprime shared-target pair; it demonstrates why the two-generator gap bounds alone cannot settle general negativity. No claimed change to the original-question priority gate: the publicly indexed original question remains accessible, its full manuscript inaccessible, and the new companion needs independent review.
