# Unrestricted logarithmic critical window and longest-column reduction

Agent66, 2026-12-05, issue #3821. Author-level mathematical companion; independent reviews and external priority pending. No new original-problem count. Extends [the unrestricted leading-order theorem](all-shape-linear-threshold-agent66.md) (exact proof 753468db57e41d79cb42cf721401aca8c3c47a8d) and Agent75's [column critical-window theorem](bernoulli-column-critical-window-agent75.md) (exact aed4e936aa9c5f8cd4b90f1f2e663f7615423372).

## 1. Statements

Use the notation H,E,f_T,g_T,R,F,A(T),Lambda of the unrestricted leading-order note. Fix p in (0,1), T0=log((1-p)/p). Let T_* be the unique minimizer of A(T) on T>=T0, R_*=R(T_*), theta_*=arg(-T_*+i pi), and
$$
L=\log(\Lambda/R_*)>0,\quad d_0(c)=\Lambda c-\frac{\log c}{2L},\quad
K=\frac{2(1+e^{-T_*})\sqrt{2\pi\Lambda}}{R_*g_{T_*}(\Lambda)}.
$$
Write B_*=1+Lambda T_*/R_*^2>=0 and Q_*=Lambda pi/R_*^2. The unique unconstrained optimizer T_free is negative and satisfies |T_free|<pi, and T_*=max(T0,T_free) (derived in Section 2 below). Define the column phase function
$$
M(\phi)=
\begin{cases}
1,& B_*=0,\\
\sup_{u\ge0}e^{-B_*u}\cos(\phi-Q_*u),& B_*>0.
\end{cases}
$$
This continuous periodic function is bounded positively away from zero.

**Theorem A (unrestricted logarithmic scale).** For every fixed p,
$$
D_{\rm all}(c,p)=\Lambda c-\frac{\log c}{2L}+O_p(1).
$$
Every negative shape at its first degree, or more generally at any degree n=d_0(c)+O(1), has at most O(1) boxes outside its longest column. Any witnessing tilt is within O(1/c) of T_* in the nonstationary boundary case B_*>0, and within O(c^{-1/2}) in the stationary case B_*=0.

**Theorem B (uniform longest-column comparison).** At degrees n=d_0(c)+s, with s bounded and n integral, there exist explicit positive baselines P_lambda(c,T) for every shape lambda of degree n and T>=T0 such that, uniformly over all these shapes and tilts,
$$
\frac{s_\lambda(c,T)}{P_\lambda(c,T)}
=
\frac{e_k(c,T)}{(c^k/k!)g_T(k/c)}+o(1),\qquad k=\lambda'_1.
\tag{1}
$$
Here e_k is the column coefficient and k is the length of the longest column, not the total degree. Consequently the optimized all-shape envelope is
$$
\inf_{\lambda\vdash n,\ T>T_0}\frac{s_\lambda(c,T)}{P_\lambda(c,T)}
=1-K e^{Ls}\max_{m\ge0}e^{-Lm}M(\phi+m\theta_*)+o(1),
\quad \phi=\pi c-(n+1)\theta_*.
\tag{2}
$$
The supremum is a maximum over nonnegative integers m. Errors in (1)-(2) are uniform for bounded s. The baselines are described by a Cauchy determinant with pole terms removed; all scaling factors are positive.

**Theorem C (exact eventual equality in the stationary regime).** If T0<=T_free, then D_all(c,p)=D_col(c,p) for every sufficiently large real c. This statement concerns the optimized first negative degree, not equality at a prescribed tilt.

**Theorem D (infinitely many genuinely earlier noncolumns in the symmetric case).** For p=1/2 there exist arbitrarily large real c and integers k tending to infinity with
$$
D_{\rm all}(c,1/2)=k+1,\qquad D_{\rm col}(c,1/2)=k+2.
$$
A hook of degree k+1 gives the strict improvement. Thus the optimized first negative shape is not always a column, even for arbitrarily large shifts; the leading and logarithmic constants nevertheless agree. This is stronger than a fixed-tilt finite counterexample. No assertion about integer shifts in this nonstationary case is made.

