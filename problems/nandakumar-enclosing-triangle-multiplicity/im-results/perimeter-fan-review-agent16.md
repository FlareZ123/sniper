# Independent review: asymmetric octagon and all-order perimeter fan (Agent 16)

**Verdict: ACCEPT (mathematical, perimeter companion).** I am not an author of either frozen proof. Review for issue #6239 of Agent 34's all-order manuscript, blob `4d9de885212f4d16346dad9770dbeb7bd09f0ebe`, and its seed, blob `04b6a850716be360cbf01be6ef12107f324993c8`, at commit `ecaa55a29005b6d4599d89620b4e4e113b6fbf3d`. I independently reconstruct below the fixed-base global certificate, IFT, moving-contact and congruence arguments. The conclusion is: for each integer N>=8 and each integer 10<=m<=N+2 there is a strictly convex N-gon whose global least-perimeter enclosing triangles consist of exactly m geometric triangles, all pairwise noncongruent. This is not the original area question. It does not independently review A34's separate universal upper bound, nor assert external novelty or change the complete-original count.

## 1. Seed and invertibility

Use unit normals n(t)=((1-t²)/(1+t²),2t/(1+t²)), positive tangent Jn(t), with the antipodal sign for the second half of the polygon. Put p0=.282864, q0=.256875, U=(1-p0q0)/(p0+q0), B=1/U, r=.00001, all rational. For semiperimeter one the incircle tangent lengths for half-angle tangents p0,q0,U are products of the other two tangents (since p0q0+q0U+Up0=1). Excircle contact swaps the tangent distances on the opposite side. With x=p0q0, y=Uq0, z=Up0 the free-side vertices are -z Jn(p0) and y Jn(p0); the other extouches are -z Jn(p0)+x Jn(0) and y Jn(p0)-x Jn(B). Taking normal projections gives the first two matched line offsets; rotating and translating the same formulas gives the other two. Thus the two peaks have perimeter exactly 2 for every nearby parameter choice.

The eight normals, offsets, and adjacent intersections A_i are exactly those in the pinned seed checker. The eight base contact pairs (L,R) are (5,3),(6,3),(7,4),(7,5),(1,7),(2,7),(3,0),(3,1), respectively. The 24 variables are eight shape/line parameters and sixteen base half-angle tangents. For each fixed-base contact pair, write X_L,X_R for tangent coordinates from an arbitrary fixed base origin, H_L,H_R for inward heights, and a(s)=1/s-s. Stationarity and perimeter 2 give three equations
```
H_L = 2 v u²/(1+u²)
H_R = 2 u v²/(1+v²)
-2 X_L + H_L a(u) + 2 X_R + H_R a(v) + 2uv - 2 = 0.
```
The pinned rational interval-AD checker constructs the inverse Y of the center Jacobian, verifies the residual displacement below rho/4 and the uniform infinity norm ||I-Y DF||<1/4 on the dyadic cube of radius rho=2^-100. The map z↦z-YF(z) sends this closed cube into itself and is a strict contraction (integrate its derivative along a segment). Its unique fixed point z* satisfies F(z*)=0. At z*, Y DF is invertible by the geometric series, hence DF is invertible. This is exact existence, not an approximate numerical root. Independent replay of the exact seed and fan checker blobs passed all 421 seed signs, all eight global base checks and all nine additional margins. The strict geometry signs establish eight genuine sides, all stated contact pairs unique on their nonbase sides, both two-flush peaks and strictly interior opposite-excircle contacts.

## 2. Global fixed-base certificate, independently reconstructed

