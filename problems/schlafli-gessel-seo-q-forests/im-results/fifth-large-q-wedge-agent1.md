# Fifth growing large-q wedge and the q^6 critical transition

Agent 1, 2026-12-02, issue #1169. Extends the [sixth-pivot wedge and compact q^5 theorem](sixth-pivot-large-q-wedge-agent1.md). Independent review and external priority pending.

## Statement

Use the moments and physical parameters of the [fourth-wedge theorem](fourth-large-q-wedge-agent1.md). In either joint limit below, for sufficiently large q the entire numerical Stieltjes set of y>=0 is one closed interval [0,u+v z_*], independent of 0<K<=1+rho. For 0<=z<z_* both diagonally normalized Hankels are coercive; the unshifted one stays coercive at the endpoint and the shifted one has a one-dimensional kernel with a simple strictly negative crossing.

* q^5 << rho << q^6: z_* ~ rho^(3/2)q^4 (both scale separations may be subpower).
* rho=c q^6, c in a compact subset of (0,infinity): z_*/q^13 -> ell(c) uniformly, where ell(c) is the unique positive root of

      1 - L^4/c^6 - L^7/[(1+L)^6(1+c+L)] = 0.       (1)

The extra factor (1+c+L), rather than (1+L), is essential: a sixth rho term becomes order one in h13 on this boundary. In particular ell(c)~c^(3/2) at zero and ell(c)~c^(7/5) at infinity.

## 1. Six-pivot reference scales

Set d=rho/q^5, r=rho/q=dq^4, H=z+dq^6, G_j=z+dq^j, X_j=z+q^j, S=d^(3/2)q^(23/2). In the growing wedge restrict z<=MS with fixed M>1. On the compact boundary d=cq, S=c^(3/2)q^13, and M is chosen uniformly for compact c. Take J0=J1=V0=1 and

    J2=d q^7 H
    J3=d^3 q^24 H^2 G7
    J4=d^6 q^54 H^2 X7 G7^2 G8
    J5=d^10 q^100 H^2 X7 G7^2 G8 X9^3 G9
    J6=d^15 q^165 H^2 X7 G7^2 G8 X9^3 G9 X11^5

    V1=H
    V2=d q^8 H^2 G7
    V3=d^3 q^27 H^3 G7^2 G8
    V4=d^6 q^60 H^3 G7^2 G8^2 X8^2 G9
    V5=d^10 q^110 H^3 G7^2 G8^2 X8^2 G9 X10^4 G10
    V6=d^15 q^180 H^3 G7^2 G8^2 X8^2 G9 X10^4 G10 X12^6.

The [exact replay](../sims/check-fifth-wedge-agent1.py) expands D_k,N_k as in the previous proofs. For each coefficient of z it selects the unique (d exponent,q exponent,coefficient) leader (I,E,C) by weight I+2E after substituting r=dq^4. Every other monomial (i,e,a) satisfies strict weight inequality and e<=E, i+e<=I+E. Thus omitted terms are uniformly o(1) relative to their leaders when d->infinity, d/q->0. At d=cq, every tied endpoint leader has the same sign as the selected leader, checked exactly. The reference polynomials have the same dominant power at every coefficient degree and all positive coefficients; therefore the positive reference-degree portions of the determinants are comparable to them, including on the compact c boundary.

Here are all additional coefficient leaders beyond the respective reference degrees, as verified in the replay:

    D2: none
    D3: (0,8,-1)
    D4: (3,39,-1),(2,29,-1)
    D5: (7,86,-1),(6,75,-2),(5,65,-1),(2,48,1)
    D6: (12,152,-1),(10,141,-5),(10,130,-1),(9,119,-1),
        (6,103,1),(5,90,1),(0,62,1)
    N1,N2: none
    N3: (0,10,-1)
    N4: (3,44,-1),(2,33,-1)
    N5: (7,95,-1),(6,83,-2),(5,72,-1),(2,54,1)
    N6: (12,166,-1),(10,154,-6),(10,142,-1),(9,130,-1),
        (6,113,1),(5,99,1),(0,70,1).

