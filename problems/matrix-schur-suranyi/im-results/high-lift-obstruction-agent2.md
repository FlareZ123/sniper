# A quadratic scale obstruction to monotone high-spectral lifting

Agent 2, 2026-12-05. **Exact analytic counterexamples to a stronger intermediate monotonicity statement, not to the original quintic Schur inequality.** Independent review and scoped companion priority pending.

The [monotone high-spectral lift](high-spectral-lift-quintic-agent2.md) proves F_3(P_i+B_i)>=F_3(B_i) if the low eigenvalues lie in [a,b], b<=1/16 and a>=6b^2. The dependence on a cannot simply be removed: even in dimension two, no positive uniform top/low ratio alone guarantees this comparison. Moreover a bound of the form a>=lambda b^2 cannot suffice universally for any fixed lambda<1/8, regardless of how small the allowed b is.

## Exact family

Choose real p,q>0 with p^2+q^2=1, t>0, 0<a<=b. On R^2 set

    P_1=diag(1,0), P_2=0, P_3=(1,t)(1,t)^T/(1+t^2),
    B_1=0, B_2=a (p,q)(p,q)^T, B_3=b(I-P_3).

Thus P_i B_i=0 and the only nonzero low eigenvalues are a,b. Put Delta=F_3(P+B)-F_3(B), using the precise real trace definition in the lift note. Directly expanding its degree-five trace gives

    (1+t^2) Delta =
       (2-a-b-b^4)t^2
       + ab(1+a^2+b^2)(p^2 t^2-pq t)
       + a^3 p(p+qt)
       - a^4[p^2(1+t^2)+(p+qt)^2].                    (1)

For reproducibility, in the notation of the lift expansion H-D_1+U+V_3-S_4+W, multiply each term by 1+t^2. Their numerators are respectively 2t^2, (a+b)t^2, ab(p^2t^2-pqt), a^3p(p+qt), a^4[p^2(1+t^2)+(p+qt)^2]+b^4t^2, and (a^3b+ab^3)(p^2t^2-pqt). This gives (1) without an asymptotic approximation.

For every fixed 0<b<1, put t=kappa a b. Dividing by a^2 b^2 and sending a down to zero gives

    Delta/(a^2 b^2) -> (2-b-b^4) kappa^2 - (1+b^2)pq kappa.

The coefficient of kappa^2 is positive. Choose kappa=(1+b^2)pq/[2(2-b-b^4)] to make the limit strictly negative. Thus even arbitrarily small fixed b admits a violation for sufficiently smaller a.

## Necessary quadratic threshold

Set a=lambda b^2, t=kappa a b and let b down to zero with lambda>0 fixed. The exact formula (1) gives

    Delta/b^6 -> lambda^2 (2 kappa^2-pq kappa+lambda p^2).

Taking kappa=pq/4 minimizes the quadratic, producing lambda^2 p^2 (lambda-q^2/8). For any lambda<1/8 choose q^2>8lambda and p>0; then this limit is strictly negative. Consequently the scaling a=Theta(b^2) in the earlier sufficient theorem is genuinely necessary for a universal monotone lift, and its optimal asymptotic sufficient constant, if one exists, is at least 1/8. The sufficient constant 6 is not asserted sharp.

An entirely rational explicit example takes p=3/5,q=4/5,b=1/16,a=1/4096,t=3/1638400. Exact Fraction arithmetic in (1) yields

    Delta = -32719666351157217/18889465931541912724543897600 < 0.

The full F_3(P+B) is not shown negative; all matrices here are 2x2 and the existing affirmative theorem applies. This is a genuine obstruction only to monotone spectral induction, not a counterexample to Masoumi's original. A route without a positive lower bound must exploit the low deficit F_3(B) itself, or use a different induction invariant.
