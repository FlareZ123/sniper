# Residue-parametrized Frobenius formula for a two-generator quotient

Let \(a,b>1\) be coprime and \(d\ge1\). Write
\[
S=\langle a,b\rangle,\qquad S/d=\{n\in\mathbb N:dn\in S\}.
\]
The quotient is a numerical semigroup. Its gaps are exactly the integers \(g/d\) for which \(g\) is a gap of \(S\) divisible by \(d\). Thus, with the convention \(F(\mathbb N)=-1\),
\[
F(S/d)=\frac1d\max\{g\in G(S):d\mid g\},
\]
where the maximum of the empty set is interpreted as \(-d\) before division, giving \(-1\).

The standard two-generator gap parametrization is
\[
G(S)=\{ab-ai-bj:1\le i\le b-1,\ 1\le j\le a-1,\ ai+bj<ab\}.
\]
Consequently the quotient Frobenius number is the maximum of \(ag_0t-bj\) over a single modular parameter.

Set
\[
g_0=\gcd(b,d),\quad q=d/g_0,\quad b_0=b/g_0.
\]
If \(q>1\), let \(u\) be the inverse of \(b_0\) modulo \(q\). For each
\[
1\le t\le\left\lfloor\frac{b-1}{g_0}\right\rfloor,
\]
let \(r_t\) be the least positive representative in \(\{1,\ldots,q\}\) of \(a u t\bmod q\) (so residue zero is represented by \(q\)). Then
\[
\boxed{
F(S/d)=\frac1d
\max_{\substack{t\\r_t\le a-1\\ag_0t>br_t}}
(ag_0t-br_t).
}
\]
If there are no admissible \(t\), then \(S/d=\mathbb N\) and \(F(S/d)=-1\). For \(q=1\), every congruence is automatic; set \(r_t=1\), and the same formula applies.

**Proof.** A gap \(ab-ai-bj\) is divisible by \(d\) iff
\[
a(b-i)-bj\equiv0\pmod d.
\]
Since \(\gcd(a,b)=1\), \(g_0\mid b-i\), so write \(i=b-g_0t\). Dividing the congruence by \(g_0\) gives
\[
b_0j\equiv at\pmod q.
\]
Thus all admissible \(j\) lie in the residue class \(r_t\bmod q\), with least positive representative \(r_t\). For fixed \(t\), the gap \(ag_0t-bj\) strictly decreases as \(j\) increases, so the largest positive divisible gap for that \(t\) is obtained at \(j=r_t\), provided \(r_t\le a-1\) and \(ag_0t>br_t\). Maximizing over t proves the formula.

By symmetry, one may instead fix j and solve for i using \(\gcd(a,d)\). Choosing the shorter of the two loops gives at most
\[
\min\left(\left\lfloor\frac{b-1}{\gcd(b,d)}\right\rfloor,
          \left\lfloor\frac{a-1}{\gcd(a,d)}\right\rfloor\right)
\]
candidates. This is an exact finite algorithm; it is not claimed to be a closed elementary expression independent of a modular maximization.