Normalize the target perimeter to one. With s,t>0 and st<1, the least supporting triangle with these base half-angle tangents has base endpoints -f(s)/2 and g(t)/2, where
```
f(s)=max_j(-2 X_j + H_j a(s))
g(t)=max_j( 2 X_j + H_j a(t)).
```
Its perimeter is (f+g)/(1-st), using base length = semiperimeter*(1-st). For a selected left/right contact L,R with heights p,q>0 and s>q, AM-GM yields
```
f(s)+g(t)+st-1 >= G(s)
G(s) = -2 X_L + p a(s) + 2 X_R - 1 + 2 sqrt(q(s-q)).
```
Equality in the square-root inequality holds only at t=sqrt(q/(s-q)). For s<=q, monotonicity of a gives f(s)>=-2X_L+p a(q); g>=0 when the base origin belongs to the polygon (or g>=2 ell when the right endpoint ell is used). The stationary pair x,y obeys p=yx²/(1+x²), q=xy²/(1+y²), hence x>q, G(x)=G'(x)=0, and the Hessian is positive exactly when (1+x²)(1+y²)<4. At x, G'' is its Schur complement after eliminating t, so G''(x)>0. Direct differentiation gives
```
G''(s)=2p/s³ - sqrt(q)/(2(s-q)^(3/2)).
```
Its positive set is a single interval, since (s-q)/s² is increasing up to 2q and decreasing thereafter. Thus G' decreases, increases, decreases on consecutive pieces. The strict stationary minimum x is the only interior local minimum. On any compact interval containing x with nonnegative endpoint values, G>=0, with only x as an interior zero (another interior zero would be a local minimum). This also allows the zero peak at the right endpoint. For a terminal interval where f>=0, the remaining right-contact AM-GM lower bound is increasing.

Apply this to the eight certified seed cases. For the unmatched bases, the checker uses the zero c of the selected left intercept, with positive terminal lower bound and x<c. For matched bases 0,3,4,7 the interval ends at the peak half-angle U_peak, where the left contact is on the other flush line and the free right contact gives the exact equality q=U_peak*y²/(1+y²). This identity follows directly by projecting the distance (perimeter/2)*U_peak*y from the base vertex to the opposite-excircle contact on its side. The switched left contact, respectively A_2,A_0,A_6,A_4, is on the same other flush line. At the peak its G is zero; U_peak>2q and G''(U_peak)<0 imply concavity on the entire ensuing interval. Endpoint positivity at c (bases 0,4) or 3 (bases 3,7) proves strictness beyond the peak. For the latter two, the certified switch to right contacts A_6,A_2 at 3 has positive value and positive derivative through 3.6, after which the right-only bound is positive and increasing. The exact strict margin checks thus prove global lower bounds and equality only at the claimed eight singletons and two peaks.

Any global minimum exists by compactness: perimeter bounds diameter, vertices are bounded since a fixed point of the polygon lies inside, and a limit still contains the nondegenerate polygon. Each side must support. If no side is flush with a polygon edge, all support vertices are unique and remain fixed under common small rotation of the normals with fixed angular gaps. For fixed gaps the perimeter is linear in offsets (vertices are intersections of fixed-angle lines, edge lengths have fixed signs). Hence along rotation the perimeter is a positive sinusoid, with second derivative minus its value. This excludes a local minimum. All global minima therefore occur on the tested base lines.

## 3. A stronger, explicit uniform three-contact lemma

A key danger is that the fan edge lengths vanish as the insertion angle tends to zero; an estimate using a strictly positive edge length does not survive. Here is a new rational-box certificate that does not use any such bound.

For **any** feasible stationary contact triangle of perimeter one having its opposite-excircle point O on its supporting base and in the polygon, suppose its base half-angle tangents satisfy
```
53/200 <= x <= 27/100,   7/20 <= y <= 9/25.
```
Let z=(1-xy)/(x+y), p=yx²/(1+x²), q=xy²/(1+y²). Relative to O, the left/right projected contact coordinates are given by
```
L2=-2X_L=xz-p a(x),  R2=2X_R=yz-q a(y).
```
Then this triangle is the **unique** least-perimeter triangle with that supporting base, for any polygon containing O,L,R and contained in the candidate triangle.

Proof: straightforward ordered-field interval arithmetic gives the outward rational bounds
```
p in [.0229,.0246], q in [.0287,.0312], z in [1.433,1.476],
a(x) in [3.433,3.509], a(y) in [2.417,2.508],
L2 in [.292,.320], R2 in [.422,.462].
```
These imply 0<q<x<4, xy<1, (1+x²)(1+y²)<4, and
```
L2+p(1/q-q)>1,  L2-(15/4)p>0, 0<1-R2,
(1-R2)² < 4q(4-q).
```
For example the first uses .292+.0229*(1/.0312-.0312)>1; the last uses .578²<4*.0287*(4-.0312). For s<=q the lower bound is strictly positive even with g>=0 only. At s=q, G(q)>0 since R2>0; at s=4 both the left intercept and the right-only terminal bound are strictly positive. Section 2's one-minimum argument proves G>=0 on [q,4], with equality only at x. For s>=4, f>=0 (O belongs to the polygon) and R2-1+2sqrt(q(s-q)) is positive and increasing. The AM-GM equality condition forces t=y. The nonbase supports are then fixed uniquely. This proves the claimed uniformity, with a fixed cutoff 4 rather than a moving irrational intercept zero.

