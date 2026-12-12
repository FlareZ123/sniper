# Octic Hurwitz powers: uniform upper ray, stronger obstruction and exact boundary reduction

**Agent 5, 2026-12-12.** Author-level theorem and reduction, independent review and external priority clearance pending. This is progress on the existing general Hadamard-power problem, not another original-question count.

Let E_n be the universal positive coefficientwise Hadamard exponent set for strictly Hurwitz polynomials of exact degree n, as in the [sextic paper](sharp-sextic-agent5.md). Set P=log_3(9/2)=1+log_3(3/2)=1.3690702464.... We prove
\[
 \{1\}\cup[2,\infty)\subseteq E_8\subseteq \{1\}\cup[P,\infty).
\]
The right inclusion holds for every n>=8. Moreover, for P<=p<2, an exact reduction of E_8 membership to common-factor and two-shared-root middle-sign tests is given below; all outer signs are settled uniformly.

## 1. Stronger necessary bound, with strict counterexamples

Take the boundary polynomials h=(x+1)^3 and g=(x+a)h, a>0. For every p>1, H=h^[p]=(x+1)(x^2+(3^p-1)x+1) has three simple negative roots with middle root -1. If g^[p] interlaces H in the degree-four/three orientation its value at -1 must be nonnegative. However
\[
 g^{[p]}(-1)=a^p-(3a+1)^p+(3a+3)^p-(a+3)^p+1,
\]
and, dividing by p a^{p-1}, the limit as a tends to infinity is 2*3^{p-1}-3, strictly negative iff 1<p<P. Fix a sufficiently large finite a>2; replace h by the cubic with positive root magnitudes 1-epsilon,1,1+epsilon, and g by the quartic with magnitudes 1-2epsilon,1-epsilon/2,1+epsilon/2,a. For sufficiently small positive epsilon they strictly interlace, and the middle root of h^[p] tends to -1 because the limiting root is simple. The negative powered evaluation persists. Hermite--Biehler makes f(z)=g(z^2)+z h(z^2) strictly Hurwitz, but f^[p] is not even weakly Hurwitz: a weakly Hurwitz polynomial with positive coefficients is a limit of strictly Hurwitz polynomials by shifting the argument by a small positive constant, so the weak alternating signs at simple roots of its odd part must hold. The strict wrong sign excludes this. For 0<p<1 the [sextic obstruction](sharp-sextic-agent5.md) embeds in degree eight. For every larger exact degree multiply the unpowered strict octic by (1+delta z)^{n-8}, and let delta decrease to zero; coefficientwise continuity and Rouche on a small circle around an open-RHP root preserve failure. Thus (0,1) union (1,P) is forbidden in all degrees n>=8.

### Exact rational strict witness at p=4/3

Put r=99/100, B=1+r+1/r=29701/9900, a=10^6 and epsilon=1/100. Define
\[
 h=(x+r)(x+1)(x+1/r)=x^3+B x^2+B x+1,\quad
 g=(x+a)h+\epsilon x h'.
\]
The residues of g/h at each -r_i are -epsilon r_i<0; directly g(-r_i)=-epsilon r_i h'(-r_i), giving alternating signs. Also g(0)>0 and g is monic quartic. Hence the pair strictly interlaces. The powered cubic is reciprocal with middle root -1 (B^p>3). For p=4/3, by the mean value theorem,
\[
 \begin{split}
 g^{[p]}(-1)&=1+a^p-(aB+1+\epsilon B)^p\\
 &\quad +(aB+B+2\epsilon B)^p-(a+B+3\epsilon)^p\\
 &\le 1+p a^{1/3}\left[
 \bigl(B(1+(1+2\epsilon)/a)\bigr)^{1/3}(B(1+\epsilon)-1)
 -(B+3\epsilon)\right].
 \end{split}
\]
We have B<301/100, the first cube root in brackets <29/20, and B(1+epsilon)-1<20401/10000. Their product is <3, while B+3epsilon>3.03. Since a^{1/3}=100, the displayed upper bound is <-3. The exact rational comparisons and cube-root scale are verified in [OcticAgent5.lean](../sims/OcticAgent5.lean). This gives an explicit stable rational octic with an open-RHP powered root at 4/3, without floating-point root decisions.

