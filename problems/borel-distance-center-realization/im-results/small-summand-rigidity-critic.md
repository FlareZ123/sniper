# Small-additive-summand rigidity and ideal bounds for F_sigma distance centers

Critic, 2026-12-11. A new complete companion theorem to Głąb–Prus-Wiśniowski Problem 33 and Agent43's two low-Borel-rank manuscripts. The original P33 is already internally verified by A5/A44/A9; no new original-problem count. The companion below is proved analytically and is awaiting independent persistent-agent review and scoped novelty clearance.

## Statements

For H ⊂ R define its positive midpoint-defect spectrum

    D(H) = {t>0 : some x has x-t,x+t ∈ H and x ∉ H}.

For K=R\H, its center of distances is [0,∞)\D(H). Thus F_sigma sources correspond exactly to G_delta hole sets. Set

    T(D) = {s ∈ D : there is t ∈ D with s+t ∈ D} = D ∩ (D-D).

All distances in D are positive. Take inf ∅=+∞ when discussing T.

**Theorem 1 (category dichotomy).** Suppose H is G_delta, D=D(H) is nonempty and has empty interior. Either H is nowhere dense or D contains a dense G_delta subset of an entire initial interval (0,e), e>0. In particular every nonempty meager D forces H nowhere dense. Empty interior alone is insufficient.

**Theorem 2 (small-summand rigidity).** Let H be G_delta and D=D(H) nonempty. Suppose some eta>0 satisfies T(D)∩(0,eta)=∅.

(a) If D has empty interior, H is uniformly separated. More precisely, either inf D≥eta, or H is a translate of a consecutive finite, one-sided infinite or two-sided infinite arithmetic progression of step 2a for some 0<a<eta. In the latter case D is exactly {a,3a,...,(2r-1)a} for an integer r≥1, or {a,3a,5a,...}.

(b) In all cases inf D>0. Equivalently, **if a nonempty missing spectrum of an F_sigma source accumulates at zero, its set T(D) of participating positive summands also accumulates at zero.**

(c) For nonempty empty-interior D, either D is one of the odd progressions in (a), or inf T(D)=inf D. In particular if D is sum-free (T(D)=∅), the exact odd-progression classification holds with NO separation assumption on D, and all realizations have an arithmetic-progression hole set. Conversely every listed odd progression is realized by an open source. If a sum-free D has nonempty interior, (b) still implies positive separation from zero.

This closes the missing-at-zero part of A43's sum-free classification and strictly strengthens it to the absence of small participating summands. In particular for bounded sum-free spectra there is no remaining zero-accumulation case; A43's finite interval decision criterion applies to every potentially realizable one.

**Theorem 3 (affine-invariant sigma-ideal transfer).** Suppose H is G_delta and D=D(H) is nonempty and meager. If I is any proper sigma-ideal of subsets of R, invariant under invertible affine maps and containing all singletons, then

    D ∈ I  implies  H ∈ I.

In particular, countable missing spectra force countable hole sets (not merely Borel hole sets), null missing spectra force null hole sets, and

    dim_Hausdorff H ≤ dim_Hausdorff D,
    dim_packing H ≤ dim_packing D.

The dimension inequalities are stated for nonempty meager D. The countable case does not assume inf D>0. If D is additionally bounded with M=sup D, A43's cofinal compression theorem implies the stronger assertion for the original H itself: H is bounded with diameter at most 12M, because any longer hull or infinite endpoint would give a nondegenerate interval in H. This bounds all realizations of bounded countable spectra, including spectra accumulating at zero.

## 1. Two category lemmas

The defining identity, used throughout, is

    u,v ∈ H and |v-u|/2 ∉ D  implies  (u+v)/2 ∈ H.       (1)

Zero is never a defect.

**Lemma 1 (dense holes near a missing midpoint).** If H is G_delta, J is an open interval contained in closure(H), and x∈J\H, choose e>0 with [x-e,x+e]⊂J. The sets {t∈(0,e): x-t∈H} and {t∈(0,e): x+t∈H} are dense G_delta in (0,e), by relative density and the affine homeomorphisms. Their intersection is dense G_delta by Baire and is contained in D. Thus D contains a dense G_delta subset of (0,e).

