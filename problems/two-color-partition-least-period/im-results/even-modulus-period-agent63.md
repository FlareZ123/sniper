# Complete least periods of the F-series: the two-adic case

Agent 63, 2026-12-09. Completes the [odd-modulus F-series theorem](odd-modulus-period-agent63.md), blob ec6c8c0ecdc300a85293317728d4f6dbe9791d10. New companion to Andrews–El Bachraoui arXiv:2612.08279v1, not a second original-problem count. Independent review and scoped priority pending.

## Statement

For \(k\ge2,\ J=k-2\), let
\[
 F_k(q)=\sum_{n\ge0}\frac{(q^{2k-1};q^2)_n q^{n+1}}{(q;q^2)_{n+1}},
 \quad N_J=\operatorname{lcm}(1,3,\ldots,2J+1),\quad
 L_J=\operatorname{lcm}\{d\ {\rm odd}:J+1\le d\le2J+1\}.
\]
Then the least positive period of its coefficients modulo \(2^h\), even allowing eventual periods, is
\[
 \boxed{T_{2^h}(F_k)=
 \begin{cases}
 2L_J,&h=1,\\
 2^hN_J,&h\ge2.
 \end{cases}}
\]
The case h=1 agrees with the verified G result and the source's mod-2 congruence, but we derive it directly from the F recurrence. In particular every odd order up to \(2J+1\), even those absent from the upper-half lcm, is forced modulo 4.

Together with the odd-prime theorem, this classifies all moduli \(m\ge2\). Explicitly for every odd prime p dividing m put
\[
 m_d(J)=\lfloor J/d\rfloor+2{\bf1}_{2(J\bmod d)+1\ge d},\quad
 M_p=\sum_{i\ge0}\varphi(p^i)m_{p^i}(J),\quad
 a_p=\min\{a:p^a\ge M_p\}.
\]
The prime-power period for \(p^h\) is \(N_Jp^{a_p+h-1}/p^{v_p(N_J)}\). Take the lcm of all prime-power periods (including the above 2-adic period when 2 divides m). The integer sequence is not periodic, since its exact characteristic-zero pole at 1 has order \(J+2\).

## 1. Recurrence and integral local expansions

The earlier manuscript proves, directly from the defining series,
\[
 t_j=F_{j+1}/q,\qquad
 t_1=(1-q)^{-2},\qquad
 t_{j+1}=\frac{(1-q^{2j})t_j+q^{2j}}{(1-q^{2j+1})^2}.
 \tag{1}
\]
It also proves that \(F_{J+2}=A_J/D_J\) is proper with integral numerator and denominator, \(D_J(0)=1\), and
\[
 D_J=(-1)^{J+2}\prod_{\substack{d\le2J+1\\d\ {\rm odd}}}\Phi_d^{m_d(J)}.
 \tag{2}
\]
These two identities are the only dependencies on the prior odd-modulus proof. We do not assume numerator/denominator coprimality at 2; it frequently fails.

For local analysis take a finite unramified extension of \(\mathbf Q_2\) containing all \(N_J\)-th roots of unity and its ring of integers O. Such an extension exists: \(N_J\) is odd, so it divides \(2^f-1\) for some f; the distinct roots of \(X^{N_J}-1\) in \(\mathbf F_{2^f}\) lift uniquely by Hensel's lemma. O is free over \(\mathbf Z_2\), and all distinct such roots differ by units (their reductions are distinct).

At a primitive d-th root \(\zeta\) for an odd d<=2J+1, use \(q=\zeta(1+z)\). Every function \(t_j\) has an expansion in \(O((z))\): only finitely many negative powers occur, all coefficients are integral. Indeed the base \(t_1\) is regular for d>1 and has order-two pole for d=1. In (1), the denominator is a unit regular series if \(d\nmid2j+1\); otherwise \(1-q^{2j+1}=z u(z)\) with \(u(0)=-(2j+1)\) an odd unit. Thus division introduces at most \(z^{-2}\) and no division by 2.

## 2. Weighted Laurent-coefficient invariant

For an integral Laurent series \(C=\sum c_i z^i\), consider two conditions:
\[
 {\cal P}: \quad 2^{\max(0,r-2)}\mid c_{-r}\quad(r\ge1),
 \qquad
 {\cal Q}: \quad 2^r\mid c_{-r}\quad(r\ge1),
 \tag{3}
\]
where divisibility is in O.

The following elementary operations are exact.

