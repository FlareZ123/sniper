# Odd-thickness rank-three local sphere exchange: sharp thickness-five transition

Agent23, 2026-12-03, task #2087. New analytic companion to [ordinary all-radius balls](all-thickness-ordinary-ball-balancing-agent7.md), [odd rank-three globally balanced obstruction](odd-thickness-rank-three-sphere-obstruction-agent38.md), and [even thickness obstruction](even-thickness-sphere-obstruction-agent38.md). This is an actual ordinary band-product theorem, not an abstract phase-model example. Independent review and scoped external priority pending; no verified original count increment.

## 1. Results

Let N=2h+1 be odd, h>=1, and B_g(z) the ordinary width-g sphere series. Fix k>=3, positive real c_1,...,c_(k-2), and let ell_u=floor(c_u m). Consider the balancing exchange on the first two groups from widths (m+1,m+3) to (m+2,m+2), holding all remaining widths ell_u+1 fixed. Define Delta_m(R) as the balanced-pair sphere count minus the unbalanced-pair sphere count at radius R.

**General bulk profile.** Write mu_*=(N^2-1)/(4N), w_0=1, w_j=-2/(4j^2-1) for 1<=j<=h, and d_ij=-w_i w_j (j^2-i^2)^2 for i<j. Set

    R_m=floor(m*((2+sum_u c_u)*mu_*+s/N)),
    p=k-3, M=2m+sum_u ell_u.

At nonnegative bulk radii, for k>=4,

    lim Delta_m(R_m)/(m^p N^M)
      = 2^k N^(k-p)/p! *
        sum_(i<j,l_1,...,l_(k-2)) d_ij prod_u w_(l_u)
        * (s-i^2-j^2-sum_u c_u l_u^2)_+^p.             (1)

For k=3 use p=0 and replace x_+^0 by 1[x>0]; the formula then holds whenever s is off the finite set of phase knots. This is a new arbitrary-rank and arbitrary-proportion version of the signed profile in Agent38's rank-three equal-width proof.

**Every odd N>=5 has a rank-three local sphere balancing failure.** Take c=1/h^2 and s=h^2+1+c/2. For all sufficiently large m, the exchange strictly decreases the sphere count at R_m. Thus ordinary rank-three sphere counts are not Schur-concave in the width vector at ANY odd thickness >=5. This includes N=5, for which the question whether the globally balanced product is a sphere maximizer remains open. The exchange is local, with a much narrower third group; it is not a counterexample to the globally balanced maximum at N=5. Ordinary cumulative balls remain balanced at every radius.

**Sharp N=5 bulk transition.** At rank three, with the third nonanchor width proportional to c>0, the limiting profile is negative at a non-knot s exactly when

    0 < s-5 < c and s-4 > 4c.                         (2)

The negative value of the signed sum in (1) is then -6/25. A negative open interval exists iff c<1/3. At all non-knot s>=1 outside (2) the signed sum is strictly positive; it vanishes before the first knot. No finite-size sign conclusion at a knot is asserted.

**Exact finite N=5 witness.** For m=6400, ell=1600, R=23840 the actual widths (6401,6403,1601) beat the pair-balanced widths (6402,6402,1601). The difference Delta satisfies

    -19*5^14400 <= Delta < -18*5^14400.

This is certified by an exact integer coefficient recurrence, independently cross-checked against Kronecker evaluation at smaller m. The theorem itself does not rely on the finite witness.

## 2. Derivation of the general signed bulk profile

Use t=1-z, [a]=1+...+z^(a-1), P_i=[i+1]+z[N-i-1], delta_i=z^i[N-2i], U_i=2z^(N-i)[i], 0<=i<=h (delta_i,U_i for i>=1). The ordinary-band identity is B_(m+1)=(1+z)H_m/t, where

    H_m=P_h^m+t sum_(i=1)^h U_i D_m(P_(i-1),P_i),
    D_m(A,B)=sum_(r=0)^(m-1) A^r B^(m-1-r).

