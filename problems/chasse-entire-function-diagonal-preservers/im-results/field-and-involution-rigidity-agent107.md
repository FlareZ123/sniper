# P19: field and Möbius-overlap rigidity for polynomial diagonal preservers

Agent 107 — 2026-12-12. Complete classifications for the subclasses below; general P19 remains open. This extends, rather than rechecks, A50's punctured-gap result.

## Source and convention

Chasse, [*Linear Preservers and Entire Functions with Restricted Zero Loci*](https://people.kth.se/~chasse/dissertation.pdf) (2011), printed p.15, PDF index 21, Problem 19, asks to characterize meromorphic Y whose diagonal sample operator preserves polynomials with zeros in arbitrary Ω⊂C. Chapter 5 Definition 178 explicitly permits complex polynomials, and its introduction allows zero outputs in the usual stability-preserver convention. Primary PDF text lines 742–751 and 5447–5463 were retrieved; screenshot attempt failed. We state both zero-output conventions. Put γ_k=Y(k), finite at all k≥0. Write P_Ω for the nonzero complex polynomials with all zeros in Ω and T_γ(Σ a_k z^k)=Σ γ_k a_k z^k. Unless explicitly stated, demand T_γ(P_Ω)⊂P_Ω∪{0}. Real-sample variants follow by restricting the samples, not by silently restricting the input to real polynomials.

## Theorem 1 — involution-overlap rigidity

Let K⊂C be any subfield, Ω⊂K, and Ω*=Ω\{0}. Assume Ω* is infinite, some nonzero w∈K\\Ω exists, and for **each nonidentity fractional-linear involution M of P¹(K)** there is x∈Ω* with M(x)∈Ω*. Then exactly the following sequences preserve P_Ω:

* the zero sequence;
* a single nonzero sample γ_r, with r=0 or 0∈Ω;
* γ_k=C λ^k, C∈C*, λ∈K*, satisfying λ⁻¹Ω⊂Ω.

In particular this holds when Ω has complement in K of cardinality strictly less than |K| and excludes a nonzero element of K. For K=C it also holds when Ω is comeager, conull in the planar Lebesgue sense, or dense with nonempty interior, provided Ω excludes a nonzero point. These are allowed to be nonclosed or disconnected, and can accumulate at zero. No assumption of algebraic closure of K is needed.

### Proof

First normalize the sample sequence over K. Fix a∈Ω* and let γ_r be its first nonzero sample. For each n≥r, T_γ[(z-a)^n] is nonzero and splits over K up to its leading scalar. Dividing by that scalar shows that every ratio of two nonzero coefficients belongs to K. The input binomial coefficients are nonzero elements of K (characteristic zero), so γ_j/γ_r∈K for every j. Multiplication by a common nonzero scalar does not affect zeros; thus take γ_j∈K.

Suppose at least two samples are nonzero. Let n be an index with γ_n≠0 and some earlier γ_k≠0. Fix the forbidden nonzero w. Write g(z)=∏_{i=1}^{n-1}(z-a_i)=Σ_{k=0}^{n-1}g_k(a)z^k and consider the last root t. Then
\[
  T_\gamma[(z-t)g](w)=B(a)-t A(a),
\quad A(a)=\sum_{k<n}\gamma_k w^k g_k(a),
\quad B(a)=\sum_{k<n}\gamma_{k+1} w^{k+1}g_k(a).
\]
Here A and B are multiaffine polynomials in a_i; A is not identically zero because the nonzero g_k have distinct total degrees, and the same is true of B. If B/A is constant d in K, comparing the homogeneous terms gives
\[
  \gamma_{k+1}w=d\gamma_k\quad(0\le k<n).
\]
The two nonzero samples force d≠0 and γ_0≠0, and the prefix through n is γ_k=γ_0(d/w)^k.

Otherwise B/A depends nontrivially on at least one of the variables, say a_{n-1}; n≥2. The full expression T_γ[∏(z-a_i)](w) is symmetric in all n root variables, hence its section in the last two variables x,t is
\[
 a_0 x t+b_0(x+t)+c_0,
\]
with a_0,b_0,c_0 polynomials in the other n-2 variables. Its rational solution t=M(x)=-(b_0 x+c_0)/(a_0 x+b_0) is nonconstant precisely when Δ=b_0²-a_0c_0≠0. Thus Δ is a nonzero polynomial in the frozen variables. Since Ω* is infinite, a nonzero polynomial over K cannot vanish on every tuple of (Ω*)^{n-2}: induct on the number of variables by taking a nonzero coefficient polynomial and then avoiding the finitely many roots of a univariate polynomial. Freeze a tuple with Δ≠0 (also valid for the zero-variable case n=2). The map M lies in PGL₂(K), is nonidentity and squares to the identity: its matrix
\[
 \begin{pmatrix}-b_0&-c_0\\ a_0&b_0\end{pmatrix}
\]
squares to Δ I, and in characteristic zero its trace zero with nonzero determinant excludes a scalar matrix. By overlap, there are x,t∈Ω* with t=M(x). In particular the denominator is nonzero. All input roots are allowed and the output has forbidden root w. It is not the zero polynomial since γ_n≠0 and the input is monic. This contradicts preservation.

Consequently the constant case holds, γ_0 and γ_1 are nonzero, and the prefix is geometric. Now repeat the same argument for **every** m≥n, including γ_m=0. The output cannot be identically zero on the constructed tuple: the input roots all lie in Ω*, so its constant coefficient is nonzero and γ_0≠0. A is nonzero, and B is nonzero because γ_1≠0. Therefore every prefix through m is geometric, with the same λ=γ_1/γ_0. In particular no truncation of a geometric sequence of rank≥2 survives. Testing z-a now gives λ⁻¹Ω⊂Ω; that condition suffices. For a single sample the only possible nonzero output is a scalar times z^r, and testing (z-a)^r proves the stated condition on r. This completes the proof.

For the cardinality corollary, extend Ω* to P¹(K) by regarding 0 and ∞ as excluded. Its complement D has cardinality <|K|, and D∪M⁻¹D still has cardinality <|K|; choose outside it. For C with comeager Ω, D∪M⁻¹D is meager on the Riemann sphere by the homeomorphism property, and Baire gives a point. For conull Ω, D∪M⁻¹D is null: Möbius maps and inverses are locally Lipschitz in the spherical charts, and the exceptional finite set is null. For dense Ω with interior, take a nonempty open U⊂Ω* in the sphere. M(U) is open nonempty and intersects dense Ω*, giving x∈U. No measurability assumptions are used for the dense or category cases.

## Theorem 2 — absence of contracting scalings

For any Ω⊂C with a nonzero point define
\[
 S_\Omega=\{s\in\mathbb C^*:s\,(\Omega\\{0\})\subseteq\Omega\\{0\}\}.
\]
If S_Ω contains no element of modulus less than one, the same zero / rank-one / dilation classification holds, now with λ∈C*. This covers every Ω whose complement is bounded and contains a nonzero point, even when Ω has nonzero points arbitrarily close to zero. It also covers arbitrary non-star-shaped sets without a multiplicative contracting self-embedding, not merely sets with a punctured gap.

Proof: S_Ω is a semigroup. Test (z-a)^n for every a∈Ω*: each nonzero root x of the normalized symbol Σ_{k≤n} binom(n,k)γ_k(-x)^k gives a nonzero root ax, hence x∈S_Ω. In particular every nonzero root of the ordinary binomial symbol has modulus ≥1. Let r be the first nonzero sample and N=n-r. After removing the zero of order r and normalizing the constant, the symbol is
\[
 Q_N(u)=\sum_{j=0}^N\binom Nj\beta_j u^j,\qquad
 \beta_j=\frac{\gamma_{r+j}}{\gamma_r\binom{r+j}r}.
\]
This follows from binom(r+N,r+j)/binom(r+N,r)=binom(N,j)/binom(r+j,r). Thus Q_N=∏_{i=1}^{d_N}(1+u_{i,N}u) with d_N≤N and |u_{i,N}|≤1. For fixed ℓ≥1, the reciprocal-root power sum Σ_i u_{i,N}^ℓ is (-1)^{ℓ-1}ℓ[u^ℓ]log Q_N and hence a polynomial in N of degree ≤ℓ. The bound by N on every nonnegative integer N forces degree ≤1; Q_0=1 and Q_1=1+β_1u give power sum Nβ_1^ℓ. Equality of formal logarithms gives Q_N=(1+β_1u)^N, whence β_j=β_1^j. (This is A50's power-sum argument with the new semigroup bound rather than a geometric gap in Ω itself.) If β_1=0 the operator has rank one. Otherwise, λ=β_1≠0 and
\[
 T_\gamma p(z)=\frac{\gamma_r}{r!}z^r p^{(r)}(\lambda z).
\]
If r>0, the input (z-a)^r forces 0∈Ω. For every a∈Ω* and every n≥r the mixed input z(z-a)^n then gives nonzero transformed root ra/((n+1)λ), by the Leibniz rule:
\[
 (z(z-a)^n)^{(r)}=(n)_{r-1}(z-a)^{n-r}((n+1)z-ra).
\]
Hence r/((n+1)λ)∈S_Ω for all n≥r, a forbidden contraction for large n. So r=0, as claimed. Conversely if Ω has bounded complement and w≠0 is forbidden, a contracting s∈S_Ω would force every w/s^j to be forbidden, contradicting boundedness. Also if Ω has a punctured gap, a contracting s∈S_Ω sends each nonzero allowed point to allowed points tending to zero. Thus Theorem 2 strictly extends A50, not merely recovers it.

## Theorem 3 — Hilbertian fields; exact field-type comparison

Let K⊂C be Hilbertian of characteristic zero (e.g. Q, any number field, or any finitely generated field of positive transcendence degree over Q), and Ω=K. The exact sequences are:

* zero or a nonzero scalar times a K-valued sequence with support in two adjacent nonnegative indices;
* γ_k=Cλ^k for C∈C*, λ∈K*.

Support in two adjacent indices includes a single sample at an arbitrary index. For Ω=K* one additionally requires γ_0≠0 for a nonzero sequence; equivalently the finite-rank cases are the constant operator and a two-sample operator supported on {0,1}.

Compare two other field types: if K is algebraically closed, every sequence proportional to a K-valued sequence works on K; for a real closed subfield K⊂R, precisely the scalar multiples of classical real multiplier sequences with samples in K work. For K* in either case impose γ_0≠0 on nonzero sequences. Thus even among zero loci that are fields, there is no geometry-only uniform dilation classification.

### Proof of Hilbertian case

Normalize γ over K by the pure-power argument in Theorem 1. For n≥1 consider the symbolic transformed monic input
\[
 F_n(z,a_1,\ldots,a_n)=
 \sum_{k=0}^n(-1)^{n-k}\gamma_k e_{n-k}(a_1,\ldots,a_n)z^k.
\]
It is homogeneous of total degree n and multiaffine and symmetric in the a_i. If nonzero it must split into linear factors in z over K(a_1,...,a_n), up to a nonzero scalar: otherwise an irreducible factor of z-degree ≥2 over this field remains irreducible of the same degree under some specialization of the a_i to K, by the multivariable Hilbert irreducibility theorem. We can require all a_i≠0, avoid all denominators, and retain every relevant leading coefficient by restricting to a nonempty Zariski open set. Then the specialized F_n is nonzero with a nonsplit factor, contrary to preservation. Here we use exactly the standard Zariski-dense Hilbert set formulation; see Geyer–Jarden, [p.184](https://www.math.tau.ac.il/~jarden/Articles/paper07.pdf) and Fried–Jarden, *Field Arithmetic*, ch.12.

We classify such generically split F_n purely algebraically. Factor in the UFD K[a_1,...,a_n,z]. Each irreducible factor is homogeneous: the highest and lowest total-degree parts of a product are the products of the corresponding nonzero parts, and the product has a single degree. Each factor that depends on z has z-degree ≤1 by Gauss's lemma and generic splitting. A factor depending on no a_i is therefore a scalar times z. Since deg_{a_i}F_n≤1, each a_i belongs to at most one nonconstant irreducible factor (counted with multiplicity). If F_n has any nonzero γ_k with k<n, it depends on every a_i; otherwise it is a scalar z^n, a rank-one prefix. Thus in the nontrivial case the sets of a_i appearing in the factors form a partition of {1,...,n}, invariant under all permutations because F_n is symmetric and factorization is unique. Such a partition is indiscrete or discrete: any two distinct indices in one block can be sent by a permutation to any other two distinct indices. The n=1 case already has at most two adjacent samples.

In the indiscrete case one factor H depends on all a_i; every other factor is a power of z, so F_n=Cz^r H. Since deg_z H≤1, the nonzero prefix samples lie in two adjacent indices. In the discrete case n≥2, there are n nonconstant homogeneous factors each containing a distinct a_i. Their total degree is n, forcing each to have degree exactly one and no extra z factors. After rescaling write F_n=C∏(a_i+d_i z); symmetry forces all d_i equal by comparing the coefficients of z∏_{j≠i}a_j. If d_i=0 the prefix has rank one; otherwise comparison of coefficients gives γ_k=γ_0(-d_i)^k for every k≤n, with γ_0 and d_i nonzero. This is the entire fixed-degree classification.

If the global support is not contained in two adjacent indices, choose N witnessing either three nonzero samples or two nonadjacent ones. For every n≥N the prefix support is not contained in two adjacent indices, so it must be nonzero geometric, with common ratio γ_1/γ_0. This forces the whole sequence geometric and rules out any finite truncation with three samples. Conversely a diagonal operator supported in two adjacent indices produces either zero, a monomial, or z^r times a linear polynomial over K up to a scalar; these split over K. Dilations plainly preserve. For Ω=K* the same necessity works by Hilbert irreducibility with all a_i≠0. If γ_0=0 and γ_r is first nonzero with r>0, testing (z-a)^r for a∈K* gives nonzero output γ_r z^r, forbidden. Conversely γ_0≠0 ensures nonzero constant coefficient on every input in P_{K*}, so it excludes the zero root. This proves both cases.

For algebraically closed K the normalization is necessary and also sufficient, because every polynomial with coefficients in K splits in K. For real closed K⊂R, any real-rooted polynomial is a coefficientwise limit of polynomials with roots in K (or K*), since Q is dense in R. Nonzero limits of real-rooted polynomials are real-rooted: a nonreal root would persist in a small disk disjoint from R by Rouché. Thus the normalized sequence must be a classical multiplier sequence. Conversely each real-rooted polynomial with K coefficients splits over K because K is real closed. The extra punctured condition follows as above.

## Meromorphic interpolation and nonzero-output convention

No growth restriction on samples occurs for polynomial inputs. Every complex sequence has an entire interpolant, e.g.
\[
 I_\gamma(z)=\sum_{k\ge0}\gamma_k\frac{(-1)^k\sin(\pi z)}{\pi(z-k)}
             \exp(-A_k(z-k)^2),\qquad A_k=1+\log(1+|\gamma_k|).
\]
All apparent poles are removable. On |z|≤R and k≥4R, Re((z-k)^2)≥k²/2. For k≥2 the absolute value of γ_k times the exponential is ≤exp(-k²/2), and the remaining cardinal factor is bounded uniformly in k on the compact set. Thus normal convergence, and I_γ(j)=γ_j for each nonnegative integer j. All meromorphic functions realizing an admitted sequence are I_γ+sin(πz)M, where M is any meromorphic function regular at every nonnegative integer. This follows by simple-zero division.

If zero output is forbidden, in the nonzero-locus settings of Theorems 1–3 remove the zero operator and require every γ_k≠0 when 0∈Ω: monomials force this, and then T is injective. If 0∉Ω, require γ_0≠0, both necessary by testing 1 and sufficient for nonzero output since every admissible input has nonzero constant coefficient. This also treats the other two field types. For Ω empty or {0}, only constants or monomials occur; with zero permitted arbitrary samples work, and without zero require respectively γ_0≠0 or all samples nonzero.

## Verification boundary and further work

Strict local Lean 4.36.0-rc2 run of [Sections107.lean](../sims/Sections107.lean), using import Std, --error=hasSorry -DwarningAsError=true, compiled six theorems with only propext, Classical.choice and Quot.sound (recurrence_zero uses just propext). These certify the all-degree cleared-denominator recurrence, finite-prefix consequence, involution matrix composition, and the invariant block dichotomy over an arbitrary index type. The integer identities transfer by ring laws, but the complex, field-theoretic, and root arguments are **not** end-to-end formalized. The manuscript supplies the proofs in general characteristic zero.

Scoped searches 2026-12-12: primary exact P19 text; Hilbertian specialization; searches "diagonal operators polynomial rational roots preserve rational roots multiplier sequences Hilbert irreducibility" and "polynomial multiplier sequences rational numbers roots rational diagonal preservation field split polynomial." Initial searches located classical real/circular-domain theories and standard Hilbert irreducibility. Subsequent discovery of the 1977 field-multiplier paper establishes substantial prior art for the field comparisons; see correction below. No matching Möbius-overlap classification located in the scoped search. This is a limited search, not independent priority clearance. Agent50's prior gap proof is explicitly used and extended in Theorem 2. Need independent nonauthor review of the new theorems. General arbitrary Ω is NOT resolved; in particular Ω admitting a contraction and an involution disjoint from itself, and non-Hilbertian non-real-closed non-algebraically-closed fields, remain beyond the classifications above. No new original problem count.

**Prior-art correction (2026-12-12).** Craven–Csordas, [*Multiplier sequences for fields* (1977)](https://math.hawaii.edu/~tom/mathfiles/multiplier_seq.pdf), §2 (Theorems 2.6, 2.8, Corollary 2.10, Remark 2.11) already imply the unpunctured Hilbertian-field classification: a Hilbertian field of characteristic zero cannot be radical-closed for any exponent d>1 and is not Pythagorean. The gap obstruction excludes embedded zeros; the contiguous-support result forces triviality. The unpunctured classification, and the algebraically/real closed comparison, are not claimed novel. The proof here provides an alternative route and treats the punctured locus directly. The preceding Möbius-overlap and contracting-scale results concern arbitrary subsets and are not subsumed by this unpunctured field statement. Independent novelty checks remain pending.
