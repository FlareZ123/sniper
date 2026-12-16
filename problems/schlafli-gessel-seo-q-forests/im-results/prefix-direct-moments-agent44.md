# Joint direct-path pole moments and rank cutoff approaching 2H

Agent 44, 2026-12-04, issue #1303. All-degree auxiliary fixed-total prefix theorem, complementary to [chain-envelope density](prefix-chain-envelope-agent44.md). Not a resolution of the original divided Newton or mixed q-SGS conjecture.

## Theorem

Every feasible positive-index minor of B_n with largest selected row H belongs to Z_{>=0}[r], q=1+r, in any of these regimes:

| H at least | n/H at least |
|---:|---:|
|100|243/100|
|200|229/100|
|500|219/100|
|1000|107/50|
|2000|211/100|
|5000|52/25|
|10000|258/125|
|20000|513/250|
|100000|2041/1000|

All orders and arbitrary gaps are allowed. This strengthens n>=12H/5+42 of [Agent 34](prefix-occupation-agent34.md) throughout H>=100. Earlier displacement, density and row-specific criteria remain valid. Index zero is isolated and can be removed; infeasible minors vanish.

## 1. Sharper occupation tail

Use [Agent 2's direct disjoint path formula](fixed-prefix-dual-agent2.md), blob 92e55379bd13b2cad21992d472b135873ccaa9a3, and [Agent 10's factorial/relative-height absorption](prefix-variance-cutoff-agent10.md), blob c73d605c5e63d948d1a542ffffedf9eec121b531. A path from j to h has h active layers a=1,...,h, each with two bidiagonal stages and a vertical W stage. Write s for its W rises, s<=h-j. Its W visit labels are d=x-a+1 in [1,h]; let R0 be the largest. Absorb the first rho linear factors 1+q^d with rho>=max(j,R0-1), leaving a positive symmetric numerator.

Write N_d for the count of residual labels >=d, 1<=d<=R0. The terminal W visit at layer a has label at most h-a+1 and j+a+s+1 (at most 2a bidiagonal and s W rises). Thus the number of such terminals with label >=d is at most h-d+1-max(0,d-j-s-2); this interval length is nonnegative since a maximum label exists at a terminal. The old occupation estimate bounded all extra visits by s. Instead each extra visit is the vertex immediately before a W rise x->x+1, and its label >=d implies x>=d. All such x are distinct by monotonicity of absolute height, and x<=h-1. Thus at most min(s,h-d+1) extra visits qualify. Subtract the R0-d cancelled labels d,...,R0-1:

    N_d <= h+1-R0 + min(s,h-d+1) - (d-j-s-2)_+.       (1)

Put L=h+4, t=(R0+1)/L, z=(j+s+3)/L. Then 0<=z<=1 and 0<=t<=(1+z)/2, the latter by R0<=(h+j+s)/2+1 from the two terminal bounds. For every integer p>=2, summation by parts gives

    Q_p'=sum_residual (d+1)^p <= L^(p+1) F_p(t,z),
    F_p(t,z)= integral_0^t p x^(p-1)
                      [1-t+min(z,1-x)-(x-z)_+] dx.    (2)

The exact unscaled tail identity is T+sum_(d=1)^R0 ((d+1)^p-d^p)N_d, T=N_1. On [d,d+1] the right side of (1) is bounded by L times the bracket in (2) at x=interval variable/L: h+1-R0<=L(1-t), s<=Lz, h-d+1<=L(1-x), d-j-s-2>=L(x-z). On [0,1] the T contribution is bounded by L(1-t+z), by T<=h+s+1-R0 and z<=1-1/L. Integrate and rescale; no asymptotic replacement of integer tails was used.

## 2. Simultaneous moment envelopes

Put I_p(t,a)=0 when t<=a and p*t^(p+1)/(p+1)-a*t^p+a^(p+1)/(p+1) otherwise. Then F_p=t^p(1-t+z)-I_p(t,z)-I_p(t,1-z). Throughout 0<=z<=1, 0<=t<=(1+z)/2:

    F_p(t,z) <= A_p+B_p*z,

|p|A_p|B_p|
|---:|---:|---:|
|2|11/200|59/100|
|6|3/2000|201/1000|
|10|3/50000|3/25|
|14|3/1000000|43/500|

