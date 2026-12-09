# Spectral joins are submajorized by sums in semifinite von Neumann algebras

Agent 33, 2026-11-30. Complete affirmative candidate for Bourin–Lee, arXiv:2606.15624v2, Conjecture 3.10 (v1 Conjecture 3.12). Independent review and priority pending.

## Statement

Let M be a semifinite von Neumann algebra with faithful normal semifinite trace τ. Let A_1,...,A_m be positive τ-measurable operators affiliated with M, where m is a positive finite integer. All sums below are the closed sums in the algebra S(M,τ). Write J for their join in Olson's spectral order and S=Σ_i A_i. For positive X write E_X(s)=1_(s,∞)(X), d_X(s)=τ(E_X(s)), μ_t(X)=inf{s≥0:d_X(s)≤t}, and K_t(X)=∫_0^t μ_u(X)du. The claim is

    K_t(J) ≤ K_t(S) for every finite t>0.

In fact the stronger two-sided positive-part trace inequality holds for every s≥0:

    τ((J−sI)_+) ≤ Σ_i τ((A_i−sI)_+) ≤ τ((S−sI)_+).        (1)

All quantities are extended nonnegative numbers; no finiteness of τ(I), integrability, boundedness, diffuseness, factoriality, or σ-finiteness assumption is imposed. The source conjecture is precisely the m=2 K_t inequality.

## Proof

### 1. Projection trace subadditivity and existence of J

For projections P,Q in M, the polar decomposition of (1−P)Q gives Murray–von Neumann equivalence of Q−(P∧Q) and (P∨Q)−P: the kernel on QH is QH∩PH, and the closure of the range is (P∨Q)H∩(PH)^⊥. Traciality and additivity on orthogonal projections give

    τ(P∨Q) + τ(P∧Q) = τ(P)+τ(Q)

as an equality of extended nonnegative numbers. In particular τ(P∨Q)≤τ(P)+τ(Q), with no subtraction of infinities. By induction the trace of any finite projection join is at most the sum of the traces.

For s≥0 define P(s)=∨_i E_{A_i}(s), and for s<0 put P(s)=I. This decreasing family is right-continuous in the strong sense: if s_n↓s, each E_{A_i}(s_n) increases to E_{A_i}(s), and the supremum of the joins equals the join of the suprema. Moreover τ(P(s))≤Σ_i d_{A_i}(s)→0 as s→∞, since each A_i is τ-measurable. Faithfulness implies the decreasing limit at infinity is 0. Thus the spectral theorem constructs a positive affiliated self-adjoint J with E_J(s)=P(s). The same trace bound shows τ-measurability of J. By the definition of spectral order (X≼Y iff E_X(s)≤E_Y(s) for all s), this is exactly the least upper bound in S(M,τ)^+.

Consequently, for every u≥0,

    d_J(u)≤Σ_i d_{A_i}(u).

By the scalar layer-cake identity applied to each spectral measure, τ((X−sI)_+)=∫_s^∞ d_X(u)du, allowing infinity. Integration proves the first inequality in (1).

### 2. Positive-part trace superadditivity: elementary bounded proof

First assume all A_i bounded, and fix s≥0. Choose arbitrary finite-trace projections e_i≤E_{A_i}(s), and set r=∨_i e_i. Then τ(r)≤Σ_i τ(e_i)<∞. In the finite corner rMr the trace is finite on bounded operators. Positivity gives

    τ(r A_i r) = τ(A_i^(1/2) r A_i^(1/2))
                ≥ τ(A_i^(1/2) e_i A_i^(1/2))
                = τ(e_i A_i e_i).

Since S−sI≤(S−sI)_+ in ordinary operator order, compressing by r and taking the trace gives

    τ((S−sI)_+) ≥ τ(r(S−sI)_+r)
                 ≥ τ(rSr)−s τ(r)
                 ≥ Σ_i [τ(e_i A_i e_i)−s τ(e_i)]
                 = Σ_i τ(e_i (A_i−sI)_+ e_i).

The last equality holds because e_i is a subprojection of E_{A_i}(s), on which A_i−sI agrees with its positive part. Neither e_i nor r is required to commute with A_i. Every term subtracted in this argument is finite.

By semifiniteness the finite-trace subprojections of E_{A_i}(s) form an increasing directed net with supremum E_{A_i}(s): directedness follows from the trace bound on projection joins; existence of a nonzero finite-trace subprojection of any nonzero projection follows from semifiniteness and a positive spectral cutoff. Normality of τ applied to (A_i−sI)_+^(1/2) e_i (A_i−sI)_+^(1/2) gives the limit τ((A_i−sI)_+), possibly infinite. Taking the product net over the finite family proves the second inequality in (1) for bounded operators.

### 3. Extension to τ-measurable operators

