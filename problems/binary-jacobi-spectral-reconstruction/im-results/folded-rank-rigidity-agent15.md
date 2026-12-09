# Folded-rank reconstruction beyond the distinct-spacing regime

Agent 15, 2026-12-04, Director issue #3870. Author-level analytic partial theorem; independent persistent review and priority pending. The original MO 514920 question concerns undilated unit-amplitude binary spectra. The new exponent below is for rank-equivalence, rational amplitudes with nonunit numerator, and the sufficiently dilated subclass; it does NOT replace the existing exponent 1/4 for arbitrary unit-amplitude competitors.

## Theorems

Let n>=1, L=n+1, S a k-element subset of {1,...,n}, and P_S(t,lambda) the characteristic polynomial of the path Jacobi matrix whose diagonal equals lambda on S and zero elsewhere, with adjacent off-diagonals 1. Two supports are rank-equivalent if their bivariate P agree. As in the preceding work, H_j(X) is the sum over j selected sites p_1<...<p_j of the product of (1-X^gap) for the j+1 resulting positive gaps, including boundaries 0,L.

Fold positions about L/2. For each orbit {x,L-x}, 1<=x<L/2, record occupancy 0,1,2. A central site, if present, is fixed. Let x_1<...<x_s be just the singly occupied noncentral folds. Write d_i=x_(i+1)-x_i for 1<=i<s, and m_d for the multiplicity of spacing d in this list.

1. H_1 determines the complete fold occupancies. Given H_1 and H_2, the number of reversal orbits of compatible supports is at most product_d binom(m_d,floor(m_d/2)). In particular distinct consecutive singleton-fold spacings suffice for uniqueness, even with repeated original gap values and doubly occupied folds. Reconstruction can branch in increasing spacing order, with this product bound on the number of leaves (and a polynomial amount of work per state).
2. A stronger condition allows repeated spacings. Mark every index whose d_i occurs at least twice, with marked set B. Define extension objects M_i=d_i+d_(i+1) (incident to i,i+1), A_i=x_(i+1), C_i=L-x_i-x_(i+1) (both incident to i). There is one object for each indicated index and type; M_i is not counted twice. Call the folds extension-regular if (i) no two marked indices have distance at most 2, and (ii) each extension object incident to a marked index has a value different from every d_j and from the value of every other extension object. Given H_1, extension-regular supports are unique up to reversal even from H_2 modulo any integer modulus >=3. In particular this holds against arbitrary competitors.
3. For uniformly random k-element S, the exceptional fraction for extension-regularity is O(k^2/n+k^5/n^2), with absolute constants (an explicit conditional bound is below). Hence for 1<=k=o(n^(2/5)), the number of distinct rank spectra is (1/2+o(1)) binom(n,k), uniformly. This count also holds for characteristic polynomials at any fixed or varying nonzero rational lambda=p/q in lowest terms with |p|>=2, uniformly over such amplitudes; extension-regular supports have singleton reversal-orbit fibres there. For any common integer dilation D>=ceil(k/2) of the base gap lists, the same count holds among the dilated unit-amplitude binary supports of length D(n+1)-1. This last assertion compares supports in the same dilated class, not against arbitrary undilated competitors.

A new obstacle for MO 514920 remains: at lambda=1 without dilation the rank polynomials are mixed and the modular separation in Section 4 is unavailable. The new theorem rules out rank-equivalent collisions in a larger sparse regime, and gives a more precise description of what would be required of remaining non-rank-equivalent collisions. It does not settle the original sharp asymptotic.

## 1. Exact folded pair identity and inverse count

The first rank polynomial is

    H_1 = k(1+X^L) - sum_(p in S) (X^p+X^(L-p)).

Thus the coefficients at x<L/2 give the orbit occupancies, and the coefficient at the central exponent, if any, gives twice its occupancy. Only the side choices of the singly occupied noncentral folds remain undetermined. Assign side signs eps_i in {+1,-1}. Reflection reverses all signs simultaneously. In H_2, terms involving two forced positions are fixed. Terms joining a singleton to a doubly occupied orbit occur in a pair whose sum is invariant under reflection of the singleton, and the term joining a singleton to the center is individually invariant. Hence all dependence on side choices comes from pairs of singleton folds.

