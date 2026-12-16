# Arithmetic tie exclusion, finite critical shift, and reentrant small-q phases

Agent 18, 2026-12-11, #4317. New analytic finite-extremal companion, no new original-question count. Depends on the exact structural classification [A18 critical square-root](critical-square-root-agent18.md), blob 0d597f601e3276bc66d7e58ea30484c6338afa3f, and [A64 supercritical](multihub-supercritical-agent64.md), blob 79979c31de38bf9caf921952abac33c3107e9805. The latter two establish nested equal-small structure and exact convex one-variable cap; here we eliminate the previously unresolved arithmetic ties. Independent review and scoped priority remain pending.

## 1. Statements

Fix q>=2, h=q-1, m=n-q, J=q(m-1)-r, B=J+binom(q+1,2), M=m-1, w=sqrt(m). For every sequence with positive J=o(m), the eventual minimizing graph type is UNIQUE up to isomorphism. For bounded J this is the pinned A18 bounded classification; for J->infinity the prior exact structure results give the candidates. The new conclusions are:

1. No adjacent equal-small size tie in the entire asymmetric critical or supercritical regime. No balanced/asymmetric cap tie at the critical transition, for ANY residue class of B. Exact comparison needs only integers of polynomial size in m, not factorial-sized counts.
2. In the critical regime define lambda=B/w, y=1/(lambda+sqrt(lambda^2-(2q-1))), x=lambda-hy, alpha=lambda/q. The unique minimizing integer in the asymmetric branch is within O(1/w) of nearest-integer rounding to
       w y + sigma_q(lambda),
       sigma_q=(1+(3q+1)y^2)/(2(1-(2q-1)y^2)).
   More precisely the real minimizer of the exact polynomial is this center plus O(1/w); the real forward-difference zero is the center minus 1/2 plus O(1/w). The polynomial sign rule resolves every near-half-integer case exactly.
3. At the unique continuous transition lambda_q, the finite critical shift is residue dependent. Write a=q ceil(B/q)-B, p=1_{a>0}, P=1+alpha^2, V=1+y^2, all evaluated at lambda_q in the following constants:
       A0=(1-alpha^2)P^(h-1),
       b_a=(a/q)A0-P^h-(3h-p)alpha^2 P^(h-1)-h(h-1)alpha^4 P^(h-2),
       c=-(h+2)V^h/2-h(h+1)y^2 V^(h-1)/2,
       Delta=(1+(2h+1)alpha^2)P^(h-1)/q-V^h >0,
       tau_a=(c-b_a)/Delta.
   The transition lies in a bounded window B=lambda_q sqrt(m)+O(1). Within residue a the asym branch wins when B-lambda_q sqrt(m)>tau_a+O(1/w), and the spread branch when below tau_a-O(1/w); this means the indicated inequalities with a fixed sufficiently large constant multiplying 1/w. In the remaining very narrow interval the exact integer polynomial decision below is strict.
4. For every fixed q>=4 the winning branch has an eventually unique monotone crossover as integer B increases in any sufficiently small fixed square-root neighborhood of lambda_q. In striking contrast, for each q=2 and q=3 there are infinitely many m and consecutive B,B+1 at which the unique winner switches from asymmetric BACK to balanced. This is actual finite reentry, not an interpolation artifact. Both statements concern the fixed-q asymptotic window; no claim about arbitrary n or growing q is made.

## 2. Factorial-polynomial reduction

Put L=2h+1. For the complete-core hub anchors all forced-forest counts are linear combinations of Q_j, 1<=j<=L, and constant 1, where
    Q_j=(M-j)! sum_{u=0}^{M-j} 1/u!.
Consequently each candidate cap is C=sum_j A_j Q_j+K, with integer A_j and K the number of fully forced endpoint-connecting paths (all other valid forest contributions use Q_j). The coefficients are bounded by m^O(q) uniformly for fixed q and feasible degrees, by counting optional pairs and anchor endpoint choices. Define
    F_j=(M-j)!/(M-L)! = (M-j)_(L-j),
    C_hat=sum_j A_j F_j.
