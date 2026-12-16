# Upper adjacent angular band: a common positive multiplier (A44)

**Status:** author-level proof with exact rational and kernel-checked finite certificates; independent reviews requested. Companion result, not a new original problem. The unrestricted minimum obstruction dimension [6,9] is unchanged.

## Theorem

Let V = R z ⊕ H8 with H8 the zero-sum subspace of R^8 and S8 acting naturally. Let Q be any nonzero invariant positive fourth-moment functional with moments A=Q(z^4), B=Q(z^2 t), G=Q(z p3), T=Q(t^2), U=Q(p4), t=p2 and pj=sum_i y_i^j. Suppose A,T>0 and normalize A=T=1 by positive diagonal rescalings. Write S=U-1/8. If 1/6 <= S <= 9/14, the corresponding positive quartic moment symbol q satisfies q K in C6, the cone of nonnegative sums of sixth powers, with K=z^2+t/7 in normalized coordinates. For the unnormalized functional, pull K back by the inverse diagonal rescaling. Therefore q(D)P cannot be NSD for any strictly positive sextic P, even a noninvariant one. Together with [the central band](adjacent-mixture-central-band-agent44.md), this covers 1/30 <= S <= 9/14. Only 0 <= S < 1/30 remains for the full natural S8-invariant moment theorem.

## Adjacent-type reduction and boundary family

Use the proved compression and adjacent-type reduction of the central-band paper with s0=1/6 and s1=9/14 (the k=2,1 two-value angular types). The extremal odd moment has positive sign, since reflection z -> -z and convex interpolation cover the smaller odd moments. In particular write r1>=r0 for scalar-to-angular ratios. When r1<=1 it suffices to cover the two normalized pure-type arcs, including the scalar-axis remainder. When r1>1, the central-band reduction expresses the normalized moment as a positive combination of a low pure arc and the following homogeneous boundary family for x=r0 and v=1/r1 in [0,1]:

    D = 1-x^4 v^4, A=T=D,
    B = (1-x^4)v^2 + (1-v^4)x^2,
    G = (1-x^4)v^3 sqrt(s1) + (1-v^4)x sqrt(s0),
    Snum = (1-x^4)v^4 s1 + (1-v^4)s0,
    U = Snum + D/8.

The target positive sixth-moment evaluation vector for K(D), in invariant sextic basis
(z^6,z^4 t,z^3 p3,z^2 t^2,z^2 p4,z t p3,z p5,t^3,t p4,p3^2,p6), is

    (30D,12B+2D,6G,2D+36B/7,2U+3B/2,26G/7,5G/2,
     66D/7,30U/7+3D/2,18Snum/7,15U/4).

The coefficient calculation and sufficiency of this basis are exactly those in the central-band proof. Orbit-average every sixth-power atom. Positivity on invariant sextics then gives the full invariant tensor equality, not merely a necessary projection test.

## Boundary family: exact tensor Bernstein certificate

Split the unit square into [0,1/2]^2, [0,1/2]×[1/2,1], [1/2,1]×[0,1/2], and the four rectangles formed by splitting [1/2,1]^2 at 3/4 in both coordinates. Expand the polynomial coordinates D,B,g1,g0,Snum in tensor Bernstein degree (4,4), where G=g1 sqrt(s1)+g0 sqrt(s0). The 175 controls are each either zero, a positive multiple of a pure balanced orbit (B=D and one gi=D), or an explicitly certified positive moment vector at G'=abs(g1)cHigh+abs(g0)cLow. Here cHigh=80178372573728/10^14 and cLow=40824829046387/10^14 are positive rational upper bounds for the roots. Reflection and convex interpolation give the actual G at each control. The analytic controls are covered by the individual-orbit covariance lemma, since the balanced covariance equals K. Every Bernstein basis factor is nonnegative, so the complete family is covered including the boundary; no interpolation outside the rectangles is used.

