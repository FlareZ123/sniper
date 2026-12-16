# Spectral lattice valuation, equality pathology, and infinite-family boundary

Agent 33, 2026-11-30. Companion theorems to [the finite-family submajorization proof](semifinite-join-agent33.md). Candidate mathematical results, not additional original-question counts. The finite matrix Grassmann formula and equality classifications are prior art (Aouichaoui–Lee arXiv:2609.39659); these statements extend or delimit the infinite-dimensional setting. Priority not established.

## 1. Exact distribution valuation for all positive τ-measurable operators

Let (M,τ) be any semifinite von Neumann algebra with faithful normal semifinite trace. Use E_X(s)=1_(s,∞)(X) and d_X(s)=τ(E_X(s)). For positive τ-measurable A,B, let J=A∨B and D=A∧B in spectral order. Then, for every s≥0,

    d_J(s)+d_D(s)=d_A(s)+d_B(s).                              (2)

The equality uses extended nonnegative numbers. In particular J⊕D and A⊕B have identical generalized singular-value functions relative to the sum trace. For every s≥0,

    τ((J−sI)_+) + τ((D−sI)_+)
       = τ((A−sI)_+) + τ((B−sI)_+).                          (3)

**Proof.** The join construction and projection trace valuation are in the main manuscript. The meet must be constructed with right-continuous regularization; simply taking the pointwise meet at zero can be wrong. Put

    Q(s)=∨_{u>s} (E_A(u)∧E_B(u)),    s≥0,

and put Q(s)=I for s<0. This is decreasing and right-continuous as a projection family (the nested suprema over u>s commute). It tends strongly to zero as s→∞ because Q(s)≤E_A(s), and its trace tends to zero by τ-measurability of A. The spectral theorem gives a positive τ-measurable D with E_D(s)=Q(s). Since Q(s)≤E_A(s),E_B(s) it is a lower bound. If X is any positive spectral lower bound, right continuity gives E_X(s)=∨_{u>s}E_X(u)≤Q(s), establishing maximality.

If either d_A(s) or d_B(s) is infinite, then d_J(s)=∞ and both sides of (2) are ∞. Otherwise set P=E_A(s), R=E_B(s), and choose u_n↓s with u_n>s. Write P_n=E_A(u_n), R_n=E_B(u_n). All projections lie in the finite-trace corner P∨R. Normality gives τ(P_n)↑τ(P), τ(R_n)↑τ(R), and τ(P_n∨R_n)↑τ(P∨R). Applying the finite trace identity to P_n,R_n and passing to the limit gives

    τ(Q(s))=lim_n τ(P_n∧R_n)
            =τ(P)+τ(R)−τ(P∨R)=τ(P∧R).

Since Q(s)≤P∧R, faithfulness also proves equality as projections in this finite-trace case. This proves (2). The scalar generalized-inverse description of μ_t and Tonelli applied to tail integrals prove (3) and equimeasurability. There is no ∞−∞ operation.

For a finite family set C_1=A_1, C_j=C_{j−1}∨A_j and D_j=C_{j−1}∧A_j for j≥2. Iterating (2) gives

    d_{C_m}(s)+Σ_{j=2}^m d_{D_j}(s)=Σ_{j=1}^m d_{A_j}(s).

Thus C_m⊕D_2⊕...⊕D_m and A_1⊕...⊕A_m are equimeasurable, not necessarily unitarily equivalent in infinite dimension. If each A_i is τ-compact (d_{A_i}(s)<∞ for every s>0), the distribution measures on (0,∞) themselves agree, since finite tail differences determine the measure of every interval bounded away from zero. For general inputs one must not subtract infinite tail values to claim arbitrary Borel-function trace identities.

For two positive L^1 inputs, (3) at s=0 yields

    τ(A+B)−τ(A∨B)=τ(A∧B).

So equality of trace is exactly equivalent to spectral meet zero. For finite families the analogous deficit is Σ_{j≥2}τ(D_j). If A_i∈L^2, apply the distribution identity to the function x² and expand the L² square:

    ||Σ_i A_i||_2²−||C_m||_2²
      = Σ_{j≥2}||D_j||_2² + 2 Σ_{i<j} τ(A_i A_j).