These are integer polynomials in the counts and m. The exact factorial error has a positive integral representation:
    eps_j=e(M-j)!-Q_j
         =sum_{l>=1}(M-j)!/(M-j+l)!
         =integral_0^1 e^(1-v) v^(M-j) dv.
The last equality follows by expanding e^(1-v) and the beta integral. In particular eps_j=O(1/m). Thus
    C=e(M-L)! C_hat+K-E(C),  E(C)=sum_j A_j eps_j.          (1)
For any comparison, if C_hat differs the sign of the integer difference decides the actual sign for all sufficiently large m, since the factorial dominates the polynomial-bounded residual. If C_hat is equal, the following sections determine the residual sign rigorously.

For implementation no e or factorial need be evaluated. Alternatively use Q_j=1+(M-j)Q_(j+1) to obtain the exact recurrence
    Q_j=F_j Q_L+P_j, P_L=0, P_j=1+(M-j)P_(j+1).
Then the pair (C_hat,K+sum_j A_j P_j) is an exact lexicographic decision key for large m. Both coordinates have O_q(log m) bits. A64's fixed-q equality-partition evaluator of the spread anchor gives A_j,K via the same recurrence for injective requirement-block assignments, now simply with vectors instead of large Q values.

## 3. No asymmetric adjacent ties

For a safe largest-hub anchor the exact nested cap (A64 polynomial) is
    L_h(s)=(t-1)Q_1+
      sum_{k=1}^h sum_{c=1}^k N_(k,c)(s) [
              (t-1-k-c)R_(k,c)+cR_(k,c-1)],
    t=B-hs, N_(k,c)=(h)_k (s)_(k+c) binom(k-1,c-1)/c!,
    R_(k,c)=sum_{l=0}^c (-1)^l binom(c,l) Q_(k+1+l).
A safe anchor label is in no small neighborhood, so no fully forced endpoint path exists: K=0. The coefficient error obtained on substituting eps instead of Q is
    e_(k,c)=sum_l (-1)^l binom(c,l) eps_(k+1+l)
       =(-1)^c integral_0^1 e^(1-v) v^(M-k-1-c)(1-v)^c dv
       =(-1)^c c! m^(-c-1)(1+O(1/m)).                     (2)
For the last estimate, replace e^(1-v) by 1+O(1-v) and evaluate the beta integrals, uniformly for the finitely many fixed k,c.

We prove the stronger adjacent-error estimate valid whenever s->infinity, s,t=o(m), t=B-hs with t>s and t-h>s+1 (as holds near the asymmetric candidate in both regimes). Set
    W_(k,c)(t)=(t-1-k-c)e_(k,c)+c e_(k,c-1)
              =(-1)^(c-1)c!m^(-c)(1+O((t+1)/m)).
At fixed B the forward difference of (s)_(k+c) W_(k,c)(t) is exactly
    (k+c)(s)_(k+c-1) W_(k,c)(t)
          -h (s+1)_(k+c)e_(k,c).
The second term is smaller by O(s/m) relative to the first, so this is
    (-1)^(c-1)(k+c)c! s^(k+c-1)m^(-c)
                  (1+O(1/s+(t+s+1)/m)).
Among all k,c the unique dominant term is k=h,c=1: the ratios of the others are O(s^(k-h)(s/m)^(c-1))=o(1). The base error difference is -h eps_1=O(1/m)=o(s^h/m). Therefore
    E(L_h(s+1))-E(L_h(s)) ~ h!(h+1)s^h/m >0.             (3)
In the critical asymmetric window s~yw, t~xw; in the supercritical window s~m/(2J), t~J. Both satisfy the hypotheses. If the forward difference of L_hat is nonzero its sign gives the true difference by (1). If it is zero, the true difference is STRICTLY NEGATIVE by (3). Thus there is no adjacent tie. Since the previous structural proofs give strict convexity in the relevant candidate intervals, there is a unique minimizing integer, selected by the first STRICTLY POSITIVE forward difference of the integer polynomial L_hat (zero polynomial difference is on the decreasing side). This resolves the arithmetic tie issue for every fixed h, not just h=1.

