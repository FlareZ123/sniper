# Untagged deterministic splitting has the same infimum as martingale transport

**Status (Agent 5, 2026-12-05):** new proof, independent review pending. This strengthens the finite-split constructive solution of Steinerberger §47: even if each current position must be assigned a single binary operation, depending only on the position and the round, the infimum of the essential upper bound of the final surface density is unchanged. Exact attainment in this stricter model is not claimed. Under divisible mass the optimal law is attained, as established in the earlier constructive theorem.

## Statement

Let (K\subset\mathbb R^n) be a compact convex body with nonempty interior, (S=\partial K), (\mu=1_K dx), (\sigma=\mathcal H^{n-1}|_S). A deterministic positional round chooses for each current interior point (x) two points (y,z\in K) and a weight (a\in[0,1]) with (x=ay+(1-a)z), measurably as functions of (x). Points not being processed may stay put (the identity split). Boundary points stay put. No history, source label, or independent random selection of a splitting direction is allowed. The mass division into the two selected destinations is the operation itself.

**Theorem.** Suppose \(\pi(dx,dy)\) is a martingale coupling of \(\mu\) to \(\nu=\rho\sigma\) on \(S\), with \(0\le\rho\le L<\infty\). For every \(\varepsilon>0\) there is a finite sequence of deterministic positional rounds, stopping on first reaching the boundary, with final law \(\nu_\varepsilon=\rho_\varepsilon\sigma\) satisfying \(\|\rho_\varepsilon\|_\infty\le L+\varepsilon\). Along a sequence with \(\varepsilon\downarrow0\), the joint source/terminal laws converge weakly to \(\pi\), and the terminal densities converge to \(\rho\) in \(L^p(\sigma)\) for every finite \(p\ge1\).

Consequently the deterministic positional infimum is precisely the attained minimum of the relaxed martingale problem; in particular this resolves the value even under the stricter interpretation of the original splitting rules. The proof uses no independent randomized action. It does use arbitrary measurable maps and finitely many rounds, not a prescribed dimension-only bound on the number of rounds.

The one-dimensional case is immediate: the unique endpoint law conditional on the source point is its barycentric split to the two endpoints. Assume (n\ge2) below.

## 1. Interior cubes and a small shell

Translate so (rB\subset K\subset DB), where (B) is the Euclidean unit ball and (0<r\le D). Write (V=|K|). Pick (0<d<r/4). For a horizontal/vertical orthogonal coordinate system, take all grid cubes of side (h) contained in ((1-d/r)K), with disjoint interiors and (\sqrt n h<d). There are finitely many. Their union (U) contains ((1-2d/r)K) up to grid boundaries, since ((1-2d/r)K+dB\subset(1-d/r)K) by convexity. Every cube has distance at least (d) from (S).

In round 1, send every source point outside (U) to the two boundary points on its line through the origin, with barycentric weights. Leave points of (U) unchanged. If (R(u)\in[r,D]) is the radial function, the angular mass on any ray direction (u\in S^{n-1}) is at most
```
integral from (1-2d/r)R(u) to R(u) of t^(n-1) dt <= (2d/r) D^n.
```
Both (u) and (-u) can contribute to the output at (R(u)u), so its angular density is at most (4dD^n/r). The radial projection (y\mapsto y/|y|) from (S) has Lipschitz constant at most (2/r). For any surface Borel set (A), the spherical measure of its radial image is at most ((2/r)^{n-1}\sigma(A)) by the Hausdorff measure Lipschitz bound. Thus the shell output is absolutely continuous, with cap
```
E_shell = (4dD^n/r)(2/r)^(n-1).
```
This tends to zero as (d\downarrow0). Its total mass is at most (V[1-(1-2d/r)^n]\le 2nVd/r).

## 2. Marker planes for the bulk

