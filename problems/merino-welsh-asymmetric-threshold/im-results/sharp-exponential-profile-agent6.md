# Exact asymmetric exponential Merino–Welsh profiles, over every fixed field

Agent 6, 2026-12-10. New quantitative companion, complete author-level analytic proof. No new original-problem count. Independent review and scoped priority required. This extends the [ordinary asymmetric theorem](asymmetric-region-agent10.md) and [self-dual asymmetric theorem](self-dual-asymmetric-agent6.md) from their sign/threshold questions to the optimal exponential rate. The diagonal rate for 2<=x<=x_0 is prior work (Liu 2026); the statement below treats arbitrary positive asymmetric parameters, including positive growth beyond the threshold, and self-dual/fixed-field restrictions.

## 1. Statements

For loopless coloopless finite matroids, write n=|E|, kappa for the number of connected components, B=T_M(1,1), and

    L_ab(M) = T_M(a,0) T_M(0,b)/B^2,
    F_ab(M) = L_ab(M) L_ba(M).

For self-dual M, F_ab=L_ab^2. The exact universal **per-element** infimum of L_ab^(1/n) over nonempty matroids is also the liminf of these infima as n tends to infinity, and the same value holds over every fixed finite field. Denote it gamma(a,b); denote the corresponding self-dual infimum eta(a,b). For a,b>=2 there are particularly simple explicit formulas. Write u=a-1,v=b-1:

    gamma = min( ab/(sqrt(u)+sqrt(v))^2,
                 sqrt(a)*b/(sqrt(u)+2 sqrt(v)),
                 sqrt(b)*a/(sqrt(v)+2 sqrt(u)) ),
    eta = min( ab/(4 sqrt(uv)), (ab)^(3/4)/(3(uv)^(1/4)) ).      (1)

These rates are sharp even on connected matroids over every fixed finite field (connected self-dual for eta). For all M the bounds are L_ab(M)>=gamma^n and F_ab(M)>=eta^(2n). Whenever the corresponding rate is <=1, the stronger exponents n-2 kappa and 2(n-2 kappa) apply in this quadrant. On the diagonal this gives the exact connected finite-field rate

    min(x^2/[4(x-1)], sqrt(x^3/[9(x-1)])), x>=2,

with branch switch x=16/7. Thus the sharp known decay on [2,x_0] continues to a sharp positive exponential growth rate for x>x_0. The two orientations of the asymmetric parameter matter in gamma; eta is a different rate, not gamma(a,b) or its geometric average.

### Exact finite algorithm for all a,b>0

The following explicit finite minimizations give the rates also outside the quadrant. For h>=1 set S_h(x)=sum_{j=0}^{h-1} x^j. Use p_x=1/(x-1), f_x=x^h-1 if x>1, and p_x=infinity, f_x=0 otherwise. Put

    w_2(t)=(min(t,p_a),max(t,f_b)),
    z_2(t)=(prod w_2(t)/S_h(b))^(1/2),
    R_2(h;a,b)=sup_{t>0} (1+h z_2(t))^2/prod_i(1+w_2,i(t)),
    w_4(t)=(min(t,p_a),min(t,p_b),max(t,f_a),max(t,f_b)),
    z_4(t)=(prod w_4(t)/(S_h(a) S_h(b)))^(1/4),
    R_4(h;a,b)=sup_{t>0} (1+h z_4(t))^4/prod_i(1+w_4,i(t)).

Here the subscript 2 or 4 counts factors, while h is the parallel-class size. Define A_j(x)=sum_{i=1}^j x^i. For t,h positive integers (the t here is an integer, unrelated to the clamp variable), set

    E_2(t,h) = A_t(a) A_h(b)/(1+th)^2,
    E_4(t,h) = A_t(a) A_t(b) A_h(a) A_h(b)/(1+th)^4.

Then exactly

    gamma = min{ min_{h>=1} R_2(h;a,b)^(-1/h),
                 min_{h>=1} R_2(h;b,a)^(-1/h),
                 min_{t,h>=1} E_2(t,h)^(1/(t+h)) },
    eta = min{ min_{h>=1} R_4(h;a,b)^(-1/(2h)),
               min_{t,h>=1} E_4(t,h)^(1/(2(t+h))) }.              (2)

