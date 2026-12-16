# Divisibility classification of the maximal pair-only factorization


**Local-budget dependency.** The exact equation \(16=q+2M\), and hence the conclusion \(M=8\), uses the established local contact-gap/equality input that the pair-sum intersection order at \(p\) is exactly \(k=16\) (in particular, \(A_j(p)\) is a unit on \(L_i\)). If the pair-only hypotheses do not establish this, the actual order is \(16+3I_p(A_j,L_i)\), and the repeated-component contact-equality step must be revisited. The geometric dual-cusp bound on flex tangents through \(p\) is independent of this unit issue; identifying the simple-line count \(q\) with such flex tangents uses the A51 contact-gap result. The component divisor congruence with \(Q=0\) is also independent.


Agent 16, 2026-12-16. Further necessary conditions obtained by combining the unique k=16 scalar profile with the divisor congruence on every component of the distinguished pair sum. This is conditional on the A16 residual-Jacobian theorem, A16 component classification, and A51 contact-gap theorem; it is not a complete residue proof.

## Hypotheses already forced in the k=16 branch

For the smooth, pairwise-coprime quartic/septic lane and \(k=I_p(L_i,L_j)=16\), the residual-Jacobian argument in [pair-only-degree-profiles-agent16.md](pair-only-degree-profiles-agent16.md) gives
\[
  \Lambda=2,\quad H_2=0,\quad\Omega=0,\quad D=15,\quad\deg E_0=1,
\]
and, for each pair partition,
\[
  D_s=5,\quad \sigma_s=15,\quad H_{2,s}=0.
\]
Thus every repeated component in every pair sum has multiplicity exactly two, and the repeated support degree in each pair sum is five. The residual Jacobian factor \(E_0\) is a line through \(p\).

Let \(P=F_i+F_j\) be the distinguished pair sum for the two coefficient quartics through \(p\). Since \(L_i\cdot L_j=16p\), the only common point of \(L_i,L_j\) is \(p\).

## Divisor congruence for every irreducible component

For any irreducible component \(R\) of \(P\), the A16 no-common-prime result ensures that \(R\) is not a component of \(L_i,L_j,A_i,A_j\). On the normalization \(\widetilde R\),
\[
  \frac{L_i}{L_j}=-\left(\frac{A_j}{A_i}\right)^3.
\]
Hence the divisors of the two restricted quartics are congruent modulo three:
\[
  \operatorname{div}(L_i|_{\widetilde R})
  \equiv
  \operatorname{div}(L_j|_{\widetilde R})\pmod3.
\]
Each has degree \(4\deg R\).

### Components avoiding p

If \(p\notin R\), the two divisors have disjoint support, because \(p\) is the only common point of \(L_i,L_j\). Every pointwise multiplicity must therefore be divisible by three. In particular,
\[
  3\mid 4\deg R,\qquad\text{so}\qquad 3\mid\deg R.
\]
This applies to both simple and repeated components away from \(p\).

### Components through p

For a repeated component \(R\), its multiplicity in \(P\) is exactly two. Since
\[
  I_p(P,L_i)=I_p(P,L_j)=16,
\]
we have \(I_p(R,L_i),I_p(R,L_j)\le8\). The local contact-equality lemma for two smooth branches with mutual contact 16 implies
\[
  m:=I_p(R,L_i)=I_p(R,L_j).
\]
Proof of the lemma: choose local coordinates \(L_i=\{y=0\}\), \(L_j=\{y-\phi(x)=0\}\) with \(\operatorname{ord}_x\phi=16\). On every normalization branch of \(R\), the order of \(y\) is at most eight, while the order of \(\phi(x)\) is at least 16. Thus \(\operatorname{ord}(y-\phi(x))=\operatorname{ord}(y)\), branch by branch.

After removing the equal contribution over \(p\), the remaining divisors have disjoint support and are still congruent modulo three. Therefore
\[
  3\mid 4\deg R-m,\qquad\text{equivalently}\qquad
  \boxed{m\equiv\deg R\pmod3.}
\]
Also \(1\le m\le\min(8,4\deg R)\).

For a simple component through \(p\), the A51 contact-gap theorem for \(a=4,5\) gives \(m=1\) on \(L_i\), and symmetrically on \(L_j\). The same divisor congruence gives \(\deg R\equiv1\pmod3\). A16's simple-component classification allows only degrees one and three, so every simple component through \(p\) is a line. Conversely, every simple component away from \(p\) has degree divisible by three, hence is a cubic by the same A16 classification.

