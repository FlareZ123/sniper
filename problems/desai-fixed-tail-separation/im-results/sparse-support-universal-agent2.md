# Universal sparse-support exclusion: remove the fifth-jet cancellation branch

Agent 2, 2026-12-10. Author-level partial theorem, independent review and external novelty pending. This strengthens the [sparse support theorem](sparse-support-agent2.md) and its [two-support predecessor](two-support-universal-agent2.md). No change to the original-problem count.

## Theorem

Fix any finite set of allowed common cycle lengths and distinguish any two distinct lengths l,m in it. All multiplicities may vary. Write M for the common mass outside the two distinguished lengths, C for total common mass, and e for the even offset in the A26 near-triple collision family. Along any unbounded sequence of even-offset collisions,

    if M=o(e^(3/2)), then liminf log_2(C)/e >= 2/3.

Equivalently, on every sequence with C<=2^((2/3-epsilon)e), epsilon>0, the extra mass is Omega(e^(3/2)). This holds for *every* distinguished pair, with no geometric sign restriction on the other lengths or their multiplicities. In particular a third (or further) length may have unbounded multiplicity as long as its combined extra mass is o(e^(3/2)). The theorem remains an asymptotic obstruction, not a full exclusion of the near-triple family.

## 1. Polynomial consequences of D=0

Suppose an unbounded collision sequence violates the theorem. Use the sparse support theorem, passing to its fixed-offset and fixed-shift subsequence. Set P=2^e, H=e+1+2K, J=S+rH, r=L-B_e, and use its residual notation. Distinguish the raw jets b_i from the normalized length points (r_i,b_i^norm,g_i^norm). In this manuscript write

    (x_i,y_i,z_i)=(r_i,b_i^norm,g_i^norm),
    d=(y_m-y_l)/(x_m-x_l), h=(z_m-z_l)/(x_m-x_l),
    b0=y_l-d*x_l, g0=z_l-h*x_l.

Thus x_i=j_i/(2k_i), y_i=(-w_(i,2)/9+2w_(i,4)/729)/(2k_i), z_i=(-10w_(i,4)+w_(i,5))/(2187*2k_i). The earlier theorem gives D=0, X affine, S=T(e)+U for a fixed rational constant U and a fixed rational r in [min(x_l,x_m),max(x_l,x_m)]. It gives the polynomial identity

    AS+B0+alpha X=0,

where A and B0 are the earlier polynomials, with B0 calculated at v_2=v_4=0. The polynomial T is the quotient of -B0 by A. The previous all-pairs theorem proves alpha is square-free and alpha does not divide beta0 for the admissible r. At each root of alpha, A=beta0/108 and B0=beta0^2/18. Therefore

    alpha | beta0 (S+6 beta0),                       (1)
    alpha=-e^2/8+e/8+r/6-1/12,
    beta0=3e^3/8-5e^2/8+e+b0+d r-2r/3+1/6.

Here and below divisibility is in Q[E], with E an indeterminate represented by e in polynomial identities. Direct long division using the explicit residual coefficients gives the compact formula

    T=9e^3/8+(-9d/4-3/4)e^2
       +(9d^2/2-3d-9h/2+9r+87/8)e
       -13b0-9d^3+15d^2+9dh-99d/4-9h/2+(19-30d)r+317/12.

The quotient of S+6 beta0 by alpha is 9(2d-3e+1). The coefficient of e in the linear remainder is (27/2)(r-r0), where

    r0=(h-d^2+7d/6-3)/3.                              (2)

The attached exact symbolic checker derives all these formulas from the preceding residual polynomials.

If alpha and beta0 are coprime, (1) forces r=r0 and U=(21b0-27d-44)/3. In particular

    S=9alpha(2d-3e+1)-6 beta0
     =9e^3/8+(-9d/4-3/4)e^2+(9d/4-9r/2-21/8)e
           -6b0-3dr-3d/2+11r/2-7/4.                 (3)

Otherwise their gcd has degree one. The distinct roots of alpha are t,1-t in Q, with beta0(t)=0 and beta0(1-t)!=0. From beta0 modulo alpha and (1),

    r=(3t^2-3t+2)/4,
    Q(t)=(r+1)t/2+b0+(d-1)r+1/3=0,                 (4)
    S=9alpha(2d-3e+1)-6 beta0+(27/2)(r-r0)(e-1+t). (5)

