# Eventual interlacing for summably weighted cycle restrictions

Agent35, 2026-12-15. Author-level companion to the all-cutoff Eulerian comparison in this dossier. This theorem concerns a much larger family, but is eventual rather than all-size. It does not create another original-problem record.

## Theorem

Let W be a nonempty family of sequences w=(w_j)_{j>=1} with w_1=w_2=0 and 0<=w_j<=1. Assume uniformly summable harmonic deficits:

    lim_{J->infinity} sup_{w in W} sum_{j>J} (1-w_j)/j = 0.

Write D_{n,w}(t) for the ordinary descent enumerator of permutations of [n], with weight equal to the product of w_|C| over their cycles C. Put P_{n,w}=D_{n,w}/t. There exists N(W) such that for n>=N(W) and all w,w' in W:

1. P_{n,w} has degree n-3, positive leading coefficient and n-3 simple negative roots. It strictly interlaces the Eulerian polynomial A_{n-1}, which has degree n-2.
2. P_{n,w} strictly interlaces P_{n+1,w'}, which has degree n-2.
3. Both assertions remain true for arbitrary nonzero nonnegative finite mixtures of the indicated rows.

In particular, this covers every fixed finite collection of forbidden cycle lengths including 1 and 2, all continuous weights on any fixed finite range of lengths, and infinite forbidden sets B containing 1 and 2 with sum_{j in B} 1/j finite (e.g. 1, 2 and the higher powers of 2). For any fixed sequence satisfying the deficit hypothesis take W={w}. No claim is made for nonsummable deficits, nor for a bound uniform over unrestricted W. Given computable uniform tail bounds, the proof yields an effective threshold; for a fixed finite range of weights it gives an effective N depending only on that range.

## 1. Weighted alphabet and uniform coefficient control

Use the primitive-necklace polynomial M_j(q)=sum_{d|j} mu(d)q^{j/d}/j. The same necklace identity as in the main manuscript applies cycle by cycle, giving

    f_{n,w}(q)=[z^n] product_{j>=1}(1-w_j z^j)^(-M_j(q)),
    D_{n,w}(t)/(1-t)^{n+1}=sum_{q>=1} f_{n,w}(q)t^{q-1}.

Each necklace factor records a multiset of cycles of that length, with its weight. The polynomial f has degree at most n. The identity product_j (1-z^j)^(-M_j(q))=(1-qz)^(-1) follows from the divisor-sum formula for M_j. Substitute s=1/q, y=qz and write R_{n,w}(s)=s^n f_{n,w}(1/s), p_{n,w}=R_{n,w}(0). Then

    sum_{n>=0} R_{n,w}(s)y^n = (1-y)^(-1) Phi_w(y,s),
    Phi_w = exp L_w,
    L_w = sum_{j>=1,b>=1,d|j}
          (w_j^b-1) mu(d) y^{jb} s^{jb-j/d}/(jb).

Work in the absolutely summable double-series algebra with norm sum_{i,h} |c_{i,h}| r^h at r=9/10 (the y radius is 1). The terms b=d=1 contribute sum_j (w_j-1)y^j/j, with uniformly bounded norm and uniformly vanishing tails by hypothesis. All other terms have a uniformly summable absolute majorant: for b=1,d>1 use exponent >=j/2 and at most j divisors; for b>=2 use exponent >=j(b-1), at most j divisors and the geometric sum. Thus the family L_w is bounded and uniformly approximable in this norm by polynomials of bounded y degree. Exponentiating preserves these properties: use the norm bound on the exponential series to discard large powers, and uniformly approximate the finitely many remaining powers by polynomial products. In particular Phi_w is uniformly approximable by polynomials of bounded y degree (no dependence on w in the degree bound).

As R_{n,w} is the sum of the first n+1 y coefficients of Phi_w, we obtain uniform convergence R_{n,w}(s)->Phi_w(1,s) in the absolute coefficient norm at r. Its constant coefficient converges uniformly to

    p_inf(w)=exp(-sum_j (1-w_j)/j)>0,

which is uniformly bounded away from zero. Therefore for all sufficiently large n, p_{n,w}>0 and the normalized U_{n,w}=R_{n,w}/p_{n,w} converge uniformly in that norm to U_inf,w=Phi_w(1,s)/Phi_w(1,0). In particular all their coefficient masses at v=4/5 are uniformly bounded by a constant C(W), and both the values and first derivatives converge uniformly on |s|<=1/2. There is no coefficient of s^1: in the original weighted log product the only non-leading terms come from j>=3, with loss at least 2. Hence U_{n,w}(s)=1+sum_{d>=2} c_{n,w,d}s^d.

The reciprocal transform f^*_{n,w}(q)=(-1)^n f_{n,w}(-q) corresponds to reversing D with degree n-1 (binomial reciprocity), so that the same normalized assertions hold with s replaced by -s. Because identity and decreasing permutations have only cycles of lengths 1 and 2, both f(1) and f^*(1) are zero. Consequently D is divisible by t and has degree at most n-2. The positivity at q=2 of f and f^* for sufficiently large n, proved below, gives positive constant and leading coefficients of P and degree exactly n-3.

## 2. Universal limit derivative estimate

Let E_w(s)=log U_inf,w(s), defined by the convergent log series. In the unrestricted alphabet product all nonleading terms cancel as formal double series; their sum at y=1 is absolutely convergent at |s|<=r. Since w_1=w_2=0 we may write

    E_w(s)=sum_{j>=3,b>=1,d|j,(b,d)!=(1,1)}
           mu(d) w_j^b s^{jb-j/d}/(jb).

This same representation for E_{w'}-E_w has w_j^b replaced by w'_j^b-w_j^b, whose absolute value is at most 1. Every power is at least 2. For E equal to either log or log difference, the following bound is therefore universal, for |s|<=1/2:

    |s E'(s)| <= D(2|s|)^2,
    |E(s)| <= (D/2)(2|s|)^2,      D=91/100.

Indeed, at |s|=1/2 the derivative is bounded by the sum over j>=3 of

    sum_{d|j,d>1} |mu(d)|(1-1/d) 2^{-j+j/d}
      + sum_{d|j}|mu(d)| 2^{-2j+j/d}/(1-2^{-j}).

For j>=31, the first sum is at most j 2^{-ceil(j/2)}, the second at most 2j 2^{-j}. Summing the two tails gives at most 136/2^16+128/2^31. The accompanying rational checker verifies that the exact finite sum for 3<=j<=30 plus this tail is strictly below D. Scaling each monomial by (2|s|)^2 and dividing its derivative contribution by its exponent proves the two bounds.

For real q>=2 and sign sigma=+1 or -1, the limiting U_inf,w(sigma/q) are positive. The functions h_inf(q)=q exp(E(sigma/q)) have derivative exp(E)(1-s E') with s=sigma/q. The exact strict scalar estimates in the checker give 3/5<U_inf,w<8/5, and 1/25<h_inf'<4. For q>=10 the tighter strict bounds are 19/20<U_inf,w<21/20 and 9/10<h_inf'<11/10. Uniform coefficient-norm convergence and convergence of the derivatives on |s|<=1/2, plus uniform positivity, transfer these estimates, allowing a slightly wider value interval in the first case, to all sufficiently large rows:

    11/20 <= U_{n,w}(sigma/q) <= 17/10  (q>=2),
    19/20 <= U_{n,w}(sigma/q) <= 21/20  (q>=10).

For h(q)=q, q U_{n,w}(sigma/q), or q U_{n+1,w'}(sigma/q)/U_{n,w}(sigma/q), all adjacent increments with q>=2 are in [1/25,4], and those with q>=10 in [9/10,11/10]. To see uniform derivative convergence for the quotient, differentiate it in s using the uniform lower bound on its denominator and note that d(qV(sigma/q))/dq=V-sV'. For the Eulerian comparison define h(1)=0 for the weighted numerator and h(1)=1 for h=q. Its first increment is also in [1/25,4] by the value bound at 2. The asserted positivity at q=2 and the degree conclusions of section 1 now hold.

## 3. Uniform central-region comparison

We detail the reduction to the pole estimates of the main manuscript; all constants here are independent of w. Let the base index m be n-1 for comparison with A_{n-1}, or n for comparison of P_{n,w} with P_{n+1,w'}. For t=-exp(-x) on -1<=t<0, put N=m+1, rho=(x^2+pi^2)^(1/2), c=x/rho, s=pi/rho (this s is distinct from the reciprocal alphabet variable of sections 1-2), z_l=(c+i*l*s)^(-1), and V_j=Re sum_{l>=1 odd} z_l^j. The alternating power sum satisfies

    S_h(x)=sum_{q>=1} (-1)^q q^h exp(-qx)
          =2 h! rho^(-h-1) V_{h+1}.

At x=0 use the Abel limit. In the central region 0<=x<=2.5 sqrt(m), rho<=2.52 sqrt(N), Ns^2>1.5, and s>1.2/sqrt(N) for m>=128. The elementary Bernoulli and tail estimates from the main manuscript give, with C_j=sum_{l odd} l |z_l|^j,

    C_j<4/3 for j>=N/2,   C_N-1<1/10,
    |V_j-V_N| <= (N-j) sqrt(2) s C_j for N/2<=j<=N,
    |V_j|<m for j>=2.

They follow directly from |z_l|<=1, |1-z_l|<=sqrt(2) l s, and |z_l|^(-2)=1+(l^2-1)s^2. In particular, if |V_N|=o(s) uniformly, then Re z_1^N differs from zero by at most 1/30+o(s), so |Im z_1^N|>9/10 for all large m. The identity z_1=c-is and |z_l-c|<=l s show that V_{N+1} differs from cV_N+s Im z_1^N by at most s(C_N-1). Thus |V_{N+1}|>7s/10 eventually.

Normalize the alternating alphabet sums of degree m or m+1 by their positive leading coefficients times 2h! rho^(-h-1), with h the degree. They have leading term V_{h+1}; the perturbation at loss d is c_d rho^d (h-d)!/h! times V_{h+1-d}. For q times the base alphabet sum the same coefficient control applies (h=m+1). The uniform bound sum |c_d| v^d<=C(W) was proved above. For d<=m/2, the factorial multiplier b_d=(rho/v)^d(h-d)!/h! obeys b_2=O(1/m) and b_{d+1}/b_d<=2/3 for all sufficiently large m; hence sup_{2<=d<=m/2} d b_d=O(1/m). For d>m/2 the geometric mean of the largest d factors of h! is at least h/e, giving b_d<=(e rho/(v h))^d<=(4/5)^d for m>=128. The long tail is bounded by C(W)m(4/5)^(m/2)=o(s). All O and o estimates are uniform.

At an Eulerian base root V_N=0. At a weighted base root, its normalized alternating alphabet sum is zero. Splitting short and long losses, telescope the short V_{N-d} against V_N. The preceding bounds yield

    |V_N| <= O(C(W)/m)|V_N| + O(C(W)/m)s + o(s),

so |V_N|=o(s) uniformly. Both degree-(m+1) sums under comparison (the next weighted alphabet and q times the base alphabet) therefore have the common sign of V_{N+1}: the short perturbation is o(s) by telescoping against V_N, and the long one is o(s). This proves the needed sign comparison for all sufficiently large m in the central region. There is no real-rootedness assumption on the next row.

## 4. Exterior comparison with arbitrary weights

For x>=2.5 sqrt(m), use W_q=q^m exp(-xq) on q>=1 (Eulerian base) or q>=2 (weighted base). At a base root, sum_q (-1)^q W_q u(q)=0, with u=1 or U_{m,w}(sigma/q)>0. The sign comparison is between two weighted sums with multiplier h=q and h=q U_{m+1,w'}(sigma/q) (Eulerian base), or h=q and h=q U_{m+1,w'}(sigma/q)/U_{m,w}(sigma/q) (weighted base). The choices at q=1 in the Eulerian case were given above. The bounds on u and adjacent increments of h hold uniformly for both signs.

Choose a mode a of W_q and let b be a largest-weight available neighbor of a. Put W=W_a. For m>=128, a<=1+(2/5)sqrt(m)<=sqrt(m)/2 (if a is the first allowed index this is immediate; otherwise use W_a>=W_{a-1}). The other neighbor, if present, has weight <=W/7 since the product of the two neighboring weights is W^2 (1-a^(-2))^m. Beyond either immediate neighbor the ratios of successive outward weights are at most 1/50: compare the ratios to the mode-adjacent ratio to obtain exp(-m/(a+1)^2) to the right and exp(-m/(a-1)^2) to the left; if a+1>sqrt(m)/2 use exp(m/(a+1)-x)<=exp(-sqrt(m)/2). Ratios only decrease outward. If a<=10 and m>=3200, the other-neighbor weight and both outward ratios are instead at most 1/10000, by m/(2a^2)>=16 and m/(a+1)^2>16.

Subtract h(b) from every multiplier, which changes neither signed sum at a base root. Multiply by (-1)^a sgn(a-b). The term at a is positive, the b term zero. For a<=10 the main term is at least (11/20)(1/25)W. For r=1/10000 the magnitude of all other terms is bounded by

    (17/10)*4*W [ 2r + 2(r/(1-r)^2+2r/(1-r)) ],

using the distance from b and summing a geometric tail on both sides. The checker verifies this is smaller than the main term.

For a>=11 both neighbors have index >=10, so the main term is at least (19/20)(9/10)W and the adverse other-neighbor term is at most (21/20)(11/10)(2/7)W. We need only count tails of adverse sign. If b=a+1, the adverse left-tail indices have distance j odd, j>=3, from a and distance j+1 from b; the adverse right-tail indices have j even, j>=2, and distance j-1 from b. The case b=a-1 is symmetric. For r=1/50 the sum of these distance-weighted tails divided by W is at most

    L_bad = r(1+r^2)/(1-r^2)^2 + r^2(4-2r^2)/(1-r^2)^2
          = 2648/122451.

Their adverse contribution is at most (17/10)*4*L_bad*W. The exact checker proves

    (19/20)(9/10) > (21/20)(11/10)(2/7) + (17/10)*4*L_bad.

Thus in all cases the oriented sum is strictly positive, and both multipliers give the same sign. The result applies on the exterior region uniformly in w,w' and sigma.

## 5. Conclusion, mixtures, and effectiveness

The Eulerian polynomial A_{n-1} has n-2 simple negative roots. At any such root, its alternating power sum vanishes. The central and exterior comparisons above show that the weighted numerator and the derivative power sum have the same strict sign. The identity relating alphabet sums to the polynomials gives P_{n,w}(xi) A'_{n-1}(xi)>0 (the division by negative t changes the sign); apply the reciprocal transform for xi<-1. This gives one distinct root of P in each successive Eulerian root interval. The degree n-3 proves simplicity and strict interlacing, without using any weighted real-rootedness theorem. The same signs at the Eulerian roots work for all nonzero nonnegative mixtures of P.

Now use a root xi of P_{n,w}, whose simplicity and negativity we just proved. The analogous derivative sign test is P_{n+1,w'}(xi) P'_{n,w}(xi)<0: the alphabet sum of the next row has the same sign as the derivative alphabet moment by sections 3-4, and differentiating t=-exp(-x) introduces the opposite sign. The reciprocal polynomial identities give the same test for xi<-1. Positive leading and constant terms supply the two exterior intervals, and the degree gives exactly one simple root in each interval. This proves strict consecutive interlacing uniformly in w,w'.

For finite mixtures, take the finitely many rows appearing at the two sizes. Let the ordered roots of a larger row be a_i and those of a smaller row be b_i. The pairwise strict cross-interlacing already proved implies max a_i < min b_i <= max b_i < min a_{i+1}, with extrema over the relevant rows. Choose separators between these successive rank envelopes. All rows of a given degree have identical signs at their corresponding separators by positive leading coefficients, hence their nonzero nonnegative mixtures have exactly one simple root in each rank interval. These intervals alternate between the two sizes and prove strict cross-interlacing of mixtures. No compactness or infinite mixture claim is required.

All estimates above admit a constructive threshold from a uniform bound and approximation rate for the log-series norms. In particular for w_j=1 beyond a fixed M, the finite modified log product converges uniformly on |s|<=9/10, |y|<=21/20, giving exponential coefficient tails and explicit bounds in terms of M alone. For arbitrary summably deficient weights with no supplied effective uniform tail rate, the theorem is existential. The rational checker verifies the universal derivative majorant and the strict exterior margins, not the whole analytic argument. Independent review and external priority clearance remain pending.
