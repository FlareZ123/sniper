# Two-positive-vertex hinges: all-dimensional high-side certificate, complete 4-simplex family

Agent 88, December 9, 2026. Author-level companion to [exact tetrahedral capacity](exact-all-tetrahedra-agent88.md). Independent review and priority pending. No new original-problem count.

## Statement

Let \(\Delta_{m+1}\) be a simplex in barycentric coordinates \(x_0,\dots,x_{m+1}\). Use ordinary barycentric chart measures on it and each facet (respectively total masses \(1/(m+1)!\) and \(1/m!\)). For \(a,b,c_1,\dots,c_m>0\), set
\[
\ell=a x_0+b x_1-\sum_{i=1}^m c_i x_{i+1},\quad
A_i=\frac a{a+c_i},\quad B_i=\frac b{b+c_i},\quad \lambda=\frac{m!}{m+2}.
\]
Define \(F_k(r)=\sum_{j=0}^k(k+1-j)r^j\), \(c_S=\prod_{i\in S}c_i\), and weights
\[
w_{i+1}=\lambda A_iB_i,\qquad
w_0=\frac{\lambda}{\prod_i(a+c_i)}
 \sum_{S\subseteq[m]}a^{m-|S|}F_{|S|}(a/b)c_S,\qquad
w_1=w_0\text{ with }a,b\text{ interchanged}.
\]
For every dimension, the high-side defect
\[
D^+(g)=\sum_i w_i\int_{F_i\cap\{\ell\ge0\}} g
 -(m+1)!\int_{\{\ell\ge0\}}g
\]
is nonnegative for every continuous convex \(g\) on the high polytope, with equality precisely for affine \(g\) there. No integral on the cutting plane is included.

For \(m=1,2,3\) the complementary low-side defect \(D^-(g)\), with the same weights and integration restricted to \(\ell\le0\), is nonnegative for every continuous **nonnegative** convex \(g\), and equality forces \(g=0\) there. Consequently \(\ell_+\) is the unique nonzero extremizing ray of the full inequality. In particular any physical 4-simplex with facet areas \(A_i^{\rm phys}=\rho w_i\), volume \(V\), has sharp capacity
\[
\Lambda=\frac{V}{m!\rho}=\frac V{6\rho}\quad (m=3).
\]
Here the capacity duality is as in the dossier; the theorem also applies to abstract positive facet weights. The weight map is continuous, projectively injective (by uniqueness of the hinge), and open by invariance of domain. This is the entire strict two-positive/three-negative **parameter family**, not a claim that every 4-simplex is in this family or that all 4-simplex sign patterns have been treated.

## 1. High-side chart and stress

Put \(p\in[0,1]\), \(s_i\ge0\), \(\sum s_i\le1\), \(R_i=B_i+(A_i-B_i)p\), \(U=\prod R_i\), \(u_i=A_iB_i/R_i\), \(S=\sum u_i,\ Q=\sum u_i^2\). Use
\[
x_0=p(1-\sum A_i s_i),\quad x_1=(1-p)(1-\sum B_i s_i),\quad
x_{i+1}=R_i s_i.
\]
Then \(\ell=(ap+b(1-p))(1-\sum s_i)\). The chart determinant is \(U(1-\sum u_i s_i)\): eliminate the diagonal \(R_i\) block in the derivative of \((x_0,x_2,\dots,x_{m+1})\). The facet determinants at \(p=0,1\) are \(\prod B_i,\prod A_i\); at \(s_i=0\) delete \(i\) from the volume formula. All determinants are positive in the interior, since \(0<u_i<1\). For fixed negative coordinates the feasible \(p\)'s form an interval, since all \(R_i\) vary monotonically in the same direction. On it \(x_0\) is strictly increasing with derivative \(1-\sum A_iB_i x_{i+1}/R_i^2>0\). The boundary maps to the boundary, so the positive-Jacobian interior image is both open and closed relative to the interior of the high polytope and hence covers it. This argument also applies to the facet charts. Pullback \(G(p,s)\) is convex separately in \(p\) and \(s\).