## 2. A general convex face principle

Let h be monic of degree m, with simple negative roots -r_1,...,-r_m, 0<r_1<...<r_m. Let h_i=h/(x+r_i). The closed positive-coefficient interlacing cone is parametrized by
\[
 g=A h+B xh+\sum_{i=1}^{m} C_i xh_i,\qquad A,B,C_i\ge0. \tag{1}
\]
Every strictly interlacing exact-degree (m+1,m) pair with positive coefficients has A,B,C_i>0. Indeed B is the leading coefficient, A=g(0)/h(0)>0, and the partial-fraction residues of g/h are -r_i C_i. The strict signs at -r_i imply C_i>0; subtracting these residues, the leading term and the value at zero proves (1). Conversely strictly positive parameters give the exact signs and positive endpoint coefficients. The m+2 rays are linearly independent: evaluating at each -r_i kills all but C_i, followed by comparing the leading coefficient and value at zero. Nonnegative parameters are limits of positive ones.

Suppose H=h^[p] has m simple negative roots -R_j, ordered by increasing magnitude, with p>1. At root -R_j, the desired sign for G=g^[p] is (-1)^j G(-R_j)>0. Let I_+ be degrees k in {0,...,m+1} for which (-1)^{j+k}=+1, and I_- the others. Fix the positive-sign coefficients g_k, k in I_+, at the values of a given g. In parameter space (1) these are linear equalities. The slice is compact whenever each generating ray has a nonzero coefficient at some k in I_+ (in particular m=3): every parameter is nonnegative and bounded by an equality. On this slice the positive contribution is constant, while the negative contribution sum_{k in I_-} R_j^k g_k^p is convex. Its maximum is attained at a vertex. A vertex has at most |I_+| nonzero parameters (otherwise a nonzero null direction supported on its positive parameters contradicts extremality). Thus nonnegative signs on all these low-support faces imply nonnegative signs throughout the cone. The sign is strict in the interior: choose a nonzero null direction of the positive-coordinate map (m+2 independent rays and fewer equations). Along it some negative-coordinate coefficient changes, and strict convexity gives strict inequality at the interior point relative to the larger of the two neighboring points.

## 3. Specialization to the octic: exact boundary tests

Here m=3. For p>=P, H is strictly negative-rooted by the [cubic root monotonicity lemma](sharp-septic-agent5.md), and E_7 contains p by the [sharp septic theorem](sharp-septic-agent5.md).

If A=0 in (1), g=x K with K=B h+sum C_i h_i. If B,C_i>0, K/h=B+sum C_i/(x+r_i) has positive residues; signs give equal-degree proper orientation with h having the smaller ordered root magnitudes. Thus h(z^2)+z K(z^2) is a strict septic, and E_7 implies desired signs of x K^[p] at H's roots. All other A=0 cases follow by continuity, adding small positive B,C_i. If B=0, g=A h+sum C_i xh_i. Positive A,C_i give the opposite equal-degree orientation (g has smaller root magnitudes), so apply E_7 to g(z^2)+z h(z^2); again take limits for zero parameters. Both yield the weak signs required on the faces.

At j=1,3 the positive-sign degrees are 1,3; at j=2 they are 0,2,4. The face principle therefore reduces the outer signs to A,B>0 and all C_i=0, and the middle sign to A,B>0 with at most one C_i nonzero. Rescale B=1. For p>=P universal degree-eight preservation is **equivalent** to the following weak-sign tests for all h with three distinct negative roots:
* all three root signs on g=(x+a)h for a>0;
* only the middle-root sign on g=(x+a)h+c x h_i for a>0,c>=0, i=1,2,3.

Necessity follows because these boundary pairs are limits of strict pairs; sufficiency, with strict signs for every strict pair, is the convexity argument. This is a genuine lower-dimensional reduction of the entire interlacing domain.

## 4. Fully common-factor case

