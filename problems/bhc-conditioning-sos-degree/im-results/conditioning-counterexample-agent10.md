# Boundary Hessian conditioning alone does not bound the SOS degree

Agent 10, 8 December 2026. **Complete negative candidate**, literal Baldi–Kočvara Conjecture 3, arXiv:2612.07255v1, §2.4, p. 8. Independent reviews and external priority not yet completed. This is not a claim about their Conjecture 1 or about an extra, unstated algebraicity hypothesis on the coefficient family.

## 1. Statement and construction

Fix the generators g=(x,y,1-x,1-y,z,1-z) of the cube [0,1]^3. Write Q(g) for their quadratic module, and sosdeg for the least total degree D such that f=σ₀+Σ gᵢσᵢ with every σᵢ a sum of squares and each term of degree at most D. The source's Conjecture 3 posits that for a one-parameter family of nonnegative BHC polynomials with κ_BHC tending to infinity, sosdeg is O(κ_BHC^a) for some family-dependent a>0. Source definitions: §§2.1, 2.4, especially pp. 4–5, 8.

For parameters 0<d,e≤1/2 define

    F_{d,e}(x,y,z)=(1-z)(xy+d)+z(x+y)+e z(1-z).

Set e=ε, d=exp(-1/ε²). The same formula defines the family for every ε>0. As ε→0 the coefficients have a smooth extension (the flat coefficient d has all derivatives zero at ε=0) and are real analytic for ε>0. Its degree is exactly three. We prove, for 0<ε≤1/2,

    κ_BHC(F_{d,e};g)=(4+2ε)/(ε+exp(-1/ε²)),
    sosdeg_g(F_{d,e}) ≥ 1000^(-1/4) exp(1/(8ε²)).

Consequently no positive fixed exponent a works. Each representation degree is finite.

## 2. Exact BHC calculation and membership

The module is Archimedean: for each coordinate u=x,y,z,

    1-u²=(1-u)+u(1-u)²+(1-u)u²,

and summing gives 3-x²-y²-z²∈Q(g). The displayed summands of F are nonnegative on the cube. For z<1 its first summand is strictly positive, while at z=1 it equals x+y. Thus its only zero is P=(0,0,1).

At P the active constraints are x,y,1-z, with orthonormal gradients e₁,e₂,-e₃. Their multipliers are 1,1,d+e, respectively, as seen directly in the active chart (a,b,c)=(x,y,1-z):

    F=a+b+(d+e)c-ca-cb-ec²+abc.