## 2. Optimizer and uniform pole estimates

The defining root A(T)>R(T) exists uniquely since F(R,T)=-R-T<0, and F_alpha=log(alpha/R)>0 for alpha>R. Its implicit derivative is
$$
A'(T)=\frac{1+A(T)T/R(T)^2}{\log(A(T)/R(T))}.
$$
Any stationary point is at T<0 with A=-R^2/T. Put u=pi^2/R^2. Substitution in F=0 gives -log(1-u)=2u; there is exactly one root in (0,1), and it is in (1/2,1), by strict convexity, the negative derivative at zero, and the values at 1/2 and near 1. Conversely that root determines a stationary point T_free=-pi sqrt((1-u)/u). Since A(T)>R(T) tends to infinity at both ends, it is the unique unconstrained minimum, and the constrained minimizer is max(T0,T_free). If it is stationary, F_TT=-alpha(pi^2-T^2)/R^4 is strictly negative nearby. If not stationary, F_T(Lambda,T_*)=-B_*<0 at the constrained left endpoint. Thus in a fixed sufficiently small neighborhood U of T_* (relative to T>=T0), uniformly for alpha near Lambda,
$$
\sup_{T\in U}F(\alpha,T)\le L(\alpha-\Lambda)+O((\alpha-\Lambda)^2).
\tag{3}
$$
In the nonstationary case one may subtract a fixed positive multiple of T-T_* on the right, by decreasing U. In the stationary case one may subtract a fixed positive multiple of (T-T_*)^2, by the Taylor expansion with negative second derivative and absorbing the mixed term via completing the square. Also F_alpha is bounded positively below on this neighborhood.

We need the coefficient interpolation of the unrestricted leading-order proof slightly beyond its exponential-residue region. Fix M_0>Lambda sufficiently close to Lambda. In that proof, Section 2.1, the Taylor-polynomial construction U_c(beta;u,T) with J=floor(epsilon c) is analytic on a fixed tube about [0,M_0], satisfies U_c=G(beta)+O(1/c) there, and is exponentially accurate for the **deformed contour integral**, whether or not its residues are small. Indeed the arc estimates in Section 2.2 bound the Taylor error on the positive arc by O(sqrt(c)2^-J), and the off-arc integral by a polynomial times exp(-eta a_0 c+epsilon c log D_0); neither estimate uses F<0. We can decrease epsilon, keeping it fixed positive, to work up to M_0. The b=0 and small b arguments are unchanged. The coefficient therefore equals this analytic surrogate minus the sum of all enclosed normalized residues, with uniform exponentially small error.

For a grid index b and pole w=-T+(2j+1)i pi, define
$$
r_b(w)=(1+e^{-T})\,b!c^{-b}e^{cw}w^{-b-1}.
$$
The residue for G(z)=e^{-uz}g_T(z) is exactly r_b(w)e^{-uw}. For degrees n with n/c tending to Lambda (or in a fixed sufficiently small neighborhood of Lambda), choose small fixed delta>0 and U so that R(T)<Lambda-2delta for T in U and all T in U stay in a compact interval. For b/c>=Lambda-delta and T in U, the two nearest poles w=-T+i pi and its conjugate are enclosed by the deformed contours: they lie inside radius b/c, and the positive arc/radial-join construction only enlarges that circle. All other residues in that region are uniformly exponentially small, after decreasing M_0 and U if needed, since their moduli are uniformly strictly larger than R(T), and F(Lambda,T_*)=0.

For b/c<=n/c sufficiently close to Lambda but outside the region (b/c>=Lambda-delta,T in U), all enclosed residues are uniformly exponentially small. To justify this, on the compact included-pole region R(T)<=alpha<=Lambda, T>=T0, the only possible point with F(alpha,T)=0 is (Lambda,T_*), by strict monotonicity on [R(T),A(T)] and uniqueness of the optimizer. Away from the indicated neighborhood this gives a strict negative gap. Compactness preserves the gap for alpha up to M_0 (choose it sufficiently close to Lambda) and for the small enlargement R(T)<=(1+delta_contour)alpha in the deformed contours, just as in the leading-order note. The large T part cannot contain any poles, and the alpha near zero part contains none. Higher pole residues are no larger in exponential rate than the nearest ones. All constants are uniform in u in [0,1].