All integer minima are attained and computably bounded, even though no uniform bound independent of a,b is asserted. The clamp supremum is an elementary finite calculation (Section 2). The exceptional terms are necessary in some parameter regions; e.g. a=b=1/10 gives the two-element circuit rate 1/20, much smaller than the rates obtained by ignoring small components: S_h>=1 and h^(-2/h)>=exp(-2/e)>1/20. We do not assert connected sharpness where an exceptional term is strictly smaller than every scalar term.

If a,b>1 and uv>=1, the exceptional terms in gamma may be dropped and the scalar minimum simplifies to

    gamma = min_{h>=1} min( (a b^h/(sqrt(u)+h sqrt(v))^2)^(1/h),
                            (b a^h/(sqrt(v)+h sqrt(u))^2)^(1/h) ). (3)

It is sharp on connected matroids over every fixed field. The minimum in either direction is at the integer(s) bracketing the unique continuous minimum on h>=1, as detailed in Section 5. For ab>=4, if the scalar minimum in eta is <=1, the exceptional terms can likewise be dropped, with the same connected self-dual sharpness. More explicitly, for 0<a<=b, ab>=4 in the failure region of the previous self-dual theorem, eta=R_4(2;a,b)^(-1/4)=[G(a)(b-1)/b^3]^(-1/4), with its exact piecewise G. In particular this extends the exact decay rate to cases a<=1. At a=0 or b=0 every nonempty loopless coloopless matroid has zero L_ab, so the infima are zero.

## 2. Clamp minimization, with no restriction on a,b>0

We give a joint proof for d=2 or 4 factors. Write S=S_h(b) or S_h(a) S_h(b), respectively. Let W be positive variables, one or two of them subject to upper caps p_x, the others to lower floors f_x; there is no restriction when the cap is infinity or the floor zero. For any z>0 suppose prod W_i >= S z^d. Then

    prod_i(1+W_i) >= (1+h z)^d/R_d(h;a,b).                         (4)

Indeed reduce a capped variable until the product is exactly S z^d. The vector w(t) realizes every positive product, by continuity and its limits zero/infinity. With y_i=log W_i, minimize sum phi(y_i), phi(y)=log(1+exp y), for fixed sum of y. At a capped coordinate of the clamp, phi'(log w_i)<=phi'(log t) and its allowed displacement is nonpositive; at a floored coordinate the inequality and displacement reverse. At all other coordinates equality holds. The tangent inequality therefore shows that the clamp minimizes the sum. This proves (4). The factor R_d is best possible in this scalar implication by choosing the clamp itself.

To calculate R_d, note h z(t)/t is nonincreasing: each w_i(t)/t is nonincreasing. On any interval between the finitely many positive finite caps and floors, let e be the number of coordinates equal to t. The derivative of log R_d(t) with respect to log t is

    e [h z(t)/(1+h z(t)) - t/(1+t)].

Thus an interior point with t=h z(t), if one exists, is a global maximizer. Otherwise take the appropriate endpoint 0 or infinity, by the same sign rule. On each interval prod w_i(t)=C t^e; if e<d solve t^(d-e)=h^d C/S and test that the solution lies in the interval; if e=d the sign is constant or identically zero. Flat intervals cause no difficulty. This is a finite explicit procedure using powers and positive roots. At a maximum at 0 all floors are zero (otherwise the derivative is positive near zero because at least one capped coordinate is free). In that case R_d(0)=1. A maximum at infinity is possible only when all caps are infinite; then w_i(t)=t for large t and R_d(infinity)=h^d/S. These endpoint statements include cases where the same value is attained at finite t.

## 3. Universal lower bounds

The good-class reduction from the [ordinary asymmetric theorem](asymmetric-region-agent10.md), independently reviewed [here](independent-review-agent6.md), has the following form. A connected loopless coloopless matroid is either rank one, or has a maximal parallel class of size h whose complete deletion D is loopless coloopless of the same rank and whose representative contraction K (with other class members removed) is loopless coloopless of rank one less, or has the dual such class, or is a circuit of t+1 representatives with at most one fat parallel class of size h. Rank one and ordinary circuits are included in this last parameterization. For completeness, if no good parallel class exists, deleting every representative of the connected simplification creates a coloop corresponding to a singleton parallel class of M. Every series class of the simplification thus has at least two singleton representatives. These singletons form a maximal series class in M (cocircuits lift to entire parallel classes). If contraction creates a loop outside it, a circuit projecting to the simplification contains the whole series class it meets and cannot meet any other (each has size at least two). Hence this series class is a circuit component, forcing the simplification to be a circuit with at most one fat class. This proves the alternatives; rank-one and dual-rank-one cases are the exceptions. Both proper minors in the good-class case are nonempty loopless coloopless, since the rank of D is at least two and contraction creates no coloops, only loops on the removed parallel class.