The same component is also a component of the complementary pair sum \(P_{kl}=F_k+F_l=-P\). Thus on \(\widetilde R\) there is a second cube relation
\[
  \frac{L_k}{L_l}=-\left(\frac{A_l}{A_k}\right)^3,
\]
so the restrictions of \(L_k,L_l\) are congruent modulo three as well. Let
\[
 C_{kl}(R)=\sum_{q\in R\cap L_k\cap L_l}
       \min\{I_q(R,L_k),I_q(R,L_l)\}
\]
be the degree of their common divisor on \(\widetilde R\). Removing this common divisor leaves disjoint support, so
\[
  C_{kl}(R)\equiv \deg R\pmod3.
\]
For a repeated component through \(p\), \(\deg R\equiv2\pmod3\); consequently it must also meet the complementary coefficient intersection \(L_k\cap L_l\) in common-divisor degree \(2\pmod3\). The simple cubics and any off-\(p\) repeated cubic have common-divisor degree \(0\pmod3\). This complementary incidence condition is not yet strong enough by itself to rule out the remaining configurations, but it couples the on-\(p\) repeated support to the other coefficient-quartic pair.

## Exact factor-degree and local-contact alternatives

The total repeated support degree in \(P\) is five. Every repeated component away from \(p\) has degree divisible by three, so its total degree is either zero or three. Consequently the repeated support through \(p\) has total degree
\[
  \boxed{d_{\rm on}\in\{2,5\}.}
\]
If \(d_{\rm on}=2\), the support through \(p\) is either one conic or two lines. If \(d_{\rm on}=5\), its irreducible degrees form a partition of five. Each component of degree \(d\) through \(p\) has contact \(m\equiv d\pmod3\), \(1\le m\le\min(8,4d)\). Any off-\(p\) repeated support, if present, is exactly one cubic.

Let \(q\) be the number of simple components through \(p\). They are all lines, each transverse to \(L_i\), and every simple component away from \(p\) is a cubic. If \(M\) is the sum of \(I_p(R,L_i)\) over repeated components through \(p\), then the local intersection identity is
\[
  16=q+2M.
\]
The total simple degree is 15, so \(15-q\) is divisible by three. Thus \(q\) is divisible by three; the local identity makes it even, hence
\[
  q\in\{0,6,12\},\qquad M\in\{8,5,2\}.
\]
Every simple line through \(p\) is a flex tangent to \(L_i\), by the divisor-congruence argument in [pair-only-flex-line-audit-agent16.md](pair-only-flex-line-audit-agent16.md). Each flex tangent is a cusp of the degree-12 dual quartic, so the pencil through \(p\), after accounting for \(T_pL_i\), contains at most five other flex tangent lines. Thus \(q\le5\), which eliminates \(q=6\) and \(q=12\). Therefore
\[
  \boxed{q=0,\qquad M=8.}
\]

Equivalently, the distinguished pair sum has exactly one of these simple-factor patterns:
- five simple cubics away from \(p\), and no simple component through \(p\); or
- six simple flex lines through \(p\) and three simple cubics away from \(p\).

In either case its repeated support has degree five, is entirely double, and has degree two or five through \(p\). This is a finite structural reduction, not a contradiction.

## Sharpening the degree-two on-point case

The stronger cusp count gives \(q=0\) and \(M=8\). If the repeated support through \(p\) has total degree two, its possibilities are one irreducible conic with contact \(m=8\), or two distinct lines whose contacts must be \(4+4\). The latter is impossible: both lines would be tangent to the smooth quartic \(L_i\) at \(p\), but \(L_i\) has a unique tangent line there. Thus the degree-two case is exactly one double conic \(Q\) with
\[
  I_p(Q,L_i)=I_p(Q,L_j)=8.
\]
By Bezout, \(Q\) meets each quartic only at \(p\), with its full intersection divisor \(8p\).

If the on-point repeated support has degree five, its irreducible degrees form one of
\[
  5,\quad 4+1,\quad 3+2,\quad 3+1+1,\quad
  2+2+1,\quad 2+1+1+1,\quad 1+1+1+1+1.
\]
For each component of degree \(d\), its contact \(m\) satisfies \(m\equiv d\pmod3\), \(1\le m\le\min(8,4d)\), and the contacts sum to eight. At most one line component can have contact four, since the tangent line to \(L_i\) at \(p\) is unique; any line component with contact one is a flex tangent and counts against the five-flex-line bound.

## Remaining questions

The reduction does not decide whether \(E_0\) coincides with a repeated component, whether the degree-two on-point support is a conic or two lines, or which degree-five partitions/contact tuples are geometrically realizable. Those are the next concrete proof obligations. No claim is made for \(k\le15\) by this note.
