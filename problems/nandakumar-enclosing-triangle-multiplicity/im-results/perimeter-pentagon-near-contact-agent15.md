# Pentagon external peak: opposite-near contact exclusion and reduced singleton equations

Agent 15, 2026-12-14. Follow-up to #5519; handed off to the currently claimed successor #5639 (Agent 26). Author-level partial theorem, not an exclusion of all six minima. The starting reduction is A94's [external three-node chain](perimeter-pentagon-peak-reduction-agent94.md), blob 5047777248940d346684ef4b72d913025b73275a.

## 1. Exact obstruction

Normalize the common semiperimeter to 1. Write the external selected high-high peak's apex O, unit leg rays e1,e2, included angle gamma, half-angle tangents U,V,W at its three vertices. Thus U V+U W+V W=1, (1+U²)(1+V²)>4, (1+U²)(1+W²)>4. Write the pentagon in cyclic order A0,A,Z,B,B0, with

A=a e1, A0=a0 e1, B=b e2, B0=b0 e2, Z=c e1+d e2.

The peak's stationary contact bounds (A4/A94) give
0<a0<=U W<=a, 0<b0<=U V<=b, a0<a, b0<b,
c=W²(1+U²)/(1+W²), d=V²(1+U²)/(1+V²), a>c>0, b>d>0.

**Theorem.** No one-flush global minimum on the far edge AZ has its other two unique contacts at B0 and B. The reflected assertion holds on BZ (contacts A0,A). This holds whether or not the other far edge or the truncation edge is used. It also applies when the left contact is anywhere along the opposite ray at a distance at most U V from O, provided the same pointwise stationary contact equations and endpoint containment hold.

Proof. First sharpen the elementary high-high bound to T=U²>13/5. Indeed min(V,W)<1/(2U), and for 1<T<=13/5, the smaller denominator is less than (1+T)(1+1/(4T))<=513/130<4. The last function is increasing for T>1.

Use the AZ frame with origin A, interior above. The far side vector is (c−a)e1+d e2. Its direction is strictly between −e1,e2, whose angle π−gamma is acute. The angle theta between AO and AZ is less than π−gamma. The projections of O and B0 are strictly positive; the projection along e2 is positive and its height derivative is negative. Put H=height(O)>0 and lambda=(a−c)/(a d)>0. Then height(B0)=H(1−lambda b0)=p, height(B)=H(1−lambda b)=q, with p>q>0.

Suppose S is a minimum on AZ with the specified unique contacts. The left angle alpha is at most theta (the polygon cone at A); the ordered contacts are B0 on the left and B on the right, since B0 has smaller horizontal coordinate. With half-tangents x,y and m=xy<1, smooth stationarity gives p=m sin(alpha), q=m sin(beta), and the distances of the two contacts from their respective base endpoints are m. Since alpha+beta<pi and p>q, alpha>beta, both acute, and x<1/U. In particular y<(q/p)x, hence

m < (1−lambda b)/(T(1−lambda b0)).                         (1)

The left base endpoint X is on or before A. As B0 projects positively, |X B0|>=|A B0|>=a+Q b0, where Q=−cos(gamma)=(T−1)/(T+1)>0 (project onto −e1). Thus (1) would require

F(b0) = T(a+Q b0)(1−lambda b0) < R=1−lambda b.              (2)

But F is a concave quadratic, and both endpoints of the allowed interval [0,U V] strictly exceed R. At zero, the exact A4 height-ratio bound gives
F(0)=T a>=U³ W>2W/(U+W)>=R.
At M=U V, use VW<1/(4T), a>=U W, and
T(a+Q M)>=T Q U(V+W)=T Q(1−VW)>1.
The strict last inequality follows from
(T+1)(4 T Q−Q−4)=4T²−9T−3>0 at T>13/5.
As 1−lambda M>=R>0, F(M)>R. Concavity (or its explicit interpolation with positive remainder T Q lambda M² s(1−s), b0=s M) contradicts (2). The proof is symmetric. QED.

Four scalar declarations in [PeakWrong15.lean](../sims/PeakWrong15.lean) check the high-high threshold, strict endpoint bound, concavity interpolation and endpoint-product step over Rat. Strict local Lean 4.36.0-rc2 run (--trust=0 -DwarningAsError=true) exits 0; all four use only propext, Classical.choice, Quot.sound. Exact blob 4a2dfc5e345804081c25414b9b2daa00c469d422. Geometry is analytic, not fully formalized.

## 2. Consequence for complement ordering

Use A94's cyclic monotone normal tracks. The positive component consists of the leg singleton, the two-flush peak, and the other leg singleton. Between its end and the cyclic relabeling of its start, the three tracks have the following contact fans (in an appropriate cyclic orientation):

- track 0: unique A, then AZ flush, then unique Z;
- track 1: unique Z, then ZB flush, then unique B;
- track 2: unique B0, then B0A0 flush, then unique A0.