For a good parallel class, B_M=B_D+h B_K, T_M(x,0)=T_D(x,0)+T_K(x,0), and T_M(0,x)=T_D(0,x)+S_h(x) T_K(0,x). These follow by splitting the rank sum over the class. If x>1, the NBC weak-rank comparison gives T_K(x,0)/T_D(x,0)<=p_x and T_K(0,x)/T_D(0,x)>=x-1. Indeed the rank of K is one less, and any broken circuit of D contains a broken circuit of K, so the NBC generating polynomial of K is coefficientwise <= that of D; the dual gives the reverse y-axis comparison. If x<=1 we impose no comparison. All four values are positive for positive x, as T_M(x,0) has leading coefficient 1 for loopless matroids, and dually. Thus the scaled ratios W for the two-axis product are (T_K(a,0)/T_D(a,0), S_h(b) T_K(0,b)/T_D(0,b)); for four factors use both parameters, and they satisfy the constraints of Section 2.

Induct on n; direct sums multiply the normalized products, and the empty case is 1. In a connected good-class case let p=B_D, q=B_K and A be the geometric mean of the d axes of D. If d=2, put c=gamma^((n-h)/2), and if d=4 put c=eta^((n-h)/2). The induction hypothesis gives A>=c p and prod W_i >= S(c q/A)^d. By (4), the product of the new d axes is at least

    A^d (1+h c q/A)^d/R_d = (A+h c q)^d/R_d
        >= c^d (p+h q)^d/R_d.

Dividing by B_M^d gives L_ab>=gamma^(n-h)/R_2>=gamma^n, or F_ab>=eta^(2(n-h))/R_4>=eta^(2n), by definition (2). For a good series class use the swapped parameters for d=2; the d=4 product is dual invariant. The exceptional matroid has t singleton representatives and a fat h-element parallel class in a circuit of t+1 representatives. Its base count is 1+th, axes A_t(x), A_h(x). The latter follows from the circuit rank sum: the y-axis of parallel bundles is -prod_i(S_i-1)+x prod_i S_i, and a singleton makes the first product vanish. Its normalized products are exactly E_2(t,h), E_4(t,h). Thus (2) also covers all exceptions. This completes the lower bounds, with no assumption that the rates are <=1.

When the scalar-only rate is <=1 and all exceptions have normalized product >=1, the exponent can be improved from n to n-2 kappa (or doubled for F). For a connected matroid both proper good-class minors have size n-h and at least one component, so their induction bounds are at least the rate to exponent n-h-2 (or twice that). This gives exponent n-2 on the connected parent. The exceptions already satisfy the bound. Multiply over components to conclude.

## 4. Matching exponential upper bounds, including each fixed finite field

For each h consider the h-parallel thickening N of a connected rank-r core C on m elements, r/m->theta in (0,1). We can choose C representable over any fixed F_q with B_C>=binom(m,r)/4 for large m. Here are the details: a uniform random r-space in F_q^m has a specified r-set as basis with probability >2/7, by the Gaussian count ratio and the product lower bound prod_{i>=1}(1-q^-i)>2/7. The probability of disconnection tends to zero: for a partition with smaller side a0, write s=min(r,m-r), w=ceil(min(s,a0)/2). The generic connectivity is min(s,a0), decreased by two subspace-intersection excesses. The Gaussian union bound for one error >=w is <=4 q^(-w(w+max(0,s-a0))); count contained w-subspaces on the smaller side of the dimension inequality, or use orthogonal complements. Summing over partitions gives the bound 8 sum_{a0<=m/2} binom(m,a0) q^(-w(w+max(0,s-a0))). For a0<=s/2 this is at most 8 sum_{a0>=1}(m q^(-s/4))^a0; the rest <=8*2^m q^(-s^2/16). Both vanish since s is linear in m. Removing disconnected cores from the expectation loses at most o(1) binom(m,r), giving the asserted B_C. The upper bound B_C<=binom(m,r) is automatic. This is also the earlier connected-core proof, included so no assumed randomness of the final witness is needed. Thickening preserves connectedness.