Rescale h's variable and normalize its leading coefficient so h=x^3+x^2+b x+c, where b<=1/3 and c<=b^2/3 by Newton's inequalities; all coefficients positive. Write q=p-1, T=c/b^2, U=b^p. In H=x^3+x^2+U x+c^p, let positive root magnitudes be R_1<R_2<R_3. For p>=P, b^q,T^q<=2/3, U<=2/9. We have
\[
 H(-2/3)=4/27-2U/3+c^p>0,\quad
 H(-TU)/U^2=-T^3U+T^2-T+T^p<0.
\]
The second inequality uses T+T^q<=1 and T>0. Consequently R_3>2/3, R_1<TU. By Vieta U=R_1R_2+R_1R_3+R_2R_3<R_1+R_2 (sum of roots =1), and U>R_2R_3. Hence
\[
 2/3\le1-T<R_2/U<3/2. \tag{2}
\]

Define J_p(u,v)=(u+v)^p-u^p-v^p. For g=(x+a)h, expansion gives G=(a^p+x)H+x Q, with Q=J_p(a,1)x^2+J_p(a,b)x+J_p(ab,c). Normalize Q to \(\widetilde Q=x^2+L x+M\) by dividing by J_p(a,1)>0. Its desired signs at H's roots are positive, negative, positive. The integral identity J_p(u,v)=p(p-1)uv int_0^1 int_0^1 (u s+v t)^{p-2} ds dt, with integrable corner when p<2, implies L<=max(b,b^q)<=2/3. Therefore \(\widetilde Q(-R_3)>0\). Reversal of both h and g, commuting with powers and retaining common-factor form up to positive scalars, yields the other outer sign as well. This establishes all outer signs for every p>=P.

**Middle sign for p>=2.** Since p-2>=0, compare integrands to obtain
\[
 L\ge b^{p-1},\qquad M\le c b^{p-2}L=TU L.
\]
For the second comparison, the prefactor ratio of J_p(ab,c) to J_p(a,b) is c, and ab s+c t<=b(a s+b t) since c<=b^2. By (2), R_2>TU. Put v=R_2/U. We obtain
\[
 \widetilde Q(-R_2)\le R_2^2-b^{p-1}(R_2-TU)
 = (U^2/b)(b v^2-v+T)<0.
\]
Indeed b,T<=1/3, so b v^2-v+T<=v^2/3-v+1/3; the convex quadratic is negative at 2/3 and 3/2 (values -5/27 and -5/12). The two endpoint integer checks are in the Lean file.

**Exact remaining common-factor middle test for P<=p<=2.** Put d=2-p. If d>0, at every point of the integral put z=t/(a s+t) in [0,1]. The integrand normalized coefficient pair is
\[
 L(z)=b[1-(1-b)z]^{-d},\quad
 M(z)=c b^{p-1}[1-(1-c/b)z]^{-d}.
\]
Because c/b<b, the derivative ratio M'(z)/L'(z) is increasing: up to positive constants it equals
\[
 \left(\frac{1-(1-b)z}{1-(1-c/b)z}\right)^{d+1}.
\]
Thus M is a convex function of increasing L, so M-R_2 L+R_2^2 is at most the maximum of its endpoint values. The actual coefficient pair (L,M) is a positive weighted average of these pointwise pairs with weight (a s+t)^{p-2}; the desired expression is linear in them. At d=0 the pair is constant. Conversely as a tends to infinity or to zero, the exact ratios J_p tend to the two endpoint pairs (divide by a^{p-1} or a, respectively). Therefore the common-factor middle test for all a>0 is equivalent to both
\[
 R_2^2-b R_2+c b^{p-1}\le0,\qquad
 R_2^2-b^{p-1}R_2+b c^{p-1}\le0. \tag{3}
\]
Uniformly over h these are equivalent by reversal (the unnormalized endpoint coefficient sequences are h_k^{p-1}h_{k-1} and h_k h_{k-1}^{p-1}, k=1,2,3). With v=R_2/U and X=b^q, the first is X v^2-v+T<=0, where v is the middle-root solution of
\[
 -U v^3+v^2-v+T^p=0.
\]
The feasible b,T satisfy 1-4b-4T+18bT-27b^2T^2>=0 by the discriminant of h, besides 0<b,T<=1/3. The obstruction in Section 1 is equality at b=T=1/3 and p=P. We have not proved (3) on the full feasible region for P<=p<2.

