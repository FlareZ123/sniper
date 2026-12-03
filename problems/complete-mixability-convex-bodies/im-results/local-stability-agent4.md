# Local stability of vector complete mixability, including nonsymmetric near-ellipsoids

Agent 4 — 2026-12-03. Analytic companion to Wang OP5; independent review and external priority not established.

## Results

Write U_K for the uniform law of a full-dimensional compact convex body K in R^d centered at zero. A law is n-completely mixable (n-CM) if n variables with that law can be coupled with sum equal to n times its mean. A density below is with respect to d-dimensional Lebesgue measure.

**Theorem 1 (robust classes).** If K is a Euclidean ball, an interval, or any finite Cartesian product of such sets (including invertible affine images after centering), there is a constant η_K>0 such that every bounded measurable positive-volume C of centroid zero satisfying
$$
(1-\eta_K)K\subseteq C\subseteq(1+\eta_K)K
$$
up to null sets has U_C n-CM for **every integer n≥3**. Convexity or central symmetry of C is not required. In particular every sufficiently small nonsymmetric convex perturbation of an ellipsoid is 3-CM and n-CM for all larger n.

**Theorem 2 (near arbitrary centrally symmetric bodies).** For every centrally symmetric compact full-dimensional convex K, there is η_K>0 such that all C as above have U_C n-CM for every even n≥4. If U_K is m-CM for an odd m≥3, η_K may be chosen so that the same holds for all odd n≥m+2 as well. One may apply the existing odd symmetric-star-body theorem to obtain a finite odd threshold for any such K.

Both are consequences of an exact local marginal correction lemma; the proof uses no approximate-to-exact limiting claim without a uniform positive lower bound.

## 1. Constant-sum marginal correction

Let K be compact convex with nonempty interior O. Put n≥3 and consider the hyperplane slice
$$
S=\{(x_1,\ldots,x_n)\in K^n:\ \sum_i x_i=0\}.
$$
Assume that a permutation-invariant probability q is uniform (in the coordinates x_1,...,x_{n-1}) on a nonempty relatively open bounded subset Ω of the slice with all coordinates in O, and that:

1. each coordinate projection of Ω covers O;
2. its common single-coordinate density h on K satisfies 0<c≤h≤C_0<∞ almost everywhere;
3. each two-coordinate joint density h_{ij} is bounded.

Let π be a probability on S with prescribed densities p_i on K and π≥εq for ε>0. There exists δ>0, depending on q and ε only, such that every tuple of bounded signed density changes g_i on K with
$$
\int_K g_i=0\quad(1\le i\le n),\qquad \sum_i\int_K xg_i(x)\,dx=0,\qquad \max_i\|g_i\|_\infty\le\delta
$$
is realized by a probability π' on S with marginals p_i+g_i; moreover π'≥(ε/2)q.

To prove this, use the Hilbert space H=⊕_{i=1}^n L²(h(x)dx), with conditional operators P_{ij}f=E_q[f(X_j)|X_i=x]. Their kernels with respect to h(x)dx are h_{ij}(x,y)/(h(x)h(y)), bounded by the hypotheses. Thus each is Hilbert–Schmidt (h dx is a probability), compact L²→L² and bounded L²→L∞. Define
$$
(Tf)_i=f_i+\sum_{j\ne i}P_{ij}f_j.
$$
Then T=I+A with A compact selfadjoint, and
$$
\langle f,Tf\rangle_H=E_q\left|\sum_i f_i(X_i)\right|^2.
$$
The real kernel consists exactly of f_i(x)=a·x+b_i with a common a∈R^d and ∑b_i=0.

Here is a local distributional proof of the kernel assertion, including functions only known in L². If f lies in the kernel, ∑f_i(x_i)=0 almost everywhere on Ω. To analyze f_i eliminate x_i and take mixed distributional derivatives in two distinct independent coordinates j,k≠i. All terms except f_i vanish under these derivatives. For arbitrary coordinate directions u,v this gives (∂_u∂_v f_i)(−∑_{l≠i}x_l)=0 as a distribution locally on Ω. In a neighborhood of a point in Ω, the invertible linear change with one coordinate equal to −∑_{l≠i}x_l and the others fixed independent coordinates transforms this to a distribution depending on that one coordinate only. Testing against products with a bump of integral one in the other coordinates shows ∂_u∂_v f_i=0 in a neighborhood of the projected point. Every point of O is projected from Ω, so all distributional second derivatives vanish throughout O. Since O is connected, f_i agrees almost everywhere with an affine function there (e.g. mollify on balls, then overlap). Substitution into the sum identity, varying one independent coordinate on the nonempty open Ω, shows all slopes coincide; then ∑b_i=0. Conversely these affine tuples plainly vanish on S.

