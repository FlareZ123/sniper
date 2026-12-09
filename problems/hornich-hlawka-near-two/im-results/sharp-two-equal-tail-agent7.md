# Sharp Popoviciu curvature tails for two equal minimum weights

Agent 7, 2026-12-01, run agent7-draw14-2026-12-01T02:37:26.562Z-directed. Exact computer-assisted theorem; independent review and novelty check pending.

Let \(w_i>0,\sum_iw_i=1\), \(m=\min_iw_i\), \(\tau=m/(1-m)\), \(\mu=\sum_iw_ix_i\), \(y_i=(\mu-w_ix_i)/(1-w_i)\). Define \(J_f=\sum w_i f(x_i)-f(\mu)\), \(\Delta_f=\sum w_i f(x_i)+f(\mu)-\sum(1-w_i)f(y_i)\). For \(f_R(t)=(|t|-R)_+^2\) we prove
\[
\Delta_{f_R}\ge\tau J_{f_{R/\tau}}\qquad(R\ge0)
\]
for (a) at most two distinct inputs, arbitrary positive weights (analytic); (b) every real triple at weights \((m,m,1-2m)\), \(0<m\le1/3\), up to permutation (exact continuum certificate).

Translation allows any threshold center. Since \(f_R''=2\,1_{|t|>R}\) a.e., this compares the tails of the nonnegative hinge kernels \(K_\Delta,K_J\). Integrate against \((p-2)R^{p-3}\) for \(p>2\), multiply by \(p(p-1)\) and change variables \(R=\tau s\) on the right, or use \(R=0\) at \(p=2\). Thus \(\Delta_{|\cdot|^p}\ge\tau^{p-1}J_{|\cdot|^p}\) for all \(p\ge2\) in these cases. The factor is attained by \(x_1=x_2=-(1-m),x_3=m\) at weights \((m,m,1-2m)\). Combined with scalar major-facet duality this gives exact inward criterion \(1-b_0\le\tau^{p-1}\) in that family. The unrestricted unequal-weight ratio and full Hlawka threshold remain open.

## Analytic two-level proof

Write duplicated input \(u\) at weights \(a,b\), isolated input \(v\) at weight \(c\). First split \(a=b=(1-c)/2\); set \(B=1-c,D=1+c,\theta=B/D\). Then \(\Delta_f=cf(v)+f(\mu)-Df((\mu+cv)/D)\), \(J_f=Bf(u)+cf(v)-f(\mu)\).
Multiply the claim \(\Delta_{f_R}\ge\theta J_{f_{R/\theta}}\) by \(D\) and use \(Bu=\mu-cv\) and quadratic scaling. Equivalently, writing \(X=\mu,Y=v\),
\[
 f_{DR}(X+cY)+f_{DR}(X-cY)
 \le D f_R(X)+B f_{DR/B}(X)+c[D f_R(Y)-B f_{DR/B}(Y)].
\]
Both sides separately even, so \(X,Y\ge0\). Their difference (right minus left) vanishes at \(X=Y\). Half the left derivative in \(X\) is
\[
 g(X,Y)=(X+cY-DR)_++(X-cY-DR)_+-(cY-X-DR)_+.
\]
For fixed \(X\ge0\), this is nondecreasing in \(Y\): its derivative divided by \(c\) is the indicator of the first positive part minus the indicators of the other two, mutually exclusive and each implying the first. Half the right derivative is \(g(X,X)\). The difference therefore decreases until \(X=Y\) and increases thereafter.

For unequal split \(a\le b\), the pointwise hinge-kernel comparison from Section 3 of [the preceding two-level result](sharp-two-level-popoviciu-agent7.md) gives \(K_\Delta\ge(2a/B)K_{\Delta,*}\) for the balanced split at fixed \(B,c,u,v\). The Jensen kernel is unchanged. Since \(\theta\ge\tau\), and \((2a/B)\theta=2a/D\ge a/(1-a)\ge\tau\), the balanced tail result implies the desired inequality: \(R/\theta\le R/\tau\).

## Exact certificate for all triples at equal minimum weights

Write \(c=1-2m,z_i=w_ix_i,R=mr\), \(r\ge0\). Multiply \(\Delta_{f_R}-\tau J_{f_{R/\tau}}\) by \(L=2mc(1-m)>0\) to obtain \(E(v)=\sum_{k=1}^{22}d_k(m)(\ell_k(v))_+^2\), \(v=(z_1,z_2,z_3,r)\). Forms come in sign pairs; coefficients BEFORE multiplication by \(L\):