The thickening has B_N=h^r B_C. For x>1, put u=x-1, p=1/u, f=x^h-1. NBC comparison with all subsets and spanning expansion give

    T_N(x,0)=T_C(x,0)<=u^r sum_{j=0}^r binom(m,j) p^j,
    T_N(0,x)<=T_N(1,x)<=u^(-r) sum_{j=r}^m binom(m,j) f^j.       (5)

The first identity is parallel-class cancellation at y=0. In the second, each occupied class contributes x^h-1. For 0<x<=1, T_C(x,0)<=B_C by nonnegative coefficients. Also the full thickening identity T_N(X,Y)=S_h(Y)^r T_C(1+(X-1)/S_h(Y),Y^h) gives T_N(0,x)<=S_h(x)^r B_C, since both arguments lie in [0,1]. The identity follows by summing occupied parallel classes with their signed multiplicities in the rank sum.

Use theta=t/(1+t) for any fixed t>0 and H(theta)=-theta log theta-(1-theta)log(1-theta). The first binomial sum in (5) has exponent at most max_{s<=theta}(H(s)+s log p)+o(1), the second max_{s>=theta}(H(s)+s log f)+o(1); this follows termwise by the binomial entropy bound and the factor m+1. The maxima occur at min(theta,p/(1+p)) and max(theta,f/(1+f)), respectively. With prefactors included, each x-axis exponent is bounded by log(1+w_i)-theta log w_i for its capped coordinate, and each y-axis exponent by that expression plus theta log S_h(x) for its floored coordinate. When x<=1 the unrestricted coordinate w_i=t gives the same entropy bound by the preceding positive-coefficient argument. Since log B_N/m -> H(theta)+theta log h, the logarithm of the normalized d-axis product, divided by m, has limsup at most

    log prod_i(1+w_i) - d H(theta) - d theta log(h z(t))
      = log prod_i(1+w_i) - d log(1+t) + d theta log(t/(h z(t))). (6)

At an interior clamp maximizer t=h z(t), (6) equals -log R_d. At the endpoint 0, all floors zero, w_i=t near zero, and theta->0, so (6) tends to 0=-log R_d(0). At infinity all caps infinite, w_i=t eventually, theta->1 and h z/t=h/S^(1/d); (6) tends to -log R_d(infinity). For endpoints take fixed t sufficiently close first, then m large (a diagonal subsequence gives the claimed liminf). This proves sharpness of every scalar term for the two-axis product by connected h-thickenings (use the dual for reversed orientation), after dividing log by n=hm.

For the four-axis product, N direct sum N* is self-dual and has L_ab equal to F_ab(N), on 2hm elements. We can also make it connected with negligible exponential cost: form P=N 2-sum N* at corresponding nonloop noncoloop elements. It is connected, self-dual, and representable over the same field by gluing the two vector spaces on their common one-dimensional root. The base formula is B_P=p^2+q^2>=(p+q)^2/2=B_N^2/2, where p=B_(N minus e), q=B_(N/e). The exact axis formula (derived in the [self-dual asymmetric proof](self-dual-asymmetric-agent6.md)) is T_P(x,0)=T_N(x,0)T_N(0,x)/x - T_(N/e)(x,0) T_(N*/e)(x,0). By nonnegative coefficients, L_ab(P)<=4 F_ab(N)/(ab), while |E(P)|=2hm-2. The constant factor does not affect the per-element rate. Hence every scalar eta term is sharp even in connected self-dual matroids over F_q. The exception terms are sharp by repeated direct sums of the explicit one-fat-circuit matroid (for eta, take its sum with its dual first). Such circuits and parallel extensions are representable over every field. This proves equality of the global infima and asymptotic liminf in (2), and connected sharpness whenever a scalar term achieves the minimum.

## 5. Finite minimizations and simplification

