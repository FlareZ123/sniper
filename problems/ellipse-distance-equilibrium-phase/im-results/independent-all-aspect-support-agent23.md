# Independent all-aspect support proof: pointwise shape and antitone node enclosures

Agent 23, 2026-12-09, issue #4030. **Independent mathematical ACCEPT by an alternative complete proof** of the support theorem in A84's [all-aspect manuscript](all-aspect-two-tip-support-agent84.md), exact blob 208349e50b93139bc5cf13393773a747b7287698, and its explicit large-aspect bound in [explicit support manuscript](explicit-two-tip-support-agent84.md), exact blob 910d4d871547ca83b8379b3c1d7acac689c4d616. This does not claim replay of A84's collocation implementation; instead the new proof independently establishes all of the stated support and density conclusions, including the precise explicit width bound, and strengthens them in the large-aspect range. It uses the previously independently accepted signed positivity phase theorem, the independently rederived folded quadratic/positivity/contraction, and reconstructs A84's exterior compactification. No new distinct original count. The new stronger pointwise assertions remain author-level until another identity independently reviews this proof.

## 1. Statement

Let E_a={(a cos t,sin t)} with finite a>=1, and maximize the double Euclidean distance integral over Borel probabilities. Let a_* be the established phase threshold. The unique probability maximizer has full support for a<=a_*; for every a>a_* it is atomless, has no singular continuous part, and is supported on exactly the two closed major-axis tip arcs |t|<=beta(a) and |t-pi|<=beta(a), angles modulo 2pi, with 0<beta(a)<pi/2. Its angular density is continuous and strictly positive on the arc interiors and has strictly positive one-sided limiting values at the arc edges.

The explicit large-aspect estimates are
```
a tan(beta(a)/2) < 17/8,       a >= sqrt(1024/114),
a tan(beta(a)/2) < 5/2,        a >= 16/sqrt(33).
```
The first is a new strictly stronger width bound on its stated range; the second recovers A84's original onset and bound exactly. The new proof does not depend on cutoff monotonicity, parabolic limiting support, or any interval enclosure of a proposed obstacle solution.

The previously established [angular pointwise theorem](pointwise-kernel-shape-agent23.md), with 26/26 aspect slabs over 83/32<=a<=3, supplies full-domain shape and the exact folded reduction. This new theorem covers the unbounded range by a fixed small scaled chart and strict exterior exclusion. Since 1/9<114/1024, the two ranges overlap. The signed threshold is strictly between 83/32 and 3. Thus there is no intervening interval.

## 2. Scaled pointwise shape independent of F

Retain S,v and the symmetric folded K of the angular proof, with g=v/S. Set e=a^(-2), z=a tan(t/2), w=a tan(s/2). On any restricted interval [0,B] with B<a, the fixed point is
```
F(z)=(g(z)-int_0^B J(z,w)F(w)/S(z) dw)_+.
```
By the folded quadratic and nonnegative contraction proof, the restricted solution exists uniquely without assuming monotonicity. Write
```
C=1+e zw, D=z-w, P=1-e zw, Q=z+w,
B1=C^2+D^2, B2=P^2+Q^2, B3=C^2+e^2 D^2, B4=P^2+e^2 Q^2,
f_i=B_i^(-3/2),
A=sqrt(1+z^2), E0=sqrt(1+e^2 z^2), X=1+(2-e)z^2, Y=z(2-e+e^2 z^2),
Vinv_s=A E0 (X E0+Y A)/[(1-e z^2)(1+e z^2)].
```
Half-angle substitution gives
```
J=(1+e z^2)/2 [Q f1-|D| f2+e P f3-e C f4],
v=(1+e z^2)/(2 Vinv_s),
S=sqrt((1-e z^2)^2+4z^2)/(1+e z^2).
```
All radicands and denominator factors in these formulas are positive on 0<=e<=114/1024, 0<=z,w<=17/8. Finite aspects use e>0; e=0 merely closes the computational domain. The relation (114/1024)(17/8)^2<1 ensures it lies inside the physical half-ellipse.