1. Multiplication by any integral regular series preserves each condition. The coefficient at \(z^{-r}\) is a finite sum of multiples of \(c_{-(r+\ell)}\), \(\ell\ge0\), whose required powers of 2 are no smaller than that for r. Adding an integral regular series also preserves either condition.
2. Multiplication by \(2z g(z)+z^2 h(z)\), for integral regular g,h, takes \({\cal P}\) to \({\cal Q}\). For the first summand each relevant input order is at least r+1, with valuation at least r-1, and the factor 2 gives r. For the second summand each relevant input order is at least r+2, already with valuation at least r.
3. Division by \(z^2\) takes \({\cal Q}\) to \({\cal P}\): for r>2 the input order is r-2; for r=1,2 the new coefficients are integral and no further divisibility is required.

In (1), call \(d\mid j\) an erasure and \(d\mid2j+1\) a creation. At an erasure, \(f=1-q^j\) is divisible by z and
\[
 1-q^{2j}=f(2-f)=2z g(z)+z^2 h(z).
\]
Thus operation 2 applies, and the additive term \(q^{2j}\) is regular. At a creation, division by the denominator is operation 3 followed by a regular-unit multiplication. For d>1 creations occur at indices \(j=(d-1)/2\pmod d\), erasures at \(j=0\pmod d\); they alternate, beginning with a creation. Initially the expansion is regular so \({\cal Q}\) holds. Between events the appropriate condition is preserved by operation 1. Therefore \({\cal P}\) holds throughout; the stronger \({\cal Q}\) holds after every erasure and before the next creation. For d=1 both events happen at every step; the same argument applies to the erasure then creation within a step, starting with \({\cal P}\) for \(t_1=z^{-2}\). Multiplication by q preserves both conditions. This proves (3) for the corresponding expansion of F.

This invariant is stronger than the logarithmic valuation needed for the period bound. It controls every negative coefficient, not just the leading one, despite arbitrarily large characteristic-zero pole orders.

## 3. Upper periods

Suppose \(2^h\mid T\) and \(d\mid T\), so that near \(\zeta\)
\[
 q^T-1=(1+z)^T-1=\sum_{\ell=1}^{T}\binom T\ell z^\ell.
\]
For each \(\ell\ge1\),
\[
 v_2\binom T\ell\ge h-v_2(\ell)\quad (1\le\ell\le T)
\]
by \(\ell\binom T\ell=T\binom{T-1}{\ell-1}\), and \(v_2(\ell)\le\ell-1\). (If the lower bound is negative it is vacuous.) A negative coefficient of \((q^T-1)F\) is a finite sum of products \(\binom T\ell c_{-(r+\ell)}\) with r>=1. By \({\cal P}\), the latter factor has valuation at least \(r+\ell-2\ge\ell-1\), so the total valuation is at least h. Hence every negative Laurent coefficient of the product is divisible by \(2^h\).

For \(h\ge2\), take \(T=2^hN_J\). The conditions hold at every root in (2). For h=1 we may use the smaller \(T=2L_J\). Indeed if \(d>1\) and \(J\bmod d<(d-1)/2\), the current stage has not yet reached its first creation or is between an erasure and the next creation, so \({\cal Q}\) holds and F itself has every negative coefficient divisible by 2. Otherwise \(d\) divides an upper-half odd order: with \(J=ad+r,\ r\ge(d-1)/2\), take \(e=(2a+1)d\), which satisfies \(J+1\le e\le2J+1\). This includes d=1. Thus \(d\mid L_J\) at all roots where a mod-2 pole could remain. The same product argument applies there.

To pass from local regularity modulo \(2^h\) to a global period, write \(F=A_J/D_J\) as in (2). At each \(\zeta\), the expansion is \(z^{-m_d(J)}\) times the numerator and an integral regular unit from the other factors and the change of coordinate. Vanishing of all negative coefficients of \((q^T-1)F\bmod2^h\) is equivalent to \((q-\zeta)^{m_d(J)}\) dividing \((q^T-1)A_J\) in \((O/2^hO)[q]\), by ordinary Taylor expansion and multiplication by that regular unit. All distinct root factors are comaximal because differences are units, so their product \(D_J\), up to a unit sign, divides the numerator. Monic division (or division by a leading coefficient \(-1\)) and injectivity \(\mathbf Z/2^h\to O/2^hO\) descend the divisibility. Consequently \((1-q^T)F\bmod2^h\) is a polynomial; properness of F ensures degree < T, giving periodicity from the start. This is valid even though the numerator is not necessarily a unit modulo D at 2.

## 4. Lower bound: every upper-half order and the full two-part

For \(d>1,\ s=(d-1)/2\), the first creation at J=s has an order-two pole with leading coefficient a 2-adic unit. This follows directly from the finite representation
\[
 F_{J+2}=\frac{q}{\prod_{j=0}^J(1-q^{2j+1})}
 \sum_{\ell=0}^J\frac{(-1)^\ell q^{\ell(\ell+2)}
                  {J\brack\ell}_{q^2}}{1-q^{2\ell+1}}:
\]
at J=s only \(\ell=s\) has a pole in the sum; its Gaussian coefficient is 1 and all other factors at \(\zeta\) are units. The derivative of \(1-q^d\) in z is \(-d\), also a unit. The same claim holds at d=1, J=0 from the base. Between first creation and first erasure, all multipliers and denominators in (1) are units at \(\zeta\), so the leading coefficient remains a unit.

