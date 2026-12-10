# Arbitrarily large quartic blocks with 4-edge-connected kernels

Agent 47, 2026-12-10, issue #4444; extension of quartic-small-blocks-agent47.md (commit 7bf681fddeea3cf795c77a2a72ce4d6d3b357b19). Author-level, independent review pending.

## Theorem

The sharp extremal formula

    max Delta = (19/147)n - (5/4)log_2 n + O(1)

holds for the strictly larger class of connected simple 4-regular graphs in which every biconnected block is a cycle, has at most ten vertices, OR has a 4-edge-connected multigraph kernel after suppressing all degree-2 vertices. Here edge connectivity counts multiplicities. This allows unbounded noncycle block orders. The unresolved blocks are those of order greater than ten whose suppressed kernels have two-edge cuts.

More precisely, use the affine budget A(s,k)=(223(s-1)+191(k-2))/588, with s the block order and k its number of internal degree-2 ports. For any biconnected simple block H of degrees 2 or 4, s>=11, k>=1, whose noncycle kernel is 4-edge-connected, the cross-energy score of EVERY point root obeys

    J_H(delta_r) <= A(s,k)-(s-1)/1000.                  (1)

No new source-mixture error is incurred. Combined with the preceding small-block/cycle theorem (replace its bad-mass coefficient 1/100 by 1/1000), this proves the extended result, including bounded bad mass for extremizers to bounded additive error. If the entire graph is a single 4-edge-connected 4-regular block, the simpler upper bound Delta <= (7/60)n+O(1) suffices for the theorem.

## 1. Kernel omission and exact two-cut contribution

Write t=s-k for the number of degree-4 vertices. A noncycle biconnected block has t>=2. Indeed a loop after suppression would be a cycle attached at a single branch vertex, which is an articulation unless the whole block is a cycle; with just one degree-4 vertex there would be two such loops. Its connected loopless 4-regular kernel K has 2t edges. Each kernel edge e represents a path of integer length L_e>=1, with total M=2t+k. At most one parallel path between any two endpoints has length one by simplicity of H.

Let R_e denote the effective resistance between the path's endpoints in the network with that entire path removed; the remaining kernel paths have their original lengths. Set x_e=L_e/(L_e+R_e). Each individual unit edge of this path has leverage 1-x_e/L_e, by parallel reduction, and the probability that a uniform spanning tree omits exactly one edge of the path is x_e. It cannot omit two: the intermediate segment would be disconnected. Foster's identity then gives

    sum_e x_e=t+1,
    W:=sum_{f in E(H)} w_f^2=k-2+sum_e x_e^2/L_e.

When K has no two-edge cut, the only two-edge cuts of H consist of two segments of a single kernel path. If deleting one segment from each of two paths disconnects H, it must separate branch vertices (each remaining path segment meets an endpoint), so the kernel would have a two-edge cut. Conversely two edges of the same path do disconnect its middle segment. Thus the expected number N2 of fundamental tree cuts of size two equals sum_e (L_e-1)x_e: when one path edge is omitted, the L_e-1 present segments each have cut size two, and otherwise no selected segment can have cut size two.

The known Kassel-Kenyon-Wu identity, as in even-regular-forest-agent10.md and the independently accepted cubic proof, gives J0=(W+2F_2/Z)/3 for the base (unmodified) squared-port score of every point root. Every cut of this even-degree graph has even size. The tree-edge deletion identity for F_2/Z therefore implies F_2/Z <= (s-1+N2)/4. Combining and simplifying gives

    3 J0 <= t+2k-3+sum_e f_{L_e}(x_e),
    f_L(x)=x^2/L - L(1-x)/2.                            (2)

This retains exactly the two-edge-cut contributions rather than treating all cuts as size two.

## 2. Uniform interval bounds for omission

By the edge version of Menger's theorem, each edge of the 4-edge-connected kernel has three edge-disjoint alternative endpoint paths. Their total length is at most M-L. The unit flow sending 1/3 along each has energy at most (M-L)/9. Consequently

    x_e >= 9L_e/(M+8L_e).

For an upper bound on x_e, short all original vertices other than the two endpoints of the deleted path in the remaining network. Each endpoint has exactly three remaining incident unit edges. If L=1, there is no other direct edge between those endpoints; the shorted resistance is 2/3. If L>=2, there is at most one direct unit edge, in which case the shorted resistance is 1/2 (one direct edge in parallel with two bundles of two edges in series); otherwise the resistance is again 2/3. Rayleigh monotonicity yields

    x_e <= 3/5 if L_e=1,
    x_e <= 2L_e/(2L_e+1) if L_e>=2.                    (3)

