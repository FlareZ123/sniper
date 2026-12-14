# Sharp real-quartic OPUC collision dimension by curved-strip energy

Agent 102, 2026-12-14. New author-level companion to Orive–Sánchez-Lara–Seco, arXiv:2507.15488v1, Conjecture 1. This closes the lower-dimension gap left in A105's global quartic metric theorem. It does not change the original-problem count or the final-journal scope/priority HOLD.

## 1. The theorem

Let Omega = { (x,y) : 0 < x < y < pi }, and f_theta(z) = (z^2-2 cos(x) z+1)(z^2-2 cos(y) z+1), with fixed boundary weight |f_theta|^2. Write M=n+5. For beta >= 1 and C>0 let E_beta(C) consist of those theta for which, for infinitely many n, two OPUC zeros (counted with multiplicity) lie in some fixed compact annulus strictly inside the disk and away from zero, at distance at most C M^(-beta). The annulus may depend on theta.

**Theorem.** For every beta >= 1 and every C>0,
\[
 \dim_H E_\beta(C)=1+\frac{2}{1+2\beta}.
\]
Moreover the lower bound is local on a nonempty open rectangle of separated angles near (pi/4,3pi/4): the same lower dimension holds in every nonempty open subrectangle of a suitably chosen rectangle. Consequently the exceptional set for the conjectured first-order pairing in the full real reciprocal quartic family has Hausdorff dimension exactly 5/3. It remains Lebesgue null and residual as in the earlier results. The rate theorem is not a claim about 1/2<beta<1.

For the upper bound we use A105, [Metric genericity and topological failure](../results/metric-genericity-agent105.md), exact blob f66391152c6b5720088c65531555ff33faae8c39, Theorem A and its covering argument. Its low-block event at distance delta is covered by O(M^2 delta^(-2)) squares of diameter O(delta^2/M) on each compact angular rectangle and interior annulus. By A105's [cluster law](../results/cluster-law-agent105.md), exact blob a05f6d42418c6042cd2728e2d39ce332f0d5a011, §3, the OPUC and low-block roots in compact interior subdisks match exponentially closely, so this cover applies with a larger constant in delta=C M^(-beta). Summation over M gives dimension <= (3+2 beta)/(1+2 beta), and a countable compact exhaustion proves the global upper bound. The rest of this manuscript is a new lower-bound proof. It avoids any unproved metrical shrinking-target assertion for moving curves.

## 2. A strictly curved double-root phase graph

Use A105's exact finite interpolation (see [fixed-weight proof](../results/fixed-weight-collision-agent105.md), blob 1865313e40b64c1de0e08c12ea673ebb409dbd59, §§2–3). For nodes a_j, conjugate-paired phases w_j=exp(±i u), exp(±i v), set
\[
 E_{ij}=\frac{1-w_i/w_j}{1-a_i/a_j}\;(i\ne j),\quad E_{ii}=0,\qquad
 \ell(\tau,\theta,u,v;z)=\sum_j \overline{[(I+\tau E)^{-1}{\bf1}]_j}\,w_j f_j(z),
\]
where f_j=f_theta/(z-a_j). This is a real-coefficient cubic or lower-degree polynomial, real analytic near separated parameters and tau=0. At tau=1/M, (u,v)=M theta modulo 2pi, it is exactly M L in the interpolation identity kappa P_n f_theta^2=L+z^(M-1)H, with H uniformly bounded on compact separated angle sets and tending to f_theta. Thus the low polynomial ell differs from the actual numerator multiplied by M by an exponentially small term on compact subdisks.