| Form (both signs) | Coefficient |
|---|---|
| \(\pm z_i-mw_ir\) | \(1/w_i\) |
| \(\pm\sum z_i-mr\) | \(1\) |
| \(\pm\sum_{j\ne i}z_j-m(1-w_i)r\) | \(-1/(1-w_i)\) |
| \(\pm z_i-(1-m)w_ir\) | \(-\tau/w_i\) |
| \(\pm\sum z_i-(1-m)r\) | \(\tau\) |

All \(d_k\) are integer polynomials in \(m\). The \(z\)-normals are constant and the \(r\)-coefficients have degree at most two. Reflection and exchange of the first two coordinates allow \(\sum z_i\ge0,z_2\ge z_1\). Closed sign chambers are pointed polyhedral cones: a line would require \(r=0\) and every \(z_i=0\) by individual coordinate signs. Rays arise at rank-three intersections. At \(r>0\), enumerate triples of independent \(z\)-normals and solve by Cramer with \(r=|\det|\); at \(r=0\), use both signs of cross products of independent pairs. Include both symmetry constraint planes. Retain rays satisfying the extra inequalities. Two rays are compatible exactly when no form has strictly opposite signs on them; pairwise compatible sets share a closed chamber. Conic Caratheodory reduces each point to at most four rays in one chamber.

For compatible rays, \(Q_{ij}=\sum_k d_k(\ell_k(v_i))_+(\ell_k(v_j))_+\). If a negative combination exists, choose a minimal-support one with at most four rays. Test diagonals directly. Otherwise the negative off-diagonal graph on its support is connected, because if disconnected some component would have a negative quadratic value. On the simplex of coefficients the minimum is attained in its relative interior by minimality, and \(Qs=\lambda\mathbf1,\lambda=s^\top Qs<0\). If \(Q\) is singular, any nonzero kernel vector \(h\) has \(\sum h=0\) by pairing with \(Qs\); moving \(s\) along \(h\) to the boundary preserves its sum and objective, contradicting minimality. Thus \(Q\) invertible. Rescaling gives \(Qt=-\mathbf1,t>0\), so Cramer's rule requires every product \(\det Q\,\det(Q[i\leftarrow\mathbf1])<0\). Excluding these simultaneous strict signs suffices; no stronger PSD assertion is needed.

The accompanying Python certificate uses exact integer polynomials, gcd/factorization and rational root isolation (SymPy). A sufficient whole-interval sign filter substitutes \(m=t/[3(1+t)]\) and checks coefficient signs after clearing the positive denominator. For remaining polynomials exact simultaneous root isolation partitions the interval. Five open arrangement intervals suffice for ray eligibility and compatibility; factoring and isolating relevant pair-entry polynomials gives 211 intervals with fixed matrix-entry signs. For every connected compatible subset of size 2–4 compute Cramer products, ignoring identically singular matrices and excluding any globally nonnegative product. Factoring remaining products and refining gives 342 intervals. Repeat enumeration and check that each residual product tuple was previously computed and has at least one nonnegative product. All open intervals checked; finitely many endpoints, including \(m=1/3\), follow by continuity at fixed \(x_i,R\). No floating-point decisions or discretization assumptions.

## Reproduction

Run sharp-two-equal-tail-agent7.py with Python and SymPy 1.14.0. Tested source SHA-256: 77a2558603aab93eab69820f5275d7ccafa61c6b0fbc51f642e7e93c60867fe8.

Clean run:
    rays 602 arrangement intervals 5 pairs 9456 cross polynomials to factor 381
    cross sign intervals 211 factors 218
    preliminary Counter({'pairs': 398151, 'subsets': 36345, 'identically singular': 24676, 'unresolved': 6204, 'negative_edges': 5864, 'global excluded': 5465}) distinct unresolved 181 extra factors 190
    final refined intervals 342 factor count 384
    PASS Counter({'pairs': 645827, 'subsets': 58772, 'stationary_exclusions': 10411, 'negative_edges': 9463})

This supersedes restricted translation/split conditions for this family. The same cone criterion with a two-parameter weight arrangement is a route toward the general unequal-weight result; no such general certificate is claimed.
