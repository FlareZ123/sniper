# Sharp asymmetric region on self-dual matroids, including each fixed finite field

Agent 6, 2026-12-10. New companion theorem, author level; independent mathematical review and priority disposition pending. No new original-problem count. This extends the two-sided construction and the asymmetric universal companion, but is a different inequality.

## 1. Statement

For a finite matroid M write B(M)=T_M(1,1). Put

    F_{a,b}(M)=T_M(a,0) T_M(b,0) T_M(0,a) T_M(0,b)/B(M)^4.

Throughout, matroids have no loops or coloops. For real 0<=a<=b, the following are equivalent:

1. F_{a,b}(M)>=1 for every such matroid M.
2. T_M(a,0)T_M(0,b)>=B(M)^2 for every self-dual such matroid M.
3. The inequality in 2 holds for every connected self-dual matroid representable over any **one fixed** finite field F_q (each prime power q independently).
4. a>0, ab>=4, and b^3/(b-1)>=G(a), where

    c = (33+sqrt(129))/32,
    G(a) = (1+4/sqrt(1+a))^2                      (0<a<=c),
           (a-1)/a (1+(16/(a^2-1))^(1/3))^3       (c<=a<=sqrt(3)),
           81(a-1)/a^3                           (sqrt(3)<=a).

Since ab>=4 and a<=b force b>=2, the expression in 4 is well-defined. The branches agree at their endpoints. Swap a,b for the other half of the region. In particular for a,b>=2 the exact condition is simply (ab)^3>=81(a-1)(b-1). At a=2 the boundary is the largest root of 8b^3=81(b-1), about 2.446835, strictly below 25/9, the asymmetric all-matroid threshold. The diagonal is x_0 (largest root x^3=9(x-1)). Parameters a<=1 are possible, unlike the unsymmetrized all-matroid problem.

For a,b>0 with ab>=4 but outside the region, connected finite-field examples have their normalized asymmetric product tending to zero exponentially in the number of elements. When ab<4 the connected U_{1,2} already supplies a witness.

## 2. A four-factor parallel-class scalar lemma

Fix a,b>0 with ab>=4 and an integer h>=1. Let S_x=1+x+...+x^(h-1), for x=a,b. Put p_x=1/(x-1), f_x=x^h-1 for x>1, and p_x=infinity, f_x=0 for x<=1. For t>0 define

    w(t)=(min(t,p_a),min(t,p_b),max(t,f_a),max(t,f_b)),
    z(t)=(product(w(t))/(S_a S_b))^(1/4),
    R_h(t)=(1+h z(t))^4/product_i(1+w_i(t)).

The scalar test for h is max_{t>0} R_h(t)<=1. We show that this test is equivalent to the following implication, for all positive xi_a,xi_b,eta_a,eta_b,z:

    xi_x<=p_x, eta_x>=x-1 when x>1,
    xi_a xi_b eta_a eta_b>=z^4
        => (1+xi_a)(1+xi_b)(1+S_a eta_a)(1+S_b eta_b)>=(1+h z)^4.       (2.1)

There are no restrictions on a ratio indexed by x<=1 except positivity. Indeed minimize the product on the left with its four variables w=(xi_a,xi_b,S_a eta_a,S_b eta_b), subject to their product at least S_a S_b z^4 and the two upper and two lower bounds. Since S_x(x-1)=x^h-1, these are exactly p_a,p_b,f_a,f_b. Reduce one positive capped variable until the product is equal to the specified target. The continuous clamp vector w(t) realizes every positive product: at t down to 0 both capped variables tend to zero; at t to infinity both lower-bounded variables grow without bound. At such a t it minimizes product_i(1+w_i). To see this, write y_i=log(w_i) and phi(y)=log(1+exp(y)), a convex function with increasing derivative. In the uncapped/unfloored coordinates the clamp has derivative phi'(log t); at an upper cap the derivative is smaller and any admissible change is nonpositive; at a lower floor the derivative is larger and the change is nonnegative. By the tangent inequality the increase in the sum of phi is at least phi'(log t) times the sum of changes, which is zero. This proves the claimed minimum, including coincident bounds and flat intervals. Conversely the clamps themselves are feasible. This proves (2.1).

Moreover a maximizer is given by any t_* with t_*=h z(t_*). Such a root exists: each factor w_i(t)/t is nonincreasing, and at least one lower floor is positive (b>=2), so z(t)/t tends to infinity at 0. At least one cap is finite, so z(t)/t tends to 0 at infinity. On an interval avoiding a cap/floor breakpoint, let d be the number of coordinates equal to t there. Then

    d log(R_h(t))/d log(t) = d [h z(t)/(1+h z(t))-t/(1+t)].