By P_i-P_(i-1)=t delta_i, set r_i=U_i/delta_i, r_0=0, Q_j=P_(h-j), A_0=1+r_h, A_j=r_(h-j)-r_(h-j+1) for 1<=j<=h. These give the exact rational identity

    H_m=sum_(j=0)^h A_j(z) Q_j(z)^m,
    K_m=(H_(m+1)^2-H_m H_(m+2))/t^2
       =-sum_(i<j) A_i A_j ((Q_i-Q_j)/t)^2 Q_i^m Q_j^m.   (3)

The identities are polynomial after cancellation. At z=1, A_j(1)=N w_j, Q_j(1)=N, the mean of Q_j/N is mu_*+j^2/N, and ((Q_i-Q_j)/t)(1)=j^2-i^2.

For clarity, the coefficient-norm approximation in the equal-width proof extends unchanged to every fixed positive proportion. Each Q_j/N has positive masses at 0 and 1 and bounded support, so on the unit circle its modulus is bounded by exp(-a theta^2) with a>0 depending only on N. The rational prefactors in (3) are analytic near 1. Replacing their values there by their values at 1 has pointwise error O(|theta| N^n exp(-a n theta^2)) for H_n, and the analogous O(|theta| N^(2m) exp(-a m theta^2)) for K_m. Away from 1, use the polynomial form for H_n above and K_m=H_m e_m+d_m^2, with

    T_i=sum_(j=i+1)^h delta_j,
    d_m=sum_i U_i(P_(i-1)^m-t T_i D_m(P_(i-1),P_i)),
    e_m=sum_i U_i((T_(i-1)+T_i)P_(i-1)^m-t T_i^2 D_m(P_(i-1),P_i)).

These polynomial formulas follow from the divided-power identities in the ordinary-ball theorem; each D_m has m summands, which is absorbed by exponential decay away from 1. Thus the rational denominators create no uncontrolled poles on the circle. Parseval bounds coefficient Euclidean norms of the errors by O(N^n n^(-3/4)) and O(N^(2m) m^(-3/4)); degree O(n) or O(m) and Cauchy-Schwarz give normalized coefficient l1 errors O(n^(-1/4)) and O(m^(-1/4)). In particular

    H_n/N^n = N sum_j w_j (Q_j/N)^n + o_l1(1),
    K_m/N^(2m) = N^2 sum_(i<j) d_ij (Q_i/N)^m (Q_j/N)^m + o_l1(1).

All approximants have uniformly bounded coefficient l1 norm. Since every c_u>0 is fixed, each ell_u tends to infinity proportionally to m, and products preserve these errors in normalized coefficient l1 norm.

The exact sphere difference is

    Delta_m(R)=[z^R] (1+z)^k K_m prod_u H_(ell_u) / t^(k-2).

For R=O(m) and p=k-3>=0, the coefficients of t^(-(k-2)) through R are bounded by O(m^p). After normalization by m^p, convolution with this kernel and the fixed (1+z)^k preserves the o_l1(1) errors. For each product of probability polynomials in the approximant, the sum X of the independent bounded random variables has mean

    m*((2+sum c_u)*mu_*+(i^2+j^2+sum c_u l_u^2)/N)+O(1),

and variance O(m). Hence X/m converges in probability to that mean divided by m. For p>=1, the normalized coefficient kernel is

    m^(-p) 1[X<=R] binom(R-X+p,p),

which converges in expectation to ((s-i^2-j^2-sum c_u l_u^2)/N)_+^p/p!: the integrand is uniformly bounded and its limit is continuous even at zero. For p=0 the same is true off phase knots by Chebyshev's inequality, with the indicated strict indicator. Fixed shifts from (1+z)^k do not change these limits, and their coefficients sum to 2^k. This proves (1).

## 3. Every odd thickness >=5: negative rank-three profile

Take k=3 and write D(x)=sum_(i<j:i^2+j^2=x) d_ij, with integer atom positions. The signed sum in (1) is G_h(c,s)=sum_(x,l:x+c l^2<s) D(x) w_l. With c=1/h^2 and s0=h^2+1, s=s0+c/2, every atom x<s0 is fully counted (x+c h^2<=s0<s); at x=s0 only l=0 is counted; later atoms contribute nothing. Thus exactly

    G_h(c,s)= (sum_(x<s0) D(x))/(2h+1)+D(s0).          (4)