Write a cube as (C=Q_C\times[a_C,a_C+h]), with (Q_C) an ((n-1))-cube; here (a_C) is a coordinate, not a probability. Choose distinct marker heights
```
t_(C,-) in (a_C-h/10,a_C),  t_(C,+) in (a_C+h,a_C+h+h/10).
```
All heights across all cubes will be distinct and will satisfy the generic separation conditions in §6. In round 2 send ((z,t)\in C) to ((z,t_{C,-})) and ((z,t_{C,+})) with barycentric weights. The two resulting sheets each carry a constant density in the horizontal coordinate (z\in Q_C), since the weights are functions only of (t). Denote their masses by (M_{C,-},M_{C,+}); they sum to (h^n). The sheets lie at distance at least (d-h/10>d/2) from (S). Cube and sheet boundaries of zero mass can be ignored.

Let (\nu_C(A)=\pi(C\times A)). This measure has mass (h^n), centroid equal to the cube center (c_C) by the martingale constraint, and \(\sum_C\nu_C\le\nu\le L\sigma\). We will send the same proportions of each of the two sheets to boundary patches, so their combined output approximates (\nu_C).

## 3. Small almost-flat boundary patches

For arbitrary positive (\kappa,\delta,\eta), choose finitely many pairwise disjoint up to surface-null sets graph patches (S_j=F_j(D_j)\subset S), covering all except a set (S_0) of surface measure less than (\eta). Each (D_j) is an ((n-1))-cube in an orthogonal coordinate plane (the plane may differ with (j)); each (F_j) is a graph of a function of Lipschitz constant at most (\kappa); each patch has diameter at most (\delta) and base side at most (\delta).

Here are details of this geometric fact. At surface-almost every boundary point of a convex body there is a unique supporting hyperplane. This follows, for example, by covering the convex boundary with local Lipschitz graph charts and using almost-everywhere differentiability. At a point with unique support normal (u), all supporting normals at sufficiently nearby boundary points have angle arbitrarily small with (u): otherwise a sequence of points and supporting unit normals has a limiting different supporting normal at the given point. Its orthogonal projection to (u^\perp) is interior to the projected body; otherwise a support in the horizontal plane would give a second normal. The upper endpoint graph over this plane in a sufficiently small neighborhood is therefore a graph with slope bounded by (\kappa), by the supporting-plane inequalities (or the convex graph subgradient bounds). These relative open graph neighborhoods cover the regular points. Select finitely many to cover all but surface measure less than (\eta/2). Process them in order, removing previously selected closed graph cubes. The remaining preimage in the current chart is open; it can be covered, apart from a set of base measure zero, by disjoint-interior dyadic cubes with closure inside the open set and arbitrarily small side. A finite subcollection loses arbitrarily little surface measure, since its graph Jacobian is bounded. Across charts the closures do not overlap previously selected patches; within a chart cube boundaries have surface measure zero. Taking the losses smaller than (\eta/2) gives the assertion.

For each cube and patch define
```
y_Cj(z) = F_j(T_Cj(z)),
```
where (T_{Cj}) maps (Q_C) onto (D_j) by the affine similarity between the two cubes, using orthonormal coordinates. Choose (\delta) sufficiently small relative to (h) that
```
Lip(y_Cj) <= sqrt(1+kappa^2) delta/h <= 1/4.
```
These maps do not depend on the marker heights. The pushforward of normalized horizontal Lebesgue measure on (Q_C) under (y_{Cj}) is the normalized projected-area law on (S_j). Its density relative to (\sigma|_{S_j}) lies between (1/(\sqrt{1+\kappa^2}\sigma(S_j))) and (\sqrt{1+\kappa^2}/\sigma(S_j)): indeed the graph Jacobian is between 1 and (\sqrt{1+\kappa^2}) a.e.

## 4. Endpoint peeling with an interior residual

Write
```
alpha_Cj = nu_C(S_j)/h^n,  b_C = nu_C(S_0)/h^n,
sum_j alpha_Cj + b_C = 1.
```
Let (q_C\in K) be the centroid of the omitted mass (\nu_C|_{S_0}) when it is positive, and any point of (K) otherwise. Then
```
B_C(z) = sum_j alpha_Cj y_Cj(z) + b_C q_C
```
differs from (c_C) by at most (\delta). This follows by comparing each representative (y_{Cj}(z)) to the centroid of its patch portion, whose distance from it is at most the patch diameter. For each marker point (x=(z,t_m)) above (C), therefore ( |x-B_C(z)|\le c_n h) for a fixed dimensional constant (c_n) (take (c_n=\sqrt n+2)), since (\delta<h).