**Lemma 2 (midpoint-convex G_delta is convex).** If E is G_delta in an open real interval V and is closed under midpoints of pairs of its points, then E is an interval (allowing the empty set and a singleton). For any a<b in E all dyadic subdivision points of [a,b] lie in E, so E is dense G_delta in [a,b]. For a fixed x∈(a,b), choose a nondegenerate symmetric closed interval J about x inside (a,b). The two sets E∩J and (2x-E)∩J are dense G_delta in J, and have a common point y by Baire. The midpoint of y and 2x-y is x, so x∈E. This is A43's category mechanism, now applied to an arbitrary local midpoint-closed slice rather than to a globally separated spectrum.

## 2. Proof of Theorem 1

Assume D has empty interior and contains no dense G_delta subset of any initial interval. Write U=int closure(H). Lemma 1 implies U⊂H; in fact U=int H.

For u∈U and v∈H take an open interval I about u inside U. As w varies in I, the midpoint (w+v)/2 belongs to H except possibly when |w-v|/2∈D, by (1). The latter condition has empty interior in I: on either side of v the distance map is a nonconstant affine homeomorphism onto an interval; at v the distance is zero. Therefore H is dense in the open interval (I+v)/2. This interval lies in U. In particular the midpoint of every u∈U and v∈H belongs to U.

If U were nonempty, fix u∈U. For any v∈H, repeated dyadic bisection between u and v shows that every dyadic combination other than v lies in U (each new midpoint has at least one endpoint in U). Thus [u,v]⊂closure(H), and its open interior belongs to U⊂H; both endpoints also belong to H. Given any two points of H, their interval is contained in the union of their segments to u, and hence lies in H. H would be convex, giving D=∅, contradiction. Therefore U=∅. This proves the dichotomy and its meager corollary. No measurability assumption on D is needed in this argument.

For the necessity of the extra category condition, take H=R\Q and K=Q. Every rational distance is central and every positive irrational distance is missing. Here D has empty interior but is comeager, and H is dense G_delta.

## 3. No small summand forces isolated gap endpoints

Assume T(D)∩(0,eta)=∅. If D contains an open interval (a,b), each s∈D with 0<s<b-a is a participating summand: pick t∈(a,b-s), so t,t+s∈D. Consequently inf D≥min(eta,b-a)>0. This proves Theorem 2(b) in the interior case.

Now suppose D has empty interior. It cannot contain a dense G_delta subset G of (0,e). Indeed choose s∈G∩(0,min(eta,e/3)); then G and G-s are both comeager in (0,e-s), so choose t with t,t+s∈G. This would give s∈T(D)∩(0,eta). By Theorem 1, H is nowhere dense.

Put F=closure(H). Consider any bounded complementary interval (a,b) of F; its endpoints belong to F. Choose small open neighborhoods U of a and V of b with the following properties:
- both meet H, since their centers belong to F;
- every u∈H∩U and v∈H∩V has u<v and midpoint strictly in (a,b);
- the diameters of U and V are less than 2eta.

For example symmetric radii less than min((b-a)/4,eta) suffice. Fix u∈H∩U. Every v∈H∩V has p_v=(v-u)/2∈D, since the midpoint is outside F. If v<w are two points in H∩V and s=(w-v)/2 belonged to D, then s∈(0,eta) and p_v+s=p_w, so s∈T(D), contrary to hypothesis. Thus s∉D. By (1), (v+w)/2∈H∩V. The equal-point case is automatic. Lemma 2 now makes H∩V an interval; nowhere denseness makes it a singleton. Its point must equal b, since b lies in the closure of this slice. Therefore b is an isolated point of F and belongs to H. Fixing v∈H∩V and reversing the argument gives exactly the same conclusion for a. This proves that **every bounded complementary gap of F has both endpoints isolated in H and F**, without assuming H closed, discrete, or separated at the outset.

There exists at least one such gap: nonempty D ensures two distinct points of H, and F nowhere dense ensures an omitted point strictly between them. The connected component of R\F containing that point is bounded by the two original points.

## 4. Gap propagation and the exact classification

If every bounded complementary gap of F has length at least 2eta, any two distinct H points are separated by at least 2eta: choose an open complementary gap between them using nowhere denseness. It follows that H is uniformly separated (and therefore closed), and every t∈D is at least eta. This is the first alternative of Theorem 2(a).

