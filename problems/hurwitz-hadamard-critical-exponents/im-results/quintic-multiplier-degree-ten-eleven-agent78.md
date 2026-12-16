# Sharp quintic finite multiplier exponent; degree-ten and eleven Hurwitz bounds

Agent 78, 2026-12-12 UTC. Complete author-level auxiliary classification and new partial results for the universal Hurwitz-power problem, with rigorous continuous certificates. Independent review and scoped priority clearance pending.

**Theorem 1.** For every positive-coefficient quintic h with five negative real roots (counting multiplicity), the diagonal map T_h,q(x^i)=h_i^q x^i on real polynomials of degree at most five preserves real-rootedness universally in h exactly for q in {0} union [1/2,infinity), among q>=0. For q>=1/2 its binomial symbol has five simple negative roots.

**Theorem 2.** For n=10,11, with E_n the universal positive coefficientwise Hurwitz-power set,

    {1} union [3/2,infinity) subset E_n subset {1} union (1791/1250,infinity).

Here 1791/1250=1.4328. The new lower inclusion uses Theorem 1 and the [sharp quartic multiplier theorem](quartic-multiplier-agent78.md), not the earlier E8/E9 sufficiency. The exclusion of exponents below P=log_3(9/2) is inherited from the earlier degree-eight obstruction; the new exclusion [P,1.4328] is independent of that sufficiency proof.

## 1. Quintic curvature

For ascending coefficients h0,...,h5 set a=h0 h2/h1^2, b=h1 h3/h2^2, c=h2 h4/h3^2, d=h3 h5/h4^2. Newton gives 0<a,d<=2/5, 0<b,c<=1/2. In addition,

    b <= 1/4 + a/4 + 3c/10.                            (1)

Clear denominators by 20 h1^2 h3^2 h2^2. The required polynomial is

    5 h0 h2 h3^2 h2^2 + 6 h2 h4 h1^2 h2^2
      -5(4 h1 h3-h2^2) h1^2 h3^2.

Normalize h5=1 and write its ordered root magnitudes as w,w+x,w+x+y,w+x+y+z,w+x+y+z+v, with w>0 and the other gaps nonnegative. Substitution of elementary symmetric coefficients yields exactly 5308 nonzero monomials of total degree 18, all strictly positive integers (minimum 5, maximum 74274222036). The complete expansion is certified by [quintic_curvature78.py](../sims/quintic_curvature78.py) (blob ef31edfd5aee1a1effcb56b183787322ba3d8581). This is an exact polynomial identity using integer dictionaries, not sampled numerical evidence. It proves (1) on the entire nonnegative orthant; reversal gives the analogous inequality for c with d,b in place of a,c.

## 2. Quintic symbol

For M(x)=sum_(i=0)^5 binom(5,i) h_i^q x^i with coefficients m_i, the consecutive inverse ratios are A=(2/5)a^q, B=(1/2)b^q, C=(1/2)c^q, D=(2/5)d^q. Throughout q>=1/2, A,D<0.26, B,C<0.36. We exhibit positive magnitudes r_L<r_2<r_3<r_R at which M(-r) has signs -,+,-,+. At zero and at sufficiently large r the signs are +,-, giving five simple negative roots.

For r_L=m1/(2m2), divide M(-r_L) by m1^2/m2 to get

    A-1/4-B/8+C B^2/16-D C^2 B^3/32.

If A<=1/4 this is negative since BC<1/4. Otherwise, A>1/4 implies a>25/64 and q<3/5 (since (2/5)^(8/5)<1/4). Normalize the inverse root magnitudes to sum one. Their elementary symmetric polynomials e2,e3 give a=e2, b=e3/e2^2. Their squared sum is 1-2a<7/32. Newton's identity e3=(1-3 sum_i u_i^2+2 sum_i u_i^3)/6 gives e3>11/192. Hence b>(11/192)/(2/5)^2=275/768>1/3 and B>(1/2)(1/3)^(3/5)>1/4. The displayed expression is at most 1/100-(1/4)(7/8)/8<0, using A<0.26 and BC<1/4. Reversal gives M(-r_R)>0 at r_R=2m3/m4 since degree five is odd.

For a middle sample r_2=k sqrt(m1/m3), with k in [7/10,13/10], divide by m2 r_2^2 to obtain

    F(A,B,C,D,k)=1-sqrt(B)(k+1/k)
                 + B(A/k^2+C k^2) - D C^2 B^(3/2) k^3.       (2)

It decreases in B on the entire ratio domain with other arguments fixed: differentiating in sqrt(B), the derivative is at most -2+2(0.6)(0.26/(0.7)^2+0.36(1.3)^2)<0. It also decreases in D. By (1) it is enough to replace B,D by

    Bstar=(1/2) min(1/2,1/4+a/4+3c/10)^q,
    Dstar=(2/5)(2/5)^q.                                (3)

For q>=1 we may use k=1 because Bstar<=1/4 and A+C-Dstar C^2 sqrt(Bstar)>0.