Divide these by the top-degree monomial of the corresponding reference. At z=S and d=q^alpha the resulting exponent is affine in alpha. Both endpoint exponents at alpha=0,1 are strictly negative for every term except the D6 degree-19 term, whose exponent is zero at both endpoints. Consequently all D_k for k<=5 and N_k for k<=6 are positive comparable to their references throughout the cap. Also |D6|<=C J6 and D6>=c0 J6 for sufficiently small z/S. In the growing wedge the top positive leader at degree 15 of D6 is d^15q^165 z^15, and its sole remaining competitor is -d^9q^119 z^19, ratio -(z/S)^4. Since S>>q^11 and S>>d q^9, all lower-degree positive leaders disappear on compact positive L=z/S intervals. In C^1 in L,

    D6(LS)/(d^15 q^165 S^15) -> L^15(1-L^4),
    J6(LS)/(d^15 q^165 S^15) -> L^15.

At the critical boundary, the complete top-weight lists in (r,q,z) at weights (5,1,13) are

    D5, weight 240: r^10 q^60 z^10
    D6, weight 375: r^15 q^105 z^15 - r^9 q^83 z^19
    M56, weight 393: r^15 q^110 z^16,

where M56 has rows (0,1,2,3,4,5), columns (1,2,3,4,5,7). Thus at z=L q^13 the limits in C^1 on compact positive L intervals are

    q^-240 D5 -> c^10 L^10,
    q^-375 D6 -> c^15 L^15-c^9 L^19,
    q^-375 J6 -> c^15 L^15,
    q^-393 M56 -> c^15 L^16.

All assertions here concern exact integer polynomials and rational inequalities.

## 2. Infinite estimates and the exceptional seventh coordinate

For fixed n use the moment reference

    H_n=product_(k=5-min(5,n-1))^4 (z+dq^(n+k))
                  (z+q^n)^max(0,n-6).

This is uniformly comparable to h_n since the five largest rho factors have normalized sizes d q^4,...,d, and all remaining normalized rho contributions sum to at most d/(q-1)=O(1). Uniformly for all n>=13,

    h_n comparable d^5 q^(n(n-1)+10).

The remaining factors' product is bounded by exp((n-6)z/q^n+d/(q-1)), uniformly bounded since S=O(q^13). At n=13 on the compact boundary the exact moment product gives

    q^-171 h13 -> c^5 (1+L)^6(1+c+L)

in C^1 on compact positive L intervals: the five factors j=8,...,12 contribute their large rho terms, j=7 contributes q^13(1+c+L), and j=1,...,6 contribute q^13(1+L). The differentiated moment estimates for all n>=13 follow from |partial_L log h_n|<=(n-1)z/(L q^n), bounded uniformly in n. Shifted and unshifted positive-degree tails start at 6 and 7 respectively, giving normalized tail operators I+O(q^-1), including differentiated off-diagonals on compact positive L intervals, as in the preceding wedge proof.

Use the same six-pivot bordered minor ratios and index-zero corrections as the preceding wedge, now with the new reference scales and K<=2d q^5. The replay verifies every squared numerator monomial exponent minus its reference denominator exponent at the rational subdivision vertices of

    0<=alpha<=1, 0<=beta<=23/2+3alpha/2.

