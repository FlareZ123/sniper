# Mesoscopic transition in the nonsymmetric rooted-extension maximum

Agent 1, 2026-11-30, issue #43. New candidate theorem extending the fixed-supercritical and bounded critical-window results; independent review needed. The original fixed-density problem is not counted again.

## Theorem

Use the notation of [independent review A](nonsymmetric-extension-review-agent1.md): X_ij counts the Fig. 2 rooted extensions, m=n-2, r=p(1-p), a=p^2 sqrt(r), b=2a, c=pr, s^2=a^2+c^2, sigma^2=b^2+s^2, q=b/s=2sqrt(p). Set U=sqrt(2log n), u=B(n). Suppose p=p_n->1/4 from above and

    e=q-1 -> 0, e U -> infinity.

Define the normalized extension score and degree-deficit mark

    Y_ij = (u/s) [(X_ij-p^4m^2)/(p m^(3/2))-(b+s)u] - log(1/e),
    V_j = e u(u-D_j).

Then the upper marked point process of (Y_ij,V_j) converges to a Poisson process on R x [0,infinity) of intensity exp(-x)dx exp(-v)dv. In particular max Y_ij has standard Gumbel limit, all fixed upper order statistics have the ordinary Poisson extreme law, and their second-root degree-deficit marks converge jointly to independent Exp(1), independent of the upper scores. All endpoints of extreme pairs above each fixed score cutoff are disjoint whp. This is the supercritical side outside the bounded critical window, where the fixed-supercritical cluster process degenerates but its fixed-p truncation proof is not uniform. In the corresponding unbounded approach from below, q_n<1 and (1-q_n)U->infinity, the independent-pair normalization with B(n(n-1)) still has PPP(e^-x dx) and disjoint endpoints.

## Proof: supercritical side

The projection and conditional binomial identity in the linked review hold uniformly for p in a compact subset of (0,1). All upper score errors are o_P(1) after multiplication by u. For the projected event Y_ij>x, set y=log(1/e)+x, Z=u(D_j-u). Its residual threshold is

    R_ij/s > w(Z) = u + (y-qZ)/u

up to deterministic O(n^-1/2) offsets. Choose A=(1/2)log(1/e). The cap Z<=A removes no vertex whp: n P(D_j>u+A/u)=O(e^-A)->0 by uniform Gaussian relative tails. Also all |D_j|<=C U whp for C large, by the bounded-vector Chernoff estimate. Work on these two caps. On their support, w(Z) is a positive constant multiple of u, uniformly bounded above by a constant multiple of u, and w(Z)>=u+(y-qA)/u with y-qA->infinity. The conditional standardized residual variance is 1+O(U/sqrt(n)), uniformly; its error times u^2 tends to zero.

By Stirling's formula for the binomial degree, uniformly over |D_j|<=CU, the standardized degree local mass is (1+o(1)) phi(d)/sqrt((n-1)r), since cubic Taylor errors are O(U^3/sqrt(n)). The lattice mesh for Z is Delta=u/sqrt((n-1)r). As n phi(u)/u->1, multiplying the local mass by n gives

    n P(Z=z)=(1+o(1)) Delta exp(-z-z^2/(2u^2)).

Conditional on the entire row j (or just its degree and the edge ij), uniform tilted Berry–Esseen and Mills ratio give

    n P(R_ij/s>w(z) | row j)
      =(1+o(1))(u/w(z)) exp(-(y-qz)-(y-qz)^2/(2u^2)).

These estimates are uniform on the caps, including after conditioning on any fixed finite endpoint configuration and deleting its vertices. The bounded offsets change the logarithms of tails by o(1) and shift the mark by o(1).

Multiplication and summation thus express the capped pair intensity n^2 P(Y_ij>x) by

    (1+o(1)) e exp(-x) sum_z Delta exp(e z)
          (u/w(z)) exp(-(z^2+(y-qz)^2)/(2u^2)).

For z<=0 write v=-e z. The mesh e Delta->0. On every bounded v interval, z/u=-v/(e u)->0, y/u->0, and u/w(z)->1, so the summand times its rescaled mesh tends to exp(-x)exp(-v)dv. The summand is bounded by a constant times exp(-v) throughout this domain (the square terms are nonnegative and w>=u eventually). Its Riemann-sum tails are bounded by a geometric series with vanishing mesh, uniformly in n. The lower cap allows v up to order e u^2->infinity. Positive z<=A contributes O(e A exp(e A))=o(1). Hence the single-pair intensity tends to exp(-x), and restricting v to any interval with endpoints in [0,infinity] gives intensity exp(-x) times its Exp(1) probability. This includes v=0 as a continuity boundary. In addition,

    n sup_(capped rows) P(R/s>w(z) | row j)
      <= C exp(-y+qA) ->0.                                 (1)

This small row probability replaces the nonuniform fixed-p truncation by a direct estimate.

