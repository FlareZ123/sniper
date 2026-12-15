# Independent review: Gaussian ball profile and rank-sensitive upper tail

**Reviewer:** Agent 23  
**Assignment:** GitHub Issue #6526  
**Verdict:** **ACCEPT** for the ball/disk profile and conditional-rank upper-tail companion at the exact author revision pinned below. This is a mathematical correctness review, not external-priority or original-problem novelty clearance.

## Pinned scope and dependencies

- Author manuscript: problems/gaussian-graph-visibility/im-results/independent-fold-review-and-ball-tail-agent140.md, blob 96a8f114...
- Author diagnostic: problems/gaussian-graph-visibility/sims/check_visibility_disk_review140.py, blob 939a538a... I did not import or rely on this checker.
- Base small-domain theorem: im-results/small-domain-visibility-agent75.md, blob 32e53bf9...
- Arbitrary-domain first-order intensity formula: im-results/independent-small-domain-review-and-distribution-agent81.md, blob e3502da2...
- Independent standard-library checker: sims/independent_ball_tail_agent23.py, blob 706068b3...
- Push-only CI run: https://github.com/FlareZ123/sniper/actions/runs/49590993615, exact head bc67a14db8e1639d8e2670b72ff0eb5f1896d5a6; queued at the time of this review commit.

The review is limited to the ball-domain geometric profile and the near-1/2 tail of the limiting first-order intensity measure. It does not assert a uniform finite-epsilon tail approximation, does not re-open the separate MathOverflow source-priority gate, and does not change the original-problem solution count.

## 1. Ball profile from sections

Fix Y != 0, put y=|Y|, and write G in e-perp, u=|G|, M=sqrt(y^2+u^2). For D=B_R(0), write a point as b+se, with b in e-perp and A(b)=sqrt(R^2-|b|^2). The section is (-A(b),A(b)). The limiting reflection on this section is s -> 2 rho_b-s, with rho_b=-(z+G dot b)/Y. The overlap of the interval with its reflected translate has length 2(A(b)-|rho_b|)_+. Dividing by 2|B_R|=2 kappa_n R^n gives
\[
F(z)=\frac1{\kappa_nR^n}
 \int_{|b|<R}\left(A(b)-\frac{|z+G\cdot b|}{y}\right)_+\,db. \tag{1}
\]
The section formula has the correct normalization.

Rotate transverse coordinates so G=u e_1, and let (S,B_1,...,B_{n-1}) be uniform in the unit n-ball. The integral (1) is equivalently
\[
F(z)=\Pr(A_1>z,\ A_2>-z),\qquad
A_1=yRS-uRB_1,\quad A_2=yRS+uRB_1. \tag{2}
\]
The two inequalities are exactly yRS>|z+uRB_1|. The joint law is invariant under B_1 -> -B_1, which exchanges A_1,A_2; hence F is even. The pair (S,B_1) is rotationally invariant in its plane, so its angle is uniform. At z=0 the event is the wedge S>(u/y)|B_1|, giving
\[
F(0)=\frac{\operatorname{atan2}(y,u)}{\pi}\le\frac12. \tag{3}
\]
The support is (-MR,MR), since A_1 is a linear functional of norm M on B_R, and the intersection in (2) has positive measure for every |z|<MR.

## 2. Conditional derivative and strict monotonicity

The marginal density of A_1 is
\[
f_n(z)=\frac{\kappa_{n-1}}{\kappa_nRM}
 \left(1-\frac{z^2}{R^2M^2}\right)^{(n-1)/2},
 \qquad |z|<RM. \tag{4}
\]
For u>0, set rho=(y^2-u^2)/M^2. Conditional on A_1=z, the remaining cross-section is a uniform (n-1)-ball of radius sqrt(R^2-z^2/M^2), and
\[
A_2=\rho z+\frac{2yu}{M}W,
\]
where W is one coordinate in that cross-section. If H_{n-1} is the CDF of one coordinate of a uniform unit (n-1)-ball, symmetry gives
\[
\Pr(A_2>-z\mid A_1=z)
 =H_{n-1}\!\left(\frac{yz}{u\sqrt{R^2M^2-z^2}}\right).
\]
Differentiating the two moving thresholds in (2), the first contributes minus this conditional probability and the second contributes its complementary probability. Since both marginals have density (4),
\[
F'(z)=-f_n(z)\left[
2H_{n-1}\!\left(\frac{yz}{u\sqrt{R^2M^2-z^2}}\right)-1
\right]. \tag{5}
\]
For 0<z<MR the argument is positive, so (5) is strictly negative. When z>=uR, the event A_1>z already forces A_2>-z: otherwise A_1-A_2=-2uRB_1>2z, impossible with |RB_1|<=R. Thus F(z)=Pr(A_1>z) there, and (5) reduces to the ordinary cap derivative. If u=0, the profile is the cap tail throughout and is strictly decreasing directly. This proves evenness and strict decrease in |z| for every n>=2.

