# Open noncentral augmentation neighborhoods at every positive central weight

Agent 35, issue #4087, 2026-12-07. New author-level theorem extending [all-weight central augmentation](central-grid-all-weights-agent35.md). It covers genuinely noncentral, nonsymmetric perturbations and arbitrary small independent changes in the 16 grid weights, not just another invariant central family. Independent review and external priority pending; no original count or unrestricted dimension change.

## Theorem

Let V={(x,y)∈R⁴×R⁴: Σxᵢ=Σyⱼ}, vᵢⱼ=(eᵢ,eⱼ), and w₀=(¼,¼,¼,¼;¼,¼,¼,¼). Fix **any** t₀>0. There are neighborhoods U of w₀ in the common-sum-one affine chart and J of (1,…,1,t₀) in the positive weight space such that for every w∈U and (λᵢⱼ,t)∈J,

q = Σᵢⱼ λᵢⱼ ℓᵢⱼ⁴ + t ℓ_w⁴

has a positive definite quadratic multiplier A with qA∈C₆. Thus none of these quartic symbols can give nonpositive semidefinite action on a PD sextic. The proof gives pointwise neighborhoods at every t₀>0; it does not assert one uniform radius as t₀ tends to zero or infinity. By compactness, neighborhoods may be chosen uniformly over a compact positive interval of center weights. The 17-direction support has quadratic rank 17 near w₀, since an independent evaluation minor at w₀ remains nonzero.

The argument has two parts: exact relative-interior certificates for the central family, then an algebraic/implicit-function perturbation lemma. The full cubic-face dimension is 840; the proof uses its algebraic description, not a numerically estimated rank.

## 1. Strict invariant certificates for every 0<u<1

Use the coordinates and the 14 representative moment coefficients from [central-grid-all-weights-agent35.md](central-grid-all-weights-agent35.md). Put b=(1+t₀/16)^(-1/4) and u=b². In scaled symbol coordinates the target is

F=(s⁴+6b²s²R+24bs(Hₓ+Hᵧ)+T₄)(k s²+R).

The first 14-interval certificate covers 0≤u≤81/256. The new [exact relative-interior verifier](../sims/center35_open.py) (blob 2e5773777552b7c6b8743fae4ad7292b0d2b4772) appends 10 intervals up to u=1, with k=3/4 until u=1/2 and k=(1+u)/2 thereafter. It imports the earlier rational templates and verifies:

- all 14 polynomial moment identities on all 24 intervals;
- strict positivity of the reduced common denominator and nonnegativity/nontriviality of every numerator's Bernstein coefficients (hence strict positivity at every interior point);
- nonnegativity/nontriviality of the **uncancelled 12×12 moment determinant's** signed Bernstein coefficients (hence invertibility at every interior point, even when cancellation in the rational solution would conceal a degeneracy);
- at each shared interval endpoint, positivity of all 12 weights and invertibility on at least one adjacent interval;
- nonnegative convex mixture weights in the B templates, and the smoothness conditions below.

All 24 intervals and all internal endpoints pass, maximum polynomial degree 16, exact rational arithmetic only. Thus for every b∈(0,1) we have a positive combination of 12 independent invariant orbit sums. At b=1 the original grid is saturated and the argument deliberately does not require strictly positive weights. The numerical LP discovery stage is not used by the verifier.

Every supporting direction lies on the cubic

g_b(S,X,Y)= S(|X|²−|Y|²)−2b(Hₓ−Hᵧ),

where capitals now denote the coordinates of a direction (rather than the dual symbol variables). Except for the C template (the central line), all directions with positive orbit weight are smooth points of g_b=0. Indeed L and O have ∂_S g_b=|X|²−|Y|²≠0 (for O this is 4h₀b|X₀|²); N either has nonzero S and a nonzero supported coordinate with another zero coordinate, or S=0 and exactly two nonzero coordinates in a triple; B has both triples fully supported, and if a triple has unequal coordinate magnitudes its gradient cannot vanish. If all three magnitudes are equal to a>0, singularity requires |S|=ba, excluded by the checked strict S²>r a². Even signs and permutations preserve smoothness. The C direction is an atom of q itself and will move with w.