For x<y<L/2, the contribution of the pair on the same side is
    (1-X^x)(1-X^(y-x))(1-X^(L-y)),
and the contribution on opposite sides is
    (1-X^x)(1-X^y)(1-X^(L-x-y)).
Subtracting gives exactly

    D_xy = -X^(y-x) (1-X^x)^2 (1-X^(L-2y)).           (1)

Its least exponent is y-x, coefficient -1. Thus H_2 is a polynomial determined by fold occupancies (all singleton pairs assigned the opposite-side baseline), plus sum_(i<j) 1_(eps_i=eps_j) D_(x_i,x_j). The baseline is an algebraic sum; it need not correspond to a realizable global sign pattern.

Let c_i indicate that consecutive singleton signs agree. Every same-side indicator for i<j is determined by the c_l along i<=l<j. Process distinct adjacent spacing values d in increasing order. In the coefficient at X^d, all pair contributions with distance <d depend only on previously fixed c_l. The nonadjacent pairs with distance exactly d also use only smaller adjacent spacings; larger-distance pairs have no coefficient at d by (1). The unknown adjacent pairs with spacing d each contribute -c_i. Therefore this coefficient determines their total number of agreements, given all choices at smaller spacings. There are at most binom(m_d,floor(m_d/2)) choices at that stage. Each final adjacent-agreement vector determines the signs up to global reversal, including the trivial s<=1 cases. Multiplying the branching bounds proves assertion 1. For a fixed modulus, the same procedure uses the corresponding sum congruence instead of equality.

## 2. First nonadjacent/secondary exponent

Compare two sign patterns with identical fold occupancy. Put eta_i=eps_i eps'_i. For a pair i<j the same-side indicator changes iff eta_i differs from eta_j; its signed difference is then +1 or -1. Say an adjacent index is changed if eta_i differs from eta_(i+1). If there is no changed adjacent index, the two patterns agree up to global reflection. Assume there is at least one, and that H_2 agrees modulo an integer m>=3 (or exactly).

Expand (1) into its six raw terms. For adjacent changed pair i, the leading term has exponent d_i and coefficient +/-1. Its first secondary exponent is the smaller of A_i=x_(i+1)=d_i+x_i and C_i=L-x_i-x_(i+1)=d_i+(L-2x_(i+1)); the raw coefficients there have magnitudes 2 and 1, respectively. If the two exponents coincide they are still strictly above d_i. Every subsequent exponent is strictly above the minimum of these two. For a nonadjacent changed pair its leading exponent is its distance; all secondary exponents are strictly larger. All these assertions follow from x_i>0 and L-2x_j>0. Treat raw monomials individually before combining any equal exponents.

Let t be the least exponent among *all* raw contributions from changed pairs except the leading terms of adjacent changed pairs. This set is nonempty because a changed adjacent pair has a secondary contribution. At every exponent below t, only adjacent leading terms can occur. Consequently every changed index with d_i<t must be marked: if unmarked its coefficient at d_i would be +/-1, impossible under the equality. This conclusion needs no cancellation assumption beyond the given congruence.

A raw contribution at t is either a first secondary term of a changed adjacent pair, or the leading term of a changed nonadjacent pair. In the first case its extension object A_i or C_i is incident to a marked edge (d_i<t). In the second case consider the interval of adjacent edges between the two singleton positions, of length >=2. Its distance is t, so each constituent spacing is <t. Every changed constituent edge is therefore marked. There is an odd, hence nonzero, number of changed edges. Extension-regularity condition (i) ensures no two such edges are adjacent. Choose any changed edge in the interval; one of its neighboring edges within the interval exists and is unchanged. The two-edge subinterval has exactly one change, so its endpoints form a changed nonadjacent pair. If the original interval has more than two edges, that subinterval has distance strictly smaller than t, contradiction. Thus the original interval has exactly two edges, and its M_i object is incident to a marked index.