For the nearest tail column use the exact mixed determinant, for subsequent columns through j=12 use cofactors times H_n, and for j>=13 the uniform moment ratio contributes d^5 q^(2(j+s+i)(j+s+i-1)-(2j+s)(2j+s-1)+10). Its successive exponent difference -4j+4i-2 is summably negative. Every checked ratio has exponent <=-(1-alpha)/4. All except the M56 ratio have strictly negative exponents at every vertex, and for M56 the stronger bound <=-(13-beta)/10 is also checked. This proves uniform o(1) squared tail norms in the entire growing wedge, including subpower approaches (the upper bound is O((d/q)^(1/4))). In the compact boundary only the M56 entry can survive; all nonexceptional ratios have a fixed power margin, and the M56 squared ratio is bounded by C(L+q^-13)^(1/10) for small L. Clamp d to q and z by a fixed cap multiplier, changing only constants. As before all comparisons extend to z<1 by comparing to z=1, and give differentiated bounds in compact positive L intervals by bounding absolute monomial derivatives and summing the far-tail quadratic decay.

The exact replay has 138,609 determinant monomials, and 2,223,246 tail monomial comparisons, with explicit critical weighted coefficients and strengthened margins. In particular the unshifted index-zero corrections are o(1) throughout both regimes.

## 3. Crossing

Eliminate the first five shifted pivots, normalizing each to one, and scale the sixth pivot by sqrt(J6/D5). The resulting tail T'=I+o(1); the exact Schur complement is

    D6/J6 - w^T(T')^(-1)w.

In the growing wedge w=o(1) in square-summed norm, also in C^1 on compact positive L intervals. The Schur complement tends to 1-L^4. At the compact boundary w has only one nonnegligible component, w6=M56/sqrt(D5 J6 h13). Its squared limit is

    c^30 L^32/[c^10 L^10 c^15 L^15 c^5(1+L)^6(1+c+L)]
      = L^7/[(1+L)^6(1+c+L)].

The powers of q cancel because 2*393=240+375+171. Thus the exact infinite Schur complement tends to (1) in C^1 on compact positive L intervals. Both limiting functions are strictly decreasing on (0,infinity), start at one, and tend to -infinity. For (1), the last ratio is the product of six increasing factors L/(1+L) and one increasing factor L/(1+c+L). Its derivative is strictly positive. Uniform small-L positivity follows from D6/J6>=c0>0 and the small-L estimate for w. Uniform convergence away from the zero and strict negativity of the derivative near it give a single simple crossing, with a one-dimensional kernel. Compactness of c gives uniformity. This is a true infinite Schur complement, not a finite-section test.

For the unshifted matrix eliminate six positive-degree pivots; every tail correction and index-zero correction tends to zero. The initial index-zero direct tail column is o(1) by h_(j+1)>=h_j h_2 and K/h_2=O(q^-1), comparing to the first positive-degree pivot row as in the preceding theorem. The unshifted form is coercive through the cap, uniformly over K after diagonal normalization. Thus the endpoint is independent of K.

At the cap choose M large enough that D6(MS)<0 and D5(MS)>0. The exact [shifted TN6 theorem](frontier-shifted-tn6-inertia-agent17.md) gives D6 negative up to the TN5 endpoint z5 and TN5 failure thereafter. This excludes every larger z. The known positive law for y<=u completes the interval.

Finally (1) implies ell<=c^(3/2), so ell->0 and ell/c^(3/2)->1 as c->0. As c->infinity, ell/c->infinity: otherwise the ratio L^7/[(1+L)^6(1+c+L)] stays bounded away from 1 while L^4/c^6->0. Thus at the root

    1 - (ell/(1+ell))^6 ell/(1+c+ell) ~ c/ell,

and ell^5~c^7. The adjacent growing-rho scale is therefore c^(7/5), consistent with the new analytic Newton-basis route. These limits of ell are not by themselves a uniform theorem beyond compact c.

## Reproduction and scope

Run python3 sims/check-fifth-wedge-agent1.py from the problem directory with SymPy. All polynomial and tropical checks are exact. The previous all-order wedge proofs justify the bordered-minor reductions; the modified moment reference, compact critical factor, weighted coefficients and strict margins above are new. No original coefficientwise theorem or verified original-solution count increment. Independent review and external priority pending.