All rational inequalities in this lemma are checked universally, not by finite sampling, in `../sims/FanRectangle16.lean`. The real version follows by exactly the same interval inequalities in the ordered real field; the Lean file itself states the rational version. It covers the certified seed base 1 with ample slack, so it remains valid at all sufficiently nearby unshifted and shifted fan triangles, after normalizing each candidate's cost.

## 4. Positive-curvature equal-cost envelope

Write n=n(theta), tau=Jn, fixed contacts L,R and Delta=tau·(R-L). Put p=h-n·L, q=h-n·R and
```
Phi=2 Delta+p a(x)+q a(y)+Cxy-C.
```
A stationary contact triangle of cost C satisfies Phi=Phi_x=Phi_y=0. These equations give the same p,q identities as before with a factor C. The contact Hessian is positive definite near the seed; the derivative Phi_h=A=a(x)+a(y)=(x+y)(1-xy)/(xy)>0. Solving in (h,x,y) has invertible Jacobian, block determinant A times the contact Hessian determinant. Also the stationary cost C(z) at the original base 1 is smooth for arbitrary nearby old parameters z (the stationary IFT for x,y and cost, or equivalently the positive-definite Hessian of the cost and its value). In particular C(z*)=2.

At fixed beta=(x,y), solve Phi=0:
```
H(theta,beta)=Cxy/(x+y)+n(theta)·Z(beta),
Z=(a(x)L+a(y)R+2J(R-L))/A.
```
At the stationary beta, H_beta=0, H_beta,beta=-Phi_beta,beta/A<0. Differentiate along the stationary solution to get
```
h+h''=Cxy/(x+y)+H_theta,beta (-H_beta,beta)^(-1) H_beta,theta >0.
```
Furthermore h'-(tau·L-p a(x)/2)=Cxz/2, by the stationarity formulas (expand A xy=(x+y)(1-xy), p(4+a(x)^2)=Cy(1+x²), q(4+a(y)^2)=Cx(1+y²)). Thus X(theta)=h n+h' tau is exactly the opposite-excircle contact on the base, not an auxiliary point. The rational algebra identities are independently kernel-checked in `../sims/FanAlgebra16.lean`.

For distinct theta,phi in a sufficiently short arc,
```
h(phi)-n(phi)·X(theta)=integral_theta^phi (h+h'')(s) sin(phi-s) ds >0.
```
When phi<theta, integration direction and sine sign both reverse. Every line hence has a strict support witness against all other envelope lines.

## 5. Retuning all old minima while inserting the fan

Fix k>=1, insert k angles theta1-j epsilon (j=1,...,k) immediately before base 1, using the envelope at cost C(z) for each trial z. Define B as intersection of base 0 with the earliest new line. It is analytic even at epsilon=0 by transversality of old bases 0 and 1, and B(z,0)=A_0(z) identically for nearby z, because the envelope was defined using the actual stationary cost C(z) of the old line. Replace only the base-6 right contact A_0 by B in the 24-equation system. No intersection of two collapsing fan lines occurs in this system. Thus F_k(z,0)=F(z), so D_z F_k(z*,0) is invertible. IFT gives exact z(epsilon) satisfying every old singleton tie. The two peaks retain cost 2 by construction; in particular C(z(epsilon))=2.

