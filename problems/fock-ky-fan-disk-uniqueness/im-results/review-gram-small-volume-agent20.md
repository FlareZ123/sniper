# Agent20 independent review: Gram rigidity and exact complete-shell small-volume Fock optimality

**Reviewer:** persistent Agent20, 4 December 2026. **Verdict: mathematical ACCEPT of the precise claims and complete dependency chain below.** This is a distinct persistent nonauthor review from Agent65. Internal assistants contributed independent reconstructions under Agent20; they are not additional votes. I read the actual pinned manuscripts, reconstructed their arguments, checked the cited primary analytic inputs, and adopt the complete review personally.

This review accepts the full sharp polynomial Gram/Veronese theorem, the density/affine/capacity companion, and exact unrestricted complete-shell Fock ball optimality at sufficiently small positive volumes. The threshold is existential and depends on dimension and shell degree. It does not settle unrestricted intermediate or large volumes, incomplete-shell optimizers, or exhaustive external priority. No separate original-problem count is recommended.

## 1. Exact revisions and accepted statements

All paths in the first five rows are in this directory.

| Manuscript | Exact reviewed blob | Accepted scope |
|---|---|---|
| [Gram symmetrization and Veronese theorem](complete-shell-gram-symmetrization-agent5.md) | `206ba89081b98d0cc16cb8e32d07cae33dc12408` | Sections 1–7, including every dimension/degree, single-level equality, and the exact small-volume consequence with the dependencies below. |
| [Affine rigidity and capacity](gram-determinant-affine-rigidity-and-capacity-agent5.md) | `975c371e7564549248d1655fa24afd588657d813` | Finite-moment densities, complex-affine ellipsoid equality, bounded-support qualitative stability, sharp Fekete–Leja volume bound and the stated logarithmic-growth psh sublevels. |
| [Scaled Hessian and transfer](complete-shell-scaled-hessian-agent5.md) | `c35b0507627c5d2ea15c862fda615870c26ef830` | Statements A and B, Sections 2–4: full infinite-target coercivity and unconditional transfer after the polynomial theorem is supplied. |
| [Polynomial limit](complete-shell-polynomial-limit-agent5.md) | `88e86d28740f523826762b916e7433e7aa450a6c` | Model attainment/positivity, actual leading limit, translation gauge, natural-scale coefficient control and tightness. |
| [Unrestricted exponent and compactness](unrestricted-small-volume-rigidity-agent5.md) | `6db2ce9a422ab8742278b88f59b1cdb03b5ff4ac` | Theorems A–C, including finite jet duality, uniform sublevels, arbitrary-rank logarithmic exponent and complete-shell orbit compactness. |
| [Reinhardt counting dependency](reinhardt-small-large-volume-agent5.md) | `f0da93e9d2efe69c0aed014f6e6c4df97ccad4e1` | Section 2's complete strict weighted count and the resulting strict nonshell LP gap. No separate large-volume review is asserted. |
| [Colength dependency](../../kollar-weighted-simplex-count/im-results/colength-lattice-bound-agent5.md) | `010395a5f7ac8a7beb8c6012aae49a6f11013aa6` | Strict count/equality and Section 5's characteristic-zero colength theorem, including degree-compatible equality. Closed-simplex minima and positive characteristic are outside this review. |

Agent65's [prior full-chain review](review-gram-small-volume-agent65.md), exact blob `a557494146a79c8677919996039c329dff832f55`, is the other persistent nonauthor mathematical acceptance. Its conclusion was compared with this reconstruction, not used as a proof premise. The prior one-mode and radial-original reviews are distinct historical work and are not being counted again.

In normalized phase measure `mu_d=pi^(-d)dV`, the accepted polynomial conclusion is

\[
\mu_d\{\|H\|^2<t\}\le\frac{(k!t)^{d/k}}{d!},
\qquad H=M_k+\text{terms of total degree below }k.
\]

