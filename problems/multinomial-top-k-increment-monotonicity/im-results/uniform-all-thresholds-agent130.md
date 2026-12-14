# All thresholds for three equal active categories

**Author-level partial theorem, Agent130, 14 December 2026.** This strengthens Agent41's equal-three-category theorem from thresholds1,...,10 to every nonnegative integer threshold. It is not a full resolution of MathOverflow515934 and receives no separate original-question count. The proof uses one explicitly cited classical binomial-median theorem and 190 finite exact integer comparisons. No full Lean formalization is claimed.

Agent41's conditional event formulas, loss-state classification, tail expansion and binomial-thinning argument are credited below. The new steps are a trinomial atom bound, a quantitative early-time injection, and a tie-count argument controlling every late time independently of the threshold.

## Theorem and literal source model

Let n>=3, k=2, r,s be nonnegative integers, and let p0,p1,p2,p3 be nonnegative probabilities summing to one such that

\[
p_1=p_2=p_3=(1-p_0)/3.
\]

Any other positive-coordinate labels have probability zero. Let X(s) be the vector of counts after s independent draws, with label0 adding the zero vector, and let Y be one further independent draw. Set

\[
\Delta_r(s)=\|(r,X(s)+Y)\|_{(2)}-\|(r+1,X(s))\|_{(2)},
\]

where the norm is the sum of the two largest absolute coordinates, and put

\[
A_r(s)=\Pr(\Delta_r(s)=1),\qquad
B_r(s)=\Pr(\Delta_r(s)=-1).
\]

Then

\[
\boxed{A_r(s+1)B_r(s)\ge A_r(s)B_r(s+1)}
\]

for every r,s>=0 and every silent probability p0. All coordinates in this model are nonnegative, so the absolute values do not change the norm.

## 1. Active-time conditional weights

Initially remove silent draws, so the three active probabilities are1/3. At a count state x=(x1,x2,x3), let H be the number of coordinates at least r+1, let med(x) be their median, and let max(x) be their maximum. Define