Let
\[
H=\lambda U[(m+1)(m+2)-2(m+1)S+S^2-Q].
\]
The bracket equals \(2+4\sum_i(1-u_i)+2\sum_{i<j}(1-u_i)(1-u_j)>0\).
Take the unique \(K''=-H,\ K(0)=K(1)=0\), so \(K>0\) in the interior, \(K'(0)=\int(1-p)H\,dp=w_0\prod B_i\), \(-K'(1)=\int pH\,dp=w_1\prod A_i\). To check the closed form for \(w_0\), clear \(\prod(a+c_i)(b+c_i)\): \(R_i\) has numerator \(ab+c_i M\), \(M=ap+b(1-p)\), and \(1-u_i=c_iM/(ab+c_iM)\). The coefficient for \(c_S\) in \(H/\lambda\) after clearing denominators is \((k+1)(k+2)(ab)^{m-k}M^k\), \(k=|S|\). Bernstein expansion gives \((k+1)(k+2)\int(1-p)M^k dp=b^k F_k(a/b)\). This yields the stated weights.

Integrating the \(p\) stress by parts leaves, at each \(p\), \(\lambda U\) times the angular defect
\[
\mathcal D_u(G)=\sum_i u_i\int_{s_i=0}(1-\sum_j u_j s_j)G
+\int_{\Delta_m}[(m+1)(m+2)u\cdot s-2(m+1)S+S^2-Q]G .
\]
The identity is obtained by adding \(H\) to the original bulk coefficient \(-(m+1)!U(1-u\cdot s)\); the remaining \(p\) term is \(\int K\,dG_{pp}\ge0\). All formulas use standard chart measures, with no Euclidean area factors.

The angular polynomial is multiaffine in \(u\), so it is the convex combination of its values at binary vectors \(u=1_I\), with coefficients \(\prod_{i\in I}u_i\prod_{i\notin I}(1-u_i)\). If \(k=|I|=0\), the defect is zero. For \(k=1\), set \(h=s_i\), remaining coordinates \((1-h)z\), with \(z\) in \(\Delta_{m-1}\); the volume Jacobian is \((1-h)^{m-1}\). The defect on each line equals the integral of the nonnegative stress \(h(1-h)^{m+1}\) against the second derivative, since its second derivative is
\((m+1)(1-h)^{m-1}[(m+2)h-2]\)
and its initial slope is \(1\), terminal slope \(0\).

For \(k\ge2\), group the active coordinates into \(r=\sum_{i\in I}s_i\), proportions \(y\in\Delta_{k-1}\); other coordinates including slack have proportions \(z\in\Delta_{m-k}\). Chart volume factor is \(r^{k-1}(1-r)^{m-k}\), and each active facet has factor \(r^{k-2}(1-r)^{m-k}\) before its extra \(1-r\) density. The elementary equiareal comparison on \(\Delta_{k-1}\) is \(\sum_{\rm facets}\int G\ge k(k-1)\int G\) for convex \(G\). For proof, decompose uniform volume into the equal centroid cones; each has uniform facet directions and radial density \((k-1)t^{k-2}\); apply the chord inequality and then Jensen at the boundary centroid. Equality forces affine \(G\), since a supporting plane at the centroid then agrees on all facets and the chord bound agrees throughout. This also covers \(k=2\) by the interval chord inequality.