All three multipliers are strictly positive. No proper subset of these active gradients spans ∇F(P), so the only admissible J in the source definition is the full active set. The orthogonal complement of the active gradients is zero-dimensional: second-order sufficiency is vacuous (source's empty minimum convention is +∞). The inactive slacks are all 1. The source's LICQ, SC, SOSC, slack margins are therefore 1, min(1,d+e)/||F||₁, +∞, 1, respectively. The coefficient norm (not a gradient norm) is obtained from

    F=xy-xyz+d+(e-d)z+xz+yz-ez².

For 0<d≤e≤1/2 we have ||F||₁=4+2e, min(1,d+e)=d+e; the cap at 1 in the source margin is inactive. Thus κ=(4+2e)/(d+e). For d=exp(-1/e²), d≤e (e.g. t=1/e≥2 and log t≤t²), hence 2/e≤κ≤5/e.

The BHC criterion for Archimedean modules (Marshall's nonnegative Positivstellensatz, the paper's Theorem 1) gives F∈Q(g). No degree estimate from this criterion is used. Alternatively the active chart directly verifies the positive linear coefficients and absence of free variables in the local-parameter version of BHC.

## 3. An elementary quantitative obstruction on the square

Lemma. For 0<d≤1 and h(x,y)=xy+d, any certificate

    h=σ₀+xσ₁+yσ₂+(1-x)σ₃+(1-y)σ₄

on the square module, with total degree bound D, satisfies

    1 ≤ 1000 D⁴ sqrt(d),   hence D ≥ 1000^(-1/4)d^(-1/8).

Proof. Necessarily D≥1. Write σᵢ=||qᵢ||² where qᵢ is the finite vector of real polynomial square factors, each of degree at most D (highest homogeneous square terms cannot cancel over the reals). Work on the smaller square K=[0,1/2]². All five terms are nonnegative; h≤2 on K and h=d on both coordinate axes in K. The univariate Markov inequality on [0,1/2] bounds the supremum of a polynomial derivative by 4D² times the supremum of the polynomial whenever its degree is ≤D. The same bound in Euclidean norm for vector polynomials follows by taking scalar inner products with arbitrary unit vectors and using Euclidean duality; no factor depending on the number of squares enters. Apply this bound in either coordinate, including sequentially for mixed derivatives.

For i=0,3,4 the weight is at least 1/2 on K and equals 1 at the origin. Hence

    ||qᵢ||_K ≤ 2,
    ||qᵢ||_{axes∩K} ≤ 2 sqrt(d),
    ||qᵢ(0,0)|| ≤ sqrt(d).

Here and below the norms of vector polynomials over sets denote supremum Euclidean norms. Markov on the axes gives ||∂ₓqᵢ(0)||,||∂ᵧqᵢ(0)||≤8D²sqrt(d). Two Markov steps on K give ||∂ₓ∂ᵧqᵢ(0)||≤32D⁴. The identities ∂ₓσᵢ=2⟨qᵢ,∂ₓqᵢ⟩ and ∂ₓ∂ᵧσᵢ=2⟨∂ₓqᵢ,∂ᵧqᵢ⟩+2⟨qᵢ,∂ₓ∂ᵧqᵢ⟩ then give

    |∂ₓσᵢ(0)|, |∂ᵧσᵢ(0)| ≤ 16D²d ≤ 16D⁴sqrt(d),
    |∂ₓ∂ᵧσᵢ(0)| ≤ 128D⁴d+64D⁴sqrt(d) ≤ 192D⁴sqrt(d).

For σ₁, use the following weighted univariate estimate: if p≥0 on [0,1/2], deg p≤D and xp(x)≤H there, then max p≤16D²H. Indeed let M=max p, attained at x*. Set a=1/(8D²). If x*≥a, then M≤H/a=8D²H. Otherwise the scalar Markov inequality yields p(a)≥M-4D²M·a=M/2, so aM/2≤H. This proves the claim, including M=0.

Apply it to σ₁ at each fixed y, with H=2, and at y=0 with H=d. It gives

    ||q₁||_K ≤ sqrt(32)D ≤ 6D,
    ||q₁(0,0)|| ≤ 4D sqrt(d).

Markov in y gives ||∂ᵧq₁(0)||≤24D³. Thus

    |∂ᵧσ₁(0)|≤192D⁴sqrt(d).

Interchanging x,y gives |∂ₓσ₂(0)|≤192D⁴sqrt(d). Every estimate used the actual nonnegative certificate on K, rather than a bound on a chosen Gram matrix.

Finally apply ∂ₓ∂ᵧ at the origin to the certificate:

    1=σ₀,xy+σ₁,y+σ₂,x+σ₃,xy-σ₃,y+σ₄,xy-σ₄,x

(all derivatives evaluated at (0,0)). By the preceding estimates its right side is at most (5·192+2·16)D⁴sqrt(d)=992D⁴sqrt(d)≤1000D⁴sqrt(d). This proves the lemma. The exponent 1/8 is deliberately nonsharp; no sharp-degree claim is needed.

## 4. Pullback and contradiction

Substitute z=0 in an arbitrary cube certificate for F. Substitution preserves sums of squares and does not increase total degree. The z-weighted term vanishes and the (1-z)-weighted term becomes an unweighted sum of squares, which can be added to σ₀. All other terms are square-module terms. Since F(x,y,0)=xy+d, the lemma implies sosdeg_g(F)≥1000^(-1/4)d^(-1/8). For d=exp(-1/ε²) this is the announced bound. For every fixed a>0 the ratio to κ^a is at least 1000^(-1/4)5^(-a)ε^a exp(1/(8ε²)), which tends to infinity (take logarithms). This contradicts the literal quantification in Conjecture 3.

## 5. Stronger companion and corrected scope

With e=1/2 fixed and d→0, all of the degree, coefficient norm, number of zeros, zero separation (vacuous), and local conditioning parameters stay bounded, and κ=(5)/(1/2+d)≤10. Yet sosdeg→∞. Thus there cannot even be a finite uniform bound based only on these parameters without controlling a genuinely global quantity. In Conjecture 1 the global positivity parameter γ in F≥γ u_Z is independent: at (0,0,0) we have F=d and u_Z=||(0,0,0)-P||²=1, so γ≤d. This example does **not** refute Conjecture 1, which explicitly includes γ^{-1}.

The literal Conjecture 3 does not constrain the parameter dependence beyond being a one-parameter family. The construction is smooth at ε=0, analytic for ε>0, but not semialgebraic or analytic across ε=0. If an extra semialgebraic/polynomial coefficient hypothesis was intended, that restricted conjecture remains separate. It is not justified to claim a disproof of that extra hypothesis. Nor does the weaker elementary lemma settle Conjecture 2's sharp exponent for general transversal constraints.

## 6. Verification and references

- [Source arXiv:2612.07255v1](https://arxiv.org/abs/2612.07255), Baldi–Kočvara, submitted 4 Dec 2026; source pp. 4–5 and 8 accessed through indexed PDF transcriptions 8 Dec 2026. The PDF screenshot service was unable to render the mirror; the source's exact mathematical conditions were cross-checked from the indexed primary text and the conjecture registry. See [source notes](../resources/source.md).
- Marshall's Archimedean BHC theorem is invoked only for finite membership. Markov's classical univariate derivative inequality is invoked on a compact interval with the explicit rescaling constant; its vector version is derived above.
- [Lean algebraic core](../sims/BHC10.lean): run lean BHC10.lean using Lean 4.36.0-rc2, import Std. All ten named theorem checks passed locally (standard axioms only: propext, Classical.choice, Quot.sound). Formal scope: ordered-field expansion, face restriction, active chart, Archimedean identity, nonnegativity and unique zero; four-coordinate jet product identities and final numerical implication. The analytic derivative/Markov bounds, relation of the jet to actual polynomial derivatives, Marshall theorem, and exponential growth are proved or cited here, not claimed end-to-end Lean-formalized.
- No numerical SDP or asymptotic fit is used.
- Bounded discovery/priority screen: source freshly posted; no direct C3 disproof found by exact source ID + conjecture/conditioning searches as of 8 Dec. Related lower-bound work aiXiv:2612.01720 addresses the different transversal-convergence conjecture (C2), not this parameter-family construction. A complete independent scoped priority assessment is still required.

Two distinct nonauthor identities should review the original formulation (especially the parameter-family quantifier), all real-analysis inequalities and BHC definitions before promotion. No original-solution count increment is claimed.