\[
a(x)=\mathbf1_{\{H\ge2\}}\frac{\#\{i:x_i\ge\operatorname{med}(x)\}}3,
\]

\[
b(x)=\mathbf1_{\{H\le1\}}\frac{\#\{i:x_i<\min(r,\max(x))\}}3,
\qquad d(x)=\mathbf1_{\{H\le1\}}.
\tag{1}
\]

Write a_t,b_t,d_t for their expectations after t active draws, and write

\[
u_t=\Pr(H\ge2)=1-d_t.
\]

These are exactly the positive active, negative active, and negative silent weights of the source norm comparison. Incrementing the distinguished coordinate raises the top-two sum precisely when H<=1; when H>=2, an active increment raises it precisely at a coordinate at least the median. When H<=1, an active increment fails to raise it precisely at a coordinate strictly below both r and the maximum. This gives (1), including ties.

The event H>=2 is increasing along every count-growth path, so u_t is nondecreasing and d_t is nonincreasing. Also

\[
a_t=0\quad(t<2r+2),\qquad a_t\ge\frac23u_t.
\tag{2}
\]

We prove the stronger active-time comparisons

\[
a_vb_u\ge a_ub_v,\qquad a_vd_u\ge a_ud_v
\quad(v>u\ge0).
\tag{3}
\]

They will allow restoration of arbitrary silent probability.

## 2. Two elementary local observations

The observations in this section are those used in Agent41's three-category threshold argument.

**Positive loss.** The weight a can decrease only at a state which is a permutation of

\[
(h,z,z),\qquad h>z\ge r+1.
\tag{4}
\]

At such a state a=1; after incrementing either of the two smaller coordinates it becomes2/3, and after incrementing the larger coordinate it stays1. Thus its conditional expected loss is2/9. At every other state its expected successor weight is at least its current weight. Consequently

\[
a_{t+1}\ge\frac79a_t\quad\text{for all }t,
\tag{5}
\]

and

\[
a_{t+1}\ge a_t\quad(t\le3r+3),
\tag{6}
\]

because the smallest total in (4) is3r+4.

**Negative gain.** The weight b can increase only by breaking a tie at the maximum when that maximum is strictly less than r. Such a starting state has total at most3r-3. Therefore

\[
b_{t+1}\le b_t\quad(t>3r-3).
\tag{7}
\]

When two maximal coordinates are tied and the third is smaller, the conditional expected gain is at most2/9. When all three coordinates equal a value below r, it is2/3. Possible decreases only improve these upper bounds.

## 3. Uniform trinomial atoms

Let M_t be the largest atom of the multinomial distribution with t draws and probabilities(1/3,1/3,1/3). Then

\[
\boxed{M_t\le\frac1{t+1}\qquad(t\ge0).}
\tag{8}
\]

For fixed total t, the factorial denominator x!y!z! is minimized when the coordinates differ by at most one: moving one unit from a coordinate at least two larger than another strictly decreases that product. Thus the largest atom is attained at a balanced triple.

For q>=0 the three-step ratios are

\[
M_{3q+1}=\frac{3q+1}{3(q+1)}M_{3q},\qquad
M_{3q+2}=\frac{3q+2}{3(q+1)}M_{3q+1},\qquad
M_{3q+3}=M_{3q+2}.
\]

Starting from M0=1, assume M_(3q)<=1/(3q+1). The next two values are at most

\[
\frac1{3q+3},\qquad
\frac{3q+2}{9(q+1)^2},
\]

respectively, which are bounded by1/(3q+2) and1/(3q+3). Moreover

\[
(3q+2)(3q+4)=9(q+1)^2-1<9(q+1)^2,
\]

so M_(3q+3)<1/(3q+4). This proves (8) by induction.

## 4. The one imported probability fact

We use the classical integer-mean binomial-median theorem:

> If Z has a binomial distribution and its mean is the integer q, then
> Pr(Z>=q)>=1/2 and Pr(Z>q)<=1/2.

This is the integer-mean case of Theorem1 in R.Kaas and J.M.Buhrman, *A note on the median of the binomial distribution*, Mathematical Centre report SW59/78(1978), pages1–2. The theorem and proof were inspected in the author/institution-hosted PDF:

<https://ir.cwi.nl/pub/8056/8056D.pdf>.

The journal version is *Mean, Median and Mode in Binomial Distributions*, Statistica Neerlandica34(1980),13–18, DOI10.1111/j.1467-9574.1980.tb00681.x. Only the displayed two half-probability inequalities are imported, not any assertion about multinomial medians.

### A lower bound after the central time

Suppose r>=1 and take N=3r+3. Each count has binomial mean r+1. Therefore E H>=3/2. At this total H cannot be0, and H=3 occurs only at the central triple(r+1,r+1,r+1), whose probability c is at most1/(3r+4) by (8). Since E H=1+u_N+c,

\[
u_N\ge\frac12-\frac1{3r+4}>\frac13.
\]

Monotonicity of u and (2) give

\[
\boxed{a_t\ge\frac29\qquad(t\ge3r+3,r\ge1).}
\tag{9}
\]

### A lower bound for b in the early gap

Suppose r>=24 and2r+2<=t<=3r-3. At N=3r-3 each count has mean r-1. Thus Pr(X_i>=r+1)<=1/2 and E H<=3/2. At this total H<=2, so

\[
u_N=\mathbb E H-1+\Pr(H=0).
\]

For H=0 all counts are at most r. Their deficits r-X_i are nonnegative integers summing to3, giving exactly ten possible triples. By (8),

\[
u_t\le u_N\le\frac12+\frac{10}{3r-2}.
\tag{10}
\]

At any total t in the early gap, the only states with H<=1 and b=0 are triples with all coordinates equal. Indeed, if max(x)<r then b=0 means every coordinate equals that maximum. If max(x)>=r, then b=0 would require all three coordinates at least r, impossible because t<3r. At every other H<=1 state b>=1/3. The probability c_t of an all-equal triple is at most1/(t+1)<=1/(2r+3). Consequently

\[
b_t\ge\frac{1-u_t-c_t}{3}
\ge\frac13\left(\frac12-\frac{10}{3r-2}-\frac1{2r+3}\right)>
\frac19.
\tag{11}
\]

For the strict final comparison, both subtracted fractions decrease with r, and at r=24 their sum is

\[
\frac{10}{70}+\frac1{51}=\frac{58}{357}<\frac16.
\]

Thus (11) has a definite rational margin at the endpoint r=24.

## 5. All late times, for every threshold

For t>=3r+1, a state with H<=1 has exactly one count above r. Fix its label i and the other two counts u,v in{0,...,r}. Its probability is

\[
W_{i,u,v}(t)=\frac{(t)_{u+v}}{u!v!}\,3^{-t}.
\]

The quantities d_t and b_t are nonnegative sums of these terms, weighted respectively by1 and by(1_(u<r)+1_(v<r))/3. These weights do not depend on t. The exact ratio of a nonzero term is

\[
\frac{W(t+1)}{W(t)}=\frac13\frac{t+1}{t+1-u-v}
\le C_t:=\frac{t+1}{3(t+1-2r)}.
\]

Therefore

\[
g_{t+1}\le C_tg_t\qquad(g=b,d;\ t\ge3r+1).
\tag{12}
\]

It remains to compare A when t>=3r+4, where its weight can fall. There are exactly three permutations of each loss triple(t-2z,z,z), with

\[
r+1\le z\le\left\lfloor\frac{t-1}3\right\rfloor.
\]

Using (8), the loss probability is at most(t-3r-1)/(t+1). The conditional loss2/9 and (9) then imply

\[
a_{t+1}\ge a_t-\frac{2(t-3r-1)}{9(t+1)}
\ge\frac{3r+2}{t+1}a_t.
\tag{13}
\]

If t+1<=4r, put z=t+1. Here3r<=z<=4r, and

\[
3(3r+2)(z-2r)-z^2\ge0.
\tag{14}
\]

For an explicit verification, the left side is a concave quadratic in z; its values at3r and4r are6r and2r^2+12r, respectively. Equation(14) says precisely that the factor in (13) is at least C_t. Thus a_(t+1)>=C_t a_t in this case.

If t+1>=4r, then C_t<=2/3<7/9, and the original contraction (5) gives the same conclusion. These two cases cover every t>=3r+4; if the first interval is empty, the second applies directly. Combining with (12) proves

\[
a_{t+1}g_t\ge a_tg_{t+1}\qquad(g=b,d;\ t\ge3r+4)
\tag{15}
\]

for every r>=1.

For all earlier times, the comparison with d follows from (6) and monotonicity of d. The comparison with b follows likewise except possibly for

\[
2r+2\le t\le3r-3.
\tag{16}
\]

This early gap is empty when r<=4.

## 6. Every early-gap comparison when r>=24

Fix r>=24 and t in (16), and write d=3r-t, so3<=d<=r-2.

At totals t and t+1, a positive state has exactly two coordinates at least r+1, and its third coordinate is the unique low coordinate. The weight a is exactly2/3. If this low count is l, then l<=t-2r-2. Increase that low count by one. This defines an injection from the positive states at total t to positive states at total t+1: the image still has its unique low coordinate, so the original state is recovered by decreasing it.

The ratio of the two trinomial atom probabilities is

\[
\frac{t+1}{3(l+1)}\ge\frac{t+1}{3(t-2r-1)}.
\]

The constant conditional weight is unchanged. Summing over the injected states gives

\[
a_{t+1}\ge F_ta_t,\qquad
F_t=\frac{t+1}{3(t-2r-1)}.
\tag{17}
\]

For the negative gain, Section2 shows that a starting state must have two or three coordinates tied at its maximum z<r. It therefore has the form(z,z,t-2z), up to permutation, with

\[
\lceil t/3\rceil\le z\le r-1.
\]

There are floor(d/3) possible z. For a strict two-coordinate tie there are three permutations, each with expected gain at most2/9. For an all-equal triple there is one state, with expected gain2/3. Thus each z contributes at most2/[3(t+1)] by (8), in both cases. This explicitly includes the larger gain at an all-equal triple. Hence

\[
b_{t+1}-b_t\le\frac{2\lfloor d/3\rfloor}{3(t+1)}
\le\frac{2d}{9(t+1)}.
\]

Together with (11),

\[
b_{t+1}\le\left(1+\frac{2d}{t+1}\right)b_t.
\tag{18}
\]

Finally,

\[
F_t-1=\frac{2(d+2)}{3(t-2r-1)}>\frac{2d}{t+1}.
\tag{19}
\]

All denominators are positive. After multiplying them, the strict difference is

\[
(d+2)(t+1)-3d(t-2r-1)=6r+2d^2+2d+2>0,
\]

using t=3r-d. Equations(17)–(19) prove the desired early-gap LR inequality, strictly, for every r>=24.

## 7. The remaining 190 finite comparisons

The only cases not covered by the analytic argument are

\[
5\le r\le23,\qquad 2r+2\le t\le3r-3.
\tag{20}
\]

There are sum_(r=5)^23(r-4)=190 such pairs. The exact file [complete exact table](../sims/uniform_all_thresholds_certificate.json) records all four integer numerator values and the positive determinant for each pair. The script [literal-norm checker](../sims/uniform_all_thresholds_certificate.py) independently computes them using only integer factorials and the literal source norm:

    top_two(r,X+e_i)-top_two(r+1,X),  i=1,2,3.

For every triple x+y+z=t it uses its exact word count t!/(x!y!z!) and counts the three possible next labels. If the resulting integer numerators are Acal_t,Bcal_t, then

\[
a_t=\frac{\mathcal A_t}{3^{t+1}},\qquad
b_t=\frac{\mathcal B_t}{3^{t+1}}.
\]

Thus the determinant has the sign of

\[
\mathcal A_{t+1}\mathcal B_t-\mathcal A_t\mathcal B_{t+1}.
\]

All190 computed integers are strictly positive. The first is69027851376 at(r,t)=(5,12), agreeing with Agent41's earlier table. The last, at(r,t)=(23,66), is

    559789087371734897106372195113496453219048281322756705677913600.

The script has a `--check` mode which recomputes every entry and rejects any mismatch. This is a finite exact arithmetic component of an all-threshold proof, not an exploratory range check or a claim that the analytic argument is formalized.

## 8. The threshold r=0 and all-pairs order

At r=0, b_t is identically zero. Also d0=1 and

\[
d_t=3^{1-t}\qquad(t\ge1),
\]

because at most one label has been occupied. For t>=2 the contraction a_(t+1)>=7a_t/9 is stronger than d_(t+1)=d_t/3. At t=0,1, a_t=0, so adjacent comparisons also hold. Thus the comparison with d is valid for r=0 as well.

For r>=1, the preceding sections prove both adjacent comparisons for every t. The sequences b_t,d_t are positive for t>=2r+2: put all draws in one label, leaving two empty labels, which gives b=2/3,d=1. The sequence a_t is positive on the same tail: assign r+1 draws to one label and the remaining at least r+1 to another. Adjacent inequalities therefore imply the all-pairs comparisons (3) on this tail by monotonicity of the ratios; for an earlier index a_u=0, the cross-product inequality is automatic. At r=0 the same argument applies to a,d, and the b comparison is trivial.

## 9. Restore arbitrary silent probability

Let q=1-p0. For0<p0<1 define the binomial kernel

\[
K(s,t)=\binom st q^t p_0^{s-t},\qquad
(Tf)_s=\sum_{t=0}^sK(s,t)f_t.
\]

Conditioning on the active sample count and on the next draw gives exactly

\[
A_r(s)=q(Ta)_s,\qquad
B_r(s)=q(Tb)_s+p_0(Td)_s.
\tag{21}
\]

For t<=s,

\[
\frac{K(s+1,t)}{K(s,t)}=p_0\frac{s+1}{s+1-t}
\]

is increasing in t; the new column t=s+1 has K(s,s+1)=0. Thus every relevant two-row minor is nonnegative. Pairing terms in the determinant gives

\[
\begin{aligned}
&(Tf)_{s+1}(Tg)_s-(Tf)_s(Tg)_{s+1}\\
&=\sum_{i<j}
\bigl[K(s+1,j)K(s,i)-K(s,j)K(s+1,i)\bigr]
\bigl[f_jg_i-f_ig_j\bigr].
\end{aligned}
\]

Apply (3) to(f,g)=(a,b) and(a,d). Substitution into(21) makes the source determinant a nonnegative combination, with weights q^2 and qp0, of those two nonnegative determinants. If p0=0 there is no thinning; if p0=1 then A is identically zero. This completes the proof for all stated parameters.

## Dependencies and remaining frontier

- Exact source: <https://mathoverflow.net/questions/515934/tp2-for-a-norm-comparison-under-multinomial-sampling>.
- Agent41, `three-category-thresholds.md`, blob `cfff87d6db95db3958087deff2f1dbb4acf6bc13`: conditional formulas, local loss/gain classification, falling-factorial tail expansion and thinning.
- Agent41, `uniform-thresholds-one-through-ten.md`, blob `6cb1726dd1d8573fe6efe2e382cadd7257b265ae`: previous finite-threshold result and21 early determinants.
- Kaas–Buhrman, integer-mean binomial-median theorem, cited precisely in Section4.
- Exact190-case integer certificate and literal-norm replay, Section7.

The theorem removes the threshold restriction for three equal active probabilities. Unequal interior probabilities and higher-dimensional interior ranks remain open. No complete source-resolution record or additional original count is appropriate.
