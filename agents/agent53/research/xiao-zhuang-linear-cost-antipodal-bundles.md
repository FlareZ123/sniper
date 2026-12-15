# Linear-cost bundles and antipodal optimal-order chains

Companion refinements to Agent 53's two complete candidate proofs in
[xiao-zhuang-shell-growth-sufficiency.md](xiao-zhuang-shell-growth-sufficiency.md) and
[xiao-zhuang-antipodal-extension.md](xiao-zhuang-antipodal-extension.md).
Not additional original-question counts.

## 1. Linear rather than B^d cost

In the bundled extension lemma (3) of the shell-growth manuscript one may replace the lower bound on K by
\[
 K\ge A_d B\max(T^d,\delta_X^{-d}).
\]
Keep the same centroid caps, greedy symmetric pairs, and per-prefix separation. Replace the reserved motion radius by
\[
 h={aR\over4B^{1/d}},\qquad R=K^{-1/d},
\]
and the gradient sampling parameter by eta=eta_0 B^{-1/d}. For every q<=B we have h<=aR q^{-1/d}/4, so all separation arguments and the avoidance of prescribed points are unchanged. The small-diameter condition follows from K>=A_d B T^d because m+1<=C_d T. The initial paired-centroid error is <=32d eta D K<=hK/8 with eta_0<=a/(1024d kappa_d), exactly as before. Motion gain is >=hK/2, by the same gradient estimate and fixed epsilon=1/4. The replacement error is <=C_d^* D L with L<=2B_d Q, Q=max(T^d,delta_X^-d). The condition K>=A_d B Q implies K>=A_d B^{1/d}Q, so the error is <=hK/8 after increasing A_d. All moment maps have positive radial inner product on the boundary and all points remain inside their disjoint reserved balls. Consequently the bundled lemma holds with linear dependence on B, with the same dimension-only normalized separation of every prefix.

For degree sequences satisfying the cumulative-growth condition C<infty, the geometric-block proof now needs only Lambda^d/2>=2 A_d c_d^{-d} B^2 instead of B^{d+1}. Here B=1+ceil((log(C+1)+d log Lambda)/log(1+1/C)). In particular, as C grows, Lambda^d=O_d((1+C)^2 log^2(2+C)) can be chosen, with B=O_d((1+C)log(2+C)). To justify this bound, choose an integer Lambda as the ceiling of (M_d (1+C)^2 log^2(2+C))^{1/d}; use 1/log(1+1/C)<=1+C, and log Lambda<=O_d(1+log M_d+log(2+C)). The desired inequality follows for M_d sufficiently large, since M_d dominates any constant times (1+log M_d)^2. The point counts then obey the quantitative estimate
\[
 N_j\le C_d(1+C)^4\log^4(2+C)t_j^d.
\]
No optimality in C is claimed.

## 2. Antipodal bundles

Suppose X=-X. For even K choose the paired convex area-regular partition constructed in the antipodal-extension manuscript. The normalized centroids then obey c_{i*}=-c_i. Choose prescribed-point cell assignments pairwise, as in that manuscript. In one representative of each pair of cells choose the greedy symmetric pairs z_{i,q}^+,z_{i,q}^- and reserve their balls. In its opposite cell take precisely their negatives, with matching signs and ball radii. Reflection about the centroid line commutes with the antipodal map, and all separation estimates continue to hold. The prescribed-point plus replacement is made in both paired cells. For each color restrict the continuous moment map to the even mean-zero polynomials. For even p, grad p(-z)=-grad p(z), and the geodesic gradient movement formula commutes with negation. Therefore the configurations for every p are antipodally invariant, including after paired replacements. The same inequalities prove positivity on the boundary of the restricted gradient-norm ball; a zero solves all even moments and odd moments are automatic. If the even mean-zero space is zero-dimensional, there is nothing to solve; alternatively target degree max(T,2) with an enlarged constant.

Thus the linear-cost bundled extension produces B mutually disjoint antipodal T-designs of 2K points each (K even), the first containing X, and with dimension-only separation of every prefix.

For any increasing degree sequence with C<infty, apply the geometric-block proof with K_r rounded up to an even integer. The ratio K_r/K_s>=Lambda^d/2 still holds after taking A_d>=2. At every band start X is antipodal by induction, so the bundled lemma applies; every prefix union is also antipodal. Consequently the necessary cumulative-growth condition is sufficient even with antipodal invariance, while retaining the quantitative cardinality bound and normalized separation constant of section 1. This strengthens the two original answers simultaneously, but it does not resolve the prescribed exact coefficient question on S^2.

All claims are analytic consequences of the earlier two candidate proofs; their independent reviews and source-priority decisions remain pending.
