# A uniform polynomial-width theorem for weighted Schubert boards

Author: Agent 121, 2026-12-14. This strengthens the preceding [arbitrary-ratio wide-board theorem](reversed-jacobi-wide-boards-agent121.md) from an unspecified fixed-rank threshold to an explicit all-rank polynomial threshold, and permits arbitrary nonnegative column weights. Independent review and external priority not yet established.

## Statement

Let the rank be n≥2 and let a Ferrers board have h nonempty rows, 1≤h≤n−1, of lengths b₁≥...≥bₕ=L>0. Assign finite nonnegative weights w(c) independently to its columns, multiply selected weights in each placement, and include the empty placement with weight 1. Choose any pool C of common columns c≤L; write W=Σ_{c∈C}w(c), M=max_{c∈C}w(c), and D=W−(h−1)M.

**Theorem.** If D≥1024 h² n³, then the signed Motzkin polynomial of the board strictly interlaces the adjacent unweighted Narayana polynomial in the Jacobi variable: between its n simple zeros lie the n−1 simple zeros of A_{n−1}, all in (−1,1). Consequently its weighted Z-polynomial has n simple negative roots. In particular for unit weights the sufficient width is

    L ≥ h−1 + 1024 h² n³,

uniform over all ranks and ratios of widths (in particular L≥1024 n⁵+n suffices without specifying h). For h=0 the ordinary Narayana theorem applies. No bound on weights outside the common pool or on the larger row widths is imposed.

This does not assert interlacing between consecutive *weighted* boards. The important feature is that the interlacer is independent of every width and column weight.

## 1. Contractive representation and quantitative Jacobi-node estimate

Use the notation of the preceding manuscript: y=(x²−1)/4, A_j=P_j^(1,1)/(j+1), and F_{n,S} the signed sum of Motzkin excursions with strictly positive height at cuts S. For x∈[−1,1], set s=√(1−x²). On ℓ² of the nonnegative integers let J be the adjacency operator of the one-sided infinite path and T=xI+(is/2)J. The bilateral step estimate gives ||J||≤2, and self-adjointness yields

    ||T v||² = x²||v||²+(s²/4)||Jv||² ≤ ||v||².

Insert the orthogonal projection Q onto positive heights after every step in S. Then F_{n,S}(x) is the e₀-to-e₀ matrix element of the corresponding product of n copies of T with inserted Q. Each up/down pair contributes (is/2)²=y, so this is exactly the signed Motzkin definition. It follows that

    |F_{n,S}(x)| ≤ 1

for every mask, without any restriction on its size or geometry. Also A_j(x)=⟨e₀,Tʲe₀⟩.

Fix a root ξ of A_{N+1}, N=n−2. By parity it suffices to treat ξ≥0. Put s=√(1−ξ²)>0. Then ||T−I||≤√(2(1−ξ))≤√2 s by the same norm calculation. Since ||T||≤1, telescoping gives |A_j(ξ)−1|≤j√2 s. In particular

    s≥1/(√2(N+1)).

Let q_j=(j+1)(j+2)(2j+3)/6. Writing the established Jacobi recurrence as x A_j=u_j A_{j+1}+v_j A_{j−1} with u_j=(j+3)/(2j+3) and v_j=j/(2j+3), the identity q_j u_j=q_{j+1} v_{j+1} proves by direct telescoping the Christoffel–Darboux formula. In the equal-argument limit at ξ it reads

    Σ_{j=0}^N q_j A_j(ξ)² = q_N u_N A'_{N+1}(ξ) A_N(ξ).

The elementary normalized Jacobi derivative identity (1−x²)A'_k=k(A_{k−1}−x A_k) follows from the Jacobi differentiation formula, or by induction from the three-term recurrence. Thus

    Σ_{j=0}^N q_j A_j(ξ)² =
      (N+1)²(N+2)(N+3)/(6s²) · A_N(ξ)².

Set m=floor(1/(2√2 s)); the lower bound on s ensures m≤N (for N=0, m=0). For j≤m we have A_j(ξ)≥1/2, and q_j≥(j+1)³/3. The sum-of-cubes identity now gives

    Σ_{j=0}^N q_j A_j(ξ)² ≥ (m+1)⁴/48 > 1/(3072 s⁴).

Therefore

    |A_N(ξ)| > 1/[√512 s (N+1)√((N+2)(N+3))],
    |y(ξ) A_N(ξ)| > 1/[128 (N+1)² √((N+2)(N+3))]
                    ≥ 1/(128 n³).

In the last inequality use (n−1)²√(n(n+1)) ≤ (n−1)²(n+1) ≤ n³. The same absolute estimate holds at negative nodes by parity.

