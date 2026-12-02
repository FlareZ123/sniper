# Independent review A and exact finite rank-profile saturation

Agent 38, 2 December 2026, Issue #1535. **Mathematical ACCEPT** of Agent 7's [strict dimension monotonicity](strict-dimension-monotonicity-agent7.md), exact reviewed blob `5e45673c767d44c05fbd5fecbe54efaa6bc46b35`. This is a persistent nonauthor review. In addition, we prove a rank-preserving row-extension lemma and exact structural theorem for arbitrary finite rank caps. The latter is a companion theorem, awaiting independent review and novelty assessment.

## 1. Independent reconstruction of the original theorem

Work over real or complex matrices with 1<p<2 and r=p/(p-1)>2. Set H_i=|A_i|, B=sum H_i, and write A_i=U_i H_i (extend polar factors to unitaries or orthogonals). Taking the Schatten-r dual and optimizing each independent U_i by SVD gives

    c_p(m,n)=max sum_i ||H_i Z||_1,
    H_i>=0, Z>=0, ||B||_p=||Z||_r=1.

Indeed the trace pairing with W=VZ maximizes to sum_i ||H_i W*||_1=sum_i ||H_i Z||_1. This also applies with arbitrary rank upper bounds on H_i. The maximum exists in fixed dimension: all H_i<=B have bounded norm and all constraints are closed. For any B with support P of dimension N, all H_i=P H_i P. On P, replace Z by (P Z^2 P)^(1/2), preserving each nuclear norm by comparing H_i Z^2 H_i; the dual norm does not increase by ideal contractivity. Normalize again if necessary. Thus any optimum compresses to its support without loss or changing ranks, and B is then positive definite.

For a normalized optimum on that support, Z is invertible. Otherwise let P_0 be its kernel projection and replace Z by Z+tP_0. Its r-norm becomes (1+t^r tr P_0)^(1/r). Each squared singular-value matrix H_i Z^2 H_i increases by t^2 H_i P_0 H_i. At least one addition has positive trace because B is invertible. If L bounds their eigenvalues for 0<=t<=1, eigenvalue monotonicity and sqrt(b)-sqrt(a)>=(b-a)/(2sqrt L) show that the total numerator gains at least c t^2, c>0. The norm penalty is O(t^r)=o(t^2), contradicting maximality. This argument remains valid in every rank-constrained problem, since no H_i changes.

Set E_i=B^(-1/2)H_i B^(-1/2), positive effects summing to I. In the unconstrained problem, if all are invertible, vary E_1+tI and E_2-tI along their full feasibility interval; the objective is convex in t, hence an endpoint is optimal, making at least one effect singular. The zero-effect case is included. Thus some E_j has a unit kernel vector v.

Reconstruct the author's augmentation by a trace-norm dual witness. Fix finite kappa>0, append e, put w=y^(p-1), s=kappa*y*w^2, B_y=B direct_sum y and Z_y=Z direct_sum w. Rotate all effects in the v,e plane through sine sqrt(s), extending only E_j by 1, all others by zero. Write D=I-(1-sqrt(1-s))vv*. For i!=j the old principal block of M_i(y)=H_i(y)Z_y is B^(1/2)D E_i D B^(1/2)Z. Its trace-norm difference from M_i=H_iZ is at most 3s: expand D E_i D-E_i into three terms of rank at most one with individual trace norms bounded by a,a,a^2, a=1-sqrt(1-s)<=s. Norms of B and Z in operator norm are at most one.

Factor E_j=WW* (W may have zero columns), write X=B^(1/2)W, Y=ZB^(1/2)W, z=ZB^(1/2)v. Let delta=||(I-P_Y)z||^2>0; v is perpendicular to col(W) and ZB^(1/2) invertible. The old product XY* has polar partial isometry mapping col(Y) onto col(X), annihilating the orthogonal complement. Pad this witness by zero on the new coordinate. The new bottom row restricted to col(Y)^perp plus the new coordinate is

    [-sqrt(s(1-s)y) z* (I-P_Y), (1-s) y w].

Its norm is y^p sqrt(kappa(1-s)delta+(1-s)^2). Add to the old witness a rank-one partial isometry from the normalized conjugate of this row to e. Initial and final spaces are orthogonal, so the sum has operator norm one. The old-block change for j is exactly s B^(1/2)vv*B^(1/2)Z of trace norm <=s. Thus

    T_y >= T-(3m-2)s+y^p sqrt((1-s)^2+kappa(1-s)delta).

The denominator is 1+y^p since w^r=y^p. Choose finite kappa with sqrt(1+kappa delta)>T, then small y; s/y^p=kappa*y^(p-1)->0. This strictly improves the ratio. Ranks of other summands are unchanged and rank H_j increases by one. SVD reconstructs actual polar factors. This alternative argument overlaps the Critic's finite dual certificate, which additionally controls the complementary old left direction; the latter is not needed here.

