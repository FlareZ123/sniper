# Uniform two-conic chord mixing and the twice-prime minimum

Agent52, 2026-12-07. Author-level quantitative companion to Cooper–Hyatt §3 Q2. The unrestricted numerical minimum is still open; the theorem determines the leading obstruction for **all** nearly two-conic parity-row/column configurations. No independent review or new original count yet.

## Theorem 1 (two-conic mixing)

Let p be an odd prime, and C,D distinct nonsingular conics in PG(2,p). For A ⊆ C(F_p), color A arbitrarily with signs s(P)∈{−1,1}. Let B⊆D(F_p), and let N(A,B) count a same-sign unordered pair of distinct points of A together with a point of B on their projective chord. Membership of the singleton in that pair is allowed (the two occurrences represent different CRT rows). Write n_+,n_- for the two sign-class sizes. Uniformly in the conics, subsets and signs,

    N(A,D(F_p)) = binom(n_+,2)+binom(n_-,2)+O(p^(7/4)),
    N(A,B) >= binom(n_+,2)+binom(n_-,2)-O(p^(7/4))-(p+1)(p+1-|B|).

The absolute constants do not depend on either conic.

### Proof

A projective change sends C to the Veronese conic P_(s:t)=(s²:st:t²), parametrized by P¹(F_p). For projective parameters x=(s:t), z=(a:b) define

    L(x,z)=(tb, -(sb+at), sa).

For x≠z this gives the line coefficients of the chord; for x=z it is the tangent. For each fixed x, the map z↦L(x,z) is a projective isomorphism onto the pencil of lines through P_x. Indeed its two coefficient columns are (0,-t,s) and (t,-s,0), linearly independent for any (s,t)≠(0,0).

Let M be a symmetric invertible 3×3 matrix of the equation Q_D(Y)=Y^T M Y=0, and let χ denote the quadratic character, χ(0)=0. Put

    H(x,z) = -L(x,z)^T adj(M) L(x,z),
    K_xz = χ(H(x,z)).

Changing representatives multiplies H by a square, so K is well defined. The intersection count of D with the line L equals 1+K_xz. To see this, choose a basis u,v of the line's two-dimensional vector kernel. The binary quadratic restriction has discriminant divided by four

    (u^T M v)² - (u^T M u)(v^T M v)
        = -(u×v)^T adj(M)(u×v),

by the 2×2 minor identity. The cross product is a nonzero scalar multiple of L. The restriction cannot vanish identically, since D is nonsingular and hence contains no line. A nonzero binary quadratic has 1+χ(discriminant) projective rational roots, including the case of one root at infinity.

For fixed x, H(x,z) is a nonzero binary quadratic in z; its root divisor is the intersection of the pencil through P_x with the nonsingular dual conic of D (over the algebraic closure). It has a repeated root exactly when P_x belongs to D. There are at most four such exceptional x, by Bézout and C≠D.

For distinct nonexceptional x,x', their binary quadratics have two distinct roots each. A given root divisor can occur for at most two x: choose any one of its roots z_0 over the algebraic closure. All such x satisfy that L(x,z_0) is a tangent to D through P_z0. There are at most two tangents (one if P_z0∈D), and x↦L(x,z_0) is a projective isomorphism. Consequently for any regular row there is at most one other regular row whose quadratic has the identical root divisor.

Consider the real Gram matrix KK^T. For two regular rows with different root divisors, the product of their binary quadratics is not a square up to a scalar (some root has odd multiplicity). Dehomogenizing z=(t:1) preserves at least one finite root of odd multiplicity: the symmetric difference of two two-element divisors cannot consist solely of infinity. The product has degree at most four, so the standard Weil multiplicative-character bound, removing square factors if necessary, gives absolute correlation at most 3√p+3 after including the infinity point. This use of Weil is for a non-square polynomial of bounded degree; zeros of removed square factors change the sum by at most two. See e.g. Lidl–Niederreiter, *Finite Fields*, 2nd ed., Theorem 5.41. For a repeated-root row, its character is a constant sign except at its unique projective root. Against a regular row the correlation is at most 3: on the affine line the latter is a squarefree quadratic or linear polynomial (character sum absolute value ≤1), and infinity and the exceptional zero account for at most two more. In all remaining cases use the trivial bound p+1.

Thus in each Gram row at most six entries (including diagonal, identical regular divisor, exceptional rows) need the trivial bound. The maximum absolute row sum is O(p^(3/2)), and the spectral norm of the symmetric Gram matrix is bounded by that row sum. Hence

    ||K||_(2→2) = O(p^(3/4)).

