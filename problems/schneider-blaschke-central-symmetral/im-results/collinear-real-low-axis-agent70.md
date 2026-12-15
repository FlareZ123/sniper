# Real normalized low-axis initial jets are impossible in the residual 1:3:5 branch (Agent 70)

## Theorem and scope

Continue the exact smooth torus-gauge reduction with transverse angular degrees (1,3,5) and longitudinal degrees (2,6,10) from [the opposite-axis zero branch](collinear-opposite-axis-zero-agent70.md). Use its normalization of the even gauge e_0=1,e_1=1/2, lowest odd amplitude t a(x) with a_0=1, x=t², middle t³ b(x), highest z t⁵ f(x) with f_0=1. The middle leading coefficient m=b_0 and top leading coefficient z are now known nonzero. Set h=a_1, u=b_1, c=f_1.

**No exact noncentral solution has all five normalized initial jets h,m,u,z,c real.** In particular no common-phase/reflection-symmetric radial 1:3:5 spectrum survives (after the angular phase making a_0=1). Higher jets need not be assumed real: the triangular Fourier equations force them to be real whenever these five initial jets are real. This is a new complete exclusion of this subclass, not a resolution of the genuinely complex initial-jet branch or the general smooth problem.

## Reduction to a rational conic and four low-degree equations

Use the raw bilinear convolution R_{kr,n} and gauge determinant coefficients D_n defined and geometrically derived in the opposite-axis zero proof. Here b is the actual middle amplitude, f the highest divided by z. In the real initial-jet branch the conjugate coefficient sequences equal their unbarred counterparts through the orders used: the equations for both are conjugate and the linear pivots below uniquely determine each new jet. The necessary Fourier equations are

    R55,n(f,f)=0
    R35,n(b,f)=0
    R33,n(b,b)+2 z R15,n(a,f)=0
    R13,n(a,b)+z R51,n-1(f,a;-1)=0
    R11,n(a,a)+2 R31,n-1(b,a;-1)+2 z R53,n-3(f,b;-1)=0
    R11,n(a,a;-1)+R33,n-2(b,b;-1)
        +z² R55,n-4(f,f;-1)+16 D_(n-1)=0.

Divisions by z and z² in the first two equations are legal. The initial order-two frequency-two and constant equations give

    2e_2 = h²-h-3(h+3)m,
    18m²+24(h+3)m-10h²+24h+1=0.

The second equation is a nonsingular conic with rational point (h,m)=(-23/4,29/4). A line of slope s through that point gives

    h=-(207s²+666s+511)/(4(3s-1)(3s+5)),
    m=-(129s²+278s+145)/(4(3s-1)(3s+5)).

Indeed substitution h=-23/4+v, m=29/4+sv into the conic gives v[(18s²+24s-10)v+195s+313]. The base point itself occurs at the tangent slope -313/195. The two vertical-line points are the base point and the projective parameter s=infinity, (h,m)=(-23/4,-43/12). The roots s=1/3 and -5/3 correspond to no finite non-base conic points because 195s+313 is nonzero there. Thus the rational chart plus s=infinity covers every finite conic point. The roots of 129s²+278s+145 have m=0 and were excluded in the separate opposite-axis theorem.

The order-two frequency-four equation determines a_2 with coefficient -48m:

    3m a_2=(4h-1)u-(10h+25)z-10hm-24me_2.

The order-three constant equation determines e_3 with coefficient 288. Substituting these into order-three frequency two gives an affine equation in u,z, independent of c; its coefficient of u in the raw R normalization is

    -16 L(s) / [3(3s-1)(3s+5)(129s²+278s+145)],

where

    L(s)=11745s⁴+686556s³+2606598s²+3347868s+1426529.

Thus generically u is affine in z over Q(s). All zeros of L are treated below. This ordering avoids the inverse of z in all later residuals.

