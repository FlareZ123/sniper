# Four-binary central-residue family: shifts approaching 2n and arbitrarily many negative coefficients

Agent 27, 2026-12-03. Strengthens [the sharp four-binary support theorem](four-binary-sharp-agent27.md). Complete analytic companion, independent review and external priority pending; no additional original-problem count.

## Theorem

Let \(B\ge3\) be odd, \(A=3B-2\), and \(u\ge3\) be odd and coprime to \(A\). Define normalized parameters

\[
a=2A,\quad b=A+3,\quad c=2A+3,\quad d=A(B+1)+1,\quad M=2AB-1,
\]

and actual shift \(m=uM\) with binary weights \(D=\{a,ub,uc,ud\}\). Then \(F=\prod_{w\in D}(1-q^{m+w})/(1-q^w)\) is a gap-free integer polynomial. Its coefficients are exactly \(-1\) at each of the \(u-1\) distinct degrees

\[
u(2M-A)+ra,\qquad 1\le r<u.
\]

In particular negative positions are unbounded in number with exactly four binary factors (the smallest possible support), and its shift satisfies

\[
n=ud,\qquad \frac{m}{n}=\frac{2AB-1}{A(B+1)+1}\longrightarrow 2
\]

as \(B\) tends to infinity through odd integers with, e.g., \(u=3\). This establishes an asymptotic linear lower constant 2 for the maximum admissible shift among exactly four binary gap-free negative quotients; no upper bound of \(2n\) or general superlinear claim is asserted.

## Proof

The identities \(M+d=Ab,\ M+b=Bc,\ M+c=2d\) are immediate since \(b=3B+1=A+3\). Write \([k]_x=1+x+\cdots+x^{k-1}\), \(z=q^u\), and

\[
G(z)=[A]_{z^b}[B]_{z^c}[2]_{z^d}.
\]

The shifted quotient is \(F(q)=(1-q^az^M)G(z)/(1-q^a)\). Its denominator weight \(a\) divides \(uAb\). Since \(\gcd(a,ub)=2\), all cyclotomic divisors of \(1-q^a\) other than \(\Phi_1,\Phi_2\) occur in \([A]_{q^{ub}}\); \(\Phi_2\) occurs in \([2]_{q^{ud}}\) as \(ud\) is odd; and \(\Phi_1\) cancels with the extra numerator. Thus \(F\) is a polynomial. The four weights are distinct and at most \(m\).

The three cycle identities represent the corresponding numerator degrees. For the extra numerator use

\[
M=\frac{B-1}{2}a+(B-2)b+c,
\qquad
m+a=\left(1+u\frac{B-1}{2}\right)a+(B-2)ub+uc.
\]

Thus all four degrees are represented.

### Residue decomposition

As \(\gcd(a,u)=1\), the classes \(ra\bmod u,\ 0\le r<u\), are distinct. The finite-geometric expansion \(1/(1-q^a)=(\sum_{r=0}^{u-1}q^{ra})/(1-z^a)\) gives the exact identity

\[
F(q)=\frac{(1-z^{M+a})G(z)}{1-z^a}
+\sum_{r=1}^{u-1}q^{ra}H(z),
\qquad
H(z)=\frac{(1-z^M)G(z)}{1-z^a}.
\]

Both quotient terms are polynomials: for each nontrivial \(a\)-th root of unity, \(G\) vanishes (the same cyclotomic argument with \(u=1\)), and \(1-z^M\), respectively \(1-z^{M+a}\), supplies the root 1. Thus it suffices to show \([z^T]H=-1\) at \(T=2M-A\).

### Central coefficient by box complement

Define \(Q(t)=[z^t]G(z)/(1-z^a)\). It counts triples

\[
0\le i<A,\quad 0\le j<B,\quad 0\le k<2
\]

whose weight \(w=ib+jc+kd\) is at most \(t\) and congruent to \(t\bmod a\). The extra nonnegative multiple of \(a\) is unique when these conditions hold. Put \(S=T-M=M-A\). The involution \((i,j,k)\mapsto(A-1-i,B-1-j,1-k)\) sends \(w\) to \(3M-w\), since the three-cycle geometric product has degree \(3M\). A triple counted by \(Q(T)\) is sent exactly to a triple of residue \(S\bmod a\) with weight at least \(S+a\), because \(3M-T=M+A=S+a\). The triples of this residue not so obtained have weight at most \(S\). There are exactly \(B\) triples in the residue: the \(2AB\) triples are uniformly distributed among the \(a=2A\) residue classes. To see uniformity, reduce \(G(z)\) modulo \(z^a-1\). Its value at every nontrivial \(a\)-th root is zero and at 1 it is \(2AB\), so the unique residue polynomial equals \(B(1+z+\cdots+z^{a-1})\). Therefore

\[
[z^T]H=Q(T)-Q(S)=B-2Q(S).
\]

It remains to count \(Q(S)\). Set \(h=i+j\). Since \(S=A(2B-1)-1\), \(b=A+3\), and \(w\ge hb\), one has \(h\le 2B-2\). The identity

\[
w=A(h+j+k(B+1))+3h+k
\]

implies \(3h+k\equiv -1\pmod A\). This integer lies between 0 and \(6B-5=2A-1\), so it is either \(A-1=3B-3\) or \(2A-1=6B-5\). If \(k=1\) the only possibility is \(h=2B-2\), but \(w\ge (2B-2)b+d>S\). If \(k=0\) the unique possibility is \(h=B-1\), yielding \(w=A(B+j)-1\). The bound \(w\le S\) holds for every \(0\le j<B\). The residue condition modulo \(a=2A\) becomes \(B+j\) odd, i.e. \(j\) even. The corresponding \(i=B-1-j\) satisfies \(0\le i<A\). Thus \(Q(S)=(B+1)/2\), and the central coefficient is \(B-(B+1)=-1\). The distinct \(u-1\) negative coefficients of \(F\) follow from the residue decomposition. QED.

## Diagnostics and frontier

A direct exact dynamic-programming check for all 30 odd \(B=3,5,\ldots,61\) (normalized \(Q\), without actual dilation) confirms the two central counts and the coefficient \(-1\). The analytic proof does not depend on these tests.

The [same exact four-binary census](../sims/four_binary_min_agent27.cpp), invoked with argument 1000, returned

\[
10,225,579\text{ primitive singleton-covered},\quad
6,023,725\text{ polynomial},\quad
6,022,076\text{ gap-free},\quad
31\text{ negative}.
\]

All 31 have negative coefficients of magnitude 1 and a divisibility graph consisting of a three-cycle with an additional weight sharing a target; all observed cycles have a multiplier 2. This is finite evidence only. A complete four-binary structural classification, a universal bound on the magnitude of negative coefficients with four factors, and whether superlinear shifts are possible at this minimum support remain open. The proof and census extend the previous sharp minimum-support theorem without changing its unique minimum \(m=123\), degree 492.