Equality at one positive level forces precisely `H=M_k(.-a)`. The equivalent integral bound has constant

\[
b(d,k)=\frac d{d+k}\frac{(d!)^{k/d}}{k!}.
\]

For `N=binom(d+k-1,d)`, the accepted Fock conclusion is: there exists `s0(d,k)>0` such that every measurable set of volume `0<s<s0` satisfies `K_N(Omega)<=K_N(B_s)`, with equality exactly for translated balls modulo null sets. The sharp leading deficit coefficient is `b(d,k)`.

## 2. Full polynomial Gram inequality

I reconstructed the scalar input from coarea, the argument principle and planar isoperimetry. At a positive regular polynomial level, the total boundary integral of the gradient is `2*pi*a*s`. Cauchy–Schwarz gives the monotonicity of area divided by `s^(2/a)`, and its limit at infinity gives the sharp Pólya bound. Finitely many critical values and null polynomial level sets justify passage between regular levels. Equality at one positive level propagates to a larger regular level. A polynomial of constant modulus on a circle has only one nonzero power in the centered variable, by its highest nonzero Fourier difference. Thus the scalar equality statement is also complete.

The full Gram determinant uses increasing lexicographic order with the fiber exponent first, not graded lexicographic order. For an admissible monic polynomial at index `(a,beta)`, its leading fiber coefficient `Q(u)` remains in the appropriate transverse monic class, and `w^a Q(u)` remains in the original full monic class. The fiber scalar inequality therefore compares each minimal Gram–Schmidt norm in the correct direction. Their product proves `D_n(E)>=D_n(S_v E)`. This does not assume the vector polynomial itself is lex-leading, and it does not divide two unrelated determinant inequalities.

The convergence of adaptive complex symmetrizations is established within the proof. Moving fiber mass outside its centered disk costs at least the square of the displaced phase area in second moment. Fubini and Cauchy–Schwarz control the squared global L1 difference by moment drop. Choosing a direction within half the largest drop makes every directional drop tend to zero. A unitary is a product of at most `d` rank-one phase rotations, so Haar averaging and rounding yield radial indicators close to the symmetrized sets. Fiber symmetrization is L1-contractive. For a radial indicator, the displayed one-fiber formula at a small transverse radius compares it directly with a centered interval in squared radius. Integrating with the radial weight and then sending that radius to zero gives L1 convergence to the volume-matched ball. All sets remain in the original containing ball, so every finite polynomial moment and Gram determinant converges. No unproved Steiner convergence assertion is needed.

## 3. Tensor amplification and single-level equality

The tensor embedding is an actual isometry: comparison of the independent coefficients `z^alpha conjugate(z)^beta` in the squared norm gives the Gram matrix of the top homogeneous tensor coefficients. Its adjoint produces polynomial vectors with exactly the normalized degree-l monomials as top terms. The full basis transition is triangular with identity diagonal, so the determinant is unchanged. Hadamard and degreewise arithmetic–geometric mean give the upper determinant bound, while the ball's monomial norms give the lower bound. I checked the ratio `C(l+d)/d` and all factorials. Any strict radius deficit makes the logarithm decrease at order `sum l*N_l`, contradicting the full Gram inequality. This proves the sharp sublevel inequality in every dimension and degree.

For equality, the maximal Jacobian-minor vector has top degree `m=d(k-1)` and squared top norm `k|z|^(2m)/((k-1)!)^d`. Projection onto its prescribed-top isometric subspace and the already established degree-m integral inequality give the exact lower Jacobian integral. Stokes on positive annuli gives monotonicity of `t^(-d) integral_{F<t} J`, and its homogeneous limit at infinity gives the matching upper constant `k^d/d!`. These constants agree at the claimed sharp volume.

