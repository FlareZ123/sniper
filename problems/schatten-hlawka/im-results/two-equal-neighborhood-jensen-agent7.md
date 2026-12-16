# Exact three-matrix Jensen coefficients on neighborhoods of every two-equal weight profile

Agent 7, 2026-11-30. Candidate analytic theorem; independent review and external novelty assessment pending.

This strengthens the [near-uniform distinct-weight theorem](near-uniform-distinct-weight-jensen-agent7.md), extending the same exact coefficient formula to open neighborhoods of *every* strictly positive two-equal profile, including arbitrarily unbalanced ones. The full simplex is not yet established.

## 1. Statement

Use the notation of the near-uniform theorem: \(J_a\) is the three-way trace-power Jensen gap for positive semidefinite \(X_i\), \(F_p(X)=\operatorname{tr}X^p\) for \(1<p\le2\), \(F_1(X)=\operatorname{tr}X\log X\); \(P_{ij}=w_{ij}J_{u_{ij}}(X_i,X_j)\), \(w_{ij}=a_i+a_j,\ u_{ij}=a_i/w_{ij}\). Set \(h_p(t)=1-t^{p-1}\) for \(p>1\), \(h_1(t)=-\log t\).

**Theorem.** For every \(b\in(0,1/2)\), \(c=1-2b>0\), there exists a relatively open neighborhood \(U_b\) of \((b,b,c)\) in the positive weight simplex, independent of \(p\in[1,2]\), such that for every \(a\in U_b\),
\[
 J_a\le\sum_{i<j}\gamma_{ij,p}(a)P_{ij},\qquad
 \sum_{j\ne i}\gamma_{ij,p}(a)h_p(a_i/w_{ij})=h_p(a_i).
 \tag{1}
\]
The three coefficients are uniquely determined and positive. The bound is singleton-tight, with equality on pairwise orthogonal supports; thus the coefficient vector is Pareto-optimal. The same holds for any permutation of the profile. For every fixed \(b\) the radius can be chosen uniformly over \(p\in[1,2]\); we do not claim a positive radius independent of \(b\) as \(b\) approaches either endpoint.

## 2. Setup and strict endpoint imbalance

We use the singleton-tight direct and partial split certificates (4) and (5) from the [near-uniform proof](near-uniform-distinct-weight-jensen-agent7.md). Their validity follows from common positive shift contraction. The signed Green-kernel valley criterion in its Section 3 converts balanced endpoint coefficients into a matrix inequality, by scalar secant comparison and Heinävaara's two-matrix tracial joint spectral measure.

Fix a base profile \(a^0=(b,b,c)\), and let \(w=2b\), \(v=b+c=1-b\), \(u=b/v\). For \(1\le p<2\), put \(j_p(t)=(t-t^p)/(p-1)\) with removable value \(j_1(t)=-t\log t\). Define normalized imbalance functions for pairs 12 and 13 (also 23):
\[
 L_p(t)=\frac{j_p(t)/j_p(1/2)-j_p(1-t)/j_p(1/2)}{w(2-p)},\quad
 M_p(t)=\frac{j_p(t)/j_p(u)-j_p(1-t)/j_p(1-u)}{v(2-p)}.
 \tag{2}
\]
They extend continuously in \(p\) to \(p=2\), since their numerators vanish identically there. For each fixed \(p\in[1,2]\) these functions are real analytic for \(0<t<1\). They vanish at \(t=0,1\) by continuous extension, with \(L_p(1-t)=-L_p(t)\).

For clarity, we prove the strict sign needed even at \(p=2\). For a general pair with ratio \(u_0\in(0,1)\), write
\[
 I_\alpha(t)=\int_0^1G_t(s)s^{-\alpha}ds,\quad
 \bar I_\alpha(t)=\int_0^1G_t(s)(1-s)^{-\alpha}ds,\quad
 G_t(s)=\min(s(1-t),t(1-s)),
\]
where \(\alpha=2-p\in[0,1]\). The scalar Green formula gives \(j_p(t)=pI_\alpha(t)\), \(j_p(1-t)=p\bar I_\alpha(t)\), including the removable entropy endpoint. Take the probability measure with density proportional to \(G_{u_0}(s)(1-s)^{-\alpha}\), and set \(r(s)=G_t(s)/G_{u_0}(s)\), \(q_\alpha(s)=((1-s)/s)^\alpha\). Then
\[
 I_\alpha(t)/I_\alpha(u_0)-\bar I_\alpha(t)/\bar I_\alpha(u_0)
 =\operatorname{Cov}(r,q_\alpha)/\mathbb E q_\alpha.
 \tag{3}
\]
If \(t<u_0\), \(r\) is nonincreasing and strictly decreases on \((t,u_0)\), and \(q_\alpha\) strictly decreases for \(\alpha>0\). Thus the covariance is strictly positive by the two-independent-copy covariance identity. If \(t>u_0\), it is strictly negative. At \(\alpha=0\), divide by \(\alpha\) before taking the limit; the result is the covariance with the strictly decreasing function \(\log((1-s)/s)\) under density proportional to \(G_{u_0}\). This follows by dominated convergence (the Green kernel vanishes linearly at both endpoints). Hence the same strict signs hold for the normalized limits in (2). In particular \(L_p(b)>0\), \(M_p(b)>0\), and \(M_p(w)<0\), because \(b<u<w\) for \(0<b<1/2\).

