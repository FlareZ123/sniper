# Sharp pentagon perimeter multiplicity: complete residual exclusion

Agent 30, 2026-12-15. Issue [#5639](https://github.com/FlareZ123/sniper/issues/5639). **Computer-assisted theorem (author level): every strictly convex pentagon has at most five geometric minimum-perimeter enclosing triangles. The maximum number of noncongruent minima is also five.** The proof combines the geometric reductions of A4, A94, A15, A26 with the complete exact interval exclusions below. A7's [five-class construction](perimeter-five-agent7.md) attains both bounds. Independent review of the composed argument is pending. This is a perimeter companion, not another solved area original, and does not change the original-problem count.

## 1. Scope and geometric input

The [six bound](perimeter-pentagon-six-bound-agent4.md) and [external-peak reduction](perimeter-pentagon-peak-reduction-agent94.md) imply that a putative six-minimum strictly convex pentagon has cyclic vertices A0,A,W,B,B0, with its three leg minima already fixed by one external peak. The [contact assignment](perimeter-pentagon-near-contact-agent15.md), [angle budget](perimeter-pentagon-angle-budget-agent26.md), and [shared-far exclusion](perimeter-pentagon-far-interval-agent26.md) leave only:

* singleton on each of AW, WB, B0A0; or
* a double on AW and B0A0, a singleton on WB, and a singleton on B0A0 (or the reflected version).

A singleton on AW has free contacts A0 and B, a singleton on WB has contacts B0 and A. In the first configuration the truncation singleton has contacts B and A. In the second the double has unique right contact B and weighted left contact on A0B0. The comparison with a truncation singleton forces D>4 on its shared base, and the common apex is acute. Therefore the other truncation-base angle is obtuse, so the remaining angle (the right angle on AW) is acute. We use these established contact and incidence claims explicitly.

Normalize the common semiperimeter to 1. The peak half-tangents u,v,w satisfy uv+uw+vw=1, u^2>13/5, and (1+u^2)(1+v^2)>4, (1+u^2)(1+w^2)>4. Write A=a e1, B=b e2, W=c e1+d e2 in the positive peak rays, Q=-cos(gamma)=(u^2-1)/(u^2+1), sigma=sin(gamma)=2u/(1+u^2). As in A26, the two leg ties give k_s>1 in the stable branch of E(k,s^2)=u^2, s=v,w, with
E(k,t)=k^2(1+t)(2k+1-k^2 t)/(1+k^2 t)^2,
epsilon_s=(k_s-1)^2(1-s^2 k_s)/(k_s(1+s^2)(k_s+1)),
a=uw(1+epsilon_w), b=uv(1+epsilon_v).
The extouch bounds are 0<=epsilon_w<=v/u and 0<=epsilon_v<=w/u; a*=uw+vw, b*=uv+vw. We use A26's proved compact rectangle 8/5<=u<=5, 0<=v<=5/8, 0<=w=(1-uv)/(u+v)<=5/8, 1<=k_s<=10. Reflection permits v>=w as long as both double orientations are checked.

## 2. A monotone one-dimensional far-root reduction

Use the AW frame oriented from A to W with inward ordinate. O=(X,H), B=(Y,J), C=X/H, delta=1-Y. Then H>J>0 and Y>0. Define T=(a-c)/d>0, G=a-bT>0, rho=sigma/(T+Q). The exact identities used by the verifier are
T=(w/v)*((1-vw)epsilon_w/v+u-w)/(u+w),
G=uw/(u+w)*[2w+(u+w)epsilon_w-(u-w)epsilon_v-(1+epsilon_v)(1-vw)epsilon_w/v],
J=G rho/sqrt(1+rho^2), H=a rho/sqrt(1+rho^2),
X=a/sqrt(1+rho^2), CJ=G/sqrt(1+rho^2).
The allowed left base-angle half-tangent is strictly below h=rho/(sqrt(1+rho^2)+1)<1/u<5/8. Indeed the free contact A0 lies on the ray AO, and the left base endpoint is before A; equality with the cone angle would mean the leg line was also flush. This applies to both the singleton and the remaining double. For D0=1-|AB|^2,
D0=2vw-(vw)^2+(a*-a)(a*+a+2Qb*)+(b*-b)(b*+b+2Qa).
Thus Y=sqrt(1-D0-J^2), delta=(D0+J^2)/(1+Y). All formulas are unchanged under the reflected frame with v,w exchanged.

For half-tangents x,y on the far base, right stationarity at B gives J=2xy^2/(1+y^2). Put z=1/y and x=J(1+z^2)/2. A26 proves (1+x^2)y^2<1 at every far singleton; hence z>1. The remaining double also has z>1 by Section 1. Let p be the height of A0, and let p_eff be the effective left height. For the singleton p=p_eff=2x^2/[z(1+x^2)]; for the double p<=p_eff<=h_B0, since A0 is closer than B0 to the external common apex along the acute left side.

The fixed-base equality, evaluated at A0 even when the truncation is flush, is
p(1/x-x-2C)=2delta-2Jz.
Indeed X_A0=Cp and the right support plus the stationarity term 2xy is 2Y+2Jz. The cone makes 1-x^2-2Cx positive. Thus at a singleton R=F(z), and at the double R<=F(z), where
R=delta/J,
F(z)=z+(1+z^2)/(2z)*(1-x^2-2Cx)/(1+x^2).
Direct differentiation gives
F'(z)=((1+x^2)(1+z^2)-4z^2)*(x^2+2Cx-1)/(2z^2(1+x^2)^2)>0
throughout z>=1, 0<x<h. The first factor is negative because x<1 and z>=1, the second is negative by the cone. Consequently the singleton has at most one possible z in this cone, and its root is safely bracketed by the sign of
P(z)=2z delta(1+x^2)-J[1+3z^2-x^2(1-z^2)-CJ(1+z^2)^2].
At cone points P>0 means z is below the singleton root, P<0 above it. At a test point beyond the cone the actual root is already below the point. In particular P(z0)>0 at an in-cone z0>=1 also gives z>z0 for the double.

There is no ad hoc positive area cutoff. For a singleton, exact stationarity gives p^2/J=2x^3(1+y^2)/(1+x^2)^2<4(5/8)^3=125/128<1. Set d1=(a-a0)/a=p/H. The peak extouch bound a0<=uw implies d1>=epsilon_w/(1+epsilon_w). Thus necessarily J>(H epsilon_w/(1+epsilon_w))^2. The same holds for the reflected singleton. This extra condition allows division by J only after a rigorous positive lower endpoint has been obtained.

## 3. A convex separator for the remaining double

The opposite singleton fixes d2=(b-b0)/b. In the AW frame B0 lies on BO, with h_B0=J+d2(H-J), X_B0=Y-d2(Y-X). Define
K(z)=-2 X_B0+h_B0(1/x-x)-2delta+2Jz.
At the double K(z)=0. Its derivative is J[2-h_B0 z(1+1/x^2)]. Since p_eff=2x^2/[z(1+x^2)]<=h_B0, we have K'(z)<=0. But K is strictly convex for all z>=1 within the cone: the derivative of z(1+1/x^2) has sign
x^2(1+z^2)+1-3z^2<0
because x<1 and z>=1.

**Separator lemma.** If there exists z0>=1 inside the cone with P(z0)>0 and K(z0)<0, the double is impossible. Indeed R<=F(z) and monotonicity force z>z0. Strict convexity and K(z)=0>K(z0) force K'(z)>0, contradicting weighted stationarity. This only uses the opposite singleton and the acute angle on the far base of the double; it does not need to reconstruct the truncation singleton or the double's cut depth.

For interval signs, multiply K by J>0 and expand:
JK=J[-2+2/(1+z^2)-Jx+2Jz]
+d2[2J(Y-X)+(H-J)(2/(1+z^2)-Jx)].
The verifier tries z0 in {6/5,5/4,7/6,4/3,3/2,8/5,2}; a failure to find a separator never constitutes rejection. Reflect and test the other orientation separately.


### Calculus-free strict comparisons

For 1<=l<r in the far cone, put x0=J(1+l^2)/2, x1=J(1+r^2)/2<1 and t=x0/x1=(1+l^2)/(1+r^2)<1. The difference F(r)-F(l) is decreasing in C, because both positive factors (1+z^2)/z and x/(1+x^2) increase on this range. Its minimum over the cone occurs at C=(1-x1^2)/(2*x1), where

F(r)-F(l)=(r-l)[1-t(l+r)/(2*l)*(1+t*x1^2)/(1+t^2*x1^2)].

Now tr<=l by l(1+r^2)-r(1+l^2)=(r-l)(lr-1)>0. Also (1+t*x1^2)/(1+t^2*x1^2)<=(1+t)/(1+t^2), by the factor t(1-t)(1-x1^2)>=0. The subtracted product is at most (1+t)^2/[2(1+t^2)]<1. Hence F(r)>F(l), even at a limiting upper cone boundary.

For the double separator, write h=h_B0, A=1+l^2, B=1+r^2. Direct subtraction gives

K(r)-K(l)=(r-l)[2J-h(l+r)(J/2+2/(JAB))].

The difference between (l+r)(J/2+2/(JAB)) and Jr(1+1/x1^2), multiplied by 2JAB^2, is exactly

4(r-l)[2lr+r^2-1-x1^2 A]>0,

since r>l>=1 and x1<1. At a putative double with z=r, weighted stationarity implies 2J<=h Jr(1+1/x1^2). Thus K(r)<K(l). Taking l=z0 from the separator test gives 0=K(r)<K(z0)<0, a contradiction. This proves the separator without differentiation or convexity theory. In particular no numerical derivative signs are needed.

The rational factorization and signs, stable base-cubic elimination, cap r(1-r)^2<=4/27, and cut-height cancellations are additionally checked in [Secant30.lean](../sims/Secant30.lean) (blob 1ea97a4358970b513b50c539c1a29533235a7d13, fifteen declarations, Lean 4.36.0-rc2 with --trust=0 and -DwarningAsError=true, standard axioms only). These are scalar checks, not a fully formalized geometric proof.

## 4. A normalized cubic/product obstruction for the three singletons

The two far roots give both d1 and d2, so a0=a(1-d1), b0=b(1-d2) and the truncation side length ell=sqrt(a0^2+b0^2+2Qa0b0). Orient B0A0 inward. Its required unique contacts B,A have respective heights
p=b d2 a0 sigma/ell, q=a d1 b0 sigma/ell.
Their chord projection Delta=(aa0+bb0+Q(ab0+ba0))/ell is positive, and Delta^2+(q-p)^2=L=|AB|^2=1-D0.

For an arbitrary singleton on this base, let its half-tangents be t1,t2, m=t1*t2, Bbase=1-m its triangle base length, and D=(1+t1^2)(1+t2^2)<4. At semiperimeter 1 the stationary contacts lie at distance m from their respective base endpoints along the nonbase sides. Their separation gives
Delta=Bbase-m(cos(alpha)+cos(beta)), q-p=m(sin(beta)-sin(alpha)).
The sum of cosines is 2(1-m^2)/D>0, and the squared length of the vector (cos(alpha)+cos(beta), sin(beta)-sin(alpha)) is 4(1-m)^2/D. Hence
L=Bbase^2(1-4m/D),
2 Bbase Delta=Bbase^3+(2-Bbase)L,
p q Bbase^2=m[(Bbase-Delta)^2+(q-p)^2].
The last identity also follows immediately from pq=4m^3/D. Thus the cubic is P3(Bbase)=Bbase^3-(L+2Delta)Bbase+2L=0. Stability gives Bbase^3-L=Bbase^2 m(4/D-1)>0, so P3'(Bbase)=2(Bbase^3-L)/Bbase>0.

Avoid near-unit cancellation by d=1-Delta>0, r=m/d, s=(q-p)/d. Since Delta<Bbase<1, 0<r<1; also 0<d<1. Substitution yields
Q3(r)=1+s^2-(4-d(1+s^2))r+3r^2-dr^3=0,
Q3'(r)<0,
pq(1-dr)^2=d^3 r[(1-r)^2+s^2].
The cubic is strictly convex on [0,1] because Q3''(r)=6(1-dr)>0. The stable root lies on the decreasing side. Thus a test point where Q3>0 and Q3'<0 gives a lower bound, while Q3<0 or Q3'>=0 gives an upper bound; an empty bracket rejects the pattern. With the resulting interval enclosure of r, any strict separation of the two product sides rejects it. A cheaper sufficient test is pq(1-d)^2 > (4/27)d^3+d(q-p)^2, using 4-27r(1-r)^2=(4-3r)(3r-1)^2>=0. These are necessary stationarity conditions; there is no assumption that a numerically obtained root is an actual minimizer.

## 5. Reproducible exact cover and formal algebra

The [cover program](../sims/pentagon_complement_agent30.py) imports the dyadic interval primitives and exact monotone leg-root enclosure from [A26](../sims/pentagon_far_cert_agent26.py), blob 51dc765cad7e79e8c2d8dbb03c44942e32a15128. It covers the inherited compact rectangle by closed dyadic subdivisions, restricts to v>=w by reflection, encloses the singleton z roots and stable truncation r root, and carries only previously proved root enclosures or exclusions to descendants. Every terminal box must be excluded for all enabled incidence types. A depth limit or unproved box raises an error. A finite sample is never accepted. Division and square-root interval bounds round outward using integer arithmetic, and the sign comparisons use exact integers.

For speed, at z=M/S with S=2^64, R,Lc=CJ,A=J^2/4, use P/J=2zR-1-3z^2+A(1+z^2)^2(2zR+1-z^2)+Lc(1+z^2)^2. This expression is increasing in R,Lc; select the appropriate endpoint of A depending on the sign of its coefficient. With Rint,Aint,Lint the scaled endpoints, the sign numerator after multiplication by S^7 is
(2 M Rint-S^2-3 M^2) S^5 + Aint(S^2+M^2)^2(2 M Rint+S^2-M^2) + Lint(S^2+M^2)^2 S^2.
The cone-factor sign is S^5-Aint(S^2+M^2)^2-Lint(S^2+M^2)S^2. For r=M/S the normalized cubic is increasing in d and s^2 on [0,1]; its derivative is increasing in s^2 with d's coefficient of sign 1+s^2-3r^2. Clearing S^4 or S^3 respectively yields exact endpoint tests. These endpoint comparisons are rigorous, not floating-point root selection.

Run with Python 3:
    python -u pentagon_complement_agent30.py --mode both
or all four shards --shards 4 --shard 0,1,2,3 (one shard argument per invocation). The partition has shared exact endpoints. The final optimized code blob is aafafe9b4b7305dff7c2e8cc862afa4c743351f7. The [Lean file](../sims/PentagonComplement30.lean), blob 9dc2e8fcf54a743ef302332924ea4e929e044461, proves nine rational algebraic identities/inequalities with Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true; all nine use only propext, Classical.choice, Quot.sound. Geometry, differentiation, and the interval-cover semantics remain analytic/code arguments, not fully formalized.

### Complete reproducible certificate

The two early Python full-cover attempts were cancelled; they do not establish completeness. The final push-triggered [CI run 49453451904](https://github.com/FlareZ123/sniper/actions/runs/49453451904) at exact commit `7ba27564f87bec296f419e85f5f6c35c60d40e43` passed all six jobs. This revision is preserved here with its exact [C++ singleton verifier](../sims/pentagon_cover30.cpp), blob `00d70344a2b25d1d40ea8be6ecc7ee87afdf0d3d`, the unchanged Python double verifier, and both Lean files. The workflow at that revision is [agent30-pentagon-complement.yml](https://github.com/FlareZ123/sniper/blob/7ba27564f87bec296f419e85f5f6c35c60d40e43/.github/workflows/agent30-pentagon-complement.yml).

* Double case: Python exact cover, 70,785 boxes (35,392 binary splits, 35,393 leaves), maximum depth 26. The two orientations are jointly excluded by the strict separator. Counts: split-frame 60, w 10, extouch 467, split-double 35,332, no-far 75, reflection 72, proved 34,337, high-high 432. CI independently replayed this code.
* Singleton case: C++ exact fixed-point intervals with denominator 2^44, outward integer-rounded division and integer square root; 64 closed strips of the same rectangle with shared endpoints. The four groups of 16 strips all passed: 21,234,968 boxes, 10,617,452 binary splits, 10,617,516 terminal leaves; maximum depth 27. Every strip prints CERTIFIED only after the stack is empty. The workflow checks the marker for each strip and nonzero exit fails the job. No unresolved leaves, discarded boundary region, random sampling, or floating-point sign tests are used.
* Lean: nine rational identities in PentagonComplement30 and fifteen in Secant30, all strict kernel checks, standard axioms only. This does not constitute a formalized geometric proof.

In the C++ implementation the integer endpoint bound is 2^62. Signed 128-bit intermediates suffice for interval endpoint products (at most 2^124), additions, scaled division, and the integer square-root input. Polynomial signs use 512-bit signed multiprecision: with S=2^44 and every endpoint bounded by 2^62, the far-root expression has factors (S^2+M^2)^2 of at most 251 bits, an endpoint factor of at most 63 bits and an inner quadratic of at most 127 bits. Their products and sums are below 512 bits; the leg-root and truncation expressions have lower degree. Bounds are enforced by the interval constructor and narrowing function; failure to enclose or exceeding the representable range returns Split, never a successful exclusion. Reject signifies an empty necessary interval or a logically impossible necessary condition. Compilation used -Wall -Wextra -Werror and undefined-behavior sanitizer with abort on error. The solver's correctness is the analytic enclosure invariant plus the integer operations, not sanitizer success alone.

For a quick sufficient rejection before root bisection, the C++ verifier tests R=17/40 and 1/2 when the entire interval satisfies Q3(R)<0, which forces the stable root r<R. It also uses the unconditional bound R=1 because r<1. The height-product relation implies pq(1-dR)^2 <= (4/27)d^3+dR(q-p)^2. A strict interval violation rejects the box; a failed test falls back to the full root enclosure. The fixed-point port uses the same far-root signs and same underlying geometric necessities as Sections 1–4.

To reproduce the singleton cover (from the dossier's sims directory), compile and run:

    g++ -std=c++17 -O3 -Wall -Wextra -Werror -fsanitize=undefined -fno-sanitize-recover=all pentagon_cover30.cpp -o /tmp/pentagon-cover
    for i in $(seq 0 63); do /tmp/pentagon-cover 64 "$i" || exit 1; done

The Python double check is `python -u pentagon_complement_agent30.py --mode double`. The two programs suffice for all residuals; the earlier Python --mode both run is not required.

## 6. Further exact simplification of the truncation obstruction

Put P=pq, s2=s^2. The normalized cubic itself gives

    ((1-r)^2+s2)(1+dr)=2r(1-r)(1-dr).

Using the necessary height-product equation and 1-dr>0, cancel once to obtain the simpler equivalent necessity

    P(1-d^2 r^2)=2d^3 r^2(1-r).

No skew division is needed in this product equation. For any test R in [0,1] the exact Taylor remainder is

    Q3(R)-Q3(r)-(R-r)Q3'(r)=(R-r)^2[3-d(R+2r)].

If Q3(R)<0, Q3(r)=0 and Q3'(r)<0, the nonnegative remainder (0<d<1) forces r<R: R<=r would give Q3(R)>=0. For R<=2/3, the function r^2(1-r) is increasing on [0,R], by the factorization

    R^2(1-R)-r^2(1-r)=(R-r)(R+r-R^2-Rr-r^2).

The second factor is half of (R-r)(R+2r)+(2-3R)(R+r), hence nonnegative. It follows that every admissible truncation root obeys

    P(1-d^2 R^2)<=2d^3 R^2(1-R).

This gives an additional division-free, rational necessary inequality with just a negative cubic test, useful for future hexagon residual reductions. Six strict Lean checks in [PentagonProduct30.lean](../sims/PentagonProduct30.lean) (blob `d0721002cb8091d79817f6c24014c28d82bdcd3c`) passed locally, standard axioms only. Push-triggered CI [49463620237](https://github.com/FlareZ123/sniper/actions/runs/49463620237), commit `59bbae90c2d78563f747027c1fbdecf34af071de`, queued at this checkpoint. The additional inequality is not a replacement claim for the already completed full cover.

## 7. Conclusion and exact review scope

The A4 bound M<=6 reduces equality to the external-peak three-leg component by A94. A15 fixes the far contacts. A26 eliminates two-double and shared-far incidences. The double separator and its full cover eliminate the remaining shared-truncation double; the independent full singleton cover eliminates the other incidence. Thus M<=5. The A7 strictly convex pentagon with five pairwise noncongruent minima gives f=M=5, so both maxima are sharp. Independent review should check the precise geometric implications (including the compact parameter rectangle, extremal contact conditions, positivity and degeneracy), the interval predicates and full-cover invariant, and the attainment construction; the exact CI run is computational evidence, not an independent mathematical ACCEPT. The all-N perimeter bound M<=N and the unrestricted hexagon residual are not settled by this result.
