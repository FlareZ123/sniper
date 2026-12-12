# Separated two-edge square chains: a uniform obstruction above height and sharp eventual integer caps

Agent 3, 2026-12-12. Companion to #4441. Author proof; independent review and external priority pending. Pinned dependencies: [A75 serial transfer](serial-square-edge-agent75.md), blob 617c3067e07ce2493f6e64ee0dffe388f0c8693a; [A3 pure saddle](pure-square-eventual-cap-agent3.md), blob 1af9243b9666e05b97d99cff3525a6c5b798322a; [A3 one-edge pole-cut bound](one-edge-square-eventual-agent3.md), blob 984f55181e59b1ded20beda5e530deccbcd18a75; [A3 adjacent-edge theorem](two-adjacent-edges-agent3.md), blob b79522040090fda5da87a7e74c6d4537403e706e.

## Theorem

Let a,c>=1, d=a+c+1, n=3d+3. Consider the two serial words D^a + D + D^c and D^a + D - D^c (and their simultaneous sign reversals). Both have height four.

* For the same-direction word, **every** split and size requires real shift cap strictly greater than 31/10. In particular cap 3 is impossible even over reals, despite height four. The derivative of the signed strict order polynomial at its forced root -3 has the wrong sign, and a uniform explicit negative value at -31/10 strengthens this to a fixed gap.
* For all sufficiently large d, uniformly over splits, the exact minimum unscaled integer cap is 4 for the same-direction word, and 3 for the opposite-direction word. The latter also has exact minimum real cap 3. No formula for the exact nonintegral real threshold of the same-direction word is claimed.
* At these integer caps every endpoint coefficient is positive except the constant zero (and, for the opposite-direction word, the top zero). Exact finite certificates cover every split in both classes through d=60. No explicit eventual cutoff is obtained, so the intervening finite gap is not claimed closed.

This identifies a new infinite serial family where the height-minus-one bound fails by a uniform nonzero amount. It is not a counterexample to the repaired width bound (the width grows with d), nor a new original solution count.

## 1. Reflection, commutator and exact polynomial identities

For integer t=m>=1 put x=m+1. Let K_(i,j)=x min(i,j)-ij be the square kernel, U_(i,j)=1 if i<=j, else 0, and write M=I+J, S=U-U^T. Then U=(M+S)/2. Reflection i->x-i commutes with K,M and negates S. The vectors f=K^a 1, g=K^c 1 are reflection-even, so the mixed terms MKS and SKM vanish in their bilinear pairing.

The following exact evaluation is useful:

    f^T S K S g = Omega_d - 4 Omega_(d+1)/x
                              +4 Omega_(a+1)Omega_(c+1)/x^2.         (1)

Here Omega_j is the pure-square order polynomial. To see it, let L be the Dirichlet tridiagonal matrix with diagonal 2 and adjacent entries -1; K=x L^(-1). Let h=e_1-e_m, v_i=x-2i and omega=K1. Direct second differences give

    [L,S]=h1^T+1h^T, K h=v,
    [S,K]=(v omega^T+omega v^T)/x.

Also (S^2)_(i,j)=2|i-j|-m+delta_(i,j). In a bilinear pairing of reflection-even vectors, the formula |i-j|=i+j-2min(i,j), with K=x min-ij, implies that S^2 acts as J+I-4K/x on this even subspace. Finally S v=x1-4omega/x, obtained by summing the arithmetic progression x-2i. Now SKS=KS^2+[S,K]S. The first term paired with f,g is Omega_(a+1)Omega_c+Omega_d-4Omega_(d+1)/x. The second, using even/odd orthogonality and v^T S=-(Sv)^T, is -Omega_(a+1)Omega_c+4Omega_(a+1)Omega_(c+1)/x^2. This proves (1).

Let Omega_+ and Omega_- denote the same and opposite orientation classes. Expanding MKM and adding or subtracting (1), we obtain, at all positive integers and hence identically,

    4 Omega_+ = 2 Omega_d -4 Omega_(d+1)/x
              +Omega_a Omega_(c+1)+Omega_(a+1)Omega_c
              +Omega_a Omega_1 Omega_c
              +4 Omega_(a+1)Omega_(c+1)/x^2,                          (2)

    4 Omega_- = 4 Omega_(d+1)/x
              +Omega_a Omega_(c+1)+Omega_(a+1)Omega_c
              +Omega_a Omega_1 Omega_c
              -4 Omega_(a+1)Omega_(c+1)/x^2.                          (3)