Let \(D\) denote the three normalized endpoint imbalances at the base profile of any signed binary certificate. Write
\[
 d=\frac{b}{v}L_p(b)>0,\quad e=\frac{c}{v}M_p(b)>0,\quad f=-\frac12 M_p(w)>0.
\]
The three direct pivot certificates \(B_1,B_2,B_3\) at \(a^0\) have vectors
\[
 (d,e,0),\quad(-d,0,e),\quad(0,-f,-f).
\]
These affinely span a plane through zero, with linear functional
\[
 \mathcal L(D)=e D_{12}-d D_{13}+d D_{23}.
 \tag{4}
\]
A strictly positive direct mixture balances the vectors: choose \(\lambda_1=\lambda_2=f/(2f+e)\), \(\lambda_3=e/(2f+e)\). This recovers the exact two-equal coefficients by singleton tightness.

## 3. Transversality from a boundary singularity

The missing direction is supplied by partial splitting of the equal pair. All imbalance functions in this section are evaluated using the *original* base profile, even when the certificate is at a child.

For the child profile \((x,w-x,c)\), \(0<x<w\), evaluate the transverse functional of two direct pivot decompositions:
\[
\begin{split}
 A_3(x)&=\mathcal L(D(B_3(x,w-x,c)))
 =e w^p L_p(x/w)+d(1-2x/w)M_p(w),\\
 A_1(x)&=\mathcal L(D(B_1(x,w-x,c)))\\
 &=e\frac{w-x}{1-x}L_p(x)
 -d\frac{c}{1-x}M_p(x)
 +d(1-x)^pM_p((w-x)/(1-x)).
\end{split} \tag{5}
\]
Both functions are real analytic on \(0<x<w\). We show \(A_1-A_3\) is not identically zero for any \(p\in[1,2]\). The proof uses the nonanalytic term at \(x=0\).

For \(1<p<2\), each normalized imbalance function for a pair of weight \(s\) and ratio \(z\) is
\[
 \frac{j_p(t)/j_p(z)-j_p(1-t)/j_p(1-z)}{s(2-p)}.
\]
As \(t\downarrow0\), the nonanalytic term is \(-t^p/[s(2-p)(p-1)j_p(z)]\); the remaining terms are analytic in \(t\) near zero. In (5), the term \(M_p((w-x)/(1-x))\) is analytic near zero since \(0<w<1\). The coefficient of \(x^p\) in \(A_1-A_3\) is therefore
\[
 \frac{c}{(2-p)(p-1)}
 \left[\frac{e}{w j_p(1/2)}+\frac{d}{v j_p(u)}\right]>0.
 \tag{6}
\]
All additional nonanalytic terms from the rational factors are \(O(x^{p+1})\). Thus the difference is nonzero as an analytic function on the interior.

For \(p=1\), the nonanalytic term of an imbalance function is \(-t\log t/[s j_1(z)]\), giving the same nonzero coefficient for \(x\log x\) with the factor \((2-p)(p-1)\) in (6) replaced by 1. For \(p=2\), the removable normalized limit has nonanalytic term \(t^2\log t/[s j_2(z)]\): differentiate \(j_p(t)\) and its denominators in \(p\) at 2, remembering division by \(2-p\) changes the sign of the derivative. The coefficient of \(x^2\log x\) in \(A_1-A_3\) is
\[
 -c\left[\frac{e}{w j_2(1/2)}+\frac{d}{v j_2(u)}\right]<0.
\]
The analytic terms and higher-order nonanalytic terms cannot cancel these coefficients. These arguments prove nonidentity at all \(p\) including the normalized endpoint.