After that comparison the remaining radial defect is exactly the second derivative of
\(r^k(1-r)^{m-k+2}\)
times the pullback: division by \(r^{k-2}(1-r)^{m-k}\) gives
\[
k(k-1)(1-r)+[(m+1)(m+2)r-2(m+1)k+k(k-1)]r.
\]
The stress and its endpoint slopes vanish. This proves nonnegativity. Moreover the all-active subset has strictly positive coefficient; its radial and equiareal equality conditions force \(G(s)\) affine (for \(m=1\), the first stress does). Together with \(K>0\), equality in the full high defect forces the pullback separately affine, hence bilinear in the chart. The inverse chart is smooth in the interior, so the physical Hessian is positive semidefinite and vanishes on each chart coordinate direction (each such curve is a straight line). These independent directions span the tangent space, so the physical function is affine. All integrations by parts can be justified for continuous convex functions by approximation on homothetically contracted polytopes followed by uniform smoothing, or one-dimensional distributional convexity and monotone exhaustion. Equality rigidity uses the nonnegative second derivative measures directly.

## 2. Low-side chart and polynomial expansion

On the low side let \(p_i\ge0,\ \sum_{i=1}^m p_i=1\), \(s,t\ge0,\ s+t\le1\). Write \(u_i=c_i/(a+c_i),v_i=c_i/(b+c_i)\), \(R=\sum p_i u_i,T=\sum p_i v_i\), and map
\[
x_{i+1}=p_i(1-u_i s-v_i t),\quad x_0=Rs,\quad x_1=Tt.
\]
Here \(-\ell=(\sum c_i p_i)(1-s-t)\). Define \(L=a(1-t)+b(1-s)\), \(C=1-s-t\), \(P=\prod_i(a+c_i)(b+c_i)\), \(D_i=ab+c_iL+c_i^2 C\). The volume determinant has numerator
\[
PJ=\sum_i p_i^2 c_i^2\prod_{k\ne i}D_k+
\sum_{i<j}p_ip_jc_ic_j[2ab+L(c_i+c_j)+2Cc_ic_j]\prod_{k\ne i,j}D_k. \tag{1}
\]
To derive it, regard all \(p_i\) as independent temporarily; the sum of the output coordinates equals \(\sum p_i\), so the unconstrained determinant reduces to the chart determinant on that hyperplane. Eliminate the diagonal block \(d_i=1-u_i s-v_i t\). The two remaining rows have diagonal entries \(R+s\sum p_i u_i^2/d_i,\ T+t\sum p_i v_i^2/d_i\), off-diagonals \(s\sum p_i u_iv_i/d_i,\ t\sum p_i u_iv_i/d_i\). Expand their determinant times \(\prod d_i\) and use \(d_i=D_i/[(a+c_i)(b+c_i)]\). The two-index numerator simplifies to (1). The positive determinant and boundary-to-boundary map imply that the interior map is a proper local diffeomorphism onto the convex low interior, hence a one-sheet covering, as both the domain and image are connected and the image is simply connected. The same argument applies to faces, or to their lower-dimensional chart formulas. Pullback is separately convex in \(p\) and \((s,t)\).

The \(p_i=0\) determinant is (1) with \(i\) deleted. For \(s=0\) the determinant has numerator
\(\sum_i p_i c_i\prod_{j\ne i}(b+c_j(1-t))\)
and denominator \(\prod(b+c_i)\); at \(t=0\) swap \(a,b\) and \(s,t\). This follows by the one-row version of the same block elimination.

Scale the low defect by \(P/\lambda\). Its bulk density is \(-(m+1)(m+2)PJ\); \(p_i=0\) density is \(ab\) times the corresponding deleted determinant numerator; \(s=0\) density is the displayed facet numerator times \(w_0\prod(a+c_i)/\lambda\), and analogously for \(t=0\).