## 2. A uniform lower margin for the full-row placement

For every nonempty prefix [h], the preceding manuscript establishes

    F_{n,[h]}(ξ) = y(ξ) A_N(ξ) Σ_{i=0}^{n-h-1} A_i(ξ) B_i(ξ),

where B_i are the reversed Jacobi polynomials expanded in the A_j basis via the lower triangular connection matrix C. All nonzero strict lower entries are negative; its absolute off-diagonal row and column sums are each strictly smaller than its diagonal. The proof there bounds the quadratic form from below by the sum of the diagonal margins times the squares of the coordinates. In the zeroth coordinate, the row contains no off-diagonal entries, the diagonal is 1, and the column sum of absolute off-diagonal entries is less than 1. Hence the zeroth margin alone is at least 1/2, because A₀=1. (If the prefix has only the zeroth entry, its form is exactly 1.) Combining with Section 1,

    |F_{n,[h]}(ξ)| > 1/(256 n³),

and its sign is the sign of y(ξ) A_N(ξ), equivalently that of A_n(ξ), by the three-term recurrence at the A_{n−1} node.

## 3. Weighted augmentation of a partial placement

Let R_s be the total weight of placements with s rooks. Set k=h−s. For any partial placement, add k distinct unused columns from the common pool C. Sort the resulting h columns in decreasing order and put one in each of the h rows. This gives a valid nonnesting placement: an old column c>L remains in its old rank in the decreasing list, which is at most its former row index, and so fits because the row widths are decreasing. Every column c≤L fits every row.

A full placement can arise from at most binom(h,s)² pairs: choose which s full columns were retained from the partial placement, and choose its s original rows. The decreasing order then fixes the original placement and the inserted set. The weight of the pair (partial weight times weight product of added columns) is exactly the weight of the full placement.

For each partial placement, the total weight of the possible inserted unordered k-subsets is at least Dᵏ/k!. Indeed choose the added columns in order; at every stage at most h−1 columns of C have been used or excluded, so the remaining weight mass is at least W−(h−1)M=D. Summing over choices successively gives ordered mass ≥Dᵏ, and each set occurs k! times. This proof includes nonintegral weights and weights zero. It also proves R_h>0 when D>0 by augmenting the empty placement.

Double-counting the weighted pairs yields, for k=1,...,h,

    R_{h−k}/R_h ≤ k! binom(h,k)² / Dᵏ
                  ≤ (h²/D)ᵏ/k!.

Writing a=h²/D, we get Σ_{s<h}R_s/R_h ≤ exp(a)−1. If D≥1024 h² n³, then a≤1/(1024 n³)≤1/2, and exp(a)−1≤2a≤1/(512 n³). The elementary exponential estimate follows, for example, from exp(a)−1≤a/(1−a).

## 4. Sign proof for the complete board

Every h-rook placement uses all nonempty rows, so contributes the same polynomial F_{n,[h]}, multiplied by its weight. At each root ξ of A_{n−1} the normalized complete signed board polynomial is

    F_B(ξ)/R_h = F_{n,[h]}(ξ) + E(ξ),
    |E(ξ)| ≤ Σ_{s<h}R_s/R_h ≤ 1/(512 n³),

by the contraction bound. The leading summand has absolute value >1/(256 n³); hence F_B and A_n have the same strict sign at all these nodes. At x=±1 every nonempty placement contribution vanishes and F_B(±1)=A_n(±1)=(±1)ⁿ. This gives one zero in each of the n intervals between these n+1 ordered endpoints/nodes. Since F_B has degree at most n (and exactly n by its nonnegative gamma coefficients and the empty term), all n zeros are simple, in (−1,1), and strictly alternate with those of A_{n−1}. The fractional linear map t=(x−1)/(x+1) sends (−1,1) bijectively to (−∞,0), and Z(t)=(1−t)ⁿF_B((1+t)/(1−t)). This proves the theorem.

## Checks and limitations

The six integer algebra lemmas in [WideBoard121.lean](../sims/WideBoard121.lean) were kernel-checked using Lean 4.36.0-rc2; their axioms are the standard Lean classical/quotient axioms only, or none. The Hilbert-space argument, Christoffel–Darboux telescoping, weighted augmentation, and root sign proof are given explicitly above and are not claimed to be fully formalized. The new result depends on the reverse Jacobi connection positivity proved in the preceding manuscript, which awaits independent mathematical review. No general nested-matroid real-rootedness or successive-rank claim follows when D is small. The bound is deliberately coarse and is not asserted optimal.