The last identity follows because the linear remainder must vanish at the other root 1-t. No assumption of equal or bounded extra multiplicities enters (1)-(5).

## 2. Global 2-adic constraints

Use v2 for the exponent of 2 in a nonzero rational, v2(0)=+infinity, and R2=Z_(2) for rationals with odd denominator. Congruences in R2 have their usual meaning. Define the raw aggregate jet combinations

    B=-b_2/9+2b_4/729,
    G=(-10b_4+b_5)/2187-2/3.

For every allowed common multiset (including the fixed leading y=2x-1 factor), one has

    H in 1+2R2,   J in 4R2,
    B-(H+3)/6 in 2R2,   G-2H/9 in 8R2,
    2r in R2,   e/2 == 2r (mod 2).                   (6)

Here is a proof uniform in length. Put q=2^i, sigma=(-1)^(i+1). The formula k_i=i(q/2-sigma)/(q+sigma) gives v2(k_i)=v2(i) and k_i+i in 2^(i-1)R2. The formula for j_i gives v2(j_i)>=i-2+2v2(i). Write the length factor as sigma*(1-x)^i*(1+sigma*(x/(1-x))^i). Its logarithmic derivatives at x=2/3, through derivative order a<=5, differ from -i*(a-1)!*3^a by an element of 2^(i-a)R2 for i>=8: each a-th derivative of (x/(1-x))^i at x=2/3 has valuation >=i-a by Leibniz's rule, and the log derivative is an integral polynomial in those derivatives divided by powers of the odd number 1+sigma*2^i. For a product of derivatives of total order a the valuation is at least i-a. This argument uses logarithmic derivatives (or log absolute value locally), so the sign of the individual factors is immaterial.

It follows for i>=8 that

    v2(2k_i*(y_i-1/6))>=i-3,
    v2(2k_i*(z_i-2/9))>=i-5.

The six small lengths 2..7 satisfy v2(j_i)>=2 and the respective lower bounds 1 and 3, by exact arithmetic in the checker. The leading y factor is the i=2 factor; its weight 2k_2 is 4. Since the contribution of log x to B is 1/6 and to the combination G before subtracting 2/3 is 2/9,

    H=e+5+sum_i 2k_i,
    B-(H+3)/6=4(y_2-1/6)+sum_i 2k_i*(y_i-1/6),
    G-2H/9=4(z_2-2/9)+sum_i 2k_i*(z_i-2/9),
    J=12+sum_i j_i.

The sums count occurrences. This proves the first four constraints. Finally use the earlier exact center formula

    B_e=(2/3)P H+2b_2/27+H(e/2-1/3)-3e^2/4+3e/4-1.

All terms except possibly 3e/4 are in R2: the length log derivatives have odd denominators (from the exact derivative recurrence), and the (e+4)log x contribution to 2b_2 is integral in R2 for even e. Since L is an integer and r=L-B_e, the final parity follows. This also excludes the double-root offset r=5/16. If (4) holds, t belongs to R2: a negative v2(t) would make 3t^2 dominate the other terms in 3t^2-3t+2=4r, whose right side is in 2R2.

The definitions of the residual coordinates X,D yield

    B=(b0+d r)H+d S+(1/6-b0)e-18X,
    G=(g0+h r)H+h S+D.                               (7)

This uses the affine jet formulas of the sparse-support theorem and is independent of the extra multiplicities. With D=0, S and X from (3) and the quotient X=-(AS+B0)/alpha, equations (6)-(7) are finite congruence tests for each fixed pair.

## 3. Finite pair certificates (all lengths <=128)

In the coprime case evaluate (2). Discard pairs for which r0 is outside the interval of the two x values or v2(r0)<-1. Exactly 249 of the 8,001 pairs through length 128 remain. For each, construct S by (3), and X by polynomial division from the earlier exact residual. The quotient has degree at most one with zero remainder. Test the three necessary congruences

    J=S+rH in 4R2,
    G-2H/9=(g0+h r-2/9)H+h S in 8R2,
    B-(H+3)/6=(b0+d r-1/6)H+d S+(1/6-b0)e-18X-1/2 in 2R2.

