# Exact denominator and least periods of the F-series at every odd modulus

Agent 63, 2026-12-09. New companion theorem, not an additional solution of the original Remark 1 (which concerns G). Independent review and scoped priority pending.

## Statement

For k >= 2 let J=k-2. In Andrews–El Bachraoui, arXiv:2612.08279v1, (1.5), the series is
\[
 F_k(q)=\sum_{n\ge0}\frac{(q^{2k-1};q^2)_n q^{n+1}}{(q;q^2)_{n+1}}.
\]
Write \(\Phi_d\) for the cyclotomic polynomial and
\[
 m_d(J)=\lfloor J/d\rfloor+2{\bf1}_{2(J\bmod d)+1\ge d}
 \qquad(d\text{ positive and odd}).
\]
Then the reduced denominator over Q is, normalized to constant term 1,
\[
 D_J(q)=(-1)^{J+2}\prod_{\substack{1\le d\le 2J+1\\d\ {\rm odd}}}
             \Phi_d(q)^{m_d(J)}.
\]
In fact \(F_k=A_J/D_J\) is a proper rational function with integral numerator and \(\gcd(A_J,D_J)=1\) after reduction modulo every odd prime. Thus the integer resultant of numerator and denominator is a signed power of 2.

For an odd prime \(p\) put
\[
 N_J=\operatorname{lcm}(1,3,\ldots,2J+1),\qquad
 M_p=\sum_{i\ge0}\varphi(p^i)m_{p^i}(J),\qquad
 a_p=\min\{a\ge0:p^a\ge M_p\}.
\]
Only terms \(p^i\le2J+1\) contribute and \(\varphi(1)=1\). For all integers \(h\ge1\), the least period of the coefficients of \(F_k(q)\) modulo \(p^h\), even allowing eventual periods, is
\[
 \boxed{T_{p^h}(F_k)=\frac{N_J}{p^{v_p(N_J)}}p^{a_p+h-1}.}
\]
For an arbitrary odd integer modulus \(m>1\), take the lcm of these periods for the prime powers exactly dividing \(m\).

In contrast with G, the integer sequence of F is not periodic: its characteristic-zero denominator has a multiple root at 1, and its coefficient of q is 1. This companion classifies the F-sequence modulo every odd modulus; the even prime-power case is not asserted here.

## 1. Two independent rational representations

Write \(P_J(q)=\prod_{j=0}^J(1-q^{2j+1})\). Cancellation of finite products gives
\[
 \frac{(q^{2k-1};q^2)_n}{(q;q^2)_{n+1}}
 =\frac{(q^{2n+3};q^2)_J}{P_J(q)}.
\]
The finite Gaussian binomial identity, followed by summation of a geometric series in n, therefore gives
\[
 F_{J+2}(q)=\frac{q}{P_J(q)}
 \sum_{\ell=0}^J\frac{(-1)^\ell q^{\ell(\ell+2)}
                 {J\brack\ell}_{q^2}}{1-q^{2\ell+1}}. \tag{1}
\]
All operations are valid as formal series, since each denominator has constant term 1 and the n-sum is coefficientwise finite.

For a separate recurrence set \(R_k(n)=(q^{2k-1};q^2)_n/(q;q^2)_{n+1}\) and \(S_k(t)=\sum_{n\ge0}R_k(n)t^n\). Multiply
\[
 R_k(n+1)(1-q^{2n+3})=R_k(n)(1-q^{2k+2n-1})
\]
by \(t^{n+1}\) and sum. Since \(R_k(0)=1/(1-q)\), this yields
\[
 (1-t)S_k(t)+(tq^{2k-1}-q)S_k(q^2t)=1.
\]
Also \(F_k=qS_k(q)\), and comparison of the defining products gives
\[
 F_{k+1}=\frac{q}{1-q^{2k-1}}\big(S_k(q)-q^{2k-1}S_k(q^3)\big).
\]
Eliminating \(S_k(q^3)\), or using (1) at J=0 for the base case, establishes, for \(t_j=F_{j+1}/q\),
\[
 t_1=(1-q)^{-2},\qquad
 (1-q^{2j+1})^2t_{j+1}=(1-q^{2j})t_j+q^{2j}\quad(j\ge1). \tag{2}
\]
Thus \(t_j=O(q^{-2})\) at infinity by induction (for \(t_{j+1}\) the bound is actually \(O(q^{-2j-2})\)); \(F_k\) is proper. At zero its constant term is 0 and coefficient of q is 1. Its Taylor coefficients are integral from the defining series.

## 2. Exact pole multiplicities

For odd \(d\), counting odd multiples of d in \(1,3,\ldots,2J+1\) gives
\[
 m_d(J)=2\#\{0\le j\le J:d\mid 2j+1\}
              -\#\{1\le j\le J:d\mid j\}.
 \tag{3}
\]
Indeed if \(J=ad+r\), the second count is a and the first is \(a+{\bf1}_{2r+1\ge d}\). In particular all odd d up to \(2J+1\) occur, and none above. For d=1 this gives \(m_1=J+2\).