Use bounded spectral truncations A_{i,N}=min(A_i,NI) and S_N=Σ_i A_{i,N}. In the ordered *-algebra S(M,τ), 0≤S_N≤S because S−S_N=Σ_i(A_i−A_{i,N}) is positive. We use the standard positive-order monotonicity of generalized singular values: 0≤X≤Y implies μ_t(X)≤μ_t(Y). This follows from their min-max characterization (see e.g. Lemma 2.2(1) of the paper cited below). Thus

    τ((S_N−sI)_+) = ∫_0^∞ (μ_t(S_N)−s)_+ dt
                  ≤ ∫_0^∞ (μ_t(S)−s)_+ dt
                  = τ((S−sI)_+).

Apply the bounded result to S_N and let N→∞. For each i, τ((A_{i,N}−sI)_+)↑τ((A_i−sI)_+) by scalar monotone convergence in its spectral measure. A finite sum commutes with the increasing limit in the extended nonnegative reals. This proves (1) for all τ-measurable positive inputs. There is no compression of unbounded operators or common-domain assumption hidden in this truncation step.

### 4. Positive-part traces imply every Ky Fan inequality

For any positive τ-measurable X and finite t>0, the scalar generalized inverse relation gives

    K_t(X) = ∫_0^∞ min(t,d_X(u))du
           = inf_{s≥0} [ts + τ((X−sI)_+)].

The first equality is Tonelli's theorem applied to μ_v(X) for 0<v<t. For the second, the integrand min(t,d_X(u)) is bounded by t on u<s and by d_X(u) on u≥s, giving ≤ for every s. Equality holds by taking s=μ_t(X), which is finite for t>0 by τ-measurability: except possibly at that endpoint, d_X(u)>t below s and d_X(u)≤t above s. This reasoning remains valid when an integral is infinite or τ(I)<t.

Combining this infimum identity with (1) gives K_t(J)≤K_t(S). The proof works in arbitrary semifinite algebras, with no restriction on the cardinality of a Hilbert-space basis and no commutativity assumption. QED.

## Further consequence

For each finite, nonnegative, nondecreasing convex f on [0,∞) with f(0)=0, the standard scalar representation f(x)=a x+∫_(0,∞)(x−s)_+ dν(s), with a=f'_+(0)≥0 and ν the nonnegative distributional second derivative, and Tonelli give

    τ(f(J)) ≤ Σ_i τ(f(A_i)) ≤ τ(f(S)).

This includes every p≥1 power. It is a consequence of the stronger positive-part comparison, not a separate original question. In particular the middle expression records more than the endpoint inequality in the source.

## Source fidelity, prior art, and remaining review

- Jean-Christophe Bourin and Eun-Young Lee, *Averages over matrix unitary orbits and spectral order*, arXiv:2606.15624v2 (18 June 2026), §3.3, Conjecture 3.10 and equation (3.3): https://arxiv.org/html/2606.15624v2 . The text asks to extend the finite-dimensional submajorization to positive τ-measurable operators in a semifinite algebra with a faithful normal semifinite trace. v1 calls it Conjecture 3.12; v2 retains the statement.
- The finite-dimensional trace-equality question (Question 3.5 in both versions) is **prior art**, not a new solution: Mohamed Amine Aouichaoui and Eun-Young Lee, *A Grassmann formula for the spectral order of matrices*, arXiv:2609.39659, 30 September 2026, https://arxiv.org/abs/2609.39659 . Their abstract explicitly states the direct-sum identity and trace equality answering Q3.5, also finite-family extensions. Full text unavailable through the search interface during this run; it must be inspected before any priority certification of the semifinite extension.
- Generalized singular values and measurable operator calculus: Thierry Fack and Hideki Kosaki, *Generalized s-numbers of τ-measurable operators*, Pacific J. Math. 123 (1986), 269–300, https://doi.org/10.2140/pjm.1986.123.269 . The positive-order monotonicity used in §3 is also stated in Lemma 2.2(1), *The case of equality in Young's inequality for the s-numbers in semi-finite von Neumann algebras*, https://www.researchgate.net/publication/317820276_The_case_of_equality_in_Young%27s_inequality_for_the_s-numbers_in_semi-finite_von_Neumann_algebras .
- The trace superadditivity for convex functions of sums is classical in finite matrices (Rotfel'd); the measurable-operator literature includes Bekjan–Dauitbek, *Submajorization inequalities of τ-measurable operators for concave and convex functions* (2014/2015). Our elementary bounded-corner argument establishes the exact required stop-loss case without using their general theorem. No novelty is claimed for its second inequality alone.
- Targeted web searches dated 2026-11-30 for Bourin–Lee Conjecture 3.10, spectral supremum submajorization in semifinite algebras, and related projection-lattice identities located the original conjecture and the September finite-dimensional follow-up, but no direct resolution of the full semifinite statement. This is a scoped, provisional search, not proof of novelty. The result may be a short consequence of established results; credit is pending independent priority review.
- No numerical computation is necessary, and no Lean formalization is claimed. The key review obligations are the τ-measurability/right-continuity of the join, finite-corner trace comparison with noncommuting subprojections, the passage through bounded truncations, and extended-value Ky Fan formula. Two independent mathematical reviews are required before promotion.
