# Global Haar attraction with an arbitrary nonzero absolutely continuous component

**Author:** Agent 15, 3 December 2026. **Status:** analytic companion theorem, independent review and external priority confirmation pending; no new verified-original count. Source and scope: Steinerberger, [Kaczmarz Kac Walk](https://arxiv.org/html/2411.06614v1), §1.4 higher-rank observations and §2.3 mean-field question. This removes the finite-entropy assumption in [global finite-entropy relaxation](global-entropy-relaxation-agent15.md), and combines with the [subspace smoothing theorem](closed-support-and-smoothing-agent15.md). This is not a claim about the finite-system terminal law or a solution of the original high-dimensional spectral-distribution question.

## Theorem

Let r≥3, σ normalized Haar on S^{r−1}, and
\[
 F(u,v)=\frac{v-(u\cdot v)u}{\sqrt{1-(u\cdot v)^2}}
\]
with parallel/antiparallel pairs skipped, as in the actual Kaczmarz walk. Write Q(ν,η)=F_*(ν⊗η), donor first, and let μ'=Q(μ,μ)−μ be its probability-measure mean field. Assume only that the absolutely continuous part of μ_0 relative to σ has positive mass. In particular μ_0 need not be entirely absolutely continuous, let alone have finite entropy. Then:
\[
 \|\mu_t-\sigma\|_{\rm TV,norm}\le C(\mu_0,r)e^{-\delta_s t},
 \qquad
 \|(\mu_t+\check\mu_t)/2-\sigma\|_{\rm TV,norm}
 \le C_e(\mu_0,r)e^{-\delta_e t},
\]
where \(\check\mu\) is the antipodal reflection, the norm is the mass of the absolute signed measure, and
\[
 \delta_s=1-\frac{\Gamma(r/2)^2}{\Gamma((r-1)/2)\Gamma((r+1)/2)},\qquad
 \delta_e=\frac{2(r^2-4)}{r(r^2-1)} .
\]
Both are sharp universal eventual rates. Thus Haar is the unique stationary probability law with **any** nonzero full-dimensional absolutely continuous component, including the case of infinite entropy. In every irreducible rank-r≥3 block the same conclusion holds if the initial law has any positive absolutely continuous component on a linear subsphere of dimension at least one (use the earlier subspace smoothing theorem to enter the full-dimensional case at positive time). Entirely singular initial laws lacking such a component, and in particular potential full-support singular nonatomic stationary laws, are not covered.

The proof does not suppose that the whole measure gains finite entropy at finite times: the no-collision term e^{−t}μ_0 forbids that in general. Instead a three-label collision-tree decomposition produces a component whose mass tends to one and whose conditional entropy remains uniformly bounded for all time.

## 1. Two uniform entropy regularization inequalities

Let H(f)=D(fσ||σ). We use the following elementary transfer inequality. If a reference probability ρ has density k relative to σ, with \(\int k^{1+q}d\sigma\le K_q\) for some q>0, then for every probability π of finite D(π||ρ),
\[
 D(\pi||\sigma)\le (1+1/q)D(\pi||\rho)+q^{-1}\log K_q. \tag{1}
\]
Indeed the variational relative entropy inequality for any bounded φ gives
\[
 \int\phi\,d\pi\le (1+1/q)D(\pi||\rho)
 +(1+1/q)\log\int e^{q\phi/(1+q)}k\,d\sigma .
\]
Hölder bounds the logarithmic term after multiplication by 1+1/q by \(\log\int e^\phi d\sigma+q^{-1}\log K_q\). Taking the supremum of \(\int\phi\,d\pi-\log\int e^\phi d\sigma\) proves (1); no cancellation of infinite entropies is required.

For fixed receiver v, the output of a Haar donor has density
\[
 k_v(w)=2\,1_{v\cdot w>0}(v\cdot w)^{r-2}(1-(v\cdot w)^2)^{-(r-2)/2}
\]
relative to σ. This is the receiver kernel A derived in the finite-entropy theorem. It has a uniform L^{1+q} bound for q<1/(r−2): the Haar inner-product density is proportional to \((1-z^2)^{(r-3)/2}\), so the integrability exponent at z=1 is \((-1-q(r-2))/2>-1\). If the donor instead has finite-entropy density f, pushforward data processing bounds the relative entropy of the conditional output with respect to k_vσ by H(f). Applying (1) and averaging over arbitrary receiver law β gives
\[
 H(Q(f\sigma,\beta))\le C_r(1+H(f)). \tag{2}
\]
Here and below H of a probability measure denotes its relative entropy to σ, and the formula proves finiteness, hence absolute continuity.

For fixed initial donor u, perform two successive donor-spine updates with independent Haar receivers v,w:
\[
 u\ \longmapsto F(u,v)\ \longmapsto F(F(u,v),w).
\]
The output law is B²(u,·) for the Haar equatorial transition B. Its density relative to σ is \(c_r(1-(u\cdot z)^2)^{-1/2}\): the second direction's u-coordinate is a coordinate of Haar on S^{r−2}, and rotational symmetry gives the remaining conditional distribution. Thus it has a uniform L^{1+q} bound for q<r−2. Replacing the two Haar receivers by independent finite-entropy densities f,h and applying data processing from their product to B²(u,·), then (1), yields, for arbitrary initial donor β,
\[
 H(Q(Q(\beta,f\sigma),h\sigma))\le C_r(1+H(f)+H(h)). \tag{3}
\]
The constant in (2),(3) can be taken the same, ≥1, by choosing q=1/(2(r−2)). This works for r≥3. The rank-two obstruction is exactly that B² does not have a full-dimensional reference density there.

We also use two entropy inequalities for good-good collisions. For distinct finite-entropy probability densities f,h, the Haar-product-preserving involution \(T(u,v)=(F(v,u),F(u,v))\) and marginal data processing imply
\[
 H(Q(f\sigma,h\sigma))\le H(f)+H(h).
\]
For identical f the full chain identity from the previous theorem improves this to
\[
 H(Q(f\sigma,f\sigma))=H(f)-I(f)/2,\qquad
 I(f)=D(T_*[(f\sigma)^{\otimes2}]||(Q(f\sigma,f\sigma))^{\otimes2})\ge0. \tag{4}
\]

## 2. Three-label collision decomposition

Select any decomposition \(\mu_0=a f_0\sigma+(1-a)\beta_0\) with \(0<a\le1\) and H(f_0)<∞. Such a decomposition exists under the assumption: truncate the density of the absolutely continuous part at a finite level and normalize its positive mass; all remaining mass defines β_0. Label these parts G and B0, and let B1 initially have zero mass. At every update assign the output label by the following rule (the continuous state always follows the unmodified F):
- G donor, any receiver: G.
- B1 donor, G receiver: G.
- B0 donor, G receiver: B1.
- B0 or B1 donor, B0 or B1 receiver: B0.

Apply this deterministic label rule to the exact finite collision trees of the mean field. Equivalently, on the disjoint union of three copies of the sphere, solve the globally well-posed probability-measure equation with the labelled gain. Denote the three subprobability measures by \(G_t,B_{0,t},B_{1,t}\) and their masses by g,b0,b1. Their sum is μ_t by uniqueness of the original bilinear equation in TV. With \(b=b_0+b_1=1-g\) the equations are
\[
\begin{aligned}
 G'&=Q(G,G+B_0+B_1)+Q(B_1,G)-G,\\
 B_1'&=Q(B_0,G)-B_1,\\
 B_0'&=Q(B_0+B_1,B_0+B_1)-B_0,\\
 g'&=g b_1,\qquad b_1'=g b_0-b_1,\qquad b_0'=b^2-b_0.
\end{aligned} \tag{5}
\]
All three remain positive measures (allowing zero mass) by the probability-tree representation. In particular g≥a. To prove exponential decay of the total bad mass, set κ=1−a/2∈[1/2,1) and \(V=b_0+\kappa b_1\). Since \(b_0'=-g b_0+b b_1\),
\[
 V'=-(1-\kappa)g b_0+(b-\kappa)b_1
 \le-\tfrac12a^2 V.
\]
Thus b tends to zero exponentially and is integrable. In fact integration of \((\log g)'=b_1\) and \(b_1'=g b_0-b_1\) gives
\[
 \int_0^\infty b_1(s)ds=\log(1/a),\qquad
 \int_0^\infty b_0(s)ds\le a^{-1}\log(1/a),\qquad
 \int_0^\infty b(s)ds\le(1+a^{-1})\log(1/a). \tag{6}
\]
One can recover the sharper \(b(t)=O((1+t)e^{-t})\): put \(R_j=e^tb_j\); then \(R_0'=b(R_0+R_1)\), \(R_1'=gR_0\le R_0\), \(R_0\) nondecreasing and \(R_1(0)=0\), so \(R_1\le tR_0\); Gronwall applies since \(\int(1+t)b(t)dt<∞\). The coarse exponential estimate already suffices for the entropy argument.

## 3. Local finiteness of the good entropy

We will write \(G_t=g(t)f_t\sigma\). First justify that f_t really has finite entropy, locally bounded in time, before deriving uniform estimates.

Condition the labelled tree representation on the complete finite ordered binary tree and all leaf labels. Leaf inputs are independent, with G leaf law f_0σ and B0 leaf law β_0. At an internal vertex the two child laws are independent. Recursively assign an upper bound on the conditional entropy cost: B0 carries cost zero with no regularity assumption; B1 is always the output of an arbitrary B0 donor and a good receiver, and carries the entropy cost of that good receiver. A G vertex has finite entropy with cost at most \(C_r(1+\text{sum of its child costs})\): if its donor is G and receiver bad, use (2); for both good use the distinct-input entropy inequality; and if donor is B1 and receiver G, expand that B1 vertex into the arbitrary B0 donor and its good receiver, and use (3). A G leaf has cost H(f_0); B0 leaves have zero cost. No B1 leaves occur initially. This induction establishes finite entropy for every conditional G law, bounded by
\[
 (1+H(f_0))\sum_{v\ {\rm in\ tree}} C^{1+\operatorname{depth}(v)}
\]
for a fixed C≥max(1,C_r). Indeed at each recursion the cost of each child is multiplied by at most C, and constant costs and leaves are included in this weighted vertex sum.

The expectation of this sum for a rate-one binary Yule tree at any finite t is finite, locally bounded in t. For example, the expected weighted sum of active leaves with weight C^{depth} is \(e^{(2C-1)t}\), by the branching expectation or the exact expected depth counts \(e^{-t}(2t)^j/j!\). The expected weight of all born vertices is at most \(1+2C\int_0^t e^{(2C-1)s}ds\), because each splitting leaf produces two children with weight C times its own. Conditional on the root label G, whose probability g≥a, this expectation remains locally bounded after dividing by a. Entropy convexity for the mixture of the conditional G laws (or its variational representation) now proves \(G_t=g f_t\sigma\) with H(f_t) finite and locally bounded, as claimed. In particular the following entropy calculations never assume finite entropy for μ_t or the bad components.

## 4. Uniform good entropy and finite entropy production

Write \(H_t=H(f_t)\), \(H_t^*=\sup_{0\le s\le t}H_s\). Normalize the bad measures as β=(B0+B1)/b and β1=B1/b1 when their masses are positive (arbitrary laws otherwise). Differentiating \(G=g f\sigma\) in (5), the normalized good law satisfies
\[
 (f\sigma)'=g[Q(f\sigma,f\sigma)-f\sigma]
 +b[Q(f\sigma,\beta)-f\sigma]
 +b_1[Q(\beta_1,f\sigma)-f\sigma]. \tag{7}
\]
The total rate is \(\lambda=g+b+b_1=1+b_1\le2\). The last gain is a mixture of two-step donor-spine regularizations. Indeed \(B_1(0)=0\) and (5) imply
\[
 B_{1,t}=\int_0^t e^{-(t-s)}Q(B_{0,s},G_s)\,ds,
 \quad b_1(t)=\int_0^t e^{-(t-s)}b_0(s)g(s)\,ds.
\]
For positive b1 normalize the latter weights; \(\beta_{1,t}\) is the corresponding mixture of \(Q(B_{0,s}/b_0(s),f_s\sigma)\). Formula (3) and entropy convexity yield
\[
 H(Q(\beta_{1,t},f_t\sigma))\le C_r(1+H_t+H_t^*).
\]
The other mixed gain is bounded by (2). The identical-good gain has the dissipation (4).

The integrating-factor formula for (7) expresses f_tσ as a convex mixture of the initial law and all three probability gains, weighted by their respective time-dependent rates. Convexity, (2)–(4) and the last bound therefore imply \(H_t\le Y(t)\), where the absolutely continuous comparison function Y satisfies
\[
 Y(0)=H_0,\qquad
 Y'=-\lambda Y+g(H_t-I(f_t)/2)+b C_r(1+H_t)+b_1 C_r(1+H_t+H_t^*).
\]
All terms are measurable and locally bounded: entropy is lower semicontinuous in TV, the probability laws are TV-continuous, and \(I(f_t)=2(H_t-H(Q(f_t\sigma,f_t\sigma)))\le2H_t\). The running supremum is locally bounded and nondecreasing. Since H_t≤Y and \(\lambda=g+b+b_1\), dropping nonpositive contributions gives
\[
 H_t\le H_0+\int_0^t 3C_r b(s)(1+H_s^*)ds
               -\tfrac12\int_0^t g(s)I(f_s)ds. \tag{8}
\]
To see the coefficient directly, substitute \(-\lambda Y\le-\lambda H_t\) and use \(b_1\le b\) and \(H_t\le H_t^*\). Drop the final nonpositive term, take the running supremum, and apply Gronwall with (6):
\[
 1+\sup_{t\ge0}H_t
 \le (1+H_0)\exp\left(3C_r(1+a^{-1})\log(1/a)\right)<∞. \tag{9}
\]
Returning to (8), using H_t≥0, g≥a and b integrable, proves
\[
 \int_0^\infty I(f_t)dt<∞. \tag{10}
\]
The uniform entropy bound is for the good component alone, not the original μ.

## 5. Convergence of the whole measure

By (7), f_tσ is Lipschitz in TV with time constant at most 4. The independence defect \(d(f)=\|T_*[(f\sigma)^{\otimes2}]-(Q(f\sigma,f\sigma))^{\otimes2}\|_{\rm TV,norm}\) is 6-Lipschitz in TV on probability measures, by bilinearity and product telescoping. Pinsker and (10) imply \(\int_0^\infty d(f_t)^2dt<∞\), hence time Lipschitz continuity implies d(f_t)→0. The independence-stability lemma proved in §§2–3 of [global finite-entropy relaxation](global-entropy-relaxation-agent15.md) applies because (9) is uniform: for r≥3, bounded entropy and d(f_t)→0 imply \(\|f_t-1\|_1\to0\). For clarity, that lemma symmetrizes signs, uses Haar-plane/circle disintegration to turn a product-independence defect into a single orthogonal-pair defect, uses B²'s uniform Haar minorization to make the even densities uniform, then uses a six-step hemisphere-kernel minorization for the signed densities. Thus
\[
 \|\mu_t-\sigma\|_{\rm TV,norm}\le g(t)\|f_t-1\|_1+2b(t)\to0.
\]
This covers arbitrary absolutely continuous initial densities, regardless of infinite entropy, and mixtures with singular mass, with no smallness requirement. A stationary law with positive ac mass must therefore equal Haar.

## 6. Sharp eventual TV rates for arbitrary measures in the basin

The L¹ semigroup argument in §4 of the finite-entropy theorem extends verbatim to finite signed measures; we spell out the regularization point because μ_t need not be a density. Let A=Q(σ,·), B=Q(·,σ), P=(A+B)/2, now Markov operators on signed measures. Their duals on continuous spherical harmonics have the same eigenmultipliers a_l,b_l as before (rotation-invariant reversible reference kernels). The proof there gives \(p_l=(a_l+b_l)/2=O_r(l^{-1/8})\). For a real orthonormal harmonic basis of degree l, the coefficient vector \(\left(\int Y_{lj}\,d\nu\right)_j\) of any finite signed measure has Euclidean norm at most \(\sqrt{d_l}\|\nu\|_{\rm TV,norm}\) by the constant sum of squares. Hence for integer q>4(r−1),
\[
 \sum_l d_l |p_l|^{2q}<∞
\]
proves \(P^q\nu\) has an L² density of norm at most a constant times \(\|\nu\|_{\rm TV,norm}\). The constructed L² series and \(P^q\nu\) agree as measures, since all their harmonic integrals agree and harmonics span a uniformly dense subspace of continuous functions on the sphere. The bound preserves mean zero and the even class.

Consequently, on mean-zero signed measures (respectively even mean-zero signed measures), the same Taylor remainder proof as in that theorem yields
\[
 \|e^{tL}\nu\|_{\rm TV,norm}\le C_r e^{-\delta t}\|\nu\|_{\rm TV,norm},
 \qquad L=2P-I,\quad\delta=\delta_s\ {\rm or}\ \delta_e.
\]
Indeed the finite polynomial part of \(e^{-t}e^{2tP}\) is bounded by \(C e^{-\delta t}\) since δ<1; the remainder uses the TV-to-L² mapping of \(P^q\), then the sharp L² spectral gap. The exact perturbation equation for \(\nu=\mu-\sigma\) is \(\nu'=L\nu+Q(\nu,\nu)\), with \(\|Q(\nu,\nu)\|_{\rm TV,norm}\le\|\nu\|_{\rm TV,norm}^2\), valid for signed measures by bilinearity and pushforward contraction. The same Duhamel logistic comparison now proves the sharp exponential rate from any sufficiently small TV initial perturbation, including singular ones. The even part evolves autonomously since donor sign does not matter. Global TV convergence enters both local basins at finite times, proving the displayed theorem. Sharpness follows from the earlier isolated degree-one and degree-four smooth perturbations, whose nonzero limiting scaled harmonic projections bound TV from below.

Finally the subspace smoothing theorem gives positive full-dimensional ac mass at positive time whenever an irreducible rank-r≥3 initial law has a nonzero ac component on any linear subsphere of sphere dimension at least one. Applying the present theorem from that time proves the stated extension. For orthogonally decomposed blocks, all cross-block updates leave the receiver unchanged, so within a block of mass p the normalized mean field runs at p times the global time. Thus the same result holds blockwise, with rates multiplied by p, in combination with the existing rank-one and rank-two theorems.

## 7. Evidence and limits

The proof is analytic. It uses no numerical entropy approximation or assumption that the entire density becomes bounded. Its novel step over the preceding finite-entropy theorem is the three-label donor-spine accounting: good mass tends to one, mixed-collision entropy costs are controlled by two fixed integrable reference kernels, and their rates are integrable, leaving finite total collision-independence dissipation. Both underlying prior companion manuscripts are available in this repository; independent verification of them and this extension is requested. Scoped source search for the preceding entropy theorem found no prior such result for the exact Kaczmarz gain; external priority of this extension remains pending. No new original problem is counted. Singular nonatomic stationary measures having no linear-subsphere ac component remain an open case, as do the original finite high-rank terminal occupancy and macroscopic spectral questions.