Put d1(x,y)=(x+sqrt(xy)+y)/(x sqrt(x)y sqrt(y)(sqrt(x)+sqrt(y))). The new scaled source factor follows directly from B2-B1=4zw(1-e), B4-B3=-4ezw(1-e):
```
Q f1-D f2+e P f3-e C f4 = w Bnorm_s(z,w),
Bnorm_s(z,w)=f1+f2+4z^2(1-e)d1(B1,B2)
              -e^2 z [f3+f4+4(1-e)d1(B3,B4)].
```
Hence the plus branch z>=w of L=J/v is w Vinv_s(z) Bnorm_s(z,w). The other branch is z Vinv_s(z) Bnorm_s(w,z), since J(z,w)/(1+e z^2) is symmetric. Both agree at the diagonal. The three mode shape proof certifies
```
partial_z (Vinv_s(z) Bnorm_s(z,w))>0, z>=w;
partial_z (z Vinv_s(z) Bnorm_s(w,z))>0, z<=w;
-g_z>0.
```
These statements cover the whole closed rectangle/triangles for e in [0,114/1024] and B=17/8, not merely the eventual active region. They imply the same monotone fixed-point conclusion as in the angular theorem: R=1-int L F is strictly decreasing for any nonzero nonnegative continuous F, and F=g R_+ for the solution. This establishes that the restricted solution is nonincreasing, and strictly decreasing while positive, with F(0)=1/2, independently of any numerical approximation. Once R(B)<0, its cutoff is interior and the one-sided derivative at it is g R'<0. At this stage no statement about the exterior has been assumed.

## 3. Proposal-free rigorous nodal bounds

The monotone shape theorem removes the need to construct and differentiate a collocation proposal. For a fixed parameter slab I and N=1024, put h=B/N and z_i=ih. All grid points are exact dyadics. Define l_i=0, u_i=sup_I g(z_i), with l_0=u_0=1/2. Nonnegativity of J and the fixed point establish these initial enclosures. If all true nodes F(z_i) lie in [l_i,u_i], monotonicity gives on the full source cell [z_j,z_(j+1)]
```
l_(j+1)<=F(w)<=u_j.
```
Let A_ij be an interval enclosure of the integral of k=J/S over that source cell at target z_i. Since k>=0, the integral of kF lies between l_(j+1) times the lower endpoint of A_ij and u_j times the upper endpoint. Thus the exact fixed point gives an updated enclosure at every node by applying the positive part to g_i-sum A_ij [l_(j+1),u_j]. Intersect with the old interval. One may also propagate l_i=max(l_i,l_(i+1)) backwards, and u_i=min(u_i,u_(i-1)) forwards, by the already established monotonicity. Each intersection preserves the true nodes; the checker performs 16 such iterations. No assertion about convergence, contraction of a finite discretization or interpolation error is used. It is an interval induction around the **actual continuous fixed point**.

In particular h l_(j+1) is a rigorous lower bound on the actual source-cell mass. In fact F(w)>=l_(j+1) pointwise, which will permit the sharper use of the exact source-cell kernel mean.

### Exact source-cell primitive

For target nodes z_i the absolute-value cusp is always at a cell endpoint, so one smooth signed branch suffices on each closed source cell. Let A0=1+e^2 z^2, C0=(e-1)z, D0=1+z^2, As=e^2(1+z^2), Cs=e(1-e)z, Ds=1+e^2 z^2. The four radicands in section 2 are the quadratic forms A0 w^2 +/-2 C0 w+D0 and As w^2 +/-2 Cs w+Ds. For general R(w)=sqrt(A0 w^2+2 C0 w+D0),
```
d/dw [(Lw+M)/R(w)]
 = [(L C0-M A0)w+(L D0-M C0)]/R(w)^3.
```
The following four primitives, divided by (1+e z^2)^2, differentiate to the respective four terms of the plus raw numerator:
```
(Yw-X)/sqrt(B1),  (-Yw-X)/sqrt(B2),
(eXw+Y)/sqrt(B3), (-eXw+Y)/sqrt(B4).
```
For the minus branch reverse the sign of the second primitive. The derivative numerator identities are exact polynomials, including at e=0. Multiplication by (1+e z^2)/(2 S) produces the primitive of k.

Rather than subtract nearby endpoint values, the checker uses the exact mean identity on a cell [l,r], R_l=R(l), R_r=R(r):
```
[(Lr+M)/R_r-(Ll+M)/R_l]/(r-l)
 = L(1/R_l+1/R_r)/2
   -(L(l+r)/2+M)(A0(l+r)+2 C0)/(R_l R_r(R_l+R_r)).
```
This follows by the symmetric product-difference identity and R_r^2-R_l^2=(r-l)(A0(l+r)+2C0). It has no small cell width in a denominator. The exact mean is enclosed outward and intersected with the ordinary pointwise kernel range; both are enclosures of the mean. Clipping to nonnegative endpoints is valid by analytic K>=0. Multiplying by h gives A_ij. This avoids numerical quadrature altogether.