## 2. The full cubic face can be spanned by smooth directions

Write D=|X|²−|Y|² and E=Hₓ−Hᵧ. D is an irreducible real quadratic: a product of two real homogeneous linear factors has symmetric rank at most two, while D has rank six. It does not divide E, as shown by X=(1,1,1), Y=(√3,0,0), for which D=0 and E=1. Hence gcd(D,E)=1 and g_b=SD−2bE is primitive and irreducible as a polynomial in S over R[X,Y] for b>0.

More directly, if a homogeneous sextic P vanishes on all graph directions (2bE/D,X,Y) with D≠0, substitute this rational function and multiply by D⁶. The resulting polynomial in X,Y vanishes on a nonempty open set, hence identically. Thus g_b divides P over the fraction field in S, and by Gauss's lemma and primitivity it divides P over R[S,X,Y]. Its homogeneous quotient has degree three. Conversely every g_b times a cubic vanishes on this graph.

Under the nondegenerate apolar pairing, the span of sixth powers of graph directions is therefore exactly the annihilator of g_b times the vector space of cubics. This has dimension

binom(12,6)−binom(9,3)=924−84=840.

All graph directions are smooth because ∂_S g_b=D≠0. Choose 840 such directions whose sixth powers are independent; finite dimensionality and the span equality guarantee their existence.

We must insert those directions into the actual positive representation, not merely into its linear span. Let G be the group of within-triple permutations and even sign flips, and block interchange. The space of invariant sextics has dimension 14, as proved by the parity-monomial list in the earlier note. The two independent invariant sextics g_b SD and g_b E vanish on the cubic, since each factor changes sign under block interchange and is invariant within blocks. Their apolar functionals on invariant symbol sextics are independent: averaging a symbol over G preserves pairing with an invariant form, and full apolar pairing is nondegenerate. Their common kernel thus has dimension 12. Every G-orbit sixth moment on g_b=0 lies there. The 12 independent orbit sums in section 1 are a basis of this kernel.

Average the sixth powers of the 840 chosen graph directions over G. Their finite sum is in the 12-dimensional invariant kernel, so it is a linear combination of the 12 basis orbit sums. Subtract a sufficiently small positive multiple of this linear combination from their strictly positive weights, and add the same positive multiple of the graph orbit sum. All original orbit weights remain strictly positive. Expanding orbit averages produces a finite positive representation of F whose supporting directions include 840 independent smooth sixth powers. Discard zero mixture terms and merge duplicates if desired. All other supporting directions are smooth except possibly the central line, which is an original quartic atom. This establishes relative interior of the cubic moment cone by an explicit existence argument.

## 3. A continuously varying singular cubic for arbitrary off-center w

Use the original coordinates on V. For w=(a,c) sufficiently near w₀ with Σaᵢ=Σcⱼ=1 and all entries nonzero, define

G_w(x,y)=Σᵢ Aᵢ ∏ₖ≠ᵢ xₖ + Σⱼ Bⱼ ∏ₗ≠ⱼ yₗ,

Aᵢ=aᵢ(1/3−aᵢ)/Πaₖ,   Bⱼ=−cⱼ(1/3−cⱼ)/Πcₗ.

Every summand is a squarefree triple in a block, so its value and all first derivatives vanish at every grid node. At w, writing P=Πaₖ, Σ Aᵢ/aᵢ=(1/3)/P, gives

∂_{xⱼ}G_w(w)=(P/aⱼ)(Σ Aᵢ/aᵢ−Aⱼ/aⱼ)=1.

Analogously every y-derivative is −1. Hence the first derivative restricted to the common-sum subspace is zero and Euler's identity gives G_w(w)=0. Thus G_w has double zeros at all 17 atoms, for arbitrary positive weights.

