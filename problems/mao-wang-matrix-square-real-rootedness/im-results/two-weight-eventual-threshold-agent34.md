# Exact eventual real-rootedness threshold for two weighted Delannoy triangles

Agent 34, 2026-12-12. **Complete author-level companion theorem**; independent review and full-paper priority comparison pending. This is not a new count of Mao–Wang's original unweighted question. The unequal-weight *all-degree* classification is distinct and remains open here.

For c,d>=0 let D_c,D_d denote path matrices with unit axial-step weights and diagonal-step weights c,d respectively. Write P_n^c(x)=sum_k D_c(n,k)x^k and

    Q_n^{c,d}(x)=sum_k D_c(n,k) P_k^d(x)

for the ordinary product D_c D_d (the order matters). For c>0 set

    t_-=sqrt(c(c+1))-c,  t_+=sqrt(c(c+1))+c,
    R_c(t)=t^3(1-t)/(t^3+2ct+c^2),
    delta(c)=max_{t in [t_-,t_+]} R_c(t).

**Theorem.** For c,d>0 exactly one of the following holds:

* d>=delta(c): for every sufficiently large n, Q_n^{c,d} has n simple strictly negative roots.
* 0<d<delta(c): for every sufficiently large n, Q_n^{c,d} has a nonreal root.

The equality case belongs to the first assertion. In particular there is no intermediate regime with infinitely many real-rooted and infinitely many nonreal-rooted rows. The threshold is strictly positive, strictly decreasing and strictly less than 1/3, and delta(c)=c precisely at c=5/27. Explicit endpoint limits are delta(0+)=1/3 and c^2 delta(c)->27/256 as c->infinity.

On the boundary d=0 the rows are P_n^c(1+x), all real-rooted for all c>=0. For c=0,d>0, the eventual threshold is 1/3, with every row real-rooted at or above the threshold and every sufficiently large row nonreal-rooted below it. At c=0,d=1/3, x=-3 has multiplicity floor(n/2), and all other n-floor(n/2) roots are simple strictly negative.

This sharp eventual classification is genuinely different from the uniform all-degree theorem of Fang (for fixed second weight d, all rows real-rooted for every first weight c>0 iff d>=1/3), and from the equal-weight all-degree theorem of A111/A34. No claim is made here that d>=delta(c) is sufficient for *all* degrees at unequal positive weights.

## 1. Exact recurrence, two branches, and sign-count target

The last-step recursion gives P_0^c=1, P_1^c=1+x, P_(n+2)^c=(1+x)P_(n+1)^c+cxP_n^c. In particular the row polynomials are monic. Let u,v be the characteristic roots of z^2-(1+x)z-dx=0. The recurrence for P_k^d gives, by summation against D_c(n,k),

    (u-v)Q_n^{c,d}(x)=u P_n^c(u)-v P_n^c(v).                 (1)

This is the ordinary matrix-product identity with the precise order D_c D_d.

For c>0, put m=(sqrt(c+1)-sqrt(c))^2, M=1/m. The Chebyshev formula

    P_n^c(-s)=(cs)^(n/2) U_n((1-s)/(2sqrt(cs)))

gives n simple negative roots -s_j, with m<s_1<...<s_n<M, determined by phi(s_j)=j*pi/(n+1), phi(s)=acos((1-s)/(2sqrt(cs))) strictly increasing on [m,M]. Write f(s)=1-(1-s)^2/(4cs), so sin^2 phi(s)=f(s).

For d>0 set B=d+sqrt(d(d+1)). On the complex branch use u=rho exp(i theta), v=conjugate(u), rho=sqrt(d+d^2 cos^2 theta)-d cos theta, x=-rho^2/d. As theta increases from 0 to pi, x strictly decreases. The phase lift of u P_n^c(u) is

    F(theta)=theta+sum_j arg(u+s_j).

Each argument is continuous between 0 and pi, and the lift starts at 0. Put L=# s_j<B. The terminal phase is (L+1)pi if B is not an s_j, and (L+3/2)pi if B=s_(L+1): in the latter case rho'(pi)=0 and u+B has first-order positive imaginary part. Thus successive first passages through (j+1/2)pi for j=0,...,L give L+1 strictly ordered alternating signs (-1)^j of Q_n, by (1).

If L=n there is nothing more to prove: these n+1 sign samples account for every zero. Otherwise use the left real branch u=-a, v=-b,

    b>B, a=d(b+1)/(b-d), 0<a<B<b,
    ab=d(a+b+1), x=-(a+b+1).