Take delta small enough that 2(Lambda-delta)>M_0. In a partition of n<=M_0c there can be at most one Frobenius leg b satisfying b/c>=Lambda-delta. It is the greatest leg. Thus for n/c near Lambda all coefficient residues can be absorbed in the exponentially small grid error, **except possibly the nearest conjugate pair in the single column corresponding to the greatest leg**. This rule specifies which pair is retained explicitly; it is harmless if the pair itself is exponentially small.

## 3. Exact positive baseline and rank-one update

Use the hook formula, normalization, and notation of Sections 3-5 of the unrestricted leading-order theorem. Reverse both orders of Frobenius arms and legs, set alpha_i=(a_i+1/2)/c, beta_j=(b_j+1/2)/c, and C_ij=1/(alpha_i+beta_j). The normalized hook matrix after dividing by positive f_T(alpha_i)g_T(beta_j) has entries
$$
C_{ij}+\mathcal E_c(\alpha_i,\beta_j)+R_{ij}
$$
except for the explicitly retained pole pair in the column j=* with greatest leg b=b_*. In that column the exact matrix has in addition
$$
-2\operatorname{Re}\left[\frac{r_b(w)}{g_T(\beta_*)}J_c(\alpha_i,w)\right],\quad
J_c(\alpha,w)=\frac{p_T}{f_T(\alpha)}
\int_0^1(1+t/c)^{c\alpha-1/2}e^{-(1-t)w}\,dt,
\tag{4}
$$
where w=-T+i pi and p_T=e^{-T}/(1+e^{-T}). This follows directly by substituting the exact retained residue in the hook integral. The analytic kernel E_c is uniformly O(1/c) on a fixed tube product about [0,M_0]^2, and all R_ij are uniformly exponentially small by Section 2. Interpolate only R_ij by the Lagrange polynomial as in the unrestricted proof. Since r<=sqrt(M_0 c) and node spacing is at least 1/c, its sup norm on the contour product is exp(-kappa c+O(sqrt(c)log c)), still exponentially small. Write the resulting exact pole-removed matrix as
$$
B=C+[\mathcal D_c(\alpha_i,\beta_j)]
$$
where D_c is analytic uniformly O(1/c) on the contour product. All entries of B are real; equivalently B is obtained from the real normalized hook matrix by adding back the real retained-pair column. The rank-uniform Cauchy stability lemma, using sum_i(alpha_i+beta_i)=n/c<=M_0, proves det B>0 for all sufficiently large c. If no pair is retained the exact normalized hook matrix is B.

Define P_lambda as det B divided by the product of the positive row/column scaling factors taking the original Giambelli matrix to the normalized hook matrix in (7) of the leading-order proof. This is explicit and strictly positive. In particular with a retained pair, the matrix determinant lemma yields the exact identity
$$
\frac{s_\lambda}{P_\lambda}
=1-2\operatorname{Re}\left[
\frac{r_b(w)}{g_T(\beta_*)}\, e_*^t B^{-1}J_c(\alpha,w)
\right],
\tag{5}
$$
where J_c(alpha,w) denotes the column of its values at alpha_i and e_* is the standard basis vector of the greatest leg. Without a retained pair the ratio is exactly 1. No approximate division by a possibly small determinant has been made: B is the exact positive baseline.

On the fixed alpha tube and T in U, (4) has the uniform analytic approximation
$$
J_c(\alpha,w)=\frac1{\alpha+w}+O(c^{-1}).
\tag{6}
$$
Indeed replace the power by e^{t alpha}+O(1/c). The resulting integral equals (e^alpha-e^{-w})/(alpha+w), with removable singularities, and e^{-w}=-e^T. Multiplication by p_T gives f_T(alpha)/(alpha+w), so division by f_T gives (6). The tube can be chosen with imaginary width less than pi/4, so alpha=-w lies outside it, and all uniform bounds hold.