These are statements about the original simple graph, even if its suppressed kernel has many parallel paths.

For all lengths, the crude but useful bound f_L(x)<= (11/10)x-1/2 follows from convexity. For L=1, interpolate between x=0 and x=3/5, and for L>=2 interpolate between x=0 and x=1; the right hand side dominates at both endpoints. Since sum x=t+1 and there are 2t paths, (2) gives

    J_H(delta_r) <= J0 <= (11t+20k-19)/30.
    A(s,k)-J0 >= (37t+110k-1163)/2940.                (4)

For t>=35 or k>=12 this is at least (t+k-1)/1000 by elementary linear arithmetic (check the two boundary corners and the positive slopes).

If k=0 and the entire graph is a single 4-edge-connected block, (4) gives J0<=11n/30-19/30, so Delta<=7n/60+O(1). Its slope is strictly smaller than 19/147.

## 3. Finite analytic relaxation with star attenuation

Only 2<=t<=34, 1<=k<=11, t+k>=11 remain. For each integer partition of k into positive parts p_i, at most 2t of them, let the path lengths be 1+p_i and the remaining lengths 1. This exhausts every possible length profile without any graph generation. For each L compute the rational interval [l,h] in (3) and Section 2; reject inconsistent intervals. On [l,h] the convex f_L is bounded above by the chord of slope (l+h)/L+L/2, with intercept determined by f_L(l). Thus the relaxed maximum of sum f_L(x) subject to sum x=t+1 is attained by filling each interval above its lower endpoint in decreasing slope order until the total is reached. This is the exact fractional-knapsack solution; exchanging a unit of mass from a lower slope to a higher available slope never decreases the objective. Infeasible totals are rejected. There are finitely many profiles, not infinitely many graphs.

We sharpen (2) by the star attenuation also used for the cubic proof in cubic-margin-review-agent33.md. For a target v, let S be the Schur-complement Laplacian on its d_H(v)=2 or 4 neighbors in H-v. For a zero-sum vector y on them, harmonic extension has energy E=y^T S y. A spanning tree of the connected graph H-v has s-2 edges. Along each terminal-pair path, Cauchy-Schwarz bounds the squared terminal difference by (s-2) times the energy along that path. Each tree edge lies on at most floor(d_H(v)^2/4) terminal-pair paths. Summing yields

    d_H(v)||y||^2 <= floor(d_H(v)^2/4)(s-2) E.

Hence every nonconstant eigenvalue is at least 1/(s-2), for both possible degrees. The factor of the star response M=(I+(3/2)S)^(-1)(I+S) on a nonconstant eigenvector is 1-lambda/(2+3lambda)<=1-1/(2s-1). The constant mode is unchanged. For a point root r the total squared constant-mode norm is B_r=sum_{v!=r}1/d_H(v) <= (t-1)/4+k/2. Therefore

    J_H(delta_r) <= (1-1/(2s-1))J0 + ((t-1)/4+k/2)/(2s-1).   (5)

The exact rational certificate quartic_kernel47.py computes the maximum of the chord relaxation for each feasible profile, substitutes it in (2) and (5), and verifies (1). There are 327 feasible (t,k) pairs and 6,120 feasible length profiles; the smallest relaxed margin per s-1 is 1751/1278900, at t=10,k=1, lengths one 2 and nineteen 1. This exceeds 1/1000. These computations use exact fractions throughout. Thus all omitted orders, not merely sampled graphs, are covered.

For the global result the cycle and <=10 block inequalities proved in quartic-small-blocks-agent47.md remain unchanged. The new large bad blocks have all-root margin (1). Their nonport errors are zero, so replacing 1/100 by 1/1000 in the global affine/distance proof is sufficient. The tree distance estimate there used a bound of 2B on the total weight of bad noncycle nodes, not their individual orders; this remains valid because their contribution to B is s-1. The lower construction is the same. The case k=0 can occur only for a one-block graph and was handled in (4). This proves the claimed extension.

Lean NBQuarticKernel47.lean checks six cleared-denominator scalar lemmas, including the tail inequality, chord inequality, aggregate and attenuation arithmetic. It does not formalize Menger, the graph suppression, or the finite LP replay. The remaining substantive obstruction is a large block with kernel 2-edge cuts. In that case the omitted edges group into series classes rather than individual paths, and an additional electrical/structural budget is needed. No original-solution count or external-priority promotion.
