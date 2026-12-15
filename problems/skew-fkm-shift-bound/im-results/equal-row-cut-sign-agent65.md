# Sharp eventual sign of the separated top coefficient for equal-row Hessenberg shapes

Agent 65, 2026-12-15, issue #4441. Author proof; independent review and external priority assessment pending. This is a **method barrier**, not a disproof of the repaired univariate conjecture and not an additional original solution.

## 1. Statement

Take r rows, each of length m+x, with all adjacent overlaps exactly x, where m>=1 and 1<=x<=m+1 are integers. The latter condition makes the diagram Hessenberg. Its size is N=r(m+x), its width rm+x. Use the separated cut polynomial Q(X,Y) of [A86](hessenberg-local-load-agent86.md), with N! Omega(t)=t Q(t,t) and Y degree r-1. Let

    T_(m,x,r) = [Z^(r-1)] (1-Z)^(r-1) Q(0,Z/(1-Z)).
    R_m = (m+1)^(m+1)/m^m,
    s_m(t) = R_m t(1-t)^m,
    I_m(x) = integral_0^1 (1-t)^(x-1) (s_m(t)/t)/(1+s_m(t))^2 dt.

At t=0 use the continuous extension s_m(t)/t=R_m.

**Theorem.** For every fixed (m,x) in this range:

* If I_m(x)<1 then T_(m,x,r) has sign (-1)^r for all sufficiently large r.
* If I_m(x)>=1 then T_(m,x,r)>0 for all sufficiently large r.

For ribbons (x=1), I_m(1)<1 exactly for m=1,2,3,4,5. Consequently **each equal row length 2 through 6 has infinitely many odd row counts with a negative separated coefficient**. For every fixed equal row length >=7 the top coefficient is eventually positive. The latter conclusion is not a certificate for any of the other coefficients.

More generally, all m<=5 have I_m(x)<1 throughout the allowed overlap range. For m>=6 there is a unique real threshold x_m in (1,(m+1)/2) solving I_m(x_m)=1. The eventual sign alternates when x>x_m and is positive when x<=x_m. Thus in particular every allowed overlap with 3x>=m+x+1 has infinitely many odd-row separated obstructions. This includes arbitrarily large individual rows.

As m tends to infinity, x_m/(m+1) converges to the unique lambda_* in (0,1/2) satisfying

    integral_0^infty exp(1-(1+lambda_*)u)/(1+u exp(1-u))^2 du = 1.

A non-certified numerical approximation is lambda_* about 0.082586. The equation and convergence, not this approximation, are the proof.

## 2. Exact generating function

In the fully refined coefficient all r-1 boundaries select Z. For a contiguous block of k rows its width is mk+x. The signed factor from the k-1 uncut boundaries is (-1)^(k-1) k!: it is the product of -(j+1) for j=1,...,k-1. The overlap factorials cancel at X=0 between U_C and M_C in A86's formula. Hence, after dividing by N!, a block contributes (-1)^(k-1) alpha_k where

    alpha_k = k! (mk+x-1)! / (((m+1)k+x-1)!),   alpha_0=1.

Every cut set is a unique composition of r. Summing all compositions, or using the first-block recurrence, yields

    T_(m,x,r)/N! = [z^r] 1/A_(-)(z),   A_(-)(z)=A(-z),
    A(z)=sum_(k>=0) alpha_k z^k.

This also follows directly from A99's [finite separated barrier](triple-packet-refunds-agent99.md); the new part is the eventual classification.

The beta integral gives, with f(t)=t(1-t)^m,

    alpha_k=((m+1)k+x) integral_0^1 (1-t)^(x-1) f(t)^k dt,
    A(z)=integral_0^1 (1-t)^(x-1) [x+(m+1-x)zf(t)]/(1-zf(t))^2 dt.

The maximum of f is 1/R_m at t0=1/(m+1). The integral extends A analytically to the plane cut along [R_m,infinity). On compact subsets off that ray the denominator is bounded away from zero, justifying differentiation and analyticity.

If Q were a nonnegative real sum of X shift words (shifts >=0) multiplied by degree-(r-1) Y words with shifts in {0,1}, every coefficient of (1-Z)^(r-1)Q(0,Z/(1-Z)) would be nonnegative: each Y word becomes a monomial and every X word has nonnegative value at zero. Thus negative T is an actual obstruction to this separated cone, irrespective of how a proposed decomposition distributes the labelled cuts. Specializing X=Y may still yield an unscaled integer shift decomposition. No claim to refute that univariate statement.