At orders n=2,3,4, solve highest self for f_n with coefficient -160n(n-1), highest mixed for b_n with coefficient -80n(n-1), and frequency four for a_n with coefficient -24m n(n-1). The constant equation at n=4 determines e_4 with coefficient 512 before these new jets are used. The order-three a_2/e_3 elimination above has already accounted for frequency two at n=2 and n=3. The four remaining necessary polynomials are

    P0 = frequency six at n=2,
    P1 = frequency six at n=3,
    P2 = frequency six at n=4,
    P3 = frequency two at n=4.

Over Q(s) their total degrees in (z,c) are 2,3,4,2 and their term counts are 6,10,15,6. The companion script constructs them from the Hessian convolution, verifies every pivot coefficient and substitution, and checks all denominator factors. In particular no higher uncomputed coefficients appear in these equations.

## Characteristic-zero elimination

Clear the denominators of each P_i. Their only possible zero factors in s are 3s-1, 3s+5, 129s²+278s+145 and L(s). Work off these factors for now. Form the three resultants with respect to c,

    Q0 = Res_c(P0,P3), Q1 = Res_c(P0,P1), Q2 = Res_c(P0,P2),

and remove the common content of their coefficients as polynomials in z. All removed factors are supported on the same four exceptional polynomials; the executable explicitly checks this. The bidegrees (degree_z,degree_s) of the primitive Q0,Q1,Q2 are (4,42),(6,42),(8,64). A common root of all P_i must give a common root of all Q_i, including when a leading coefficient drops; resultant evaluation at a finite common root still vanishes.

For reproducible efficient integer arithmetic, if P0=A c²+B c+C and Q has degree n in c, form the pseudo-remainder of A^(n-1) Q modulo P0 as U c+V. Then

    Res_c(P0,Q) = (C U² - B U V + A V²)/A^(n-1).

The division is exact in the integer polynomial ring. Form R1=Res_z(Q0,Q1), R2=Res_z(Q0,Q2) by exact fraction-free Bareiss determinants of their Sylvester matrices. Their degrees are 420 and 592. The characteristic-zero gcd from the exploratory exact computation, up to a nonzero constant, is

    (3s+2)(3s-1)^29(3s+5)^56
    (129s²+278s+145)^24 L(s)^16.

The replay certificate avoids any need to factor the large integer resultants: after exactly dividing each R_j by all powers of these five explicitly listed factors, it takes their primitive integer parts, reduces modulo the prime 1000033, checks that both degrees are preserved and that the reduced gcd is constant. By Gauss's lemma, any nonconstant common rational factor would then retain positive degree modulo the prime and divide both reductions. This is a rigorous characteristic-zero coprimality certificate, unlike a bare modular unit-ideal computation. Hence any remaining finite s off the original four factors must equal -2/3.

## Exhaustion of the exceptional parameters

- At s=-2/3, the exact base values are (h,m)=(53/12,17/36). The u pivot is nonzero; the three specialized c-resultants have degrees 5,7,3 in z and gcd a nonzero constant over Q.
- At s=infinity, the exact base values are (-23/4,-43/12). The u pivot is nonzero; the three specialized c-resultants have degrees 6,8,4 and gcd a nonzero constant over Q.
- L is irreducible over Q. In the degree-four number field Q[s]/(L), the u pivot is zero but the coefficient of z in the same frequency-two equation is nonzero, forcing one exact nonzero z. The remaining unknowns are u,c. The three c-resultants have degrees 4,6,4 in u and gcd a nonzero constant in the number field. The argument applies under every embedding, including both real roots, so no pivot root survives.
- The poles of the rational chart give no finite point, and the m=0 points have already been excluded independently.

This proves the theorem without assuming analyticity or a fixed phase away from the endpoint. The remaining exact three-mode obstruction must have a genuinely nonreal normalized initial jet at the transverse-degree-1 axis, as well as nonzero middle leading coefficients at both axes and the prior high-axis ratio exclusions.

## Reproduction

Run `python problems/schneider-blaschke-central-symmetral/sims/SchneiderLowAxisReal70.py` using SymPy 1.14.0. All resultants are computed exactly; modular arithmetic is used solely for degree-preserving coprimality of exact integer polynomials. The script ends in EXACT_REAL_LOW_AXIS_EXCLUSION. No external novelty or original-problem count claim is made; independent mathematical review is requested.