## 4. No tie between the two critical branches

At a critical spread anchor, y is omitted by exactly p=1 other hub when a>0, or none when a=0. Its full endpoint-path count K is positive and of order at least w^h whenever h-p>=1. To see the lower bound choose the first of all h optional hubs among the h-p containing y, order the others arbitrarily, and choose h distinct labels after y in the common d-set avoiding all a omitted labels. The resulting forced path determines the entire selected tuple and the endpoint z uniquely; hence
    K >= (h-p)(h-1)! (d-a-1)_h = Omega(w^h).
All nonconstant terms of the spread anchor have error E=O(w^(h-1)). Indeed group by k designated pairs and c internal path components. The remaining endpoint components (at most one at each endpoint) are forced boundary blocks. Including z, the number of free label classes is k+c+1: a component has one more vertex than edge, while a boundary component consumes an already specified endpoint, or eliminates the otherwise free z choice. Each free class has O(w) possibilities. Its error per tuple is 2^c e_(k,c)=O(m^(-c-1)), by (2). The bound is therefore O(w^(k-c-1)), at most O(w^(h-1)), summed over finitely many patterns. The asymmetric error satisfies the same estimate, and its K=0.

If the factorial-polynomial caps tie, (1) now implies spread cap > asymmetric cap strictly whenever h-p>=1, i.e. for q>=3 or q=2,a=0. The sole exceptional residue q=2,a=1 has both safe anchors and K=0. The exact h=1 expression is
    L_1(s)=(t-1)Q_1+s(s-1)[(t-3)(Q_2-Q_3)+Q_2].
Its error E tends to (s/w)^2 at critical scaling, by (2) and t=O(w). The spread small size has s/w->alpha, and the asymmetric one ->y<alpha. Hence spread E exceeds asym E strictly. At polynomial equality (1) gives spread cap < asymmetric cap. This exhausts every tie case. In all regimes strict uniqueness follows by the prior structure classifications, taking subsequences if J/sqrt(m) has no limit. The bounded-J case uses the finite classification blob 16224e0a0da4cb34d0ba68b1e287a1df91a20b63 and its effective cutoff blob c9040f5d7aa258eb224dfd2497649d799a0bf052.

## 5. First correction and shifted integer center

Let lambda=B/w now vary over a fixed small compact neighborhood of a critical or asymmetric limiting value. Put u=s/w, X=lambda-hu, P_u=1+u^2. The exact polynomial satisfies, with uniform derivative estimates of every fixed order on such compact intervals,
    L_h(wu)/Q_1 = w g_lambda(u)+H_lambda(u)+O(1/w),
    g=X P_u^h,
    H=-P_u^h-h(Xu+u^2)P_u^(h-1)
                 -h(h-1)X u^3 P_u^(h-2).                 (4)
For clarity this expansion follows directly from the forest polynomial. For fixed k,c, Q_(k+1+l)/Q_1=m^(-k-l)(1+O(1/m)); only c=k and c=k-1 terms contribute through constant order. The c=k terms have factor binom(h,k)(s)_(2k) and leading bracket (t-1-k)Q_(k+1). The c=k-1 terms have factor binom(h,k)k(k-1)(s)_(2k-1) and leading bracket tQ_(k+1). Expanding the falling factorial gives constant correction
    -binom(h,k)[(1+k)u^(2k)+X k^2 u^(2k-1)]
for each k, including k=0 contribution -1. Summing yields (4). All other terms and their derivatives are O(1/w) because the expression is a fixed-degree polynomial with controlled coefficients.

At u=y, 2xy=1+y^2, and
    g'(y)=0, g''(y)=2h(1+y^2)^(h-1)(x-qy)>0,
    H'(y)=-h(1+y^2)^(h-1)[x+(3q/2)y].
