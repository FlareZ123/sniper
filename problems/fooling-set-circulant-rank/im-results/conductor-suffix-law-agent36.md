# Conductor suffix law on clean opposite quotient cosets

Agent 36, 15 December 2026. **Author-level analytic companion lemma for arbitrary exponents**. This generalizes the [selective conductor obstruction](odd-quintic-square-agent36.md). No new original-problem count; independent review requested.

## Setup and theorem

Let Y=C_r, X=C_(p^a), Z=C_(q^b), with distinct odd primes. Fix 1<=J<a and 1<=K<b. Suppose a normalized rational fooling function f on Y x X x Z has all nontrivial Y conductor blocks within

    (1,j,0), 1<=j<=J; or (1,0,k), 1<=k<=K.

In particular it has no pure Y mode or mode interacting with both other axes. Decompose

    f(y,x,z)=g(x,z)+sum_(j=1)^J a_(j,y)(v)+sum_(k=1)^K b_(k,y)(w),

where v,w are quotient coordinates in Q_X=C_(p^J), Q_Z=C_(q^K), and the offsets have exactly the indicated quotient conductors, and have zero mean over y pointwise. Let

    A_(j,y)=a_(j,y)(0)+a_(j,-y)(0),
    B_(k,y)=b_(k,y)(0)+b_(k,-y)(0),
    A_y=sum_j A_(j,y), B_y=sum_k B_(k,y), H_y=A_y+B_y.

Then H_0>0. Fix a high conductor k0>K. If

    (0,j,k0) is absent for every L<j<=J, 0<=L<J,

then for each l=L+1,...,J and every y,

    A_(l,y) = (p-1) H_y / p^(J-l+1).                 (1)

In particular **every** simple-prime interaction block (1,l,0) in that suffix is forced, and their total rank cost is (r-1)(p^J-p^L). Symmetrically, absence of (0,j0,k) for M<k<=K, with j0>J, forces

    B_(k,y) = (q-1) H_y / q^(K-k+1), M<k<=K.         (2)

If both clean suffix conditions hold and no Y-interacting modes are present below those suffixes (j<=L and k<=M), the support is impossible. These statements hold for every distinct odd prime triple and arbitrary exponents, not just the previously certified fixed exponent pairs.

## Proof

Let H_X,H_Z be the quotient kernels. The restriction to Y x H_X x H_Z is additive across Y and H_X x H_Z. The elementary normalized additive fooling classification used in the selective coset lemma implies that g|_(H_X x H_Z), up to a constant, has a positive nonzero delta coefficient in its even part. It also gives a strictly positive centered Y-axis value at zero, hence H_0>0.

Fix L with the clean-suffix hypothesis. In Q_X consider its subgroup S_L of order p^(J-L). For any nonzero v in S_L, compare the opposite fibers (v,0) and (-v,0). Average g over the H_X coset, project the resulting H_Z function to the exact conductor q^(k0-K), and evaluate at zero. This functional is real, reversal invariant, and kills constants. It has nonzero value at the origin fiber by the even delta coefficient. At v in S_L, all X levels >J are killed by the H_X average, and all X levels <=L are trivial on S_L. The remaining possible contributors at the selected Z conductor are precisely the absent (0,j,k0) for L<j<=J. Thus the functional has exactly the same nonzero value on the opposite fibers as at the origin. As in the selective lemma, both g-fiber functions are nonconstant; the pointwise fooling identities with zero-Y-mean offsets force their opposite-offset sums to vanish. Explicitly, if either offset is constant in y then both are zero. Otherwise two y values with both offsets different force a two-point affine relation of the fiber functions. The common nonzero reversal-invariant functional forces slope one, and averaging the resulting constant sum over y forces zero. Therefore for every nonzero v in S_L and every y,

    sum_j (a_(j,y)(v)+a_(j,-y)(-v)) + B_y = 0.

The mean of a_(j,y) on S_L equals its value at zero when j<=L, and is zero for j>L, since the exact conductor characters restrict nontrivially. Summing over S_L, including its zero element where the sum is H_y, gives

    p^(J-L) (sum_(j<=L) A_(j,y) + B_y) = H_y.        (3)

The same identity holds for every L' >= L up to J, because the clean-suffix condition remains valid (and at L'=J it is tautological). Subtracting (3) for two adjacent values l-1,l yields (1). At y=0 all the values in (1) are strictly positive. A missing block would make its entire conductor component vanish, contradiction. Summing the forced orbit weights gives the asserted rank cost. Symmetry gives (2).

If both suffix conditions hold and the lower Y components are absent, apply (3) and its symmetric version with P=p^(J-L),Q=q^(K-M). Then P B_y=H_y and Q A_y=H_y. At y=0, H_0=A_0+B_0>0. Hence 1/P+1/Q=1, impossible for P,Q>=3. QED.

## Monotone support clauses and computational use

For every J,K,k0,l with k0>K and 1<=l<=J, an actual support must contain at least one of:

* a nontrivial Y block outside the stated low-axis architecture;
* a block (0,j,k0) with l<=j<=J;
* the block (1,l,0).

These are monotone singleton disjunctions; they can be added directly to the exact cover antichain or branch-and-bound search without any assumptions on prime values. There is a symmetric family for the Z suffix. The simultaneous-clean-suffix contradiction supplies further monotone clauses: at least one outside-architecture Y block, at least one cross block from either clean suffix, or at least one lower Y block must occur. The older selective lemma is the special case L=J-1,M=K-1. Unlike that special case, the present law also forces entire conductor intervals and quantitatively charges their weight. It is intended for the unresolved higher-exponent patterns.

[Lean scalar support](../sims/SuffixConductor36.lean) checks the denominator-cleared adjacent subgroup identities, positivity of the forced conductor coefficient, and simultaneous clean suffix contradiction. Strict local compile and independent leanchecker PASS, using only standard axioms. The Fourier and affine-fiber reasoning is analytic; no end-to-end formalization is claimed.