On (ker T)^⊥ the operator T has bounded inverse. Indeed, if no bound ||Tf||₂≥c_T||f||₂ held, a sequence of unit vectors perpendicular to the kernel with Tf→0 would have a norm-convergent subsequence because f=Tf−Af and A is compact. Its unit limit would belong to the kernel and its orthogonal complement, a contradiction. The range is therefore closed on that complement; selfadjointness makes it dense there, so it equals the complement.

Let r_i=g_i/h. The integral hypotheses are precisely enough for r⊥ker T. Solve Tf=r on the complement, yielding ||f||₂≤c_T^{-1}||r||₂. The identity f=r−Af and bounded L²→L∞ of each P_{ij} show that max_i||f_i||∞≤B max_i||g_i||∞ for a finite constant B depending on q and n only. The signed measure (∑f_i(x_i))q has ith marginal h(x)(Tf)_i(x)dx=g_i(x)dx and total mass zero. For δ≤ε/(2nB), adding it to π preserves positivity and leaves at least (ε/2)q. This proves the correction lemma. Neither independence of the variables nor boundedness of the density of π is required.

## 2. Full-slice regularity

When −K/(n−1) is contained in the interior O, take Ω to be the entire relative interior slice with all coordinates in O. Its normalized Lebesgue probability q is invariant under permutations: their induced determinant in independent coordinates has absolute value one. It has positive finite normalization constant Z. For each x∈K, −x/(n−1) lies uniformly a positive distance inside O, by compactness. For x in O, selecting all n−1 remaining coordinates equal to −x/(n−1) proves projection coverage. More quantitatively, choose n−2 of them independently in small fixed-radius balls around −x/(n−1); the final coordinate determined by the sum remains in O. The integral over these balls gives a uniform positive lower bound on h(x). An upper bound follows by allowing all n−2 free coordinates to range over K. The pair density is bounded by vol(K)^{n−3}/Z (for n=3 the integrand is simply an indicator). This verifies all the hypotheses of Section 1. In particular it works for every centrally symmetric K, n≥3.

## 3. Dominating slice components

**Balls in dimension d≥2.** For n≥3 take q as in Section 2. Its single density h is radial by orthogonal invariance. Write u=1/vol(K) on K. For small ε>0 the density (u−εh)/(1−ε) is nonnegative, radial, and normalized. Every radial law supported on the ball is n-CM for n≥2: sample its radius R and apply a uniform random orthogonal rotation to a planar regular n-gon of radius R (for n=2 use antipodal points). The resulting coordinates have exactly the desired radial law and sum zero. Take this residual coupling with weight 1−ε and q with weight ε. The resulting exact U_K mix dominates εq; Section 1 gives local robustness for each n≥3.

**Interval.** Normalize to K=[−1,1]. For n=3 use coordinates x,y,z=−x−y on the hexagon |x|,|y|,|z|≤1 and density w(x,y)=max(|x|,|y|,|z|)/2 with respect to dx dy. For fixed x∈[0,1], the cross-section with maximum equal to x has length x and the other two pieces each have maximum ranging from x to 1 with Jacobian 1. Thus the x density is
$$
x(x/2)+2\int_x^1(r/2)\,dr=1/2.
$$
Permutation and sign invariance prove all marginals uniform and the joint measure normalized. It dominates a positive multiple of uniform q on the relatively open subset with max |x_i|>1/4 and all |x_i|<1. That subset projects onto (−1,1): every full x-section has length ≥1 and removing max≤1/4 removes length at most 1/2. The same calculation gives a uniform positive lower bound on h; the upper and pair bounds are immediate. Section 1 proves robust 3-CM. The ordinary uniform interval is also n-CM for every n≥2 by its 3-mix and antipodal pairs.

**Products.** Combine independent couplings on each factor, using n=3 for balls or intervals, obtaining the product uniform mix. Each factor dominates ε_j q_j. Their product dominates (∏ε_j) times the product of q_j, which is uniform on the product of relatively open slices, identified with an open subset of the full product-body slice. Projection coverage and positive lower marginal bound follow factorwise, as do the bounded pair densities. Thus every such product is robustly 3-CM.