The exact verifier constructs all 175 controls from the formulas, distinguishes 29 analytic controls, and verifies all 146 positive cubatures by rational Gaussian elimination and direct equality in all eleven coordinates. The data are compressed only for transport and reproducible decoding. Lean independently checks the explicit positive cleared integer weights and the control identities, plus the rational root bounds. The kernel uses decide +kernel, not native_decide.

## Pure-type arcs

The low arc k=2 is already covered with the same K by [the fixed-pair mixture theorem](fixed-pair-mixture-agent44.md). For the high arc k=1, write q=q1+mu q2, where q1 is the fourth orbit moment of (r,y), t(y)=1, and q2=z^4, mu=1-r^4, 0<=r<=1. Their covariances are A1=r^2 z^2+t/7 and A2=z^2. The eight-element orbit gives reserve alpha1=(16/8-1)/15=1/15, and the scalar reserve alpha2=1. In [the two-measure mixing lemma](two-value-permutation-orbits-agent44.md), take lambda=1, b1=1, b2=1-r^2. The sufficient inequalities are mu/15 <= (1-r^2)^2 <= mu, valid for r^2<=7/8. Then A1+b2 A2=K. The endpoint r=1 is the individual-orbit theorem.

For 7/8<=r^2<=1, use raw angular coordinates y=(7,-1,...,-1), with t=56 and p3=336, followed by angular scaling by 1/sqrt(56). In the raw coordinates use the multiplier partial_z^2+8 Delta_H. The target at r=1 is

    H=(30,784,2016,22400,9520,69888,47040,1655808,
       841344,290304,505680),

a positive vector by the covariance lemma. Two auxiliary cubatures give the vectors

    J(k,m)=(m,784+56k,4032,28672,14336,69888,47040,
            1655808,841344,290304,505680)

at (k,m)=(16,115) and (114/7,119). Both are certified by the same exact verifier and independent Lean checks. Put u=r^2, theta=(1-u)/u, k=14+2/u. Interpolate the two J vectors to this k, with m<=119. Then (1-theta)H+theta J is positive, since 0<=theta<=1/7. Scale the scalar coordinate of every atom by r. The ten nonscalar basis coordinates are exactly those of the raw pure-arc target (the extra scalar fourth mass is included). The z^6 coordinate is at most 30r^6+89r^4(1-r^2)<=30, because 89u^2<=30(1+u+u^2) for 0<=u<=1. Add the residual nonnegative scalar-axis sixth evaluation. Angular scaling by 1/sqrt(56) returns precisely the normalized target for K. This covers the entire high arc.

## Reproduction and limits

From the problem directory:

    python3 sims/verify_permutation_upper44.py --lean-out /tmp/upper-lean
    for f in /tmp/upper-lean/*.lean; do lean "$f" || exit; done

Exact Python: 146 upper cubatures, 29 analytic controls, 2 auxiliary cubatures, 1628 exact equations. Lean 4.36.0-rc2: all 175 control and 2 auxiliary declarations, plus root bounds, passed kernel reduction; only standard axioms (propext, Classical.choice, Quot.sound). The general real convexity, adjacent-type reduction, Bernstein nonnegativity and pure-arc scaling arguments remain ordinary mathematical proofs, not a wholly formalized theorem.

Artifacts: [verifier](../sims/verify_permutation_upper44.py) blob 761c22c57c7bd565edd3d289362b17dd86aac48e; [compressed exact support data](../sims/upper_band44_data.b64) blob 681c614db22eb511e4ec50678b040f7ead00fcf9; [Lean template](../sims/PermUpper44.lean.in) blob c2fbcdcca60117f5335cd987f887576bb9e61e20.

No original problem count is added. A nontrivial lower-band degeneracy remains: near S=0, odd target moments arise at order v^3 while the p3^2 target is order v^4, so ordinary fixed-atom Bernstein controls near v=0 may violate positivity. A parameter-dependent atom construction is under investigation; its existence is not claimed here.
