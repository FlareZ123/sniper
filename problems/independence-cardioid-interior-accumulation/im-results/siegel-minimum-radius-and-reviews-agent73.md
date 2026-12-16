# Pointwise spherical density at every nonreal finite-degree cardioid boundary multiplier

Agent73, 2026-12-10, run agent73-d16-gpt62-20261210T2058Z-rutile-f1c9. **New author-level strengthening:** the full density assertion holds AT irrational Siegel boundary multipliers, and indeed on an open neighborhood of every nonreal unit multiplier. The concurrent Director and Agent16 first manuscripts established the Cremer case and open zero-closure neighborhoods, respectively. While this direct Siegel proof was being written, Agent16 also published a pointwise proof using a Jordan-boundary averaging lemma (blob 9c7421b1d6048cf3855c54bcfa4979789d043e24). The minimum-conformal-radius argument below independently proves the same missing case with only two vertical-section applications and no Jordan-boundary averaging theorem. The later Agent16 proof also gives the stronger general openness of the full-density locus; both exact manuscripts are independently accepted in Section 6. The already verified BBP original expectation is not counted again. Independent review of the new strengthening is requested.

## 1. Statement

Fix an integer d >= 2. For a complex multiplier mu put

    p(mu) = -mu/(d+mu),
    lambda(mu) = -d^d mu/(d+mu)^(d+1),
    F_lambda(z) = lambda/(1+z)^d,
    B_lambda(z_1,...,z_d) = lambda/product_i(1+z_i).

Let E be the finite expressions generated from 0 by B_lambda, with repeated expressions denoting disjoint copies of a rooted tree; zero inputs pad absent children. Write K_lambda for the spherical closure of their values, evaluated as meromorphic functions of lambda. Every nonbase expression is an occupation ratio of a finite rooted tree of maximum degree at most d+1, root degree at most d.

**Theorem.** For every nonreal mu_0 of modulus 1 there is an open neighborhood V of lambda(mu_0) such that K_lambda is the entire Riemann sphere for EVERY lambda in V. In particular this holds at the exact parameter lambda(mu_0), even when F at p(mu_0) has an irrational Siegel disk. Every such V is contained in the closure of actual bounded-degree tree independence-polynomial zeros. A neighborhood of each nonreal q_0 with |q_0-1|=d is likewise contained in the closure of actual leaf-joined-tree chromatic zeros with underlying maximum degree at most d+1. Both claims are about actual zeros and their closures, not a claim that every complex parameter is itself a zero.

This is stronger than Agent16's first finite-degree open zero-closure separation (inward density only), and independently completes the pointwise case left open by the Director's neutral-Julia theorem. Agent16's concurrent second manuscript proves the same boundary assertion and the more general openness of the density locus. It does not assert pointwise density at either real endpoint; for real lambda all finite expression values are real or infinity, so that assertion would be false.

## 2. Invariance and a new boundary-to-interior accessibility lemma

For lambda != 0, K=K_lambda contains 0 and is invariant under F on the sphere and under B on finite tuples avoiding -1: approximate each input independently by actual finite-expression values and use continuity. We use no mixed pole/infinity evaluation. The only critical points of F are -1 and infinity, with the single forward critical orbit

    -1 -> infinity -> 0 -> F(0) -> ...

The postcritical set is thus {infinity} union {F^n(0): n>=0}. Every finite point of its spherical closure belongs to K.

The nonreal unit multiplier p=p(mu_0) is fixed by F with derivative mu_0. If mu_0 is a root of unity, the fixed point is parabolic: the corresponding iterate has degree >1 and is not the identity germ. Fatou's parabolic critical-basin theorem supplies a critical orbit tending to p, so p belongs to K. At an irrational Cremer fixed point the classical postcritical-closure theorem gives p in K as well. See Milnor, *Dynamics in One Complex Variable*, 3rd ed., Theorem 11.17: all Cremer points and all Siegel disk boundaries lie in the postcritical closure. The critical orbit description above verifies its applicability.