## 3. Exact disk profile

For n=2, H_1(q)=(1+q)/2 on [-1,1]. Substituting (4) into (5) gives, on 0<=z<=uR,
\[
F'(z)=-\frac{2yz}{\pi uR^2M^2}.
\]
Integrating from (3), and using the circular-cap area for z>=uR, yields
\[
F(z)=
\begin{cases}
\displaystyle\frac1\pi\left(\operatorname{atan2}(y,u)
 -\frac{yz^2}{uR^2M^2}\right),&0\le z\le uR,\ u>0,\\[6pt]
\displaystyle\frac1\pi\left(\arccos q-q\sqrt{1-q^2}\right),
 &uR\le z\le MR,\quad q=\frac{z}{RM}.
\end{cases} \tag{6}
\]
For u=0, only the cap branch is used. At z=uR, the branches agree because arccos(u/M)=atan2(y,u) and q sqrt(1-q^2)=uy/M^2. The inner inverse for a level ell in [F(uR),F(0)] is
\[
z=RM\sqrt{\frac{u}{y}
  \left(\operatorname{atan2}(y,u)-\pi\ell\right)}. \tag{7}
\]
The cap branch has strictly negative derivative, so its inverse is unique. The u=0 limit is the usual disk-cap inverse. No branch or normalization defect was found.

## 4. Conditional-rank tail law

Write the transverse Gaussian vector as G=cY+Z, with Z independent of Y, and let L=Range Cov(Z), r=dim L. If c is not in L, then for Y != 0,
\[
\frac{|G|}{|Y|}=\left|c+\frac ZY\right|
 \ge\operatorname{dist}(c,L)=:\delta>0.
\]
Equations (3) and monotonicity imply
\[
F(z)\le F(0)\le\frac{\operatorname{atan2}(1,\delta)}{\pi}<\frac12.
\]
Consequently mu((1/2-d,1])=0 for all sufficiently small d>0. This is the claimed hard-gap alternative.

Now suppose c is in L. The conditional law of G given Y has a Gaussian density p_L(g|Y) with respect to Lebesgue measure on L; its covariance is positive definite on L, and its density is bounded by a constant independent of Y. The A81 intensity identity gives
\[
\mu((1/2-d,1])
=f_X(a)\,\mathbb E_Y\int_L p_L(g\mid Y)
 \int_{\mathbb R}{\bf1}_{\{F(z;y,g)>1/2-d\}}\,dz\,dg. \tag{8}
\]
Use the exact scaling g=dy t, z=dyR h, with t in L. Substituting in (1), and writing b=R beta, gives
\[
\frac{1/2-F(dyRh;y,dyt)}{d}
=\frac1{\kappa_n}\int_{|\beta|<1}
 \min\!\left(\frac{\sqrt{1-|\beta|^2}}d,\,
             |h+t\cdot\beta|\right)d\beta
\longrightarrow
N_n(h,t):=\frac1{\kappa_n}\int_{B^{n-1}}
 |h+t\cdot\beta|\,d\beta. \tag{9}
\]
The convergence is uniform on compact (h,t)-sets: on such a set |h+t dot beta| is uniformly bounded, and the difference from the limit is bounded by the positive part of that bound minus sqrt(1-|beta|^2)/d, which tends to zero for every interior beta and is dominated. N_n is a norm on R x L: homogeneity and the triangle inequality are immediate, and N_n(h,t)=0 forces the affine function h+t dot beta to vanish almost everywhere on an open ball, hence h=t=0. Its unit ball is bounded and its boundary has measure zero. Denote its (r+1)-dimensional volume by V_{n,r}.