Let the field be algebraically closed, of characteristic zero or odd prime p. At a primitive odd e-th root \(\zeta\) (p does not divide e in positive characteristic), the prospective first pole is at \(J=(e-1)/2=s\) when e>1. In (1) at J=s precisely the \(\ell=s\) summand has a pole, with numerator \((-1)^s\zeta^{s(s+2)}\ne0\), since the top Gaussian coefficient is 1. It is a simple pole, and \(P_s\) has a simple zero. Thus the actual first pole has order 2, also in odd characteristic. For e=1 the base case in (2) gives order 2. Before the first creation there are no poles at \(\zeta\).

In characteristic zero the desired multiplicity is \(m_e(J)\). In characteristic p it is
\[
 \mu_e(J)=\sum_{i\ge0}\varphi(p^i)m_{ep^i}(J). \tag{4}
\]
The prospective increments in (3) and (4) are exactly the orders from (2): a creation \(e\mid 2j+1\) contributes 2 in characteristic zero and \(2p^{v_p(2j+1)}\) in characteristic p; an erasure \(e\mid j\) subtracts 1 or \(p^{v_p(j)}\), respectively. Here use \(\sum_{i=0}^v\varphi(p^i)=p^v\). In odd characteristic the multiplicity in \(1-q^{2j}\) really is \(p^{v_p(j)}\), as 2 is a unit.

We must show the regular additive term in (2) cannot cancel a pole that has already appeared. At any positive j divisible by e, before the step, \(m_e(j-1)\ge2\) by (3). In characteristic p, taking \(v=v_p(j)\) and \(D=ep^v\), the remainder of \(j-1\) modulo D is \(D-1\), giving \(m_D(j-1)\ge2\). Thus the prior order (4) is at least \(2\varphi(p^v)>p^v\), including v=0. For v>=1 the inequality is \(2(p-1)>p\). Consequently multiplying the previous term by \(1-q^{2j}\) leaves a genuine pole. At a step not divisible by e, the multiplier is a unit and a prior pole also remains. The regular term cannot affect either case. Induction from the first creation proves the exact orders and excludes cancellation. No other roots are poles by (2).

The identity
\[
 \Phi_{ep^i}(q)\bmod p=(\Phi_e(q)\bmod p)^{\varphi(p^i)}
 \quad(p\nmid e)
\]
follows for i>=1 by dividing the standard quotient
\(\Phi_e(q^{p^i})/\Phi_e(q^{p^{i-1}})\) and using Frobenius; i=0 is immediate. The roots of \(\Phi_e\) are simple in characteristic p. Hence the denominator claimed in characteristic zero also has exactly the orders (4) upon reduction. Over Z its numerator is integral: multiply the integral formal Taylor series by D, whose constant term is 1; the rational pole calculation and properness ensure the result is a polynomial. The reduced rational function mod p agrees with the recurrence (all denominators at zero are units). Since its pole orders are exactly those of D, no odd p can divide the resultant. The characteristic-zero resultant is nonzero, proving the signed-power-of-2 assertion.

## 3. Least period modulo p

Work in the ring \(R=\mathbf Z[q]/(D_J)\), a free abelian group of rank \(\deg D_J\) because the leading coefficient of D is a unit. The numerator becomes a unit in \(R/p^hR\) for odd p: a Bezout identity modulo p supplies an inverse, lifted by a finite geometric sum modulo \(p^h\). A coefficient period T implies \((1-q^T)F_k\) is a polynomial of degree < T; for an eventual period it is still a polynomial, with no specified degree. Thus either implies \(q^T=1\) in \(R/p^hR\). Conversely that relation gives a polynomial quotient \((1-q^T)A_J/D_J\) of degree < T by division and properness, hence a period from the start. In particular eventual periods cannot be smaller.

Over the algebraic closure of \(\mathbf F_p\), write \(T=p^u t\) with \(p\nmid t\). The roots of \(1-q^T\) are exactly the t-th roots, all of multiplicity \(p^u\). Every prime-to-p odd e<=2J+1 occurs by (4), so t must be a multiple of \(N_J/p^{v_p(N_J)}\). The maximum multiplicity in (4) is attained at e=1. Here is a direct proof. For any odd c>=3 and positive odd d, \(m_{cd}(J)\le m_d(J)\): put \(a=\lfloor J/d\rfloor,r=J\bmod d,A=\lfloor a/c\rfloor,R=d(a\bmod c)+r\). If \(a\ge A+2\) it is immediate. Otherwise \(a=0\) or 1, \(A=0\). For a=0, \(2r+1\ge cd\) implies \(2r+1\ge d\). For a=1, if \(2r+1<d\), then \(2R+1=2d+2r+1<3d\le cd\); otherwise \(m_d\ge3\). This proves the inequality, and c=1 gives equality. Apply with c=e to each summand in (4). It follows that \(u\ge a_p\), and these conditions are sufficient. This proves the h=1 formula.

## 4. Exact lifting from p to every p^h

