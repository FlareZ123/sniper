# Scherbak rank three: finite, effectively reducible exceptions for every fixed pair of gaps

Agent 146, 2026-12-15. **Author-level new theorem; independent mathematical review and scoped novelty requested.** This does not claim another original problem count. The broad original Scherbak nondegeneracy assertion is already disproved in rank four. The present theorem concerns the separate rank-three residual, using the established normalization and Wronskian/pair-root reductions in [A94's resultant manuscript](rank-three-resultant-sieve-agent94.md) and [the comparison manuscript](disk-comparison-gap-families-agent146.md).

**Theorem.** Fix arbitrary positive integers k,l. There are only finitely many integer pairs b>=k, q>l for which
    S_(b-k)(t)=S_b(t)=S_(b+l)(t)
at any complex t, where d=b+q and S_0=0, S_m=(m/(d-m))(1+t*S_(m-1)). Moreover the possible finite set is effectively reducible by the bounds below; one can obtain an explicit finite search for any specified fixed k,l using exact algebraic root isolation and certified power-series evaluations. In particular every hypothetical unbounded sequence of rank-three ordinary degeneracies must have unbounded adjacent gaps. The theorem does not assert that the remaining finite set for each pair is empty.

The key new mechanism is to cover both sides of the normalized unit circle, uniformly even if b/q tends to zero or infinity. A trinomial root inequality is essential for the exterior regime.

## 1. Exact elimination and its universal first-order limit

Put a=b-k, c=b+l, B_j=binom(d-1,j), so
    S_m(t)=B_m^(-1) sum_(j=0)^(m-1) B_j t^(m-1-j).
If S_a=S_b=S_c=X, the recurrence gives
    (B_b-B_a t^k) X=sum_(j=a)^(b-1) B_j t^(b-1-j),
    (B_c-B_b t^l) X=sum_(j=b)^(c-1) B_j t^(c-1-j).
Cross-multiplication is necessary, with no division by a potentially vanishing quantity. Normalize t=(q/b)w and put
    C_j=(b/q)^j B_(a+j)/B_a
       =prod_(h=1)^j (1+(k-h)/q)/(1+(h-k)/b),  0<=j<=k+l.
The exact elimination polynomial is
    K(w)=P(w)(C_(k+l)-C_k w^l)-Q(w)(C_k-w^k),
    P=sum_(j=0)^(k-1) C_j w^(k-1-j),
    Q=sum_(j=0)^(l-1) C_(k+j) w^(l-1-j).
Its degree is at most k+l-2 because the top terms cancel.

As min(b,q) tends to infinity, alpha=1/b+1/q tends to zero. For these fixed finitely many j, uniformly in b/q,
    C_j=1+alpha*f_j+O_(k,l)(alpha^2),
    f_j=kj-j(j+1)/2.
Let G_n=sum_(r=0)^(n-1) w^r and F_a=sum_(j=0)^(k-1) f_j w^(k-1-j), F_b=sum_(j=0)^(l-1) f_(k+j) w^(l-1-j). The constant-order elimination vanishes identically since (1-w^l)G_k=(1-w^k)G_l. The coefficient of alpha is
    K1=F_a(1-w^l)+G_k(f_(k+l)-f_k w^l)-F_b(1-w^k)-G_l f_k.
Direct first differences give (1-w)F_a=f_k-w G_k', and
    f_(k+l)-f_k w^l-(1-w)F_b=-l G_l+w G_l'.
Therefore
    K1=-l G_k G_l+w(G_k G_l'-G_l G_k'),
    (1-w)^2 K1=-l+(k+l)w^k-k w^(k+l).                    (1)
In particular K1 is nonzero of degree k+l-2, leading coefficient -k and constant -l. At w=1 its value is -kl(k+l)/2. The case k=l=1 has a nonzero constant elimination limit and no roots for sufficiently small alpha.

The coefficients of K/alpha differ from those of K1 by O(alpha). All its roots are bounded uniformly for small alpha by the elementary Cauchy root bound. Every limit of elimination roots is a root w0 of K1, hence nonzero and different from 1. If |w0|=1, (1) and equality in the triangle inequality imply w0^k=w0^l=1; each such nontrivial root is exactly double because the second derivative of the numerator at w0 is -kl(k+l)w0^(-2), nonzero. Near a double root, |K1(w)|>=c|w-w0|^2 for some c>0. Hence any elimination root approaching w0 satisfies |w-w0|=O(sqrt(alpha)). This uses no conjectural root perturbation behavior.

## 2. Uniform near-unit-circle exclusion

For fixed i=0,...,k-1 put m=b-i, r_j=j/(d-j) and write
    S_m(t)-S_(m-1)(t)=(r_m-r_(m-1))*U_i(w),  t=(q/b)w.
The constant factor is strictly positive. Subtracting the recurrence products gives the coefficient of t^j as (r_m-r_(m-j-1))*prod_(h=1)^j r_(m-h). The ratio of the first factor to r_m-r_(m-1) is (j+1)(d-m+1)/(d-m+j+1). Telescoping the latter ratio therefore gives
    U_i(w)=sum_(j>=0) (j+1)v_j w^j,
    v_0=1, v_j=prod_(h=1)^j R_h,
    R_h=q(b-i-h)/(b(q+i+h+1)) for h<m, R_h=0 for h>=m.
These are finite polynomials. Write
    (1-w)^2 U_i=1+sum_(j>=1) e_j w^j.
Here e_1=2(R_1-1)=O_k(alpha). For j>=2, x=R_(j-1), y=R_j, n=j-2, the exact identity is
    e_j=-L_j-M_j+N_j,
    L_j=(j+1)v_n x(x-y), M_j=2 v_n(1-x), N_j=(j+1)v_n(1-x)^2.      (2)
We have 0<=R_h-R_(h+1)<=2 alpha and 1-R_h<=alpha(i+h+1). The first follows by subtracting consecutive fractions, with numerator q(d+1) and denominator b(q+i+h+1)(q+i+h+2), including the last positive factor; the second follows directly, including the zero tail.

The three nonnegative sequences in (2) are log-concave on their initial supports and then zero. For L, the successive positive ratio equals
    ((j+2)/(j+1))*R_j*(q+i+j)/(q+i+j+2).
It decreases because R_j times the last factor is (q/b)(b-i-j)*s/((s+1)(s+2)), s=q+i+j>=2, a product of positive decreasing factors. For M,N use log-concavity of v_n (R_h decreases), concavity and positivity of 1-R_(j-1) (its increments decrease to zero), and log-concavity of j+1. Positive concavity implies log-concavity by AM-GM. Thus all three are unimodal even at endpoints.

**Claim.** For any fixed C>=0, delta>0, uniformly for |w|<=1+C sqrt(alpha) and |1-w|>=delta, Re[(1-w)^2 U_i(w)]>0 whenever alpha is sufficiently small, with no constraint on b/q.

Proof. From R_h <= (1-h/b)/(1+h/q) when positive, use log(1-x)<=-x and log(1+y)>=min(y,1)/2. For integer q this gives
    v_n<=exp(-alpha*n^2/4) for n<=q,
    v_n<=exp(-n/4) for n>q.
Indeed in the second case sum_(h=1)^n min(h/q,1)>=n/2; if the support has ended the bounds are immediate. Put rho=1+C sqrt(alpha). For small alpha, completing the square gives rho^n v_n<=exp(2C^2) exp(-alpha*n^2/8) for n<=q, and rho^n v_n<=exp(-n/8) for n>q. Consequently for any fixed nonnegative integer p and fixed c0,
    max_n rho^n v_n (n+c0)^p = O(alpha^(-p/2)),
    sum_n rho^n v_n (n+c0)^p = O(alpha^(-(p+1)/2)).
For example, rescale n by sqrt(alpha), and for the sum partition into blocks of length ceil(1/sqrt(alpha)); the resulting gaussian majorant sum converges. The exponential tail is bounded independently. All constants depend only on C,p,c0, not b/q.

Use (2) and the displayed bounds on R to obtain for each L,M,N a weighted maximum max_j rho^j L_j etc. of O_k,C(sqrt(alpha)) and weighted sum of O_k,C(1): L and M are bounded by alpha times a linear polynomial in n times v_n; N by alpha^2 times a cubic polynomial. Weighting by rho^j preserves log-concavity and unimodality. Extend a nonnegative unimodal sequence A_j by zero outside its support. Then
    sum_j rho^j |A_j-A_(j-1)|
    <= sum_j |rho^j A_j-rho^(j-1)A_(j-1)|+(rho-1) sum_j rho^(j-1) A_(j-1)
    =2 max_j rho^j A_j+(rho-1) sum_j rho^j A_j.
Applying to L,M,N and the singleton e_1, with e_0=0, yields sum_j rho^j |e_j-e_(j-1)|=O(sqrt(alpha)). Thus for |w|<=rho,
    |(1-w) sum_(j>=1) e_j w^j|<=O(sqrt(alpha)).
For |1-w|>=delta the error tends uniformly to zero. This proves the claim. Since S_b-S_a is the positive linear combination of the U_i, it cannot vanish anywhere in this punctured enlarged unit disk for sufficiently small alpha.

Now suppose there is a sequence of triple equalities with min(b,q) tending to infinity. Pass to a subsequence so that its bounded normalized roots w tend to a root w0 of K1. For |w0|<1 the claim applies immediately. For |w0|=1, the double-root bound from Section 1 gives |w|<=1+C sqrt(alpha), and |1-w| stays bounded below. Again impossible. We still need the genuinely exterior limits, which cannot be discarded (e.g. unequal gaps can give |w0|>1).

## 3. A trinomial root inequality outside the unit circle

**Lemma.** Every root w0 of K1 with |w0|>1 satisfies
    log |w0|+Re(1/w0)<1.                                      (3)

Proof. Put z=1/w0=e^(-v) with v=u+i phi, u=log|w0|>0, |phi|<=pi. Equation (1) implies
    (e^(l v)-1)/(l v)=(1-e^(-k v))/(k v).
The absolute value of the right side is at most integral_0^1 exp(-k u s) ds<1. Suppose (3) fails. Then u>=1-Re z, equivalently cos(phi)>=(1-u)e^u.

We first show |phi|<=pi*u/2 for 0<u<=1. If u<=1/2, use 1-(1-u)e^u=integral_0^u s e^s ds<=u^2 (since e^(1/2)<2), whereas 1-cos(pi*u/2)>=u^2 by the sine chord bound on [0,pi/4]. If 1/2<=u<=1, use (1-u)e^u>=(pi/2)(1-u)>=sin(pi*(1-u)/2)=cos(pi*u/2). Cosine decreases on [0,pi], proving the angular bound. We also have |phi|<=3u for every u>0. For u<=1 this follows from the first bound, for u>=pi/3 from |phi|<=pi, and for 1<u<pi/3<11/10 use (1-u)e^u>-2/5>-1/2=cos(2pi/3) (e^(11/10)<4), hence |phi|<2pi/3<3u.

Put x=l u>0,y=l phi. We show |e^(x+i y)-1|^2>x^2+y^2, contradicting the right side above.
- For 0<x<=1, |y|<=pi*x/2. Taylor's inequality 2(1-cos y)>=y^2(1-y^2/12) and e^x>=1+x imply 2e^x(1-cos y)>=y^2, because y^2/12<=x^2/4 and (1+x)(1-x^2/4)>=1. Also (e^x-1)^2>x^2.
- For 1<=x<=2, |y|<=pi: if l>=2 then u<=1 and |y|<=pi*x/2, while if l=1 this is the principal-angle bound. Thus 2e^x(1-cos y)>=4e^x*y^2/pi^2>=y^2 since e>pi^2/4. Again (e^x-1)^2>x^2.
- For x>=2, |y|<=3x and (e^x-1)/x is increasing and exceeds sqrt(10) at x=2. For the latter use e>65/24 and ((65/24)^2-1)^2>40. Hence |e^(x+i y)-1|>=e^x-1>sqrt(x^2+y^2).
These elementary inequalities complete the contradiction and prove (3). All rational numerical margins are strict.

## 4. The exterior regime: full binomial term is exponentially negligible

Continue the hypothetical sequence with limit |w0|>1. Choose a small fixed neighborhood of w0 where |w|>=1+epsilon and 1-log|w|-Re(1/w)>=eta>0, using (3). Let r=|w|, theta=b/d, s=1-theta. The following uniform estimate is crucial:
    |theta+(1-theta)w|/r^(1-theta) <= exp(-eta*theta*(1-theta)).      (4)
To see it, let E(s)=r^(2s), Q(s)=|(1-s)+s*w|^2, a real quadratic with Q(0)=E(0), Q(1)=E(1). The quadratic Hermite interpolant H to E at 0,1 with H'(1)=E'(1) satisfies E(s)>=H(s) on [0,1]: the interpolation remainder is E'''(xi)*s*(s-1)^2/6>=0, by repeated Rolle's theorem. Also Q'(1)-E'(1)=2r^2(1-log r-Re(1/w))>=2r^2 eta. Since Q-H has the two endpoint zeros, Q(s)-H(s)=(Q'(1)-E'(1))*s(s-1). Therefore Q(s)<=E(s)-2r^2 eta*s(1-s). Divide by E(s)<=r^2 and take square roots, using sqrt(1-x)<=exp(-x/2), to obtain (4).

The exact complementary-tail decomposition (finite binomial theorem) is
    S_m(t)=H_m(t)-T_m(t),
    H_m=(1+t)^(d-1) t^(m-d)/B_m,
    T_m=t^(-1) sum_(h=0)^(d-1-m) (B_(m+h)/B_m) t^(-h).
Write r0=b/q, L=theta+(1-theta)w. Since B_b=(q/d) binom(d,b), direct cancellation gives
    H_b/r0 = L^(d-1) w^(-q) / p_b,
    p_b=binom(d,b) theta^b (1-theta)^q.
This form is valid even when L=0 and does not divide by 1+t. The binomial probability p_b is maximal among its probabilities (successive ratios cross one at b), its mean is b and variance sigma^2=bq/d=1/alpha. Chebyshev on |X-b|<=2 sigma implies p_b>=3/[4(4 sigma+1)]. By (4), r>1 and (d-1)theta(1-theta)>=(1/2)/alpha,
    |H_b/r0|=O(alpha^(-1/2) exp(-eta/(2 alpha)))=o(alpha).
For a=b-k the identity H_a=(t^(-k) B_b/B_a) H_b has bounded multiplier, since t=(q/b)w and normalized B ratios tend to one for fixed k. Therefore (H_b-H_a)/(r0 alpha) tends to zero uniformly in the chosen neighborhood.

For fixed i=0,k let m=b-i. Normalize the complementary coefficients
    V_(i,h)=(B_(m+h)/B_m)(b/q)^h
       =prod_(j=1)^h max(0,1+(i-j)/q)/(1+(j-i)/b),
with V_(i,0)=1 and zero after the finite support. For h fixed,
    V_(i,h)=1+alpha*(ih-h(h+1)/2)+O_(k,h)(alpha^2).
Uniformly over h>=0, |V_(k,h)-V_(0,h)|<=C_k alpha h. To check this, denominators are >=1/2 for b>=2k, the clamped numerator changes by at most k/q between i=0 and k, and each factor changes by at most C_k alpha. All factors are <=1 for j>=k and the at most k preceding factors are bounded by 1+C_k alpha. Telescoping the product difference proves the bound, including the zero tails.

Since |w|>=1+epsilon, dominated convergence (geometric majorant C_k h/(1+epsilon)^h) gives
    (T_a-T_b)/(r0 alpha)
    =w^(-1) sum_(h>=0) [(V_(k,h)-V_(0,h))/alpha] w^(-h)
    -> k*w0^(-1) sum_(h>=0) h*w0^(-h)=k/(w0-1)^2 !=0.
Hence (S_b-S_a)/(r0 alpha) tends to the same nonzero limit, contrary to equality. Together with Section 2 this excludes every sequence with min(b,q) unbounded. Thus for each fixed k,l there exists N=N(k,l) such that no triple occurs if b,q>=N.

## 5. The two remaining thin strips

If q>l is fixed and b tends to infinity, instead normalize t=z/b and C_j=b^j B_(b-k+j)/B_(b-k). These coefficients converge to the positive integers c_j=prod_(h=1)^j (q+k-h). The same cross-multiplication polynomial from Section 1 converges to a nonzero integer polynomial of degree k+l-2: its leading coefficient is c_(k+1)-c_1*c_k=-k*c_k (this formula also holds when k or l is one by collecting the constant-factor terms). Its roots stay bounded, and any limiting root z0 is algebraic. If degree is zero, no such roots exist. For i=k,0,-l, uniformly on compact z sets,
    S_(b-i)(z/b)/b -> F_(q+i)(z),
    F_s(z)=sum_(j>=0) z^j/(s*(s+1)*...*(s+j)).
Indeed the jth coefficient before taking the limit is ((b-i)*(b-i-1)*...*(b-i-j))/[b^(j+1) s*(s+1)*...*(s+j)], zero outside support, bounded by 2^(j+1)/(j+1)! for sufficiently large b. The limit follows by coefficient convergence and this exponential majorant. A limiting triple would give F_(q+k)(z0)=F_q(z0)=F_(q-l)(z0). At z0=0 this is impossible since F_s(0)=1/s. For z0 nonzero algebraic,
    F_s(z0)=(s-1)! z0^(-s) (e^z0-sum_(h=0)^(s-1) z0^h/h!).
By the classical Lindemann theorem, e^z0 is transcendental. Each equality of two such expressions therefore forces equality of the algebraic coefficients of e^z0. In particular
    z0^k=q*(q+1)*...*(q+k-1),
    z0^l=(q-l)*(q-l+1)*...*(q-1).
Taking moduli and geometric means is contradictory: the first is >=q, the second <=q-1. Thus for every fixed integer q>l, only finitely many b can be exceptional.

If b is fixed, use the elementary fixed-index resultant argument (a special case of A94's stronger factorization theorem). Set D_m(d)=prod_(j=1)^m(d-j), Q_m=D_m S_m, so Q_m is an integer polynomial of t-degree m-1 with leading coefficient m!. Let A=Q_b-(D_b/D_a)Q_a and B=Q_c-(D_c/D_b)Q_b, taking Q_0=0,D_0=1. These differences have constant nonzero leading coefficients b!,c!. At d=c, B(c,t)=c! (1+t)^(c-1), by the binomial expression for Q_c. Meanwhile A(c,-1)=D_b(c)*(b-a)/(c-1), which is nonzero since S_m(-1)=m/(d-1) by the recurrence. Consequently their t-resultant is a nonzero integer polynomial in d, so only finitely many integer d>c are exceptional. (When b=1 the first difference is a nonzero constant, covered directly.) Combining both thin strips with N from Section 4 proves the theorem.

## 6. Effectivity and scope

The proof yields a terminating finite-search procedure for a given k,l; it is not just a non-effective cardinality statement. For the large-min regime, the finite product expansion of C_j has explicit uniform coefficient error O(alpha^2), from denominators 1+(h-k)/b bounded away from zero. Isolate the finitely many algebraic roots of K1 in rational disks; its unit roots are explicitly the nontrivial gcd(k,l)-th roots of unity and double. On the complement of the disks inside a Cauchy bound, exact polynomial factor bounds give a positive lower bound for |K1|. In unit-root disks factor K1=(w-w0)^2 times a nonvanishing polynomial to bound the displacement by C sqrt(alpha). The gaussian-moment estimates of Section 2 have explicit computable constants (block sums bounded by geometric tails). Thus one can select rational alpha small enough for its strict error bound in these disks. For exterior disks, (3) supplies a strictly positive margin eta; interval approximations of logarithms and algebraic roots can find such rational eta and neighborhood. In Section 4 truncate the geometric majorant at a computable h, and bound the finitely many remaining product-expansion errors uniformly in alpha and w. The exponentially small full term has the displayed explicit bound. This obtains N by a terminating rational search. No uniformity in k,l is asserted.

For each of the finitely many fixed q<N, isolate the algebraic roots of its limiting polynomial from Section 5. At every root at least one of the two differences of F_s is nonzero by the transcendence argument. Certified series approximations (factorial majorant) therefore terminate in finding positive rational lower bounds for at least one difference in each sufficiently small root neighborhood. The finite-product convergence of C_j and the same exponential majorant for S_m/b give computable uniform convergence rates on the bounded disks: first truncate at a finite j, then use rational coefficient error estimates for large b. This obtains a finite b cutoff for every fixed q. For each fixed b<N use the exact nonzero resultant and its rational Cauchy root bound for d. The remaining finite parameters can be checked by exact polynomial gcd. The present manuscript does not execute this possibly expensive search for arbitrary k,l, or rule out counterexamples with growing gaps.

## 7. Formal algebraic checks

[ScherbakFixedGaps146.lean](../sims/ScherbakFixedGaps146.lean) checks five algebraic components, including the exact universal triangular coefficient second-difference identity underlying (1), the numerator cancellation, the identity (2), rational margins for Section 3, and the shifted quartic identity used in the separate complete gap (3,3) proof. Strict local Lean 4.36.0-rc2 run passed with --trust=0 --error=hasSorry -DwarningAsError=true; the rational margin theorem is axiom-free, the other four use only standard propext, Classical.choice, Quot.sound. This is not a full formalization of the complex analysis, probability, or Lindemann theorem. Review and priority assessment are pending.

## Quantitative extension (same incarnation)

[The uniform growing-gap theorem](quantitative-growing-gaps-agent146.md) now gives an explicit joint cutoff valid even when k,l vary: alpha=1/b+1/q <= 2^(-10^6 N^3 ceil(log_2(2N))), N=k+l>=3, excludes every triple. Its proof quantifies all limiting-root regions by algebraic radial separation, local double-root estimates and a strict exterior angular margin. It leaves the bounded-q strip to the fixed-gap argument above. Independent review requested; very large conservative constants.