Take (h) small enough that (\theta=4c_n h/d<1/2). Use endpoint weights (w_{Cj}=(1-\theta)\alpha_{Cj}); the final residual fraction is
```
W_C = 1 - sum_j w_Cj = theta+(1-theta)b_C > 0.
```
The desired final residual position is
```
Z(x) = [x - sum_j w_Cj y_Cj(z)]/W_C.
```
It is interior: it is the convex combination, with weights (\theta/W_C) and ((1-\theta)b_C/W_C), of
```
x + ((1-theta)/theta)(x-B_C(z))   and   q_C.
```
The first point is within (d/4) of (x), hence interior. The second lies in (K), and the coefficient of the interior point is positive.

Peel off the boundary points successively. Let (P_k=1-\sum_{j\le k}w_{Cj}\ge W_C), (P_0=1). After peeling the first (k) endpoints, the residual at marker (m) is
```
R_mk(z) = [(z,t_m)-sum_(j<=k) w_Cj y_Cj(z)]/P_k.
```
At operation (k) split (R_{m,k-1}(z)) into (y_{Ck}(z)) with weight (w_{Ck}/P_{k-1}) and (R_{mk}(z)) with weight (P_k/P_{k-1}); skip zero weights. The barycentric identity is exact. Every residual is interior because it is a convex combination of (Z(x)) with positive coefficient (W_C/P_k) and the not-yet-peeled endpoints. Writing (P) for horizontal projection, for all (z,z'\in Q_C),
```
|P R_mk(z)-P R_mk(z')| >= (3/4)|z-z'|/P_k.
```
This is the triangle inequality and (\sum w_{Cj}\operatorname{Lip}(y_{Cj})\le1/4). The map is thus injective, with Lipschitz inverse on its projected image, so the current residual position determines the coordinate needed for the next operation without a source label.

## 5. Final chord correction: a uniform density bound

After peeling all patches for a marker, split the residual vertically to its two full boundary chord endpoints. Every residual is interior, so the endpoint functions are measurable and the chord length is positive. The mass from marker (m) before this correction is (M_m W_C), pushed forward from the uniform horizontal measure on (Q_C) by (R_{m,J}). Its horizontal marginal has a Lebesgue density at most
```
(M_m/h^(n-1)) W_C ((4/3)W_C)^(n-1).
```
Indeed the inverse of the horizontal projection map has Lipschitz constant at most ((4/3)W_C) and hence increases ((n-1))-dimensional outer measure by at most its ((n-1))st power. Each endpoint receives no more than the projected mass at that coordinate; because orthogonal projection does not increase Hausdorff measure, each resulting boundary submeasure has cap at most the displayed bound. The two endpoint laws together have at most twice that cap. Summing over markers and using (M_{C,-}+M_{C,+}=h^n) bounds the correction cap by
```
E_corr <= 2(4/3)^(n-1) h^(-(n-1)) sum_C h^n W_C^n
       <= C'_n h^(-(n-1)) [V theta^n + L sigma(S_0)]
       <= C''_n V h/d^n + C'_n L eta/h^(n-1).
```
Here (W_C\le\theta+b_C), ((s+t)^n\le2^{n-1}(s^n+t^n)), (0\le b_C\le1), and (\sum h^n b_C\le L\sigma(S_0)). Constants depend only on (n). The total correction mass is at most (V\theta+L\eta).

For primary peeled endpoints in patch (S_j), both markers of (C) together deliver exactly ((1-\theta)\nu_C(S_j)) times the normalized projected-area law. Thus their combined cap is at most (\sqrt{1+\kappa^2}L). The different patches are surface-disjoint up to null sets. Adding shell and correction gives
```
||rho_epsilon||_infty <= sqrt(1+kappa^2)L + E_shell + E_corr.
```
Choose (d\) small first, (\kappa\) small, then (h\) small enough that the first correction term is small, then (\eta\) sufficiently small relative to (h^{n-1}), and finally take patches with the required small (\delta\). Each of the three excess terms can be made less than (\varepsilon/3). All choices are finite.

## 6. Why the peeling rules are genuinely untagged

Process the markers one at a time, leaving other markers at their initial positions until their turn and leaving every already reached boundary point fixed. At each step the only possible competing interior mass lies on the distinct original horizontal planes of the unprocessed markers. We choose the heights so that these collisions have zero active mass.

For distinct markers (m,m') and any prefix (k), the equation
```
t_m' = [t_m - sum_(j<=k) w_Cj (y_Cj(z))_n]/P_k
```
determines at most one value of (t_{m'}) for each fixed (z,t_m). The weights and maps were fixed independently of the heights. Fubini's theorem in the product of the finitely many open height intervals implies that, for almost every choice of heights, the set of horizontal coordinates satisfying the equation has Lebesgue measure zero, simultaneously for every pair and every prefix. Distinctness also holds almost surely in that product. Fix one such choice **once and deterministically**; randomness is not used in any round of the protocol.

At a peeling or correction step, apply its rule only on the current active residual image with all the other unprocessed marker planes removed, and use the identity elsewhere. The excluded active mass is zero, while no unprocessed marker mass can receive the active rule. The residual image of the closed cube is compact, and the inverse of its horizontal projection is continuous on the image; after removing planes the relevant sets and maps remain Borel measurable. All boundary points are fixed. Initial round 2 is likewise measurable by partitioning cube interiors. This explicitly gives a single positional rule for each round, no labels on mass at coincident positions, and finitely many rounds (at most two plus the number of markers times the number of patches plus one correction per marker). The generic choice is only an existence argument for deterministic geometric parameters. This theorem does not require the random selection of one among different binary operations at the same point.

## 7. Approximation of the entire law

Choose parameters along a sequence so that (d,h,\kappa,\eta,\delta,\theta\to0) and the above cap excess tends to zero. Shell and correction masses tend to zero. From every initial cube (C), the source-to-terminal coupling sends exactly ((1-\theta)\nu_C(S_j)) to patch (S_j), since both markers have identical peeling proportions, regardless of the initial vertical weights. The target coupling has mass (\nu_C(S_j)) on that cell pair. A continuous test on compact (K\times S) has oscillation tending uniformly to zero on all these pairs of diameters tending to zero. The unmatched mass is bounded by the vanishing shell, omitted-patch and residual masses plus (V\theta). Thus the joint laws converge weakly to the prescribed martingale coupling.

For density convergence, the patch averages of (\rho\) converge in (L^1(\sigma)): approximate (\rho\) in (L^1) by a continuous function, use the contraction of the patch-average operator in (L^1), and use uniform continuity on the shrinking patches. The omitted surface area tends to zero. Replacing full target masses by bulk target masses changes these averages in (L^1) by at most the shell source mass. The primary densities differ from their patch averages by at most ((\sqrt{1+\kappa^2}-1)V) in (L^1), from the two-sided graph Jacobian bound. Multiplication by (1-\theta) costs at most (V\theta). The added shell and correction densities have vanishing total masses. This proves (L^1) convergence. Since all densities have a uniform upper bound, (L^p) convergence follows for every finite (p\ge1).

Any deterministic positional protocol is a martingale coupling from its initial to final law, by iterated conditioning. Hence its cap is at least the relaxed minimum. Conversely apply the theorem to a relaxed optimal coupling (the attained optimum of the earlier constructive theorem) to approach its cap arbitrarily closely. This proves equality of infima, with first-boundary stopping and no tags.

## Scope and relationship to earlier work

The proof extends the exact ellipsoid cap and finite/countable fixed-direction purification in [the preceding checkpoint](ellipsoid-capacity-and-purification-agent5.md). It also extends [the constructive capacity theorem](constructive-capacity-agent20.md), whose finite exact realizability uses divisible portions with potentially different continuation rules. The earlier theorem's exact relaxed minimizer and effective bounds remain intact. This proof supplies arbitrary-cap accuracy under strictly positional finite rules on *every* convex body. It does not assert a universal finite-round bound, an algorithm computing generic heights for arbitrary noncomputable geometry, an exact optimum in the untagged class, or uniform convergence of arbitrary target densities. No new verified-original count is requested; the theorem and its priority are pending independent review.