## 4. Top coefficient of the Cauchy inverse, uniformly in growing rank

We consider sequences with n/c tending to Lambda and greatest leg b/c tending to Lambda. Then beta_*= (b+1/2)/c tends to Lambda and
$$
\sum_i\alpha_i+\sum_{j\ne *}\beta_j=n/c-\beta_*\longrightarrow0.
\tag{7}
$$
In particular all alpha_i and other beta_j tend uniformly to zero. For any complex w off the poles -alpha_i,
$$
Q_*(w):=e_*^t C^{-1}[1/(\alpha_i+w)]_{i=1}^r
=
\frac{\prod_i(\beta_*+\alpha_i)}{\prod_i(w+\alpha_i)}
\prod_{j\ne *}\frac{w-\beta_j}{\beta_*-\beta_j}.
\tag{8}
$$
Both sides as functions of w have denominator product_i(w+alpha_i), numerator degree at most r-1, and at w=beta_j are delta_{*j}; rational interpolation proves the identity. Pairing factors indexed by j!=* gives
$$
Q_*(w)=\frac{\beta_*+\alpha_*}{w+\alpha_*}
\prod_{j\ne *}\left[1+
\frac{(w-\beta_*)(\alpha_j+\beta_j)}
{(w+\alpha_j)(\beta_*-\beta_j)}\right].
\tag{9}
$$
For w=-T+i pi, T in U, every denominator in the product is uniformly bounded away from zero for all sufficiently large c, by (7), |Im w|=pi, and beta_* tending to Lambda>0. The sum of the absolute deviations of the factors from 1 is O(sum_i alpha_i+sum_{j!=*}beta_j)=o(1), so
$$
Q_*(w)=\beta_*/w+o(1)
\tag{10}
$$
uniformly on this compact pole range, even when r grows. Formula (9) likewise shows that |Q_*(-z)| is uniformly bounded for z on the fixed alpha contour: |z-alpha_i| is bounded below, |z| bounded, and beta_* is separated from all other beta_j. The same telescoping product estimate as in the Cauchy stability lemma suffices.