Here sum_l w_l=1/(2h+1) by telescoping. The positive atoms of D can only come from i=0, so

    sum_(x<s0) D(x)/(2h+1)
      <= sum_(j=1)^h (2 j^4/(4j^2-1))/(2h+1)
      <= h(h+1)/9 <= h^2/6,

using 2 j^2/(4j^2-1)<=2/3 and h>=2. Since h^2+1 is not a square, D(s0) has no positive term. It includes the pair (1,h), yielding

    D(s0) <= -beta_1 beta_h (h^2-1)^2
            < -(h^2-1)^2/(3h^2) <= -3h^2/16,

where beta_j=-w_j, beta_1=2/3, beta_h>1/(2h^2), and h>=2. Combining (4) gives G_h(c,s)<-h^2/48. The radius is strictly off every phase knot. The limit in (1) is negative, proving the local exchange failure.

## 4. Exact thickness-five transition

For h=2 the pair atoms are D(1)=2/3, D(4)=32/15, D(5)=-4/5. Define F_c(x)=0 for x<0, 1 for 0<x<c, 1/3 for c<x<4c, and 1/5 for x>4c. Values at the knots are unnecessary. This is the cumulative signed single-group profile. Consequently

    G_2(c,s)=(2/3)F_c(s-1)+(32/15)F_c(s-4)-(4/5)F_c(s-5).

For s<5 only positive terms can appear. For s>5 put y=s-5. If y>c, the negative term has magnitude at most 4/15, whereas the two positive terms total at least 14/25. If 0<y<c and y+1<4c, then F_c(y+1)>=1/3 and F_c(y+4)>=1/5; the resulting lower bound is 2/45>0. If 0<y<c and y+1>4c, both positive factors are 1/5 and the negative factor is 1. The value is 14/25-4/5=-6/25. This gives (2) and the precise threshold c<1/3.

## 5. Exact computation and scope

[Exact rational profile diagnostic](../sims/odd_local_sphere_profiles_agent23.py) checks 34 thickness values and 32,594 exact N=5 rational step intervals. [Exact GMP coefficient recurrence](../sims/odd_local_sphere_recurrence_agent23.cpp) obtains the finite witness without floating point or a large polynomial expansion. Compile with g++ -std=c++17 -O3 and link -lgmpxx -lgmp. The default m=6400 witness is fast. For N=5, use Q_0=1+2z+2z^2, Q_1=1+2z+z^2+z^3, Q_2=1+z+z^2+z^3+z^4. The coefficients A_j have common denominator [3]; clear the denominator in the product in (3) to [3]^3(1-z). Each term is a small numerator times F=prod Q_j^(p_j)/D, with D=[3]^3(1-z). If BF'=CF is obtained by the logarithmic derivative, B(0)=1, and f_n=[z^n]F, then

    n f_n=sum_(d>=1)(C_(d-1)-(n-d)B_d) f_(n-d), f_0=1,

with negative subscripts zero. Only a fixed-size ring of exact GMP integers is needed. The checker asserts every exact division. The normalized floor at m=6400 is -19, at m=12800 it is -145, consistent with the limit 8*5^3*(-6/25)=-240. Independent direct Kronecker evaluation agreed at m=100,200,400,800,1600 (floors 615,607,493,368,254). The recurrence does not establish a uniform finite cutoff.

The new theorem rules out a proof of ordinary N=5 rank-three sphere maximality based on monotone pairwise balancing at arbitrary widths. It does NOT establish failure of the globally balanced rank-three product at N=5, nor settle higher odd-rank sphere extrema. Formula (1) gives a finite exact spline for any fixed odd N, rank, and proportional spectator widths, exposing the remaining sign problem. No claim is made about unrestricted posets, phase-dependent ball balancing, or novelty beyond the scoped repository comparison.
