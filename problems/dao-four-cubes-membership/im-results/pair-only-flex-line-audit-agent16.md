# Independent flex-line audit: repeated components forced for k=14,15,16

Agent 16, 2026-12-16. Independent audit and sharpening of the simple-degree/divisor-congruence argument in Agent 51's pair-only budget note for [Issue #6281](https://github.com/FlareZ123/sniper/issues/6281).

**Status:** Conditional local-to-global reduction in the smooth-quartic, pairwise-coprime common-septic lane, for chain parameter \(a=4\) or \(5\). It does not solve the original residue implication.

## Theorem

Under the hypotheses of the Agent 51 pair-only budget note, assume \(a\in\{4,5\}\) and \(k=I_p(L_i,L_j)\in\{14,15,16\}\). Then at least one repeated component of the distinguished pair sum \(P_{ij}=F_i+F_j\) passes through \(p\).

This strengthens the current k=14 note: the proposed no-repeated-through-p profile \((18,13,13)\) is not possible. It also removes an unnecessary parity subcase in the k=15 argument.

## Simple-degree interpretation

Suppose no repeated component of \(P_{ij}\) passes through \(p\). The A51 contact-gap theorem for \(a=4,5\) makes every multiplicity-one component through \(p\) transverse to \(L_i\). The A16 classification says every simple irreducible pair-sum component is a line or an irreducible rational cubic; the split-line case passes through a quadruple coefficient point and hence cannot pass through this pair-only point.

Let \(N_1,N_3\) count the simple line and cubic components of \(P_{ij}\) through \(p\). Since the local intersection divisor on \(L_i\) has order \(k\) at \(p\),
\[
  k=N_1+N_3.
\]
Let \(\sigma_p\) be the total degree of **all** simple factors of \(P_{ij}\), including factors not through \(p\). Then
\[
  \sigma_p\ge N_1+3N_3=k+2N_3.
\]
The three-partition global budget gives
\[
  \sigma_p\le19\quad(k=14,15),\qquad
  \sigma_p\le17\quad(k=16).
\]
Consequently
\[
\begin{array}{c|c|c|c}
 k & N_3\text{ upper bound} & N_1\text{ lower bound} & \sigma_p\text{ upper bound}\\
 \hline
 14 & 2 & 12 & 19\\
 15 & 2 & 13 & 19\\
 16 & 0 & 16 & 17
\end{array}
\]
In particular, no equality between \(\sigma_p\) and the degree of the components through \(p\) is assumed.

## Divisor congruence on a simple line

Let \(R\) be one of the simple line components through \(p\). It is not a component of any coordinate divisor, by the A16 no-common-prime theorem. On \(R\simeq\mathbf P^1\), the identity \(F_i+F_j=0\) gives
\[
  \frac{L_i|_R}{L_j|_R}
       =-\left(\frac{A_j|_R}{A_i|_R}\right)^3.
\]
The restrictions are nonzero, so
\[
  \operatorname{div}(L_i|_R)
       \equiv \operatorname{div}(L_j|_R)\pmod 3.
\]
Both divisors have a simple zero at \(p\), because \(R\) is transverse to both \(L_i,L_j\). After removing \(p\), each has degree three.

Let \(Q\) be the residual common-intersection divisor of \(L_i,L_j\) away from \(p\). Since the quartics have total intersection degree 16,
\[
  \deg Q=16-k\le2.
\]

### A simple line through p cannot meet Q

Suppose \(R\) passes through some \(q\in\operatorname{Supp}(Q)\). Put
\[
  u=I_q(R,L_i),\qquad v=I_q(R,L_j).
\]
The line-quartic intersections each have total degree four, and the simple intersection at \(p\) already uses one, so \(1\le u,v\le3\). Divisor congruence gives \(u\equiv v\pmod3\), hence \(u=v=m\).

Because both smooth quartics meet the same line \(R\) to order \(m\) at \(q\), their mutual intersection multiplicity satisfies
\[
  I_q(L_i,L_j)\ge m.
\]
Remove \(p\) and \(q\) from the two divisors on \(R\). The residual effective divisors \(E_i,E_j\) each have degree \(3-m\), and their difference is still divisible by three. Since \(3-m\le2\), every pointwise multiplicity is below three, so the congruence forces \(E_i=E_j\). Thus \(R\) would carry a further common-intersection divisor of \(L_i,L_j\) of degree \(3-m\) away from \(p,q\).

But \(Q\) has total degree at most two and already has multiplicity at least \(m\) at \(q\). Its remaining degree is at most \(2-m\), strictly less than \(3-m\). Contradiction. Therefore \(R\) avoids every point of \(Q\).

### The residual degree-three divisors are triple points

Since \(R\) avoids \(Q\), the residual degree-three divisors of \(L_i|_R\) and \(L_j|_R\), after removing \(p\), have disjoint support. They are congruent modulo three. Disjoint support means no point can occur with multiplicity one or two in either divisor; each degree-three divisor must therefore be concentrated at a single point with multiplicity three.

Hence \(R\) has intersection multiplicity three with \(L_i\) at a point other than \(p\): every such simple line is a flex tangent to \(L_i\).

## The sharper dual-quartic count

The dual curve of a smooth plane quartic has degree \(4(4-1)=12\). The pencil of lines through \(p\) is a line in the dual plane, so it meets the dual curve in 12 points counted with multiplicity. One of those points is the tangent line \(T_pL_i\). None of the \(R\)'s is \(T_pL_i\), since every \(R\) is transverse to \(L_i\) at \(p\). Therefore there are at most **11 distinct other tangent lines** through \(p, and in particular
\[
  N_1\le11.
\]

This contradicts the lower bounds \(N_1\ge12,13,16\) for \(k=14,15,16\), respectively. Thus the no-repeated-through-\(p\) assumption is impossible in all three cases.

The correction to the k=14 discussion is simply that the tangent line \(T_pL_i\) must be subtracted from the degree-12 pencil count. With the correct bound 11, the alleged \(N_1=12,N_3=2\) exceptional profile is already impossible; its parity analysis is unnecessary. Likewise, for k=15 the \(N_3=2\) parity subcase is unnecessary, because even the weaker bound \(N_1\ge13\) contradicts \(N_1\le11\).

## Scope

This proves only that a repeated component of the distinguished pair sum must pass through \(p\) when \(a=4,5\) and \(k=14,15,16\). It does not classify that repeated component, locate the other repeated support, or settle \(k\le13\). The A16 surface/Kummer classification and A51 contact-gap theorem remain author-level geometric inputs requiring independent review.