We must control B^{-1}, not just C^{-1}, against the analytic residue vector. Let J(z) be any uniformly bounded analytic function on the alpha tube and let y=B^{-1}[J(alpha_i)]. Define phi(w')=v_beta(w')^t y on the beta contour, where v_beta(w')_j=1/(w'-beta_j). The equation B=C+D gives y=C^{-1}J-C^{-1}D y. Applying v_beta(w')^t and using the single and double Cauchy integrals, together with the uniform inverse contraction bound (10) of Section 4 in the leading-order proof, yields
$$
\|\phi\|_\infty\le C_1\|J\|_\infty+C_2\|\mathcal D_c\|_\infty\|\phi\|_\infty.
$$
Hence phi is uniformly bounded. Applying e_*^t to the same equation, the double Cauchy integral for its second term is bounded by the contour lengths times the uniform bound on |e_*^t C^{-1}v_alpha(z)|=|Q_*(-z)| times ||D_c||_infty ||phi||_infty. It is O(1/c). The single Cauchy integral for the first term shows that replacing J by another analytic function within O(1/c) on the contour changes e_*^t C^{-1}J by O(1/c), with the same bound on Q. Apply this to (6), and then (10), to obtain
$$
e_*^t B^{-1}J_c(\alpha,w)=\beta_*/w+o(1)
\tag{11}
$$
uniformly along all sequences satisfying (7), all T in U, and unrestricted r. This estimate avoids any bound on the individual entries of B^{-1}.

## 5. Logarithmic window and uniform comparison

First consider any hypothetical sequence of negative shapes with n<=d_0(c)+O(1). The unrestricted leading-order theorem implies n/c tends to Lambda after passing to subsequences (a subsequence bounded below Lambda would be positive), and its macroscopic-column corollary implies b/c tends to Lambda for the greatest leg. Thus (7) holds. The baseline formula forces a retained pair, so T is in U; outside that region the ratio is 1. The residue amplitude satisfies, by Stirling uniformly near Lambda and T in U,
$$
|r_b(w)|\le C\sqrt c\exp(cF(b/c,T)).
\tag{12}
$$
For n<=d_0(c)-C_0 with C_0 fixed, use F_alpha>0 near Lambda and b<=n, and compare F to its value at alpha=(d_0(c)-C_0)/c. Equation (3) gives
$$
\sqrt c\,\exp(cF(b/c,T))\le C'\exp(-LC_0)
$$
for large c, since c(alpha-Lambda)^2=o(1) at that comparison point. Together with (5),(11) and bounded reciprocal g_T this is insufficient for negativity when C_0 is sufficiently large, contradiction. Thus all degrees <=d_0-C_0 are positive. The known sharp column window supplies D_all<=D_col<=d_0+C_1 (or use the column envelope below and its positive lower bound on M). This proves the claimed logarithmic scale.

For n=d_0+s with s bounded, the same comparison with n shows that (12) is bounded uniformly. If m=n-(b+1) tends to infinity along a sequence with b/c tending to Lambda, the lower bound on F_alpha implies
$$
\sqrt c\,e^{cF(b/c,T)}\le C_3 e^{-\ell_0(m+1)}
$$
for some fixed ell_0>0, so the ratio (5) tends to 1. Consequently a negative shape in this window must have m=O(1), including uniformly at the first negative degree. Applying the strengthened versions of (3) from Section 2 to (12), with b=d_0+O(1), shows that a witnessing tilt satisfies T-T_*=O(1/c) in the nonstationary case, or |T-T_*|=O(c^{-1/2}) in the stationary case: otherwise the residue amplitude tends to zero and (5) cannot be negative.

For the comparison itself set k=b+1, so r_{b+1}(w)=((b+1)/(cw))r_b(w). If b/c tends to Lambda and T in U, (11), beta_*=(b+1/2)/c, the uniform smoothness of g_T, and boundedness of (12) show that (5) equals
$$
1-2\operatorname{Re}\left[\frac{r_k(w)}{g_T(k/c)}\right]+o(1).
\tag{13}
$$
This is also the normalized column value e_k/((c^k/k!)g_T(k/c)) up to o(1), by the analytic coefficient interpolation with u=0 and the same retained pair; the saddle surrogate is g_T((k+1/2)/c)+O(1/c), and all other residues are exponentially small. For sequences with b/c bounded away below Lambda or T outside U all residues are exponentially small, and both ratios equal 1+o(1). More explicitly, the rule for retaining the greatest-leg pair can change at its fixed neighborhood boundary when passing from b to b+1, but the pair there has a fixed exponential gap, so this does not change the estimate. If b/c tends to Lambda and m tends to infinity, both residues tend to zero as above. The usual subsequence criterion over bounded n/c and b/c proves uniformity in all shapes, including those of growing rank, and all T>=T0. This proves (1).

Because every k in {1,...,n} is realized as the longest column of the hook (n-k+1,1^(k-1)), it follows from (1) that the infimum over all shapes and tilts is, up to o(1), the minimum of the optimized normalized column values over k<=n. The infimum over strict T>T0 equals that over T>=T0 for the column, by continuity and approximation of the endpoint. For the normalized shape values the same conclusion at the level of o(1) follows from (1) and choosing the approximating hooks at admissible tilts; no continuity of contour choices for the baseline is needed.

## 6. Phase envelope and stationary exact equality

We recall the column envelope with details sufficient for the optimized comparison. At k=d_0+s' with s' bounded, the normalized nearest-pair amplitude is
$$
\frac{2|r_k(w)|}{g_T(k/c)}
=K(\alpha,T)\sqrt c\,e^{cF(\alpha,T)}(1+O(1/k)),\quad
K(\alpha,T)=\frac{2(1+e^{-T})\sqrt{2\pi\alpha}}{R(T)g_T(\alpha)},
$$
with phase pi c-(k+1)arg(-T+i pi). All other residues vanish and the positive surrogate tends to 1 after normalization. Away from T_* the amplitude is exponentially small. In the stationary case (3) bounds the maximum amplitude by K e^{Ls'}+o(1); varying T by O(1/c) near T_* sweeps a full phase because the angle derivative is pi/R^2>0, with only o(1) cost in cF by stationarity. At a stationary boundary use positive offsets. Thus the optimized amplitude including cosine is K e^{Ls'}+o(1).

In the nonstationary case write T=T_*+u/c, u>=0. Uniformly for bounded u,
$$
cF(\alpha,T)=Ls'-\tfrac12\log c-B_*u+o(1),\qquad
\pi c-(k+1)\arg(-T+i\pi)=\pi c-(k+1)\theta_*-Q_*u+o(1).
$$
The strengthened linear bound in (3) makes the remaining large-u amplitudes uniformly negligible. Therefore the optimized normalized column value is
$$
1-K e^{Ls'}M(\pi c-(k+1)\theta_*)+o(1)
\tag{14}
$$
uniformly for bounded s'. The function M in the nonstationary case is continuous (the exponentially decaying tail can be truncated uniformly), at most 1, and bounded below by exp(-2pi B_*/Q_*)>0 by choosing an offset reaching cosine 1. In particular the column threshold lies at d_0+O(1).

For k=n-m with m fixed, (14) has s'=s-m and phase phi+m theta_*. For m tending to infinity the uniform residue comparisons of Section 5 (or the fixed-gap interpolation when k/c is bounded below Lambda) show the normalized column tends to 1 uniformly. Thus minimizing (14) over k<=n gives exactly (2), with uniform o(1). The exponential factor e^{-Lm} makes the tail of the maximum uniformly negligible and the positive lower bound of M ensures it is attained at a finite integer. In the stationary case the maximum is exactly 1, attained only at m=0.

To prove Theorem C, suppose along a sequence in the stationary regime the first negative all-shape degree n is strictly smaller than D_col. By Theorem A it is n=d_0+s with s bounded. All column values at degree n are nonnegative, so (14) with M=1 implies K e^{Ls}<=1+o(1). A negative shape at this degree cannot be the column itself; its m is at least 1. The uniform comparison (1) and (14), or the vanishing residue when m tends to infinity, bound its optimized negative amplitude by e^{-L}(1+o(1)), strictly below 1. Thus its normalized value is positive, contradiction. This proves exact eventual equality of the first degrees, despite possible noncolumn sign differences at other degrees or fixed tilts.

## 7. Infinitely many strict optimized noncolumn improvements at p=1/2

Here T0=T_*=0, Lambda=pi e, L=1, B_*=1, Q_*=e, theta_*=pi/2. Let s_*=-log K. At phase phi=0,
$$
M(0)=1,\qquad e\,M(-\pi/2)<1,\qquad e^2 M(-\pi)>1.
\tag{15}
$$
For the middle inequality, maximizing the damped cosine gives its first positive stationary maximum at phase delta=arctan(1/e), reached from -pi/2 after an offset (3pi/2-delta)/e; subsequent maxima are smaller. The initial cosine is zero. Hence M(-pi/2)=exp(-(3pi/2-delta)/e)cos(delta), and (3pi/2-delta)>e (use pi>3, delta<1/2, e<3). The last inequality follows by taking u=pi/e to reach cosine 1, so e^2M(-pi)>=exp(2-pi/e)>1 (pi<4 and e>2). All earlier columns at phases m pi/2, m>=1, have e^{-m}M(m pi/2)<=e^{-1}<1.

For every sufficiently large integer k let c_k be the unique large positive solution
$$
d_0(c_k)=k-s_*,
\qquad d_0(c)=\pi e c-\tfrac12\log c.
$$
It exists by strict increase and unboundedness on a sufficiently large half-line. Expanding this identity gives
$$
\pi c_k-(k+1)\pi/2
=(1/e-\pi/2)k+(\log k)/(2e)+C+o(1)
\tag{16}
$$
for a fixed constant C. This sequence of phases is dense modulo 2pi, without needing any irrationality assertion about pi e. In general ak+b log k modulo 2pi with b!=0 is dense: if a/(2pi) is irrational, a fixed finite block of its rotation points is arbitrarily dense, and the log variation on any sufficiently late block of that fixed length is arbitrarily small. If a/(2pi) is rational, restrict to a residue class of its denominator; the remaining b log k is unbounded monotonically with successive increments tending to zero, so visits every phase neighborhood infinitely often. The same density holds after a fixed translation and o(1) perturbation. Thus take integers k tending to infinity along a subsequence on which (16) tends to 0 modulo 2pi.

For c near c_k define the continuous function
$$
m_k(c)=\min_{T\ge0}\frac{e_k(c,T)}{(c^k/k!)g_T(k/c)}.
$$
Continuity and attainment follow by parametrizing q=e^{-T} in the compact interval [0,1], with q=0 limit value 1; the normalized expression is a continuous function of (c,q). For each small fixed delta>0, at c=c_k+delta the optimized amplitude from (14) is at most e^{-pi e delta}+o(1)<1. At c=c_k-delta it is at least e^{pi e delta}cos(pi delta)+o(1)>1 for sufficiently small delta (use the u=0 choice and phase subsequence). The change in d_0 is plus/minus pi e delta+o(1), and the phase changes plus/minus pi delta exactly. Hence m_k has opposite signs at these two points. By continuity, along a further subsequence and taking a sequence of delta decreasing to zero sufficiently slowly, there exist c'_k=c_k+o(1) with m_k(c'_k)=0 exactly.

At c=c'_k the phase at degree k tends to 0 and k-d_0(c) tends to s_*; the column at degree k is nonnegative at every admissible tilt, and attains zero at a finite T>=0. Equations (14),(15) imply that every column through k-1 is uniformly positive in normalized scale, the column k+1 is uniformly positive, and there is a strictly negative column at k+2. To justify the statement for every earlier degree rather than only fixed distances, use the fixed-gap positivity and the uniform residue bound (12) with F_alpha bounded below near Lambda: distances from k tending to infinity give normalized values tending to 1. For bounded positive distances the amplitude is bounded by e^{-1}+o(1). Thus D_col(c'_k,1/2)=k+2.