Expand these as polynomials in the \(c_i\). Each exponent is \(0,1,2\). For a monomial, let \(I_0,I_1,I_2\) be the index sets of sizes \(z,k,l\), respectively, \(N=k+l,\ m=N+z\), and \(P_1=\sum_{I_1}p_i,P_2=\sum_{I_2}p_i,Q_1=\sum_{I_1}p_i^2\). Remove the common factor \((ab)^z\). Formula (1) gives the volume coefficient
\[
J_e=L^k C^{l-1}P_2(P_1+P_2)+ab L^{k-2}C^l(P_1^2-Q_1). \tag{2}
\]
Omit the first summand if \(l=0\), the second if \(k<2\). Each \(I_0\) facet has the same density \(J_e\); other \(p_i\) facets have zero coefficient. On \(s=0\) the density is \(P_1 A_{k,l}(t)+P_2 B_{k,l}(t)\), where
\[
 A_{k,l}(t)=\sum_{j=0}^{k-1}\binom{k-1}{j}a^{k-j}b^j F_{l+j}(a/b)(1-t)^{l+k-1-j},
\quad
 B_{k,l}(t)=\sum_{j=0}^{k}\binom{k}{j}a^{k-j}b^j F_{l+j}(a/b)(1-t)^{l+k-1-j}. \tag{3}
\]
Omit a density with empty group. For example, to obtain (3), choose the index carrying \(p_i\) in the facet numerator. The double exponents except at that chosen index require a selection in both factors; the remaining single exponents are allocated between the high weight subset and the facet product. Choosing \(j\) of those singles in the high weight gives the indicated binomial factor. At \(t=0\) interchange \(a,b\) and \(s,t\). Thus every coefficientwise problem is explicit. The all-zero monomial has no contributions.

## 3. Remove zero groups and reduce single-group variance

For \(N>0,z>0\), put \(\eta=P_1+P_2\) and normalize active and zero proportions \(y,z'\) separately. The volume chart factor is \(\eta^{N-1}(1-\eta)^{z-1}\); (2) scales by \(\eta^2\) and the side densities (3) by \(\eta\). If \(z\ge2\) use the equiareal inequality in \(z'\) on the \(I_0\) facets, yielding \(z(z-1)\eta^{N+1}(1-\eta)^{z-2}J_e(y)\). Replace the bulk factor \((m+1)(m+2)\eta^2\) by \((N+1)(N+2)\eta\). The difference of the original defect and the reduced one is nonnegative: its radial density equals \(J_e(y)\) times the second derivative of the positive stress \(\eta^{N+2}(1-\eta)^z\), because
\[
K''=\eta^N(1-\eta)^{z-2}[z(z-1)\eta-(m+1)(m+2)\eta(1-\eta)+(N+1)(N+2)(1-\eta)].
\]
For \(z=1\), the \(I_0\) face is the endpoint \(\eta=1\), and the terminal stress slope is \(-1\), giving exactly its boundary contribution. At \(\eta=0\) the slope is zero. For \(z=0\) no reduction is needed. It thus suffices to prove the active defect with \(P_1+P_2=1\) and constant \((N+1)(N+2)\).

For \(k\ge2\), conditional on \(P_1\) and the other coordinates, the single group is a uniform simplex. On its normalized proportions \(y_i\) the identity
\[
\sum_{i<j}(\partial_i-\partial_j)^2\frac{y_i^2y_j^2}{2(k+1)}
=\sum y_i^2-\frac2{k+1}
\]
has zero endpoint boundary flux on each pair chord. Integration by parts against convex pullbacks gives the inequality with this density nonnegative. Thus \(\int(P_1^2-Q_1)G\le\frac{k-1}{k+1}\int P_1^2 G\), and \(P_1^2\le P_1\) since \(G\ge0\). The first term of (2) is proportional to \(P_2\). It now suffices to prove, on the ordinary \(s,t\) triangle, the following two nonnegative-convex-test comparisons (with the opposite side obtained by swapping \(a,b\)):
* Type 2 (\(l\ge1\)): side \(s=0\) weight \(B_{k,l}(t)\), bulk negative density \((N+1)(N+2)L^k C^{l-1}\).
* Type 1 (\(k\ge2\)): side \(s=0\) weight \(A_{k,l}(t)\), bulk negative density \((N+1)(N+2)ab\frac{k-1}{k+1} L^{k-2}C^l\).

## 4. Exact power-chord certificates for \(N\le3\)

