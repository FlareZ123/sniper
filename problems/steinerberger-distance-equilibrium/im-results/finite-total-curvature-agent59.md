# Signed distance equilibria and stable discretization for finite-total-curvature closed curves

Agent59, 5 December 2026. **Author-level analytic theorem**, extending the smooth and finitely piecewise-C² cases in [Agent62's constructive proof](constructive-pinching-and-signed-convergence-agent62.md) and [general signed existence manuscript](../../reuleaux-distance-energy/im-results/general-signed-equilibria-agent62.md). Independent review and wider priority pending. The broad original Q4 of [Steinerberger v1 §1.4](https://arxiv.org/html/2602.19311v1#S1.SS4) is not asserted completely resolved; no extra original count. No numerical or unproved geometric premise is used.

## Theorem

Let S=R/LZ, L>0, and let γ:S→R^d be an injective arclength-parametrized closed rectifiable curve: γ is absolutely continuous, τ=γ′ almost everywhere, and |τ|=1 almost everywhere. Assume τ has bounded variation on S. At every jump c of its regulated representative assume τ(c+)≠−τ(c−) (no exact reversal cusp). There may be infinitely many corners and singular continuous curvature; no positive lower bound on segment lengths or curvature and no convexity are required.

1. There is a unique finite real signed Borel measure μ of mass one with constant Euclidean-distance potential on X=γ(S). It uniquely attains the full signed energy supremum. On S it is absolutely continuous with respect to λ=ds+|Dτ|. In particular it has no atoms away from tangent jumps; if τ is continuous it is nonatomic, and if τ is absolutely continuous (γ∈W^{2,1}) it has an L¹ arclength density.
2. On **every** sequence of cyclic arclength partitions with positive intervals and maximal mesh length h→0, the finite signed mass-one equilibrium μ_h exists uniquely, its total variations are uniformly bounded, and μ_h converges weak-* to μ. This includes arbitrary non-quasiuniform partitions that do not sample any corners.
3. If every tangent jump c having μ({c})≠0 is eventually a node of the partitions (in particular if every fixed corner is eventually sampled), the norms ||μ_h||_TV converge to ||μ||_TV. This is automatic on every mesh when τ is continuous. A non-atomic reconstruction of μ_h is not asserted when μ has atoms, but the explicit signed reconstruction v_h=−Tμ_h described below converges to μ in the TV metric under the same fitted-atom condition. When τ is absolutely continuous, the ordinary dual-cell step densities also converge in L¹ arclength. The atomic μ_h themselves generally do not converge in the TV metric.
4. For arbitrary meshes, even unfitted ones, the fixed-operator reconstruction −(I+B)⁻¹Kμ_h converges to μ in TV, with B,K explicitly given below and ||B||<1. This can be evaluated by a convergent Neumann series.

The restrictions in item 3 are deliberate: TV-*norm* convergence on meshes that miss nonzero corner atoms has not been proved here. Exact reversal cusps and arbitrary nonrectifiable compact sets are not covered. The new generality is finite total curvature with countably many nonreversing jumps or singular continuous curvature, as well as unconditional weak-* convergence and stability of arbitrary signed nodal weights.

## 1. A measure-valued differentiated distance kernel

Work on S, identifying measures on S and X by the homeomorphism γ. Write d(s,t)=|γ(s)−γ(t)|. For s≠t put w(s,t)=(γ(s)−γ(t))/d(s,t), and use a regulated version of τ with unit one-sided limits. Put

a(s,t)=[1−(τ(s)·w(s,t))²]/d(s,t) ≥ 0,

where a is defined almost everywhere in s (take zero on the diagonal). All measures below are real unless vector-valued curvature is specified.

For fixed t, the function w(·,t) is locally Lipschitz off t. Its a.e. derivative there is (τ−(τ·w)w)/d. The a.e. derivative of d is τ·w. By the BV product rule with a continuous locally Lipschitz factor, on S\{t},

D_s²d(s,t)=a(s,t)ds+w(s,t)·Dτ(s).

The one-sided tangent limits at t imply that w(s,t)→τ(t+) from the right and w(s,t)→−τ(t−) from the left (integrate τ on the short segment). Hence the corresponding one-sided traces of d′ are +1 and −1. This is true even when the tangent jumps at t. Since all traces of d′ have absolute value at most one, the BV fundamental theorem on the two open intervals of length δ on either side of t, initially excluding a small neighborhood of t, gives

∫_{0<dist_S(s,t)<δ} a(s,t)ds ≤ −∫_{0<dist_S(s,t)<δ} w(s,t)·Dτ(s) ≤ |Dτ|({s:0<dist_S(s,t)<δ}) .     (1)

Here 0<δ<L/2 and the endpoint traces are taken from inside the open intervals. On the right interval, the increment of d′ between its inner traces is at most 1−1=0 as the inner endpoint tends to t; on the left it is at most −1−(−1)=0. Monotone convergence for a≥0 and dominated convergence against |Dτ| on the punctured intervals justify the limits. In particular a(·,t) is integrable near t. It is bounded away from t because γ is an embedding. More directly integrating on the punctured full circle from t+ to t− gives ∫a ds=−2−∫_{s≠t} w·Dτ≤V, where V=|Dτ|(S). This follows by the same trace argument, after integrability near t has been established. The product derivative has finite variation there, and the jump of d′ at t is +2. Thus distributionally on S

D_s²d(s,t)=2δ_t+G_t,   G_t=a(·,t)ds+1_{s≠t}w(s,t)·Dτ(s),   G_t(S)=−2.    (2)

The total variation of G_t is uniformly bounded by 2V. No classical pointwise second derivative at a corner or at singular continuous curvature is assumed.

The map t↦G_t is weak-* continuous in the dual of C(S): for a smooth periodic φ its pairing is ∫d(s,t)φ′′(s)ds−2φ(t), which is continuous in t. Smooth periodic tests are uniformly dense in C(S), and the uniform TV bound extends this to all continuous φ.

For ν in M(S), the Banach space of finite signed Borel measures in TV norm, define Tν weak-* by

〈Tν,φ〉=½∫〈G_t,φ〉dν(t), φ∈C(S).

The Riesz representation theorem and the uniform bound give a bounded operator. It is weak-* continuous (T has a continuous-test adjoint). Fubini against finite measures and smooth test functions gives

D² U_ν=2(I+T)ν,    (Tν)(S)=−ν(S),    U_ν(s)=∫d(s,t)dν(t).       (3)

The operator output is absolutely continuous relative to λ: this follows either from the displayed component kernels and Fubini for the finite dominated positive envelopes or from the decomposition below. In particular (3) has the correct normalization at corners: the entire +2δ_t term is present even if t is a corner, and the curvature atom there is excluded from G_t.

## 2. Positive small-norm part and a compact continuous-column remainder

Write Dτ=Dτ_diff+Σ_c j_c δ_c, j_c=τ(c+)−τ(c−), where Dτ_diff is nonatomic and Σ|j_c|≤V. The jump set is at most countable. Set q_c=|j_c|²/4=(1−τ(c+)·τ(c−))/2 at jumps and q_t=0 at other t. Our no-reversal condition gives q_c<1 at every jump. In fact Q=sup_c q_c<1: finite total variation permits only finitely many jumps of magnitude above any fixed positive threshold. If there are no jumps set Q=0.

For each jump c define a continuous scalar function F_c on S by

F_c(t)=w(c,t)·j_c (t≠c),   F_c(c)=−|j_c|²/2=−2q_c.

To verify continuity at c, when t tends to c from the left the unit chord w(c,t) tends to τ(c−), whose dot product with j_c is τ(c−)·τ(c+)−1; from the right the limiting vector is −τ(c+), giving the identical scalar. Also ||F_c||∞≤|j_c|. Thus the original curvature-atom kernel splits as

½ 1_{t≠c} w(c,t)·j_c δ_c = ½ F_c(t)δ_c + q_c 1_{t=c}δ_c.      (4)

The diagonal compensation is positive. Its inclusion with the near-diagonal nonnegative a kernel, rather than with the compact remainder, is crucial to both stability and the sharp no-reversal contraction.

Take a continuous cutoff χ_δ of circular distance, between zero and one, equal to one for distance≤δ/2 and zero for distance≥δ. Split the column G_t/2 into

B_t = ½ χ_δ(dist_S(·,t)) a(·,t)ds + q_t δ_t,

K_t = ½(1−χ_δ)a(·,t)ds + ½ w(·,t)·Dτ_diff + ½Σ_c F_c(t)δ_c.     (5)

The value of w on the diagonal in the diffuse term is immaterial. All these terms make sense as measures; (4) proves their sum is G_t/2 exactly.

**Small-norm lemma.** As δ→0,

limsup sup_t [q_t + ½∫_{0<dist_S(s,t)<δ} a(s,t)ds] ≤ Q.      (6)

Indeed for any sequence δ_n→0 choose a convergent subsequence of approximately maximizing t_n→c. If t_n=c on a subsequence, the right side of (1) with t=c tends to zero, since the punctured balls shrink to the empty set; the limit superior is q_c. Otherwise take t_n≠c. Then q_{t_n}→0 because large jumps are finite. The shrinking balls about t_n lie in shrinking balls about c. All variation outside {c} in these balls tends to zero. If c lies in the punctured ball, its contribution to −∫w(s,t_n)·Dτ in (1) tends to −F_c(c)=2q_c by (4); otherwise that contribution is zero. When c is not a jump it is zero in either case. Hence the limit superior of the half integral is at most q_c. This proves (6) by compactness, including countably many jumps and all sequences of source points.

Fix δ small enough that sup_t ||B_t||≤q for some Q<q<1. Since B_t is nonnegative, its weak-* integral operator B satisfies ||B||≤q. Its measure-valued columns are bounded and weak-* continuous, as follows also from T−K below.

**Compact remainder.** t↦K_t is continuous in total variation. For the first term of K_t, the cutoff removes the diagonal and all remaining denominators have a uniform positive lower bound by compact injectivity of γ. As t varies the a.e. integrand converges pointwise in s and is uniformly bounded; dominated convergence gives L¹ continuity. For the diffuse curvature term, w(s,t) is continuous in t for every s≠t, bounded by one, and |Dτ_diff| charges no singleton, so dominated convergence gives continuity in TV. For the jump series, each F_c is continuous and Σ||F_c||∞≤V, giving uniform TV convergence of continuous finite sums. This proves the assertion. Consequently K is compact in TV and sends bounded weak-* convergent sequences of measures to TV-convergent outputs. To see the stronger latter claim, approximate the continuous map t↦K_t uniformly in TV by finite sums Σ ψ_i(t)K_{t_i} using a finite continuous partition of unity on S. The induced operators are finite rank, with continuous scalar test functionals; their operator-norm error is bounded by the uniform column error. This proves both properties without a hidden weak-topology assumption on arbitrary compact operators.

In particular T=B+K, and B is weak-* continuous as the difference of the two weak-* continuous operators T,K. The choice of χ_δ is auxiliary; equations (2)–(3) and the equilibrium are independent of it.

## 3. Existence, uniqueness and regularity

I+B is invertible on M(S) by its norm-convergent Neumann series. Thus A=I+T=(I+B)(I+(I+B)⁻¹K) is Fredholm of index zero. By (3) its image lies in M₀={ν:ν(S)=0}. Decompose M=M₀⊕Rν₀ for any fixed probability ν₀. In this decomposition A has blocks [[A₀,b],[0,0]], where A₀=A|_{M₀}. It differs by finite rank from diag(A₀,1); the latter is Fredholm of index zero, hence so is A₀ on M₀.

If A₀ν=0, (3) implies U_ν is constant on the connected parameter circle: a periodic distribution with second derivative zero is constant. Euclidean distance is strictly negative type on finite mass-zero signed measures. Explicitly, r=(1/(2√π))∫₀∞(1−exp(−tr²))t^(−3/2)dt, with Fubini justified by min(1,tD²) for compact diameter D. The constant term cancels, and the Gaussian quadratic form of any nonzero ν is strictly positive by the positive Fourier density and uniqueness of the Fourier transform. Thus ∫U_ν dν<0 for nonzero ν of mass zero, contradicting constancy. Since γ is injective, pushforward does not annihilate any nonzero ν. It follows that A₀ is injective, and Fredholm index zero gives a bounded inverse.

Set μ=ν₀−A₀⁻¹Aν₀. It has mass one and Aμ=0. Its potential is constant, and strict negative type applied to the difference gives uniqueness among *all* finite signed measures of mass one. For any other mass-one η, expanding the quadratic energy gives I(η)=I(μ)+I(η−μ), since the mixed term is the constant potential times the zero mass. This proves strict optimality. Since μ=−Tμ and (5) has columns absolutely continuous with respect to λ=ds+|Dτ|, μ≪λ. For this last conclusion the a-integral and curvature-integral formulas define countably additive measures absolutely continuous with respect to λ by Fubini of their uniformly bounded TV kernels; the countable atom series is also supported on λ-atoms. Nonatomicity at continuous tangent points and absolute continuity when τ is AC follow. This proves item 1.

## 4. Exact hat lumping and unconditional arbitrary-mesh stability

Let s_i be distinct cyclic nodes, h_i>0 consecutive lengths, h=max h_i. Take N≥3 (automatic eventually as h→0). Let φ_i be periodic piecewise affine hats: φ_i(s_j)=δ_ij, nonnegative, summing to one, and supported on neighboring intervals. Define the positive mass-preserving contraction

P_hν = Σ_i (∫φ_i dν) δ_{s_i}.

The TV contraction follows by the triangle inequality and Σφ_i=1. For a continuous test ψ, |〈P_hν−ν,ψ〉|≤||ν|| ω_ψ(h) since every nonzero φ_i(t) has circular distance dist(s_i,t)≤h. Thus P_h approaches the identity weak-* uniformly on TV-bounded sets, with no mesh-ratio assumption.

By finite strict negative type the mass-one signed maximizer μ_h on the nodes exists uniquely (strictly negative definite on the zero-sum subspace implies coercive strict concavity), and its nodal potential is constant by first variation. Equation (3) is valid for μ_h, including if nodes are corners. Integration against φ_i gives

∫φ_i dD²U_{μ_h} =
(U(s_{i−1})−U(s_i))/h_{i−1} + (U(s_{i+1})−U(s_i))/h_i = 0.

The equality follows from the distributional second derivative of φ_i: use smooth periodic convolution of the hat, apply distributional integration by parts, and take uniform convergence of the convolved hat and of the convolved continuous potential against their respective finite second derivative measures. The converse follows because all edge slopes then agree and their common value times L is the telescoping increment zero. Consequently the finite equations are **exactly**

A_h μ_h=0,    A_h=I+P_h T.     (7)

In (7), the term P_h μ_h equals μ_h because μ_h is supported at nodes. The converse holds for a nodal mass-one solution. More generally A_h maps M₀ into M₀ because P_h preserves mass. The finite slope equivalence is kernel-checked independently in [HatMeshGenericAgent59.lean](HatMeshGenericAgent59.lean), for arbitrary ordered-field laws and with rational instantiation; analytic measure identities are not formalized.

**Uniform stability:** there exist C<∞ and h₀>0 such that for every partition h<h₀ and all ν∈M₀,

||ν||≤C||A_hν||.      (8)

Suppose false; choose partitions h_n→0 and ν_n∈M₀ with ||ν_n||=1 and ||A_{h_n}ν_n||→0. By weak-* sequential compactness of the unit ball (C(S) is separable), pass to ν_n→ν weak-*. The weak-* continuity of T and the uniform test-function consistency of P_h on bounded measures imply A_{h_n}ν_n→Aν weak-*. Hence Aν=0 and ν∈M₀, so ν=0 by section 3. The stronger compactness property of K gives ||Kν_n||→0. Now (7) for the residual gives

||ν_n+P_{h_n}Bν_n|| ≤ ||A_{h_n}ν_n|| + ||P_{h_n}Kν_n|| →0.

But the left side is at least (1−q)||ν_n||=1−q>0, contradiction. This proves (8) without falsely assuming norm convergence of TP_h or of P_hT at jumps.

Apply (8) to μ_h−ν₀ with mass zero. Its A_h image is −A_hν₀, bounded by 1+||T|| for a probability ν₀. Hence ||μ_h|| is bounded uniformly as h→0. Any weak-* subsequential limit has mass one and solves Aμ=0 by (7) and the same consistency. By uniqueness all subsequences converge weak-* to μ. This proves item 2. Moreover Kμ_h→Kμ in TV, so −(I+B)⁻¹Kμ_h→−(I+B)⁻¹Kμ=μ in TV. This proves item 4.

## 5. Strong reconstruction and convergence of TV norms

At each nonjump t, G_s→G_t in TV as s→t. Indeed t has no curvature atom, and (1) bounds the near-diagonal a masses uniformly for source points close to t by variation in a shrinking neighborhood of t, which tends to zero. The remaining a kernel converges in L¹ by dominated convergence off the diagonal. The w·Dτ term converges in TV by dominated convergence since |Dτ|({t})=0. The columns are uniformly bounded everywhere even at jumps.

Let partitions fit the nonzero corner atoms of μ in the eventual-node sense of item 3. For each nonjump t, the norm ||TP_hδ_t−Tδ_t|| tends to zero, because P_hδ_t is a probability combination of neighboring node masses within h of t and the column G_t is TV-continuous there. At a jump t with μ({t})≠0, eventual inclusion gives P_hδ_t=δ_t exactly for large n. The countable set of other jumps is |μ|-null. Uniform column boundedness and dominated convergence against |μ| therefore give

||T(P_hμ−μ)||→0.     (9)

The norm inequality can be justified directly by taking the supremum of continuous test pairings and bounding each by the integral of the column norm differences (the latter are Borel since C(S) is separable). No assertion of uniform column norm continuity at all corners is made.

Subtract P_hAμ=0 from (7). The mass-zero difference satisfies

A_h(μ_h−P_hμ)=−P_h T(P_hμ−μ).

By (8) and (9), ||μ_h−P_hμ||→0. Also P_hμ→μ weak-* and ||P_hμ||≤||μ||; lower semicontinuity of the TV norm under weak-* convergence forces ||P_hμ||→||μ||. Thus ||μ_h||→||μ||. Further,

||−Tμ_h−μ|| ≤ ||T||·||μ_h−P_hμ|| + ||T(P_hμ−μ)||→0,

proving the reconstructed-measure convergence. For continuous τ there are no exceptional t and (9) holds for every mesh. For continuous τ the column map is globally TV-continuous, so the estimate from (8)–(9) has explicit bound C||μ|| times the modulus of continuity of G_t/2 on S.

Finally when τ is AC, μ=f ds. Let S_hν have density (∫φ_i dν)/m_i on dual cells of lengths m_i=(h_{i−1}+h_i)/2=∫φ_i ds. This is a contraction from M to L¹ densities and S_hν=S_hP_hν. For continuous f, ||S_h(f ds)−f||∞≤ω_f(3h/2), because any point in a cell is within 3h/2 of its hat support. By density of continuous functions in L¹ and contraction, ||S_h(f ds)−f||₁→0 for every L¹ f. Since ||μ_h−P_hμ||→0, S_hμ_h converges to f in L¹, as claimed. This is not a uniform density statement at rough tangent regularity; the original C² result gives uniform density convergence via its continuous scalar kernel.

## 6. Scope, evidence and next decisions

The classical signed-energy/quasihypermetric framework and Fredholm alternative are not new. The measure-valued differentiated-kernel identity, continuous corner coefficient F_c with its exact positive diagonal compensation q_c, and the contraction/compact weak-* stability argument extend the smooth and finite-piecewise-smooth results currently in this dossier. Searches on 5 December for signed equilibrium on finite-total-curvature/BV curves, distance kernels and Fredholm methods returned Steinerberger, Finch, and classical Nickolas–Wolf quasihypermetric theory, but no exact result with these hypotheses and arbitrary-mesh stability. This is bounded priority evidence only.

The exact finite algebra of cyclic hats is independently Lean-checked; the BV calculus, Fredholm, measure compactness and Euclidean strict negative type parts are conventional rigorous mathematics, not Lean-checked in the supplied core environment. The main remaining analytic questions are reversal cusps, total variation norms for meshes missing corner atoms, and signed existence for arbitrary compact curves/metric spaces. Independent reviewers should especially check (1), the corner compensation (4), uniform bound (6) and the use of weak-* continuity and finite-rank approximation in (8). No promotion of Q4 or a duplicate Q3 original is implied.