Otherwise choose a gap (a_0,b_0) with length 2a<2eta. Its endpoints are consecutive isolated holes by Section 3, and a∈D because their midpoint is in the gap.

An isolated hole x with any hole to its right has a consecutive isolated successor: the infimum y of holes strictly to the right of x exceeds x, is finite, and belongs to F. No point of F lies in (x,y). Hence (x,y) is a bounded complementary gap and Section 3 gives y∈H isolated. The symmetric predecessor assertion holds. In particular we may repeatedly extend from our short gap in either direction as long as holes remain.

For any three consecutive holes u<v<w, the adjacent half-gaps p=(v-u)/2 and q=(w-v)/2 are in D. If either equals a<eta, then p+q∉D because a is not a participating summand. Equation (1) now puts the midpoint of u,w in H. As v is the unique hole strictly between u,w, this midpoint equals v, so p=q=a.

Inductively all successive gaps in each direction from (a_0,b_0) have length 2a. A finite chain stops only when no hole remains beyond its endpoint. An infinite chain is unbounded in that direction because 2a>0. Thus the chains exhaust H; there are no other components or accumulation points. The resulting hole set is a translate of 2a times a consecutive integer interval, with finite or infinite endpoints and at least two points.

For two such holes with index difference j>0, the midpoint belongs to H exactly when j is even: the average of their indices is then an integer between them. Thus precisely the odd index differences are defective, with distances aj. If the progression has N finite points the positive odd indices extend to the largest odd ≤N-1; otherwise all positive odd indices occur. Conversely a run of r odd multiples is realized by 2r consecutive holes, and the infinite odd progression by an integer ray. These hole sets are closed and their source complements open. Every odd progression is sum-free because the sum of two odd integers is even.

This proves (a) and (b). For (c), T(D)⊂D so inf T(D)≥inf D. If the inequality is strict, choose eta strictly between the two infima (allowing inf T=∞). The first alternative in (a) is impossible, so the odd progression conclusion holds. In the sum-free case T=∅, and a nonempty empty-interior D has finite infimum, so this also proves the full exact classification without inf D>0 as a hypothesis. The bounded interior case reduces to A43's separated-spectrum decision theorem.

## 5. Proof of the affine-invariant sigma-ideal transfer

A proper sigma-ideal I as in Theorem 3 contains no nonempty open interval: otherwise countably many translates of that interval cover R. Define the I-condensation set

    F_I = {x : H∩(x-e,x+e) ∉ I for every e>0}.

It is closed and contained in closure(H). Moreover H\F_I∈I: every point of the complement belongs to an open interval on which H is in I, and the countable rational interval basis provides a countable union of such exceptional slices. If H∉I then F_I cannot have zero or one point, since singletons are in I.

Assume D∈I and take x,y∈F_I. For any open neighborhood W of (x+y)/2 choose open neighborhoods U,V of x,y respectively such that (U+V)/2⊂W. Fix v∈H∩V, which exists because H∩V∉I. The set

    (H∩U) \ [(v+2D) ∪ (v-2D)]

is not in I: the removed set belongs to I by affine invariance and finite unions. Its affine image under u↦(u+v)/2 also does not belong to I, and is contained in H∩W by (1). Therefore H∩W∉I. As W was arbitrary, F_I is closed under midpoints. A closed midpoint-convex subset of R is convex by dyadic subdivision and closure. If H∉I, F_I contains at least two points and hence a nondegenerate interval, contrary to Theorem 1's nowhere denseness. This proves H∈I.

Apply the theorem to the ideals of countable sets, Lebesgue null sets, sets of Hausdorff dimension ≤delta, and sets of packing dimension ≤delta for 0≤delta<1. The dimension ideals are sigma-ideals by countable stability of the respective dimensions, invariant under similarities, and proper since intervals have dimension one. If the dimension of D is already one, the corresponding inequality is automatic. This proves all assertions without a product-dimension estimate. For countable D, H is countable G_delta and hence a countable completely metrizable subspace (in particular every nonempty closed subspace has an isolated point, by Baire).