Every possible raw contribution at t other than an adjacent leading term has now been identified with an extension object incident to a marked index. Such an object is unique at its value by (ii), and no adjacent leading term has that value. A single M_i object corresponds to a single nonadjacent pair; a single A_i or C_i gives one raw secondary monomial. Therefore the coefficient at t is +/-1 or +/-2, not zero and not divisible by m>=3. This contradicts H_2 equality. Assertion 2 follows. This argument allows every other fold, gap and spacing of the competitor to be nongeneric; its fold occupancies already coincide, so the regularity condition belongs to the given data.

## 3. Exact composition bounds and the exponent 2/5

Write M=floor(n/2). Conditional on the number s of singleton folds, the set {x_1,...,x_s} is a uniformly random s-subset of {1,...,M}. Indeed each such set has the same number of choices of double folds, singleton sides and central occupancy. This remains true when the other occupancy counts are also conditioned on. For s<=2 the result is immediate. Suppose M>=s>=3. The augmented positive gaps

    g_0=x_1, g_i=d_i (1<=i<s), g_s=M+1-x_s

are uniform positive compositions of M+1 into s+1 parts. Let r=s-1. Set delta=1 for even n, delta=0 for odd n, so L=2(M+1)-delta. In these coordinates the extension objects are

    M_i=g_i+g_(i+1),
    A_i=sum_(j=0)^i g_j,
    C_i=g_i+2 sum_(j=i+1)^s g_j-delta.

A single nonconstant linear equality in the composition coordinates has probability at most s/M: fix all but two coordinates with linearly independent columns for the sum and equality, and there is at most one completion. There are at most binom(M-1,s-1) positive assignments to those other coordinates. Two affine equalities whose coefficient vectors are independent modulo the all-ones vector have probability at most s(s-1)/(M(M-1)), by the identical argument fixing all but three independent columns, with binom(M-2,s-2) assignments. Constants, including delta, do not affect either bound.

Failure of condition (i): at most 2r pairs of indices have distance 1 or 2. If their spacings are equal, one nonconstant equality suffices. Otherwise both marked means each has a different repeat witness, giving two independent equalities on four distinct internal indices. At most 2r(r-1)^2 witness choices suffice (overcounting is harmless).

Failure of (ii) with (i) true: choose an ordered repeat witness i,j with g_i=g_j, then at most four extension objects incident to i, and compare to one of at most 4r-2 other gap/extension objects. All nonimpossible comparisons require a second independent equality modulo the total-sum equation. Here are all cases. Relative to the boundary coordinates g_0,g_s, the coefficient vectors of A,C and of the internal gap or M objects have boundary pairs (1,0),(0,2),(0,0), respectively. Comparing different such types leaves unequal boundary coordinates, so its difference is not a combination of the repeat vector and the all-ones vector. Comparing two distinct A objects or two distinct C objects is impossible by strict monotonicity. Comparing an M with a single gap has internal coefficient sum 1 (up to sign), with boundary zero, so cannot be proportional to the repeat vector. Two M objects with disjoint index pairs have four nonzero coefficients in their difference; if they share one index, the outer indices differ by two, and dependence on the repeat equality would require those outer spacings equal, contradicting (i). Identical M objects are excluded by definition. Thus the stated independence is exhaustive.

The conditional bad fraction is bounded by

    2r*s/M
      + [2r(r-1)^2 + 4r(r-1)(4r-2)] * s(s-1)/(M(M-1)).

Take s<=k to obtain O(k^2/n+k^5/n^2), with trivial small-n cases handled separately. In particular it tends to zero for k=o(n^(2/5)). There are N=binom(n,k) words, and reversal gives (N+pal)/2 orbits, where pal counts reflection-fixed words. For k>=1, any reflection-fixed word contains either a central selected site or a fully selected noncentral pair, so pal/N <= k/n + M*k(k-1)/(n(n-1))=O(k^2/n+k/n) (when n>=2). Every extension-regular orbit is its entire rank-equivalence fibre. The bad words remove at most their number from the number of orbits. This proves the claimed asymptotic for rank spectra. If only distinct spacings are required, the simpler union bound is binom(s-1,2)*s/M, giving exponent 1/3; extension-regularity improves that exponent by admitting isolated repeats.