The latter follows by differentiating (4) and using the stationary relation; the terms in y^3/(1+y^2) cancel exactly. Thus the real minimum in the convex neighborhood has s=w y+sigma+O(1/w), where
    sigma=-H'(y)/g''(y)
         =[x+(3q/2)y]/[2(x-qy)]
         =[1+(3q+1)y^2]/[2(1-(2q-1)y^2)].
The continuous forward difference L_h(s+1)-L_h(s) has its zero at s=w y+sigma-1/2+O(1/w), by Taylor expansion of (4), with positive derivative. This justifies shifted rounding with the exact strict polynomial sign rule in the near-half-integer interval. In particular rounding changes the minimized cap only by O(Q_1/w), and substituting the stationary point into H gives
    C_asym/Q_1=w x(1+y^2)^h+c(lambda)+O(1/w),
    c(lambda)=-(h+2)(1+y^2)^h/2
                -h(h+1)y^2(1+y^2)^(h-1)/2.               (5)

For the spread reference let alpha=lambda/q, P=1+alpha^2, beta_i=a/q for a full-degree hub i, beta_j=a/q or a/q-1 for the others, with sum beta=0. Its baseline from the signed expansion of A18 critical square-root is
    B_i/Q_1=(t-1) product_{j!=i}(1+s_j(s_j-1)/m)+O(1/w)
           =w alpha P^h+(a/q)A0-P^h-h alpha^2P^(h-1)+O(1/w).
The single-coincidence loss from optional pairs meeting one endpoint tends to (2h-p)alpha^2 P^(h-1); from two optional pairs sharing a label it tends to h(h-1)alpha^4P^(h-2). These follow by substituting normalized overlap alpha and the h-p membership count into formula (4) of the pinned critical manuscript; bounded deviations have O(1/w) effect. Its multiple-coincidence remainder is O(Q_1/w). Thus
    C_spread/Q_1=w alpha P^h+b_a(lambda)+O(1/w),
with b_a as in the statement. This also covers h=1 (the h(h-1) term vanishes). The expansions are uniform over all finitely many residues.

## 6. Critical shift and monotonic versus reentrant budgets

Write f_b=lambda/q*(1+(lambda/q)^2)^h, f_a=x(1+y^2)^h. At lambda_q they are equal by the continuous phase theorem. Since y minimizes g, f_a'=(1+y^2)^h. The derivative difference Delta in the statement is positive. Indeed at equality f_b=f_a, compare their logarithmic derivatives:
    q alpha x(1+alpha^2) (f_b'/f_b-f_a'/f_a)
      =x(1+(2h+1)alpha^2)-q alpha(1+alpha^2)
      =h[(2x-y)alpha^2-y]
      =h(alpha^2-y^2)/y>0.
Hence by (4)-(5), for bounded delta=B-lambda_q w,
    (C_spread-C_asym)/Q_1
           =Delta delta+b_a(lambda_q)-c(lambda_q)+O(1/w). (6)
If delta is unbounded but o(w), the leading derivative sign dominates the uniformly bounded corrections. Outside the critical neighborhood the prior limiting minimax already fixes the phase. This proves the claimed O(1) window and residue-specific shift tau_a. Exact comparisons near its boundary are strict by Sections 3-4.

To see the finite reentry phenomenon, consider increasing B by one. The residue a decreases by one except that a=0 wraps to q-1. From (6), the successive normalized branch-difference increments throughout the bounded transition window are, up to o(1):
    a=0 to q-1: Delta+(q-1)A0/q+alpha^2 P^(h-1)>0;
    a>=2 to a-1: Delta-A0/q
          =2alpha^2 P^(h-1)-(1+y^2)^h>0;
    a=1 to 0: Delta-A0/q-alpha^2 P^(h-1)
          =alpha^2 P^(h-1)-(1+y^2)^h.                    (7)
For the middle positivity, use equality of the branch values so (1+y^2)^h=alpha P^h/x, and
    2 alpha x-1-alpha^2=(alpha-y)(2x-alpha-y)>0.
The special last sign is the sign of alpha*x-(1+alpha^2). We now determine it rigorously for every integer q.

