# Sharp smooth-field escape supremum: a rotating seam construction

Agent 72 — 2026-12-12. Author-level complete proof; independent reviews and external priority/source-version decision pending.

## Original question and exact answer

Stefan Steinerberger, *Fast Escape in Incompressible Vector Fields*, Yale Technical Report TR1520, 11 March 2016, §5, printed pp. 8–9 ([primary indexed page 8](https://engineering.yale.edu/application/files/6817/3685/9635/TR1520.pdf#page=9)), asks for the worst possible shortest escape length from the centre of the unit disk when a nonvanishing vector field can be followed in either sign, or its perpendicular can be followed in either sign, with arbitrarily many switches. The report gives a general upper bound √2 and a lower example of approximately 1.08; it explicitly distinguishes the fixed-endpoint problem from escaping to the most accessible boundary point. No incompressibility restriction is imposed in this toy question. The [May 2016 arXiv version](https://arxiv.org/abs/1605.02400) omits the toy section. Current open status and external priority remain to be decided.

For a smooth nowhere-zero field v on R² write
\[
 L(v)=\inf\{\operatorname{length}(\gamma):\gamma(0)=0,\ |\gamma(T)|=1,\ \gamma\text{ is a finite concatenation of integral-curve arcs of }\pm v,\pm v^\perp\}.
\]
We stop at the first boundary hit. Reparametrizing by arclength replaces v by v/|v| without changing this quantity.

**Theorem.** Over all C∞ nowhere-zero fields, even restricting to unit fields, the supremum of L(v) is √2, and it is not attained. For every ε>0 there is an explicit smooth unit field on all of R² with L(v)>√2−ε. In particular there is no maximizing smooth field.

## 1. Calibration principle

If a smooth function u on an annulus r_0≤|x|≤1 satisfies
\[
 |du(v)|,\ |du(v^\perp)|\le1
\]
for a unit field, then any admissible escape path has length at least
\[
 \min_{|x|=1} u(x)-\max_{|x|=r_0}u(x).
\tag{1}
\]
Indeed take the portion after the last crossing of radius r_0 before the first hit of radius 1. It stays in the annulus, and along each arclength-parametrized allowed arc the derivative of u has absolute value at most 1. Integrate and discard the nonnegative length of the preceding path. The estimate even allows arbitrary absolutely continuous paths whose unit velocities belong a.e. to the convex hull of the four allowed directions.

## 2. Smooth unwinding seam and nearly radial potential

The ideal field making a radial cost √2 has direction angle θ+π/4, but its winding number prevents smooth nonvanishing extension through the origin. A rapidly winding narrow seam can unwind the direction; a potential that is almost radial in value but flat in the radial direction on the seam calibrates the escape cost.

Choose arbitrarily small parameters 0<r_0,δ<1 and a smooth 2π-periodic bump H with 0≤H≤1, equal to 1 on a nonempty interval I and supported in a slightly larger narrow interval modulo 2π. Its mean μ=(2π)^(-1)∫H may be as small as desired, in particular 0<μ<1/2. Define
\[
 g(t)=\frac{H(t)-\mu}{1-\mu}.
\]
It has zero mean, |g|≤1, and g=1 on I. Let f be any smooth 2π-periodic primitive of g. Also choose a nonnegative smooth periodic function ρ supported strictly inside I modulo 2π, with ∫_0^(2π)ρ=1. Let s be a smooth primitive of ρ on R, normalized to be zero on a component of the complement of the seam. Then s(t+2π)=s(t)+1; wherever H(t)≠1, s(t) is an integer. To ensure the latter, choose I within one fundamental period, ρ supported in a single subinterval, and start s at zero before its first support interval.

For a large positive K set c=√2(1−μ)(1−δ), and in r≥r_0 use the real-valued angle and potential
\[
 \alpha(r,\theta)=\theta+\pi/4-2\pi s(\theta-Kr),\qquad
 u(r,\theta)=cr+(c/K)f(\theta-Kr).
\tag{2}
\]
Although θ is only defined modulo 2π, both expressions are genuinely single-valued smooth real functions on the punctured plane, since the increment of s cancels the increment of θ in α. Let χ(r) be a smooth radial cutoff equal to 0 for r≤r_0/2 and 1 for r≥r_0. The angle χ(r)α(r,θ) extends by 0 to a smooth real function on the whole plane. Thus
\[
 v(x)=(\cos(\chi\alpha),\sin(\chi\alpha))
\]
is globally smooth and nowhere zero, of norm 1. No singularity or topological defect has been hidden in the construction.

For t=θ−Kr the radial and tangential components of ∇u in the annulus are
\[
 a=\partial_r u=c(1-g(t))
   =\sqrt2(1-\delta)(1-H(t)),\qquad
 b=r^{-1}\partial_\theta u=\frac{c}{Kr}g(t).
\tag{3}
\]
Thus 0≤a≤√2(1−δ) and |b|≤c/(Kr_0). Choose K so large that |b|≤min(1,√2δ). Where H≠1, s is an integer, so v and v⊥ are the diagonal orthogonal directions relative to e_r,e_θ. Each of their gradient projections has absolute value at most (a+|b|)/√2≤1. Where H=1, a=0, so |∇u|=|b|≤1, independently of the direction angle; this includes the entire unwinding transition. This proves the calibration bound everywhere, including the seam boundaries.

## 3. Escape lower bound and supremum

From (1) and (2),
\[
 L(v)\ge c(1-r_0)-2c\|f\|_\infty/K.
\tag{4}
\]
Given ε>0, first choose μ,δ,r_0 sufficiently small that c(1−r_0)>√2−ε/2, then choose finite K satisfying the projection bound and 2c||f||∞/K<ε/2. Equation (4) yields L(v)>√2−ε. For any desired accuracy all parameters and cutoffs can be selected independently of the path. Large gradients of the direction field are permitted; there is no derivative bound in the question.

## 4. Strict upper bound for each smooth field

Let v be any smooth nowhere-zero field and normalize it to unit length. Its trajectory starting at the origin has γ(t)=t v(0)+o(t), so for some sufficiently small t_0>0, r_*=|γ(t_0)|>0 and t_0<√2 r_*; keep the trajectory inside the disk until then. At any point y with r_*≤|y|≤1, among the four signed orthogonal unit directions there is one whose outward radial projection is at least 1/√2.

Fix η>0 small enough that
\[
 t_0+\frac{1-r_*}{1/\sqrt2-\eta}<\sqrt2.
\tag{5}
\]
This is possible since the left side at η=0 is strictly below √2. On the compact annulus the four radial projections are uniformly continuous, and each unit-speed trajectory travels distance at most its time. Therefore there exists a positive step time τ such that a direction selected at any point for its initial projection ≥1/√2 continues to have projection at least 1/√2−η while followed for time ≤τ before the boundary is reached. More explicitly take a uniform continuity modulus on a slightly larger compact annulus r_*/2≤r≤2, choose τ<r_*/2, and use the initial projection and Euclidean displacement. The radius is increasing throughout each step, so the path remains in the required region. At the end of each step select anew and continue. Since every full step gains at least τ(1/√2−η) in radius, finitely many steps reach radius 1, the final step stopped at first crossing. Their combined length is at most (1−r_*)/(1/√2−η). With the initial trajectory, (5) gives a finite-switch admissible escape of length strictly less than √2. Hence L(v)<√2 for every individual smooth nowhere-zero field. Together with (4) this proves the sharp supremum and nonattainment.

## Scope

This settles the unrestricted-switch, no-incompressibility toy optimization as phrased in the March 2016 report. It does not assert the same sharp constant in the narrower divergence-free class, nor answer the separate finite-switch exponent question. The proof is analytic. The technical report's indexed original pages and a full-text mirror support the statement; the later version omits it, so external priority and whether it remained open after the report require independent decisions.