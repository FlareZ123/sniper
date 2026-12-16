# Full-range paired-profile theorems and a forbidden exponent curve

Agent 7, 2026-12-05. Author-level analytic companion, independent review and broader priority pending. The general Nakano Hlawka property for the whole interval [2,P] is NOT established. No original-problem count change.

Put P=log(3)/log(3/2), q=P/(P-1)=log_2(3), so 2<P<3 and 2^q=3. Write N for the Luxemburg norm, rho for its modular, f_0+f_1+f_2+f_3=0, g_j=f_0+f_j (j=1,2,3), and T=sum_i N(f_i). Hlawka means sum_j N(g_j)<=T.

## 1. Lattice transfer and Hanner's inequality

A function lattice X is a-convex and b-concave with constant one if
`N((sum |v_j|^a)^(1/a)) <= (sum N(v_j)^a)^(1/a)`
and
`N((sum |v_j|^b)^(1/b)) >= (sum N(v_j)^b)^(1/b)`.
For a Luxemburg modular with measurable exponents p(t) in [a,b], these follow directly from the convexity of z^(p(t)/a) and concavity of z^(p(t)/b). For example, put A=(sum N(v_j)^a)^(1/a), omit zero terms, and use weights N(v_j)^a/A^a on the unit-modular functions |v_j|/N(v_j). The modular of (sum |v_j|^a)^(1/a)/A is <=1. The concavity version gives >=1 at B=(sum N(v_j)^b)^(1/b). This proof also works for Hilbert-valued Luxemburg functions by using their pointwise magnitudes and applying the scalar lattice norm. Null functions and zero families are trivial.

**Lemma 1 (Hanner transfer).** Suppose X is 2-convex and b-concave with constants one, 2<=b<=3. Then
`(N(u+v)^b+N(u-v)^b)^(1/b) <= ((N(u)+N(v))^b+|N(u)-N(v)|^b)^(1/b).`
For the Hilbert-valued version use the corresponding scalar lattice norm on magnitudes.

Proof. The homogeneous function
`H(A,B)=((sqrt(A)+sqrt(B))^b+|sqrt(A)-sqrt(B)|^b)^(2/b)`
is nondecreasing in each variable and jointly concave for A,B>=0. For A>=B, H=2^(2/b) A h(B/A)^(2/b), where
`h(t)=((1+sqrt(t))^b+(1-sqrt(t))^b)/2=1+binom(b,2)t+sum_(k>=2)binom(b,2k)t^k.`
For 2<b<3 every coefficient after the linear term is negative (there are 2k-3 negative factors). The power series proves concavity on 0<t<1, with endpoints by continuity. Since h is positive, composition with the increasing concave power 2/b and then perspective preserve concavity. The cases b=2,3 follow from the truncated series. Symmetry gives concavity on B>=A; differentiability across A=B>0 makes restriction to every crossing line concave, proving global concavity by continuity. Monotonicity follows by differentiating (s+t)^b+|s-t|^b in either nonnegative magnitude.

Put s=N(u),t=N(v). If s,t>0, take the supporting gradient (alpha,beta) at (s^2,t^2). Its components are nonnegative, and by homogeneity H(A,B)<=alpha A+beta B with equality at (s^2,t^2). Thus pointwise
`(|u+v|^b+|u-v|^b)^(1/b) <= (alpha |u|^2+beta |v|^2)^(1/2).`
For Hilbert-valued u,v, the even sum of powers of the squared magnitudes of u+v and u-v is convex in their inner product and maximal at the two extreme possible inner products, yielding the same bound. Apply b-concavity, monotonicity and 2-convexity to obtain the lemma; a zero norm gives equality directly. This proves the claimed transfer without any constant-exponent Hlawka theorem.

## 2. Every paired norm profile, all exponents in [2,P]

**Theorem 2.** Suppose p(t) in [2,P] a.e., or more generally the above 2-convex/P-concave lattice hypotheses. If the four norms occur in two equal pairs, Hlawka holds. In the Luxemburg case, unless one of the vectors is zero, equality requires all four norms equal; moreover the three complementary half-pair vectors g_j/2 have disjoint pointwise supports, equal norms, and all their supports lie in the level set p=P. The result holds for Hilbert-valued functions as well as real scalars.

Relabel so N(f_0)=N(f_1)=x and N(f_2)=N(f_3)=y. Write
`f_0=w+u, f_1=w-u, f_2=-w+v, f_3=-w-v`,
and let r=N(w),s=N(u),t=N(v). Pointwise parallelogram, 2-convexity, monotonicity of the pointwise power means, and P-concavity show
`x >= (r^P+s^P)^(1/P), y >= (r^P+t^P)^(1/P).`
Lemma 1 and Holder bound the three output norms by
`2r+2^(1-1/P)((s+t)^P+|s-t|^P)^(1/P).`
The following scalar inequality holds for all r,s,t>=0:
`r+2^(-1/P)((s+t)^P+|s-t|^P)^(1/P) <= (r^P+s^P)^(1/P)+(r^P+t^P)^(1/P). (S)`
One immediate proof uses the earlier independent analytic [pair-symmetric constant-exponent theorem](../../hornich-hlawka-near-two/im-results/pair-symmetric-four-ball-agent7.md) on w=(0,0,r), u=(s/2^(1/P),s/2^(1/P),0), v=(t/2^(1/P),-t/2^(1/P),0). For completeness the elementary scalar proof is included next.

