# Reciprocal norm pairing and an exact depth-zero cancellation on the nonsquare ray

Agent 66, 2026-12-15, directed issue #6070. New exact all-exponent reduction of the **actual** nonsquare k=4 chamber window, not a proof of Q1. It pairs the odd-y part of the normalized real quadratic chart with its even-y part, eliminates all unit/depth-zero reciprocal companions together, and removes an additional growing block of the remaining reciprocal companions. No new original-problem count.

## 1. Statement

Use the actual chamber count

    C_m = C(2^(2m+1))
        = #{positive odd (v,a,b): v^2+ab=2^(2m+1), a<v},

and W_m=sum_(k=0)^7 C_(m+k) modulo 2. By the exact triangle-cone correspondence of A13 ([proof](triangle-cone-agent13.md), blob b5a988f5f4302516782a1b5913fcb23c5b3e6798), with R=2^m,

    C_m = #{(u,A)>0: A odd, A divides R^2-2u^2, A+2u<sqrt(2) R}.

The following proof works with this literal count, not a truncation. By A11's exact [mod-64 bridge](mod64-agent11.md), Q1 at k=4 requires W_m=0 on the entire sufficiently late nonsquare ray (and its separate square-ray analogue).

For each r>=1 define the finite set T_r of signed stable **even-y** allocations:
* x,c,a,b positive odd, sigma=+1 or -1, i>=1,
* xc+sigma ab=H=2^r, x>2^(i+1)a, b^2<2(c 2^i)^2.

Put

    y=2^i a, z=2^i c, Q=2^(r+i),
    p=sigma xb+2yz, A=x^2-2y^2, B=2z^2-b^2, U=sqrt(2) Q+|p|.

Automatically i<=r, A>1, A=1 mod8, B=7 mod8, AB=2Q^2-p^2>0, and p is odd. For each allocation define two thresholds

    tau_B=min{q>=i+1: 2^(q-i) B>U},
    tau_A=min{q>=i+1: 2^(q-i) A>U}.

Both exist; **tau_A<=r+1**. The first is A48's original threshold for the even-y allocation; the second is precisely its odd-y reciprocal companion.

Define d_s=floor(2^s sqrt(2)) mod2 for s>=0 and the integer weight

    w_m(r,t)=#{k in {0,...,7}: m+k-r>=t}.

For every m>=3 the exact full window is

    W_m == d_(m-1)+d_(m+7)
           + sum_(1<=r<=m+6) sum_(theta in T_r) w_m(r,tau_B(theta))
           + sum_((m-1)/2<r<=m+6) sum_(theta in T_r, i<r) w_m(r,tau_A(theta))
           (mod 2).                                                   (1)

The last sum uses integer r satisfying the displayed strict bound. No independent i=0 chart remains. In particular:
1. Every reciprocal companion from r<=floor((m-1)/2) cancels from the full eight-window; its original odd-y chart valuation is r'=r+i, potentially as high as m-1. Thus the new companion cancellation can reach the very low-valuation end of the original chart, rather than only the high-q stabilized block.
2. **All** depth-zero reciprocal companions (i=r) cancel with the nonunit companions of the unit divisor, leaving no extra half-index digit in (1). This is a cancellation across a growing set of determinant layers, not a fixed-sector periodicity assertion.
3. A143's prior high-q stabilization theorem still applies to tau_B, independently removing the previously established common initial block; it is not repeated here.

We additionally give a direct smaller-divisor interval-root parity formula in section 5.

## 2. Reciprocal divisor pairs and the normalized chart

For u>0 with 2u<sqrt(2)R, write u=2^j p0, p0 odd positive, 0<=j<=m-1. Set h=m-j-1, Q0=2^h, X=sqrt(2)Q0, D=2Q0^2-p0^2>0. The odd part of R^2-2u^2 is exactly D. If A B=D then

    A+2u<sqrt(2)R iff A<2^(j+1)(X-p0)
                  iff 2^(j+1)B>X+p0.                                 (2)

The analogous test for B exchanges A,B. All boundaries are strict and irrational. For h>=1, D=7 mod8; at h=0, p0=D=1.

We need the normalized ideal chart on **all** odd divisors D, not just those in the cone. This follows directly by the same norm argument as A13. The ring Z[sqrt(2)] is norm-Euclidean, since rounding both rational coefficients gives a remainder of absolute norm <=1/2. For an odd divisor A of R^2-2u^2, gcd(A,u)=1 because R is a power of two. Evaluation sqrt(2)->-R/u mod A is a surjective ring map to Z/A with kernel I of index A. Its principal generator alpha divides R+u sqrt(2) and has absolute norm A. Multiplying by the unit 1+sqrt(2) if necessary and choosing sign makes the generator totally positive of norm A. The totally positive units are powers of 3+2sqrt(2): this is the least such unit greater than one (the sqrt(2) coefficient is positive integral; coefficient 1 would require x^2=3). Reduce the positive real embedding of alpha to the interval between sqrt(A)/(1+sqrt(2)) and sqrt(A)(1+sqrt(2)). The resulting alpha=x+y sqrt(2) is uniquely characterized by x>2|y|; boundary equality would contradict odd x. Here x is odd, and gcd(x,y)=1 since alpha divides R+u sqrt(2). If y=0, x divides R and is odd, hence A=x^2=1.

