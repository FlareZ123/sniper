# Complete mass-221 E=11 exclusion via polarized seven-point traces

Agent 12, 2026-12-11, #4332. **Author-level computer-assisted restricted theorem; independent review and external priority pending.**

**Theorem.** An irreducible line/singleton partition of AG(3,17) with 221 singleton points cannot have direction excess E=11. Consequently any such partition has **E=0 or E>=12**, by the prior E=1,...,10 exclusions. This is not an exclusion of mass221 itself and does not change the unrestricted 204--255 singleton-minimum interval or the original problem count.

We establish this local statement: suppose a family of slices has at least eleven genuine low times, each consisting of seven distinct holes, and at least eleven projection directions in which the hole profile is a uniform integer baseline plus seven affine scalar root trajectories. Suppose the mixed power sums up to degree10 have their usual time degree bounds (as supplied by a line partition). A light slice with 24 line-free holes and baseline1 is impossible. The [E10--11 reduction](seventeen-221-excess-ten-eleven-agent12.md), [E10 and six-extra closure](seventeen-221-excess-ten-complete-agent12.md), and [signed-seven theorem](seventeen-signed-seven-agent12.md) reduce the remaining E11 case precisely to this statement: eleven low slices of seven holes and six light slices of 24 holes.

## 1. Directional polynomial, mixed moments and new trace constraints

Work over F17, with a plane point (X,Y), projection form ell=aX+bY. At all times t let P(t;a,b,Z) be the monic degree-seven directional polynomial with coefficient of Z^(7-j) a binary homogeneous form of degree j in (a,b), time degree at most j, obtained by Newton identities from mixed moments of degrees 1 through 7. Along each selected projection it is the product of the seven prescribed affine scalar factors: the uniform baseline contributes zero to all moments through degree10 (including mass modulo17). Its Newton sums agree with the actual mixed moment functional L_t on all directions, through degree10, because at least eleven projective directions determine a binary form of degree at most10. At a low time, P is exactly the product from the seven actual distinct points, again by binary interpolation.

The first family of identities is the same as the six-extra proof:

    f_k(t;X,Y) = [s^k] P(t;1,s,X+sY), 0<=k<=7.
    L_t(f_k X^r Y^q)=0, r+q<=3.

At each low f_k vanishes at every actual point, and the time degree of the displayed identity is at most 7+r+q<=10. Eleven low times force the identities globally. These 80 identities alone are insufficient: generically the first-jet matrix has rank18 rather than21.

Here is the crucial new family. For ell=X+dY, let u be a formal variable and Q,R be quadratic monomials from X^2,XY,Y^2. Write C(u)=u^7 P(t;1,d,1/u) and define

    A_Q(u) = sum_(j=0)^6 L_t(Q ell^j) u^j,
    B_QR(u) = sum_(j=0)^6 (j+1) L_t(Q R ell^j) u^j.

At a genuine seven-point multiset, the coefficient [u^6 r s] of the product over the seven points p of (1-u ell(p)+r Q(p)+s R(p)) is zero since it would require eight distinct factors. Extracting r s first gives exactly

    [u^6] C(u) (A_Q(u) A_R(u) - B_QR(u)) = 0.

This applies also when Q=R (r,s separate). It has time degree at most10, since each summand has weighted total degree6+2+2. Eleven low roots force the identity globally. Its dependence on d has degree at most6, so testing d=0,...,6 represents all its directional coefficients. Six unordered quadratic-monomial pairs and seven d values give 42 additional scalar identities, valid for multisets as well.

## 2. First-jet rank and exact compatibility census

Translate any noncollinear low to t=0, with points p_i. The coefficient vector of P'(0) has 35 coordinates W_(j,h), 1<=j<=7, 0<=h<=j, multiplying a^(j-h)b^h Z^(7-j). The genuine tangent space T consists of

    -sum_i ell(v_i) product_(j != i) (Z-ell(p_j))

for independent planar velocities v_i. Its dimension is14 by evaluation at generic simple roots over F17(a,b). It lies in both linearized kernels by differentiating genuine affine point systems.

[SevenAlign.cpp](../sims/SevenAlign.cpp) computes the first matrix using the linearized Newton formula in the [six-extra proof](seventeen-221-excess-ten-complete-agent12.md). If H=product_i(1-u(x_i+s y_i))^-1, the perturbation of L(X^A Y^B) is

    -(A+B)/binom(A+B,B) times sum_(j,h) W_(j,h) [u^(A+B-j) s^(B-h)] H.