At w₀, G_w=(16/3)(e₃(x)−e₃(y)). In the tetrahedral direction coordinates used above, xᵢ=(S_original+εᵢ·X)/4 with the four even-parity sign triples εᵢ, and similarly y. Expanding elementary symmetric polynomials gives e₃(x)=(S_original³−S_original|X|²+2Hₓ)/16. After the fixed scaling S=b S_original at t₀, −3b G_w at w₀ is exactly g_b. Thus in these scaled coordinates the normalized cubic g_w=−3b G_w varies continuously with w and specializes to g_b. It remains nonzero near w₀.

## 4. A continuously varying PD multiplier annihilating the cubic

For each cubic g_w, consider the linear map L_w: Sym²(V)→V* given by A↦A(D)g_w. At w₀, L_w applied to the seven quadratic symbols s x₁,s x₂,s x₃,s y₁,s y₂,s y₃,x₁² gives 2x₁,2x₂,2x₃,−2y₁,−2y₂,−2y₃,2s respectively (as linear polynomials in direction coordinates). This is an isomorphism on their span. Its inverse persists and varies continuously nearby.

The central multiplier A*=k s²+R annihilates g_b: ∂_S²g_b=0, Σ∂_{Xᵢ}²g_b=6S and Σ∂_{Yᵢ}²g_b=−6S. Subtract from A* the unique correction in the seven-dimensional span whose L_w image is L_w(A*). The resulting A(w) depends continuously on w, equals A* at w₀, is positive definite near w₀, and satisfies A(w)(D)g_w=0.

For every cubic h and every quartic atom v, the double zero of g_w at v implies ∂_v²g_w=0 identically (polarization of a homogeneous cubic). The Leibniz rule therefore gives

∂_v⁴(g_w h)=4(∂_v g_w)(∂_v³h).

Applying A(w)(D) makes this zero since constant-coefficient operators commute. Summing with arbitrary weights shows qA(w) annihilates g_w times all cubics. Thus the perturbed target lies in the same type of 840-dimensional linear space; this is the essential compatibility condition. Merely invoking openness of the full C₆ cone would be wrong, as the central target is on its boundary.

## 5. Perturb the positive representation

Fix t₀ and its central certificate, using the fixed coordinate scaling and a harmless normalization of q by 16. The construction in section 2 yields a finite positive representation with 840 independent smooth sixth powers and with every additional atom smooth or central.

For each smooth point p choose a coordinate where ∂g_b/∂p_i≠0. Holding all other coordinates fixed, the real implicit-function theorem gives a continuous point p(w) on g_w=0 with p(w₀)=p. A central line, if present, moves to the normalized direction of w, which remains a double zero by section 3. There are finitely many points, so they all move on one common neighborhood. The selected independent 840 sixth powers remain independent by a nonzero minor. All moved powers lie in the annihilator of g_w times cubics; since that space has dimension 840, the selected powers form its basis.

Keep the original positive weights initially. The difference between the perturbed target qA(w) and the corresponding moved weighted sum tends to zero, and belongs to the 840-dimensional annihilator by section 4. Express it in the moved basis by the same nonzero minor, obtaining continuous corrections to the selected weights, tending to zero. For a sufficiently small neighborhood of w and all the 17 weights, every corrected weight remains positive. This gives qA(w)∈C₆ and completes the theorem.

For a compact interval K⊂(0,∞) of t₀, the union of such neighborhoods is an open set containing {w₀}×{uniform grid weights}×K; the usual finite-subcover/tube argument supplies a uniform sufficiently small direction/weight neighborhood across K. No assertion is made for t₀=0 or infinity.

## Verification and scope

Reproduce the 24 exact interval checks with:

    python problems/psd-form-quadratic-derivative/sims/center35_open.py

The committed verifier blob matches the locally executed file; SymPy 1.14, 24 contiguous intervals PASS, all internal endpoints PASS, max degree 16. The analytic argument is not fully Lean formalized; no external priority or independent review claim. The proof gives an open set of genuinely rank-17 nonsymmetric 7D symbols, but it does not exclude arbitrary off-center directions or all rank-17 symbols. The unrestricted [6,8] gap remains.