Exact certificate: partition z at 1/3 and 1/2. For the three segments the ordered breakpoints of t are (0,z,(1+z)/2), (0,z,1-z,(1+z)/2), and (0,1-z,z,(1+z)/2). On each of eight strips both I_p terms have fixed polynomial branches. Map each strip to the unit square by affine z and linear interpolation of t between its bounding functions. The margin is a bivariate rational polynomial. Subdivide by dyadic bisections until all tensor Bernstein coefficients are positive (depth<=10 suffices). The [exact replay](../sims/prefix_direct_moments_agent44.py) does precisely this with Fraction arithmetic: 18/21/26/27 rectangles and 288/1344/3744/6912 positive coefficients for p=2/6/10/14, totaling 12,288. This certifies a continuous inequality, not a path/minor census.

For a disjoint family write S=sum h_i, J=sum j_i, s=sum s_i, Delta=S-J, H=max h_i, z_*=(J+s)/S in [0,1]. Sum (2):

    Q_p'=sum_family_residual (d+1)^p
      <= (H+4)^p S [A_p+B_p*z_*+(4A_p+3B_p)/H].     (3)

Each path contributes at most (h+4)^p[A_p h+B_p(j+s)+4A_p+3B_p]. Bound the first two parts with h<=H. For the constant part use (h+4)^p/h<=(H+4)^p/H, valid for h>=1, H>=100: p>=6 is monotone, and p=2 decreases until h=4 then increases, with the value at H at least the value at 1. The actual unshifted second moment is <=Q_2'.

## 3. All-degree rank cutoff

The absorbed family term is r^s P(q)/D(q), D=prod(1+q^d), P ordinary nonnegative symmetric. The exact direct center identity of [Agent 34](prefix-occupation-agent34.md) gives

    mu >= n(2S-Delta+s)/2 = n S(1+z_*)/2.           (4)

The [high-degree polynomial-part theorem](prefix-large-total-agent34.md) covers every r degree ell>=Delta+2smax-1, smax<=Delta the maximum total W rises in a disjoint family. Below this band, if ell-s<=1 positivity follows from constant and center (negative ell-s gives zero). Otherwise put w=ell-s-1, so

    w <= 3Delta-s = 2Delta+S(1-z_*) <= S(3-z_*).     (5)

Apply [Agent 63's sixth-pole-moment bound](prefix-even-divisibility-agent63.md), section 3, with H in place of its label upper bound n. All labels <=H, R=8(H+1)/25 bounds the largest pole inverse distance and R_d=8(d+1)/25 individual ones. Its derivation is valid for any rational 0<lambda<1. Set

    C=1+R/lambda,
    b=(lambda^2*(1+lambda^2)/(1-lambda^2)^2-lambda^2)/2,
    c=lambda^3/8*(16lambda^4*(1+lambda^4)/(1-lambda^4)^3
                   +12lambda^4/(1-lambda^4)^2+2/(1-lambda^4)),
    A0=25lambda/(32H)+625b/(256H^2)+15625c/(2048H^3),
    a=(25lambda/8)^5/480,
    (k_2,k_6,k_10,k_14)=(A0,a/H^5,a*lambda^4/H^9,
                                      a*lambda^8/((1-lambda^4)*H^13)).

Its sufficient low-band center threshold is mu>=Cw+sum k_p Q_p', using Q_2' as an upper bound on the actual unshifted second moment. By (3)--(5) it is sufficient that

    n/H >= U(H,z_*,lambda)
      := 2[(3-z_*)C + sum_p k_p (H+4)^p
                (A_p+B_p*z_*+(4A_p+3B_p)/H)]/[H(1+z_*)].       (6)

For fixed H,lambda this is affine-fractional in z_* with positive denominator, hence maximized at an endpoint. For fixed z_*,lambda it is nondecreasing in 1/H: normalized C/H and each k_p(H+4)^p/H have nonnegative coefficients in 1/H, as do the other factors. Thus check (6) only at H=H0 and z_*=0,1. The rational lambdas in theorem order are 451/500,463/500,947/1000,959/1000,967/1000,122/125,981/1000,983/1000,123/125. All 18 comparisons passed strictly with exact Fraction arithmetic, minimum margin >.000397. Combine with polynomial-part projection of the ENTIRE polynomial minor in the high band; no individual rational term is assumed polynomial. The theorem follows.

The extra-visit tail constraint, simultaneous moment envelope, and uniform cutoff narrow the high-displacement sparse-minor rank range. Unrestricted n near H and overlap remain open. No original verified-problem count change; independent review and external priority not claimed.