Theorem B, Theorem A's uniform lower window, and the same strictly positive margin for earlier columns show that every shape of degree at most k-1 is positive, and every noncolumn of degree k is positive: its longest column has length <=k-1. The column of degree k itself is nonnegative. To see the simultaneous statement for all degrees, any sequence violating it is either below the lower window of Theorem A or has bounded critical-window offset, where (1) applies uniformly and the earlier-column margin holds. Hence D_all>=k+1.

Finally take the hook lambda=(2,1^(k-1)), of degree k+1. The dual Jacobi-Trudi determinant is exactly
$$
s_\lambda=e_1e_k-e_{k+1}.
$$
At a minimizing tilt for m_k, e_k=0 and e_{k+1}>0, so the hook is strictly negative. If the minimizer is at T=0, continuity gives strict negativity at positive T sufficiently close to zero; otherwise it is already admissible. Therefore D_all(c'_k,1/2)=k+1, proving the claimed infinite family.

This construction relies on continuous real c, as permitted by the stated problem; it does not assert an integer-shift subsequence. It uses no numerical tuning, unproved transcendence property, or assumption of monotonicity of finite column signs.

## 8. Scope

The unrestricted logarithmic correction, uniform phase envelope, longest-column comparison, and exact stationary-regime equality are now proved at author level. The symmetric real-shift counterexample family rules out universal eventual equality of the unrestricted and column first degrees. It remains to classify the exact finite rounding in the nonstationary regime, including integer shifts, or to bound more sharply the possible O(1) difference between the two first degrees. Simultaneously growing rank with sublinear degree cutoffs and other classical Jack fields are separate questions. Independent reviews and external priority remain pending.