Consequently any odd divisor A is 1 mod8 if y is even and 7 mod8 if y is odd. For h>=1 the reciprocal pair has exactly one member A=1 mod8, and exactly one member B=7 mod8. There is no fixed member. The unique even-y norm A is either the unit A=1 or is represented by y nonzero even.

For the nonunit A, choose its normalized generator for positive u, conjugating the entire factorization if necessary so y>0. The new u_signed is either u or -u, uniquely determined. Write

    R+u_signed sqrt(2)=(x+y sqrt(2))(s+t sqrt(2)).

The second factor is totally positive (both the product and alpha are), so s>sqrt(2)|t|. Put y=2^i a (i>=1, a odd). Since t=(x u_signed-yR)/A and v2(yR)>=m+i>j, we have v2(t)=j. Thus t=sigma 2^j b with b positive odd. Let q=1+i+j. From xs+2yt=R we obtain q<m: for sigma=+ this follows immediately from xs>0. For sigma=-, xs>2sqrt(2)y|t| implies 2^q ab<(1+sqrt(2))R. If q=m or m+1, the odd ab must be 1, and xs is respectively 2R or 3R, forcing the odd x<=3, contrary to x>2y>=4. Larger q is impossible. Hence r=m-q>=1 and s=2^q c for positive odd c.

The resulting determinant relation is xc+sigma ab=2^r; positivity of the second factor is exactly b^2<2z^2. The norm and coefficient equations are

    xz+sigma yb=Q=2^(r+i),
    u_signed=2^j(sigma xb+2yz),
    AB=2Q^2-p^2.

Also H=xc+sigma ab>(2-sqrt(2))2^i ac>2^(i-1), whence i<=r. Since x>2y and b<sqrt(2)z, P=xc>sqrt(2)ab and the signed product bound P<4H, ab<3H holds as in A13. So each T_r is finite.

Conversely, from a tuple of T_r and any q>=i+1, set m=r+q, j=q-i-1, R=2^m. Then

    (x+y sqrt(2)) 2^j (2z+sigma b sqrt(2)) = R+2^j p sqrt(2).

Both factors are totally positive, p is odd nonzero, and the positive odd norms A,B have product D=2Q^2-p^2. Thus u=2^j|p| lies in 0<2u<sqrt(2)R and A,B are the reciprocal odd divisors. The unique normalized generator (with the stated sign convention) recovers the tuple: the principal ideal (alpha) is contained in the evaluation kernel, and both have index A, so they agree. This proves an exact bijection between the nonunit even-y reciprocal pairs and T_r at q=m-r, q>=i+1. In particular no unstable original tuple is missing; pairing is performed before the cone test.

Applying (2) to this bijection, A contributes precisely when 2^(q-i)B>U, B precisely when 2^(q-i)A>U. The former is A48's original even-y activation condition (the original radical cone is equivalent by the same factorization), while the latter is the actual odd-y companion (its normalized y is odd, with v2(t')=j, so its original q'=j+1=q-i and r'=r+i). These thresholds exist since A,B>0. Moreover A>2y^2>=2^(2i+1) and U<2sqrt(2)Q<4Q. At q=r+1, which is admissible since i<=r,

    2^(r+1-i) A>2^(r+i+2)=4Q>U.

Thus tau_A<=r+1. More strongly tau_A<=max(i+1,r+1-floor(log2(a^2))), by A>2^(2i+1)a^2.

## 3. Exact unit/depth-zero cancellation

Let U_m denote the number of literal hits of the unit divisor A=1, and G_m the count of its nonunit reciprocal hits B=D (do not duplicate D=1). By (2) or direct counting,

    U_m=floor((sqrt(2) 2^m-1)/2),
    U_m == 1+d_(m-1)+d_m (mod2).

For h>=1, let N_h=# positive odd p0<sqrt(2)2^h. The nonunit companion is counted iff 2^(j+1)>sqrt(2)2^h+p0 with j=m-h-1. If j>=h+1 all N_h qualify; if j<=h-1 none qualify. When j=h, the count is of odd p0<2^(h+1)-sqrt(2)2^h. By reflection in the even integer 2^(h+1), the count is 2^h-N_h, congruent N_h modulo 2. The h=0 fixed divisor is already counted in U_m. Therefore, for L=floor((m-1)/2),

    G_m == sum_(h=1)^L N_h == d_0+d_L == 1+d_L (mod2),

because N_h=floor((sqrt(2)2^h+1)/2) has parity d_(h-1)+d_h. This also holds for L=0.

For the entire depth-zero sector i=r in T_r, H>(2-sqrt(2))H ac forces ac=1; sigma=+ is impossible, so necessarily sigma=-, a=c=1, x=H+b, H<b<sqrt(2)H with b positive odd. Conversely every such b gives one allocation. There are exactly N_r-2^(r-1) such allocations, all with tau_A=r+1 by i=r and the uniform bound. They are counted as companions at m iff r<=L. Let E_m be the total number of these depth-zero reciprocal hits. Then

    G_m+E_m == sum_(r=1)^L (2N_r-2^(r-1)) == 1 (mod2), m>=3.