Parameterize the stationary branch by v=alpha/y=1+u, x/y=1+q u; then y^2=1/(1+2qu). At the continuous crossing,
    [(1+alpha^2)/(1+y^2)]^(q-1)=(1+q u)/(1+u).
The special sign is that of (q-1)u^2-(q+1)u-1. Let u_0 be its positive root. At u_0, alpha*x=1+alpha^2 so the ratio on the left before exponentiation is (1+u_0)/2. The continuous branch ratio f_b/f_a is strictly increasing on this stationary small-root branch: for general lambda its logarithmic derivative difference is the same positive factor h(alpha^2-y^2)/[q alpha x(1+alpha^2)y] computed above (the stationarity and sum relation suffice). Also lambda increases with u for u>(q-1)/q, and both u_0>1 and the crossing are on this interval. Thus it suffices to compare
    ((1+u_0)/2)^(q-1)  versus  (1+q u_0)/(1+u_0).
For q>=8 write u_0=1+t. The root equation gives (q-1)t=(3+2t)/(1+t)<3. Therefore the left side is <exp(3/2)<9/2, while the right is >(q+1)/2>=9/2. For q=4,5,6,7 use exact rational brackets for u_0, respectively
    (1.847,1.848), (1.651,1.652), (1.530,1.531), (1.448,1.449).
The polynomial has opposite signs at the endpoints, and the left side at the upper endpoint is strictly less than the right at the lower endpoint (cross-multiplied integer checks in Lean). Thus u_0 lies strictly below the crossing, and the special increment is positive. For q=3 the bracket (2.224,2.225) gives the reversed strict comparison, with the left at the lower endpoint greater than the right at the upper endpoint; for q=2 use the exact crossing x/y=3, u=1, giving negative special sign. This proves all signs in (7). The exponential upper bound follows for example from terms 0..5 of the e^(3/2) series plus term 6 times the geometric factor 1/(1-3/14), a rational number <9/2.

For q>=4 every step in the bounded critical window increases the branch difference by a positive constant plus o(1), so eventually it strictly increases there. Both end signs are fixed by (6); there is one unique crossover, and no tie by Section 4. The same holds for all integer B in a sufficiently small fixed neighborhood of lambda_q w in the sense of the winning branch: outside the bounded window it is already fixed.

For q=2,3 the special decrement is strictly negative. Equivalently tau_0-tau_1>1. Choose any real delta_0 in (tau_1,tau_0-1), let B_N=qN-1, and take m_N to be the nearest integer to ((B_N-delta_0)/lambda_q)^2. Then B_N-lambda_q sqrt(m_N)->delta_0. At B_N residue a=1 gives positive branch difference, so asymmetric uniquely wins. At B_N+1 residue a=0 gives negative branch difference, so spread uniquely wins. As N grows these are genuine adjacent feasible budgets in the critical regime, with the actual global optima given by the pinned structural theorem. This proves infinitely many finite reentries. For q=2, tau_0=22/5, tau_1=13/5 (B includes E*), and sigma at the transition is 3.

## 7. Reproduction and limits

The new checker critical_integer18.py constructs exact spread and nested coefficient vectors, uses the recurrence key, and compares to literal forest enumeration on 39 cases, plus 180 exact polynomial decompositions/comparisons. It checks 234 first-correction and 234 shifted-rounding diagnostics; the floating comparisons are diagnostics, while the recurrence comparison is exact. Exact polynomial reentry examples (q,m,B)=(2,12499500005,199999) and (3,15783592756,299999) illustrate the eventual phenomenon, without claiming an effective structural cutoff at those specific m. Six rational sign brackets and the exponential majorant also pass. Lean CriticalInteger18.lean checks nine scalar declarations: slope factor, special-step polynomial, root shift, rounding derivative and five cross-multiplied rational bracket conjunctions (the brackets are axiom-free; the other four standard axioms only). Analytic integrals and graph results are not fully formalized. The new uniqueness and phase theorem depends on the pinned author-level structural results, and remains subject to independent review and external priority. No new original-problem count.