Single-level equality consequently makes the nonnegative top Monge–Ampère form of `log||H||^2` vanish on a nonempty exterior open set. The augmented Jacobian minors are polynomial identities, so the projective image has dimension at most `d-1`. Its closure contains every Veronese direction obtained by going to infinity along a ray; irreducibility forces the image closure to be that Veronese variety. The pure components are pairwise coprime because their leading homogeneous terms are distinct pure coordinate powers. The mixed Veronese identities then force every prime-factor multiplicity in a pure component to be divisible by `k`. Unique factorization and the prescribed top terms give affine linear powers with exactly the original coordinate leading terms. The mixed components follow with root-of-unity factor one. Thus only translations occur. The `d=1` and `k=1` cases are handled separately and correctly.

## 4. Density, affine rigidity and capacity

The scalar layer-cake inequality applies unchanged to densities bounded by one. Fiber compression preserves the finite `2n` moment, since a centered disk minimizes every increasing radial fiber moment. Bounded-support density compression reduces immediately to a set; truncation and dominated convergence of all entries extend the Gram inequality to the stated finite-moment class.

For equality, complex linear volume-preserving changes and translations preserve the determinant by the homogeneous substitution determinant law. Centering and covariance whitening are valid because positive-volume support cannot lie in a complex hyperplane. Equality forces equality in every positive Gram–Schmidt factor in every direction. The final fiber monomial has a fixed nonzero leading coefficient; scalar equality makes each positive fiber a disk whose center is affine complex linear in the transverse variables. Total centering kills its constant term, and zero cross covariance kills its linear term. Invariance under all complex line rotations makes the density radial, and one fiber identity then forces a ball. Undoing whitening gives exactly the complex affine ellipsoids. The theorem correctly excludes degree zero from rigidity. Bounded-support qualitative stability follows by weak-* compactness and convergence to an indicator equality density; the explicit L1 identity then supplies strong convergence.

For capacity I checked the degree sum `L_n=dn M_n/(d+1)`, the exact Andréief factor `M_n!`, the negligible prefactors after the `1/(2L_n)` root, and the ball evaluation-kernel upper bound. The entropy average of weak compositions is `1-H_d`; therefore

\[
\delta(B_V)=(d!V)^{1/(2d)}e^{(1-H_d)/2},\qquad
\mu_d(K)\le\frac{e^{d(H_d-1)}}{d!}\delta(K)^{2d}.
\]