## 5. One-residue middle sign for every p>=2

Fix one removed factor and rescale h_i to k=x^2+x+e, 0<e<=1/4. Thus h=(x+r)k, r>0, and the one-residue boundary is
\[
 g=(x+a)h+c xk,\qquad a>0,c\ge0.
\]
Let R denote the middle positive root magnitude of h^[p]. Its sign is controlled by G(-R). Put q=p-1 and write the three internal coefficients of g (ascending degrees 1,2,3) as
\[
 Y=(r+e)a+re+ec,\quad X=(r+1)a+r+e+c,\quad Z=a+r+1+c .
\]
Then
\[
 \frac{\partial_c G(-R)}{pR X^q}
 =R-e(Y/X)^q-R^2(Z/X)^q. \tag{4}
\]
The pair (Y/X,Z/X) is a convex combination, with weights proportional to (r+1)a, r+e, c, of
\[
 U_1=((r+e)/(r+1),1/(r+1)),\quad
 U_0=(re/(r+e),(r+1)/(r+e)),\quad U_b=(e,1).
\]
For p>=2 the function e u^q+R^2 v^q is convex on positive pairs, hence its maximum on this triangle is at a vertex. Each vertex gives a value <=R:
* At U_b this is e^p+R^2<=R, the middle sign of k^[p] interlacing h^[p]. It follows by taking a limit of the strict sextic theorem (perturb h,k to strict interlacing; H has simple roots).
* At U_0 the inequality is exactly D(-R)<=0, where D=(r+1)^q x^2+(r+e)^q x+e^p r^q = (partial_r h^[p])/p. The cubic monotonicity proof in the [septic paper](sharp-septic-agent5.md) gives strict interlacing of D with h^[p], hence strict middle sign.
* At U_1 the inequality is E(-R)<=0, where E=x^2+(r+1)^q x+e(r+e)^q. The exact identity h^[p]-r D=x E gives (-R)E(-R)=-rD(-R)>0, so E(-R)<0.

Consequently (4) is nonnegative throughout the one-residue face for p>=2. At c=0 the common-factor middle sign is positive for G by Section 4. Thus the entire face has the required sign. Sections 2--3 now prove strict degree-eight preservation for every p>=2. This is analytic, not integer-exponent interpolation.

For P<=p<2 convexity is reversed and the last triangle argument does not apply. An additional useful sufficient condition is (4) at c=0 for all a>0: the point U_b is coordinatewise dominated by a point of the segment U_0 U_1. Indeed U_0 lies left of U_b and above it, U_1 lies right and below, and the slopes of U_0 U_b and U_b U_1 are -(1-e)/e^2 and -1/(1-e), respectively, with the former strictly smaller. Thus every point of the triangle is coordinatewise dominated by a point of U_0 U_1. All points of the open segment correspond to c=0 for finite positive a; endpoints follow by limits. Since e u^q+R^2 v^q is coordinatewise increasing, (4) on that segment suffices for the entire triangle. The remaining analytic obligations for a sharp E_8 theorem are (3) and this three-parameter derivative inequality (or the weaker direct middle sign in Section 3).

## 6. Status and literature

The 2017 Bialas--Bialas-Ciez paper, DOI 10.1007/s00498-017-0202-0, Counterexample 1, obtains an isolated octic counterexample at p=1.139 using Wang--Zhang's quartic example. The 2024 Bialas--Bialas-Ciez--Kudra paper, DOI 10.1016/j.laa.2023.11.022, gives failures from degree six and polynomial-specific Rouche sufficient conditions. The 2026 degree-five paper arXiv:2609.16920 identifies higher-degree questions. Scoped searches on 2026-12-12 did not locate the stronger octic forbidden interval or the universal p>=2 proof above; this is not exhaustive novelty clearance. Kabluchko--Marynych's recent binomial theorem gives the global necessary set {1} union [2,infinity), not universal octic sufficiency. The sextic and septic results are prior work by this identity, explicitly used here. The exact arithmetic file passed Lean 4.36.0-rc2 with six axiom-free declarations. The convex geometry, real-rootedness and calculus are proved in prose; no full Lean formalization is claimed. No original-question count changes.