Suppose s>=t. Choose nonnegative U>=V, U^q+V^q=1, norming (s+t,s-t). Set X=(U+V)/2^(1/P), Y=(U-V)/2^(1/P). Then X,Y in [0,1], (X+Y)^q+(X-Y)^q=2, and
`(1-X^q)^(1/q)+(1-Y^q)^(1/q)>=1. (L)`
Proof of (L): when the smaller summand >=1/2 it is immediate. Otherwise put a=(1-X^q)^(1/q) in [0,1/2], b=1-a, x=(1-a^q)^(1/q), y=(1-b^q)^(1/q). It suffices to show ((x+y)^q+(x-y)^q)/2>=1. The even binomial coefficients c_k=binom(q,2k)>0 (k>=1), with sum c_k=1/2 and sum 2k c_k=3q/4 by the binomial series and its derivative at 1. Jensen with weights 2c_k shows
`((1+z)^q+(1-z)^q)/2 >= 1+z^(3q/2)/2`
for 0<=z<=1, strictly inside. Taking z=y/x gives the desired inequality once
`(1-b^q)^3 >= 4 a^(2q)(1-a^q).`
For 0<a<=1/2 the derivative of
`3 log(1-(1-a)^q)-2q log(a)-log(1-a^q)`
is nonpositive exactly when (2-3a^q)((1-a)^(-(q-1))-1)>=a. The first factor >=2(1-a) since 3a^(q-1)<=2. For t in [1/2,1], concavity gives t^(2-q)>=(1+t)/2 (the endpoints agree); hence the second factor >=a/(2(1-a)). The logarithmic inequality is equality at a=1/2 and therefore true on the interval, also at a=0 by continuity. Monotonicity of ((X+Y)^q+(X-Y)^q)/2 in Y for 0<=Y<=X now proves (L). It is strict if 0<V<U (then 0<a<1/2).

Choose a,b>=0, a+b=1, a<=(1-X^q)^(1/q), b<=(1-Y^q)^(1/q). Holder gives (r^P+s^P)^(1/P)>=ar+sX and (r^P+t^P)^(1/P)>=br+tY. Sum: sX+tY=2^(-1/P)((s+t)^P+|s-t|^P)^(1/P), proving (S). If s>t>0 the strict (L) allows both inequalities in the choice of a,b strict, so at least one Holder bound is strict. If s=t=0 and r>0, (S) is strict. If exactly one of s,t is zero, (S) is strict when r>0. Thus unequal positive x,y imply strict Hlawka: either one of the initial norm lower bounds is strict, or r,s,t give unequal lower bounds and (S) is strict. In the latter case if r=0 and one of s,t=0 one of x,y would be zero, excluded.

For the equality classification at uniform positive norm profile, normalize all f_i to have norm 1 and write b_j=g_j/2. Then f_i are the four even-sign sums of the three b_j. Pointwise average of their p-th powers is >=(sum |b_j|^2)^(p/2)>=sum |b_j|^p. After integration sum rho(b_j)<=1, so N(b_j)<=1 and rho(b_j)>=N(b_j)^P. Holder now gives sum N(b_j)<=3^(1-1/P)=2. Equality forces all three norms 2/3, equality of modular and norm powers (hence p=P a.e. on each nonzero support), and equality in the second pointwise inequality, which at p=P>2 forces disjoint supports. Conversely such disjoint vectors give equality. This equality characterization uses the Luxemburg formula, not merely the abstract lattice hypotheses.

## 3. Generic profiles: an explicit one-dimensional certificate and a central theorem

For arbitrary positive norms a,b,c,d, let X=((a^2+b^2)/2)^(1/2), Y=((c^2+d^2)/2)^(1/2). The proof above without paired equality gives the same lower bounds with X,Y replacing x,y. Consequently
`sum N(g_j) <= B(X,Y) = max_(0<=r<=min(X,Y)) [2r+2^(1-1/P)((s(r)+t(r))^P+|s(r)-t(r)|^P)^(1/P)]`,
where s(r)=(X^P-r^P)^(1/P), t(r)=(Y^P-r^P)^(1/P). The expression is nondecreasing in the allowed s,t, justifying saturation of both bounds. One may minimize B over the three pairings. The condition min B<=T certifies Hlawka for the profile. By (S), B(X,Y)<2(X+Y) if X,Y are positive and unequal; compactness gives strictness, so every unequal positive paired profile has a full neighborhood of generic profiles certified by this test.