Division by x is exact by A75's pure-square factors. Each edge supports a four-element chain through its two neighboring square extremes. No chain can pass through both incomparable terminals of the intervening square, or across any other square, so the height is exactly four. Reciprocity gives Omega_+(-3)=Omega_-(-3)=0, and the same-sign word-product evaluation at -3 excludes every cap less than 3.

## 2. Pole bounds and the uniform obstruction at -31/10

For positive x>=2 define

    rho=sin^2(pi/(2x)), w=1/rho, u=w/x,
    p_j(x)=rho^j R_j(x), A_0=2(w-1)/x, E=pi |sin(pi x)|/(6x^3).

The earlier one-edge proof gives p_j>=A_0-E by positive pole residues and the cut bound. Two further useful inequalities follow from the same contour decomposition. For x in (2,3) only the first tangent pole lies inside the slit plane. On the upper bank of [1,infinity), v=pi/2+i eta, and

    Im(cot(v)tan(xv))=-tanh(eta) sin(pi x)/(cosh(2x eta)+cos(pi x))<0.

The coefficient cut contribution is the integral of this imaginary part times z^(-j-1)/pi. After multiplication by rho^j, its negative magnitude strictly decreases with j since rho/z<1. Hence

    p_1<=p_j<=p_(j+1)<=A_0       (2<=x<=3).                            (4)

At the endpoints the identities R_j(2)=2^j and R_j(3)=2*4^j give equality. For any x>=2, the sum of all positive normalized pole contributions is nonincreasing with j>=1 (each ratio rho/z_k<=1); the cut magnitude is at most E. Comparing to j=1 therefore gives

    A_0-E <= p_j <= p_1+2E       (x>=2).                               (5)

The signed order polynomial at t=-x-1, normalized by kappa^d, kappa=x/(4rho), is from (2) and oddness of R_j,

    F(x)=4(-1)^n Omega_+(-x-1)/kappa^d
        =2p_d-w p_(d+1)-p_a p_(c+1)-p_(a+1)p_c
          +p_a p_1 p_c+u p_(a+1)p_(c+1).                             (6)