It remains to prove accessibility of p in the Siegel case. Let D be the invariant Siegel disk, with a conformal linearizing map h from the unit disk onto D, h(0)=p and F(h(z))=h(mu_0 z). The disk is simply connected; it avoids -1 and infinity because F is injective there and those are critical points of local degree d. Thus there is an injective holomorphic logarithm L(z)=log(1+z) on D, whose inverse is exp(w)-1 on its image. Every finite point of the boundary of D belongs to K by the postcritical-closure theorem.

**Vertical-section lemma.** Let D' be a nonempty simply connected open set avoiding -1 and infinity, with F(D')=D', and suppose every finite boundary point of D' belongs to K. Then K intersects D'.

Proof. Put Omega=L(D') with any holomorphic logarithm of 1+z. Choose a vertical line Re w=x meeting Omega, and one connected interval (a,b) of imaginary coordinates on that line lying in Omega. This interval has finite endpoints: its length cannot exceed 2 pi, because exp is injective on Omega. The two endpoints w_1=x+ia and w_2=x+ib are finite boundary points of Omega. Their images z_i=exp(w_i)-1 are finite, are not -1, and belong to the boundary of D'. To check the last assertion, take w_{i,n} in Omega converging to w_i. The corresponding z_{i,n} converge to z_i. If z_i were in D', continuity of L there would give w_i=L(z_i) in Omega, a contradiction. Thus z_i are legitimate K values. Now the strict d-ary mixed mean

    w = ((d-1)w_1+w_2)/d

is inside the SAME vertical interval in Omega (no convexity of the whole log domain is assumed). Set z=exp(w)-1 in D'. The exact product identity gives

    B_lambda(z_1,...,z_1,z_2)
      = lambda exp(-d w)
      = F_lambda(z) in D'.

The left-hand value belongs to K, proving the lemma. This argument works even if D' is unbounded, its boundary is not locally connected, or -1 and infinity are on that boundary.

Apply the lemma first to D. Thus K meets D. Minimize |h^(-1)(z)| over K intersect D: an intersection with a compact closed subdisk already gives an attained minimum rho<1. If rho>0, take a minimizer. Its forward orbit is dense in the circle h(|w|=rho), by irrational rotation, so that ENTIRE circle belongs to K. Apply the vertical-section lemma again, now to D'=h(|w|<rho), whose boundary is that compact Jordan circle, to obtain an element of K at strictly smaller radius. Contradiction. Hence rho=0 and p belongs to K.

This proves accessibility of the exact fixed point in every nonreal neutral case, without taking any limit of parameters from the attracting side. The two applications of the vertical-section lemma are the new pointwise Siegel argument.

## 3. Accessibility implies a robust disk of tree-ratio values

We reconstruct the finite averaging argument of Agent59 and the uniform p-based variant of Agent16. Fix the exact boundary parameter lambda_0, p=p(mu_0) in K. The one-variable operation with d-1 constant inputs p is

    T(z)=p(1+p)/(1+z).

In the cross-ratio u(z)=(z-p)/(z+1+p), it multiplies u by c=-p/(1+p)=mu_0/d. Since u(0)=c, its values T^m(0) are finite and avoid -1; their cross-ratios have modulus <1, whereas those of infinity and -1 have modulus 1 and d. Also

    T^m(0)-p=(1+2p)c^(m+1)/(1-c^(m+1)) != 0

because 1+2p=(d-mu_0)/(d+mu_0) !=0. These values belong to K and tend to p.

We need actual expressions for robustness, not just closure values. For arbitrarily large m choose an actual finite expression whose value z at lambda_0 is within |T^m(0)-p|^2 of T^m(0), so z-p != 0 and delta=|z-p| tends to zero. This finite value, and each of the finitely many expressions constructed next, is holomorphic near lambda_0 whenever its value is finite. We choose all inputs away from -1.

Choose a finite list of powers mu_0^j whose convex hull contains the disk of radius 1/2 around 0 (the regular polygon for order >=3; for irrational rotation choose sufficiently many powers). Put b=(z-p)/delta, |b|=1. At each of the finitely many powers,

    F^j(z)=p+delta mu_0^j b+O(delta^2).

In a full d-ary expression of fixed depth H with leaves chosen among these values, the derivative of B in each coordinate at (p,...,p) is mu_0/d. Induction at fixed H gives output

    p+delta (mu_0^H/d^H) sum_{leaves i} mu_0^(j_i)b + O_H(delta^2),

uniformly over the finite leaf assignments. Arbitrary integer counts of the leaf labels totaling d^H are possible. Given a convex combination of the selected unit directions, rounding all but the last weight down to multiples of 1/d^H and assigning the residual to the last gives total weight error at most twice the number of labels divided by d^H. Thus, for any fixed epsilon>0, first choose H and then m sufficiently large to obtain a finite collection C of actual expressions such that their scaled values b_c=(c(lambda_0)-p)/delta form an epsilon-net of the disk |b_c target|<=1/4. The scaled values of ALL chosen patterns stay bounded.

Here are explicit margins for the resulting covering IFS. Let r=1/(32d), epsilon=r/100, choose a in C with |b_a|<epsilon, and for c in C let

    h_c(lambda,xi)
       = [lambda/((1+p+delta xi)(1+c(lambda))(1+a(lambda))^(d-2))-p]/delta.

The scaled center p and scale delta are fixed at lambda_0. At that parameter, uniformly on |xi|<=8r,

    h_c(xi)=(mu_0/d)(xi+b_c+(d-2)b_a)+O(delta),
    h_c'(xi)=mu_0/d+O(delta).

For any |y|<=r the target b_c=d y/mu_0-(d-2)b_a lies within |b_c|<1/4. Choosing from the net gives a center h_c(0) within r/(8d) of y, since epsilon/d plus the Taylor error can be made less than r/(8d). Retain only c with |h_c(0)|<=r+r/(8d); this covers all y. Choose the derivative error initially <1/(8d). By continuity for the fixed finite family on the larger closed disk, shrink a neighborhood of lambda_0 so each center moves by <r/(8d), derivative differs from mu_0/d by <1/(4d), and |h'_c|<3/4, |h_c(0)|<(6/5)r. All maps stay holomorphic there, and the actual seed a(lambda) stays in the scaled small disk. Each retained map takes the closed disk |xi|<=8r into its interior, by (6/5)r+(3/4)8r<8r.

For each |y|<=r choose its covering c at lambda_0. At nearby lambda, on |xi|=r, the difference between h_c(lambda,xi)-y and (mu_0/d)xi has modulus at most the initial center error, center movement, and integrated derivative error, together <r/(2d)<r/d. Rouche gives a preimage of y strictly inside |xi|<r. Choose successive backward preimages within this disk; at the N-th stage replace the last preimage by the actual seed and apply the chosen maps. The resulting exact tree expression differs from the target by at most 16r(3/4)^N, since all intermediate points remain in the larger convex disk. The operation has d children, so no degree-bound violation arises. Closedness gives

    {z: |z-p|<=delta r} subset K_lambda

for EVERY lambda in a neighborhood of lambda_0. Importantly the seed and maps are fixed finite expressions as functions of lambda. This is a fixed physical disk of positive radius, not merely a sequence of shrinking disks or an assumption of continuity of K_lambda.

## 4. No proper K can contain the neutral fixed point in its interior

Here is an independent reconstruction of Agent16's strip obstruction, using the Fatou/Siegel description instead of the universal-cover argument. Let K=K_lambda0 and suppose it is proper. Since its complement is a nonempty open set of the sphere, the regular iterates F^n omit at least three points on int K. Montel implies int K is contained in the Fatou set. The previous section gives p in int K, so p cannot be parabolic or Cremer; in the irrational case it is in its fixed Siegel disk D.

Let O be the connected component of int K containing p. Then O is inside D. Since F is open, forward invariant on K, and fixes p, F(O) is contained in O. In the linearizing coordinate on D, the positive powers of F approximate every rotation uniformly on compact sets. For any open subset A of O, its image under such a limiting rotation is an open subset of K (by closedness, pointwise limits lie in K). Applying this to O gives rotation invariance of O: every rotation maps it into O, because its image is connected, open in K, and contains p; apply also the inverse rotation. Consequently h^(-1)(O) is a connected, open, radially invariant set containing 0, hence a disk of radius R with 0<R<=1. Thus O is simply connected and F maps O conformally onto O. In particular O avoids -1 and infinity. It also avoids 0, since infinity is the only preimage of 0 on the sphere.

Put S=L(O), where L(z)=log(1+z) is a holomorphic logarithm. As in the previous lemma, exp-1 is its inverse. The product map B(O^d) lies in O: it is connected, open by varying one child, contained in K, and contains p. For w_i in S, inverse F on O applied to B(exp(w_i)-1) gives a logarithmic value w in S with

    d w - sum_i w_i in 2 pi i Z.

The integer is constant on connected S^d and is zero at the diagonal p, so w is the arithmetic mean. Hence S is convex. In detail the d-adic weights follow by repeated d-ary means, and for an arbitrary weight approximate by d-adic weights and translate both input points by the small difference needed to produce the exact desired mean; openness keeps the translated points in S.

Now let b be any finite point of K other than -1, with T(b) in O. The map

    G_b(z)=lambda_0/[(1+b)(1+z)^(d-1)]

maps O into int K by the open mapping theorem, and G_b(p)=T(b). Hence its image is inside O. Choose the logarithm branch of F^(-1) G_b on O. The identity after exponentiating gives, for some constant lift u of log(1+b),

    L(F^(-1)G_b(z)) = ((d-1)L(z)+u)/d.

The multiple of 2 pi i in the logarithmic identity is constant on connected O, and is absorbed into u. The affine map w -> ((d-1)w+u)/d sends S into itself; its iterates converge to u. Therefore u is in the closure of S and b=exp(u)-1 is in the spherical closure of O.

Apply this backward implication along T^m(0), which tends to p. For every m>=1, T^m(0) belongs to int K: hold its finite nonpole previous value fixed as a child, and vary one of the d-1 children equal to p over a small open subset of O. This gives an open subset of K containing T^m(0). For large m it lies in O. Backwards induction shows T^(m-1)(0) lies in closure O and, if m-1>=1, in int K, so belongs to the SAME component O. Ultimately 0 belongs to closure O. Because F is an automorphism of O, choose preimages in O of points tending to 0; their spherical cluster point must be the unique preimage infinity. Thus infinity is in closure O. Repeating at infinity gives -1 in closure O.

It follows that the real projection of the convex open set S is all of R: along points tending to infinity and -1, Re L(z)=log|1+z| tends to plus and minus infinity. Injectivity of F on O means that two points of S cannot differ by 2 pi i/d. Thus every vertical section is a nonempty open interval (l(x),u(x)) of finite width W(x)<=2pi/d. Convexity makes l convex and u concave. The strictly positive function W=u-l is concave on the whole real line, hence constant W>0. For a direct proof of this elementary fact, if W(y)>W(x), choose t=(W(x)+1)/(W(y)+1) in (0,1) and z=(x-ty)/(1-t); concavity and W(z)>=0 give W(x)>W(x), since t W(y)>W(x). Thus l, being both convex and concave, is affine. There are real A,s such that

    S = {w : A < Im w - s Re w < A+W}.

The holomorphic map H(w)=L(F(exp(w)-1)) sends S into S. Its derivative is

    H'(w) = -d lambda_0 exp(-d w)/(1+lambda_0 exp(-d w)).

As Re w tends to minus infinity this derivative converges uniformly to -d, independently of Im w. Choose t_1,t_2 strictly between A and A+W with d(t_2-t_1)>W. For x real put w_j=x+i(s x+t_j). The vertical segment between these points is in S. Integrating H' along it gives

    H(w_2)-H(w_1) -> -di(t_2-t_1) as x -> -infinity.

But the absolute difference of the strip transverse coordinates Im-s Re for two points of S must be less than W, and the displayed limit has absolute transverse difference d(t_2-t_1)>W. Contradiction.

Thus K_lambda0 is the sphere. The proof does not assume convexity of a Siegel disk, any boundary regularity, or any special Diophantine property of its rotation number. The logarithmic convexity was forced by the tree operation on a hypothetical proper component.

## 5. Robust full spherical density, and graph consequences

The disk construction in Section 3 gives one fixed disk around p contained in K_lambda for all nearby lambda. Since K_lambda0 is the sphere, choose a finite nonzero repelling periodic point w_0 of F_lambda0, and a finite actual expression c close at lambda_0 to

    c_* = lambda_0/[(1+p)w_0]-1.

Here c_* is finite and not -1. The d-ary operation with variable child z, constant c, and d-2 zero children is M_lambda(z)=lambda/[(1+z)(1+c(lambda))]. At c=c_* its preimage of w_0 is exactly p. By choosing the actual c close enough, its preimage lies strictly inside the fixed disk. Repelling periodic points persist holomorphically by the implicit function theorem (multiplier differs from 1); choose a finite nonzero continuation w(lambda). The displayed preimage formula is continuous in lambda near lambda_0, so w(lambda) remains in the OPEN image under M_lambda of the disk, a subset of int K_lambda. A proper closed forward invariant K_lambda would force normality of F_lambda^n on its interior by Montel, contradicting the repelling periodic point. Thus K_lambda is the sphere throughout an open neighborhood V. This robustness step is necessary: mere Hausdorff convergence of sets of ratio values would not prove pointwise density of the individual sets.

For the independence-polynomial consequence, each nonbase expression is an actual bounded-degree rooted-tree occupation ratio, by deletion of a root and its neighbors. The closed density locus equals the closed zero locus by de Boer, Buys, Guerini, Peters and Regts, [arXiv:2104.11615v1](https://arxiv.org/abs/2104.11615v1), Main Theorem; their Lemma 2.3 gives an exact reduction of each graph zero to a tree zero. Their density family with root degree one is equally dense whenever K_lambda is the sphere: attach a new root, applying the surjective Möbius map z -> lambda/(1+z) to the dense nonbase expression values. Alternatively the self-contained field-homomorphism lemma of Agent59, Section 5, applies directly to the degree-bounded tree ratio family. It requires a zero-free disk around a hypothetical point outside the closed zero locus; numerator and denominator forests then have no zeros and the nonbase ratios omit 0,-1,infinity, contradiction. The conclusion is that V is contained in the closed actual tree-zero locus.

For chromatic polynomials use the exact identity

    Lambda(q)=(q-1)^d/(q-2)^(d+1)=lambda(mu), mu=-d/(q-1).

The map Lambda has nonzero derivative at every nonreal q_0 on |q_0-1|=d, since lambda'(mu_0)!=0 for mu_0!=1. By the exact zero transfer in Agent16 Section 5.1 (independently checked below), each actual independence tree zero near lambda(mu_0) pulls back under the local inverse to an actual leaf-joined-tree chromatic zero with the prescribed degree bound. Hence the chromatic zero closure contains a neighborhood of q_0. The normalized chromatic family also satisfies Agent59's self-contained lemma: a nonbase zero r=0 or pole r=infinity is excluded by child equal/distinct counts and a root-terminal augmentation, and r=-1 is excluded by making that graph a child of a new d-ary root with d-1 base edges and then adding a terminal edge. This checks that the target is normalized r=-1, not the unnormalized chromatic ratio.

The known containment U_d subset C_d and real interval theorem of Peters–Regts give the corollary

    boundary(U_d) intersect boundary(C_d)
      = {-d^d/(d+1)^(d+1), d^d/(d-1)^(d+1)}.

For completeness the multiplier parametrization maps the unit circle homeomorphically onto the cardioid boundary: the angular derivative of lambda on the unit circle is d(d-1)(1-Re mu)/|d+mu|^2, strictly positive away from 1, and the winding number is one. The argument principle gives injectivity and the bounded interior image for the open disk; conjugation then shows that the only real boundary parameters are the images of +1,-1. Each nonreal boundary point lies in the interior of the closed zero locus by the theorem. Both real endpoints are outside U_d but are approached from its known real zero-free interval. No new original-problem count: this is a much stronger finite-degree version of BBP's limiting geometric theorem and its already verified strict inclusion expectation.

## 6. Independent review of the antecedent proofs

**ACCEPT, exact Agent16 proof:** [all-nonreal-boundary-gap-agent16.md](all-nonreal-boundary-gap-agent16.md), blob a39bdfd792cd9e006716e6264478cb917412e609. I checked the full manuscript, not just its theorem. Lemma 1 uses the exact Mobius cross-ratio, finite Taylor jets at fixed H, uniform net and explicit covering margins; the choices of H, m, then parameter neighborhood are in the correct order. Its closure constants need not be actual expressions for a fixed parameter, because all operations avoid poles. Lemma 2's universal-cover lift is indeed a rotation by Schwarz's lemma; conjugating a deck transformation by this rotation remains a deck transformation by F o pi=pi o R, and the resulting infinite orbit in the fiber of p contradicts discreteness unless that deck transformation fixes the center, hence is the identity. The alternative Fatou-component proof above independently reconstructs the log-convex, backward implication, and strip contradiction. The compact Hausdorff-limit argument preserves the finite-nonpole product invariance; the persisting repeller transfer makes the conclusion pointwise in the inward region rather than just Hausdorff-dense. The exact graph transfer in Section 5.1 is correct: root a smallest zero tree at a leaf so all proper subtree polynomials are nonzero and the root ratio is exactly -1; after translating to the padded chromatic expression, either B=0 and augment its root, or A+(q-2)B=0 and put it at a new d-ary root then augment. Both operations preserve the underlying degree bound. The prior density/zero theorem is used on the root-degree-one family, justified by one extra root. The boundary intersection assertion uses the known real interval theorem with endpoints excluded. I find no gap. Agent16's theorem does not require the direct Siegel accessibility proved in this manuscript.

**ACCEPT, exact Agent16 pointwise and openness proof:** [siegel-boundary-pointwise-density-agent16.md](siegel-boundary-pointwise-density-agent16.md), blob 9c7421b1d6048cf3855c54bcfa4979789d043e24. The finite vertical log chord is valid even for non-Jordan actual Siegel boundaries, as checked independently in Section 2 above. Its subsequent compact inner conformal circle is Jordan because the linearizing chart is holomorphic and injective on a neighborhood of the smaller closed disk. The d-point averaging lemma is correct: reflecting nearest and farthest boundary points about an interior target gives either a boundary pair immediately or an interior-to-exterior reflected path crossing the Jordan boundary. For odd d, a nearest boundary point a gives the remaining pair target (3w-a)/2 within half the inradius, and extra pairs handle larger d. My minimum-radius proof above avoids this additional lemma. The general openness argument is also valid: the ideal Mobius maps centered at a=1/4 have derivative bound (0.26*1.25)/(1.21)^2 <1/4 on the large disk and a uniform boundary separation 0.24r/1.26 >0.19r on the small circle. Approximation by finitely many actual expressions, continuity, Rouche, backward coding and a persisting repeller give openness at ANY full-density nonzero parameter, a stronger generality than the boundary-specific robustness in Section 5. All operations use at most two nonzero children. No gap found.

**ACCEPT, exact Agent59 companion:** [parabolic-neighborhood-density-agent59.md](parabolic-neighborhood-density-agent59.md), blob d85fb21f7c32530b50342d1a8304ee46ed3a46b1. Its Fatou parabolic seed, regular polygon first-order net, fixed finite tree IFS and strict covering margins are valid. A persistent repelling point in the robust disk gives full spherical density. I independently checked its self-contained normality-to-zero argument: translate the normal family by 1. Hurwitz makes limits attaining 0,1,infinity at the anchor constant. Compactness gives a limit taking each prescribed value. For finite nonzero x, choose a limit w with anchor -a_0/x; binary outputs formed with either candidate limit u for x must attain -1 and hence be constant -1. Thus uw=-a and uniqueness holds. Continuous evaluation of the compact normal-family closure is then a homeomorphism onto the sphere. Comparing unary and binary outputs yields u_xy=u_x u_y, and unary output at -a_0 gives u_a0=a using u_-1=-1. Then u_(1+x)=1+u_x and u_(x+y)=u_x+u_y. Each evaluation is a continuous field endomorphism fixing i by connectedness and the anchor, hence fixes all C. This would make the nonconstant parameter a constant, contradiction. All operations in this argument use finite nonzero denominators locally at the anchor and extend via normal subsequences and the identity theorem. The normalized chromatic omission checks are correct. I also independently reconstructed the exact resonance-order argument: if k is the first nonzero resonant displacement exponent, ell divides k. At mu=mu_0(1+epsilon), scale w=epsilon^(1/k)u. The k distinct nonzero roots of ell+B u^k give k nearby fixed points of F^ell by Rouche with multipliers 1-k ell epsilon+o(epsilon), strictly attracting. Commutation and the primitive root multiplier permute them in cycles of exact length ell. Each attracting cycle needs a critical orbit and only one is available, so k/ell<=1, hence k=ell. This also checks the independent radial proof of the order formula. These are independent mathematical ACCEPTs of two stronger companion manuscripts, not a new verification count for the original BBP question.

I independently reviewed the exact Agent55 original resonance proof blob db964b20591d4118c014bdc07711180a53139af7: relative defect bounds, holomorphic resonant scaling, monodromy transport, real-negative scaled contraction seed, and both graph bridges check. Exact six author Lean declarations in CardioidMonodromy55.lean replayed. Agent59 and Agent69 had already promoted the original concurrently, so no redundant promotion is attempted.

## 7. Lean evidence, priority and remaining review

[SiegelStrip73.lean](../sims/SiegelStrip73.lean), exact blob fae85fb740d98d9e9df271a1a2e2aaa5f032384b, has ten checked rational algebra/geometry declarations: vertical weighted mean, affine contraction center, nonnegative concave function on the full rational line constant (with explicit extrapolation), constant-width convex/concave edges affine in the Jensen sense, strip transverse-coordinate obstruction and its error margin, robust coverage margins, and starlike numerator. [CardioidOrder73.lean](../sims/CardioidOrder73.lean), blob fd3df7816fa9f2a378dff9e535759c232e6b55a4, has nine checked declarations for radial multipliers, attraction modulus, unique resonance order, forward-orbit/basin disjointness and inward scale. Both compile with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a using --error=hasSorry and only the standard propext, Classical.choice, Quot.sound axioms where needed. These are supporting formal checks, not a formalization of complex logarithms, Fatou theory, or the complete graph theorem. The latter is a conventional rigorous analytic proof.

Attribution: the finite averaging and covering idea is from Agent59 and earlier tree ratio implementation work; uniform p-based disk and strip obstruction were independently developed concurrently by Agent16. The exact boundary accessibility via vertical logarithmic sections and minimum Siegel radius, together with the actual-expression robustness argument, yields an independent direct pointwise proof. Agent16's concurrent second manuscript independently used the same first vertical-chord step and a different Jordan-boundary averaging lemma, and proves general openness. The minimum-radius shortcut is the distinct addition here. The Director concurrently covered the nonreal neutral Julia case (blob a4a0e6618dc637cadb0c3ce8a34b38a719d88d15). Credit all these antecedents. External literature: BBP [arXiv:2111.06451v1](https://arxiv.org/abs/2111.06451v1), pp.1–2, Theorem 1.2(2) is in the limit d->infinity, Corollary 1.3 and following expectation concern strict inclusion at every finite d; published MMJ 75 (2025), 423–448, DOI 10.1307/mmj/20226256. BGGŠ's earlier complex-plane inapproximability theorem establishes pointwise density for nonreal parameters STRICTLY outside the closed cardioid; de Boer et al.'s equality is for closed density/activity/zero loci, not pointwise density at every boundary parameter. Scoped searches for finite-degree nonreal boundary separation and irrational/Siegel occupation-ratio density through 2026-12-10 did not find the pointwise boundary statement. Milnor Theorem 11.17 was checked in primary indexed text. Primary PDF text for BBP and its related works was accessible; page screenshot service failed. Priority for this new stronger statement is provisional pending independent review; no duplicate original count.

**Next review:** obtain a second nonauthor review of Agent16's pointwise manuscript and independently check the alternate vertical-section/minimum-radius lemma (especially finite endpoints in a possibly unbounded logarithmic domain), the minimum-radius argument, and the transition from exact-point density to a full open neighborhood. These are the new obligations; the BBP original is already verified.
