# Sharp nonterminal threshold and exact two-tail progressions for nilpotent integer-polynomial unit runs (A102)

2026-12-10. New companion to [A46's factorial threshold](factorial-threshold-agent46.md), extending the divisibility classification far beyond the next factorial. This is a proved author-level theorem, kernel checked end-to-end, not an additional original-problem count. The linked Sengupta Q1/Q2 source/priority gate remains separate. No claim about the full arbitrary-r spectrum of Q3.

## Statements

Let f belong to Z[X], r a positive integer, and let m be its first-hit length: x_0=r, x_{i+1}=f(x_i), x_m=0, x_i != 0 for 0 <= i < m. An **exact k-run** means f(r+i)=r+i+1 for 0 <= i < k, but f(r+k) != r+k+1, in the same sense as the A46 theorem. For k>=3 put

    F = k!,   P(s) = product_{j=1}^k (s+j),
    A = product_{j=1}^k (F-1-j),
    B = 1 if k is even, F-2 if k is odd,
    R_k = B*A + F - k - 2.

**Theorem 1 (sharp nonterminal start).** Among all exact k-runs with m>=k+2, the least possible r is R_k. At equality the unique orbit is

    R_k, R_k+1, ..., R_k+k, B*A-1, 0.

In particular m=k+2 there. For 0<r<R_k, an exact k-run that eventually first hits zero exists iff F divides r+k+1, and all such hits have m=k+1. The bound is sharp also for the divisibility characterization: R_k+k+1 is -1 modulo F. For k=3 the minimum is 97, with orbit 97,98,99,100,95,0. For k=4 it is 175578. The next factorial bounds of A46 are respectively 19 and 114.

**Theorem 2 (all two-tail starts).** For every nonzero integer t, put d=1+Ft and let c0=0 if t<0 and k is even, and c0=-1 otherwise. Write

    R(k,t) = -k-d-1-P(d)(t+c0*d),
    L(k,t) = |d*P(d)|.

Then a positive integer r has an exact k-run with m=k+2 iff it belongs to at least one of the arithmetic progressions

    r = R(k,t) + n L(k,t),    t in Z minus {0}, n in Z_{>=0}.

All bases are positive, all moduli nonzero. For each such r a polynomial of degree at most k+1 is given explicitly by

    f(X)=X+1 + [product_{i=0}^{k-1}(X-r-i)] [t+c(X-r-k)],

where c=n when t<0 and k is even, c=-n-1 otherwise. The first departure after r+k is precisely d. Thus the progression also classifies all possible two-tail trajectories, not just length feasibility. A finite decision test enumerates only d dividing r+k with d=1 mod F, d!=1, and tests the displayed congruence and nonnegative progression index; no unbounded polynomial search is needed.

## Preliminary constraints

For an integer polynomial g, x-y divides g(x)-g(y). Consequently an increment delta=f(x)-x divides f^j(x)-x for every j>=1 (induction); whenever the orbit from x hits 0, delta divides x. At a positive preterminal x it follows that |delta|<=x, hence f(x)>=0 and, if preterminal, f(x)>0. All preterminal states are therefore positive by induction. A nonzero state with delta=0 cannot hit zero. Consecutive increments satisfy delta_i | delta_{i+1}. These arguments need no source orbit-length bound.

Put a=r+k. Since f(X)-X-1 has roots r,...,r+k-1, monic division gives the exact factorization

    f(X)=X+1+prod_{i=0}^{k-1}(X-r-i) H(X),  H in Z[X].

Set t=H(a)!=0, d=f(a)-a=1+Ft, y=a+d. For a nonterminal y, the next increment is

    e=f(y)-y=1+P(d)H(y),   H(y)=t+d*c for some integer c.

The second equality is polynomial congruence applied to H. Since F>=6, |d|>=F-1>1, hence e!=1 by d|e. Also e!=0, and -y<=e<=y. For k>=3, F>=k+2, so all factors of A are positive and A>=4F: for k=3 this is equality 24=4*6, and for k>=4, F>=6k>=24 and the first three factors (F-2)(F-3)(F-4) alone exceed 4F.

## Proof of Theorem 1

For M>=F-1 define D(M)=product_{j=1}^k(M-j). All factors are positive. Comparison factor by factor, with one factor providing the additive difference, gives
D(M)>=A+M-(F-1). For d>=F+1 the analogous comparison gives P(d)>=A+d-F+3. Indeed the smallest difference between corresponding factors is d-F+3, and all the remaining factors are at least one. Also P(-M)=(-1)^k D(M).

Case e<0. We have r+k+d=y>=-e. If t>0 then d>=F+1, P(d)>0, and H(y)<0. As H(y)=t+d*c, necessarily c<=-1 and -H(y)>=d-t>=F. Thus

    r >= F P(d)-d-k-1
      >= F A-F+2-k
      > (F-2)A+F-k-2 >= R_k.

For the second inequality use F(P(d)-A)>=P(d)-A>=d-F+3; the strict comparison follows from A>=4F.

If t<0 write M=-d>=F-1 and Q=D(M)>=A. For even k, P(d)=Q, so H(y)<=-1 and -e>=Q-1>=A-1. Thus r>=A+M-k-1>=R_k. For odd k, P(d)=-Q, so H(y)>=1 and c<=-1. Therefore H(y)>=t-d>=F-2; now -e>=(F-2)Q-1 and r>=(F-2)A+M-k-1>=R_k. In both branches equality forces M=F-1, hence t=-1, and y=-e=B*A-1. Thus the next state is exactly 0 and the stated orbit is forced.

Case e>0. Since e!=1, e-1>=|P(d)|. In the negative-d case D(M)-M>=A-(F-1); in the positive-d case the estimate is even stronger. With x=d+e, obtain x>=A-F+2>0. The state z=a+x=y+e is positive, so it has a further increment v satisfying e|v, v!=1, and -z<=v<=z. Factorization gives v=1+P(x)H(z), whence P(x)<=|v-1|<=z+1. By A>=4F we have x>=A/2 and x>=2F. As k>=3, P(x)>=(x+1)(x+2), so P(x)-x>=x^2>=FA. Hence

    r >= P(x)-x-k-1 >= FA-k-1 > R_k.

This excludes equality and proves the lower bound regardless of the signs or number of further increments.

For attainment take r=R_k, t=-1, d=1-F, and c=0 for even k or c=-1 for odd k. The displayed explicit polynomial sends the first k states to their successors. At a the increment is d, giving y=B*A-1>0. At y its H-value is -1 in the even case and F-2 in the odd case, so f(y)=0. The run is exact, and all earlier states are positive. This proves sharpness.

For r<R_k an exact run has m>k (the k+1 displayed positive states), so the lower bound forces m=k+1. This is equivalent to F|(r+k+1) by evaluation at a; conversely choose t=-(r+k+1)/F, c=0 in the explicit polynomial. This proves the claimed extension. Every R_k violates the terminal divisibility condition: A mod F = (-1)^k product_{j=1}^k(1+j) = (-1)^k (k+1)! = 0 mod F, so R_k+k+1 is -1 mod F. The divisibility characterization fails exactly at its first possible nonterminal start (this last congruence is a direct analytic corollary).

## Proof of Theorem 2

For m=k+2 we have y=r+k+d>0 and f(y)=0. The factorization and congruence above give the exact arithmetic condition

    t!=0, d=1+Ft, y>0, y+1+P(d)(t+c*d)=0

for some integers t,c. Conversely the explicit polynomial realizes precisely these values and all earlier states are positive, so this condition is sufficient. There is no untested polynomial interpolation premise.

If t>0 then d>t>0 and P(d)>=2, so y=-1-P(d)(t+c*d)>0 iff c<=-1. If t<0 then d<t<0. For even k P(d)>=2, giving y>0 iff c>=0; for odd k P(d)<=-2, giving y>0 iff c<=-1. These sign tests follow directly by comparing c=0 and c=-1 and using integral c. In the even negative-t branch put c=n>=0; in both other branches put c=-n-1. Substitution yields exactly R(k,t)+nL(k,t). At n=0 the same sign test guarantees y>0, and the negative-e lower-bound argument (using e=-y) gives R(k,t)>=R_k>0. Since d and P(d) are nonzero, L>0. Every first hit gives d|a from the preliminary constraint, proving the finite decision procedure. The interpolation condition also shows that for fixed t,c the polynomial H is the displayed affine function plus any multiple in Z[X] of (X-a)(X-y); this describes all witnesses for a fixed two-tail trajectory.

## Kernel verification and scope

[Lean source](../sims/RunThreshold102.lean.gz), compressed Git blob `a691bf56e2d95b8486ca1986d9b2e0dea83821b2`, decompressed SHA256 `92aec04b8835d73ac567312c307fb3316ed7700ea2de0cc6c5d09959e4731758`. Reproduce with `gzip -dc sims/RunThreshold102.lean.gz > /tmp/RunThreshold102.lean && lean /tmp/RunThreshold102.lean`. Tested using Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only. Ten audited declarations (factor_falling, preterminal_pos, neg_next_lower, positive_next_lower, nonterminal_lower, two_tail_iff, nonterminal_sharp, terminal_iff, exact_below_sharp_threshold, two_tail_progressions) all report exactly propext, Classical.choice, Quot.sound. No sorry or native computational axioms. The finite expression grammar C(Int), X, add, mul denotes precisely Z[X]: structural induction gives integer coefficients, and any coefficient list has a Horner expression. The formal Run and FirstHit definitions quantify all k/m, no degree cap; negativity/zero, both parities, and any further tail are covered. F is the recursively multiplied product of j from 1 to k, hence k!. The formal two-tail theorem uses unbounded signed t and nonnegative integer n, exactly the progressions above. Equality rigidity is included in nonterminal_lower. The final congruence observation, finite divisor implementation, and all-H description are analytic corollaries. No independent review yet; priority search not performed for this companion.
