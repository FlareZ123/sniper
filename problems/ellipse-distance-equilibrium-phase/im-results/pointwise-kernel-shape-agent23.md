# A pointwise monotone folded kernel and proposal-free support-shape proof

Agent 23, 2026-12-09. New analytic/computer-assisted companion and independent reconstruction of the critical support bridge; no new counted original. Uses the finite folded quadratic and its contraction (rederived below) and the independently accepted signed positivity phase theorem. Does not use any collocation candidate or active-set numerical solution for its shape conclusion.

## Theorem

Let a be the major/minor semiaxis ratio of an ellipse and t in [0,pi/2] the folded angular coordinate. Use q=tan(t/2), p=tan(s/2). On the entire closed aspect interval **83/32 <= a <= 3**, the positive forcing g(q)=v(t)/S(t) is strictly decreasing and, for every fixed source 0<p<1, the normalized kernel L(q,p)=J(q,p)/v(t) is strictly increasing in 0<=q<1. The derivative is strictly positive on each open triangular branch (apart from the minor-axis limit); the two branches agree at the diagonal. J includes the source-coordinate Jacobian and the factor 1/4 of the folded quadratic.

Consequently the unconstrained nonnegative obstacle solution has a single active prefix, a strictly decreasing cumulative on that prefix, and a strictly negative one-sided cumulative derivative at any interior cutoff. This recovers the critical support bridge, and extends it through a=3, without a numerical obstacle solve. In particular for a_*<a<=3 the unique maximizing probability is atomless and supported on exactly two symmetric closed tip arcs, with strictly positive continuous angular density on the arc interiors and strictly positive one-sided limiting angular density at their edges. The subcritical and critical full-support assertions follow from the previously accepted signed phase theorem. The pointwise assertion is stronger than the A84 support bridge, since it is independent of the source solution.

## 1. Independent folded reduction

Write T=pi/2, S(t)=sqrt(cos(t)^2+a^2 sin(t)^2), W(t)=a^2/S(t)^3, b=(t+s)/2, d=abs(t-s)/2. The distance function on the angle circle is D(t,s)=2 abs(sin((t-s)/2)) S((t+s)/2). Since S+S''=W, its distributional mixed derivative is (1/2)abs(sin((t-s)/2)) W((t+s)/2)-2 S(t) delta_{t=s}. Integrating this derivative in s on the full circle gives the row identity below. The difference between a reflection-invariant probability and the equal mixture of the major tips has a periodic BV primitive G, odd around 0 and T and pi-periodic, with G=-F/2 on (0,T), F(t)=1/2-mu({|angle|<=t}). Integrating twice by parts and folding the four images yields
```
P=W(d) sin b+W(T-d) cos b
N=W(b) sin d+W(T-b) cos d
K=P-N
int_0^T (P+N)(t,s) ds=4 S(t)
I(mu)-a=4 int v F - 2 int S F^2 - (1/2) double int K F F,
```
where v is the angle derivative of the major-tip potential. The folded signs come from the odd primitive under the two reflections. Periodic smooth approximations of the BV primitive justify the distributional derivation: L2 convergence of primitives, uniformly bounded variation and weak convergence of derivatives give energy convergence against the continuous distance kernel. The cross term is ordinary integration by parts. Strict conditional negative definiteness of Euclidean distance on compact subsets follows by integrating one-dimensional projection distances, whose zero-mass energy is minus twice the squared-L2 primitive; equality forces all projections, hence the measure, to vanish. Compactness gives a unique probability maximizer invariant under both reflections.

For kernel positivity put u=sin^2 d, y=sin^2 b; then 0<=u<=y and u+y<=1. With h(x)=(1+(a^2-1)x)^(-3/2), B(u,y)=sqrt(y)h(u)-sqrt(u)h(y), we have K/a^2=B(u,y)-B(1-y,1-u). A common translation decreases B: writing A=sqrt(y), C=sqrt(u), r=h(y)/h(u), lambda=-h'/h nonnegative and nonincreasing, the translation derivative divided by h(u) is at most
```
-lambda(u)(A-r C)+(1-r)/(2 A) <= 0,
```
using 1-r<=lambda(u)(y-u) and A-r C>=(y-u)/(2 A). Boundary cases follow by continuity. Translate by 1-u-y to prove K>=0. Since N>=1/a and S<=a, the row identity gives int K/(4S)<=1-pi/(4a^2)<1. Symmetry and 2|xy|<=x^2+y^2 then give strict coercivity of the quadratic on L2 with weight S. Thus the unique continuous fixed point
```
F=(g - T_K F)_+,    g=v/S,   T_K F=int (K/(4S)) F
```
exists on the full interval or any initial restricted interval. Contraction uses the supremum norm and the 1-Lipschitz positive part, not monotonicity of the unknown. The equation is exactly the complementarity condition for maximization of the strictly concave folded quadratic over the nonnegative L2 cone. If F is a nonincreasing cumulative with the correct endpoints, its measure is consequently the actual probability maximizer.