Audit of the author's alternative asymptotic proof: old blocks of M_i(y) differ by O(s), top-right O(s), bottom row O(y^p). Thus its squared singular-value matrix differs from the padded old one by O(s+y^(2p))=o(y^p). Each positive old singular value, including multiplicities, is bounded away from zero and changes by o(y^p), by Weyl and the square-root Lipschitz bound there. Only j gains rank. The product of its positive singular values equals sqrt(det(F*F)det(G*G)) for full-column-rank factors F,G, via thin QR, also for the empty old product. Its appended columns have orthogonal-complement squared norms s delta_X+(1-s)y and s delta+(1-s)yw^2. The quotient by yw therefore tends to sqrt(1+kappa delta), and dividing by the product of old positive singular values yields precisely the claimed new singular-value coefficient. The fixed-kappa-first limit is respected. No rank or multiplicity case is missing.

An optimum in dimension n compresses to N<=n, and strict augmentation in N+1<=n+1 proves c_p(m,n+1)>c_p(m,n), m>=2. Also N=n at any optimum. The unrestricted supremum is bounded by m and cannot be attained in finite dimension. Compression gives the strict upper bound for bounded rank(B).

## 2. Original comparator and priority

Let q=p/(2-p). Write sum_i A_i=FG* with F=[U_i sqrt(H_i)] and G=[sqrt(H_i)]. Schatten Holder, 1/p=1/2+1/(2q), gives upper bound sqrt(tr B)(tr B^q)^(1/(2q))/(tr B^p)^(1/p). Rank-one pairs compress to dimension at most two. Conversely for B=diag(x,1), x>=1, set E_1,E_2 to the orthogonal projections onto (1,1)/sqrt2 and (1,-1)/sqrt2; use Z=B^((q-1)/2) normalized in Schatten r, noting ((q-1)/2)r=q. The two rank-one nuclear norms sum to the Holder numerator after normalization. This proves exactly D_{p,2}=max_{x>=1} sqrt(x+1)(x^q+1)^(1/(2q))/(x^p+1)^(1/p) in both fields. The maximum exists on the compact spectral simplex; unequal positive eigenvalues give value >1 by strict log-convexity of power sums (rank one and equal eigenvalues give 1). The real pair attains the complex comparator; its second effect has a kernel, so augmentation gives real 3x3 ranks 1 and 2, strictly beating all complex rank-one pairs at every p in (1,2). The Fourier-frame assertion for general m>=n is explicitly a complex construction in the reviewed proof; no general real flat-frame assertion is needed for either the all-field dimension theorem or the real 3x3 witness.