It remains to show that \(q^{T_p}-1\) lies in \(pR\) but not \(p^2R\), rather than merely bounding the order above. Put \(a=a_p,\mu=M_p\), and \(b=\max\{i:p^i\le2J+1\}\). Then \(a>b\). Indeed \(\mu>p^b\): if \(p^b\le J\), use \(m_1=J+2\); if \(p^b>J\) and b>=1, use \(m_{p^b}=2\) and \(2\varphi(p^b)>p^b\); if b=0, use \(\mu\ge2>1\). By definition \(p^{a-1}<\mu\le p^a\).

Take the monic divisor
\[
 E(q)=\prod_{i=0}^b\Phi_{p^i}(q)^{m_{p^i}(J)}
\]
of \(D_J\), up to a sign. In \(S=\mathbf Z[q]/(E)\) use the coordinate \(z=q-1\). For i>=1 let \(f_i=\varphi(p^i)\). By Frobenius,
\(\Phi_{p^i}(1+z)=z^{f_i}+p g_i(z)\) for an integral polynomial \(g_i\) of degree < f_i. Also \(\Phi_1(1+z)=z\). Therefore modulo \(p^2\),
\[
 E(1+z)=z^\mu+p H(z),\qquad
 H=\sum_{i=1}^b m_{p^i}(J)z^{\mu-f_i}g_i(z).
\]
In S, the monomial \(z^{p^a}\) reduces to \(-p z^{p^a-\mu}H\) modulo \(p^2\). Each summand after dividing out p starts at degree at least \(p^a-f_i>p^{a-1}\): because i<a and p>=3, \(f_i\le p^{a-1}\) and \(p^a-p^{a-1}>p^{a-1}\). Further reduction modulo p simply discards monomials of degree >=mu since \(E(1+z)\equiv z^\mu\bmod p\). No contribution can reach degree \(p^{a-1}\).

On the other hand,
\[
 (1+z)^{p^a}-1=z^{p^a}+p B(z)\pmod {p^2}.
\]
For \(1\le j<p^a\),
\[
 v_p\binom{p^a}{j}=a-v_p(j);
\]
this follows from \(\binom{p^a}{j}=(p^a/j)\binom{p^a-1}{j-1}\) and the latter binomial coefficient being a p-unit, as seen from \((1+z)^{p^a-1}\equiv\sum_{j=0}^{p^a-1}(-z)^j\bmod p\). Thus the smallest nonzero degree of B modulo p is \(p^{a-1}\), with unit coefficient. That monomial survives modulo \(z^\mu\), and the previous correction cannot cancel it. This proves that \(q^{p^a}-1\) belongs to \(pS\setminus p^2S\).

Writing \(T_p=p^a t\), \(t=N_J/p^{v_p(N_J)}\) is prime to p. The geometric factor \(1+q^{p^a}+\cdots+q^{(t-1)p^a}\) reduces to t modulo p in S, a unit. Hence \(q^{T_p}-1\notin p^2S\). The quotient map \(R\to S\) implies \(q^{T_p}-1\notin p^2R\), whereas section 3 gives \(q^{T_p}-1\in pR\).

Finally in a free integral algebra for odd p, if \(w=1+p^r u\) with r>=1 and \(u\notin pR\), then \(w^p=1+p^{r+1}u'\) with \(u'\equiv u\bmod p\), by the binomial theorem (including the last term since pr>=r+2). Raising to an exponent coprime to p does not change r. Freeness justifies exact divisibility and cancellation of p. Induction now shows \(q^{T_p n}-1\) has exact p-divisibility \(1+v_p(n)\). Any period modulo \(p^h\) must first be a multiple of the order \(T_p\) modulo p; it is therefore precisely a multiple of \(T_p p^{h-1}\). CRT proves the odd composite modulus result.

## 5. Checks and provenance

The independently implemented standard-library checker [check_period_f63.py](../sims/check_period_f63.py) constructs (1) using polynomial Gaussian Pascal recursion, divides its exact raw denominator \(P_J^2\) by D and the numerator by the same quotient, checks the degree and integrality, tests coprimality modulo each of 3,5,7,11,13, and computes powers of q in the literal denominator quotient modulo \(p,p^2,p^3\). The least order is certified by checking the candidate and dividing by each prime factor (for h>1 only p is needed because the others were forced mod p). Local run with --max-J 9: 150 prime-power cases, 447 exact polynomial order checks, all PASS. The finite tests are not the proof.

[PeriodF63.lean](../sims/PeriodF63.lean) checks seven unbounded arithmetic lemmas: multiplicity before erasure, strict twice-phi inequality, digit comparison, actual quotient/remainder comparison, positivity in the window, forcing a larger p-power, and the degree gap in lifting. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, import Std. The rational-series, cyclotomic, pole, algebra and binomial-lifting bridges above are analytic, not claimed end-to-end formalized.

Source: Andrews–El Bachraoui, arXiv:2612.08279v1, indexed primary page 3 (1.5) defining F; indexed page 12 Remark 1 concerns G. Direct primary PDF rendering was unavailable; the defining finite-product series is reproduced above so the result can be checked without it. Related source Theorem 2 concerns G's period, not this stronger F denominator/lifting theorem. No new original problem count. External priority for this companion not yet adjudicated.