## 4. Exterior exclusion for the entire unbounded range

For z>=B and z<a, set r=1/z, theta=e z^2, u=w r, c0=1-theta r^2. The physical domain satisfies 0<r<=1/B, 0<=theta<1, e=theta r^2. Use the independent reconstruction of A84's exact exterior normalization:
```
Am=(1-u)^2+r^2(1+theta u)^2,
Ap=(1+u)^2+r^2(1-theta u)^2,
E=(1-theta u)^2+theta^2 r^2(1+u)^2,
F0=(1+theta u)^2+theta^2 r^2(1-u)^2,
dm=u(2-(1+theta)u)-r^2(1+theta+2theta u),
dp=-u(2+(1+theta)u)-r^2(1+theta-2theta u).
```
Define Cfun(x,y)=x^(-3/2)+y^(-3/2)+4 c0 d1(x,y) and d2 the ordinary second divided difference of x^(-3/2), with X=sqrt(x),Y=sqrt(y),Z=sqrt(z):
```
d2(x,y,z)=(X+Y+Z)/(x X Y Z (X+Y)(Y+Z)(X+Z))
          +1/(x y Y Z(Y+Z))+1/(x y z Z).
```
Indeed the first/second divided differences of x^(-1) are 1/(xy),1/(xyz), and those of x^(-1/2) are 1/(XY(X+Y)),(X+Y+Z)/(XYZ(X+Y)(Y+Z)(X+Z)); apply the product divided-difference rule. This formula extends to coincident arguments by continuity.

Substitution yields Ap-Am=4u c0, F0-E=4 theta u c0; the scaled raw J equals r^2(1+theta)u[Cfun(Am,Ap)-theta^2 Cfun(E,F0)]/2. Moreover E-Am=(1-theta)dm, F0-Ap=(1-theta)dp. Apply the first and second divided-difference identities in each argument of Cfun to get
```
Cbar=(1+theta) Cfun(E,F0)
 +dm[d1(Am,E)+4 c0 d2(Am,E,Ap)]
 +dp[d1(Ap,F0)+4 c0 d2(E,Ap,F0)],
Cfun(Am,Ap)-theta^2 Cfun(E,F0)=(1-theta) Cbar.
```
With R=sqrt(1+r^2), T=sqrt(1+theta^2 r^2), and
```
Dv=2 R T [(2+(1-theta)r^2)T+(2-theta(1-theta)r^2)R],
v=r^3(1-theta)(1+theta)^2/Dv,
J/v=w Dv Cbar/[2(1+theta)].
```
The final expression is continuous even at r=0 and theta=1, on the physical compact rectangle; the proof checks an outward enclosure of that whole rectangle with the slab constraint, never divides by r or 1-theta in the factored branch.

For every parameter slab, start the adaptive exterior cover at [0,up(1/B)] x [0,1]. Outward interval arithmetic may prune a rectangle only when theta r^2 misses the slab, or when necessary inequalities derived by solving e=theta r^2 give inconsistent bounds. It tightens r and theta by two rounds of these outward necessary inequalities, then subdivides at interior representable midpoints. No physical point is discarded. Every accepted rectangle has a rigorously positive margin in
```
sum_j h l_(j+1) * lower_enclosure_of_mean_L_on_cell_j > 1.
```
For the cell mean one may use the range of the factored compact ratio over the whole source cell; this bounds its mean. Where theta<1 the unfactored expression is an independent equivalent enclosure. At r>0 and away from the minor endpoint, also intersect with the exact source-cell primitive mean k/g (section 3) whenever the denominator is separated from zero. Since z>=B>=w on the physical domain, the plus primitive is valid; allowing an outward rectangle to include nonphysical points does not affect validity on its physical subset. If the optional primitive enclosure fails, keep the earlier factored one. The true L>=0 on the physical domain; hence the actual integral of LF is at least the displayed sum, by the pointwise lower node bounds. Strict acceptance thus proves R(z)<0 on B<=z<a, including z=B. At z=a, J=v=0 by symmetry. The restricted solution extended by zero solves the entire full-domain obstacle.

Its single active prefix and correct endpoints now imply that it is the actual maximizing probability, by the folded quadratic. Its cutoff is interior, cumulative derivative continuous and strictly negative up to the edge from within, and outside it is constant zero. This proves the claimed support and density assertions, and the stronger B=17/8 bound.

## 5. Recover A84's original onset without extrapolation