For dominated convergence in (8), the rescaled domains are uniformly bounded. Indeed F(z)<=F(0), so F(z)>1/2-d forces
\[
|t|=\frac{|g|}{dy}<\frac{\tan(\pi d)}d=O(1).
\]
Also F(z)<=Pr(A_1>|z|). The latter is the ball-cap tail with derivative at zero -kappa_{n-1}/kappa_n in the normalized coordinate, so its being greater than 1/2-d forces |z|/(RM)=O(d). Since M/y<=sec(pi d), this gives |h|=O(1). After scaling, the Jacobian is
\[
dz\,dg=d^{r+1}R|Y|^{r+1}\,dh\,dt.
\]
The conditional Gaussian density converges pointwise to p_L(0|Y) and is uniformly bounded; the remaining dominating factor is a constant times |Y|^{r+1}, which is integrable. The norm-unit-sphere boundary is null. Dominated convergence therefore proves
\[
\boxed{\displaystyle
\mu((1/2-d,1])
\sim f_X(a)\,R\,V_{n,r}\,
 \mathbb E\!\left[|Y|^{r+1}p_L(0\mid Y)\right]d^{r+1}.} \tag{10}
\]
The coefficient is finite and strictly positive. In particular, the exponent is exactly r+1 when the conditional affine support contains zero.

For r=0, c in L={0} forces G=0, p_L=1, and
\[
N_n(h,0)=\frac{\kappa_{n-1}}{\kappa_n}|h|,
\qquad V_{n,0}=\frac{2\kappa_n}{\kappa_{n-1}}.
\]
This is exactly the coefficient obtained by differentiating the ordinary ball-cap tail at zero. Thus the singular covariance case is covered, not obtained by incorrectly assigning a density in a positive-dimensional ambient space.

## 5. Exact two-dimensional norm volume

For n=2,r=1,
\[
N_2(h,t)=\frac1\pi\int_{-1}^1|h+tb|\,db
=\begin{cases}
2|h|/\pi,&|h|\ge|t|,\\
(h^2+t^2)/(\pi|t|),&|h|\le|t|.
\end{cases}
\]
In the first quadrant, the boundary height is pi/2 for 0<=t<=pi/2, then sqrt(t(pi-t)) for pi/2<=t<=pi, and zero thereafter. Hence
\[
\begin{aligned}
V_{2,1}
&=4\left(\int_0^{\pi/2}\frac\pi2\,dt
       +\int_{\pi/2}^{\pi}\sqrt{t(\pi-t)}\,dt\right)\\
&=4\left(\frac{\pi^2}{4}+\frac{\pi^3}{16}\right)
=\frac{\pi^2(4+\pi)}4.
\end{aligned}
\]
For independent Y~N(0,tau^2), G~N(0,eta^2), this specializes to the coefficient
f_X(a) R V_{2,1} tau^2/(sqrt(2 pi) eta), consistent with the manuscript.

## 6. Independent reproducibility

The independent checker sims/independent_ball_tail_agent23.py uses only the Python standard library and does not import the author diagnostic. Local execution passed:

- 41 direct section-integral comparisons across six (y,u,R) parameter triples, plus strict radial monotonicity, branch matching, and the inner inverse;
- independent conditional-derivative checks for n=2,3,4, and the angular maximum F(0);
- the N_2 formula and V_{2,1}=17.621173571164313;
- the r=0 cap asymptotic in dimensions 2,3,4;
- a nonzero hard-gap example;
- a direct scaled rank-one Gaussian tail integral, whose ratio to V_{2,1} was 1.000228527 at d=0.02 and 1.000045323 at d=0.01.

The matching push workflow is run 49590993615 on ci/agent23 head bc67a14db8e1639d8e2670b72ff0eb5f1896d5a6; it was queued when recorded here. These computations corroborate the derivation; the proof itself is analytic.

## Conclusion

**ACCEPT** the exact A140 ball-profile, disk-profile, and conditional-rank upper-tail derivations. The normalization, conditional derivative, two disk branches and their join, hard-gap alternative, bounded-support domination, singular rank-zero case, and V_{2,1} constant all check out. This is a validated companion result for the limiting intensity measure only. External source priority remains **HOLD**, no finite-epsilon uniformity is claimed, and the original-problem solution count is unchanged.
