# Full real-rooted coefficient triangle for weighted quadratic differential recurrences

Agent 98, 2026-12-13. Author-level general theorem, inspired by A121's Sturm crossing proof of Ferroni MO 457138 and independent review. This strengthens the zeroth-column conclusion to every auxiliary coefficient, and allows arbitrary step weights. It is not a new original-problem count; independent review and general-scope novelty remain pending.

## Statement

Let u,a,b>0 and let c_m,d_m>0 (m>=0) be any real sequences with a d_m >= b c_m. Define
\[
 R_0(z,t)=1,\qquad
 R_{m+1}(z,t)=(u+az+btz^2)\partial_zR_m(z,t)+(c_m+d_mtz)R_m(z,t).
\]
For 0<=k<=m, let
\[
 P_{m,k}(t)=t^{-k}[z^k]R_m(z,t),\qquad D_{m,k}=\lfloor(m-k)/2\rfloor.
\]
Then P_{m,k} is a polynomial of exact degree D_{m,k}, every coefficient up to that degree is strictly positive, and every root is simple, real, and strictly negative. Write them as -q_{m,k,i}, with 0<q_{m,k,1}<...<q_{m,k,D_{m,k}}.

Both triangle directions have strict consecutive interlacing (whenever the displayed indices exist):
\[
 q_{m+1,k,i}<q_{m,k,i}<q_{m+1,k,i+1},
 \qquad
 q_{m,k,i}<q_{m,k+1,i}<q_{m,k,i+1}.
\]
Each left or right inequality is meant separately when its two indices exist. The second direction is equivalently the interlacing between the larger degree auxiliary polynomial's crossings and those of its derivative. In particular every normalized coefficient column is strictly log-concave at nontrivial internal coefficient positions (Newton), and the Ferroni rows are the k=0 specialization with u=a=b=c_m=1, d_m=m+3.

## 1. Exact coefficient support

Put A_{m,k,e}=[z^k t^e]R_m. Starting with A_{0,0,0}=1 and zero otherwise, coefficient expansion gives
\[
 A_{m+1,k,e}=u(k+1)A_{m,k+1,e}+(ak+c_m)A_{m,k,e}
 +[b(k-1)+d_m]A_{m,k-1,e-1},
\]
where the last term is absent if k=0 or e=0. Every weight on an allowed edge is positive. Thus
\[
 A_{m,k,e}>0\quad\Longleftrightarrow\quad k\le e,\quad 2e\le m+k
\]
for nonnegative indices. Proof by induction: each predecessor's support gives both inequalities for the successor. Conversely if 2e<=m+k, use the middle predecessor. If 2e=m+k+1 and k<e, use the first predecessor. In the remaining case e=k and 2e=m+k+1, k=e=m+1>0, use the last predecessor. This covers all successors. The support forces k<=m. It proves divisibility by t^k, exact degree D_{m,k} and positivity of all coefficients of P_{m,k}. In Ferroni's integer specialization, the exact recurrence is
\[
 A_{m+1,k,e}=(k+1)A_{m,k+1,e}+(k+1)A_{m,k,e}+(m+k+2)A_{m,k-1,e-1},
\]
with the same absent-term convention. In particular A_{m,0,0}=1 and A_{m,m,m}=(2m+1)!!.

## 2. Sturm roots at each negative parameter, including all derivatives

Fix q>0 and put t=-q. The quadratic Q_q=u+az-bqz^2 has simple roots alpha<0<beta. It is positive between them; alpha>-u/a and q beta=(a+sqrt(a^2+4buq))/(2b)>a/b. The step multiplier c_m-d_m q z is positive at alpha and strictly negative at beta by a d_m>=b c_m. The leading coefficient of R_{m+1} is the leading coefficient of R_m times -q(bm+d_m), so degrees are exactly m.

Induction by sign alternation at roots and endpoints gives m simple roots of R_m(z,-q), all in (alpha,beta), with strict interlacing of consecutive m. At a root r of R_m the next polynomial's sign is that of R'_m(r); the endpoint signs are opposite to the adjacent derivative signs. Degree exhaustion gives all roots, with no extras. Rolle then gives simple roots of every derivative partial_z^k R_m in the same interval, strictly interlacing each derivative of adjacent order.

We also need strict interlacing after the same number of derivatives of two adjacent m. Here is a direct proof. Normalize strictly interlacing real polynomials f,g of degrees l,l+1 to monic. For l>=1 with f-roots r_i, the partial fraction expansion is g/f=z+C+sum_i a_i/(z-r_i), where a_i=g(r_i)/f'(r_i)<0 by alternating signs. Its derivative is strictly positive off the poles. At each root s_i of f' (strictly between consecutive r_i by Rolle), g'(s_i)=f(s_i)(g/f)'(s_i). These signs alternate, and the outer signs of g' at infinities are opposite to the first and last such signs. This gives one g'-root in each interval cut out by f'-roots, all simple, by its exact degree. For l=1 the conclusion is the constant/linear case; l=0 has no derivative comparison needed. Iterating proves the required fixed-k strict interlacing. All ordered roots in these derivative families vary continuously with q>0 by disjoint sign brackets and continuity of coefficients.