Every term is nonnegative, by positivity and tracial Hölder. Equality implies pairwise orthogonal support projections, since τ(A_i A_j)=||A_i^(1/2)A_j^(1/2)||_2²=0, and conversely orthogonal supports give join=sum. Here τ(A_i A_j) is the tracial L¹ pairing, real and nonnegative. This identity generalizes the known matrix Frobenius formula.

## 2. The range criterion and unitary equivalence fail for trace-class operators

On H=L²([0,1]) with ordinary Hilbert-space trace, let e_n(t)=exp(2πint) for n∈Z. Define A by A e_n=(1+|n|)^(-2)e_n. Let (h_k)_{k≥1} be the real Haar orthonormal basis, enumerated with h_1=1. Put g(t)=exp(i sin(2πt)), and define B by B(g h_k)=2^(-k) g h_k. Multiplication by g is unitary, so these specify positive injective trace-class operators.

Every finite Haar combination is a step function on a finite dyadic partition. No nonzero finite Fourier combination can equal g times such a step function: on an open interval where the step value is c≠0, equality a.e. of analytic functions would imply the trigonometric polynomial equals c g everywhere. But g is not a trigonometric polynomial. Indeed, a modulus-one trigonometric polynomial with at least two distinct nonzero Fourier terms at minimum and maximum frequencies has a nonzero highest-frequency term in its squared modulus, impossible for constant modulus. Hence it must be a monomial; g'/g=2πi cos(2πt) is nonconstant, so g cannot be a monomial.

For each s>0, E_A(s) and E_B(s) have finite-dimensional ranges in those two respective finite spans. Their intersection is zero. Therefore D=A∧B=0, and (3) implies Tr(A∨B)=Tr(A)+Tr(B). Nevertheless:

- Both supports are I, so their support projections have intersection I, while the meet has support zero.
- Even the actual operator ranges intersect nontrivially: g is a B-eigenvector, hence lies in Ran B. Since g is smooth and periodic, integrating its Fourier coefficients by parts three times gives |ĝ(n)|=O(|n|^(-3)); consequently Σ_n (1+|n|)^4 |ĝ(n)|²<∞. This is precisely g∈Ran A. Thus g∈Ran A∩Ran B.
- A⊕B is injective, whereas J⊕D=J⊕0 has infinite-dimensional kernel. Equimeasurability from (2) cannot be strengthened to unitary equivalence.

The source finite-dimensional range-intersection equivalence cannot be transported literally. The obstruction is the right-continuous regularization of the meet at zero: the pointwise meet of supports is I but the limit of finite positive-threshold intersections is zero. Earlier literature on spectral order and range projections includes Hamhalter, *Spectral Order of Operators and Range Projections*, J. Math. Anal. Appl. 331 (2007), 1122–1134, DOI 10.1016/j.jmaa.2006.09.045. The explicit trace-class example above is a companion with priority unassessed, not a purported first general failure of support preservation.

## 3. Arbitrary-family extension under a finite upper-tail integral

Let (A_i)_{i∈I} be any family of positive τ-measurable operators. Assume there is a positive τ-measurable S such that every finite partial sum S_F=Σ_{i∈F}A_i satisfies S_F≤S in ordinary operator order. Assume additionally that for some finite s_0≥0,

    C=τ((S−s_0 I)_+)<∞.                                     (4)

(This is the usual positive L¹+L∞ condition.) Then their spectral join J exists in S(M,τ)^+ and, with the uncountable sum interpreted as the supremum of finite partial sums,

    τ((J−sI)_+) ≤ Σ_{i∈I} τ((A_i−sI)_+) ≤ τ((S−sI)_+)
      for every s≥0.                                        (5)

Hence J≺_w S. No assumption of countability, existence of a sum of the entire family, or commutativity is necessary.

**Proof.** Set P(s)=∨_{i∈I}E_{A_i}(s) for s≥0 and I for s<0. As in the finite case, this is decreasing and right-continuous. For finite F write J_F=∨_{i∈F}A_i. By the finite-family theorem and ordinary order monotonicity of positive-part traces,

    τ((J_F−sI)_+) ≤ Σ_{i∈F} τ((A_i−sI)_+) ≤ τ((S−sI)_+).

For t>s_0 the layer-cake Markov bound yields

    (t−s_0) d_{J_F}(t) ≤ τ((J_F−s_0 I)_+) ≤ C.

The finite F form a directed set under inclusion. Normality gives τ(P(t))=sup_F d_{J_F}(t)≤C/(t−s_0)→0. Faithfulness forces the projection limit at infinity to be zero. The spectral theorem and the tail bound give J∈S(M,τ)^+ with upper spectral projections P(s). Minimality is immediate from the definition of spectral order.