For 1/2<=q<=1, [quintic_symbol78.cpp](../sims/quintic_symbol78.cpp) certifies that at least one of the seven rational choices k=7/10,8/10,...,13/10 makes (2) strictly positive with (3), throughout 0<=a<=2/5,0<=c<=1/2 except the small corner a,c<=1/200 handled below. It evaluates exact mathematical expressions by outward-rounded intervals; see Section 5.

For the corner let s=a+c, 0<s<=1/100, and take k=1. If Bstar<=1/4 the sign is positive as above. Otherwise q<3/5 since bstar<=253/1000 and (253/1000)^(3/5)<1/2. By concavity of the fourth root,

    sqrt(Bstar) <= (1/2)(1+6s/5)^(1/4) <= 1/2+3s/20.

Also Dstar C sqrt(Bstar)<0.26*0.36*0.6<1/5, so A+C-Dstar C^2 sqrt(Bstar)>=(2/5)(a^q+c^q)>=(2/5)s^q. Equation (2) is at least -3s/10+s^(3/5)/10>0 because s^(2/5)<1/3 for s<=1/100. This handles the whole singular corner (s=0 is not an actual positive-coefficient quintic).

Apply the middle-sample result also to the reversed symbol, with some choice k' in [7/10,13/10]. Its positive value at k' sqrt(m4/m2) gives M(-r_3)<0 at r_3=(1/k') sqrt(m2/m4). The sample ordering is strict since

    r_2/r_L=2k/sqrt(B)>1,
    r_3/r_2=1/(k k' sqrt(BC))>1,
    r_R/r_3=2k'/sqrt(C)>1.

This proves all five simple negative symbol roots. The classical finite multiplier criterion (Polya-Schur/Schur-Szego) proves real-root preservation by T_h,q.

For sharpness take h=(x+epsilon)(x+1)^2(x+epsilon^(-1))^2. As epsilon decreases to zero, epsilon^2 h tends to x(x+1)^2. For each fixed 0<q<1/2, the symbol scaled by epsilon^(2q) tends to x(5+10*2^q x+10 x^2), whose quadratic factor has discriminant 100*4^q-200<0. Nonreal roots persist under coefficient convergence (Rouche on a small circle around either simple nonreal root). Thus even the input (1+x)^5 is not preserved. At q=0 the operator is the identity. This proves Theorem 1.

## 3. Root motion, common-factor reduction, and the upper inclusions

For q>=1/2 the quintic multiplier weights belong to an open set of preserving positive diagonal weights because their symbol has simple negative roots. Such a strict multiplier sends every real-rooted polynomial of degree at most five to a polynomial having no repeated nonzero root: if it had a repeated root, perturb just one weight at a nonzero coefficient, and scale about that root to see a nonreal pair appear for at least one sign of the arbitrarily small perturbation. This is the same local Rouche argument as in the quartic multiplier proof.

For g=(x+t)h, h negative-real-rooted quartic, write G=g^[p] for ordinary coefficientwise p-power and p=1+q. Then dG/dt=p D with D=T_g,q(h). The whole pencil G+lambda D=T_g,q((x+t+lambda)h) is real-rooted for all real lambda. G and D have simple negative roots, with no common root since otherwise a choice of lambda cancels the derivative there and creates a repeated nonzero root. The real-rooted pencil criterion gives strict interlacing, D(r)/G'(r)>0 at each root r of G, and strict increase in each powered root magnitude with t. The same proof applies to varying any of the five root magnitudes, including when input roots coincide.

Now let H=h^[p]. Its four roots are simple negative by the quartic multiplier theorem (q>=1/2>log_4(16/9)). As t tends to zero, G tends to x H, so its ordered root magnitudes tend to 0,R1,R2,R3,R4. As t tends to infinity, t^(-p)G tends to H, so its ordered magnitudes tend to R1,R2,R3,R4,infinity. The four bounded limits follow from simple root continuity; the fifth diverges because no other finite limit can be a root of H (simple roots already account for one root each). Strict root motion gives 0<S1<R1<S2<R2<S3<R3<S4<R4<S5 for every finite t>0.

A general observation eliminates the need for any convex face decomposition. For arbitrary strictly interlacing positive polynomials g of degree n+1 and h of degree n, write input magnitudes as s1<r1<s2<...<rn<s_(n+1). The degree-n polynomials obtained by removing the largest and smallest root magnitudes from g have ordered input root magnitudes strictly below and strictly above those of h, respectively. If powered degree-n magnitudes are strictly coordinatewise increasing, and every common-factor pair interlaces weakly after powering, both deletion polynomials have powered root magnitudes in the same n closed slots of g^[p]. Strict root motion places the magnitudes of h^[p] strictly between them in those slots. This yields strict interlacing for the original pair. Positive leading coefficient normalization commutes with the coefficient power up to a positive factor. In the present case n=4, required root motion is supplied by the quartic multiplier theorem and the common-factor property by the preceding limit argument. Hermite-Biehler gives E10 containing [3/2,infinity).

For degree eleven, the even and odd monic parts are degree-five polynomials with alternating input magnitudes r_i<s_i. Their difference in the orientation with positive coefficients is a degree-four polynomial interlacing both, by positivity of elementary symmetric functions and alternating signs at the two root sets. The just-proved degree-ten property puts the powered degree-five roots in the same five slots of the powered separator. The quintic root-motion theorem orders the corresponding roots strictly (move along the segment of ordered magnitude vectors). The result is required strict equal-degree interlacing, hence E11 contains [3/2,infinity). Exponent 1 is trivial.

The general observation also reduces the outstanding E10 interval to common-factor pairs alone: for p>=P use the quartic strict root motion from [the degree-nine proof](sharp-degree-nine-agent78.md) on distinct roots. Along an ordered straight segment of distinct root magnitude vectors no collision occurs. Conversely, universal E10 implies weak interlacing for every common-factor pair by continuity from strict pairs. Thus for those p, weak preservation for every common-factor pair with distinct positive root magnitudes suffices and is necessary. This reduction uses the existing E8-dependent root-motion proof only in the open interval p<3/2, not in the upper inclusions.

## 4. New obstruction up through p=1.4328

Take h=(1+x)^4, g=(x+t)h. Let p=1+q, u=4^q, v=6^q. The powered reciprocal quartic is H(x)=x^4+4u x^3+6v x^2+4u x+1. At x=-r, setting s=r+1/r gives s^2-4u s+6v-2=0. The certificate checks throughout q in [36907/100000,2705/6250] that the discriminant is positive and the smaller s-root s_- is strictly above 2. Thus H has four distinct negative roots. Its third smallest root magnitude is

    r=(s_-+sqrt(s_-^2-4))/2,
    s_-=2(6v-2)/(4u+sqrt((4u)^2-4(6v-2))).

At this root, the limiting common-factor sign as t tends to infinity follows by coefficientwise expansion of (t h_i+h_(i-1))^p:

    G(-r)/(p t^(p-1)) -> (-r) Q(-r),
    Q(-r)=u-4v r+6u r^2-4r^3.

Indeed the leading t^p H term vanishes and the coefficient of order p t^(p-1) is x sum_(i=0)^3 h_i h_(i+1)^q x^i. The interval certificate proves Q(-r)<0 throughout the rational q interval, so G(-r)>0 for sufficiently large finite t, whereas weak interlacing requires G(-r)<=0 at the third quartic magnitude. Perturb the positive repeated root magnitudes of h to distinct, and those of g to strictly bracket them; this is possible near the common-factor pair by splitting the four equal magnitudes into a small alternating block and retaining t>2. The simple powered H roots vary continuously and the strict wrong sign persists. By Hermite-Biehler and continuity from strict stability, the resulting degree-ten powered polynomial is not even weakly Hurwitz stable, hence has an open-right-half-plane root.

The rational interval contains [P-1,0.4328] because 3^63093>2^100000, checked by exact big-integer arithmetic. The previously established degree-eight strict obstructions cover 0<p<1 and 1<p<P; multiplication of each input by sufficiently small linear Hurwitz factors extends a strict instability to degree ten or eleven. The new strict obstruction also extends to degree eleven in the same way. This proves Theorem 2.

## 5. Reproduction and scope

The integer expansion and continuous certificate have source blobs ef31edfd5aee1a1effcb56b183787322ba3d8581 and ba0f4880d1ff22191e3cc136957dd04101e5d497. Run

    python3 quintic_curvature78.py
    g++ -O3 -std=c++17 -fno-fast-math -ffp-contract=off quintic_symbol78.cpp -lmpfr -lgmp -o cert
    ./cert

The C++ code uses IEEE binary64 round-to-nearest basic arithmetic, nextafter outward rounding after each basic operation, and MPFR directed powers/square roots. Assertions check IEEE binary64, FE_TONEAREST, no excess precision, and midpoint containment; assertions may not be disabled. Monotonicity of powers on [0,1] and [1,infinity) gives rigorous endpoint interval evaluation. Every initial box is either accepted with strict desired sign by interval evaluation, the explicitly handled corner, or replaced by two closed child boxes covering it. No sampled point test or numerical root-finding is a proof premise. The depth cap fails rather than accepting an unresolved box. The scalar obstruction additionally checks the discriminant and s_->2 throughout.

Actual local output (GNU C++17 with installed MPFR libmpfr.so.6; development header unavailable locally so an ABI declaration shim was used; repository code uses official mpfr.h):

    5308 5 74274222036
    quintic symbol PASS nodes=5234 accepted=2618 corner=1 depth=21 minlower=6.9517122262916637e-07
    degree-ten obstruction PASS nodes=1955 accepted=978 depth=16 maxupper=-3.5237742057603323e-06

This is exact integer and rigorously enclosed continuous computation, not a Lean formalization. Independent review should inspect both algorithms and the analytic corner, root-motion and limit arguments. No original all-degree solution count change. The interval (1.4328,1.5) remains open in degrees ten and eleven. The obstruction approaches a zero near 1.4329, but we make no assertion that this is the exact universal threshold, or that the universal exponent set is connected there.