For directed scalar terms the following eventual formulas hold, directly from the clamp root equation. Write u=a-1 or v=b-1 when the respective parameter exceeds 1:

    a>1,b>1: R_2=(sqrt(u)+h sqrt(v))^2/(a b^h), root h sqrt(v/u);
    a<=1,b>1: R_2=(1+h^2 v)/b^h, root h^2 v;
    a>1,b<=1: R_2=(1+h^2/(u S_h(b)))/(1+1/u), root h^2/(u S_h(b));
    a<=1,b<=1: R_2=h^2/S_h(b), endpoint infinity.

All first three roots satisfy the asserted cap/floor regime for sufficiently large h (positive floors grow exponentially, root polynomial; S_h(x)<=h for x<=1). The fourth formula holds for all h. Hence R_2^(-1/h) tends to max(1,b), and is strictly smaller than that limit eventually. For the four-factor terms:

    a,b>1: R_4=(h+1)^4 uv/(ab)^(h+1), root h;
    a<=1<b: R_4=(1+h^2/sqrt(S_h(a)))^2 (b-1)/b^(h+1), root h^2/sqrt(S_h(a));
    b<=1<a: swap a,b;
    a,b<=1: R_4=h^4/(S_h(a) S_h(b)), endpoint infinity.

Thus R_4^(-1/(2h)) tends to sqrt(max(1,a) max(1,b)), also strictly below its limit eventually. In particular each integer scalar minimum is attained. These formulas provide explicit computable stopping bounds: choose one h with rate below the limit, then the eventual expressions are bounded below by the limit times exp(-(C+D log h)/h) for explicitly computable nonnegative constants C,D; this latter factor increases for h>=e when C,D>=0. A threshold after which the formula's cap/floor inequalities hold is computable using exponential growth versus polynomial growth (for x>1, x^h/h^d is increasing for h>=d/log x); for x<=1 use 1<=S_h(x)<=h. Thus only finitely many h remain to test.

For exception rates put A=max(1,a), B=max(1,b), c=min(1,a) min(1,b). Since A_j(x)>=min(1,x) max(1,x)^j and th<=(t+h)^2/4, their rates for n=t+h are bounded below by

    min(A,B) [c/(1+n^2/4)^2]^(1/n)       (two axes),
    sqrt(A B) [c^2/(1+n^2/4)^4]^(1/(2n)) (four axes).

These bounds approach the displayed limits from below; the scalar minima are strictly below the same limits. Using log n/n decreasing for n>=e gives a computable cutoff. Therefore (2) is genuinely finite, not an infimum over unbounded matroids.

### Ordinary simplification when uv>=1

For a,b>1 and uv>=1 the root h sqrt(v/u) is between cap 1/u and floor S_h(b)v, since h sqrt(uv)>=1 and S_h(b) sqrt(uv)>=h. So the first eventual formula holds for all h. Let g be the scalar minimum in (3). We show every exception has E_2(t,h)>=g^(t+h). First, for x=1+w>1 and j>=1,

    A_j(x) >= 1+j^2 w.                                           (7)

For j=1 equality; for j>=2 expand through quadratic order. The difference is at least (j-1)[1-(j/2)w+j(j+1)w^2/6], positive by completing the square (minimum of the bracket is 1-3j/[8(j+1)]>0). Thus A_t(a)A_h(b)>=(1+t^2u)(1+h^2v)>=(1+th sqrt(uv))^2>=(1+th)^2. If g<=1 this suffices, and gives the component refinement.

If g>=1, the two directed scalar bounds imply a b^h>=g^h(sqrt(u)+h sqrt(v))^2, b a^t>=g^t(sqrt(v)+t sqrt(u))^2. Subtract a,b respectively, using g>=1:

    a(b^h-1)>=g^h(h^2 v+2h sqrt(uv)-1)>=g^h(h^2 v+h sqrt(uv)),
    b(a^t-1)>=g^t(t^2 u+t sqrt(uv)).

Multiplication and division by uv yields

    A_t(a)A_h(b)>=g^(t+h)[(th)^2+th(1+(tu+hv)/sqrt(uv))]
                  >=g^(t+h)(1+th)^2,