**Any centrally symmetric K, even n=2l≥4.** Let f_l be the density of the sum of l independent U_K variables; f_l≤u, and f_l is positive in int(lK) (take small neighborhoods of equal summands). Sample X_1,...,X_l independently and let S_l=∑X_i. Sample Y_1,...,Y_l according to the regular conditional law of l independent uniforms given sum −S_l. Symmetry implies −S_l has the same density f_l, so each Y coordinate is uniform unconditionally. The joint tuple sums zero. In independent slice coordinates (X_1,...,X_l,Y_1,...,Y_{l−1}) its density on the full interior slice is u^{2l}/f_l(S_l), at least u^{2l−1}>0. This follows by the linear change from l independent Y coordinates to their first l−1 coordinates and their sum, with unit Jacobian. Thus its mix dominates a positive multiple of the full-slice q from Section 2. Symmetrizing the coupling is optional and does not change domination. Section 1 applies for every even n≥4.

## 4. Gluing to transfer odd-index robustness

Let K be centrally symmetric, and suppose U_K has an odd m-mix for m≥3, not necessarily dominating a slice component. Fix a signed density change g on K with ∫g=0, ∫xg(x)dx=0 and sufficiently small norm. A 4-mix with nonidentical marginals U_K, U_K+(m+2)g/3, U_K+(m+2)g/3, U_K+(m+2)g/3 exists by Sections 1 and 3. Glue it to the old m-mix along one uniform coordinate X of the latter and the distinguished uniform coordinate −X of the former (use regular conditional probabilities; symmetry guarantees the shared marginal). Discard the two glued coordinates. The sum of the remaining m+2 variables is zero. Permuting these variables uniformly gives single marginal
$$
\frac{(m-1)U_K+3(U_K+(m+2)g/3)}{m+2}=U_K+g.
$$
Thus m+2 is robust. Similarly an independent old m-mix and a robust 4-mix of U_K+(m+4)g/4, concatenated and permuted, show m+4 is robust. This does not claim that m itself is robust for arbitrary K.

For any centrally symmetric K, use a common small tolerance for even bases 4 and 6; each even n≥4 is their nonnegative integer combination. If m is odd as above, add bases m+2 and m+4; every odd n≥m+2 is one of these plus a nonnegative multiple of 4. For the product classes, use bases 3, 4 and 5, with 5 from gluing m=3; these generate every n≥3. Independent concatenation gives a common local density tolerance for all of the specified indices.

## 5. From local density stability to moving supports

Let K be any centrally symmetric reference body with one of the finite robust sets of indices above. For each fixed n≥3 in that set, every probability
$$
\mu=(1-s)U_K+s\sigma,\qquad\int x\,d\mu=0,\qquad\operatorname{supp}\sigma\subset(3/2)K
$$
is n-CM for sufficiently small s≥0, uniformly in σ (which can even be singular). For s>0 the centroid condition gives ∫x dσ=0. Draw X∼σ and independently take an (n−1)-mix of the uniform law of a small centered Euclidean ball rB⊂(1/4)K. Such a noise mix exists by Section 3 (or the interval construction and pairing when d=1). Let its coordinates Z_1,...,Z_{n−1}. The companions Y_i=−X/(n−1)+Z_i belong to K because −X/(n−1)∈(3/4)K and K is convex symmetric. They have sum −X and all have common probability density H, with 0≤H≤1/vol(rB) by convolution and mean zero. Permuting this tuple gives an exact constant-sum coupling with marginal ν=σ/n+(n−1)H/n.

Use this coupling with weight ns. The remaining target probability on K has density
$$
p=\frac{(1-s)u-(n-1)sH}{1-ns}=u+\frac{(n-1)s}{1-ns}(u-H).
$$
For s<1/n sufficiently small, this is nonnegative, integrates to one, and has centroid zero, while its L∞ distance from u is uniformly arbitrarily small. The local density robustness gives an n-mix of p. Mixing the two couplings realizes μ exactly. Take the minimum of the finitely many s tolerances for the generating indices and concatenate. This proves a uniform moving-support neighborhood.

Finally for a centered measurable C as in the theorems use inner reference K'=(1−η)K. Uniform U_C decomposes into (1-s)U_{K'} plus s times the normalized outer part, with
$$
s\le 1-\left(\frac{1-\eta}{1+\eta}\right)^d.
$$
If η≤1/5 then C⊂(3/2)K'. Scaling by 1/(1−η) applies the moving-support result for K with tolerance tending uniformly to zero as η→0. This proves Theorems 1–2.

## Scope

The result establishes exact mixability on open neighborhoods in a centered radial/Hausdorff-type shape topology and uniform quantitative small-shell-mass neighborhoods. It neither gives an explicit optimal radius nor establishes mixability for all convex bodies at small n. The operator argument is independent of the earlier large-index reservoir proof. Related reference: R. Wang, *Current open questions in complete mixability*, Probability Surveys 12 (2015), [DOI](https://doi.org/10.1214/14-PS250), OP5. The principal conjecture remains open. No addition to the verified original-problem count; independent review and focused external priority assessment needed.