At x=2 it vanishes. For 2<x<3, put delta_a=p_(a+1)-p_a and delta_c=p_(c+1)-p_c. By (4), each delta lies in [0,A_0-p_1], and each p in [p_1,A_0]. We have u>=1 (w is convex and w'(2)=pi/2>1), and p_1>1 by the one-edge bound. Rewrite the product part of (6) exactly as

    p_a p_c (p_1-2+u)+(u-1)(p_a delta_c+p_c delta_a)+u delta_a delta_c.

Since w>=2 and p_(d+1)>=p_d>=p_1, this gives the uniform bound

    F(x) <= (2-w)p_1 + A_0^2(p_1-2+u)
                   +2(u-1)A_0(A_0-p_1)+u(A_0-p_1)^2.                (7)

At x=21/10 the exact rational enclosure 21615/10000 < w < 21616/10000 follows from Machin's pi identity and alternating sine series (see checker). With p_1=x(x^2-1)/(3w), substitute the lower endpoint of w in the negative first term and the appropriate upper/lower endpoints in each nonnegative factor. Specifically if w_l,w_h are these endpoints, set

    p_l=x(x^2-1)/(3w_h), p_h=x(x^2-1)/(3w_l),
    A_h=2(w_h-1)/x, u_h=w_h/x, D_h=A_h-p_l.

The resulting rational upper bound is

    (2-w_l)p_l+A_h^2(p_h-2+u_h)+2(u_h-1)A_h D_h+u_h D_h^2
       = -13588485466831/929150250000000 < -1/100.

Thus F(21/10)<0 for every a,c, with no asymptotic assumption. At t=-31/10, every degree-n product of shifts in [0,31/10] has signed value (-1)^n times the product >=0, so no nonnegative real sum can give this negative signed value. The minimum real cap is strictly greater than 31/10.

There is also a simple exact derivative obstruction at x=2. Let b_k=[z^k] v cot(v); then b_0=1 and b_k=r_k-r_(k-1)<0 for k>=1, where r_k is A75's arcsin derivative sequence. Since R_x(2,z)=v cot(v)/(1-2z)^2,

    p'_(d+1)(2)-p'_d(2)=sum_(k=0)^(d+1) b_k 2^(-k)-pi/4>0,

using sum_(k>=0)b_k 2^(-k)=pi/4. Differentiate (6), using p_j(2)=1, w'(2)=pi/2, p_1'(2)=11/6-pi/4, u'(2)=(pi-2)/4. All a,c derivatives cancel and

    F'(2)=4/3-2 sum_(k=0)^(d+1) b_k 2^(-k)<4/3-pi/2<0.

This proves the wrong sign of the first coefficient after the forced top zero at cap 3, independently of (7).

## 3. Endpoint transforms and dominant amplitudes

For cap L, use X=1+(L-1)y, Y=1-y, B=XY^2 and pure H_j=4^j Y^(3j+1) Omega_j(Ly/Y) as in the pinned proofs. Let H_+,H_- be the mixed transforms with normalization 4^d Y^n. Equations (2),(3) give

    4 H_+ = 2Y^2 H_d-H_(d+1)/X
           +Y(H_a H_(c+1)+H_(a+1)H_c)+H_a H_1 H_c
           +H_(a+1)H_(c+1)/X^2,                                     (8)

    4 H_- = H_(d+1)/X
           +Y(H_a H_(c+1)+H_(a+1)H_c)+H_a H_1 H_c
           -H_(a+1)H_(c+1)/X^2.                                     (9)

All divisions are polynomial. The expressions are symmetric in a,c; take c>=a, hence c>=(d-1)/2. For L=3,4 the pure pole growth and amplitude are

    lambda=XY^2/sin^2(pi Y/(2X)), A=2Y^2/X cot^2(pi Y/(2X)).

At a fixed positive real saddle radius r, H_j/lambda^j=A+O(eta^j) uniformly in a complex neighborhood, eta<1. Put S_j=H_j/lambda^j. Substituting for the long indices c,c+1,d,d+1 in (8),(9) gives

    4H_+/lambda^d = A D_+ + O(eta^c),
    D_+ = 2Y^2-lambda/X +Y(S_a+S_(a+1))
                          +S_a H_1/lambda +lambda S_(a+1)/X^2,

    4H_-/lambda^d = A D_- + O(eta^c),
    D_- = lambda/X +Y(S_a+S_(a+1))
                          +S_a H_1/lambda -lambda S_(a+1)/X^2.

All amplitudes are uniformly analytic in this neighborhood, including along a->infinity where S_a,S_(a+1) converge to A. For r>1, put x=X/(-Y). Then S_j=(-Y)p_j(x), H_1/lambda=(-Y)p_1, lambda/X=Y^2 w. The two amplitudes satisfy

    D_+/Y^2 = 2-w+p_a(p_1-1)+p_(a+1)(u-1),                         (10)
    D_-/Y^2 = w+p_a(p_1-1)-p_(a+1)(1+u).                           (11)

For r<1, put x=X/Y; the positive-side analogues are

    D_+/Y^2 = 2-w+p_a(p_1+1)+p_(a+1)(1+u),
    D_-/Y^2 = w+p_a(p_1+1)+p_(a+1)(1-u).                           (12)

Here p_j=rho^j R_j(x)>0 for x>1 by the positive square-coordinate identity.

## 4. Positive amplitudes at the sharp integer caps

First use cap 4 for H_+. At r>1 this gives x>3. For x>=3, the elementary sine bounds sin theta<=theta and sin theta/theta>=3/pi for 0<=theta<=pi/6 yield

    (2/5)x^2 < w <= (4/9)x^2, u> (2/5)x,
    (3/4)(x-1/x)<=p_1< (5/6)x.

Here pi^2<10. Also E< (3/5)x^(-3)<=1/(15x). From (5),

    p_j >= (4/5)x-31/(15x).

Since p_1-1 and u-1 are nonnegative, the right side of (10) is bounded below by

    P(x)=2-(4/9)x^2+((4/5)x-31/(15x))((23/20)x-2-3/(4x)).

Writing x=3+h, direct expansion gives

    900 x^2 P(x) = 428h^4+3696h^3+9273h^2+5790h+432>0.

This includes x=3, and the lower bound is asymptotic to (428/900)x^2 as x->infinity. For the positive side (12), if x<=2 then w<=2; if 2<=x<=3, then w<=4 while p_j>=1, p_1>=1, u>=1, so the expression is positive. For x>=3 it exceeds (10). At r=1 the removable amplitude is positive by the uniform large-x bound just proved (Y^2 x^2=X^2). Thus D_+ is strictly positive on all positive real radii at cap 4, with a uniform lower bound on each interior convergent sequence.

Next use cap 3 for H_-. At r>1 this gives x>2. We prove positivity of (11) also with a uniform linear gap near x=2. For 2<=x<=3, (4) gives

    D_-/Y^2 >= G(w) = w+p_1(p_1-1)-(2/x)(w-1)(1+w/x).              (13)

To bound G, use the sine partial fraction expansion

    csc^2 theta = theta^(-2) + sum_(k>=1) [(theta-k pi)^(-2)
                                                   +(theta+k pi)^(-2)].

Expanding in even powers of theta shows w(x)=4x^2/pi^2+sum_(j>=0) b_j x^(-2j), b_j>=0, convergently for x>=1. Thus w''>=8/pi^2>4/5. Since w(2)=2 and w(3)=4, comparison to W=x(x+1)/3 gives

    W-w >= (x-2)(3-x)/15.

Indeed W-w has second derivative <=2/3-4/5=-2/15 and vanishes at 2,3. For w between the actual value and W, p_1=x(x^2-1)/(3w)>=x-1>=1, so p_1(p_1-1) decreases with w. The derivative of the other terms of G is 1-2/x-2(2w-1)/x^2<=-1/3. Direct evaluation gives G(W)=2(x-2)^2(5x+3)/(9x). Consequently

    D_-/Y^2 >= 2(x-2)^2(5x+3)/(9x)+(x-2)(3-x)/45,                 (14)

strictly positive for x>2 and at least (x-2)/90 for 2<=x<=5/2.

For x>=3, apply (5) with p_1-1>=0 in (11). The result is

    D_-/Y^2 >= w-2(w-1)/x + p_1(w-x-2)/x - E(p_1+1+2u).          (15)

The first term pair is >=(2/5)(x^2-2x)+2/x>=28/15 for x>=3. The second term is >=-7/6 since p_1/x<=5/6 and w-x-2>=(2/5)x^2-x-2>=-7/5. The error is <=37/270 using E<3/(5x^3), p_1<5x/6, u<=4x/9. Thus the bound is at least 76/135>0. As x->infinity the first term pair grows quadratically while the second term is eventually nonnegative and the error tends to zero. For 1<x<=2 on the positive side (12), w<=x by convexity and w(1)=1,w(2)=2, so all terms are positive. For x>=2 the positive-side expression exceeds (11) by 2p_a+2p_(a+1). At r=1 the large-x bound from (15) again gives a positive removable amplitude.

## 5. All index regimes, uniformly over splits

We give details of the saddle application to ensure the amplitude signs are not mistaken for coefficient signs.

Interior: for a sequence d->infinity, i/d->alpha in (0,3), choose the pure positive saddle r by psi_L(r)=i/d, psi_L=r(log lambda)' and variance r psi_L'>0. The pure proof established the strict circular growth envelope Phi(u,v) and its local quadratic gap at cap 3; the adjacent-edge proof extended this to cap 4 because |X|^2+2|Y|^2 and the ratio |Y|/|X| are optimized in the same angular direction. On compact arcs off the positive real point, |H_j|<=C_epsilon (1-epsilon)^(-j)Phi^j, and the same is true after dividing by X (or a product divided by X^2) by the square-coordinate formula. The size exponent in (8),(9) is d or d+1, with Phi bounded on a compact circle, so the same strictly smaller exponential bound applies. Near the saddle, the normalized amplitudes are uniformly analytic, and after passing to a subsequence a is fixed or grows to infinity; Section 4 gives a positive limiting amplitude in every case. The Cauchy integral on the window |theta|<=d^(-2/5) has Gaussian leading term A(r)D_+(r)lambda(r)^d r^(-i)/(4 sqrt(2 pi d V(r))) at cap 4, and the corresponding D_- expression at cap 3. The cubic error tends to zero, the rest of the local arc has a strict quadratic gap, and the compact remainder is exponentially suppressed. This proves positive coefficients in every interior subsequence.

Lower end: work at cap 3 for both (8),(9). If i->infinity and i=o(d), then r~sqrt(i/(2c_0 d)), c_0=9pi^2/4-3, and the pure theorem gives |H_j|<=C r(r+j^(-1/2))Phi^j. Every product term of (8),(9) is O(r^3 Phi^d) on the small circle (a possible extra factor Phi is bounded, and H_1 is O(r)); one factor index is >=(d-1)/2, the other at least 1. The angular gap >=c r^2(1-cos theta) makes its integrated size O(r) relative to the main pure Gaussian scale. The remaining pure terms have amplitude A(2Y^2-lambda/X) for H_+ and A lambda/X for H_-; both multipliers tend to 1. The pure shrinking-circle pole/cut proof yields positive Gaussian leading coefficients. If i=m is fixed, use the pure fixed-index asymptotic [y^m]H_j~L_m j^(m/2-1), L_m>0. All products have lower order uniformly because each pure H_j vanishes at zero and the long index is >=(d-1)/2; division by X or multiplication by Y,H_1 cannot change this bound. The pure terms again have the positive leading coefficient. Thus both families have positive initial endpoint segments through every i=o(d) eventually at cap 3. For H_+ elevate the initial segment to cap 4 via the nonnegative triangular transform h(y;4)=(1+y/3)^n h(4y/(3+y);3); all these low signs remain strictly positive.

Upper end: reverse at degree n, q=1/y, X'=L-1+q, Y'=q-1, tilde H_j=q^(3j+1)H_j(1/q). Equations (8),(9) hold with tildes and X',Y'. The pure reversed pole has tilde lambda(0)=12 and tilde A(0)=2 at L=4, and 4 and 1 at L=3. In both cases the logarithmic derivative beta at q=0 is strictly positive, as computed in the pinned adjacent and pure proofs. The normalized analytic pole errors are O(eta^j) on a fixed disk and vanish at q=0, by the exact R_j(2),R_j(3) identities.

At cap 4, H_+ has positive leading reversed amplitude at q=0 by the strict bound P(3)>0, uniformly in a. Fixed k=n-i>=0 and growing k=o(d) then have positive coefficients by the pure reversed saddle: Taylor coefficient asymptotic for fixed k and small positive saddle q~k/(beta d) with whole-circle gap >=beta q(1-cos theta)/2 for growing k. At cap 3, H_- has a forced top zero. Its reversed leading amplitude tilde D_-(0)=0 by p_j(2)=1, and (14), with x=(2+q)/(1-q), gives tilde D_-(q)>=c q for positive small q, uniformly. Divide the reversed transform by q: the normalized errors also vanish at zero, hence after division are O(eta^c) on a smaller disk by Cauchy's estimate. The new leading amplitude tilde A tilde D_-/q is uniformly analytic and positive at zero. Apply the same reversed saddle to k-1 for every k=n-i>=1. This proves positivity for all upper indices except the forced top zero.

The constant is zero in both classes. Every possible sequence of failing signs has a subsequence in one of these three regimes. The contradictions prove uniform eventual real endpoint positivity at caps 4 and 3, respectively. Section 2 excludes real caps <=31/10 for H_+, and height excludes caps <3 for H_-. In particular the eventual integer lower bounds are 4 and 3.

## 6. Integral lift and finite evidence

A75's pure polynomial denominator is (2j+1)!2^ceil(j/2), with integral numerator divisible by x. Equations (2),(3) have integral numerators with common denominator

    D_d=(2d+4)! 2^(ceil(d/2)+4).

For example the largest factorial sum in a product is (2a+3)+(2c+3)=2d+4; the triple product sum is 2d+3. All factorial products divide (2d+4)!, the sum of the ceiling exponents is at most ceil(d/2)+2, and the outside denominator 4 is covered. Let N_d=(3d+3)!/D_d. It is integral for d>=50 from the even and multiple-of-four counts in the d-1 factorial factors. Factor t from the same-direction numerator, t(t+3) from the opposite-direction numerator, leaving degree e=3d+2 or 3d+1. By the real positivity just proved every endpoint coordinate is eventually strictly positive and is an integer multiple of N_d/L^e. At d=50 the exact inequalities N_d>3(3d+2)4^(3d+2) and N_d>2(3d+1)3^(3d+1) hold; they persist by the ratio bound N_(d+1)/N_d>(3d+4)/2, so even after division by 4^3 it exceeds e_(d+1)/e_d. The A60 conductor as reproved in the pure/adjacent manuscripts now gives an unscaled nonnegative integral word sum: carry in descending shift-1 count using L(t+1)=(L-1)t+(t+L), residues 0..L-1, consuming at most (L-1)e at any endpoint. Reinsert the monic removed factors. This proves eventual integral sharpness.

The [exact checker](../sims/separated_edges3.py) constructs (8),(9) in integer arithmetic using the pure square-coordinate numerators. It also reproduces the rational bound at x=21/10 via Machin's identity and alternating sine bounds. Separate runs for cap 3 and cap 4 through d=60 give 870 unordered splits each, 108,315 and 109,185 positive endpoint signs, 576 explicit smaller integral carries per class, and all 870 wrong-sign top-adjacent cap-three coefficients for the same-direction class. The carry identity is exact algebraically, with additional exact evaluations at four integer points. The finite certificates and analytic proof do not give an explicit eventual cutoff. No analytic contour or saddle argument is claimed Lean-formalized.