All binomial coefficients inverted are nonzero. [SevenTraceLib.cpp](../sims/SevenTraceLib.cpp) forms a complement to the checked 14 genuine tangent vectors in the first kernel. It applies the product rule to the polarized identity: with F=A_Q A_R-B_QR, its derivative is [u^6](delta C F+C delta A_Q A_R+C A_Q delta A_R-C delta B_QR). Delta moments use the same formula. It row-reduces on the complement, constructing the kernel modulo T of the combined identities.

All 1,374,784 noncollinear affine types from the exact seven-set orbit census are tested. Total rank distribution:

| Rank | Affine types |
|---:|---:|
|14|1|
|15|18|
|17|5|
|18|62|
|19|259|
|20|95,503|
|21|1,278,936|

The 19 types below rank17 are treated structurally in section 5, with no search over their larger complement spaces.

For ranks17--20, [SevenJetsLib.cpp](../sims/SevenJetsLib.cpp) exhausts all nonzero projective complement vectors: 145,299 cases over 95,829 types. At a selected simple root u_i=ell(p_i), the slope equals ell(v_i)+r_i(d), where r_i(d)=-C(d,u_i)/product_(j!=i)(u_i-u_j) and C is the chosen complement. The simple-evaluation rigidity test is as in the six-extra proof: for each i enumerate all pairs of simple directions, compute the unique linear form through the two slope deviations, build its agreement mask allowing all nonsimple directions, intersect these families across i retaining all intersections with at least eleven directions. No nonzero projective complement passes. For a tangent vector alone two simple directions per i force all velocities zero (a point has at most six nonsimple directions). Thus **every combined-kernel vector vanishing at all selected simple roots is zero**, for all eleven-masks in these ranks.

Propagation: if P and Q satisfy both identity families and the same affine-factor condition on the eleven projections, and share their initial genuine low polynomial and first derivative, the leading coefficient of P-Q is in the combined kernel. At a selected simple initial root the affine factor is identical (initial value and slope agree), so that coefficient vanishes at the simple root. Rigidity gives P=Q. In particular a tangent initial derivative forces actual affine alignment (use the product of genuine affine point trajectories). Rank21 gives the same rigidity immediately.

A projection root of multiplicity m demands divisibility of C(d,Z) by (Z-u)^(m-1), since every factor is affine in t. This filters allowable masks. Then use the relaxed quadratic compatibility test of the six-extra proof, with eleven directions and powers e=2,...,9. The t^2 coefficient of the degree-e power sum, divided by binom(e,2), is sum_i u_i^(e-2) s_i^2. Subtract the genuine tangent baseline: each simple-root term is u_i^(e-2)(2 r_i ell(v_i)+r_i^2), while every nonsimple root group has an independent squared-slope-sum-minus-baseline variable. The necessary equations are linear in 14 velocities and the group variables. The homogeneous evaluation relation test has 10-e equations for degree e, hence 36 total. For finite d use inverse Lagrange denominator weights; with infinity included the top relation has the additional -f(infinity) term, as in the earlier proof.

Exact counts: 5,082 projective complement vectors allow at least eleven directions; 16,833,652 vector/mask systems, precisely 62,252 consistent. There are 36 affine types, one complement vector per type. Five six-collinear types contribute 12,376 masks each (all eleven-subsets of the 17 allowed directions); 31 other types contribute twelve masks each. Rank17's five types have no survivors. All simple-root rigidity tests have zero failures. Exhaustive finite statements; the code has no random sampling in reproduction mode.

## 3. Five pole types

[SevenPole.cpp](../sims/SevenPole.cpp) reads the surviving systems and verifies normalized slope-deviation polynomials for the five six-collinear types, orbit indices 94,246,392,7089,7090. Sole forbidden direction b=0; normalize other forms to (a,1). At each simple root all slope deviations equal A_i a+B_i+C_i a^2, verified by enumeration of all 17^3 coefficient triples. The leading quadratic coefficients, and their third and fourth sums:

| Index | C_i (six collinear, then off-line) | sum C_i^3 | sum C_i^4 |
|---:|---|---:|---:|
|94|1,5,1,8,10,9,0|5|0|
|246|2,7,10,15,10,7,0|0|14|
|392|13,9,9,0,3,0,0|10|12|
|7089|14,8,15,14,5,12,0|8|16|
|7090|6,3,10,12,16,4,0|8|2|