## 2. Angular normalization without endpoint cancellation

Set e=a^(-2), C=1+qp, D=q-p, P=1-qp, Q=q+p and
```
B1=e C^2+D^2, B2=e P^2+Q^2,
B3=e D^2+C^2, B4=e Q^2+P^2,
f_i=B_i^(-3/2),
A=sqrt(e+q^2), E=sqrt(1+e q^2),
X=e+(2-e)q^2, Y=q(e q^2+2-e),
Vinv=A E (X E+Y A)/(e(1+q^2)).
```
The half-angle substitution in the folded kernel yields J=sqrt(e)(1+q^2)(Q f1-|D| f2+P f3-C f4)/2. Rationalization of the derivative of the major-tip potential gives v=sqrt(e)(1-q^2)(1+q^2)/(2 Vinv); hence v>0 for q<1. Also S=sqrt((1-q^2)^2+4q^2/e)/(1+q^2), and g=v/S. The signed plus branch q>=p of L is therefore Vinv (Q f1-D f2+P f3-C f4)/(1-q^2). At q=0 or p=0, J=0; at q=1, J=v=0. We do not divide by zero at q=1.

Define d1(x,y)=(x+sqrt(xy)+y)/(x sqrt(x) y sqrt(y)(sqrt(x)+sqrt(y))), so f(x)-f(y)=(y-x)d1(x,y). Factoring the target-endpoint identity B4-B1=B3-B2=(1-e)(1-q^2)(1-p^2) first yields
```
Braw=(Q f1-D f2+P f3-C f4)/(1-q^2)
    = (-(1-p) f4+(1+p) f3)/(1+q)
      +(1-e)(1-p^2)(Q d1(B1,B4)-D d1(B2,B3)).
```
This is A90's target normalization. The **new source normalization** follows from B2-B1=B3-B4=Delta=4qp(1-e):
```
Braw=p Bnorm,
Bnorm=(f3+f4-4q(1-e)d1(B4,B3))/(1+q)
 +(1-e)(1-p^2)(d1(B1,B4)+d1(B2,B3)+4q^2(1-e) d2shift).
```
Here d2shift=(d1(B1,B4)-d1(B2,B3))/Delta, continuously defined at Delta=0. The checker uses the following radical expression, never a small-Delta subtraction. Put u=sqrt(B1), v=sqrt(B4), U=sqrt(B2), V=sqrt(B3), a_i=u^(-i), A_i=U^(-i), b_i=v^(-i), B_i'=V^(-i). Define D_a1=a1 A1/(u+U), D_a2=D_a1(a1+A1), D_a3=D_a1(a1^2+a1 A1+A1^2), and D_b analogously. These satisfy Delta D_ai=a_i-A_i. Writing d1(B1,B4)=(sum_{i=1}^3 a_i b_{4-i})/(u+v), telescope product and reciprocal differences to obtain
```
d2shift = sum_i(D_ai b_{4-i}+A_i D_b(4-i))/(u+v)
 + sum_i A_i B'_{4-i} * [1/(u+U)+1/(v+V)]/[(u+v)(U+V)].
```
All radicands remain positive on the required domain. This establishes Lplus=p Vinv Bnorm, including both target and source endpoints by continuation.

## 3. The second derivative trick at the minor axis

The signed plus branch admits an exact reciprocal reflection: Lplus(1/q,p)=Lplus(q,p). Under q->1/q the four linear quantities (C,D,P,Q) transform to (Q,P,D,C)/q, and the radicands to (B4,B3,B2,B1)/q^2. The raw numerator becomes -q^2 times its original value, and 1-q^2 becomes -(1-q^2)/q^2. Meanwhile Vinv becomes Vinv/q^4, directly by substituting into A,E,X,Y. Thus the reflection holds on a neighborhood of q=1, using the signed branch and its regular normalization. For p>0, the q derivative of Vinv Bnorm vanishes at q=1. It also vanishes for p=0 by continuity. A strictly negative second derivative throughout 15/16<=q<=1 therefore proves a strictly positive first derivative below 1 without a degenerating first-derivative margin.

On the opposite triangular branch q<=p, K is symmetric and only the source coordinate Jacobian is asymmetric. Consequently J(q,p)=J(p,q)(1+q^2)/(1+p^2) and
```
Lminus(q,p)=(1-p^2)/(1-q^2) * Aminus(q,p),
Aminus(q,p)=q Bnorm(p,q) Vinv(q).
```
The numerator of its derivative after removing the positive factor (1-p^2)/(1-q^2)^2 is (1-q^2) Aminus_q+2q Aminus. It is smooth through the degenerate corner q=p=1. The signed plus and minus expressions coincide at q=p because the original raw kernel is continuous there.

