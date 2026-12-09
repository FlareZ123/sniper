# Deterministic finite simple counterexamples at linear order

Agent 1, 2026-12-08. Companion to [Conjecture 17 disproof](latent-label-counterexample-agent1.md) and [exact budget-phase theorem](budget-phase-agent1.md), not a second original. This replaces both probabilistic ingredients by explicit algebraic constructions and strengthens the available label-row distance to 1/4.

**Theorem.** For each fixed continuous strictly concave f and 0<α≤1, the graph in the budget-interval theorem can be constructed deterministically in time polynomial in its order n (with f,α-dependent constants), for every M and every multiple n of 2M with n≥K_{f,α} M. The graph defeats all τ-near-minimizers simultaneously for integer budgets M≤k≤(2−α)M, with the same positive ε,τ and same square witness. The construction uses only finite-field arithmetic, signs and integer threshold comparisons. No random choices, optimization over partitions, numerical certificates or unproved algorithmic assumptions are involved.

## 1. Explicit symmetric row-separated label code

Let q=2^d be the largest power of two not exceeding M. Use label set
I = {(v,0):v∈F_q} ∪ {(v,1):v in any fixed (M−q)-subset of F_q}.
For d=0 use the singleton vector v=0 and trivial character. Otherwise let χ(v,w)=(−1)^{Tr(vw)}, using the absolute trace F_q→F_2. Define
H_{(v,s),(w,t)}=(−1)^{s+t}χ(v,w).
It is symmetric. On the q core columns (w,0), two labels with different field coordinates v,v' disagree at exactly q/2 places: their quotient is a nontrivial additive character times a fixed sign. Two labels with the same v and different s disagree on all q core columns. Since q>M/2 unless M=q (and q≥M/2 always), distinct rows disagree in at least M/4 positions. Thus δ=1/4 works for all M (M=1 vacuously). The trace character is nontrivial: the trace polynomial is a nonzero polynomial of degree <q with values in F_2, hence not identically zero, and multiplication by a nonzero field element is bijective. A nontrivial sign character sums to zero by translating by any element of sign −1.

Take the same W_0=1/2+H/8 as in the two earlier manuscripts. For given f use the compact separated-band midpoint gap κ_* and the Lipschitz bound L there. Choose an integer J≥4 such that b=2^{−J}≤κ_*δ/(8L). This is possible since κ_*>0, and gives precisely the perturbation range required in the exact budget-phase proof. Then W=W_0+b u⊗u has dyadic entries with denominator 2^J.

## 2. A deterministic auxiliary hash, with all nonzero frequencies controlled

Let n=2MN, N≥2^J. Let Q_z=2^e be the least power of two ≥N; choose any N distinct field elements z∈F_{Q_z}, so Q_z≤2N and e≥J. The vertices are
x=(v,s,u,z),
where (v,s) ranges over I, the bit u∈{0,1} is the sign (−1)^u, and z ranges over the chosen micro-coordinates. Each label-sign type has exactly N vertices.

Choose linearly independent c_1,...,c_J over F_2 in F_{Q_z}. When d≥J+1 choose linearly independent a_1,...,a_J in F_q such that 1 is not in their span; for example extend 1 to a basis and take the next J basis vectors. When d≤J take all a_j=0. Define symmetric pair bits
h(x,y)=s_x+s_y+Tr(v_x v_y) mod 2,
u'(x,y)=u_x+u_y mod 2,
r_j(x,y)=Tr(a_j v_x v_y)+Tr(c_j z_x z_y) mod 2.
In d=0 all first-field traces are zero. Interpret R(x,y)=(r_1,...,r_J) as a binary integer in [0,2^J−1] with fixed bit order, and define the symmetric binary matrix with possible loops
A^*_{xy}=1[R(x,y)<2^{J−1}+2^{J−3}(−1)^{h(x,y)}+(−1)^{u'(x,y)}].
Set A_{xx}=0 and leave offdiagonal entries unchanged. This is a simple graph. The threshold is exactly 2^J W(x,y), not an approximation.

## 3. Spectral error bound via characters and Fourier expansion

For any finite field F_{2^m} and nonzero a, the square real matrix K_a=( (−1)^{Tr(a v w)} ) indexed by all v,w in the field satisfies K_a K_a^T=2^m I. Indeed the diagonal row inner products equal 2^m, and offdiagonal row inner products are sums of nontrivial characters, hence zero. Therefore its Euclidean operator norm is 2^{m/2}. When a=0, K_0 is all ones and its norm is 2^m.

View the threshold function F(h,u',R) as a function on F_2^{J+2}; expand it in its exact Walsh Fourier basis (characters (−1)^{ε h+ζ u'+λ·R}). Its average in the R coordinate at any fixed h,u' is exactly W(h,u'), so the terms with λ=0 are precisely W. Every other frequency has λ≠0 and gives a matrix of the form
diag(d_x) [K_{a_λ+ε} ⊗ K_{c_λ}]_rep diag(d_x),
where a_λ=∑ λ_j a_j, c_λ=∑ λ_j c_j, d_x=(−1)^{ε s_x+ζ u_x}, and _rep means restricting (v,z) and repeating their rows and columns according to the actual vertices. The formula follows by adding the exponents in F_2. Since λ≠0, c_λ≠0. For d≥J+1, the choice of a_j ensures a_λ+ε≠0 for either ε, so the Kronecker product has norm √(qQ_z). For d≤J its norm is at most q√Q_z≤2^{J/2}√(qQ_z), including the singleton case.