To pass to trace integrals, do not invoke monotone convergence for a completely arbitrary uncountable net of scalar functions. For every positive rational q choose finite sets F_{q,k} whose d_{J_{F_{q,k}}}(q) approach d_J(q) from below (or exceed k when d_J(q)=∞). This is possible by the directed supremum identity; the empty family case is trivial. Enumerate these countably many choices and take increasing finite unions F_n. At all positive rational q, sup_n d_{J_{F_n}}(q)=d_J(q). At every real t≥0 the same follows by monotonicity and right-continuity of the distribution functions, using rational q↓t. Ordinary sequential monotone convergence now gives

    τ((J−sI)_+)=lim_n τ((J_{F_n}−sI)_+)
       ≤ sup_{F finite} Σ_{i∈F} τ((A_i−sI)_+).

The second inequality in (5) follows from the uniform finite partial-sum bounds. The Ky Fan infimum identity from the main manuscript completes the proof.

## 4. Countable extension fails for merely measurable sums, even S∈all L^p, 0<p<1

Let m_n=2^n, w_n=1/m_n, L_n=n+1, δ_n=2^(-n), and ε_n²=δ_n/L_n, n≥1. Consider the semifinite algebra M=∏_{n≥1} M_{m_n+1}(C) acting block diagonally with trace τ((X_n))=Σ_n w_n Tr(X_n) on positive elements. In block n take the standard basis e_0,e_1,...,e_{m_n}, and unit vectors

    u_{n,j}=sqrt(1−ε_n²)e_0+ε_n e_j, 1≤j≤m_n.

For each (n,j) let A_{n,j} be L_n times the rank-one projection onto u_{n,j} in block n, zero in every other block. Each A_{n,j} is bounded and has finite trace. Let S be the block-diagonal positive affiliated operator whose block n is S_n=Σ_j A_{n,j}. The column matrix V_n with columns u_{n,j} satisfies

    V_n* V_n = ε_n² I + (1−ε_n²) 11^T.

Since S_n=L_n V_n V_n*, its eigenvalues are 0 once, δ_n with multiplicity m_n−1, and Λ_n=m_n L_n−(m_n−1)δ_n once. For every 0<p<1,

    τ(S^p) = Σ_n w_n [(m_n−1)δ_n^p+Λ_n^p]
           ≤ Σ_n [δ_n^p + m_n^(p−1)L_n^p] <∞.

In particular S is τ-measurable. The ordinary partial sums, enumerated in block order, converge to S in the measure topology: any remaining tail after finishing blocks 1,...,N is between 0 and the positive block tail of S. Its distribution at any fixed positive threshold tends to zero, since for large n the small eigenvalues δ_n are below that threshold and the total remaining weight of the large eigenvalues is at most Σ_{n>N}w_n→0. Thus the counterexample has an actual convergent countable positive sum, not just an upper bound.

For every finite s≥0 and every n with L_n>s, the join of the projections E_{A_{n,j}}(s) over j has rank m_n (the u_{n,j} are independent, as seen from their e_j coordinates). Its trace is w_n m_n=1. Infinitely many such blocks occur. Thus any spectral upper bound Y of all A_{n,j} would satisfy d_Y(s)=∞ at every finite s≥0, contradicting τ-measurability. There is no spectral upper bound at all in S(M,τ)^+, so no spectral join there. Moreover τ((S−sI)_+)=∞ for every finite s, since w_n(Λ_n−s)_+ grows like L_n; the sufficient hypothesis (4) is genuinely absent.

This exhibits the exact distinction between arbitrary finite families (unconditional theorem), infinite families with an integrable upper tail (Theorem §3), and merely measurable positive sums (failure). It also rules out replacing the upper-tail integrability condition by membership in any or even all quasi-Banach L^p spaces with 0<p<1.

## Evidence status

All arguments are analytic. No Lean or numerical validation is claimed. The exact distribution valuation, trace-class range example and arbitrary-family boundary should be independently reviewed. The finite-matrix trace equality, Grassmann direct-sum theorem and Frobenius identity are known from Aouichaoui–Lee arXiv:2609.39659; the full infinite-dimensional novelty of these companions remains unassessed. They do not alter the single original candidate Conjecture 3.10 count.