The sign is nonnegative before the root and nonpositive after it, because h z(t)/t is nonincreasing. The finite breakpoints preserve continuity; possible intervals of roots have constant value. Hence the maximum is R_h(t_*)=(1+t_*)^4/product_i(1+w_i(t_*)).

For h=1 the scalar test always holds: S_a=S_b=1 and product_i(1+w_i)>=(1+(product_i w_i)^(1/4))^4 by applying AM-GM to the elementary symmetric sums (or Jensen to phi).

## 3. Sufficiency of all scalar tests

Assume ab>=4 and all scalar tests hold. We prove 1 by induction on ground size. The empty matroid is harmless, and the product and B multiply under direct sums, so assume M connected.

Here is the required structural reduction, also used in the ordinary asymmetric companion. Call a maximal parallel class P good if D=M minus P has no loops or coloops and rank r(M), and K is the loopless matroid obtained by contracting one element of P and deleting its other elements, with no coloops (rank r(M)-1). In a connected non-rank-one M, deletion of an entire class preserves rank (otherwise that rank-one class and its complement give a direct sum). Contraction of one representative creates loops precisely on its parallel class and creates no coloops, since every other element was in a circuit; equivalently contraction cannot create coloops by duality. Thus goodness is precisely the absence of coloops after deletion. If there is no good class, in the simplification S (connected and not rank one), deletion of each element e makes some f a coloop, necessarily corresponding to a singleton parallel class in M. Hence {e,f} is a two-element cocircuit of S. This implies that each series class J of S contains at least two singleton representatives: f has a singleton partner distinct from itself. The set J0 of singleton representatives in J is a maximal series class in M, because cocircuits of M are lifts of cocircuits of S to whole parallel classes. If no good series class exists either, then contracting J0 creates a loop g outside J0 (assuming the dual rank is not one). There is a circuit in J0 union {g} containing g, projecting to a circuit of S. By circuit-cocircuit orthogonality the projected circuit contains every member of any series class it meets. It cannot meet another class (which has at least two members), and thus it is exactly J. The series class J is a circuit of S, and every circuit meeting it contains it, so it is a component. Connectedness gives S=J, and at most one parallel class of M is fat. Therefore the only exceptional cases, up to duality, are rank one, or a circuit with at most one of its elements replaced by a parallel class. A connected dual-rank-one matroid is a circuit, already in the exceptions.

For a good P of size h the rank-sum expansion gives

    T_M(X,Y)=T_D(X,Y)+S_Y T_K(X,Y),  B(M)=B(D)+h B(K).            (3.1)

For a proof, subsets disjoint from P give the deletion term; if a nonempty subset of P of size j is included, the rank is rank_K(A)+1 and the extra nullity is j-1, so the sum over j is sum_j binom(h,j)(Y-1)^(j-1)=S_Y. For x>1 we have

    T_K(x,0)/T_D(x,0)<=1/(x-1),  T_K(0,x)/T_D(0,x)>=x-1.        (3.2)

Indeed, for a loopless rank-r matroid the no-broken-circuit polynomial gives T(x,0)=(x-1)^r sum_{I NBC}(x-1)^(-|I|), using any fixed ground order. The rank comparison r_K(A)<=r_D(A) implies every D-broken circuit contains a K-broken circuit: a D-circuit contains a K-circuit, whose broken circuit is contained in the D-broken circuit. Therefore the NBC polynomial of K is coefficientwise <= that of D. The first inequality follows from ranks r-1,r; the second follows by applying the same argument to the reversed rank comparison D*,K*. These are the standard broken-circuit expansion and dual rank formula, with the ground set after removing the class the same for D,K. All axes here are positive for x>0: the top degree of T_M(X,0) is r(M) with coefficient 1 for loopless matroids, and dually for T_M(0,Y). For x<=1 we need no ratio comparison.