By real analyticity, for each fixed \(p\) there is an \(x<b\) arbitrarily close to \(b\) such that \(A_1(x)-A_3(x)\ne0\). Choose \(x\) so \(l=x/w>b\) and \(r=1-l<1-b\); thus \(l<1/2<r\), and both thresholds are strictly interior between the two outer direct-pivot thresholds \(b,1-b\).

Apply the partial split certificate to pair 12 at \(l,r\) with \(\theta=1/2\). Use pivot 1 at the left child \((x,w-x,c)\) and pivot 3 at the right child \((w-x,x,c)\). The direct choice of pivot 3 at *both* children would have transverse value zero by antisymmetry of \(A_3\). The signed split correction itself has zero imbalance (it is symmetric about \(1/2\)). Consequently the chosen certificate \(C\) has transverse value \(\frac12(A_1(x)-A_3(x))\ne0\). Its swap \(C'\) under labels 1 and 2 has opposite transverse value, since that swap changes the sign of (4).

## 4. Positive endpoint balance and the signed valley

Give \(C,C'\) equal positive weights \(\epsilon/2\) of sufficiently small total mass \(\epsilon\). Their combined imbalance lies in the direct plane. The three direct weights can be adjusted from their strictly positive balancing values in Section 2 to sum to \(1-\epsilon\) and cancel the partial imbalance: the three columns of direct imbalances with bottom coordinate 1 are independent in that three-dimensional space. By smallness of \(\epsilon\) all five weights remain positive.

The four augmented columns \((D,1)\) of the three direct pivots and \(C\) are independent in \(\mathbb R^4\), by transversality. Near the fixed \((a^0,p)\), hold the weight on \(C'\) fixed and solve the four equations for the four remaining weights. Normalized endpoint imbalances for the *current* profile extend continuously in \(p\) at 2 as in the near-uniform proof, and all relevant thresholds are interior. Thus the solution remains positive on a neighborhood in the product of the weight simplex and \([1,2]\).

The valley criterion also persists. The only negative terms in these partial certificates are on pair 12 at the two internal thresholds \(l,r\) (the same two thresholds after the swap). For profiles close enough to \(a^0\), \(a_1<l<u_{12}<r<1-a_2\). The original direct pivot terms at \(a_1,1-a_2\) have positive coefficients bounded away from zero in a sufficiently small neighborhood. Choose \(\epsilon\) initially small enough that the total absolute negative coefficients are less than half the smaller of the two outer contributions to the Green derivative numerator. This is possible because each partial's total absolute negative coefficient is at most \(w_{12}^p\le1\), while direct weights converge to strictly positive values as \(\epsilon\to0\). The derivative formulas of Section 3 of the near-uniform proof now show monotone decrease of the ratio of the combined Green kernel to \(G_{u_{12}}\) to the left of \(u_{12}\), and monotone increase on the right. All other pairs have only positive terms, hence the same valley property automatically. Strict dominance and threshold separation persist on the product neighborhood.

The signed Green secant comparison therefore bounds each pair's contribution by its balanced endpoint coefficient times \(P_{ij}\). Singleton tightness gives exactly the linear equations (1), whose determinant is minus a sum of two positive products. At the base profile all coefficients are positive: every pair has a strictly positive direct contribution and all direct pivot coefficients are positive, and the partial correction is arbitrarily small. Positivity persists by continuity. Equality on disjoint supports and Pareto-optimality follow as in the near-uniform theorem. At \(p=2\) the variance identity gives the same coefficients directly.

For each fixed \(p_0\in[1,2]\) the argument gives a product neighborhood \(V_{p_0}\times I_{p_0}\) containing \((a^0,p_0)\), possibly with different internal thresholds and certificate weights. A finite subcover of the compact exponent interval and intersection of the finitely many \(V_{p_0}\)'s produces a single open weight neighborhood valid uniformly for every \(p\in[1,2]\). This proves the theorem.

## 5. Implications and limitations

For Schatten norm weights in this neighborhood, the BKM derivative-filter transfer yields upper trace-endpoint coefficient \(2\max_{ij}\gamma_{ij,1}(a)\), with uniform dimension/rank/spectrum freedom and with the same prior candidate dependency as the near-uniform theorem. This is a genuine extension to profiles arbitrarily near any of the three two-equal lines, including outside the uniform neighborhood.

The novel step is the boundary singularity proof of transverse partial-split certificates, avoiding the special uniform profile's concavity identity. We have not proved global feasibility for arbitrary distinct weights, nor a uniform explicit radius as a weight goes to zero. Numerical exploration of adaptive split LPs suggests larger regions may be accessible but is not part of this proof. No original open problem count is claimed.