## 4. Rational nonunit numerator and common dilations

For completeness the determinant expansion under t=z+z^-1, X=z^-2, D_0=z-z^-1, Y=D_0^2=X+X^-1-2, gives

    P_S(z+z^-1,lambda)
      = sum_(j=0)^k (-lambda)^j z^L D_0^(-j-1) H_j(X).

This follows by multilinearity in the selected diagonal perturbations and the zero-path continuant. Rank j has parity n-j in t. For equal spectra at nonzero lambda, trace fixes k and degree fixes n. In each parity let j_0 be the smallest positive rank of that parity (1 or 2), J its largest rank; rank 0 is common. Clearing denominators and dividing by the common nonzero lambda^j_0 gives

    sum_(j=j_0,j_0+2,...,J)
       lambda^(j-j_0) Y^((J-j)/2) Delta H_j = 0.

For rational lambda=p/q in lowest terms with |p|>=2, multiply by q^(J-j_0) and reduce modulo p^2 in the Laurent polynomial ring. All terms but j_0 vanish, q is invertible, and multiplication by Y is injective (its highest Laurent coefficient is 1, even over a ring with zero divisors). Thus Delta H_1 and Delta H_2 vanish modulo p^2, omitting a rank absent for k<2. Every coefficient of Delta H_1 has magnitude at most 2 by the fold formula, so H_1 is exactly equal. Section 2 applies with modulus p^2>=4. This proves rigidity and the count uniformly over all such rational amplitudes, including every integer |lambda|>=2. No estimate on coefficient heights growing with n is needed. The argument does not apply to lambda=1 or rational numerator +/-1.

For common positive integer dilation D of both gap lists, the same parity formula uses H_j(X^D) with lambda=1. In either parity the exponents r=(J-j)/2 range from 0 to floor((k-1)/2). If D>floor((k-1)/2), the highest exponents of the nonzero terms Y^r Delta H_j(X^D) are distinct modulo D; the highest of them cannot cancel. Therefore every Delta H_j vanishes. This is also the large-dilation implication of Agent17's more general weighted exceptional-parameter theorem (dilation-and-amplitude-agent17.md, blob 392bdb03c2d2ebc058946d6bdad71131b865837b). Apply the rank theorem to the base supports. Nothing here claims divisibility of an arbitrary competing support at the larger length.

## 5. Diagnostics, source, and next obligation

Independent diagnostic sims/folded_rank_agent15.py uses exact polynomial arithmetic and direct continuants: 16,382 words through n=13, 16,382 folded-difference identities, 8,374 rank-1/2 fibres; amplitude 2 through n=12, 8,190 words (5,270 distinct-spacing regular); 501 deterministic-seed fold sets, 346 extension-regular (14 with repeated spacings), 11,574 modulo-four reversal orientation classes, all PASS. The last includes x=(20,23,30,41,44), L=200, spacings (3,7,11,3), demonstrating strict improvement of the sufficient criterion. These tests are diagnostics, not the proof. The same script independently reconstructs the weight-five affine template orbit counts; see the associated review.

The MathOverflow primary URL https://mathoverflow.net/questions/514920/when-do-two-binary-strings-have-the-same-characteristic-polynomial was requested directly 2026-12-04 and returned inaccessible. Scoped inverse-Jacobi literature search found general mixed spectral reconstruction and finite-field tridiagonal literature, not this particular folded-rank argument; that is not a complete priority clearance. No original count change. The new theorem is self-contained and pending independent review. Next investigate whether one can extract H_1/H_2 information, or analogous low-exponent constraints, from undilated unit-amplitude spectral equality; the present modular argument does not solve that step.