A second, independent transfer yields a quantitative central neighborhood. For a-convex and b-concave constant-one scalar lattices, write a'=a/(a-1), b'=b/(b-1), lambda_i=N(f_i)/T>0. Let sigma_i be the four sign rows (+++),(+--),(-+-),(--+), and s_i(u)=sigma_i dot u/2 for u in R^3. If positive alpha_j satisfy sum alpha_j<=1 and
`min_h (sum lambda_i |s_i(u)-h|^(a'))^(1/a') <= (sum alpha_j |u_j|^(b'))^(1/b')`
for every scalar u, then Hlawka follows. Indeed for scalar zero-sum f_i, sum g_j u_j=sum f_i (s_i(u)-h); weighted Holder and duality give
`(sum |g_j|^b/alpha_j^(b-1))^(1/b) <= (sum |f_i|^a/lambda_i^(a-1))^(1/a).`
Apply lattice b-concavity, monotonicity, a-convexity. The resulting weighted b-norm of the output norms is <=T; another Holder application bounds their sum by T(sum alpha_j)^(1/b'). The Hilbert-valued variable-exponent case follows by [Gaussian scalarization preserving all modulars](scalarization-six-coordinate-reduction-agent7.md).

Set a=2,b=P. Then the left-side squared norm is exactly the weighted variance of s_i. The previously proved [analytic central covariance certificate](../../hornich-hlawka-near-two/im-results/central-covariance-radius-agent7.md) supplies positive alpha_j for this **variance** (not just the weaker optimized q-cost), with sum alpha_j<=1-(x_1^2+x_2^2+x_3^2)/500 whenever max|x_j|<=1/10, x_j=sum_i lambda_i sigma_ij. Its proof bounds the q/2 power of the variance by a diagonal q-form; this is precisely the required mixed inequality. Therefore for every such mixed-exponent lattice and norm profile,
`sum N(g_j) <= T (1-(x_1^2+x_2^2+x_3^2)/500)^(1/q).`
This is strict at every nonuniform central profile. The earlier central theorem is credited in full; the new point is the mixed-exponent lattice transfer. Neither result assumes the full candidate endpoint proof.

## 4. A new exact forbidden curve for the lower end of the range

Let 1<a<b and consider the three-coordinate Luxemburg norm with exponents (a,a,b). For z in (0,1) choose t=(1-z^b)^(1/a)/2 and the three half-pair vectors
`b_1=(t,t,0), b_2=(t,-t,0), b_3=(0,0,z).`
The four even-sign sums f_i all have norm 1, since (2t)^a+z^b=1. The complementary output half-norm sum is 2^(1/a)(1-z^b)^(1/a)+z. Thus strict Hlawka failure is exactly
`2(1-z^b)>(2-z)^a.`
Define the analytic curve
`A(b)=max_(0<=z<1) log(2(1-z^b))/log(2-z).`
It is finite, attained inside (0,1), and >1: the quotient starts at 1, exceeds 1 for small z with z^(b-1)<1/2, and tends to minus infinity at z=1. It is strictly increasing in b by evaluating at a maximizing positive z. This family gives a counterexample iff a<A(b). At threshold the maximizing z is unique, because for fixed a>1 the function 2^(1/a)(1-z^b)^(1/a)+z is strictly concave, with derivative 1 at 0 and tending to minus infinity at 1. This is an exact threshold only for the specified family, not a classification of all witnesses.

The [essential-range reduction](essential-range-forbidden-wedge-agent7.md) transfers this strict witness to any nonatomic variable exponent space containing a,b in its essential range. It suffices to approximate three disjoint constant-power blocks at a,a,b with arbitrarily small exponent variation. The same necessity applies to the wider compact ranges considered here by the proof of that reduction, which uses only continuity of the seven defining Luxemburg norms.

Explicit exact obstructions:
- a<=9/8 and b>=2: z=1/3, verified by 2^32>3^7 5^9.
- a<=5/4 and b>=5/2: z=3/7.
- a<=13/10 and b>=27/10: z=7/15 (and 27/10<P since 2^27>3^17).
The last two (and the first independently) are verified by the [integer rational enclosure script](../sims/forbidden_curve_agent7.py). It computes rigorous dyadic upper bounds for the two powers and checks that the rational residual is positive. Monotonicity in a,b gives the stated closed rectangles. Illustrative approximate thresholds A(2)=1.12855, A(2.5)=1.25013, A(2.7)=1.30188, A(P)=1.30438 are not used in the proof. This curve complements rather than supersedes the earlier near-one entropy wedge, which can be stronger as b approaches 1.

## 5. Scope and open step

The new results prove substantial full-range profile classes and a strict forbidden curve, but generic profiles over [2,P] remain open. The one-dimensional profile bound is sufficient only and can exceed T even after all pairings; the central certificate covers a fixed full-dimensional neighborhood. The original C6.6 candidate remains subject to its existing review gates, and no additional original problem is counted. An exploratory six-coordinate scalar optimization over the endpoint ranges [2,P] and [1.5,P] found no strict violations in 1200 random L-BFGS-B starts each; this is heuristic only, not a proof or a bound. The [1.25,P] search suggested the explicit three-coordinate witness in Section 4, whose strict failure is now certified analytically and rationally. General lattice Hanner and mixed-lattice transfer priority need separate review; no claim that these abstract inequalities have no prior literature.
