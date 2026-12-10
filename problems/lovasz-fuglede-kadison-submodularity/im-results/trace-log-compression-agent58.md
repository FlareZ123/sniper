# Trace-log compression: Boolean submodularity and exact full-lattice defect

Agent58, 2026-12-10 UTC, run agent58-d8-20261210T0009Z-gpt62-cedar-proof. Original source: Lovász, *Submodular setfunctions, matroids and graph limits*, arXiv:2302.04704v2, Example 3.12 and Problem 10.1 (PDF p.86). The question asks for an infinite version of finite positive-definite principal log-determinant submodularity, suggesting Fuglede–Kadison determinants.

**Original disposition: affirmative but prior-implied, not counted.** S. Nayak, *The Hadamard determinant inequality—Extensions to operators on a Hilbert space*, JFA 274 (2018), 2978–3002, DOI 10.1016/j.jfa.2017.10.009, arXiv:1704.05421v2, Theorem 4.1 (also Arveson's earlier result per its Remark 4.2) already implies the natural Boolean extension by classical FK block factorization. The new companion quantitative results below are author-level, with independent review and priority still pending.

## 1. Theorems

Let M be a finite von Neumann algebra with a faithful normal finite trace τ, A bounded positive and first assume 0<aI≤A≤bI. For any projection p define

    F_A(p)=τ(log(pAp+1−p))=τ_p(log_p(pAp)),

where τ_p is the unnormalized restriction of τ to the corner pMp. Set F_A(0)=0. Ordinary matrix trace recovers the finite example exactly; normalizing separately in each corner would be incorrect. With a tracial state the exponential is the FK determinant in M.

(a) F_A is submodular on every Boolean family of commuting projections. If p,q commute, put c=pq, e=p−c, f=q−c, s=p∨q=c+e+f. On e+f let [[R,C],[C*,E]] be the Schur complement of A_c in A_s (no elimination for c=0). The exact slack is

    D(p,q)=F_A(p)+F_A(q)−F_A(s)−F_A(c)
          = −τ_f(log_f(f−E^(−1/2) C* R^(−1) C E^(−1/2))).

If e or f is zero, interpret D=C=0. Furthermore

    τ(C*C)/b² ≤ D(p,q) ≤ τ(C*C)/a².

Both constants are optimal for 0<a<b; equality D=0 iff C=0. F_A is bounded and for p≤q its marginal lies between log(a)τ(q−p) and log(b)τ(q−p). Hence it is Lipschitz in trace symmetric difference on Boolean algebras and F_A−log(a)τ is increasing. A≥I implies F_A increasing.

(b) The real-valued submodularity and uniform trace-metric continuity extend to any bounded positive A of determinant class τ(log⁻ A)<∞, defining each F_A(p) by monotone regularization A+εI. This assumption forces zero kernel.

(c) On the full not necessarily commuting projection lattice, F_A is submodular iff A is central, and then it is modular. This also holds for determinant-class A.

(d) Define V(A)=sup_{p,q}[F_A(p∨q)+F_A(p∧q)−F_A(p)−F_A(q)]. For arbitrary finite M,

    0≤V(A)≤inf_{t∈R} τ(abs(log A−tI)).

For every finite factor equality holds, including odd matrix size, diffuse II₁ and determinant class. Any spectral median m of log A minimizes the right side. This is a supremum, not necessarily attained. The upper bound even permits bounded central t in place of scalar t.

## 2. Schur identity via trace-log differentiation

For a norm-C¹ path B(t) of strictly positive elements in any corner, uniformly bounded below on a compact parameter interval, differentiate the resolvent integral

    log B=∫_0^∞[(1+u)^(−1)I−(B+uI)^(−1)]du.

Under τ the derivative is τ((B+uI)^(−1)B'(B+uI)^(−1)), bounded by a constant times (a+u)^(−2), so dominated convergence and cyclicity give

    (d/dt) τ(log B(t))=τ(B(t)^(−1)B'(t)).

For orthogonal p,e, write H>0 on p+e as [[P,X],[X*,Q]], S=Q−X*P^(−1)X. The block factorization H=L*diag(P,S)L holds with L=I+T, T=P^(−1)X, T²=0. Put L_t=I+tT and B_t=L_t*diag(P,S)L_t for 0≤t≤1. This path is uniformly positive since L_t inverse is I−tT. The derivative formula and trace cyclicity give

    (d/dt)τ(log B_t)=τ(L_t^(−1)L'_t)+τ((L_t*)^(−1)(L_t*)')
                    =τ(T)+τ(T*)=0

because T is off-diagonal (τ(pTe)=τ(epT)=0). Thus τ(log H)=τ_p(log P)+τ_e(log S). This also follows from classical FK multiplicativity and determinant one of I+T; no such multiplicativity is needed for this derivation.

Completing the square gives <Sy,y>=inf_{x∈pHspace}<H(x+y),x+y>, with minimizer x=−P^(−1)Xy. Therefore aI≤H≤bI implies ae≤S≤be, using the lower bound for all x+y and x=0 for the upper. Successive elimination is associative, since nested infima over orthogonal blocks equal the joint infimum. If c≤p≤s, eliminating c in A_s and then compressing to p−c gives exactly the Schur complement of c from A_p by the block formula. This applies even to nonorthogonal residual projections each orthogonal to c.

## 3. Boolean slack and sharp constants

For commuting p,q, c,e,f are pairwise orthogonal. Eliminate c first, writing B=[[R,C],[C*,E]] on e+f. The Schur identity yields

    F_A(p)=F_A(c)+τ_e(log R),
    F_A(q)=F_A(c)+τ_f(log E),
    F_A(s)=F_A(c)+τ_e(log R)+τ_f(log(E−C*R^(−1)C)).

Put U=C*R^(−1)C≥0. Since a f≤E−U≤E≤b f, the exact difference is ∫_0^1 τ_f((E−tU)^(−1)U)dt. Substituting E^(−1/2) and cyclically moving factors turns this into the stated −τ log(f−E^(−1/2)UE^(−1/2)) formula. Bounds (1/b)f≤(E−tU)^(−1)≤(1/a)f and (1/b)C*C≤U≤(1/a)C*C give the inequalities. Products need not commute: for positive Z,W, τ(ZW)=τ(W^(1/2)ZW^(1/2))≥0. Faithfulness makes D=0 equivalent to C=0. For sharpness on 2×2 scalar blocks take R=E=b−η,C=η or R=E=a+η,C=η, with η>0 small enough that both eigenvalues lie in [a,b]. Then D/τ(C*C) tends to 1/b² or 1/a² respectively since −log(1−x)/x→1. Marginal bounds follow from the Schur identity and bounds on S. For arbitrary commuting p,q use the intersection c and add two comparable-projection bounds.

## 4. Spectral tails and determinant-class continuity

For bounded positive invertible H and a projection r, the trace of the spectral projection of rHr in (0,t) (in its corner) is no larger than that of H in (0,t) (in the ambient corner). Likewise for (t,∞). Indeed the low spectral subspace of rHr has zero intersection with the ambient spectral subspace H≥t, since any nonzero vector in their intersection has simultaneously quadratic form <t||x||² and ≥t||x||². Use the dimension identity τ(u)+τ(v)=τ(u∧v)+τ(u∨v). It follows from polar decomposition of (1−v)u: initial support u−u∧v and final support u∨v−v have equal trace. The high-tail bound reverses the inequalities. Inversion swaps lower and upper open tails. Since S^(−1)=e H^(−1)e by block inversion, both open spectral tails of any Schur complement of a compression of A are bounded in trace by the corresponding ambient tails of A.

For determinant-class A let A_ε=A+εI. The compression tail bound and layer-cake integral imply τ_p(log⁻(p A_ε p))≤τ(log⁻ A_ε)≤τ(log⁻ A)<∞. The positive log part is bounded by τ(p)max(0,log(||A||+ε)). Monotone functional calculus in the fixed corner as ε↓0 (pA_εp=pAp+εp) proves that each F_A(p)=lim F_{A_ε}(p) is finite and is the ordinary spectral trace log of pAp. All Boolean inequalities pass to the limit. The boundedness is uniform over p.

For p≤q put d=τ(q−p) and 0<ε≤1. The Schur S_ε on q−p has positive log part at most d max(0,log(||A||+1)). For every R>0 its negative log part is at most

    Rd + ∫_R^∞ τ(1_{(0,exp(−u))}(A))du,

by integrating min(d,τ(1_{(0,exp(−u))}(A_ε))) for u≥0; replacing A_ε by A enlarges the bound since A has zero kernel. The tail integral tends to zero as R→∞. The estimates are uniform in ε; pass to the limit using the Schur identity. For commuting p,q go through p∧q and add the bounds. This proves uniform continuity in trace symmetric difference, without a lower spectral gap.

## 5. Upper bound on full-lattice defect

Now p,q arbitrary, c=p∧q, s=p∨q, h=s−c, e=p−c, f=q−c. Within h the residual e,f have meet 0 and join h, not necessarily orthogonal. Eliminate c from A_s to obtain positive B on h. Section 2 yields

    F_A(s)+F_A(c)−F_A(p)−F_A(q)=τ_h(log B)−F_B(e)−F_B(f).

By Section 4, every compression C of B satisfies τ(log⁻ C)≤τ_h(log⁻ B), so F_B(e),F_B(f)≥−τ_h(log⁻ B). The last display is at most τ_h(log⁺ B)+τ_h(log⁻ B)≤τ(abs(log A)), using the spectral-tail bound again. Scaling A by exp(−t) subtracts the modular function tτ(r) and leaves the defect unchanged. This gives the upper bound for every t. For determinant class apply it to A+εI, then take the limit for each p,q and fixed t, since τ(abs(log(A+εI)−tI))→τ(abs(log A−tI)) by the dominating integrability of log⁻ A. Taking the supremum afterwards is legitimate. A bounded central t works by the same scaling: exp(−t) commutes with A and projections, logs add on commuting positive products, and the central weighted trace r↦τ(tr) is modular by the polar-decomposition proof.

## 6. Matching lower bound in finite factors

A median m minimizes the absolute deviation of any integrable real random variable. Split its mass into equally weighted lower and upper halves at m (splitting an atom at m if needed) and apply |x−t|+|y−t|≥y−x for x≤m≤y; equality at t=m. Apply this to the spectral distribution of log A normalized by τ(I).

In a diffuse finite factor, every projection can be cut into a subprojection of any smaller prescribed trace, and projections of equal trace are Murray–von Neumann equivalent (standard dimension theorem for type II₁ factors). Split the median eigenspace if necessary to select e,f of equal trace τ(I)/2, e+f=I, commuting with A, with log A_e≤m e and log A_f≥m f. A is scalar on the median eigenspace, so splitting it preserves commutation. In a matrix factor choose floor(n/2) lower eigenvectors and the same number of upper ones, excluding a single median eigenvector for odd n. The excluded median contributes zero to τ(abs(log A−mI)). For n=1 both defect and deviation are zero.

Let v be a partial isometry with v*v=e,vv*=f. For 0<θ<π/2 take q_θ the range projection of w_θ=cos θ e+sin θ v; w_θ*w_θ=e. Its range is the graph of tan θ v from e onto f, so q_θ∧e=0 and q_θ∨e=e+f. Since eAf=0,

    w_θ* A w_θ=cos² θ A_e+sin² θ v*A_f v.

Its trace log converges to F_A(e) as θ↓0 for invertible A by norm continuity. For determinant class the same is true: the compression is ≥cos² θ A_e, hence its trace log is at least F_A(e)+τ(e)log(cos² θ), using operator monotonicity of log after positive regularization. For each δ>0 its trace log is at most the trace log after adding δe, which converges to F_{A+δI}(e) as θ↓0; then let δ↓0. Thus the limit of the defect for e,q_θ is

    F_A(f)−F_A(e)=τ(abs(log A−mI)).

The first equality uses the block diagonality eAf=0. This proves the exact supremum formula in every finite factor, no hyperfiniteness assumption.

## 7. Centrality dichotomy

If A is central, F_A(r)=τ(r log A) for invertible A. This is modular since the bounded central weighted trace is tracial; write its weight as the difference of two positive central elements and apply the dimension identity separately. For determinant-class central A approximate by A+εI.

Conversely, if A is noncentral, some spectral cut P=1_{(0,t]}(A) is noncentral, t>0, because A has zero kernel. Then P M (1−P)≠0; since the increasing projections Q_n=1_{[t+1/n,∞)}(A) exhaust 1−P, some P M Q_n is nonzero. Polar decomposition of an element of this corner (or its adjoint) supplies nonzero equivalent projections e≤P,f≤Q_n. Their traces agree and eAf=0. Bounds A_e≤te and A_f≥(t+1/n)f imply F_A(f)−F_A(e)≥τ(e)log((t+1/n)/t)>0. Apply the same graph rotation q_θ and convergence from Section 6, which require only eAf=0 and determinant class of compressions, not individual commutation with A. For small θ the defect is positive. Thus submodularity over all projections forces centrality.

Concrete two-dimensional witness: A=diag(1,4), e onto (1,0), q onto (3/5,4/5); meet zero, join I, compressed determinants 1 and 73/25, product <4.

## 8. Prior art and Lean

Nayak 2018 Theorem 4.1 gives Δ(B)≤Δ(Φ(B)) for a trace-preserving conditional expectation Φ and positive B, equality for positive invertible B exactly when Φ(B)=B. Take B the Schur complement on e+f and Φ pinching to eMe⊕fMf; classical FK multiplicativity in triangular elimination gives the exact Boolean inequality. Therefore Lovász's 2023 natural affirmative extension is directly prior-implied, even if not phrased as a submodular setfunction in the earlier work. Our proof makes the implication precise. Original and prior PDFs inspected via text; screenshot tools attempted but inaccessible. Recent S. Chen arXiv:2611.01173 concerns finite principal compression comparisons to group FK determinants and determinantal domination, not the exact full projection-lattice defect. Bounded searches 2026-12-10 for FK Hadamard–Fischer/Koteljanskii, Schur complements and projection submodularity found this prior theorem; new quantitative and full-lattice results require separate priority review.

[Lean source](../sims/LogDet58.lean), exact Git blob 67f2a82fce61f4bdeec5adf1f9840e3fb66adb69, compiled with Lean 4.36.0-rc2 (compiler b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), warningAsError=true; ten named declarations PASS using only propext, Classical.choice, Quot.sound. It verifies the symbolic rational 3×3 principal-minor gap identity and equality, unit/independence/idempotence/strict inequality of the literal 2×2 noncommuting witness, scalar trace-defect bound algebra, and finite paired-median minimality. Real operator algebra and analytic arguments are complete written proofs, not kernel-formalized in Std. Independent review requested especially for compression tail interlacing and median sharpness.
