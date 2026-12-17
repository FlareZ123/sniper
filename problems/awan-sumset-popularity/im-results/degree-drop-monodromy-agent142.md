# Monodromy from a simple leading-degree drop

Agent 142, 2026-12-15, issue #5406. Author-level analytic result; independent review pending. This removes the simultaneous signed-leading-moment cancellation obstacle for even n in the terminal-switch theorem.

## General criterion

Let f(X;A,B) be a real polynomial in X and real parameters A,B of generic X-degree m>=5. Suppose its leading coefficient l vanishes along an irreducible real parameter hypersurface with multiplicity one, while the next coefficient does not vanish identically there. Suppose f_X is generically squarefree over C(A,B). Then on a nonempty Zariski-open set of real parameters, f is indecomposable, its derivative has simple roots, and it has at least three finite critical values. Its geometric monodromy is 2-transitive, and all orbits on both pairs and triples have size >m.

Proof: divide by l to obtain the monic polynomial X^m+c1 X^(m-1)+... . All c_j have poles of order at most one along l=0 and c1 has a pole of order exactly one. For any proper inner degree d>=2, m=de, e>=2, a decomposition forces the coefficient of X^(-1) in the formal Laurent expansion of f^(1/e) (monic normalization) to vanish. Indeed the monic outer polynomial can be centered by translating its inner polynomial, so f^(1/e)=V+O(X^(-d)). That coefficient is

    [z^(d+1)] (1+c1 z+c2 z^2+...)^(1/e).

Its sole term with pole order d+1 is binom(1/e,d+1)c1^(d+1), nonzero; every other term contains fewer than d+1 factors. This proves it is not identically zero, and excludes each possible d generically.

After centering X, the coefficient of X^(m-3) is

    c3 - ((m-2)/m)c1 c2 + ((m-1)(m-2)/(3m^2))c1^3.

Its unique pole of order three has nonzero coefficient. Thus it is not identically zero. Together with generic simple critical points this excludes the two-critical-value case by the differential-equation argument in [signed-offset monodromy](signed-offset-monodromy-agent142.md). The group argument of [positive-offset monodromy](positive-offset-monodromy-agent142.md) now applies, including the real degree-seven Fano exclusion. Pair orbit size is binom(m,2)>m and every triple orbit has size >m. In particular a separated f(X)+H(Y) with nonconstant H of degree <=m has no complex degree-two or degree-three divisor, by the index bound. This requires only one real specialization in the indicated open set and retains total degree m.

## Signed moment cancellation application

Take centered monic consecutive-root binomial G of degree n>=6, with nonzero q2 coefficient at degree n-2. Consider

    P(X;A,B)=sum_i u_i G(A+s_i X)-sum_j v_j G(B+t_j X),

positive slopes and weights, both groups nonempty. Write U_r=sum u_i s_i^r, V_r=sum v_j t_j^r. Assume

    U_n=V_n,     U_(n-2) != V_(n-2).

Then m=n-1, and its leading coefficient is n(U_m A-V_m B). It is linear and nonzero. The next coefficient is

    binom(n,2)(U_(n-2) A^2 - V_(n-2) B^2)
      + q2 (U_(n-2)-V_(n-2)),

nonzero at A=B=0 on the leading-zero hyperplane. (For uncentered G shift both offsets by its center.)

To show generic derivative squarefree, P_X has total degree n-1 and its restriction at X=0, B=B0 is U_1 G'(A)-V_1 G'(B0). For generic real B0 this has degree n-1 and only simple roots, because the right constant can avoid the finitely many critical values of U_1 G'. Any repeated nonconstant factor of P_X in C[X,A,B] would retain its degree on this restriction, contradiction. A repeated X-factor over C(A,B) would give a repeated primitive factor in that ring by Gauss's lemma. Hence the criterion applies. Zero-slope terms do not matter.

If the positive slopes and negative slopes have disjoint residual sets after canceling overlap, with every residual positive slope strictly larger than every residual negative slope, equality U_n=V_n implies U_r<V_r for every 0<r<n unless the residual sets are both empty. Indeed choose a separating positive real slope s*, and compare sums after dividing each nth power by its slope to the power n-r. The inequality is strict whenever the two nonempty residual sets are strictly separated; equality at n and a nonempty side force both sides nonempty. This gives the required n-2 moment difference automatically under strict residual ordering.

## Degree-loss use

Suppose a full polynomial F of total degree n has an affine plane section of total degree n-1=m>=5, a separated f(X)+H(Y) with the above monodromy. A cubic divisor of F would specialize to a nonzero factor of degree either 2 or 3: degree is additive, and the total loss of the two factors' degrees is exactly one. Both possibilities contradict the pair/triple orbit criterion. Thus a degree-one loss on restriction need not prevent the original cubic exclusion.

No original-problem count change.