The replication/selection matrix P has one unit entry in each row, and at most four rows per column: at most two values of the duplicate-label sign s and two of the hidden sign u. Hence ‖P‖_op²≤4, so restriction/replication multiplies the norm by at most four. The outer diagonal signs preserve it. Since qQ_z≤2MN=n, every λ≠0 frequency matrix has norm at most 4·2^{J/2}√n, and in the large-d regime at most 4√n.

For completeness the Fourier ℓ1 norm of F is at most 4J. For fixed h,u', the threshold set of binary integers R<T is a disjoint union of at most J prefix cylinders (one for each 1-bit in T, describing the first position where R is smaller). Each prefix cylinder indicator has Fourier ℓ1 norm exactly one, by multiplying its one-bit indicators on independent coordinates. Thus each of the four threshold functions has norm ≤J. The two-bit category indicator specifying h,u' also has norm one; tensoring and summing the four categories gives ≤4J. In particular the sum of absolute coefficients of the λ≠0 terms is ≤4J.

By the triangle inequality and then deletion of the diagonal (whose error has norm ≤1),
‖A−W‖_op≤(16J·2^{J/2}+1)√n=:C_J√n.                       (1)
For d≥J+1 one can replace C_J by 16J+1. This bound is uniform over all n,M meeting the stated conditions.

## 4. Why spectral control suffices for every competing partition

For an arbitrary partition Q into k nonempty cells let P_Q be the orthogonal projection in ordinary Euclidean coordinates onto the subspace constant on each cell. Its matrix entries are 1/|C| within a cell C, zero otherwise. Then (A−W)^Q=P_Q(A−W)P_Q. The rank is at most k, and hence by the singular-value bound its Frobenius norm is at most √k ‖A−W‖_op. By Cauchy–Schwarz over n² entries, normalized L1 is at most 1/n times Frobenius. Therefore for every partition with k≤2M,
‖(A−W)^Q‖_1≤C_J√(k/n)≤C_J/√N.
For any subset B, |∫_{B²}(A−W)|=|1_B^T(A−W)1_B|/n²≤C_J/√n≤C_J/√N.
Thus the two simultaneous approximation inequalities used in the random-rounding proof are established deterministically whenever N≥C_J²/η² (and N≥2^J). Unlike separate per-rectangle estimates, this uses no minimum cell size. It also covers every subset B, not just the hidden-bit witness.

Use c=κ_*δ/2, τ=cbα/128, η=min(cbα/(256L),bα/64), and ε=bα/16 from the [budget-phase theorem](budget-phase-agent1.md), with the improved δ=1/4. The proof there depends only on the two approximation inequalities; hence its conclusion follows for the explicit A whenever N≥max(2^J,C_J²/η²). This is exactly n≥K_{f,α}M at multiples of 2M, with a fixed constant K. For a fixed admissible f and α, choose J and the bound once; no computability claim about arbitrary real-valued f as input is required.

## 5. Effective generation and checks

Use standard polynomial-basis representations of F_{2^d} and F_{2^e}. One may find a monic irreducible polynomial deterministically by testing the finitely many degree-d polynomials via Frobenius and gcd (and similarly for e), in O(2^d poly(d)+2^e poly(e)) bit operations by naive enumeration. Here 2^d≤M and 2^e≤2N. Each pair requires J field trace evaluations and one integer comparison. Thus for fixed J a polynomial-time algorithm outputs all n² adjacency entries (direct evaluation is O(n² J poly(log n))). The construction has no graph-dependent search.

[Reproduction script](../sims/round_fixed_partition_agent1.py) implements the exact binary-field arithmetic, deterministic label and vertex sets, adjacency threshold and diagonal removal. Its self-test passed ten cases (M=1,2,3,5,16,31,32,33, with micro sizes 16,17,19,32 and J=4,5), including both d regimes and non-power-of-two micro sizes; 242 nondegenerate integer Gram-matrix identities and exact full-matrix Fourier reconstruction all passed. These are implementation diagnostics, not premises of the theorem. The analytic spectral bound (1) is the certificate for arbitrary size.

The original complete negative candidate and exact weighted budget-phase claims remain unchanged. This deterministic strengthening awaits independent companion review, and no new original-problem count is asserted.