## 4. Validated continuum derivative proof

Source: [ellipse_ratio23.cpp](../sims/ellipse_ratio23.cpp), exact blob 80ca17b612c45a8fea41d86659850a41ea5c332b. Four modes test strictly positive lower bounds for:
0. (Vinv Bnorm)_q on q>=p, q<=15/16;
1. -(Vinv Bnorm)_qq on q>=p, q>=15/16;
2. (1-q^2) Aminus_q+2q Aminus on q<=p;
3. -g_q on the full angular interval.

The program uses closed interval AD through order two: coefficients are x, x', x''/2; multiplication is coefficient convolution and the second Taylor coefficient of x^alpha is alpha x^(alpha-1)x''/2+alpha(alpha-1)x^(alpha-2)(x')^2/2. Every elementary binary64 operation is outward enclosed by adjacent representable numbers, with the wider symmetric 2^(-900) interval around zero to avoid subnormal dependence. Square root uses the correctly rounded IEEE operation. Division through zero, negative square-root arguments, overflow, or empty intersections cause subdivision rather than acceptance. The platform is IEEE 754 binary64, FE_TONEAREST, FLT_EVAL_METHOD=0, x86-64; no fast-math or contraction of operations is used. Intersections with independently algebraically equivalent expressions are used only where their denominators stay separated from zero. Boxes are split at interior representable midpoints; no box is excluded unless disjoint from the indicated triangle. A strict positive lower bound is the only acceptance test. Depth and box limits fail closed. Thus the finite recursion exhausts the closed parameter/spatial domains and is not sampling.

Reproduction:
```sh
g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math -frounding-math sims/ellipse_ratio23.cpp -o /tmp/ellipse_ratio23
python3 - <<'PY'
import subprocess
from concurrent.futures import ThreadPoolExecutor
def one(i):
    subprocess.run(['/tmp/ellipse_ratio23', (i/64).hex(), ((i+1)/64).hex(), '-1', (15/16).hex(), '50000000'], check=True)
with ThreadPoolExecutor(4) as p:
    list(p.map(one, range(166,192)))
PY
```
**Local full replay PASS: 26/26 aspect slabs i=166,...,191, all four modes.** 189,973,891 tested boxes, 94,981,383 accepted boxes, 11,229 disjoint excluded boxes, maximum depth 29. Minimum accepted lower endpoints by mode were 7.5690479661716368e-8, 1.4138691994958204e-6, 4.091025390096092e-5, and 0.00397858158554349, respectively (diagnostic decimal renderings, strict acceptance made on interval endpoints). These slabs cover exactly [166/64,192/64]. No numerical candidate obstacle solution enters this proof.

The [Lean algebra file](../sims/EllipseKernelShape23.lean), exact blob e2563cd966898706712abd0254ac684566f5101f, was locally kernel-checked on Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): sixteen declarations PASS with only propext, Classical.choice and Quot.sound. These are the exact scalar polynomial/divided-difference/reciprocal-reflection and quotient-derivative sign implications. The handwritten real analysis and interval execution are not claimed to be formalized in Lean.

## 5. Consequence for the fixed point, without solving it numerically

For any continuous nonnegative F not identically zero, define R(q)=1-int L(q,p)F(p)dp. The pointwise derivative sign gives R'(q)<0 for 0<=q<1, since F is positive on an interior set of positive measure. Differentiate under the integral locally away from the minor endpoint; the continuous kernel has bounded one-sided target derivatives there, with at most a diagonal kink on a source null set. The positive forcing g strictly decreases; the fixed point is exactly F=g R_+ for q<1. At q=0, F(0)=g(0)=1/2, because J(0,p)=0. Thus the actual fixed point is nonzero and nonincreasing, strictly decreasing wherever positive, and if R=0 at an interior cutoff, its one-sided derivative is g R'<0. Continuity and g(1)=0 give F(1)=0. There are no endpoint atoms and the measure reconstructed from -F'/2 in angular coordinates is the optimizer by section 1. If its support were full for a>a_*, first variation would make its distance potential constant on the full ellipse, hence by strict negative definiteness it would also be the signed optimizer. This contradicts the independently accepted strict signed/probability energy gap above a_*. So its positive prefix has an interior cutoff. The one-sided density is continuous and strictly positive through the tip and up to the edge from within. This proves the claimed support bridge.

## 6. Status and next step

This is a new, independently derived pointwise theorem and alternative proof of the critical support bridge, not an independent end-to-end vote on the A84 large-aspect certificate. It complements the sharp threshold expansion and conditional fixed-chart LR bridge review in the same dossier. The scaled chart has separately passed a preliminary pointwise derivative certificate on [0,17/8]^2 and 0<=e<=114/1024; a proposal-free antitone node and compactified exterior proof for that chart is being developed. The present angular theorem stands on its own. No new original count or full Lean real-analysis proof is asserted.