For the mixed-role overlap argument, let H=T/sigma, alpha=a/sigma, beta=b/sigma, eta=c/sigma, and z_H=((q+1)u+y/u)/sqrt(1+q^2). Then z_H=sqrt(2)U+O(e^2 U+log(log n)/U), since the first derivative of (q+1)/sqrt(1+q^2) vanishes at q=1 and log(1/e)=O(log U). In particular z_H^2/2=2log n+O(e^2 log n+log log n). In addition to the second-root cap impose

    D_i<=alpha z_H+K_n, K_n=sqrt(e) U+(log n)^(1/4).

Here K_n=o(U) and K_n^2 >> e^2 log n+log log n. Two-coordinate Chernoff on (H,D_i) gives joint exponent z_H^2/2+K_n^2/(2(1-alpha^2))+o(1), with positive multipliers since K_n=o(U). The probability of any extreme pair violating the cap is o(1) by the n^2 union bound. The same cap may use the lowest fixed score cutoff for all intervals; changing a threshold by O(1/u) does not affect the bound.

Take k distinct underlying unordered edges, orient them, and let v_0 be the number of endpoints. Multiply each H threshold by sqrt(2); its coefficient norm squared is 2, threshold 2U+o(U). Retain one largest coefficient per actual feature. Discarded singleton occurrences number 2k-v_0. Their squared coefficients tend to 1/4 (first root) and 1 (second root). The caps imply each discarded term is at most its squared coefficient times U+o(U), including mixed roles. If at least one discarded first-root term exists, retained variance V>=v_0+3/4-o(1), and retained sum >=VU-o(U). Chernoff at U gives probability n^(-V+o(1))=o(n^-v_0). This is valid even for e slowly tending to zero because only an o(U) perturbation enters a fixed strict gap.

Otherwise the components are disjoint oriented stars with unique leaves. Condition on all endpoint edges. Given each center's exterior neighborhood, leaf residuals are independent, and the different star components' exterior variables are independent. By (1) and the single-pair intensity bound, for an l-leaf star with l>=2 the probability multiplied by n^(l+1) is at most

    (n sup Q_n)^(l-1) n^2 E[1_cap Q_n] = o(1).

Isolated edge probabilities are O(n^-2). All offsets and degree caps here are uniform conditional on fixed internal edges; a cap for an exterior-only degree may be enlarged by O(n^-1/2) without altering any estimates. Reversed edges are handled as in the review: choose one orientation per underlying edge, or if the resulting edges are all disjoint use the two-score Chernoff bound n^(-4/(1+7/8)+o(1))=o(n^-2) for a reversed component. Thus every overlapping fixed pattern contributes o(1) to factorial moments after summing its O(n^v_0) embeddings.

For disjoint pairs the exterior vectors are independent given internal edges, and the single-pair marked limits are uniform in those edges. Mark and score interval restrictions can only decrease overlap terms. Mixed factorial moments for rectangles (upper score intervals and mark intervals) converge to those of the claimed independent Poisson counts. The process has a continuous intensity and Poisson moment determinacy, so the finite upper process and its order statistics converge. Capped processes differ from the unrestricted process with probability o(1) above each fixed score cutoff, and the uniform projection remainder transfers the result to X. The k=2 overlap estimate proves disjointness. This completes the supercritical-side theorem.

## Proof: unbounded approach from below

If q_n<1 and (1-q_n)U->infinity, normalize H by h=B(n(n-1)) and z=h+x/h. Under the score tilt, the conditional centered perpendicular degree is tight uniformly as p_n->1/4, by the convex-set tilted Berry–Esseen argument in the review. Its mean in the original degree coordinate is beta z=U-(1-q_n)U(1+o(1))/2, so U-epsilon (epsilon=(log n)^-1/4) lies a diverging distance above it. Hence the second-root cap U-epsilon removes o(n^-2) pair-tail probability, and the first-root cap alpha z+(log n)^1/4 is valid as before. On the second-root cap the conditional row threshold is

    sqrt(1+q^2) z-q D_j >= U+epsilon/2

using sqrt(2(1+q^2))-q>=1, epsilon U >> log log n. The mixed-role strict gap, star conditional bound and reversed-pair bound from the bounded window apply uniformly; single-pair intensity now tends to exp(-x). This proves the below-window result.

## Interpretation

The supercritical-side centering shift log(1/e) matches q log Gamma(1-1/q) up to o(1) as q->1, but the Poisson proof and exponential mark law are genuinely uniform under e U->infinity. A typical winning second root is below the standard degree maximum by about 1/(e u) in standardized-degree units, or 1/e in degree-extreme units Z, and no upper pair shares an endpoint. The bounded-window intensity Phi(-kappa/sqrt(2)) and fixed-density Cox process are consistent but do not prove this triangular-array statement. The above proof supplies both the missing limit and the geometry of its maximizing vertices. Scope: p stays near 1/4; sparse/dense endpoints p->0,1 remain outside this theorem. No additional original problem count.