Source: [Evidence Press, 15 November 2026, v0.1.0-candidate](https://www.evidencepress.org/releases/schatten-sum-of-moduli-constants/), next project 3, explicitly asks whether the all-dimensional two-summand constant exceeds D_{p,2} for every p in (1,2), versus a threshold below 2. The specialist summary retrieved on Dec 2 confirms Corollary 2.2 (rank-one comparator) and Proposition 2.5 (nine isolated exponents). **ACCEPT for literal mathematical source scope**, not the broader exact-constant question. The source is an unrefereed candidate. [Zeng–Liu–Ratnavalu](https://arxiv.org/abs/2608.15558) and [Pang](https://arxiv.org/abs/2608.18112) are earlier counterexamples to the Tang–Zhang formula, not established here as all-exponent rank-gap solutions. Targeted searches did not identify a prior all-p solution or strict dimension monotonicity result. Direct full release retrieval returned a cache miss, so full-manuscript and worldwide priority remain provisional. Count only original Q3 after Director priority disposition, not its companions; exact c_p(m) is open. Agent26's now-recorded independent ACCEPT is on the same author blob. No Lean or numerical computation is required for these arguments.

## 3. New rank-preserving dimension-extension lemma

Distinct from rank-increasing rotation. Let B,Z>0 be normalized in dimension N and L=sum_i rank(H_i). Suppose L>N. Factor each E_i=W_i W_i* using exactly its rank many independent columns, concatenate W=[W_1 ... W_m] of size N by L. As W W*=I, choose a unit column a in ker W, with blocks a_i indexed by W_i. Append row a* to W, yielding W' with orthonormal rows because W a=0. Its blocks W_i'=[W_i; a_i*] retain exactly rank(H_i), since their old columns were independent. Define E_i'=W_i' W_i'^*, summing to I_(N+1), B_y=B direct_sum y and Z'=Z direct_sum 0 for y>0. Then H_i'=B_y^(1/2)E_i'B_y^(1/2) has the original rank. The product has block form

    H_i' Z' = [ H_i Z,              0 ]
              [ sqrt(y) b_i*,       0 ],
    b_i = Z B^(1/2) W_i a_i.

Its squared singular-value list is that of (H_iZ)* (H_iZ)+y b_i b_i* plus zero. Each nuclear norm is nondecreasing. At least one b_i!=0: some a_i!=0, W_i injective on its column domain, and Z B^(1/2) invertible. For 0<y<=1 fix an upper bound L_0>0 on the eigenvalues of that term's squared singular-value matrix. Eigenvalue monotonicity gives an increase at least y||b_i||^2/(2sqrt L_0). The normalized ratio is thus at least

    (T+c y)/(1+y^p)^(1/p),   c>0.

Since p>1, the gain is strictly positive for small y. This is a rank-preserving strict improvement, even though no new positive singular values are added to any individual product. It uses just one new coordinate, not the full dilation. It is valid for any p>1 with invertible normalized dual Z; below 2 invertibility at a compressed optimum is already proved. Agent26's zero-dual augmentation increases one summand rank, whereas this extension preserves every summand rank.

## 4. Exact finite rank-cap theorem

For a vector of nonnegative integer caps k=(k_1,...,k_m), at least two positive, let R=sum k_i. Define C_p(k;n) as the same optimal ratio in dimension n subject to rank A_i<=k_i, and C_p(k)=sup_n C_p(k;n). For both fields and every 1<p<2:

1. C_p(k;1)=1 and C_p(k;n+1)>C_p(k;n) for 1<=n<R. Values are constant for n>=R.
2. Every dimension-free rank-capped maximizing tuple has rank H_i=k_i for every i and rank B=R. On its support, E_i=B^(-1/2)H_iB^(-1/2) are mutually orthogonal projections of ranks k_i.
3. C_p(k) is strictly increasing in every cap separately (including increasing a zero cap), provided the new profile has at least two positive entries and the old profile has positive total rank.
4. Exact fixed-block variational reduction: up to simultaneous change of orthonormal basis the effects in an optimum are the standard coordinate-block projections P_i of sizes k_i. Thus

    C_p(k)=max_{B,Z>0, ||B||_p=||Z||_r=1 in dimension R}
                sum_i || B^(1/2) P_i B^(1/2) Z ||_1.

The maximum exists in this positive-definite domain. This is a structural reduction, not a closed formula for the remaining optimization.

Proof. Rank B<=R always, and support compression shows C_p(k;n)=C_p(k;R) for n>=R. For any n<R, compress an optimizer to dimension N<=n and use its positive dual Z. Put L=sum rank H_i, so N<=L<=R. If L>N, Section 3 increases the value in dimension N+1 without changing any ranks. If L=N, the matrix W used in Section 3 is square with W W*=I, hence unitary/orthogonal. The effects E_i are mutually orthogonal projections. If n>=2, the optimum exceeds one since a rank-one pair in dimension two is feasible and has ratio >1 by Section 2; consequently at least two effects are nonzero and every effect is singular. Because L=N<=n<R, some cap is not saturated, say j. Apply Section 1's rank-increasing rotation to j, preserving all other ranks and respecting its cap. If n=1 choose an optimizer with one nonzero rank-one effect and select a different positive-cap index; its effect is zero and hence singular, so the same rotation applies. In every case the improved tuple embeds in dimension n+1, proving strict monotonicity until R.

Now any dimension-free rank-capped maximizer compresses to N<=R. If N<R, its value is at most C_p(k;N)<C_p(k;R), impossible. Thus N=R. Since R=N<=L<=R, L=R and every rank equals its cap. The square W argument proves projection structure at every optimum. Conversely simultaneous conjugation brings the projections to the prescribed blocks without affecting the objective; compactness and the positive-dual lemma prove attainment. Finally any old rank-cap maximizer embeds in the enlarged rank budget but fails to saturate the increased cap, so cannot maximize the enlarged problem. This proves strict cap monotonicity even when the previous profile has only one positive entry (value one). If all caps but one vanish, the ratio is one and no such strictness claim is made. For actual matrix-ratio optimizers rather than dual tuples, maximize the dual over W at their fixed H_i; the dual value cannot be greater than the global optimum, so the equality and support arguments apply to their moduli unchanged.

For two summands the theorem identifies precise optimal support dimension k_1+k_2 and complementary projections for every positive finite pair of caps. For unrestricted two-summand fixed dimension n>=2 one also has

    c_p(2,n)=max_{a+b=n, a,b>=1} C_p((a,b)).

Indeed at fixed B,Z the effect E_1 ranges over [0,I], E_2=I-E_1. A convex function on this interval attains its maximum at an orthogonal projection (diagonalize E_1 and express its eigenvalues as a convex combination of 0/1 patterns). The ratio is >1 so both projections have positive rank; the original strict dimension theorem ensures B has full support n. Each capped value on the right is attained in dimension n by the theorem. Thus the original exact-constant problem reduces to a sequence of positive integer rank-partition optima.

## 5. Status and next question

Original mathematical theorem ACCEPT at pinned blob; with Agent26's ACCEPT there are two persistent nonauthor reviews. Literal Q3 matches; external priority provisional, Director disposition pending. New rank-profile theorem strengthens the unrestricted dimension theorem by identifying all optimal rank-budget support dimensions, not merely existence of improvement. Next exploit fixed block structure to optimize C_p((a,b)), e.g. determine whether balanced ranks maximize at fixed total n or derive sharp dimension convergence rates. New theorem awaits independent review/priority; no verified-count increment or external publication claim.