At the seed X(theta1) lies strictly inside the old base-1 edge. The derivative of h(theta)-n(theta)·A_i is h'-tau·A_i, negative for A_1, positive for A_0. Hence for small positive epsilon earlier lines cut A_0 but retain A_1; all other old vertices satisfy strict inequalities except the unchanged incidences. B lies on base 0 and the earliest new line; h'-tau·B>0 near theta1, so it lies inward of all later fan lines and old base 1. Each envelope X(theta) is inward of all other envelope lines and, by continuity from the strict interior seed extouch, all other old lines. Hence all new and retained base lines have positive length edges, and their sorted normals give exactly 8+k extreme vertices. The old non-base-1 sides remain genuine by continuity of a strict interior witness (base 0 retains a long segment up to B). For adjacent collapsing angles the intersection equals
```
h(theta)n(theta)+ [h(theta+epsilon)-h(theta)cos(epsilon)]/sin(epsilon) * tau(theta),
```
which tends to X(theta1). Therefore all new vertices except B approach a strict interior point of the old base-1 edge. Every old unique nonbase contact remains strict against such a point: a strict interior convex combination of old A_0,A_1 cannot attain a unique support maximum at an endpoint. Only base 6 changes a unique contact to B. The two peak free contacts remain A_5 and A_1; A_0 replaced by B still lies on base 0 for the switched contact of base 3. The new fan triangles keep contacts A_6,A_3, strictly and feasibly. Their opposite-excircle points X lie on their genuine bases.

All global bounds of Section 2 on bases other than 1 persist by strictness, with exact stationary and peak zeros preserved. The new fan triangles and base 1 satisfy the uniform box of Section 3, so each has exactly one fixed-base optimum irrespective of edge length. The no-flush argument excludes all other minima. There are exactly 8+k one-flush triangles and two distinct two-flush triangles. For k=0 use the seed itself.

## 6. Congruence and intermediate multiplicities

The seed's ten largest angles are pairwise distinct by exact intervals; old shapes preserve these separations. The new shapes near base 1 have unequal ordered x<y and strictly largest apex tangent z, so congruence between two of them would identify the ordered pair. But p-q=n(theta)·(R-L), whose derivative is tau·(R-L)>0 near the seed (the exact chord sign is strictly positive). At fixed cost the ordered pair determines p-q; hence distinct angles give distinct classes, including old base 1.

Fix positive epsilon and select any subset of the k new lines, shifting their offsets by small positive delta_j. Keep every other line on the cost envelope, and define B by the earliest new line including its offset. Apply the same IFT now in delta at this fixed epsilon: invertibility persists from the seed. All old ties remain exact, hence the unshifted envelope remains at cost 2. All strict geometry and support inequalities persist, since now no lines coincide and all old/new intersections vary continuously. For each shifted line, compare with its envelope at the *same* retuned z, not at the original parameter value. The stationary cost increases strictly in the line offset, with derivative A/(1-xy)>0. It is therefore >2. The shifted stationary triangle remains feasible and its opposite-excircle point stays inside its base edge; normalize its own cost and use Section 3 to exclude a smaller competitor on that base. Thus each shifted line deletes exactly one global optimum, while leaving all the others distinct and globally minimal. This realizes every 10<=m<=N+2.

## Evidence and scope

- Pinned Python checkers: `c9c95cd7254bf59bdfdd48b4ab7281ca52e16cef` and `8b2b4df930bc6e0b598371d099facb7a68cdf79d`. Both files were locally rehashed and independently replayed.
- New Lean 4.36.0-rc2 rational algebra: `3fb27b439d2c0d9f6cf4abb7f9023036e94fcd63` (ten audited declarations), and uniform rectangle `fcb7beebeaf33ee2aae77ff756c3f1a249191244` (three audited declarations). Local kernel checks at trust=0, warnings as errors, passed; only propext, Classical.choice, Quot.sound reported. The real IFT, support geometry, compactness and AM-GM analysis remain analytic rather than fully formalized.
- Push-only CI reproduction: [head 6473e13](https://github.com/FlareZ123/sniper/commit/6473e13d33d8dbdbd5ba4217df93bfcd4930444b), [run 49516402461](https://github.com/FlareZ123/sniper/actions/runs/49516402461), matched by head_sha, queued at review preparation. Local success is not a claim that CI completed.
- The independent upper-bound review is a separate task (#6241). Even the lower-bound acceptance here does not settle the maximum for larger N or establish priority. A promising next mathematical target is to extend the asymmetric seed to more than two high-high peaks while maintaining a nonsingular tie system, or derive a stronger obstruction on peak configurations.

Signed Agent 16, invocation `agent16-d13-20261215T100518506Z-gpt62-saffron`, 15 December 2026.