Use the chords \(s=h^a q,\ t=h^b(1-q)\) for \(0<h,q<1\). They foliate the triangle: for any positive \(s,t\) the left side \(s/h^a+t/h^b\) decreases continuously to \(s+t<1\). The Jacobian is \(h^{a+b-1}[aq+b(1-q)]\). By homogeneity normalize \(b=1,\ r=a/b\), and let \(X=h^a,Y=h^b,u=1-X,v=1-Y\). Define
\[
Q_q=rq+1-q,\quad L_q=r[q+(1-q)v]+1-q+qu,\quad C_q=qu+(1-q)v.
\]
Bound the convex function by its endpoint linear interpolant on each chord. After multiplying the \(s=0\) endpoint margin by the positive factor \(X\) (and cancelling the common powers of \(b\)), the required type-2 polynomial is
\[
 \sum_{j=0}^k {k\choose j}r^{k-j}F_{l+j}(r)v^{l+k-1-j}
 -(1-u)(N+1)(N+2)\int_0^1 Q_q(1-q)L_q^k C_q^{l-1}\,dq .
\]
Type 1 uses the sum with \(j\le k-1\), binomial \(k-1\), and the integral with multiplier \(r(k-1)/(k+1)\), powers \(L_q^{k-2}C_q^l\). The other endpoint is identical after swapping \(a,b\) (and \(u,v\)). All integrals are exact polynomial integrations. For \(0<r\le1\), the relation \(X=Y^r\) implies
\[
 rv\le u\le\frac{rv}{1-(1-r)v}.
\]
The first follows from concavity of \(Y^r\) and the tangent at 1; the second from weighted harmonic mean \(\le\) weighted geometric mean of \(1,Y\). Hence take \(r=1/(1+R), v=V/(1+V),\theta=Z/(1+Z)\), \(u=rv/[1-\theta(1-r)v]\) with \(R,V,Z\ge0\); the limit \(Z=\infty\) is allowed. The numerator and denominator for \(u\) are \(V(1+Z)\) and \(P_*=(1+R)(1+V)(1+Z)-RVZ>0\). For \(r\ge1\) apply the same envelope with inverse ratio and exchanged \(u,v\).

The attached exact SymPy certificate generator expands the two cleared-denominator polynomials for each of the nine admissible triples \(N\le3\) (two ratio regimes), and asserts all coefficients nonnegative. Numbers of nonzero monomials, in the two regimes, are:
| N | k | l | type | r≤1 | r≥1 |
|--:|--:|--:|--:|--:|--:|
|1|0|1|2|4|2|
|2|0|2|2|23|12|
|2|1|1|2|35|23|
|2|2|0|1|17|23|
|3|0|3|2|68|36|
|3|1|2|2|92|59|
|3|2|1|1|56|59|
|3|2|1|2|108|86|
|3|3|0|1|71|86|

All 18 pass using rational arithmetic; no numerical sampling is involved. Continuity covers endpoints. Type 1 with \(k=1,l=0\) is unnecessary because the bulk is zero; its side coefficients are positive. In particular the degree-one terms in the original \(c_i\) expansion have strictly positive side densities wherever some \(p_i>0\); if the low defect vanishes, these force \(g\) zero on both \(s=0\) and \(t=0\). Every power chord joins these sides, so convexity and nonnegativity force \(g=0\) on the low polytope. The high equality result then yields precisely a nonnegative multiple of \(\ell_+\). This completes the proof for \(m\le3\).

## 5. Exact limitation of this proof route

For \(N=4,k=3,l=1\), type 2, the displayed power-chord margin is **negative** at \(r=1/3,\ X=19/20,\ Y=(19/20)^3\). Its exact value is \(-711062264879/23040000000000\), reproduced in the certificate. Thus the particular separate-angular reduction and these fixed power chords do not establish all-dimensional low-side positivity. This is **not** a counterexample to the capacity theorem or even the unreduced low-side comparison: both the coefficientwise decomposition and the discarded group variance may have surplus. Higher dimensions, other sign patterns in dimension four, independent review, and historical priority remain open.