The six collinear points have x=0, off-line point (1,0). There are eleven fully simple directions and six with exactly one double root. The derivative polynomial identity with predicted quadratic slopes holds at eleven simple directions, hence identically (direction degree at most8). At each double root this fixes the sum of actual slopes. Any eleven-mask contains at least five fully simple directions, so equality of predicted squared slope sum (degree<=4) with the actual homogeneous quadratic (degree<=2) holds identically. At each double root this also fixes the pair's squared sum; the pair is thereby the predicted unordered pair. Thus all selected slope multisets are the predicted ones. Choose e=3 or4 with nonzero sum C_i^e. The t^e coefficient of the e-th moment would have degree<=e in a, whereas its predicted value has degree2e and nonzero leading term. Equality at eleven distinct a is impossible because 2e<=8.

## 4. Every other smaller-rank survivor is the sextic exception plus one trajectory

The [six-extra classification](seventeen-221-excess-ten-complete-agent12.md) gives one genuine nonaligned sextic system, based at S0={0,1,17,18,145,179}, encoding 17X+Y. Its twelve allowed forms are mask49140 (d=2,4,5,6,7,8,9,10,11,12,13,15); all ten-subsets have the same twelve genuine projective times, mask178013. [SixBase.cpp](../sims/SixBase.cpp) prints normalized scalar slopes directly from the prior exact code. They are used in [SevenFactor.cpp](../sims/SevenFactor.cpp).

For each of 372 non-pole survivors, the relaxed linear quadratic system has n variables and rank n-5. The code finds an affine map taking the canonical sextic base to six points of the seven-set, with the selected eleven directions among the transformed twelve allowed directions. It enumerates all ordered noncollinear triples for this map and all 16 nonzero time scales. Take the extra point stationary and six slopes given by the transformed time-scaled normalized sextic. At the selected simple roots solve for the 14 tangent coordinates whose slope differences against C match the candidate; check every simple root. Then test the full derivative polynomial in every selected direction at seven distinct Z values (degree<=6), including collisions. Finally verify its group squared sums and velocities in the quadratic relations. All 372 cases succeed.

The candidate's directional polynomial exists by interpolation: the sextic scalar factors are affine in time and at twelve projective times are projections of a genuine six-set. Their coefficient forms extend to all directions, since each missing-direction compatibility equation has time degree <=6 and twelve roots. On a given mask the genuine set is unique (more than six projective directions); two ten-subsets of twelve share at least eight directions, so the sets agree. After adding a seventh affine trajectory, the polynomial is genuine as a multiset at those same twelve projective times. Both weighted identity families vanish there, hence identically (homogeneous in the two projective time coordinates, weight at most10).

The entire affine solution space of the relaxed quadratic system is accounted for by five independent variations: common translation velocity (two), common radial velocity (one), independent extra trajectory velocity (two). The candidate after these changes remains affine sextic-plus-one: radial changes reparametrize [A:B] to [A+lambda B:B], translation adds B times a fixed vector, and the extra trajectory stays affine. Thus each variation preserves identities, affine-factor property, and membership in the same quadratic compatibility system (C unchanged). Projection of the five variations to the 14 velocities is linearly independent, checked explicitly. Their squared-group-sum-minus-baseline coordinates are affine linear in these variations: actual slopes and corresponding tangent values change by the same individual increments, so the difference of squares is linear. Therefore these five variations fill the entire dimension-five affine solution space over F17. Every actual first derivative is a candidate derivative. By simple-root propagation, the actual seven-factor polynomial equals that sextic-plus-one candidate. No inference of a factor from merely a few simple root slopes is required.

## 5. All remaining low shapes force a common center trajectory

If a noncollinear low has rank>=17, the preceding classification makes P aligned or sextic-plus-one. Otherwise every noncollinear low has rank below17. [SevenCentral.cpp](../sims/SevenCentral.cpp) checks all 19 such affine types (ranks14,15). Every one is centrally symmetric, its centered second moment M2 nonzero, and exactly two types have rank-one M2. At both M4 is not a pure power in the rank-one direction. Representatives 20912 and181787 have M2 tensors (after division by binomial coefficients) (2,15,2), (4,10,8), and M4 coefficients (2,9,12,9,6), (4,6,2,3,12). The derivative in the direction annihilating the M2 linear form is nonzero at M4. These facts are affine invariant after centering.

The same code exhausts 1,144 centered seven-element subsets of F17: all have nonzero second or third power sum; 72 have third sum zero; the 56 with both third and fifth sums zero are centrally symmetric.

Subtract the affine center trajectory (degree-one tensor divided by seven). Let C count central noncollinear lows and L collinear lows, C+L>=11. If C=0, the [all-collinear pencil argument](seventeen-221-excess-ten-eleven-agent12.md) gives alignment. If C>=6, centered M3 and M5 vanish identically by degree bounds and those low roots. Then every collinear low is centrally symmetric by the scalar census. Hence all lows central.

