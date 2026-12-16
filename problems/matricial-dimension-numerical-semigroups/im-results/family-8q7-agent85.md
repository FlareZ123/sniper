# A uniform Apéry and lower-bound theorem for \(\langle 8q+7,8q+8,8q+15\rangle\)

**Status:** proof-complete derived theorem; novelty and exact dimensions for \(q\ne4\) not assessed. This is a family extension of the \(q=4\) target \(\langle39,40,47\rangle\), not a claim that the family problem is solved.

Let \(q\ge1\), \(m=8q+7\), and
\[
S_q=\langle m,m+1,m+8\rangle.
\]
Since \(\gcd(m,m+1)=1\), this is a numerical semigroup.

## Apéry set

For each residue \(r\in\{0,\ldots,m-1\}\), write uniquely
\[
r=8b+a,\qquad 0\le a\le7,
\]
where \(0\le b\le q\), with \(a\le6\) when \(b=q\). Then
\[
\operatorname{Ap}(S_q,m)=\{w_r\}_{r=0}^{m-1},\qquad
w_r=(m+1)a+(m+8)b=r+m(a+b).
\]

**Proof of minimality.** Any element of \(S_q\) in residue \(r\) has the form
\[
n=mz+(m+1)x+(m+8)y
  =r+m(x+y+k+z),
\]
where \(x,y,z,k\ge0\) and \(x+8y=r+km\). Since \(m\equiv-1\pmod8\), the latter congruence gives
\[
x+k=a+8t
\]
for an integer \(t\ge0\). Substituting into \(x+8y=r+km\) yields
\[
t+y-b=k(q+1).
\]
Consequently
\[
x+y+k=a+b+k(q+1)+7t\ge a+b.
\]
Equality is attained by \((x,y,k,z)=(a,b,0,0)\), proving the formula.

## Frobenius number, pseudo-Frobenius numbers, and genus

The quantity \(a+b\) is maximized at exactly the two residues
\[
r=m-1=8q+6 \quad (a,b)=(6,q),
\qquad
r=m-8=8q-1 \quad (a,b)=(7,q-1).
\]
Their Apéry values are respectively \((q+7)m-1\) and \((q+7)m-8\); every other Apéry value is smaller than the second. Their difference is 7, which is not in \(S_q\). Thus these are exactly the two maximal Apéry elements, and
\[
F(S_q)=m(q+6)-1,\qquad
\operatorname{PF}(S_q)=\{F(S_q),F(S_q)-7\}.
\]

In residue \(r=8b+a\), the gaps are exactly the \(a+b\) values
\(r,r+m,\ldots,r+(a+b-1)m\). Hence
\[
g(S_q)=\sum_{b=0}^{q-1}\sum_{a=0}^{7}(a+b)
       +\sum_{a=0}^{6}(a+q)
     =4q^2+31q+21.
\]

## A consecutive block and a matricial-dimension lower bound

For every \(j\) with \(8\le j\le m-1\), put \(r=m-1-j\). Then
\(0\le r\le m-9=8q-2\), so if \(r=8b+a\), we have \(a+b\le q+5\). Therefore
\[
F(S_q)-j=m(q+5)+r
       \ge m(a+b)+r=w_r,
\]
and the Apéry criterion gives
\[
[\,F(S_q)-m+1,\ F(S_q)-8\,]\cap\mathbb Z
\subseteq S_q.
\]
This is a block of \(m-8\) consecutive semigroup elements.

Let \(A\in M_d(\mathbb Q)\) realize \(S_q\), so \(A^n\) is integral exactly for \(n\in S_q\). Since \(S_q\) is cofinite, \(A^N\) is an integer matrix for all sufficiently large \(N\). Every eigenvalue \(\lambda\) of \(A\) then has \(\lambda^N\) an algebraic integer, hence \(\lambda\) is an algebraic integer. The characteristic polynomial of \(A\), whose coefficients are rational algebraic integers, therefore lies in \(\mathbb Z[X]\). Cayley–Hamilton gives a monic integer recurrence of order \(d\) for the powers of \(A\).

If \(d\le m-8\), the consecutive block above contains \(d\) consecutive integral powers. The monic integer recurrence propagates integrality forward from that block, forcing \(A^{F(S_q)}\) to be integral, contrary to \(F(S_q)\notin S_q\). Thus
\[
\boxed{\dim_{\rm mat}(S_q)\ge m-7=8q.}
\]

For \(q=4\), this recovers the existing lower bound 32 for \(\langle39,40,47\rangle\). The family theorem does not determine the exact dimension for any \(q\ne4\); establishing novelty, finding upper bounds close to \(m-7\), and determining whether a uniform exact formula exists remain open tasks.