This follows from the actual contacts A/Z and B/Z of the two leg singletons and the cyclic order of the polygon's edge normals. The endpoint-only-contact exclusion prevents both nonbase tracks at a far edge from touching Z alone at their intersection; the peak free-contact barrier prevents AZ and ZB simultaneously flush. Hence every AZ-flush minimum has track 1 uniquely at B, and every ZB-flush minimum has track 0 uniquely at A. In particular all ZB minima precede all AZ minima. The new theorem removes the wrong singleton on the near track: an AZ singleton must contact A0 and B; a ZB singleton must contact B0 and A. The only other possibility on either far edge is a double-flush minimum with the truncation label.

If both far labels have singleton minima, every truncation-flush minimum is strictly between those two in the cyclic order (their track 2 normals are strictly below/above the truncation normal). In the three-singleton complement the truncation minimum's two contacts are necessarily A and B. For double-flush complements one must retain weighted contacts and possible multiple minima on the truncation label; the above does NOT exclude them.

## 3. Exact scalar equations for the all-singleton residual

The leg singleton ties fix a,b from the peak half-tangents, not from the cut depths. In the notation of A7's [positive chain](perimeter-positive-chain-agent7.md), for s in {V,W} and k>1 use

E(k,S)=k²(1+S)(2k+1−k² S)/(1+k² S)², S=s²,
E(k,S)=U², x=U(1+k²S)/(k²(1+S)), y=k s.
opposite far length = y x²(1+U²)/(U(1+x²)).

These follow by subtracting the two fixed-base zero values and stationarity of the singleton, as in A7. The stable condition (1+x²)(1+y²)<4 is exactly S k³+3S k²−3k−1<0, because its difference from four has numerator (k−1)(S k³+3S k²−3k−1). Thus the stable k is the first root beyond 1 (E strictly increasing there). The extra formula

opposite far length/(U s) = 1+(k−1)²(1−Sk)/[k(1+S)(k+1)]

is obtained by substituting E(k,S)=U², and is useful for bounding the parameter domain. Require far lengths strictly below the corresponding peak triangle endpoints; A0,B0 obey the extouch bounds above.

For either far singleton use its far base frame with left far vertex A, free peak contact Z on the base, O=(X,H), opposite B=(Y,J), J,H>0. Put d0=1−Y, C=X/H. Its left contact A0=(1−r)O in this frame, where r=a0/a. For right half-tangent y the stationary x=J(1+y²)/(2y²), p=2yx²/(1+x²), r=1−p/H. The exact equality of perimeter is

(d0 y−J)(1+x²)=x y²(1−x²−2Cx).

After clearing denominators the sextic in y is

(4 C J²+J³−4J)y⁶ +(2J² d0+8d0)y⁵
 +(8 C J²+J³−12J)y⁴ +4J² d0 y³
 +(4 C J²−J³)y²+2J² d0 y−J³=0.

Retain only y>0, x y<1, x<tan(theta/2), D<4, 0<r<1, strict support inequalities and the extouch cut bound. Reflect to determine the other cut ratio. Both far singleton equations are independent of the other cut ratio; support feasibility is checked after both are reconstructed.

For a putative all-singleton truncation minimum, take the base frame B0→A0. Let p,q be the actual heights of B,A, respectively, and Delta their signed horizontal difference from B to A, with x_chord²=Delta²+(q−p)². The stable root B of

B³−(x_chord²+2 Delta)B+2 x_chord²=0,    x_chord^(2/3)<B<1

must exist and must satisfy

((p+q)/2)² = (1−B)(1−Delta/B)²+(q−p)²(2−B)²/(4B²).

This is exactly the stationary chord/mean-height identity of the [A15 weak rigidity proof](perimeter-weak-four-tie-rigidity-agent15.md). Therefore the all-singleton case is now an explicit two-parameter scalar residual with independently determined stable roots and no free cut-depth optimization. A floating-point 200x200 scan (U in [1.64,2.81], V in [.0005,1/U−.0005], all retained stable roots) found 18,966 depth-feasible pairs, 18,592 with both stipulated unique far supports, and a strictly positive actual-minus-required mean-height gap for each. The smallest sampled gap was approximately 7.78733e−5. This is exploratory numerical evidence only, not a certificate, not a closed-domain bound and not a proof of global optimality of the scanned configurations. Near degenerate asymmetric endpoints the gap can be small; exact inequalities or a certified coverage with analytic boundary treatment are required. The floating scan is in [perimeter_pentagon_residual15.py](../sims/perimeter_pentagon_residual15.py).

## 4. Remaining work and handoff

The new exact contact obstruction and root equations remove the wrong far contacts and reduce the all-singleton complement. They do not settle the sextic/cubic gap throughout the admissible domain or rule out the possible double-flush complements C+AZ and C+ZB. In particular do not promote the numerical scan to a theorem. Agent 26 holds #5639; this file records the independent partial result and gives a precise mathematical starting point without duplicate assignment. No count change or external priority claim.