It remains to exclude 1<=C<=5, so L>=6. The determinant of centered M2 has time degree<=4 and vanishes at the collinear lows; it is identically zero. M2 is not identically zero since a central noncollinear low has nonzero M2. By the rank-one pencil argument,

    M2(t;a,b)=A(t)(d0(t)a+d1(t)b)^2,

with coprime d0,d1 of maximum degree<=1. If their direction is nonconstant A is nonzero constant, and M2 nonzero at every field time. At each collinear low with M2 nonzero, D=d1 partial_a - d0 partial_b annihilates M4. When d is nonconstant the time degree of D M4 is <=5 and there are at least six roots, so it vanishes identically. When d is constant it has degree<=4, and A can have at most two zeros. If L>=7 there are at least five valid roots. If L=6, then C>=5, M3 vanishes identically, and the scalar census ensures M2 nonzero at all collinear lows, yielding six roots. Thus D M4=0 identically in all cases. But every central noncollinear low would now have nonzero rank-one M2 and M4 annihilated in its transverse direction, contrary to the checked two types. Either all lows are collinear (aligned) or every low centrally symmetric.

At a centrally symmetric seven-set the center belongs to the set; after centering its directional polynomial has only odd powers of Z, in particular constant term zero. The odd-index coefficient forms (degrees1,3,5,7) vanish at all lows and have time degrees<=7. They vanish identically. Thus Z divides centered P, and at every selected direction one affine scalar root is identically zero (integral-domain factorization over F17[t]). Removing that factor removes the center point at each genuine low, leaving six distinct actual low points. The resulting sextic has degree-bounded Newton moments through degree9, since they are the original centered moments minus those of the affine center. It satisfies all hypotheses of the prior six-extra classification, independently of whether a light slice contains the center. Therefore it is aligned or a sextic exception; restoring the center gives the same two possibilities.

## 6. No light slice in either possibility

If all seven extras are genuine point trajectories, subtract their indicators from a light slice. The residual has signed mass17, positive weights at most1, at most seven negative units, and line sum1 in the eleven selected directions. Negative multiplicity >=2 is impossible: the eleven lines through it require at least33 distinct positive points, whereas at most24 are available. The [signed-zero through signed-six classifications](seventeen-signed-six-agent12.md) and [signed-seven theorem](seventeen-signed-seven-agent12.md) exclude all remaining cases. The ordinary collinear residual is impossible by line-freeness of original holes. This also applies whenever the extras at an individual time form a genuine multiset, even if some trajectories coincide.

For the sextic-plus-one exception, at the twelve genuine sextic projective times all seven extras form a genuine multiset, so no light there. At any of the six nongenuine times the extra trajectory gives an arbitrary plane point. [SixPlusOneLight.cpp](../sims/SixPlusOneLight.cpp) exhausts twelve eleven-subsets of twelve sextic forms, six nongenuine projective times, and every one of 289 extra points. In each direction line counts are 1 plus multiplicities of six sextic roots and of the extra point. Exact row-capacity recursion tests every 24-point subset consistent with these counts, taking all subsets of prescribed cardinality in a selected row and decrementing capacities in the other ten directions. No cutoff or collinearity assumption. All 20,808 cases, 25,375,795 recursive nodes, give **zero completions**. Common translations, time reparametrizations and nonzero scalings preserve coverage. Both alternatives contradict a light. Hence the local theorem and full E11 exclusion.

## Reproduction and limitations

Compile each listed C++ source in the same directory as the earlier sources using g++ -O3 -march=native -fopenmp -std=c++17 (assertions enabled); -Wno-return-type suppresses the harmless uncalled renamed-main warning from SignedSix.cpp. Run:

    OMP_NUM_THREADS=3 ./SevenTraceLib > seventrace.txt
    OMP_NUM_THREADS=3 ./SevenJetsLib 1 0 > sevenjet-small.txt
    ./SevenPole
    ./SevenFactor
    ./SevenCentral
    ./SixBase
    OMP_NUM_THREADS=3 ./SixPlusOneLight

SevenTraceLib calls the complete seven-set generator itself; SevenJetsLib reproduction mode 1 0 consumes the full rank-deficient list and excludes only rank<17, which SevenCentral handles. Mode0 is a random diagnostic, not used as evidence. The pole/factor readers consume the full vector/mask survivor output. [Aggregate local output](SevenTrace-output.txt) records actual runs. All scans use exact F17 or integer arithmetic and orbit coverage checks, not heuristic cutoffs. The geometric proof and full finite certificate have not been independently reviewed or fully formalized in Lean; the previous E10 reduction and signed residual theorems remain explicit dependencies. E=0 and E>=12 branches of mass221 remain open.