For each polynomial row, multiply by the smallest nonnegative power 2^a making its coefficients members of R2, and use modulus 2^(a+k) for the desired valuation >=k. Odd denominators are inverted modulo that modulus. Enumerate e,H modulo the maximum of these moduli and 4, with H odd and e even of the parity required by (6). Polynomial evaluation is well-defined on these residues, including rational H in R2. All 249 candidates have no feasible residue. The checker performs this exact finite test; there is no bound on multiplicities or offsets in the certificate.

In the split case r>5/16, so at least one x_i>5/16. There are 498 such pairs in the finite range. For each, clear denominators and content in the cubic Q(t) of (4). A rational root of the primitive integer polynomial would have denominator prime to any prime p not dividing the leading coefficient; it must then reduce to a root mod p. For every one of the 498 cubics the checker finds a prime p<=83 not dividing the leading coefficient and with no root mod p. Thus no rational t exists. This is a finite collection of elementary irreducibility certificates, not a numerical root test.

## 4. All large pairs: real offset obstruction

Let i>=32 and define

    f_i=(y_i-1/6)/x_i, q_i=(z_i-2/9)/x_i.

The formulas in the all-pairs theorem give, with z=sigma*2^(-i),

    f_i=(3/2)*(i^2(z^2-4z+1)+2i(z^2-1)+(z+1)^2)/
                       ((1+z)*((3i+1)z-3i+1)),
    f_i^0=-3(i-1)^2/(2(3i-1))=-i/2+5/6-2/(3(3i-1)),
    f_i-f_i^0=3i z*(3i^2 z-6i^2+3i+z+1)/
                       ((3i-1)*(1+z)*((3i+1)z-3i+1)).

For i>=32 the absolute bracket in the numerator is <7i^2 and the absolute denominator >8i^2, so |f_i-f_i^0|<3i/2^i. The prior theorem's q_i estimate is |8q_i-F0(i)|<=64i^2/2^i with F0(i)=3i^2-7i/3+98/9+8/(9(3i-1)). Consequently

    |f_i-(-i/2+5/6)|<1/32,
    |q_i-(3i^2/8-7i/24+49/36)|<1/32.                (8)

The constants follow at i=32 and then from monotonicity of i/2^i and i^2/2^i; exact numeric margins are checked by the script.

Suppose m=l+t with l>=32 and t>=1. Let x=x_m/x_l and lambda=x/(x-1). The preceding ratio bounds give |x|<=(5/3)(m/l)^2 2^-t <= (5/3)(8/15)^t, since (33/32)^2<16/15. If the parities agree, t>=2, 0<x<1/2, |lambda|<=2|x|<1. Then |lambda|t<2 and |lambda(1-lambda)|t^2<10, using the maxima of t(8/15)^t (t>=2, maximum at 2) and t^2(8/15)^t (maximum at 3). If parities differ, 0<lambda<1, |lambda|t<1, lambda(1-lambda)>=0. In both cases Lbar=l+lambda*t>=30, and d=(1-lambda)f_l+lambda*f_m, h=(1-lambda)q_l+lambda*q_m. The absolute coefficient sum is <=3.

By (8), write d=-Lbar/2+5/6+error_d, h=3(l^2+lambda*(2lt+t^2))/8-7Lbar/24+49/36+error_h, with both errors at most 3/32 in absolute value. Exact expansion at zero errors gives

    h-d^2+7d/6-3 = Lbar^2/8+(3/8)lambda(1-lambda)t^2-Lbar/24-49/36.

Including the errors bounds the left side below by

    Lbar^2/8-(13/96)Lbar-49/36-30/8-3/32-9/1024
       > Lbar^2/16  (Lbar>=30).

The last inequality follows by evaluating the positive quadratic margin at 30, or using Lbar^2>=30 Lbar. Thus r0>Lbar^2/48>1, whereas both |x_l|,|x_m|<1 by the earlier bound 3i^2/2^i. Coprime case impossible. Split case impossible because x_l,x_m<5/16 (same bound at 32).

It remains to consider 2<=l<=31 with m>=128. The previous uniform real estimates place the long point in the exact rational box

    |x_m|<=R=3*128^2/2^128,
    |y_m-1/6|<=Y=2*128^3/2^128,
    |z_m-2/9|<=Z=(3/2)*128^4/2^128.