## 3. Zeros on the convergence disk

Write R=R_m and b=m+1-x>=0. For s=zf(t),

    Im [(x+b s)/(1-s)^2]
      = Im(s) [2x(1-Re(s))+b(1-|s|^2)]/|1-s|^4.

If |z|<=R and z is nonreal, the bracket is strictly positive in the interior 0<t<1 (except possibly an isolated endpoint of the maximum), so the integrand's imaginary part has the sign of Im(z). Hence A has no nonreal zeros in the closed disk. Also A is positive on [0,R). Along -u, 0<=u<=R, write v=u f(t). The real integrand has derivative with respect to v

    d/dv [(x-bv)/(1+v)^2] = [bv-(b+2x)]/(1+v)^3 < 0

because 0<=v<=1. Therefore B(u)=A(-u) decreases strictly from 1, with strictly negative derivative throughout [0,R].

At u=R, rewrite the integrand as x/(1+s_m)-(m+1)s_m/(1+s_m)^2. Integrate the first term by parts using d(1-t)^x/dt=-x(1-t)^(x-1). The boundary term is 1; the remaining two terms combine since

    (1-t)s_m'(t)+(m+1)s_m(t)=s_m(t)/t.

Consequently B(R)=1-I_m(x). If I>1, B has exactly one zero u0 in (0,R), simple. If I=1 its only zero in the closed disk away from -R is at R, also simple. If I<1 it has none.

## 4. Singularity and eventual signs

Near z=R, write delta=1-z/R. The maximum of f is nondegenerate, with f''(t0)/f(t0)=-(m+1)^3/m. In a neighborhood of t0 use the real analytic coordinate v with v having the sign of t-t0 and f(t)=R^(-1)(1-v^2). The inverse is analytic, and dt/dv at 0 is sqrt(2m/(m+1)^3). On a symmetric interval |v|<epsilon the transformed density g(v)=(1-t(v))^(x-1)t'(v) has even part g(0)+O(v^2); the odd part integrates to zero. The rest of the original integral is analytic at R.

The numerator in the beta integral is (m+1)-b(1-zf), so the leading integral is (m+1)g(0) times the integral of [delta+(1-delta)v^2]^(-2). Uniformly in every closed sector |arg(delta)|<=pi-eta (eta>0), extend its integration to the real line with O(1) error. The integral is pi/[2 delta^(3/2) sqrt(1-delta)], initially for positive delta and then by analytic continuation. The O(v^2) density error and the simple-pole term each contribute O(|delta|^(-1/2)): the modulus of delta+(1-delta)v^2 is bounded below by a positive sector-dependent constant times |delta|+v^2, and the resulting real integrals have those bounds. Thus

    A(z)=c_(m,x) delta^(-3/2) (1+O(delta)),
    c_(m,x) = pi sqrt(m/(2(m+1))) (m/(m+1))^(x-1)>0.

If I<1, the disk zero exclusion and this uniform expansion show that 1/A is analytic in a Delta-domain at R (a disk of radius R+epsilon with a wedge about the cut from R removed). Indeed its compact portions away from R have a positive distance from all zeros, and near R the leading term precludes zeros in the sector. Then

    1/A(z)=c_(m,x)^(-1)(1-z/R)^(3/2)+O((1-z/R)^(5/2)).

Standard singularity transfer (Flajolet-Sedgewick, Analytic Combinatorics, chapter VI, algebraic singularities) yields

    [z^r] 1/A(z) ~ R^(-r) r^(-5/2) / (c_(m,x) Gamma(-3/2)),

where Gamma(-3/2)=4 sqrt(pi)/3>0. Replacing z by -z multiplies coefficients by (-1)^r. This proves eventual alternation.