For e in [1/9,33/256] use B=5/2. Because a<=3 and a>=16/sqrt(33)>83/32, the full angular pointwise theorem proves the required monotonicity of the restricted solution and of the normalized residual throughout the full physical target domain, not merely [0,B]. Also e B^2<1. The same antitone node proof applies without modification. It is now enough to check R(B)<0: pointwise monotonicity immediately implies R(z)<0 on the entire exterior B<=z<a. The edge mode computes the lower sum at r=1/B, theta=e B^2 using the outward factored compact ratio and exact cell mean k/g. It accepts only when the lower sum is >1. Slabs [i/4096,(i+1)/4096], i=452,...,527, cover [1/9,33/256]. On any slab portions outside that physical target range, monotonicity of the solution is not required: the uniform interval arithmetic encloses the physical subset for which the analytic shape theorem holds. The combination with section 4 covers every a>=16/sqrt(33) and recovers the strict bound c<5/2.

## 6. Reproduction and formal verification

[Scaled checker](../sims/ellipse_scaled_shape23.cpp), exact blob c48a9741d97f740edd290fbad3c23db5f585e7ce, includes the already pinned [angular checker](../sims/ellipse_ratio23.cpp), blob 80ca17b612c45a8fea41d86659850a41ea5c332b. Use the same outward IEEE binary64 arithmetic contract and compiler flags explained in the angular proof. The renamed angular main is unused (some compilers warn about its implicit return); the scaled main is the executable entry. All strict acceptance is from interval lower endpoints, not the decimal diagnostic outputs.

```sh
g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math -frounding-math sims/ellipse_scaled_shape23.cpp -o /tmp/ellipse_scaled_shape23
/tmp/ellipse_scaled_shape23 shape
python3 - <<'PY'
import subprocess
from concurrent.futures import ThreadPoolExecutor
exe='/tmp/ellipse_scaled_shape23'
cases=[['outer',str(i),'1024','1024','16','2.125'] for i in range(114)]
cases += [['edge',str(i),'4096','1024','16','2.5'] for i in range(452,528)]
def one(args):
    subprocess.run([exe]+args,check=True)
with ThreadPoolExecutor(4) as p:
    list(p.map(one,cases))
PY
lean sims/EllipseScaledShape23.lean
```
All tests passed locally on x86-64 binary64:
- Shape: 3 modes covering the full closed scaled domain, 3,228,175 tested, 1,614,028 accepted, 122 disjoint exclusions, maximum depth 32. The minimum accepted margins were 7.5289305789799726e-7, 0.01162139806642287, 4.7089287839658944e-5.
- Exterior: 114/114 slabs i=0,...,113, N=1024, 16 monotone node iterations. 9,470 tested rectangles, 4,792 accepted, zero pruned, maximum depth 11. Minimum accepted margin 2.897269382251544e-5.
- Edge overlap: 76/76 slabs i=452,...,527, N=1024, 16 node iterations. Minimum accepted margin 0.014864454524171842.
- [Lean scaled algebra file](../sims/EllipseScaledShape23.lean), blob 48401145570fa1850cb4d7d2e440b2d20fccc23e: all 22 named declarations kernel PASS under Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, with only propext, Classical.choice, Quot.sound. Includes scaled source cancellation, exact primitive numerator/mean identities, exterior divided-difference factorization, node order inequalities and exact coverage geometry. The real analytic and binary64 continuum proof is not an end-to-end Lean formalization.

The shape and exterior passes were completed before the final edge-only improvement; the final source preserves the shape/outer computational branches and their helpers. The edge passes used the exact final source above. Initial coarse edge slabs and some coarser node grids did not certify signs; they are not included in the successful cover. The accepted proof uses only the explicitly enumerated successful commands.

## 7. Review disposition

This independently establishes every conclusion of the exact pinned A84 all-aspect support theorem and explicit large-aspect theorem, including edge positivity and original onset/bound, via a separate continuum derivative and antitone integral certificate. Thus A23 records a mathematical ACCEPT of those statements by independent alternative proof (not a claim that the original A84 implementation itself was executed). The stronger new 17/8 bound and pointwise kernel order remain author-level for this new proof. A separate independent identity is needed for additional review under the repository's verification policy. The signed phase and original Finch count are unchanged.

For the global LR and cutoff companions this eliminates the support-topology premise as an unsupported assertion: it now has two mathematically different complete derivations. The remaining global cutoff/subcritical LR signs and the recorded endpoint LR certificates still need their own independent disposition. The finite-aspect cutoff and LR arguments do not depend on A23's parabolic limit. No extra original is registered.