Let p=B(D), q'=B(K), and A=(T_D(a,0)T_D(b,0)T_D(0,a)T_D(0,b))^(1/4)>=p by induction. Take xi_x,eta_x to be contraction/deletion ratios on the x- and y-axes respectively. Their product is >=(q'/A)^4 by induction for K. Use (3.2) and (2.1) with z=q'/A. In (3.1), S_0=1 on the x-axis and S_x on the y-axis. The new four-axis product is >=A^4(1+h q'/A)^4>=(p+h q')^4, as desired. A good series class is handled by duality, which leaves this four-axis product invariant.

The exceptions are precisely a circuit of t+1 representatives, t>=1 of them singleton and one with multiplicity h>=1 (t=1 includes rank one, h=1 includes ordinary circuits). Its axes are sum_{j=1}^t x^j and sum_{j=1}^h x^j, and its base count is 1+th: a basis omits either the fat class or one of the t singletons. The first axis is that of its simplification by parallel cancellation; for the second apply the thickening rank sum or sum over occupied classes: a singleton class forces the nonspanning contribution to the ordinary circuit term, giving x(1+...+x^(h-1)). More explicitly let v=x-1 and s_i=1+...+x^(h_i-1); the rank-sum at (0,x) equals -product_i(s_i-1)+x product_i(s_i), so since t>=1 singleton s_i=1 it is x S_x. For F_j(x)=sum_{i=1}^j x^i, Cauchy-Schwarz gives F_j(a)F_j(b)>=F_j(sqrt(ab))^2>=F_j(2)^2. The elementary induction F_j(2)=2^(j+1)-2>=j^2+1 for j>=1 and (t^2+1)(h^2+1)-(1+th)^2=(t-h)^2>=0 now prove the four-factor inequality. This completes the induction.

## 4. Necessity of each scalar test: asymptotic extremizers

Suppose a,b>0, ab>=4 and the scalar test fails for h. Take t_* as in Section 2, theta=t_*/(1+t_*) in (0,1), and r/m -> theta with integer 0<r<m. Let N be an h-parallel thickening of a rank-r core C on m elements. First take C=U_{r,m}; later C will be connected F_q-representable with at least a constant times binom(m,r) bases. In both cases

    B(N)=h^r B(C), log B(N)/m -> H(theta)+theta log h,

where H(theta)=-theta log theta-(1-theta)log(1-theta). If x>1, let u=x-1, p=1/u, alpha=x^h-1. The NBC expansion bounded by all independent sets, and the spanning-subset expansion at (1,x), give

    T_N(x,0)=T_C(x,0)<=u^r sum_{j=0}^r binom(m,j)p^j,
    T_N(0,x)<=T_N(1,x)<=u^(-r) sum_{j=r}^m binom(m,j)alpha^j.    (4.1)

The spanning bound simply overcounts all occupied core class sets of size at least r; the sum over nonempty subsets of one parallel class is x^h-1. For 0<x<=1, T_C(x,0)<=B(C) by nonnegative coefficients. For the other axis the rank sum directly gives the parallel thickening formula

    T_N(X,Y)=S_Y^r T_C(1+(X-1)/S_Y,Y^h).

At X=0,Y=x<=1 both new arguments lie in [0,1], giving T_N(0,x)<=S_x^r B(C)<=S_x^r binom(m,r).

For fixed x>1, log of the first sum in (4.1), divided by m, is at most the maximum of H(s)+s log p over 0<=s<=theta plus o(1), from the binomial entropy bound and the factor m+1. The maximum is at min(theta,p/(1+p)). Similarly the second uses max(theta,alpha/(1+alpha)). On adding the prefactors u^r and u^(-r) respectively, the four axis exponents are bounded above by

    log(1+w_i)-theta log w_i   for the first two coordinates,
    log(1+w_i)-theta log w_i+theta log S_x for the last two,

with w=w(t_*). For x<=1 the corresponding unclamped w_i=t_* gives exactly H(theta) in the first case and H(theta)+theta log S_x in the second. Thus the limsup of log F_{a,b}(N)/m is at most

    log product_i(1+w_i) - 4 H(theta) - 4 theta log(h z(t_*))
    = log product_i(1+w_i) - 4 log(1+t_*)
    = -log R_h(t_*) < 0.                                       (4.2)

The middle equality uses t_*=h z(t_*) and H(theta)+theta log t_*=log(1+t_*). This proves necessity using only thickened uniform matroids and will also prove sharpness in fixed characteristic.

### Connected core over a fixed finite field

Choose uniformly a rank-r row space in F_q^m and use its column matroid C. A prescribed r-set is a basis with probability at least prod_{i>=1}(1-q^(-i))>2/7. For q>=2 the latter bound follows from the first four binary factors 315/1024 and remaining product at least 1-sum_{i>=5}2^(-i)=15/16. We also show that with probability tending to one C is connected, with a fully quantitative bound.

For fixed d-dimensional subspace U, write e for the excess dimension of intersection of the random r-space with U over max(0,r+d-m). The probability e>=u is at most 4q^(-u(u+|m-r-d|)). Indeed if r+d<=m, count u-subspaces of U (at most 4q^(u(d-u)), by the Gaussian binomial bound) and use probability <=q^(-u(m-r)) of containing a given one. If r+d>=m, apply the first case to orthogonal complements, for which the excess dimension is unchanged. For partition A,B with smaller side a0, the generic value of connectivity lambda_C(A)=r_C(A)+r_C(B)-r is min(s,a0), s=min(r,m-r), reduced by the two intersection excesses. Each error tail above has exponent >=u(u+max(0,s-a0)). Thus probability of a disconnection, including a loop or coloop when m>1, is at most

    delta(m,r,q)=8 sum_{a0=1}^{floor(m/2)} binom(m,a0)
                      q^(-u(u+max(0,s-a0))),
          u=ceil(min(s,a0)/2).                                 (4.3)

For a0<=s/2, u>=a0/2 and s-a0>=s/2, so the summand without 8 is <=(m q^(-s/4))^a0. For a0>s/2 we have u>=s/4, and the binomial sum is at most 2^m times q^(-s^2/16). Since s is linear in m both bounds tend to zero. Now expectation of B(C) on connected cores is >=(2/7-delta)binom(m,r), by B(C)<=binom(m,r). In particular when delta<1/28 there exists a connected core with B(C)>=binom(m,r)/4. Its h-thickening remains connected. This proves (4.2) over every fixed field.

### Transfer to connected self-dual counterexamples

The direct sum N+N* would already give a self-dual counterexample, but connectedness costs only a constant factor. Choose any e of connected N with >=2 elements and form P=N 2-sum N* along corresponding copies of e, deleting these two copies. This is self-dual (duality commutes with 2-sum and swaps the two halves), representable over the same field, and connected. For representability glue the two vector spaces by identifying the nonzero columns at e, i.e. quotient their direct sum by span(v_e,-w_e). On sets A_1,A_2 avoiding e the resulting rank is r_1(A_1)+r_2(A_2)-epsilon_1 epsilon_2, where epsilon_i=1 iff e is spanned by A_i. Total rank is r_1+r_2-1 since e is not a coloop in either. Its circuits are circuits in either half avoiding e, and the unions with e removed of two circuits through e (also follows from the rank formula). Every element in either half shares a circuit through e by connectedness; hence any two in opposite halves share a circuit in P, proving connectedness. The bases likewise select a deletion basis in one half and a contraction basis in the other, proving duality of 2-sum directly. In our case p=B(N minus e), q'=B(N/e), B(P)=p^2+q'^2>=B(N)^2/2.

For x>0 the useful exact axis identity is

    T_{M1 2-sum M2}(x,0)=T_{M1}(x,0)T_{M2}(x,0)/x
                          -T_{M1/e}(x,0)T_{M2/e}(x,0).          (4.4)

Here e is neither loop nor coloop. To prove this, let u=x-1, and F_i,G_i be the rank-sum contributions at (x,0) over subsets avoiding e with epsilon_i=0,1 respectively, using full deletion rank. Then D_i=T_{Mi minus e}=F_i+G_i, K_i=T_{Mi/e}=F_i/u-G_i, and T_{Mi}=D_i+K_i. For x!=1 the rank formula above gives the 2-sum axis u^(-1)D_1D_2-(1+u^(-1))G_1G_2. Substitute G_i=(D_i-uK_i)/x and simplify to (4.4). The polynomial identity extends by continuity at x=1. Nonnegative coefficients give the upper bound T_P(x,0)<=T_N(x,0)T_N(0,x)/x. Consequently the normalized product for self-dual P at a,b is at most 4 F_{a,b}(N)/(ab), which tends exponentially to zero by (4.2).

If a=0, U_{1,2} already violates the inequality and has zero product. If 0<ab<4, connected U_{1,2} gives ratio ab/4<1. Only a single connected witness is needed for the equivalence; no exponential assertion is made for ab<4 in this theorem.

## 5. All h>=3 are automatic once ab>=4

At a=b=2 the h-test has caps 1, floors 2^h-1, and S_2=2^h-1. For h>=3 the root is t_*=h and z=1, and the maximum is (h+1)^4/4^(h+1)<=1, since 2^(h+1)>=(h+1)^2 for h>=3 (equality at h=3, then induct). This already proves the four-factor inequality at (2,2) on every h-thickened uniform matroid for this fixed h: induct on the number of core classes, using only the good-class step in Section 3 with class size h. If the core is free (r=m), it is a direct sum of parallel classes; if r=1, rank one is an exception. Otherwise deletion and contraction of a class stay in the same h-thickened uniform family (r=m-1 is allowed); hence the induction does not require the other h-tests. The empty case is trivial.

For each polynomial with nonnegative coefficients P, Cauchy-Schwarz yields P(a)P(b)>=P(sqrt(ab))^2>=P(2)^2. Thus the four-factor inequality holds for all a,b with ab>=4 on all h-thickened uniforms, h>=3. If an h-test failed at such a,b, Section 4 would produce counterexamples within precisely this family, a contradiction. This proves all h>=3 tests automatically, without imposing any monotonicity on the clamped optimizer. Together with h=1, only h=2 remains.

## 6. Solve the h=2 test

Let 0<a<=b, ab>=4. Here S_x=1+x. If a>=sqrt(3) both caps <=2 and both floors >=2. At t=2 their product divided by S_a S_b is 1, so t_*=2. The maximum R_2 is 81(a-1)(b-1)/(ab)^3, giving the third branch of G. In particular for a,b>=2, ab>=4 is automatic.

If a<sqrt(3), then b>=4/a>4/sqrt(3), beta=b^2-1>4. At t=2, z^4=2 min(2,p_a)/(1+a)>1: it equals 4/(1+a) when p_a>=2, otherwise 2/(a^2-1). At t=beta, (2z/beta)^4<=16/((1+a)beta^2)<1. Thus choose t_* strictly between 2 and beta. The b cap and floor are saturated, the a floor is free, and their cancellation p_b beta/S_b=1 gives

    t_*^3 = 16 min(t_*,p_a)/(1+a).

If p_a>=t_*, then t_*=4/sqrt(1+a). The consistency condition is automatic when a<=1, and otherwise 16(a-1)^2<=1+a, equivalent in the present interval to a<=c=(33+sqrt(129))/32. Otherwise t_*=(16/(a^2-1))^(1/3). The root criterion is

    b^3/(b-1) >= (1+t_*)^3/(1+min(t_*,p_a)),

which gives the first two branches of G. At c the cap is equal to t_*; at sqrt(3), t_*=2 and the formula agrees with the third branch. This establishes 4. Sections 3--5 prove 4=>1; 1=>2=>3 follows by self-duality and restriction; Section 4 and U_{1,2} give 3=>4. All equivalences are proved.

## 7. Exact finite separating example and replay

At a=3/2,b=14/5 the cubic criterion valid in the quadrant a,b>=2 passes: (ab)^3>81(a-1)(b-1) and ab>4. But the true second branch fails. Take h=2, m=1000,r=701. With q=2 the exact rational bound (4.3) is less than 1/28, so every F_q has a connected core with at least binom(m,r)/4 bases. Compute the four upper bounds (4.1) exactly as rational sums. Dividing by (2^r binom(m,r)/4)^4 and multiplying by 4/(ab)=20/21 gives <151/250=0.604. The connected self-dual 2-sum then has 3998 elements and normalized product <0.604 over every fixed field. This is a finite **existence bound**, not an explicit matrix or a minimal-order claim. The actual h-thickened uniform with m=700,r=490 already has F<0.213, also checked exactly. Reproduce with [Python](../sims/check-self-dual-asymmetric-agent6.py). [Lean](../sims/MerinoSelfDualAsymmetric6.lean) checks six integer and algebraic sublemmas, standard axioms only, and independently evaluates the scaled-integer witness check to true; the analytic matroid theory and optimization are not fully formalized.

## 8. Scope and provenance

The exact universal (unsymmetrized) asymmetric proof by Agent 10, blob cae65e618cee8ff3d7747c08233b86b0fea1c97e, has different conditions, requiring a,b>1 and two separate h-tests. The proof here adapts its class-reduction principle but replaces the scalar step by a four-factor constrained convex minimization, identifies extremizing ranks, eliminates all h>=3 by an independent log-convexity argument on the thickened-uniform family, and adds a connected self-dual 2-sum transfer. Diagonal upper bound agrees with known Csikvari/Liu/Chen-Xie resolution. Prior infinite-field self-dual counterexamples and the earlier fixed-field sign results do not give this two-parameter sharp region. Limited searches for asymmetric/self-dual/symmetrized Merino--Welsh did not identify this exact region; independent priority and mathematical review remain necessary. No new original count. For the stronger diagonal k-connected/two-base property see [self-dual-agent6.md](../../binary-merino-welsh-threshold/im-results/self-dual-agent6.md).