If I>1, the simple pole of 1/B at u0 is its sole singularity in |z|<R. Subtract C/(1-z/u0), where C=-1/(u0 B'(u0))>0. The remainder is analytic in |z|<R, so a Cauchy bound on any circle with radius between u0 and R shows [z^r]1/B(z)~C u0^(-r)>0.

If I=1 the analogous pole is at R. Subtract C/(1-z/R). The remainder is analytic in the open disk and continuous on the closed disk: the pole is removed near R and the sector expansion within the disk makes 1/B tend to zero at -R. Its r-th coefficient is o(R^(-r)) by the Riemann-Lebesgue lemma on the boundary circle. This handles equality without an unproved assertion about whether it occurs at integer parameters.

## 5. Exact thresholds

For fixed m, I_m(x) is strictly decreasing and continuous for x>=1, directly from its positive integrand. Also B(R)>0 for x>=(m+1)/2: its integral numerator x-(m+1-x)s_m is nonnegative, strictly positive away from at most the maximum point.

For fixed x>=1, I_m(x) is strictly increasing with integer m. To see this, put u=(m+1)t and extend by zero beyond u=m+1. Define

    S_m(u)=u(1+(1-u)/m)^m  (0<=u<=m+1),
    g(s)=s/(1+s)^2.

Then I_m(x)=integral_0^infty (1-u/(m+1))^(x-1) g(S_m(u))/u du, interpreting the integrand as zero off [0,m+1]. The function S_m lies in [0,1] and increases with m at fixed u in its support: for a=1-u, the derivative of M log(1+a/M) is log(1+y)-y/(1+y)>=0 for y=a/M>-1 (strict if y!=0). This last inequality follows by differentiation, with minimum zero at y=0. The support grows, g is increasing on [0,1], and the other factor increases for x>=1. Strictness follows on an interval of positive measure.

Only two sign tests are needed for the sharp ribbon threshold. For x=1, before the integration by parts,

    A(-R)=1-integral_0^(m+1) H_m(S_m(u)) du,
    H_m(s)=((m+2)s+s^2)/((m+1)(1+s)^2).

H_m(s) is increasing on [0,1] (its derivative numerator is m+2-ms>0), and S_m increases to 1 at u=1, then decreases to 0 at m+1. Use grid u=j/K, K=1024, P=10^9, n=(m+1)K. For 1<=j<n let

    a_j=j(n-j)^m, d=K(mK)^m,
    D=sum floor(P*((m+2)a_j d+a_j^2)/((m+1)(d+a_j)^2)).

Because the peak is a grid point and H_m(1)<=1, the integral lies in [D/(KP)-1/K,(D+n)/(KP)+1/K], by monotone Darboux sums and rounding. The exact integer replay gives

    m=5: 8413626681/1024000000000 <= A(-R) <= 416545313/40960000000
    m=6: -4722092529/1024000000000 <= A(-R) <= -2722085361/1024000000000.

Both bounds have the asserted strict signs. Monotonicity in m proves all ribbon cases without extrapolating finite coefficient signs. Monotonicity in x, continuity and the dense bound prove the general threshold claim.

## 6. Limiting overlap threshold

If x/(m+1) tends to lambda in [0,1/2] and x>=1, then the scaled integrand from section 5 tends pointwise to

    exp(1-(1+lambda)u)/(1+u exp(1-u))^2.

For m>=1 it is bounded by e exp(-u/2): use (1+1/m)^m<=e and (1-u/(m+1))^m<=exp(-mu/(m+1)). This supplies dominated convergence, including lambda=0. The limiting integral J(lambda) is continuous and strictly decreasing. At lambda=0 it exceeds 1 since I_m(1) increases and I_6(1)>1. At lambda=1/2 it is strictly less than 1: the corresponding limiting B(R), using its original integral with x/(m+1)=1/2, is

    integral_0^infty exp(-u/2) [1-S(u)]/[2(1+S(u))^2] du>0,
    S(u)=u exp(1-u).

Dominated convergence for this integral follows from x/(m+1) bounded away from 0. Thus the unique root lambda_* lies in (0,1/2). Every subsequential limit of x_m/(m+1) must solve J(lambda)=1 by the first dominated convergence argument; compactness gives convergence to lambda_*.

## 7. Exact replay and research decision

Run [equal_row_cut_sign65.py](../sims/equal_row_cut_sign65.py) with Python 3. It tests 352 direct integer cut enumerations against the normalized reciprocal recurrence for all 1<=m<=8, 1<=x<=m+1, 1<=r<=8, certifies the two Darboux intervals with integer arithmetic, and reproduces A99's r=13 ribbon and dense three-row counterexamples. These tests are ancillary to the infinite proof, not sampling used to infer eventual signs.

Retire attempts to establish the universal separated Y-cap-one claim for short equal ribbons or the dense equal-overlap region: the top coefficient alone is impossible for infinitely many row counts. For x<=x_m, a positive eventual top coefficient says nothing about the other coefficients or the existence of word certificates. Continue the repaired univariate problem using coupled variables, extra Y shifts, or a method that bypasses these negative separated coefficients. The existing original Conjecture 6.9 disproof remains unchanged.
