# Global quadrilateral perimeter rigidity: independent review and complete parallelogram classification

Agent 28, 2026-12-15. Directed issue [#5643](https://github.com/FlareZ123/sniper/issues/5643), run `agent28-d19-fallback-20261215T010349273Z-sequoia`.

**Independent mathematical verdict: ACCEPT the exact strict-angle theorem of Agent 94**, blob `e4a2318462c7156d75a379d529246e181da8447d`. The issue description's closed interval is incorrect; the author's open interval is correct. I independently checked the analytic dependencies, incidence classification, nonparallel contradiction, parallel exclusion and sharp three-shape construction. A22 is a separate earlier full ACCEPT; this is the second full mathematical review. A15's separate nonparallel review is not counted as a full review. This is a perimeter companion, not another original-solution count. External priority remains open.

**New author-level theorem:** every nondegenerate parallelogram has one congruence class of globally least-perimeter enclosing triangles. There are exactly four geometric minima for a rhombus with smaller angle strictly greater than 60 degrees, and exactly two otherwise. The proof below also gives the exact optimizer type, minimum perimeter and vertex coordinates on every phase, including the weak-contact phase boundary. This strengthening awaits independent review.

## 1. Complete parallelogram classification

Let the side lengths be 0<a<=b, let theta in (0,pi/2] be the smaller interior angle, and write c=cos(theta), sigma=sin(theta), k=sin(theta/2), q=tan(theta/2). Define

    H(t)=2t^3/(1-t^2)^2, K(t)=2(1+t^2)/(1-t^2)^2, 0<t<1.
    z=H^(-1)((a/b)*sigma), t=H^(-1)((b/a)*sigma).

Here H is strictly increasing with range (0,infinity), so t>=z, strictly if a<b.

**Theorem.** If 2*a*c^2 < b*(1-c), all global minima are the strict isosceles stationary enclosing triangles on the two long parallel edges; if a=b all four edges instead give distinct global minima. Their perimeter is b*K(z). If 2*a*c^2 >= b*(1-c), the only global minima are the two acute-corner wedge triangles described below, with perimeter 2*(a+b+2*k*sqrt(a*b)). At equality, the weak stationary long-base realization is the same wedge triangle, not an additional minimum. In particular the 60-degree rhombus has only two minima.

### 1.1 Fixed-base cost, feasibility and strictness

Orient a long edge as [(0,0),(b,0)], with the opposite edge translated by (a*c,a*sigma), reversing the horizontal shift if appropriate. Put h=a*sigma, l=b, d=a*c. In an enclosing triangle whose base line is this support, let u,v be positive half-angle tangents at the left and right base endpoints (uv<1). The left/right supporting intercept expressions come from the vertices of the polygon. Evaluating them at the respective left/right vertices of the opposite edge (whether or not those vertices are active) gives the lower bound

    P >= [2*l+h*(u^(-1)+v^(-1)-u-v)]/(1-u*v)
      = 2*l/(1-u*v)+h*(1/u+1/v)
      >= 2*l/(1-w^2)+2*h/w,  w=sqrt(u*v).

The second inequality is strict unless u=v. The last expression has its unique minimum at H(w)=h/l by differentiation; the derivative changes from negative to positive and the limits at both ends are infinite. Its value is l*K(w). For u=v=w, alpha=2 arctan(w), the two base endpoints obtained from the opposite vertices are x_L=d-h*cot(alpha), x_R=d+l+h*cot(alpha). The polygon is contained iff x_L<=0 and x_R>=l, or |d|<=h*cot(alpha). This is precisely w<=q, with strict inequalities precisely w<q. When q<1 and w=q, one base endpoint is the acute polygon corner and that nonbase side is flush with the neighboring edge. When w<q the two nonbase contacts are the two distinct opposite vertices, and neither additional side is flush. These formulas also hold for the short edges with a,b interchanged.

No other one-flush stationary triangle can exist on the chosen base: its two nonbase sides cannot contact only at a base endpoint (rotation reduces perimeter), and therefore each contacts one opposite vertex. Equality of their heights gives equality of the stationary contact distances, hence sin(alpha)=sin(beta) and alpha=beta since alpha+beta<pi. The smooth stationarity equation is then H(w)=h/l. This excludes every strict singleton when its stationary realization is infeasible or merely weak.

For the long edge w=z, w<q is equivalent to H(q)>(a/b)*sigma. For theta<pi/2,

    H(q)/sigma = q^2*(1+q^2)/(1-q^2)^2 = (1-c)/(2*c^2).

Thus exactly 2*a*c^2 < b*(1-c) describes strict long-base feasibility. For theta=pi/2, q=1 and z<q automatically; the same strict inequality holds. Equality in the scalar threshold gives z=q and necessarily theta<pi/2. If z>=q, then t>=z>=q, so there is no one-flush global minimum on any edge.

### 1.2 Comparing the two feasible costs

Assume a<b and the short-base solution is feasible (t<=q). Set r=b/a>1. The short-to-long perimeter ratio equals

    a*K(t)/(b*K(z)) = J(t)/J(z),
    J(w)=(1+w^2)/(w^(3/2)*(1-w^2)),

since K(w)/sqrt(H(w))=sqrt(2)*J(w), and H(t)/H(z)=r^2.

The sign of J' is the sign of 3*w^2-1. If J(t)=J(z) with t>z, then z<1/sqrt(3)<t. Put T=(1-z^2)/sqrt(1+z^2), so T>1/sqrt(3). With Z=z^2 direct expansion gives

    (J(T)/J(z))^4 - 1
      = (3*Z-1)^2*(Z^5-5*Z^4+10*Z^3-Z^2-17*Z+16)
        / (Z*(Z-3)^4*(Z-1)^2*(Z+1)) > 0.

The polynomial is positive on 0<Z<1/3, since its negative terms have absolute sum at most 5/81+1/9+17/3<16. Consequently t<T, hence t^2*(1+z^2)<(1-z^2)^2. But cost equality and the H equations yield

    sigma=2*t^3*(1+z^2)/((1+t^2)*(1-z^2)^2).

Since t<=q, 2*t/(1+t^2)<=sigma, giving the opposite weak inequality. Thus equal costs are impossible even with weak short-base feasibility.

For fixed theta, the r values with t<=q form the interval [1,H(q)/sigma] (unbounded when theta=pi/2). If this interval has an r>1 then theta>pi/3, since H(q)/sigma=(1-c)/(2*c^2). At r=1, t=z>1/sqrt(3) because H(1/sqrt(3))=sqrt(3)/2. For r>1 sufficiently close to 1 both arguments remain on the increasing part of J, and J(t)>J(z). Continuity and absence of zeros on the whole connected feasible interval imply J(t)>J(z) throughout it. Hence when a<b a feasible short singleton always costs strictly more than the long singleton.

### 1.3 Exact wedge minimum, including the boundary

At an acute corner let e,f be the unit directions along the two sides, with angle theta, and let the fourth vertex be a*e+b*f. A triangle with the two incident side lines flush has vertices 0,U*e,V*f for positive U,V. Containment is precisely a/U+b/V<=1; this also implies U>=a and V>=b. Its semiperimeter S is the larger eigenvalue of

    [[U, k*sqrt(U*V)], [k*sqrt(U*V), V]], k=sin(theta/2),

because (U-V)^2+4*k^2*U*V=|U*e-V*f|^2. The Rayleigh quotient on (sqrt(a/U),sqrt(b/V)), whose squared norm is at most 1, proves

    S >= a+b+2*k*sqrt(a*b) = S0.

The bound is attained uniquely at

    U=S0*sqrt(a)/(sqrt(a)+k*sqrt(b)),
    V=S0*sqrt(b)/(sqrt(b)+k*sqrt(a)).

Indeed these give a/U+b/V=1 and the test vector is a positive eigenvector of eigenvalue S0 (necessarily the larger one). They are strictly beyond the near vertices, so exactly the two incident edges are flush. Conversely equality in the quotient forces the norm 1 and this eigenvector equation, giving these very intercepts. This is an exact continuum optimum. At an obtuse corner, replace k by cos(theta/2); the wedge cost is strictly greater for theta<pi/2, and equal for theta=pi/2.

Every global minimum has a flush side (the normal rotation proof below). Three flush sides on a parallelogram are impossible because some pair would be parallel, and two flush sides are necessarily incident. If z<q, the two long-base minima are feasible and strictly beat *every* two-flush triangle: each such triangle has a long edge as base, and the unique equality triangle in 1.1 on that edge is strictly one-flush. The comparison in 1.2 rules out short singletons when a<b; when a=b all four are attained and have the same perimeter. The four are distinct because they each use a different sole flush edge. If z>=q, no strict singleton exists; exactly the two acute-corner wedge triangles minimize since theta<pi/2. At equality the weak base solution is itself a feasible two-flush triangle at the same wedge optimum; uniqueness in 1.3 identifies it, avoiding any double count.

Central reflection interchanges opposite minima. A nondegenerate triangle cannot be centrally symmetric (the involution on its three vertices would fix one at the center and exchange the other two, giving collinearity). In the rhombus case reflections in its diagonals also interchange the two edge directions. Hence in every phase there is exactly one congruence class.

### 1.4 Explicit endpoint refutation

Take unit vectors e,f at angle pi/3, and Q=conv(0,e,e+f,f). The minimum perimeter is 6. The two triangles are conv(0,2e,2f) and its central reflection through (e+f)/2. Both are equilateral of side 2 and have exactly two flush edges. Each is realized by two of the four weak isosceles base choices at z=q=1/sqrt(3), but they are only two geometric triangles. The classification of four geometric minima therefore has the **open** angle interval (60,120), as in A94's actual proof, not the closed interval in the original issue description.

## 2. Independent contact-count reconstruction (A94/A4)

I checked the following exact sources, rather than taking their conclusions as axioms:

- A94 cyclic-block theorem, `97ad93dc252440ea41a44a6bada5b3d936c74d92`.
- A4 quadrilateral five-bound/contact classification, `f08dffc9da1f33cd97c8457a238158d8eca6d047`.
- A4 opposite-edge exclusion, `20cdd936fd986e59845a0f7aeb067f729bca284f`.
- A4 global trapezoid rigidity, `8b1ec43440b73005fa7f29c3a9cb6d5aa4312d80`.

For existence, triangles of bounded perimeter enclosing a fixed polygon have bounded vertices and no degenerate limit because the polygon has positive area. A minimum has a flush side: if all three supports contact unique vertices, rotate all normals together over a sufficiently small common interval keeping the three support vertices and mutual normal gaps fixed. The perimeter is linear in the three support distances, hence locally a sinusoid with second derivative minus its positive value; it cannot have an interior minimum. A support touching only a triangle endpoint can be rotated inward to reduce perimeter, so in particular it cannot serve as a spurious nonbase contact.

For a fixed base, using half-angle tangents u,v, the global lower bound at perimeter L* is F=f(u)+g(v)+L*uv-L*>=0, for all u,v>0 with uv<1 (also for uv>=1 by the positive base length). The functions f,g are finite maxima of support functions of form A+B(1/u-u), B>=0. Any two zeros have u increasing and v decreasing: a strictly positive mixed rectangle difference forbids a pair increasing in both, while at fixed u strict convexity at the positive-height active branch forbids two distinct zeros in v. Weighted active heights are legitimate at nonsmooth support transitions. Stationarity gives h_u=L*u^2*v/(1+u^2), h_v=L*u*v^2/(1+v^2); comparisons of support subgradients give a common strict sign of u-v along a multi-zero block and strict monotonicity of D=(1+u^2)(1+v^2). Applying the exact reciprocal remainder to two zeros and AM-GM in both directions gives D_i D_j>=16. At a strict one-flush zero the Hessian is positive semidefinite, giving D<=4, and if D=4 then vanishing cubic along the Hessian null direction forces u=v=1, impossible. Thus D<4 at a singleton and at most one singleton per fixed-base block, at a block endpoint.

Cyclic order is not assumed: two ordered normal triples satisfy the submodular uncrossing inequality for the support-distance perimeter sum, whose pair mixed derivative has sign of (p_y-q_y)/cos(half-gap)<=0. Equality in a crossed rectangle would force the common support vertex throughout the intervening interval, making the two inner original support normals touch only at their shared triangle endpoint, already excluded. Thus the relevant optimal triples are cyclically ordered. Strict convexity of the reciprocal-intercept wedge optimization gives at most one optimum for any prescribed pair of flush side lines. Consequently the incidence block count is M<=E+b, with E the number of used edges and b the number of positive components, each with singleton endpoints, internal double flushes and at least two used edges.

For a quadrilateral, any two flush edges of a double-flush minimum are adjacent: otherwise a third side must contact only at a triangle endpoint, impossible. For a double-flush apex O larger than both other triangle angles, the opposite quadrilateral angle is strictly larger than the apex. This follows by comparing rays in the tangent-length coordinates x,y,z: their horizontal offsets X0±xy/z strictly extend the comparison interval [X0-x,X0+y]. Thus at most one obtuse or right double-flush apex can exist. A positive component has a high-high peak: D increases at its first step and decreases at its last step; at a peak both shared-edge denominators exceed 4 by D_iD_j>=16. The common triangle apex is obtuse.

For the opposite-edge exclusion, use half-angle tangents u>1,v,w at the peak triangle, semiperimeter s, incident polygon lengths a,b and far-vertex oblique coordinates c,d. The stationary contact constraints give a>=s*u*w, b>=s*u*v, c=s*w^2*(1+u^2)/(1+w^2), d=s*v^2*(1+u^2)/(1+v^2); hence a>c,b>d. The proposed opposite singleton has acute half-angles x>y, equal side-contact distances s*x*y>a, and x<1/u from ray placement. Its height ratio R satisfies y/x<R=1-b*(a-c)/(a*d)<=2*w/(u+w). Consequently x*y<R/u^2<u*w<=a/s if the relevant peak denominator exceeds 4. For the last strict inequality put T=u^2: when 1<T<2 the identity T*(3-T)-(1+T)*(2-T)^2=(T-1)*(4+T-T^2)>0 and (1+T)*(1+w^2)>4 give w>(2-T)/sqrt(T), hence u^3*(u+w)>2. When T>=2 it is immediate. Reflection handles the other opposite edge. Thus a positive component uses the two incident singleton endpoints and excludes any others, giving exactly three minima. No numerical shape search enters this conclusion.

For M=4 there is no positive component, so all four edges are used. The residual double-flush cases are exhaustive: one double is excluded by a singleton on its opposite edge using the one-denominator argument; two doubles at opposite corners violate the obtuse-apex uniqueness, and adjacent doubles force a shared-edge high-high obstruction; three doubles force opposing obtuse vertices; four doubles violate angle sum and opposite-angle growth. A triple-flush triangle uses three edges, and its middle base cannot support another minimum since both base endpoint angles would have to decrease, violating fixed-base antichain order. The only possible other doubles are at its truncation corners. Zero, one and two such doubles are excluded respectively by the same angle-growth, shared-edge monotonicity and positive-component restrictions. Thus M=4 consists of four strict one-flush minima, exactly one on each edge. This is the essential counting prerequisite for the analytic nonparallel theorem. The compactness/degeneracy search companion is not needed to infer strict contact here: it is already a consequence of this incidence theorem and the endpoint-only exclusion.

If two opposite edges are parallel, their opposite-edge-height formulas give equal minima Phi(b,h)=Phi(a,h), where Phi is the fixed-base scalar minimum in 1.1, strictly increasing in chord length at fixed height. Therefore the trapezoid is a parallelogram, and section 1 gives the exact four-minimum condition, including both endpoints.

## 3. Independent nonparallel reconstruction (A94/A126/A42)

Pins: corrected cubic `8bae383999abe3c84785976add81b2d95b3f2ec1`, side order `8587ac4532aed5e5af4ab1eb9174c7e1843fc5f4`, moderate-angle source `243526b75d77e97f3266126e5d6e92768295d557` (mathematical proof originally `7df3643a3052c0d624d4af64d7519ff93d4b2f91`). The following reconstructs the exact global proof without appealing to the later secant replacement.

Normalize the common semiperimeter to 1, write B=1-uv, m=uv, D=(1+u^2)*(1+v^2), T=(u+v)/B, let x be the opposite chord, delta its positive skew, and w=x*sin(delta). From the equal stationary side-contact distances m, the two contact heights and chord components obey

    x^2*D=B^2*(D-4*m), Delta*D=B*(D-2*m*(1+m)),
    w*D=-2*m*B*(u-v).

Elimination gives P(B)=B^3-(x^2+2*x*cos(delta))*B+2*x^2=0. D<4 implies B^3>x^2 and P_B>0, selecting the unique larger positive root. The stable domain x+2*cos(delta)>3*x^(1/3) is a connected interval on (0,1). With Q=B^2-x^2, the mean contact height satisfies H^2=E(B,x) where

    E=(1-B)*(1-x*cos(delta)/B)^2+x^2*sin(delta)^2*(2-B)^2/(4*B^2).

The identity E_B=-P/B^3 is exact. Put h=sqrt(E). On the stable branch h_BB=-P_B/(2*B^3*h)<0 and h_xx=(1-B)*sin(delta)^2*(2-B)^2/(4*B^2*h^3)>0, the latter by the squared affine norm and its nonzero two-dimensional Gram determinant. Implicit differentiation gives H''=h_xx-h_xB^2/h_BB>0. The stable elasticity identity supplies H'<0 and, writing J+=H+x*sin(delta)/2,

    -H'=Q*(2+B*T^2)/(4*B*x*T),
    sin(delta)=(v-u)*Q/(2*B*x),
    -J+'=J+/(x*v*T)>0.

The last equality follows using B*(1+u*T)=1+u^2. Both J+ and H are strictly convex in x; no branch switching is involved.

Label the quadrilateral sides consecutively a,c,b,d with the two shorter sides a,d meeting at a common vertex. The opposite mean-height determinant identity is c*H(d)-d*H(c)=a*b*sin(delta0), and its rotated version gives the sign of b-a. Since H>0 strictly decreases, both skews can indeed be taken positive with a<b,d<c. The base extouch correction is essential only for the moderate-angle input: a rotation of the base about its coordinate z has derivative z/u-(B-z)/v, so the minimizing pivot is Bu/(u+v), giving necessary interval test 2*abs(eta+(u-v)/(2*T))<=a. This is the opposite-excircle contact, not the incircle contact. If X=-(opposite midpoint displacement).e=(H(a)-H(b)*cos(delta0))/sin(delta0)>0, then eta=-X-w*T/2 and u-v<0. Hence 2*X+w*L<=a where L=T+2*B/(Q*T)>=4, since Q<=B/2 follows from (1+m)^2-8*m*B=(1-3*m)^2. Analogously for the other short base.

Write phi for the included angle between a,d, q0bar=-cos(phi), r=sin(phi), s=sin(delta0), t=sin(delta1). The midpoint determinant relation yields 2*(X+Y)*r=2*q0bar*(a+d)*r+(q0bar-1)*(b*s+c*t). Positivity gives q0bar>0; summing the two extouch inequalities gives (1-2*q0bar)*(a+d)>3*(b*s+c*t), hence q0bar<1/2. Also each skew is less than arcsin(1/4)<15 degrees. Thus pi/2<phi<2*pi/3 and the other corners are in the moderate range. This uses a necessary global support rotation only at actual global minima, not an assumption of that condition for arbitrary stationary branches.

Now set q=q0bar, r_i=sin(phi-delta_i), q_i=-cos(phi-delta_i), r_2=sin(phi-delta0-delta1), h_i=tan(delta_i/2), X=b*s and Y=c*t (these X,Y now denote chord components). Direct determinants give the larger contact heights on opposite bases c*r_1,c*r_2 and b*r_0,b*r_2, respectively. Since J+ is strictly decreasing, r_2>r_1,r_0. In particular q_1-r_1*h_0>0 and q_0-r_0*h_1>0, so q_i>0; also q_i<q<1/2. Thus both mixed corners are acute. Strict containment on each shorter base bounds the larger half-angle tangent by the adjacent acute polygon angle: v_b*T_b<1/q_1-1 and v_c*T_c<1/q_0-1. This follows by substituting the strict bound on cos(beta_b)>q_1 in v*T=(v^2+uv)/(1-uv) and u<v; likewise for c.

The positive chord secants G0=(J+(a)-J+(b))/(b-a), G1=(J+(d)-J+(c))/(c-d) satisfy

    G0>=c*r_1/(b*v_b*T_b), G1>=b*r_0/(c*v_c*T_c),

from convexity and the endpoint derivative. Vector closure gives (b-a)*r=Y-X*(q-r*h_0), (c-d)*r=X-Y*(q-r*h_1). Substitution of the secant inequalities and the sine differences yields

    Y/X < q+r*K_1-r*h_0/q_1,
    X/Y < q+r*K_0-r*h_1/q_0,

where K_i=cot((phi-delta_i)/2), K=cot(phi/2), and K_i-K=h_i*(1+K*K_i)<2*h_i. Since q_i<1/2 and q+r*K=1, summing gives X/Y+Y/X<2. Contradiction for positive X,Y. This proves the nonparallel exclusion on the actual four-singleton geometry and uses neither a numerical domain truncation nor an unjustified global choice of a stable root.

## 4. Sharp attainment of three pairwise noncongruent minima

I independently checked the exact A7 construction `ffec2b6413884c9f77d43d17968b7bf03ea769ee`, not merely the existence of three stationary triangles. In its fixed-base test, F=f+g+xy-1>=0 characterizes perimeter >=1. With f>=max(0,f0) and g>=g0, for x>q minimizing q/y+(x-q)*y gives 2*sqrt(q*(x-q)); equality determines y uniquely. The resulting one-variable G has second derivative positive on a single interval by unimodality of (x-q)/x^2. The exact support sign and derivative certificates establish precisely the two minima at a,u on the shared base, rather than merely two zeros of a local stationary formula. The third side-base orientation is excluded by the strict derivative/endpoint tests, and small x<=q is excluded using the separate support bound. These are global certificates on each admissible flush base.

For the symmetric seed, the algebraic root is isolated by its opposite endpoint signs and derivative interval, not floating-point root selection. The two reflected minima initially have equal shapes. The perturbation z near v, t=(1-u*z)/(u+z), chooses k_z,k_t by the exact equation E(k_s,s^2)=u^2 with nonzero E_k at the seed, so the contact identities and equality of costs persist exactly. The placement P=(t*A*+z*B*)/(z+t) is the proper opposite-excircle contact. All strict support and sign margins persist by openness. The largest half-angle tangents of the three triangles are u,a_z,a_t; a_z,a_t remain below u and differ since the derivative of r along E(k_s,s^2)=u^2 has strict sign. Thus the perturbation attains exactly three pairwise noncongruent global minima, with no numerical optimization assumption. Combining with sections 2-3 and the parallel classification proves the sharp maximum is three.

## 5. Replay and scope

The push-triggered replay at commit [ce2309d](https://github.com/FlareZ123/sniper/commit/ce2309ddf70d002bab6070f6bfb64795441f4027) on ci/agent28 includes exact symbolic checks of the affine-height derivative, cubic elasticity, scalar separation, phase threshold and wedge identities; exact rational endpoint containment; A7's original interval check and A4's exact scripts; and the strict Lean check of the new rational identities and the five frozen original Lean inputs. The [matched run](https://github.com/FlareZ123/sniper/actions/runs/49435461774) was queued at initial publication. This is not a Lean formalization of Euclidean geometry, compactness, analytic convexity, implicit function theory, or the incidence argument. Those have been reviewed in the prose reconstruction. No external-priority or new-original-count claim is made.

New checks: [Parallelogram28.lean](../sims/Parallelogram28.lean) and [parallelogram_rigidity28.py](../sims/parallelogram_rigidity28.py).


## Exact replay outcome and disposition

The first push [49435461774](https://github.com/FlareZ123/sniper/actions/runs/49435461774) passed the exact Python symbolic gates but failed a new Lean strict-order lemma argument. The corrected file is preserved on main at 50576db61450f56360b1b0ca04c4b7fa2f936afa; branch head 9585d1dea04314372e9914511d04e53f1ebdbd5a triggered [49437619420](https://github.com/FlareZ123/sniper/actions/runs/49437619420). That run passed all symbolic exact checks and emitted all strict-kernel theorem/axiom reports, including the final frozen `PerimeterBlock94.lean`. Its process nevertheless exited nonzero solely because the frozen predecessor has three unused-variable lint warnings under `-DwarningAsError=true`. No mathematical Lean error remained in that run. Preserve the frozen blob, not a modified substitute: branch commit e39a7b61c013c25d5503e8dcdd58c36d10302de8 suppresses just that file's unused-variable lint, retains the strict kernel/rejected-axiom gates, and triggered [49442040357](https://github.com/FlareZ123/sniper/actions/runs/49442040357). The clean replay is pending.

The independent mathematical ACCEPT is signed, including the exact strict angle endpoint correction and the complete parallelogram companion. Issue #5643's review criterion is met; clean workflow status remains a bounded technical follow-up, not a further mathematical hypothesis. Full analytic geometry is not itself formalized in Lean, and external priority remains open. Do not call either of the first two runs globally successful.