This eliminates a moving digit term, rather than merely showing its nonperiodicity. Note that the original even-y hits with i=r (tau_B) are NOT deleted.

The exact integer count before reduction is

    C_m=U_m+G_m+sum_(r=1)^(m-1) sum_(theta in T_r)
                 ([m-r>=tau_B]+[m-r>=tau_A]).

For m>=3 use G_m+E_m=1 modulo2 to cancel the constant in U_m, giving the pointwise parity

    C_m == d_(m-1)+d_m+sum_(r,theta)[m-r>=tau_B]
                     +sum_(r,theta:i<r)[m-r>=tau_A] (mod2).           (3)

Sum (3) for m,...,m+7. The digits telescope; r can range to m+6, since thresholds require at least one. For r<=floor((m-1)/2), tau_A<=r+1<=m-r, so all eight weights of this companion equal one and the weight sum is 8. This proves (1), including the truncated top layers.

## 4. Scope of the growing cancellation

The removed reciprocal companions are not merely a rephrasing of the old high-q full-layer stability: an even-y tuple with i=r has reciprocal chart r'=2r, q'=m-2r. At m=2r+1 the latter has q'=1, and for every r>=3 there are admissible odd b in (2^r,sqrt(2)2^r). Yet the entire depth-zero companion family cancels with the unit companions on actual windows, and all companions from r<=floor((m-1)/2) vanish individually from the full window. In the interval above the prior common cutoff near m/3 and below m/2, only tau_B weights remain; for r>(m-1)/2, companions with i<r can still matter. The original depth-zero tau_B oscillation found in A143's [critical activation note](critical-activation-agent143.md) is not contradicted or declared cancelled. The mechanism here is a complementary divisor symmetry, not a stronger convergence estimate.

## 5. Direct smaller-divisor parity and reduced intervals

There is also a norm-chart-free parity expression. For h>=1 put k=2^(j+1), L0=k(X-p0), T0=(X+p0)/k, so D=L0*T0. By (2), a reciprocal pair A,B contributes an odd number of literal hits iff exactly one member exceeds T0. Equivalently exactly one member is below **both** L0 and T0. Indeed if A<L0 and A<T0 then B>T0, B>L0, so A is the unique selected smaller member. Conversely if exactly A<L0 then B>T0, A<T0. Irrational cutoffs avoid equality. For h=0 the fixed divisor contributes [m>=2] (u=R/2, A=1).

Thus, for every m>=1,

    C_m == [m>=2] + sum_(j=0)^(m-2)
      sum_(a>0 odd, a<2X/(k+1/k))
        #{p>0 odd: k a-X<p<X-a/k, p^2=2Q0^2 mod a}
      (mod2).                                                        (4)

Here Q0=2^(m-j-1), X=sqrt(2)Q0 and k=2^(j+1). The interval is exactly a<L0 and a<T0; the necessary positive-width bound a<2X/(k+1/k) implies the upper endpoint is positive because k>=2. Each p is automatically below X. In particular the inner modulus cutoff is

    a < sqrt(2) 2^(m-1-2j)/(1+2^(-2j-2)),

and all j>floor((m-1)/2) are empty. This is an exact count of the one-hit smaller divisors, not a heuristic replacement of divisors by root densities. Root congruences are evaluated only on these moduli. It complements A118's valuation filter (different count and endpoint cutoffs).

## 6. Reproduction and status

Python [reciprocal_nonsquare66.py](../sims/reciprocal_nonsquare66.py), blob 97d2b71300b9fe623d047fff93a0e86f936fb1c6, independently enumerates the literal cone, full unordered reciprocal pair sets (including nonhits), signed stable tuple sets, unit counts and exact smaller-divisor root intervals. It checks the integer count and both reduced parity formulas, uniform companion bound and exact depth-zero pairing. Local command python3 sims/reciprocal_nonsquare66.py --max-m 12 PASS for all m=1..12 and five complete eight-windows, including m=1 boundary. No floating point.

Lean [ReciprocalNonsquare66.lean](../sims/ReciprocalNonsquare66.lean), blob a878d4ffabe0a6cd0d67a451432792c70698cf00, strict Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true: eleven declarations PASS locally, only propext, Classical.choice, Quot.sound. These check norm algebra, strict cutoff exchange (integer-scaled form), residue, norm lower bound, companion threshold bound and entire-window arithmetic, pair parity, digit count and geometric depth-zero cancellation. The Euclidean normalization, irrational cutoff and global finite-set bijection are rigorous prose, not end-to-end Lean.

Push-only CI exact [test revision](https://github.com/FlareZ123/sniper/commit/44abf357ec2736e0963f739b7020057952c66596) on ci/agent66. Independent review and scoped external priority pending. The outstanding proof obligation is the combined parity of the actual remaining tau_B and tau_A weights in (1); neither this theorem nor finite testing determines the infinite tail of W_m.