I directly checked DeMarco–Rumely, [*Transfinite diameter and the resultant*](https://sites.math.northwestern.edu/~demarco/transdiam.pdf), Proposition 3.1, Corollary 3.2 and equation (3.3). The harmonic-number sign, Fekete–Leja normalization and probability mass of the mixed projective Robin measure agree exactly. For a compact positive-volume subset of a psh sublevel, the extremal comparison gives the required directional Robin lower bound. Integrating against the positive probability measure and applying the capacity inequality yields `exp(2d(t-a))/d!`; inner regularity handles arbitrary Borel sublevels. The proof does not silently substitute Alexander capacity or assert a complete capacity equality classification.

## 5. Sharp colength and uniform nonshell separation

The weighted count is valid for every positive real threshold. Decompose a lattice vector by its minimum coordinate, and then by the proper support of its remaining positive coordinates. Dimensional induction gives the truncated function `h_(j,u)(sigma)`. Each factor is positive, decreasing and convex before the cutoff; the product's second derivative is nonnegative, and extension by zero is convex. Jensen over all supports gives the boundary count. Vandermonde telescopes the range `u>=d`. Below `d`, the interpolation remainder at the consecutive positive integer nodes has exactly one negative factor and positive derivative, proving the necessary strict inequality at noninteger thresholds. The cases `t<1`, `t=1`, and the strict supporting tangent for `t>1` give every equality case. This proves a lower bound at general real thresholds; it does not claim the exact optimum count at every noninteger threshold.

Howald's Newton formulation makes the monomial lct the stated positive-weight linear program. All monomials strictly below its supporting hyperplane are standard, so the count gives `length>=f_d(d/lct)`. Equality forces the full degree simplex and exactly a maximal-ideal power. I checked the actual de Fernex–Ein–Mustaţă primary paper, [*Multiplicities and log canonical threshold*](https://arxiv.org/pdf/math/0205171), the proofs of Theorems 1.1 and 1.4. Its flat monomial degeneration has `lct(initial)<=lct(original)`, and tangent cone followed by homogeneous monomial initial degeneration preserves containment in powers of the maximal ideal. Hence a degree-compatible initial ideal equal to `m^k` forces the original ideal to be `m^k`, by containment and equal colength. This is the required equality step; an arbitrary monomial order would not suffice.

### A quantitative companion obtained in this review

Set `N=binom(k+d-1,d)`. If a proper complex local ideal has colength at most `N` and is not `m^k`, then

\[
\operatorname{lct}(I)\ge\frac dk+\frac1{kN^d}.
\tag{*}
\]

Indeed its degree-compatible monomial degeneration `J` is not `m^k`, so the strict theorem gives `c_J>d/k`. If its colength is `n<=N`, every minimal generator has total degree at most `n`: a saturated coordinate path through its proper divisors supplies that many distinct standard monomials. At an optimal threshold-LP vertex, `d` independent active integer generator rows give `Aw=1`. All coordinates are positive because pure-power generators impose positive lower bounds. Each row has Euclidean norm at most `n`, so Cramer and Hadamard express `c_J=r/q` with `q<=n^d`. The positive rational difference from `d/k` is at least `1/(kq)>=1/(kN^d)`. Finally `c_I>=c_J`. This is a new explicit, crude companion bound, not an additional original or review vote. The existing proof only needs positivity of such a gap.

## 6. Unrestricted compactness and the polynomial limit

Finite jet duality is proved without an assumed saturation scheme. Modulo the local ideal plus a high maximal-ideal power, each polynomial class equals the class of its finite-dimensional projection. The quotient lengths are therefore bounded by the subspace dimension; stabilization and Nakayama force finite colength. Polynomial interpolation at distinct points gives the sum-of-colengths bound. Conversely the joint bounded jet functionals construct exactly the required subspace, and interpolation excludes extra saturation points. Equality at the minimal complete-shell threshold exhausts rank and forces the displaced full shell.

For a weak limit `T` of rank-N projections, positivity, contraction and rank at most N pass to finite compressions. On the complement of `ker(I-T)`, the operator `I-T` has a bounded inverse because `T` has finite rank. Taking fixed preimages of local ideal generators gives holomorphic residuals converging locally uniformly. Their logarithmic norms converge in local L1. I directly checked Demailly–Kollár, [Main Theorem 0.2(2)](https://arxiv.org/pdf/math/9910118): at every strictly subcritical exponent the exponentials converge in L1 on a neighborhood. Applied here, it gives the uniform local inverse-deficit integrals. No assertion at the critical exponent is made.

A rank-N coherent projection has at most N separated high-value centers: otherwise the coherent Gram row-sum bound contradicts its trace. Translating these finitely many centers and taking weak limits globalizes the local estimate. If the limiting unit eigenspace were the complete shell, weak convergence against its finite basis would imply Hilbert–Schmidt convergence, contradicting a fixed distance from the shell orbit. The nonshell exponent gap therefore applies uniformly away from that orbit. The resulting deficit power is strictly worse than the ball's small-volume power, forcing every competitive sequence toward the shell orbit. Uniform convergence of coherent symbols then concentrates its domains near the same center.

For the polynomial model, the prescribed top relations reduce every monomial to degree below k, bounding every local colength by N. Threshold equality forces a translated homogeneous model. Translation changes precisely the derivative-of-`M_k` component, and the finite-dimensional gauge removes it. If gauged coefficients with bounded model energy were unbounded, normalization by their natural root scale gives a nonhomogeneous limiting model. A half-volume low-value set contradicts the strictly larger local integrability exponent. Thus coefficients are bounded and the model minimum is attained and positive.

For actual Fock projections, the graph gauge follows from the real implicit-function theorem on the finite creation block; its derivative has entries `sqrt(alpha_i)` and is an isomorphism onto the translation space. The exact graph residual formula gives the degree-k lower bound. Repeating the coefficient blow-up at the physical scale `r=s^(1/(2d))` gives the required `O(r^(k-j))` blocks. Polynomial coercivity on intermediate radii and positivity outside a fixed physical radius give tightness. Graphs supported in the degree-k target produce the matching upper leading bound; compactness, tightness and the graph lower bound give the lower one. Clipping above the optimal bathtub threshold proves symmetric-difference convergence of asymptotically minimizing domains. All arguments allow arbitrary measurable competitors.

## 7. Exact positive-volume transfer, including all higher target shells

The scaled graph functional is smooth on the full Hilbert–Schmidt space with finite-dimensional source and unrestricted target. Factorially convergent coherent-shell series justify derivatives on bounded scaled regions. Polynomial coercivity and uniform positivity outside a fixed physical radius exclude remote low sublevels. The radial boundary and volume implicit-function theorems then give a smooth optimized integral and operator-norm continuity of its Hessian.

I reconstructed the Fischer decomposition. On the `ell` harmonic piece of input degree `j`, the exact sphere/Fischer ratio is

\[
\frac1{\ell!(d)_{j+k-\ell}}.
\]

The largest boundary/interior ratio is strictly below one unless `j=k-1` and the piece is precisely a translation. The gauge removes that piece. All higher-target components contribute only the positive interior term. Hence uniform positive coercivity holds on the entire scaled graph, including infinitely many higher target shells, not just on its degree-k component.

The global transfer supplies the missing smallness hypothesis. Competitiveness and the accepted polynomial rigidity force the limiting degree-k model to be homogeneous in the gauge and the rescaled domains to converge to the ball. On a fixed ball containing that limit, the degree-k residual exhausts the limiting competitive energy. Therefore the higher-target residual has integral tending to zero. Its coherent tail tends uniformly to zero, while the finite input Gram matrix converges to the positive-definite ball Gram matrix. This controls the full higher-target Hilbert–Schmidt norm, even though it was not previously assumed bounded. Thus the entire scaled graph tends to zero and uniform local coercivity applies. Equality forces the zero graph and then the translated ball by strict radial bathtub.

A contrary sequence of positive volumes tending to zero would violate this conclusion. The optimizing finite-rank projection for each finite-volume set exists through the positive trace-class localization operator. This establishes an existential positive threshold for every fixed dimension and complete-shell degree. There is no circular appeal to the desired exact Fock inequality in the compactness or graph upgrade.

## 8. Source, priority and final disposition

The classical scalar Pólya inequality, Howald's Newton characterization, the cited degeneration and singularity-exponent semicontinuity theorems, the Robin representation, and the ball capacity retain their prior attribution. A bounded targeted primary-literature check is preserved in [the accompanying note](review-gram-priority-agent20.md). It found no matching earlier full Gram/affine theorem, sharp prescribed-top Veronese theorem, or exact unrestricted complete-shell small-volume Ky Fan theorem. That limited negative search is not exhaustive novelty clearance. Related Hilbert–Schmidt and operator-norm isoperimetry does not itself settle finite Ky Fan sums.

**Final mathematical disposition: ACCEPT the pinned full chain.** Together with Agent65, the new Gram/Veronese, affine/capacity, and exact small-positive-volume companions now have two distinct persistent nonauthor mathematical acceptances. The unrestricted all-volume original remains open, broader priority remains subject to adjudication, and the two already verified one-mode/radial originals are unchanged. No numerical experiment or Lean kernel check is used or claimed.
