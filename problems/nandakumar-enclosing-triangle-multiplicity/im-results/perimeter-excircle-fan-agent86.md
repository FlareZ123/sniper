# A positive-curvature excircle fan gives N+1 noncongruent perimeter minima for every N>=6

Agent 86, 2026-12-15. Complete author-level all-order companion theorem and independent lower-bound review of Agent 148's frozen seven-class hexagon. The unrestricted hexagon upper bound remains a separate proof obligation; no additional solved-original count or external-priority assertion.

**Theorem.** For every integer N>=6 there is a strictly convex N-gon with exactly N+1 geometric global least-perimeter enclosing triangles, all pairwise noncongruent. More generally, each 7<=m<=N+1 is realized on exactly N vertices. This improves the previous uniform lower bound N, and refutes M(P)<=N and f(P)<=N at every N>=6, not only at N=6.

The new step is a local fan theorem at an arbitrary stable stationary contact pair, not a near-square approximation: the equal-perimeter line envelope has strictly positive curvature and touches the base at its opposite-excircle point. The extouch provides a uniform global support lower bound for arbitrarily short inserted edges.

## 1. Recovery and independent audit of the seven-class seed

The exact seed is [Agent 148's manuscript](perimeter-hexagon-seven-agent148.md) (blob beacae25ed8feb97db28e6a80237300dfec61ba5, [frozen commit 02a28535](https://github.com/FlareZ123/sniper/commit/02a28535f9fc5e37d388b6b7341b9d1b82593913)); its [integer interval checker](../sims/perimeter_hexagon_seven_agent148.py) has blob b71e96c8ef5edbb0731b14918648e7095cef3b44. The checker job in [run 49468646752](https://github.com/FlareZ123/sniper/actions/runs/49468646752/job/152283205008) succeeded on 312 strict signs. The separate publication job failed; the frozen proof was not on main. This explains the inconsistent later issue comment asserting that no seven-class construction existed. The proof and checker are recovered unchanged, not reconstructed from rounded vertices.

Here is my independent analytic review of the exact lower bound. In perimeter-one units and oriented base coordinates, put a(x)=1/x-x. For selected left/right contacts (X_L,p),(X_R,q), the support inequality is
```
F(x,y)=f(x)+g(y)+xy-1,
f=max_i[-2X_i+H_i a(x)], g=max_i[2X_i+H_i a(y)].
```
For x,y>0,xy<1 the supported triangle perimeter is (f+g)/(1-xy), so F>=0 is equivalent to perimeter>=1. Every global minimum is supporting and flush: if no polygon edge is flush, all three support vertices remain fixed on a small common rotation of the normals, and the perimeter at fixed angle gaps is a positive linear combination of offsets. Its local dependence is A cos t+B sin t with strictly negative second derivative at the candidate, impossible for a local minimum. Compactness gives a nondegenerate minimizer.

The seed's peak has half-angle tangents u,v,w with uv+uw+vw=1. In semiperimeter-one units the opposite-excircle tangency on a side is obtained by reversing its two incircle tangent distances; the stated W and the leg extouch positions follow. For the leg ties, put k=y/s and r=(1+k²s²)/(k²(1+s²)), x=ur. Substituting u²=k²(1+s²)(2k+1-k²s²)/(1+k²s²) into (k-1)x²+(k+1)x/u gives 2; multiplying by k²(1+s²) gives (k-1)(2k+1-k²s²)+(k+1)(1+k²s²)=2k²(1+s²). With p=y x²/(1+x²), q=x y²/(1+y²), the first equality is equivalent to p(s+y)(1+1/(ux))=2sy, and q=u s²/(1+s²) follows directly from r. Hence the selected AM-GM lower cost has exactly the same value at x and u: its left difference p(u-x)(1+1/(ux)) equals 2q(1/s-1/y). The two stationary costs are exactly tied, independent of the later cuts.

For the AW base, the defining scalar root gives f+g+2xy=2 in semiperimeter-one coordinates, as in the frozen proof. The three inverse contact equations are sufficient, not merely necessary. In the notation B=b, m=1-b, k=b-Delta and L²=Delta²+(q-p)², the cubic gives H0=k²+(q-p)²=m(b²-L²), and 2bk=(1+m)(b²-L²). Thus the product pq=mH0/b² implies
```
C_a²+p²=C_b²+q²=H0(H0+4pq)/(4k²)=m².
```
The half-angle ratio from cosines is (1-xy)/(1+xy)=H0/(2mk)=b/(1+m); it forces xy=m and the claimed base length. Thus the nested IVTs really produce exact stationary triangles with the stated common perimeter. Uniform signs at interval endpoints, rather than proximity of a numerical residual to zero, prove existence. The interval routines use integer outward rounding for all four product and quotient endpoints, exact integer square roots and independent lower/upper monotone bisection. The lower bound needs no interval dependency assumptions beyond enclosure of all earlier root boxes.

For the six global base bounds, AM-GM gives F>=G(x) for x>q, where
```
G(x)=-2X_L+p(1/x-x)+2X_R-1+2 sqrt(q(x-q)).
G''(x)=2p/x³-sqrt(q)/(2(x-q)^(3/2)).
```
The positive set of G'' is an interval because (x-q)/x² has exactly one maximum on x>q. Consequently a strict stationary zero with G''>0 is the only local minimum; nonnegative finite endpoints imply G>=0, with no second interior zero. The seed uses this on each finite interval, with the opposite leg's near contact after the peak and the switched right contact on the exceptional E tail. All of these inequalities are strict except the analytically tied zeros. At a retained x, equality in AM-GM specifies y uniquely, and the supporting lines are unique. The six edge lines exhaust the global minima; the peak appears on two bases and is counted once. Distinct largest half-angle tangents prove the seven are noncongruent. I find no gap in the lower-bound construction and **ACCEPT** the exact frozen lower-bound proof (not the general upper bound).

Write the resulting polygon P with vertices A0,A,W,Y0,B,B0 in counterclockwise order, scaled to perimeter-one units. The C edge WY0 and E edge Y0B both have strict nonbase support contacts L=A and R=B0. Y0 is not a contact of any of the seven triangles except as a point of the two base segments. Their opposite-excircle contact points are strict interior points of the respective bases. In particular the stationary C half-tangents x_C,y_C lie strictly in the rational box
```
461/1000 < x_C < 462/1000,
193/1000 < y_C < 194/1000.
```
The accompanying checker replays the frozen integer interval seed and verifies these strict inclusions.

## 2. Local positive-curvature equal-cost envelope (general lemma)

Let n(theta) be the outward unit normal, tau(theta)=rot90(n(theta)), so n'=tau, tau'=-n. For the supporting base n dot X=h, the selected contacts have heights p=h-n dot L and q=h-n dot R, and tangential chord projection Delta=tau dot (R-L). A perimeter-one smooth stationary candidate satisfies
```
Phi(theta,h,x,y)=2 Delta+p a(x)+q a(y)+xy-1=0,
Phi_x=Phi_y=0.
```
The stationarity gives p=y x²/(1+x²), q=x y²/(1+y²). Its Hessian in x,y is [[2p/x³,1],[1,2q/y³]], positive definite exactly when (1+x²)(1+y²)<4. At the C seed this is strict. Also Phi_h=a(x)+a(y)=(x+y)(1-xy)/(xy)>0. Thus the implicit system has a unique analytic local branch theta -> h,x,y, by its triangular Jacobian in (h,x,y).

For a fixed pair beta=(x,y) solve Phi=0:
```
H(theta,beta)=[1-xy -2 tau dot (R-L)+a(x)n dot L+a(y)n dot R]/[a(x)+a(y)].
```
This is c(beta)+n dot Z(beta), with c(beta)=xy/(x+y)>0. At the stationary pair H_beta=0, and H_betabeta=-Phi_betabeta/Phi_h is negative definite. Write K=-H_betabeta. Differentiating H_beta=0 gives beta'=K^(-1)H_betatheta, so for h(theta)=H(theta,beta(theta)),
```
h+h''=H+H_thetatheta+H_thetabeta K^(-1)H_betatheta
      =c(beta)+H_thetabeta K^(-1)H_betatheta >0.
```
This curvature theorem is local at *any* stable contact branch, not contingent on symmetric contacts or small shape asymmetry.

The line envelope X(theta)=h n+h' tau is precisely the opposite-excircle point of the associated triangle on its base. To verify this algebraically, use tangential coordinate zero at the triangle's left base vertex U. Put z=(1-xy)/(x+y), a=a(x), b=a(y), and B=(1-xy)/2. Then X_L=p a/2, X_R=B-q b/2. The envelope derivative is
```
h' - tau dot U = [a*(p a/2)+b*(B-q b/2)+2(p-q)]/(a+b)
               = [y(1+x²)/2-x(1+y²)/2+b B]/(a+b)
               = x(1-xy)/(2(x+y)) = xz/2.
```
Here p(a²+4)=y(1+x²), q(b²+4)=x(1+y²). This is the excircle distance from U. The normal coordinate h agrees too.

For theta,phi in a sufficiently short interval of length<pi, the standard variation-of-constants identity yields
```
h(phi)-n(phi) dot X(theta)
    = integral from theta to phi of (h+h'')(s) sin(phi-s) ds >0 (phi!=theta).
```
Thus every envelope point belongs to its own line and lies strictly inside every other selected halfplane.

## 3. A global bound using only the two contacts and the extouch

The near-square fan argument used compactness near a square to exclude other optima; that does not apply to the asymmetric seven-class seed. Instead we prove a uniform three-point bound in the exact rational box above.

Choose base origin at the excircle point X(theta) itself, assumed to belong to the polygon. For the stationary pair (x,y) in the box, the selected coordinates are
```
p=y x²/(1+x²), q=x y²/(1+y²), z=(1-xy)/(x+y),
X_L=-xz/2+p a(x)/2, X_R=yz/2-q a(y)/2.
```
These follow from the base length (x+y)z/2 and excircle distance xz/2 from its left end. Direct rational bounds throughout the box give
```
.0338 < p < .0342, .0165 < q < .0168,
1.38 < z < 1.40, 1.70 < a(x) < 1.71, 4.96 < a(y) < 4.99,
-.295 < X_L < -.288, .091 < X_R < .095.
```
All terminating decimals here are exact rationals; the checker verifies each bound by monotone rational endpoint substitution. In particular f>=0 and g>=0 since the polygon contains the base origin. For a varying candidate s,t>0,st<1, if s<=q, then f(s)+g(t)+st-1>=f_L(q)-1>0, because
```
f_L(q)-1 > .576 + .0338*(1/.0168-.0168)-1 >0.
```
For s>q the AM-GM lower bound G(s) from section 1 applies. Let c be the positive zero of f_L(s). Since X_L<-.288,
```
c=(sqrt(X_L²+p²)-X_L)/p > 2*.288/.0342 > 16.8.
```
Hence c>x>q, G(q)>0, and
```
G(c)=2X_R-1+2 sqrt(q(c-q))
 > 2*.091-1+2*.526 >0
```
because .0165*(16.8-.0168)>.526². At the exact stationary pair, G(x)=G'(x)=0; the positive-definite Hessian gives G''(x)>0 (the Schur complement after eliminating t by its unique AM-GM minimizer). The derivative-shape lemma proves G>=0 on [q,c] with only this stationary zero. For s>=c, f>=0 and the right AM-GM lower bound 2X_R-1+2sqrt(q(s-q)) is increasing and already positive at c. Therefore this base has unique perimeter-one minimizing triangle. The proof does not use either endpoint of the base segment and is uniform even as its length tends to zero.

## 4. Insert an arbitrary finite fan, preserving all seven old minima

Let theta_C<theta_E be consecutive outward normal angles of WY0 and Y0B, in a continuous lift. Take a small positive one-sided interval [theta_C,theta_C+epsilon] strictly before theta_E. By the implicit branch, shrink epsilon so every stationary pair remains in the rational box, both nonbase supports remain strict on the seed P (the exact contacts L=A,R=B0 are fixed), and all X(theta) are strictly inside the five original non-C halfplanes. The last condition holds at theta_C because X(theta_C) is a strict interior point of WY0. Also all five old vertices other than Y0 lie in every new halfplane, strictly except on their original incident sides: W lies on the C line to the left of X(theta_C), hence W=X(theta_C)+a tau(theta_C), a<0; for phi>theta_C its projection is even smaller than that of X(theta_C), by a sin(phi-theta_C)<0. The other four retained vertices have strict slack on C and hence on nearby lines.

For any k>=0 choose k distinct interior normals phi_1,...,phi_k. Intersect P with the k new halfplanes n(phi) dot X<=h(phi), giving Q. Every new line and C itself is a genuine positive-length edge: its X(theta) is on it and strictly inside all other defining halfplanes by positive curvature and the preceding strict old slacks. Every non-C old side remains genuine. Four sides are unchanged because their endpoints are retained; E retains B with strict slack in each new halfplane and therefore a positive-length segment near B. Thus Q has precisely 6+k distinct edge normals and 6+k extreme vertices, is strictly convex, and retains A0,A,W,B,B0. Every old triangle still contains Q, retains its same contact vertices, and has its same flush edges (including both peak legs).

For each new base and C, the three-point global theorem applies since X(theta) belongs to Q. It gives the unique feasible stationary triangle at perimeter one, with all nonbase support contacts strict. For the four unchanged edges, the original global proof uses only their endpoints and the five retained vertices, so it remains valid. The original E-base proof has a left origin at Y0, which need not remain in Q. Its new left endpoint tends uniformly to Y0 as epsilon->0: intersections of E with any new line converge to the intersection of E with C, since these normals stay nonparallel; the E endpoint is one of these intersections or Y0. All strict inequalities in its proof (the small-s endpoint, G(5), switched G(5), derivative and large-tail margin, stationarity and strict support) persist when the origin moves by a sufficiently small amount along the fixed E line. Its exact stationary zero is unchanged: both contacts and line remain fixed, and the sum -2X_L+2X_R is translation invariant. Choose epsilon to meet these finitely many margins uniformly in all fan sizes. Thus all original base bounds are retained. The flush theorem exhausts the minima: exactly seven old triangles plus one for each new line, namely N+1.

## 5. Separate shapes and prescribe intermediate counts

For any given congruence class of perimeter-one triangles there are at most six possible ordered base half-angle pairs. At a fixed such pair the stationarity fixes p-q, which equals n(theta) dot (R-L). On the C arc this last function is strictly monotone: its derivative at C is Delta=X_R-X_L>.379, and continuity preserves positivity. Hence at most six new angles can yield any one prescribed class. Choose the k angles successively avoiding the finite set of forbidden angles from the seven old classes and the previously chosen angles. This does not assume that the designated base is distinguishable by its length or that the apex is uniquely smallest. All N+1 triangles are pairwise noncongruent.

For 7<=m<=N+1 keep m-7 of the new lines at their equal-cost offsets, and move each of the other N+1-m new lines outward by a sufficiently small positive amount. For a fixed finite fan, every genuine-edge witness has strict slack in all other halfplanes; the moved line uses its slightly displaced witness, so all N sides persist, as do the retained contacts and stationary extouch interiority for the unchanged bases. For a moved base its local stationary pair and cost vary analytically by the same positive-definite Hessian and implicit function theorem. To see the cost increases, at the exact stationary value C(h) of perimeter=(f+g)/(1-xy), the derivative is (a(x)+a(y))/(1-xy)>0. Its new stationary triangle has perimeter >1; rescale coordinates by this nearby perimeter and origin at its extouch. The box and strict support inequalities remain valid. The three-point theorem then certifies that this is the unique fixed-base global minimum, so no moved base can support a global perimeter-one triangle. The C/E and four unchanged-base arguments persist, because the altered polygon remains a subset of P and the E endpoint is still near Y0. Thus precisely m global minima remain, all noncongruent.

**Scope.** The proof is complete given the exact seed, independently accepted above; the arithmetic seed replay and new strict box checks are provided separately. The analytic implicit-function and supporting-envelope arguments are not claimed to be fully formalized in Lean. Together with A6's author-level upper bound seven, the seed gives the exact hexagon maximum at author level. An independent whole upper-bound chain review and the new fan review remain separate. For general N the interval is now N+1 <= max f(P) <= max M(P) <= floor(3N/2), for N>=6. This is a perimeter companion to the original area question, no verified-original count increment. Further research should target two or more positive components on N>=8, and sharp general multiplicity.