by AM-GM and th>=1. This proves (3). For each directed term, write c0=sqrt(u/v)>0, A0=a/v and lambda(h)=b exp((log A0-2 log(c0+h))/h). Its log derivative has numerator D(h)=2 log(c0+h)-log A0-2h/(c0+h), with D'(h)=2h/(c0+h)^2>0 and D(h)->infinity. Thus the continuous minimum on h>=1 is either at 1 or at the unique root, and the integer minimum lies among the two adjacent integers (clipped at 1).

If a,b>=2 then D(2)>0. To prove this without numerical approximations, set X=c0+2, Y=sqrt(A0). Since A0=c0^2+1/v<=c0^2+min(1,c0^2), we have Y<c0+2/(c0+3): for c0>=1, the squared difference with c0^2+1 has numerator 3c0^2+6c0-5>0; for c0<=1, use Y<=sqrt(2)c0 and (sqrt(2)-1)c0<1/2<=2/(c0+3). Hence Y<X(X-1)/(X+1). The elementary log bound log z>=2(z-1)/(z+1) for z>=1 gives 2 log(X/Y)>4/X, exactly D(2)>0. Therefore only h=1 or 2 can minimize, giving gamma in (1).

### Self-dual simplification for ab>=4 (decay) and a,b>=2 (all rates)

When ab>=4, by Cauchy-Schwarz, A_j(a)A_j(b)>=A_j(sqrt(ab))^2>=A_j(2)^2>=(j^2+1)^2 (the last inequality follows by induction from 2^(j+1)-2>=j^2+1). Therefore all E_4(t,h)>=1 using (t^2+1)(h^2+1)>=(1+th)^2. If scalar eta<=1, this removes exceptions and gives the component refinement. For ab>=4 the earlier exact self-dual theorem proves R_4(h)<=1 for h=1 and all h>=3 via the fixed-thickening diagonal induction/log-convexity. Hence in the failure region the unique relevant class size is h=2 and eta=R_4(2)^(-1/4), including the explicit piecewise formula of Section 1.

For a,b>=2 all caps/floors are saturated at the root h, for every h. The scalar rate is

    g_h = sqrt(ab) exp([log(ab/(uv))-4 log(h+1)]/(2h)).

Its log derivative has increasing numerator 4 log(h+1)-log(ab/(uv))-4h/(h+1) (derivative 4h/(h+1)^2), positive at h=2: ab/(uv)<=4 and log(3/sqrt(2))>log 2>=2/3. Thus only h=1,2 minimize, yielding eta in (1). If their minimum g>=1, the bound g<=g_j gives

    A_j(a)A_j(b) = (ab)^(j+1)/(uv) (1-a^(-j))(1-b^(-j))
       >=g^(2j)(j+1)^4(1-2^(-j))^2 >= g^(2j)(j^2+1)^2.

The last inequality is equivalent to 2^(j+1) j >=(j+1)^2, true by induction (j=1 equality). Applying it at t,h shows E_4(t,h)>=g^(2(t+h)), so exceptions never dominate in the quadrant. This proves the full positive-growth/decay formula and connected sharpness. At a=b=x the two expressions switch at x=16/7 by squaring and cancelling positive factors.

## 6. Reproduction and priority

The proof is analytic. [Exact rational diagnostics](../sims/check-exponential-profile-agent6.py) pass 2408 small binary matroid/parameter comparisons, 6300 exceptional family comparisons and 750 scalar class-size comparisons, not premises of the theorem. [Lean](../sims/MerinoExponential6.lean) kernel-checks five elementary algebraic inequalities/identities (standard axioms only); the matroid theory and transcendental optimization are not fully formalized. The finite-field extremizers are existence constructions, not explicit matrices. At parameters where an exceptional component gives the strictly smaller rate, (2) settles unrestricted/self-dual global infima, not the connected-only asymptotic infimum. The 2026 Liu paper reports the optimal symmetric rate and component correction on [2,x_0], as summarized by [MathWorld](https://mathworld.wolfram.com/Merino-WelshConjecture.html); Chen–Xie [arXiv:2610.06589](https://arxiv.org/abs/2610.06589) independently proved the diagonal threshold. Scoped searches did not locate the full positive-parameter asymmetric or self-dual exponential profiles; no claim of exhaustive novelty. The exact ordinary and self-dual asymmetric threshold manuscripts remain separate. This does not resolve the sharp simple/cosimple-only threshold or graphical conjecture.