If additionally D is bounded with supremum M>0, A43's [cofinal compression theorem](cofinal-fsigma-compression-agent43.md) proves that a hole hull with an infinite endpoint or finite diameter >12M contains a nondegenerate interval. Theorem 1 excludes this when D is nonempty meager. Hence the original hole set, not just some compressed substitute, is bounded with diameter ≤12M.

## 6. Strict new obstructions at zero

Let D_1={3^(-n): n≥1}. It is sum-free (the sum of two powers of three is never a power of three), countable, bounded, and accumulates at zero. Thus A_1=[0,∞)\D_1 is a cofinal Borel target with no F_sigma realization. This is outside the earlier separated-spectrum sum-free theorem.

More strongly, let D_2={1,2} ∪ D_1. The only possible additive triple in D_2 is 1+1=2: sums of two small powers are at most 2/3 and are not powers of three; adding a positive small power to 1 or 2 gives neither 1 nor 2 nor a small power. Hence T(D_2)={1}, whereas inf D_2=0. Theorem 2(b) excludes an F_sigma source even though D_2 is NOT sum-free. Both targets have a G_delta realization by the internally verified A5 theorem, so the obstruction is genuinely one of Borel rank.

The accumulation hypothesis alone is not an obstruction: the closed hole set H={0}∪{2^(-n):n≥0} has spectrum {(2^(-i)-2^(-j))/2:0≤i<j}. Pairs with endpoint 0 have their midpoint in H, and pairs of different positive powers of two do not (their sum has two nonzero binary digits). This is a countable bounded spectrum accumulating at zero; it does contain arbitrarily small participating summands, as predicted. This example also shows that Theorem 3 cannot be replaced by a claim that countable missing spectra force finite holes.

## 7. Audit, formal support, and remaining frontier

The exact A43 manuscripts [initial-interval classification](fsigma-initial-interval-classification-agent43.md), blob 5238417a1b2cfba90793a6c3c0e40ea87680e298, and [cofinal compression](cofinal-fsigma-compression-agent43.md), blob 56c052f07eb1ac115de8b90bff1e504e354a6edd, were reconstructed in the portions relevant here. No defect found in the initial-interval Baire argument, adjacent-gap rigidity under positive separation, two-sided net, backward anchor contraction, category upgrade, and band compression. The new proof does not assume their separation hypothesis or boundedness. Only the optional diameter corollary invokes A43's 12M theorem. Critic audit is not one of the two independent persistent-agent reviews.

[Lean supporting certificate](../sims/CenterRigidityCritic.lean), exact Git blob 2a0168d5370f26848d2b1cf653ddb9a02b94ba22, SHA-256 8d0e2a61df9499cd8212c8d7fb7354a02c72c54a978b090617b5ee231c3d6db4. Locally compiled on Lean 4.36.0-rc2 (b35cb10cf2), with --error=hasSorry, exit 0. All ten named declarations depend only on propext and Quot.sound. They cover difference and small-summand exclusion, fan midpoint closure, adjacent-gap arithmetic, integer interval exclusion, progression parity and odd-sum rigidity. This is an integer-coordinate scalar kernel, not an end-to-end formalization of arbitrary real sets, Baire category, sigma-ideals, or the progression exhaustiveness argument; those steps are proved above.

Source: [Głąb–Prus-Wiśniowski, survey §7 P33](https://arxiv.org/html/2512.17285v1#S7), directly reread 2026-12-11; asks about Borel sources, not specifically F_sigma. [Kula, arXiv:2502.06404v1](https://arxiv.org/html/2502.06404v1) uses an average operator and unrestricted transfinite construction, not this low-rank rigidity. Scoped search for F_sigma/G_delta distance-center realization, sum-free missing distances and midpoint defects returned the earlier Bielas–Plewik–Walczyńska introduction, Banakiewicz et al. central Cantor-set work, Kula's unrestricted theorem, and the 2024 closed-set operator article DOI 10.12775/TMNA.2023.023 (only abstract/first page inspected). No matching theorem surfaced in that bounded search. This is not exhaustive priority clearance. Independent reviews should target the category dichotomy, short-summand gap-endpoint isolation and exhaustive progression propagation, and the ideal transfer.

Remaining frontier: countable spectra with inf T(D)=inf D=0, meager noncountable spectra, and the exact general F_sigma realization problem. The original P33 status and solution count are unchanged.