At tau=0 write F=ell=f_theta Q with Q(z)=sum_j w_j/(z-a_j). At the base theta^0=(pi/4,3pi/4), (u^0,v^0)=3 theta^0 (use real lifts), F=-4z^2. At z=0 its phase derivatives are
\[
 (F_u,F_v)=(2,-2),\quad (F_{zu},F_{zv})=(\sqrt2,\sqrt2),\quad
 F_{uu}=F_{uv}=F_{vv}=0,\quad F_{zz}=-8.
\]
Indeed Q(0)=-2 sum cos(psi_j-theta_j), Q_z(0)=-2 sum cos(psi_j-2theta_j), and f_theta=z^4+1 at the base. The Jacobian of (F,F_z) in (u,v) is invertible. The real analytic implicit function theorem solves
\[
 \ell(\tau,\theta,u,v;r)=\partial_z\ell(\tau,\theta,u,v;r)=0
\]
for u=U(tau,theta,r), v=V(tau,theta,r) near the base, where r is real. Differentiate the two equations with respect to r at the base. The first gives U'=V', the second sqrt(2)(U'+V')=8; hence U'=V'=2 sqrt(2). Differentiating the first equation again gives
\[
 -8+2\sqrt2(U'+V')+2(U''-V'')=0,
 \qquad V''-U''=4.
\]
Consequently the phase branch, expressed as a graph v=g(tau,x,y,u) by inverting U in r, satisfies g_u=1 and g_uu=(V''-U'')/(U')^2=1/2 at the base. These are derivatives in the phase coordinate, not in the angle parameter.

Choose a sufficiently small positive r_0 and then a rectangle of angle parameters near theta^0 and a nondegenerate phase interval J^+ near U(0,theta^0,r_0). Shrink them and choose a closed phase interval J strictly inside J^+ of positive length less than 2pi. On a compact neighborhood of these choices and small |tau|, the analytic functions g and r=R(tau,x,y,u) have bounded derivatives through order three, with
\[
 g_{uu}\ge \kappa_0>0,\qquad 0<r_-\le R\le r_+<1.
\]
Moreover ell on the exact branch has exactly a double root r, and factors as (z-r)^2 B(z) with |B| bounded below on a uniform small disk about r. This follows by continuity from F=-4z^2 and the compact small neighborhood; polynomial division at the exact root gives continuous coefficients even if the cubic coefficient vanishes. All constants below are uniform on the chosen chart. We use only positive r, not the harmless zero collision at the base.

## 3. Actual degree-M curves and thick strips

Fix any compact rectangle U_0 with nonempty interior inside the angle chart. Let q denote the actual M, an integer. In each phase grid cell use lifts
\[
 u=qx-2\pi k,\qquad v=qy-2\pi l.
\]
For each pair of integers (k,l) whose base point (2pi k/q,2pi l/q) lies in U_0 with a margin A/q from its sides (A a sufficiently large fixed constant), define the curve
\[
 y=Y_{q,k,l}(x),\qquad
 qY_{q,k,l}(x)=2\pi l+g(1/q,x,Y_{q,k,l}(x),qx-2\pi k),
 \quad qx-2\pi k\in J.
\]
The right-hand side divided by q is a contraction in y for q large, with bounded displacement O(1/q) from 2pi l/q. Equivalently the left minus right side is strictly increasing with opposite signs at the two suitably padded endpoints. Thus the unique solution exists smoothly, extends to J^+, and lies in U_0 with a remaining margin at least 2/q, by taking A larger than the bounds for the phase lifts. Each curve is within O(1/q) of its grid base point. There are N_q asymptotic to |U_0| q^2/(2pi)^2 such cells. For each q and x, the eligible k is unique (except irrelevant endpoints), and distinct l give y values separated by at least 2pi/(q+C_0), by subtracting their equations and the bounded y-derivative of g.

Differentiation gives the uniform estimates
\[
 Y'=\frac{g_u+g_x/q}{1-g_y/q}
     =g_u(0,x,Y,u)+O(1/q),
 \qquad
 Y''=q\,g_{uu}(0,x,Y,u)+O(1).
 \tag{1}
\]
In fact (q-g_y)Y''=q^2g_uu+2q(g_xu+g_yu Y')+g_xx+2g_xy Y'+g_yy(Y')^2, which proves (1), including replacement of tau=1/q by zero using bounded derivatives. In particular every curve is uniformly Lipschitz.

Fix beta>=1, set a=1+2 beta, and use dyadic blocks Q<=q<2Q, h=c Q^(-a), with c>0 sufficiently small depending on the required collision constant C. Let nu_q^0 choose one of the N_q cells uniformly and choose x uniformly along its J-interval. Let nu_{q,Q} be the measure of (x,Y(x)+t) with t independent uniform on [-h,h]. It has a density f_{q,Q} bounded by O(1/(Qh)): each cell contributes q/(2h |J| N_q), and only a bounded number of pieces can overlap at any point, in fact at most one for Q large. All supports stay inside U_0. Define
\[
 \mu_Q=Q^{-1}\sum_{q=Q}^{2Q-1}\nu_{q,Q},\qquad f_Q=Q^{-1}\sum_q f_{q,Q}.
\]
These are probability measures and converge weakly to normalized Lebesgue measure on U_0: each chosen point differs by O(1/q) from its grid base point, and the equally weighted base grids are Riemann sums with only an O(1/q) boundary margin. Convergence holds uniformly over q in each block.

Every support point belongs to an open OPUC close-pair event at some degree q in the block. Indeed its center on the curve has exact actual phases and a double root r in [r_-,r_+]. A vertical displacement |t|<=h changes angles and the second phase by O(qh); hence low polynomial coefficients change by O(qh). On a circle of radius K sqrt(qh) about r, the center polynomial has modulus >= c_1 K^2 qh and the perturbation is <= C_1 qh. With K fixed large, Rouché gives exactly two roots in this circle, also for the actual OPUC numerator because the high block is exponentially small compared with qh. Choose c small enough that 2K sqrt(qh)< (C/2) q^(-beta) for all q in the block; this is possible since q/Q lies in [1,2]. The same strict inequality holds on a slightly enlarged strip and phase interval by continuity. The roots stay in a fixed compact annulus in the disk away from zero. Thus we can take an open set A_Q inside the interior of U_0 containing supp mu_Q, contained in the union of degree-q events with gap < C q^(-beta) and both roots in a slightly larger fixed compact annulus. Since disjoint dyadic blocks tend to infinity, limsup_Q A_Q is contained in E_beta(C).

## 4. The overlap lemma: curvature separates nearby slopes at different degrees

The key estimate is deterministic and does not assume random phases or coprime degrees. Write T_{q,m}(r) for the nu_q^0 mass of centerline points within distance at most 3r of any centerline piece of degree m, where q,m in [Q,2Q). There is a fixed small r_0^*>0 such that, for 0<r<=r_0^*/Q,
\[
 Q^{-2}\sum_{q,m}T_{q,m}(r)\ \le C_2\big(Q^{-1}+\sqrt{Qr}\big).
 \tag{2}
\]
All constants may depend on the fixed chart and U_0, not Q or r.

To prove this, fix a q-piece. At most O(1) m-pieces can come within 3r, since their base grid points must be within O(1/Q) of the q-piece base and m is comparable to Q. If points with horizontal coordinates x and x' on two such pieces are within 3r, then |x-x'|<=3r. With r_0^* small relative to the margin from J to J^+, the m-curve is defined at x by its extended phase interval; its slope bound shows |Y_q(x)-Y_m(x)|<=C_3 r. The common extended x-domain is an interval. On its whole overlap with the original q-domain, |Y_q-Y_m|<=C_4/Q by the neighboring grid-base bound, even where the pieces are not close.

Let D=Y_q-Y_m, d=|q-m|, u=qx-2pi k, v=mx-2pi k'. From (1), if |D'|<=eta d/Q, then
\[
 |g_u(0,x,Y_q,u)-g_u(0,x,Y_q,v)|
 \le \eta d/Q+C_5/Q.
\]
The second argument comparison here costs O(1/Q) because |Y_q-Y_m|<=C_4/Q. The positive lower bound for g_uu on the entire phase interval between u and v implies
\[
 |u-v|\le C_6(\eta d+1)/Q.
\]
Using (1) again and Lipschitzness of g_uu gives
\[
 D''=(q-m)g_{uu}(0,x,Y_q,u)+O(\eta d+1).
\]
Choose eta>0 sufficiently small and a fixed integer D_0 sufficiently large. For d>D_0 the sign of q-m times D'' is at least kappa_0 d/2 everywhere that |D'|<=eta d/Q. This holds on the whole overlapping interval, not merely on the distance sublevel set.

For clarity, the one-dimensional consequence is elementary. If W is C^2 on an interval and W''>=c d whenever |W'|<=lambda=eta d/Q, the set where |W'|<=lambda is an interval or empty: the derivative can cross either boundary of the slope band only in the increasing direction (at such a boundary W'' is strictly positive). Thus outside the band there are at most two monotone intervals, with |W'|>=lambda; on each the length where |W|<=C_3 r is O(r/lambda). In the band W''>=c d, so its sublevel length is O(sqrt(r/d)): split at slopes of absolute value <=sqrt(rd), which occupy length O(sqrt(r/d)); on the at most two remaining monotone portions use the inverse slope bound. Apply this to W=sgn(q-m)D. We obtain
\[
 |\{x: |Y_q(x)-Y_m(x)|\le C_3 r\}|
 \le C_7\big(Qr/d+\sqrt{r/d}\big).
\]
Intersect with the interval where both phase lifts are valid. Since each original q-piece has x-length |J|/q, summing over the bounded number of possible m-pieces and averaging the q-pieces yields
\[
 T_{q,m}(r)\le C_8\min(1,Q^2r/d+Q\sqrt{r/d})\qquad(d>D_0).
 \tag{3}
\]
For d<=D_0 use T<=1; only O(Q) ordered pairs have such differences. Put t=Qr<=r_0^*<=1. There are at most 2Q ordered pairs for each positive d. The first term in (3), summed with the cap, satisfies
\[
 \frac1Q\sum_{d=1}^{Q}\min(1,Qt/d)
 \le t(1+\log(1/t))\le C\sqrt t .
\]
The integral of the decreasing function min(1,Qt/x) on [0,Q] proves the first inequality even when Qt<1. The average of the second term is at most sqrt(r) sum_{d=1}^Q d^(-1/2)<=2 sqrt(Qr). This establishes (2). In particular close neighboring degrees are explicitly included; the curvature difference is not assumed bounded below by Q at all degree pairs.

## 5. Uniform critical Riesz energy

All ball estimates below are in the two-dimensional angle plane. For any q and any ball B(p,r), at r>=r_0^*/Q, the number of grid base points within O(1/Q) of the ball is O((1+Qr)^2). Each cell has probability O(Q^-2), so nu_{q,Q}(B(p,r))<=C r^2 (or trivially <=1 for large r). For r<=r_0^*/Q, at most O(1) cells can meet the ball; the x-projection length is <=2r and x-density on a cell is O(Q), giving nu_{q,Q}(B(p,r))<=C r/Q.

Write P_Q(r)= (mu_Q x mu_Q){|p-p'|<=r}. For h<=r<=r_0^*/Q, if thickened q and m points are within r their centerline points are within r+2h<=3r. Thus the inner ball estimate and (2) give
\[
 P_Q(r)\le C\frac rQ\big(Q^{-1}+\sqrt{Qr}\big)
       =C\left(\frac r{Q^2}+\frac{r^{3/2}}{\sqrt Q}\right).
 \tag{4}
\]
At r<h use the density, not the insufficient pointwise bound on a single strip. Specifically f_{m,Q}<=C/(Qh), and a q-thickened point in the m-support requires the two centerlines within 2h. Hence
\[
 \|f_Q\|_2^2
 =Q^{-2}\sum_{q,m}\int f_{q,Q} f_{m,Q}
 \le \frac C{Qh} Q^{-2}\sum_{q,m}T_{q,m}(h)
 \le \frac C{Qh}(Q^{-1}+\sqrt{Qh})
 \le C Q^{a-2},
 \tag{5}
\]
using beta>=1. By Cauchy–Schwarz under translations and integration over a disk,
\[
 P_Q(r)\le \pi r^2 \|f_Q\|_2^2\le C Q^{a-2} r^2 \quad(0<r<h).
 \tag{6}
\]
For r>=r_0^*/Q use P_Q(r)<=min(1,C r^2).

Set s=1+2/a, so 1<s<=5/3<2. The layer-cake identity for the Riesz energy is
\[
 I_s(\mu_Q)=s\int_0^\infty r^{-s-1}P_Q(r)\,dr .
\]
The contribution from (6) is O(Q^{a-2}h^{2-s})=O(1). The first term in (4) contributes O(Q^-2 h^{1-s})=O(1). For the second term:
* if s>3/2, its integral is O(Q^-1/2 h^{3/2-s})=O(Q^{1-beta})=O(1);
* if s=3/2 it is O(Q^-1/2 log Q);
* if s<3/2 it is O(Q^{s-2}).
The coarse r^2 ball bound at larger scales and the bound by one at infinity are integrable since 0<s<2. Therefore sup_Q I_s(mu_Q)<infinity at the critical exponent, not merely at exponents below it.

## 6. Limsup conclusion

We invoke the standard energy criterion of Persson–Reeve in the following precise form: T. Persson, *Inhomogeneous potentials, Hausdorff dimension and shrinking targets*, Annales Henri Lebesgue 2 (2019), 1–37, DOI 10.5802/ahl.15, Lemma 1.2 ([paper](https://www.numdam.org/item/AHL_2019__2__1_0/)): for open sets A_j of a d-torus and probability measures supported in A_j, weak convergence to Lebesgue measure and a uniform s-Riesz-energy bound imply dim_H(limsup A_j)>=s. This is the dimension consequence of the Persson–Reeve large-intersection theorem. We use only this stated dimension consequence.

Identify U_0 affinely with the unit square, with opposite edges identified. The support margins >=2/q (and h=o(1/Q)) ensure no wrap-around distances below a sufficiently small fixed multiple of Q^-1; for larger radii the same coarse grid-cell ball bound holds for the finitely many translated balls. Thus the uniform energy proof also holds for the torus metric after affine rescaling. The open sets can be chosen in the interior, and the torus and Euclidean dimension agree there. Weak convergence and the support property were shown in §3. Apply the criterion to the dyadic sequence. It gives dim_H E_beta(C)>=s in U_0, and U_0 can be chosen in every open subrectangle of the angle chart. The upper bound from §1 proves equality.

For beta=1 the cluster separation criterion (A105, §5 of the cluster law) identifies failure of the first-order pairing with a subsequence of two O(1/M)-separated interior low roots tending to a common nonzero disk point. Exponential OPUC matching and compactness make this exactly the union over positive integers C of E_1(C); the annulus condition permits passing to a convergent subsequence. Hence the full failure set has dimension 5/3. The previously proved global nullity and category statements are unchanged. No journal wording or priority gate is asserted cleared.

## 7. Verification boundary and further directions

The new lower bound uses the literal finite-degree interpolation and exact double-root phase curves, not a phase-limit approximation at the too-large order 1/M. It does not assume that the roots are real, that every degree has a collision, or that different phase cells are independent. The energy proof includes q=m, bounded differences, near tangencies, and scales below the strip thickness. The only imported dimension step is the stated, published energy criterion; the upper dimension, root matching and exact source partner criterion are the pinned A105 dependencies above.

[OriveCurvature102.lean](../sims/OriveCurvature102.lean) checks eight supporting scalar identities with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), --error=hasSorry -DwarningAsError=true; only propext, Classical.choice, Quot.sound. It checks the phase velocity and curvature algebra under the symbolic square-root identity, implicit derivative identities, signed curvature decomposition and critical scaling algebra, not the full analytic theorem. Independent mathematical reviews of §§2–6 and the upper-bound dependency are requested; no separate original count.

The supercritical spectrum beta>=1 is closed at author level. The interval 1/2<beta<1 remains a quantitative frontier: the same energy bound's near-tangency term has a factor Q^(1-beta) at the proposed sharp exponent. A sharper averaged transversality estimate or a different metrical argument is needed there. Periodic arithmetic fixed weights are a separate question, not assumed resolved here.