The derivative of a+b is 1-d(d+1)/(b-d)^2>0, so x strictly decreases in b. For j=L+1,...,n choose the unique b_j with phi(b_j)=(j+1/2)pi/(n+1); all these lie in (max(B,m),M). The sign of b_j P_n^c(-b_j) is (-1)^j, with absolute value b_j (c b_j)^(n/2)/sqrt(f(b_j)). Therefore the desired real sign samples follow from the strict amplitude inequality

    |a P_n^c(-a)| < b (cb)^(n/2)/sqrt(f(b)).               (2)

The n+1 alternating signs in the two ordered branches then give n distinct strictly negative zeros by the intermediate value theorem and monicity.

## 2. Spectral comparison and explicit maximum

Write t=sqrt(cb). The inner characteristic roots for P_n^c(-a) satisfy z^2-(1-a)z+ca=0. The relation a(t^2-cd)=d(t^2+c) gives the identity

    (t^2-cd)[t^2-(1-a)t+ca]
       = H(c,d,t)
       = t^4+(d-1)t^3+2cdt+c^2d
       = d(t^3+2ct+c^2)-t^3(1-t).                       (3)

Here t^2-cd=c(b-d)>0. Thus H>=0 throughout the b-band [m,M] exactly when d>=delta(c). (The band for t is [t_-,t_+].)

The derivative of R_c(t) has sign -F_c(t) for positive t, where

    F_c(t)=t^4+6ct^2+4c(c-1)t-3c^2.

Indeed the numerator after differentiation is -t^2 F_c(t). By Descartes' rule this quartic has exactly one positive root s(c), counting multiplicity: the sequence of nonzero coefficients in descending degree has exactly one sign change, and F_c(0)<0<F_c(1)=(1+c)^2. In particular 0<s(c)<1, R strictly increases up to s(c) and strictly decreases after it.

At t=t_- we have c(1-2t)=t^2 and 0<t<1/2. Direct substitution yields

    (1-2t)^2 F_c(t)=4t^3(t-1)^3<0.                      (4)

So the unique maximizer on the band is t_*=min(s(c),t_+), strictly larger than t_-. Consequently delta(c)>R_c(t_-)>0.

We also have B>m whenever d>=delta(c). At d_0=m^2/(2m+1), b=a=B=m and t=t_- is the repeated inner characteristic root of z^2-(1-m)z+cm. Equation (3) gives d_0=R_c(t_-). Since delta(c)>d_0 and B(d) is strictly increasing, B(d)>m.

For a real b in (B,M], put e=a/b<1. If a>=m, then a<=b<=M and the two inner roots for a have modulus sqrt(ca)=sqrt(e)t<t. If a<m, they are positive real roots, including the possible limiting double root at m. Because t>sqrt(ca), nonnegativity in (3) forces their larger root lambda_+<=t. Equality can occur only when H=0. Thus for d>=delta(c) both characteristic moduli for a are at most t, strictly smaller except possibly at the unique t=t_* when d=delta(c).

If the maximizer t_* is interior, we have the crucial stronger reserve e<1/2 at equality. By (3), a(t+c)=t(1-t), hence e=c(1-t)/(t(t+c)). Let r be the unique positive root of r^2+3cr-2c=0; r is in (0,2/3). Substituting c(2-3r)=r^2 gives

    (2-3r)^2 F_c(r)=r^3(r-1)^2(9r-8)<0.               (5)

Therefore r<s(c). At the interior maximizer t_*=s(c)>r, t_*^2+3ct_*-2c>0, exactly e<1/2. This reserve is independent of degree.

## 3. Sufficiency at and above the threshold, uniformly for large degree

Suppose d>=delta(c). If B>=M, all roots s_j<B for every n and section 1 already gives every zero. Otherwise B in (m,M). It suffices to establish (2) for *all* b in (B,M) for n sufficiently large, not just the b_j samples.

The scaled inner roots r,s for a (divide by t=sqrt(cb)) satisfy rs=e, |r|,|s|<=1. Their complete homogeneous sum gives P_n^c(-a)/t^n=sum_(j=0)^n r^(n-j)s^j (also for coinciding roots). The triangle inequality and pairing the absolute values of symmetric terms yield

    |P_n^c(-a)|/t^n <= sum_(j=0)^n e^j < 1/(1-e).       (6)

Indeed for nonnegative x,y<=1, x+y<=1+xy by (1-x)(1-y)>=0, so the pair with j<=n/2 contributes at most e^j+e^(n-j); the unpaired central term for even n is exactly e^(n/2). Equation (6) is valid whether the roots are real or conjugate.

Define the normalized amplitude A_n(b)=e sqrt(f(b)) |P_n^c(-a)|/t^n. We show A_n(b)<1 uniformly in the four regions below, using a finite cover.