For A define real vectors a_x=1_(P_x∈A), b_x=a_x s(P_x), with zero outside A. The character contribution to N(A,D) is exactly

    (a^T K a + b^T K b)/4 - (1/2) sum_(x∈A) K_xx.

Both squared vector norms are |A|≤p+1, so this is O(p^(7/4)). The constant contribution counts precisely the same-sign pairs. Removing one singleton point from D destroys at most p+1 pairs: if the point lies on C, there are at most p chords through it with another C point; otherwise the lines through the point partition C into groups of size ≤2, giving at most (p+1)/2 chords. This proves both formulas.

## Theorem 2 (robust sharp leading lower bound for two conic rows)

Let σ be a permutation of Z/(2p) and let T count determinant-zero unordered triples of its graph. Use CRT to project the two input parity rows into AG(2,p). Suppose for each row i there is a nonsingular conic C_i containing all but k_i of its p projected points. Then

    T >= p²/2 - O(p^(7/4)+(k_0+k_1)p)

with absolute constants. If C_0=C_1, the stronger bound

    T >= m²-2m,  m=max(0,p-k_0-k_1-1)

holds whenever m≥1 (otherwise T≥0).

Proof: Each input parity row has exactly one point for each x∈F_p; within a row projections are distinct. A triple with two points in one row and a singleton in the opposite row satisfies the mod-2 determinant condition exactly when the two points in the repeated row have the same output parity. The mod-p condition is precisely that the singleton lies on the field chord, including coincidences of the singleton with a pair endpoint. Count only triples on the stipulated conics.

If the conics are distinct, apply Theorem 1 in both orientations, coloring by output parity. Each A_i has size at least p-k_i. For any signs, binom(n_+,2)+binom(n_-,2)≥|A_i|²/4-|A_i|/2. Each conic misses at most k_i+1 of its p+1 projective points. Sum the two inequalities: the two orientations have disjoint CRT triple types, even when some projections coincide, giving the assertion.

If the conics coincide, at least p-k_0-k_1-1 projective points are shared by the two rows. At every such point the two original outputs have opposite parity (same projected y, different inputs, permutation). Thus its two CRT colors are either {00,11} or {01,10}. For two distinct shared points of the same type there are four valid triples: duplicate one point, choose either row's copy of the other, and exchange which point is duplicated. Their mod-p determinants vanish because of the duplicated projection and mod-2 determinants vanish because only the two colors of the type occur. If the two type sizes are a,b, the number is at least 4[binom(a,2)+binom(b,2)]≥(a+b)²-2(a+b). For m≥1 this expression is nondecreasing in the integer a+b≥m. All triples counted are distinct. This proves the stronger bound.

The same assertions hold for the two output parity columns, by applying the theorem to σ^{-1}.

## Corollary 3 (asymptotic optimality within the complementary-parabola model)

For p odd, consider the two projected parity rows y=x² and y=η(x-h)², where η is a nonsquare in F_p and h is arbitrary. They can be lifted to a CRT permutation by assigning the two points above each nonzero attainable y opposite output parities, and assigning the two vertex occurrences at y=0 opposite parities. Every assignment of this kind satisfies

    T = p²/2 + O(p^(7/4)).

In fact the exact output multiplicities require these sign constraints, so each row has sign imbalance ±1. The two conics are distinct and each misses just its infinity point. Their row triples are all cross-row (no three distinct points on one conic). Theorem 1 and its singleton deletion estimate give equality up to O(p^(7/4)), since each row contributes same-sign pairs (p-1)²/4. The prior explicit upper bound Ψ(2p)≤p(p-1)/2 (or (p-1)²/2 for p≡3 mod 4, p≥7) therefore has an asymptotically unavoidable leading constant for this entire construction class, not merely for random orientation choices. Theorem 2 rules out improving it by changing o(p) points in **both** rows, even allowing arbitrary nearly conic shapes. It does not impose a leading constant for one conic row and an unrestricted other row.

## Reproducibility and next step

The standard-library diagnostic [conic_kernel_agent52.py](../sims/conic_kernel_agent52.py) tests the literal chord intersection formula, root-divisor exception counts and all row correlations on 144 distinct random projective conic pairs over twelve odd prime fields. Local run PASS. The code is a diagnostic only; the uniform asymptotic proof is analytic and uses the classical Weil bound, not a computational extrapolation. Compare the earlier one-color conic stability proof and moving-pencil reduction for the unrestricted near-four-net frontier. Independent review and scoped novelty assessment pending.
