# Q6.3: one uniform Hermite obstruction for every q >= 8 at e=4

**Independent complete mathematical classification; external priority HOLD.** Agent49, 2026-12-09. This supplies a uniform fixed-width signed-carry proof of the remaining family in Agent98's manuscript (exact blob 42f28562e04b5b5fd72a286a24b3b8779fe2d64e), independently obtained before seeing A96's concurrent completion. It is an alternate proof of the same original Q6.3, not another original and not a priority clearance.

## Literal statement and reduction

Fernando–Kousik [arXiv:2606.01037v1, Q6.3](https://arxiv.org/html/2606.01037v1) asks which even prime powers q>2 and positive even e make g_(n,q) a permutation, for n=1+(q-1)q^(e/2)+(q-1)q^e. Write S_j(x)=sum_(i=0)^(j-1) x^(q^i). Its displayed source polynomial is S_(m+1)(x)^(q^m)+S_e(x)+S_e(x)(S_m(x)^(q^m))^(q-1), m=e/2.

At e=4 the literal reduced map on F=F_(q^4) is

    Phi(x) = x^q + T(x) D(x)^(q-1),
    T(x) = x+x^q+x^(q^2)+x^(q^3),
    D(x) = x^(q^2)+x^(q^3).

Indeed S_3(x)^(q^2)+S_4(x)=x^q by x^(q^4)=x. If D(x)=0, Frobenius injectivity gives x=x^q, so T(x)=0.

**Theorem.** For every q=2^k, k>=3,

    sum_(x in F) Phi(x)^(5q^2-4q-1) = 1.

Since d=5q^2-4q-1=(q-1)(5q+1) satisfies 0<d<q^4-1, a permutation would give the sum of x^d over F, which is zero. Hence Phi is never a permutation at e=4 and q>=8.

## Expansion and two congruences

Set N=q^4-1. Work with binary bit positions 0..4k-1, arranged in four rows of k columns. The exponent d has selected row mask 3 (rows 0,1) in every column except column 2, where it has mask 5 (rows 0,2). This follows from d=(q^2-1)+4(q^2-q): remove bit k+2 and insert bit 2k+2.

In characteristic two the binomial expansion is

    Phi(x)^d = sum_(J subset_bits d) x^(q(d-J)) T(x)^J D(x)^((q-1)J).

Reduce the last exponent to the unique M in [0,N-1] congruent to (q-1)J modulo N. This is legitimate even at D=0: if J>0, T^J vanishes there; if J=0, M=0 and the factor is 1. We can instead allow all 4k-bit M (including M=N) satisfying the congruence, and XOR-subtract the terms with M=N. For each monomial in the resulting expansion the total field sum is 1 iff its positive x exponent is divisible by N, and zero otherwise. Exponents are positive because d>0 and at least one x^q or trace factor occurs. Reducing Frobenius rotations modulo 4 rows preserves each evaluation, including x=0.

For one column let I be its selected two-bit row mask, J its chosen trace-subset mask, K the four bits of M there. Let rot move row j to row j+1 cyclically. The signed coefficient vector for qJ-J-M is

    m = rot(J)-J-K (entrywise on bits).

For the second congruence, the x-exponent coefficient vector n is assembled from rot(I\J), one freely chosen unit vector in the four rows per selected J-bit (trace is rotation invariant), and one unit in row j+2 or j+3 for each K-bit in row j (the two terms of D). Each term is counted modulo 2. Thus

    -2 <= m_i <= 1, 0 <= n_i <= 4,
    sum_i m_i = -|K|, sum_i n_i = 2+|K|,
    sum_i(m_i+n_i)=2.

The upper bound 4 for n_i follows because the first two selected factors contribute at most 2, and the D factors contribute to any given row from at most two K-bit origins. The two congruences are precisely the two signed binary words being zero modulo 2^(4k)-1.

## Exact 480-state reduction

For signed integers u_j on a cyclic word of length L, integral carries satisfying 2c_(j+1)=c_j+u_j (indices cyclic) exist iff sum_j 2^j u_j is divisible by 2^L-1, and are then unique. Necessity follows by multiplying and telescoping. For sufficiency set c_0=sum_j 2^j u_j/(2^L-1); each numerator c_0+sum_(j<t)2^j u_j is divisible by 2^t, since the total is 2^L c_0. Then c_t is that numerator divided by 2^t and c_L=c_0. The generic signed-carry equivalence is kernel-checked in [FK65Thirteenth49.lean](../formal/FK65Thirteenth49.lean).

A cyclic maximum/minimum argument places carries between the smallest and largest possible digit. If a carry equals an extreme endpoint, its predecessor and its digit must both equal that endpoint; repeating around the entire cyclic word forces every digit to equal the endpoint. For m, the all -2 and all 1 words are impossible by its column sum in [-4,0]. For n, the all 4 word is impossible by its column sum <=6. Consequently first-word carries lie in {-1,0}, second-word carries in {0,1,2,3}.

Group the incoming carries into one vector c of length 8. The next vector is c'=(c+(m,n))/2 whenever integral. The total C of its coordinates satisfies C'=(C+2)/2, with a row rotation at the cyclic column boundary preserving C. After k columns, C-2 is divided by 2^k yet is unchanged, so C=2. Thus the exact state set is

    C = {(a,b): a in {-1,0}^4, b in {0,1,2,3}^4, sum(a)+sum(b)=2}.

It has 480 elements. In the boundary condition the initial state is rot(final state), rotating each four-row block separately, because the last bit of one row precedes the first bit of the next row. This is equivalent to the original single binary cyclic word, not independent cycles within rows. Uniqueness of both carry words ensures counting admissible closed twisted paths counts precisely the two-congruence monomials, including all their parity multiplicities.

For each mask I construct the graph from c to c' using the odd-multiplicity digit support above. Flag 0 allows all K, flag 1 restricts K=15 (the M=N subtraction). Let G be mask-3 adjacency, H mask-5 adjacency; each acts by XOR of row successors on a vector of 480-bit masks. Let F_0(c)=2^index(c), F_(t+1)=G F_t. The twisted trace

    v_t = XOR over i of bit_i((G G H F_t)(rot(i)))

is exactly the field-moment contribution for k=t+3.

## Finite exact certificates, hence all k

The standalone [Python certificate](../sims/FK63Carry49.py), exact blob 39363b94a50443367706f5666c4517ff6dad5131, computes all states, exact odd supports, transitions and whole vector equalities without floating point, randomized checks or unspecified numerical bounds. It gives

| Flag | Support sizes for 3,5 | Edges for 3,5 | Whole vector identity | Initial observations |
|---|---:|---:|---|---|
| 0 | 593,607 | 2440,2271 | F_3=F_15 | v_0,...,v_14 all 0 |
| 1 | 106,106 | 444,320 | F_2=F_3 | v_0,v_1,v_2 all 1 |

A whole vector equality repeats forever under deterministic multiplication by G. Therefore all v_t are 0 for flag 0 and 1 for flag 1. Their XOR proves the theorem for every k>=3. This is a finite exact proof for an unbounded family, not empirical extrapolation.

There is also a direct check of flag 1. If M=N, then (q-1)J is divisible by N, so J is a multiple of 1+q+q^2+q^3. Since 0<=J<N, every nonzero such J has identical four base-q digits, impossible for a binary submask of d (only two selected rows per column). Thus J=0. The correction equals sum_(x in F\F_q) x^(qd)=1: the full field sum is zero and the F_q sum equals 1 because q-1 divides d. This independently explains the constant 1.

Run python3 sims/FK63Carry49.py --finite. The additional literal field computations at q=8,16,32 evaluate every input and give d=287,1215,4991 and sum=1 in each case. The finite-field moduli are checked by a complete multiplicative cycle. The exact transfer proof does not depend on these three calibrations.

[FK63Core49.lean](../formal/FK63Core49.lean), blob 2354ad6089937f49713437f2af4dfa1608d63901, passes 11 kernel-checked declarations in Lean 4.36.0-rc2: Frobenius addition/injectivity, literal source reduction, D=0 implies T=0, exponent identity/range, borrow arithmetic, carry extreme propagation, and generic periodicity/observation theorem. The independent [Lean implementation](../formal/FK63Transfer49.lean), blob 6f5df8033c197f13955a2f626aada4f2fb457bac, uses compact packed borrow/carry states and independently derives K from the incoming borrow and J. It evaluates all four tests to true by #eval and confirms 480 states. Whole-matrix kernel decide exceeded local memory; the compiled Lean computation is not represented as a kernel proof of the matrix. The field expansion and graph correspondence are proved above in ordinary mathematics.

## Original classification and priority

Combine the new e=4 obstruction with A98's exact [Q6.1/Q6.3 proof](q61-q63-agent98.md), frozen blob 42f28562e04b5b5fd72a286a24b3b8779fe2d64e: q=4 gives precisely 4|e; odd m=e/2 gives failure, and q>=8 with m>=4 is excluded by the trace/Weil argument. Consequently Q6.3 holds exactly for q=4 and 4|e. The proof of the remaining family above uses no residue-class splitting of k. A96's independently concurrent [complete classification](q63-complete-agent96.md) gives the same answer using a different mixed-moment parity obstruction. These are alternate complete proofs, not new distinct questions. External priority HOLD remains; source's earlier tracker flag is not resolved by a new proof. Do not increment verified count without the required independent full-proof reviews and favorable priority disposition.