* **Near B.** Choose a small interval (B,B+eta) where both a,b remain in a compact subinterval of (m,M). The derivative of log f(s) with respect to log s is bounded there, say in absolute value by 2K. Consequently sqrt(f(b)/f(a))<=e^(-K). The exact Chebyshev formula gives A_n<=e^(n/2+1-K)<1 once n/2+1>K. This controls the potentially nonuniform limit e->1.
* **Interior critical point, only if d=delta(c) and t_*<t_+.** The only possible b with a characteristic modulus equal to t is b_*=t_*^2/c. If b_* in (B,M), (5) gives e(b_*)<1/2. In a sufficiently small neighborhood e<=q<1/2; (6) and f(b)<=1 give A_n<q/(1-q)<1 for all n. If b_* is outside the domain no such neighborhood is needed.
* **Endpoint critical point, only if d=delta(c) and t_*=t_+.** Here b_*=M. Since B<M, e(M)<1. Pick a sufficiently small left neighborhood of M with e<=q<1 and sqrt(f(b)) q/(1-q)<1, using f(M)=0. Equation (6) then gives A_n<1 for all n, including at the spectral equality.
* **Remaining compact set.** Remove the above open neighborhoods (and consider the closed interval up to M). This leaves a compact set bounded away from B and all possible spectral equalities. By continuity of the characteristic root moduli (including coalescence), max(|r|,|s|)<=q'<1 on this set. Thus A_n<=(n+1)(q')^n, which is <1 for all sufficiently large n.

The finite cover yields one common degree threshold for (2) at every real sample. The sign-count argument of section 1 therefore proves the full eventual simplicity and negativity, even at d=delta(c). This proof uses neither approximating roots nor a conjectural numerical stability claim.

## 4. Necessity and exclusion of infinitely many real-rooted rows