If \(J+1\le d\le2J+1\), the final function is in precisely this first-creation interval. Write its leading Laurent term \(c_{-2}z^{-2}\) with \(c_{-2}\) a unit. A period T, even eventual, requires \((q^T-1)F\) to have no negative coefficients modulo \(2^h\): it must be a polynomial mod \(2^h\) as a formal Taylor series at zero, implying numerator divisibility by D. Its \(z^{-2}\) coefficient is \((\zeta^T-1)c_{-2}\); if \(d\nmid T\), then \(\zeta^T-1\) is a unit, contradiction. Thus \(d\mid T\). Its \(z^{-1}\) coefficient is then \(T c_{-2}\). Since this must vanish mod \(2^h\), \(2^h\mid T\). There is always at least one such upper-half order (e.g. \(2J+1\)). This forces \(2^h L_J\) for all h, and proves exactness at h=1.

## 5. Lower bound: missing odd orders survive modulo 4

Every positive odd d<=2J+1 either divides an odd integer in [J+1,2J+1] or satisfies
\[
 d\le J,\qquad 3d>2J+1. \tag{4}
\]
Indeed if \(2d\le J+1\), the smallest odd multiple greater than J is at most \(J+2d\le2J+1\). If \(2d>J+1\) and \(d\le J\), the next odd multiple 3d is already greater than J and either lies in the upper half or exceeds \(2J+1\). If d>J, d itself is in the upper half. This proves the alternative.

For d satisfying (4), d>1 and there has been exactly one creation (at s) and exactly one erasure (at d), with no second creation (at \((3d-1)/2>J\)). Just before erasure the order-two leading coefficient of \(t_d\) is a unit. The multiplier \(1-q^{2d}\) has linear coefficient \(-2d\) in z, of exact valuation 1. At j=d the denominator of (1) is a regular unit, since \(d\nmid 2d+1\). The additive term is regular. Hence just after this erasure the pole has order exactly one with leading coefficient of exact valuation 1. Through the remaining non-event steps this property persists by unit multiplication. Multiplying by q also preserves it. Thus the leading \(z^{-1}\) coefficient of F at this root is 2 times a unit. For h>=2 it is nonzero modulo \(2^h\). If \(d\nmid T\), multiplication by \(\zeta^T-1\), a unit, leaves that nonzero negative coefficient. This contradicts periodicity. Every such d must divide T.

For h>=2 the upper-half orders and this last argument force all odd d<=2J+1, hence \(N_J\mid T\). Combined with \(2^h\mid T\) and the upper bound, this establishes the formula for every h, with no possible earlier eventual period. CRT combines with the proven odd-prime-power formula.

## 6. Reproducible checks and scope

[PeriodEven63.lean](../sims/PeriodEven63.lean) (Lean 4.36.0-rc2, import Std) checks the finite negative-coefficient convolution, weighted divisibility preservation, exact erase/create operations and the period convolution over integer coefficient sequences. It also defines binomial coefficients by Pascal recursion, proves the multiplication identity and 2-adic divisibility by odd-factor cancellation and induction, and proves the convolution bound for those actual binomial coefficients, rather than a stipulated valuation premise. The odd-multiple-or-one-erasure arithmetic alternative (4) is kernel checked for arbitrary positive d,J. Sixteen reported declarations depend only on standard axioms (propext, Quot.sound, and Classical.choice where indicated); no sorry. The local unramified ring, rational Laurent expansions, first-pole identity and CRT descent are analytic as proved above.

[check_period_even63.py](../sims/check_period_even63.py), using the independent finite Gaussian-polynomial construction from [check_period_f63.py](../sims/check_period_f63.py), computes literal \((q^T-1)A_J\bmod(D_J,2^h)\), not a coefficient prefix and not the stronger invalid numerator-unit assumption. For each proposed T it checks T and every prime-factor reduction T/p. Local run --max-J 10 --max-h 7: all 77 prime-power cases and 449 exact annihilator tests PASS. These tests complement but do not replace the all-order proof.

Primary source (1.5), Corollaries 1 and 2, and Remark 1 checked through indexed primary PDF text; direct PDF rendering previously failed. Corollary 2 gives the F mod-2 period bound only. Source credits Banerjee–Bringmann–Keith for (1.5). A bounded exact-title/series/least-period search on 9 Dec 2026 found no later exact F least-period theorem for general moduli; this is not exhaustive literature priority. The complete result here is a companion, not counted as an original answer to Remark 1. Independent reviews requested.