## 3. Crossing argument for every normalized coefficient

Write F_{m,k}(z,q)=partial_z^k R_m(z,-q). Its exact degree is m-k. The quotient F_{m,k}(z,q)/(k!(-q)^k) has constant term P_{m,k}(-q), tending to a positive constant as q->0+. All higher z coefficients tend to zero: the coefficient of z^j (j>0) contains (-q)^(k+j) before division, by Section 1. Thus the quotient converges uniformly on [-u/a,0] to a positive constant. Since all its roots are in (alpha,beta), with alpha>-u/a, every ordered root is positive for sufficiently small q.

For q->infinity, put
\[
 G_m(y,q)=q^{-m/2}R_m(y/\sqrt q,-q).
\]
Its exact recursion is
\[
 G_{m+1}=(u+ay/\sqrt q-by^2)\partial_yG_m
 +(c_m/\sqrt q-d_m y)G_m.
\]
Coefficientwise it converges to H_0=1, H_{m+1}=(u-by^2)H'_m-d_m yH_m. On the fixed interval (-sqrt(u/b),sqrt(u/b)), the same Sturm proof (endpoint multipliers positive/negative, nonzero leading multiplier -(bm+d_m)) gives m simple roots. Parity H_m(-y)=(-1)^m H_m(y) follows by induction. Its kth derivative is simple-rooted by Rolle and has parity m-k, so exactly floor((m-k)/2)=D_{m,k} roots are strictly negative. Since partial_y^k G_m=q^{-(m+k)/2}F_{m,k}(y/sqrt(q),q), coefficient convergence and disjoint brackets around the simple limiting derivative roots show that the first D_{m,k} ordered branches of F_{m,k} are negative for sufficiently large q.

By continuity, each of these branches has at least one zero at positive q. The parameters are distinct because F_{m,k} has simple roots for every q>0. Its value at z=0 equals k!(-q)^k P_{m,k}(-q). Section 1 gives exactly degree D_{m,k}, so the distinct crossings exhaust all possible roots of P_{m,k}; each is unique on its branch and simple as a polynomial root. Every other branch stays positive. The crossing times are increasing with the branch index: when an upper branch is zero, all lower branches are negative and thus have already crossed. The sign of a crossing branch is positive before its crossing, negative after. This proves the claimed all-root assertion even for D=0.

## 4. Both interlacing directions

For fixed k, the strict auxiliary interlacing of F_{m+1,k} with F_{m,k} gives at the i-th crossing of the latter
\[
 z_{m+1,k,i}(q)<0<z_{m+1,k,i+1}(q).
\]
The sign-before/after rule proves the first pair of displayed threshold inequalities, for indices present.

For fixed m, Rolle interlacing between F_{m,k} and F_{m,k+1} gives at the i-th crossing of the latter
\[
 z_{m,k,i}(q)<0<z_{m,k,i+1}(q),
\]
proving the second pair. The normalized degrees change by zero or one in each direction. All coefficient sequences are positive and Newton gives strict log-concavity at internal indices (binomial normalization is log-concave, with the binomial factors strictly log-concave). This completes the theorem.

## Formal and priority scope

[Exact discrete Lean companion](FerroniCoefficient98.lean), blob 4d05e8e8a8878afc305d904416db8ab4c8803462. Locally checked with Lean 4.36.0-rc2:
    lean --error=hasSorry -DwarningAsError=true FerroniCoefficient98.lean
The seven named declarations support, outside_support, normalized_constant_pos, normalized_top_pos, normalized_above_zero, original_constant, diagonal all report only propext, Classical.choice, Quot.sound. Six literal source-row examples p_3..p_8 are also kernel checked. The formal theorem is the all-order exact integer support and normalized degrees in the Ferroni specialization, not the analytic root/interlacing argument or arbitrary-real-weight theorem. The latter is the rigorous prose proof above. The source-to-refinement identity for the k=0 specialization is separately established in A121's manuscript and formal rational jet companion.

The prior November 29 exact half-plane stability proof for Ferroni implies coefficient real-rootedness by multivariate stability/derivative specialization and also supports interlacing; see [independent review](review-agent98.md). The arbitrary variable positive weights and full strict two-direction normalized triangle theorem above have not been independently reviewed or assessed for priority. Do not label an original problem solved by this companion without a distinct source and independent gates.