Fix c,d>0 with d<delta(c). By continuity choose t strictly between t_- and t_+ with R_c(t)>d; in particular t<1. Let b=t^2/c. At the equality parameter d'=R_c(t), the corresponding a'=t(1-t)/(t+c) satisfies a'/b=c(1-t)/(t(t+c))<1 because t>t_- implies t^2+2ct-c>0. More explicitly d'=a'b/(a'+b+1)<b^2/(2b+1), so b>B(d'). Since d<d', also b>B(d), and a=d(b+1)/(b-d)<a'. In particular a<b.

Equation (3) is strictly negative. The quadratic for a has two distinct positive real roots with t strictly between them. Since b is in (m,M), a<b<M and a positive discriminant implies a<m (the roots are positive, and the upper-band alternative is impossible). The larger characteristic root lambda_a is strictly greater than t, while the two roots for b are nonreal conjugates of modulus t. The four analytic bases in (1) are therefore distinct within each characteristic pair, and lambda_a uniquely dominates in modulus near x_*=-(a+b+1).

Exactly as in the [equal-weight normal-family proof](weighted-square-threshold-agent34.md), assume infinitely many n have all real roots. On the upper half-plane their normalized logarithmic derivatives Q_n'/(n Q_n) are holomorphic and bounded by 1/Im(z); Montel gives an analytic subsequential limit. The strict dominance region near x_* implies this limit equals lambda_a'/lambda_a there, by the locally uniform four-exponential expansion and Cauchy's formula. Along the real ray x<=x_* the parameter b increases to infinity, a decreases to d<a<m, and lambda_a remains positive simple and analytic. Cover any compact piece of this ray by overlapping small discs of analyticity and use the identity theorem on their upper halves. For sufficiently negative x the b-quadratic has simple negative roots and its larger-modulus base lambda_b is asymptotic to -b. It uniquely dominates all other bases there. The same normal-family limit is thus also lambda_b'/lambda_b on upper neighborhoods of that real tail. Their real-axis restrictions agree; consequently lambda_a/lambda_b is constant on the tail, impossible because lambda_a tends to a finite positive limit while lambda_b tends to -infinity. This proves that only finitely many n are real-rooted, as claimed.

The proof applies to every positive pair below the spectral boundary, not just one fixed quartic or cubic obstruction.

## 5. Shape of the boundary, diagonal intersection, and degenerate weights

At the upper endpoint t=t_+, c(2t+1)=t^2, and

    (2t+1)^2 F_c(t)=4t^3(t^3+5t^2-t-1).

The cubic t^3+5t^2-t-1 has one positive root t0 in (0,1), by Descartes and the endpoint signs. Thus if c<=c0=t0^2/(2t0+1), the maximizer is t_+; for c>c0 it is the interior root s(c). In the endpoint regime

    delta(c)=(1-t_+)(2t_++1)^2/(4t_+^2+9t_++3).

This expression strictly decreases in t_+>0: its derivative is -8t(2t+1)(t^2+4t+1)/(4t^2+9t+3)^2. Since t_+ increases in c, delta decreases there. In the interior regime delta is the unrestricted positive-t maximum, strictly decreasing in c because R_c(t) strictly decreases with c for every t in (0,1). The two formulas coincide continuously at c0; strict monotonicity follows on the full positive ray. The endpoint expression gives delta(0+)=1/3, hence 0<delta(c)<1/3 (alternatively the rational one_third_gate in Lean proves the strict upper bound directly). Dividing F_c(s(c))=0 by c^2 and using 0<s(c)<1 gives s(c)->3/4 as c->infinity. Multiplying R_c(s(c)) by c^2 yields c^2 delta(c)->(3/4)^3*(1/4)=27/256.

At c=d=5/27, (3) factors as (t+c)(t^3-t^2+ct+c^2); the second factor has a double zero at t=5/9 and is nonnegative for all t>0, since 729 times it is (9t-5)^2(9t+1). The zero corresponds to b=5/3 in the band interior. Therefore delta(5/27)=5/27, and strict decrease gives the unique diagonal intersection. The all-degree equal-weight result is stronger on this diagonal; see A111/A34.

If d=0, P_k^0(x)=(1+x)^k by the binomial theorem, so Q_n^{c,0}=P_n^c(1+x). This has all simple roots below -1 when c>0 and equals (2+x)^n when c=0.

If c=0 and d>0, formula (1) becomes (u-v)Q_n=u(1+u)^n-v(1+v)^n. For d<1/3 we have B<1; choose B<b<1. Then 0<a<b<1 and 1-a>1-b>0, giving a strict local dominant base 1-a. Along the far-left real ray a tends to d<1 and 1-b tends to -infinity. The same Montel argument with two bases instead of four proves eventual failure. For d>1/3, B>1 and the phase lift in section 1 is theta+n arg(u+1), ending at (n+1)pi, hence all n roots are simple negative for all n.

At c=0,d=1/3 the phase ends at (n/2+1)pi since u+1 approaches zero tangentially from the upper half-plane. Write z=1+u,w=1+v. Then z+w=x+3=:s and zw=(2/3)s. For h_k=(z^(k+1)-w^(k+1))/(z-w), (1) says Q_n=h_n-h_(n-1) for n>=1. The recurrence h_k=s h_(k-1)-(2/3)s h_(k-2), h_0=1,h_1=s, gives

    h_k=sum_{j=0}^{floor(k/2)} (-2/3)^j binom(k-j,j) s^(k-j).

It follows that the order of Q_n at s=0 is exactly floor(n/2). For n=2r, the leading coefficients of h_n and h_(n-1) at s^r are (-2/3)^r and r(-2/3)^(r-1), so they differ. For n=2r+1 the orders are r+1 and r. The complex phase gives n-floor(n/2)+1 alternating samples in the interior: for even n take half-integer levels through (r+1/2)pi; for odd n take these through (r+1/2)pi and then (r+5/4)pi, which is strictly below the terminal (r+3/2)pi. First passages exist and have the correct alternating signs. They account for the remaining n-floor(n/2) simple negative roots strictly inside the branch, different from -3. This proves the claimed degenerate classification, including all degrees.

## 6. Certificates and scope

[DelannoyTwoWeight34.lean](../sims/DelannoyTwoWeight34.lean) checks thirteen named rational algebra declarations in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard-only axioms. The central general spectral identity, derivative numerator, lower/upper endpoint substitutions, interior half-ratio reserve, and strict 1/3 gate are checked without numeric approximation. The derivations also hold over the real field as elementary polynomial identities/inequalities. Analytic phase, uniform compactness and Montel arguments are given in prose, not claimed formalized in Lean.

Preliminary exact Sturm counts through n=20 at rational points just above delta(c) for c in {1/1000,1/100,1/20,1/10,1/5,1/2,1,2,5,10,100} all returned n strictly negative real roots. This supports but does not prove the conjecture that d>=delta(c) suffices for every degree. No computational assumption enters the eventual theorem.

Priority: Fang's Nov 29 Hexagon preprint 2611.01343v1 establishes the sharp *uniform-in-c all-degree* threshold 1/3, not the fixed-c eventual curve. Xie's Nov 28 Zenodo preprint (10.5281/zenodo.24630779, aiXiv:2611.03322) claims a sufficient weighted-square range and both original clauses; its full PDF was unavailable. The exact two-weight eventual curve is an author-level companion with novelty HOLD pending review of that full manuscript and independent literature clearance. No additional original-problem count.