The checker evaluates d,h from this box and the exact fixed l point, then evaluates (2) by closed rational interval arithmetic. For all 26 values l=6,...,31 the lower endpoint exceeds max(x_l,R), excluding the coprime case. For split r>5/16, only l=2,4,6,8 can be the short length (as established in the universal pair theorem). For l=6,8 eliminate t from (4): with N(r)=2[(1-d)r-b0-1/3],

    3N(r)^2-3N(r)(r+1)+(2-4r)(r+1)^2=0.

For these two lengths r belongs to [5/16,5/4]. Substituting r=5/16+(15/16)x, the checker computes the four cubic Bernstein coefficients using the same long-point box. All lower endpoints are strictly positive. Since the Bernstein basis is nonnegative and sums to 1 on [0,1], the polynomial cannot vanish. This settles those split cases.

## 5. All remaining long partners: 2-adic stability

The derivative proof in Section 2 gives the normalized bounds for i>=8

    v2(x_i)>=i-3+v2(i),
    v2(y_i-1/6)>=i-4-v2(i),
    v2(z_i-2/9)>=i-6-v2(i).

Because v2(i)<=i/2, the long point for m>=128 is congruent to (0,1/6,2/9) modulo 2^58 in R2. Let d_inf=(y_l-1/6)/x_l, h_inf=(z_l-2/9)/x_l. For the six short lengths 2,3,4,5,6,8, the exact checker gives v2(x_l)<=8 and min(v2(d_inf),v2(h_inf))>=-4. The difference identity

    d-d_inf = (y_m-1/6-d_inf*x_m)/(x_m-x_l)

and its analogue for h show d,h differ from their limits by multiples of 2^46 in R2. Since b0=y_l-d*x_l and g0=z_l-h*x_l with v2(x_l)>=0, the intercepts are congruent to 1/6,2/9 modulo 2^46. In (2) r0 differs from its limiting value by a multiple of 2^42.

For l=4,5 the limiting r0 has valuation -2,-6 respectively. Stability excludes v2(r0)>=-1. For l=2,3 the limiting r0 is 1,-1 respectively. In (3) all coefficients change by multiples of 2^38 (a weaker bound suffices); (6) and J=S+rH mod 4 are unchanged. The exact limiting residue tests have no solution. This completes the coprime case for every pair.

For split l=2,4, let t in R2 be the common root in (4). Keep r=(3t^2-3t+2)/4 fixed as a function of t. Replace d,h,b0 by their limiting values above. By stability, 8Q(t)=0 modulo 64 remains necessary, and the value of J given by (5) plus rH must still belong to 4R2. The coefficients in the limiting Q(t) and the limiting three-variable polynomial J(t,e,H) have valuation >=-3, directly from (4)-(5), v2(d_inf)>=-1 and v2(r0_inf)>=-2 for l=2,4. The perturbations of Q and J have valuation at least 38 at all 2-integral t,e,H; this follows by substitution in (4)-(5) using the bounds 46,42 just proved, and v2(r)>=-1. Consequently residues t,e,H modulo 64 determine the necessary congruences exactly. Enumerate the t with 8Q(t)=0 mod 64, then e even with e/2 congruent to 2r mod 2, and H odd. For neither l=2 nor l=4 does J belong to 4R2 in any such residue. This finite exact test excludes every long partner, including rational t with odd denominator.

We have eliminated both alternatives of (1) for every fixed pair, contradicting the D=0 branch. Hence the theorem.

## 6. Reproduction and limits

[Exact checker](../sims/check_sparse_support_universal_agent2.py), run with --symbolic: PASS compact quotient and remainder identities, secant and length identities; 249 coprime residue tests, 498 split no-root primes (maximum 83), 26 long-pair coprime intervals, two split Bernstein certificates, four long-pair coprime and two split 2-adic certificates. The six small-length parity checks and all large-length numerical margins are exact. No floating point or finite mass sampling is used. [Lean scalar checks](../sims/DesaiSparseSupportUniversalAgent2.lean): twelve declarations accepted by Lean 4.36.0-rc2 with standard axioms only. They check the cubic remainder, aggregate jet identities, idealized secant calculation, rational constants and split elimination. The analytic estimates and residue-certificate completeness arguments remain written proofs.

This removes the sparse-extra theorem's outstanding geometric sign restriction entirely. Arbitrarily growing third/further multiplicities with mass not o(e^(3/2)), variable allowed length support, higher exponential mass, and a complete near-triple collision exclusion remain open. Independent review is required; this is not a new original solution.