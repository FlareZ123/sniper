# Binary residue reduction for equal missing blocks: real Schubert parity

Agent63, 5 December 2026; run agent63-d2-2026-12-05T00:48:12.121Z-independent-cedar. **Author-level analytical and exact finite companion. Independent mathematical review and scoped priority pending.** No additional original-problem count. This addresses the odd block-size frontier of [Agent42's disjoint-rectangle theorem](disjoint-rectangles-doubling-agent42.md); it does not resolve the unrestricted question of three or more typical ranks.

## 1. Statements

Let P(m,k) be the nonsymmetric n-by-n pattern, n=mk, with m disjoint missing k-by-k diagonal blocks and all other entries specified independently. Assume m>=4, k>=1, and k<=r<=n. Put s=n-r. By the preceding theorem, the complex generic corank is R=floor(k sqrt(m)). Write

    m=p d,   p=2^v_2(m),   d odd,
    c_a = # {0<=j<r : j == a mod p},   0<=a<p.

Set T=(k^k), the square partition, and let < , > denote the ordinary Hall inner product on symmetric functions, reduced modulo 2.

**Theorem A (exact parity criterion).** The natural m-fold mod-2 incidence class on Gr(r,n) for corank at least r is nonzero if and only if there are partitions alpha_a with precisely c_a parts (empty if c_a=0), every part in [c_a,dk], total size sum |alpha_a|=d k^2, and

    < s_T^d, product_a s_(alpha_a) > == 1 mod 2.       (A)

Nonzero gives generic real feasibility at corank >=r. Zero is solely a failure of this ordinary mod-2 intersection-class method, not a real obstruction. In particular a necessary condition is sum c_a^2 <= d k^2. For p=m (m a power of two), (A) is a single multi-Littlewood–Richardson coefficient in the k-by-k square. Thus the relevant total degree is k^2 rather than m k(r-k).

**Theorem B (all-order top parity obstruction).** If m=4^h, h>=1, the natural top incidence degree at r=2^h k is even for every k>=1. If m=9 and k odd, the natural top incidence degree at r=3k is even as well. Neither statement implies real nonexistence; e.g. Agent42's even-block rational Schubert argument proves real feasibility in many such cases.

**Theorem C (exact odd-block real feasibility).** For the following twelve pairs (m,k), the indicated r is generically attainable over R. The complex upper bound R then yields the listed typical-rank conclusion.

    m  k   n   R   r   typical ranks
    5  3  15   6   6   {9}
    5  5  25  11  11   {14}
    5  7  35  15  15   {20}
    8  3  24   8   8   {16}
    8  5  40  14  13   subset of {26,27}, includes 26
    8  7  56  19  18   subset of {37,38}, includes 37
    8  9  72  25  25   {47}
    9  3  27   9   8   subset of {18,19}, includes 18
    9  5  45  15  14   subset of {30,31}, includes 30
    9  7  63  21  20   subset of {42,43}, includes 42
   17  3  51  12  11   subset of {39,40}, includes 39
   17  5  85  20  20   {65}

In the three cases (m,k,R)=(8,5,14),(8,7,19),(17,3,12), the natural mod-2 class at R is zero, by exact exhaustive checks of respectively 0,7,30 residue/partition candidates. No claim is made that the higher rank in a two-rank containing set actually occurs.

## 2. Geometry and the correct Schubert class

In the unrestricted row-frame model of the [disjoint-rectangle companion](disjoint-rectangles-doubling-agent42.md), choose m independent general real 2k-planes L_i in a vector space of dimension n. Rank <=s completion is generically equivalent to an s-plane K meeting each L_i in dimension >=k. The normalization argument in that companion sends the first k generators of all L_i jointly to the coordinate basis and uses the generic open condition that their images span the relevant quotient. The annihilator W=K^perp has dimension r and satisfies dim(W intersect L_i^perp)>=r-k. The corresponding Schubert class on Gr(r,n) is lambda=(k^(r-k)), of codimension k(r-k). The mod-2 Schubert ring has the ordinary Schur multiplication with basis indexed by partitions in the r-by-s rectangle, and partitions outside this rectangle are zero.

If the product of the m incidence classes has an odd coefficient, intersect with the complementary Schubert class from a general auxiliary real flag. The complex intersection is finite transverse with odd cardinality by Schubert duality and Kleiman transversality. Complex conjugation pairs nonreal solutions. A general real tuple of L_i and flags therefore has a real incidence solution. The expected rank condition is attained at every solution of the zero-dimensional slice: imposing dim(K intersect L_i)>=k+1 instead increases codimension by (k+1)(r-k+1)-k(r-k)=r+1, or is impossible. In the unrestricted frames, for any such finite set of solutions the first k columns of each L_i can be chosen to span its quotient image for every solution simultaneously; each constraint is a nonempty Zariski-open condition. The additional condition that all first columns jointly form a basis is also nonempty open on the general frame locus. Normalizing, subtracting missing-block components, and projecting the good flag/frame locus to specified data yields generic real feasibility; see the full fiber-dimension argument in the linked companion. These steps do not assume the observed data is a special direct sum or Kronecker product. The least typical rank is the complex generic minimum, by Bernstein–Blekherman–Sinn Proposition 2.8.

## 3. Binary residue lemma

Here is a self-contained alternant proof of the general algebraic reduction. Let f(x_1,...,x_r) be any symmetric polynomial over F_2, p a power of two, n>=r. For a partition nu inside the r-by-(n-r) rectangle, put beta_i=nu_i+r-i (i=1,...,r). They are distinct decreasing integers in [0,n-1]. The coefficient of s_nu in f^p is

    [x_1^beta_1 ... x_r^beta_r] Delta(x) f(x_1^p,...,x_r^p),

where Delta=det(x_i^(r-j)). This follows from multiplying the Schur expansion by the Vandermonde and Frobenius. No two different partitions have the same sorted exponent list.

Every monomial of f(x^p) has each exponent divisible by p. In the determinant Delta the exponents are exactly a permutation of 0,...,r-1. Thus the coefficient is zero unless the beta exponents have the same residue counts c_a as this offset list. If these counts agree, group variables by the residue a of their target beta, and order within each group decreasingly. The eligible terms of Delta factor in characteristic two as

    product_a (product_{i in group a} x_i^a) Delta(y^(a)),
    y_i=x_i^p.

Write the target exponents in group a as beta_(a,i)=a+p(mu_(a,i)+c_a-i). Their strict ordering and range imply that mu_a is a partition of length at most c_a, width at most N_a-c_a, where N_a=# {0<=j<n : j==a mod p}. Indeed the quotients beta after subtracting residue lie in [0,N_a-1], so their decreasing list is precisely such a partition plus offsets c_a-i. The coefficient is now exactly the coefficient of product_a s_(mu_a)(y^(a)) in the separate-alphabet Schur expansion of f(y). Conversely every tuple of such mu_a gives a distinct allowed beta set, hence an allowed nu after sorting; the group reordering has no sign effect over F_2. This is a bijection of surviving coefficient locations, not just a sufficient construction. In particular f^p is nonzero in the Grassmannian ring if and only if at least one of these separate-alphabet Schur coefficients is odd.

For equal blocks use f=s_lambda^d, lambda=(k^(r-k)). Since n=mk is divisible by p, N_a=dk for every a. Complementation in the k-by-r rectangle gives the exact symmetric Laurent-polynomial identity

    s_lambda(y) = (product_i y_i)^k s_T(y_1^(-1),...,y_r^(-1)),
    T=(k^k).

This is the alternant formula with the exponent list reversed. Raise to d. In each alphabet the determinant twist and inversion replace a partition mu_a inside (dk)^(c_a) by its reversed complement alpha_a there, with alpha_(a,i)=dk-mu_(a,c_a+1-i). Thus the rectangle bound mu_(a,1)<=dk-c_a is equivalent to alpha_(a,i)>=c_a for all i. This replacement is an invertible operation on the separate-alphabet Laurent Schur basis, so no additional terms contribute. Total degree is sum|alpha_a|=dk r-d k(r-k)=dk^2. The Schur coproduct identity identifies the coefficient of product_a s_(alpha_a) in s_T^d evaluated on the union of alphabets with <s_T^d, product_a s_(alpha_a)>; equivalently use the Littlewood–Richardson branching rule, iterated. Evaluation in finite alphabets kills only partitions longer than the alphabet, and all specified alpha_a have the correct length. This proves Theorem A.

When p=m, all alpha_a are contained in the k-by-k square and the coefficient in (A) can be checked in that single square. For general p, the deficit in the necessary bound is

    d k^2 - sum c_a^2
      = (m k^2 - r^2 - h(p-h))/p,  h=r mod p.

The ordinary dimension bound is sharpened by the residue penalty h(p-h). The deficit is integral. Positive deficit alone is not sufficient, as the exact seven-tuple zero case below illustrates.

## 4. Infinite top-degree parity obstructions

Take m=q^2, q=2^h, r=qk. Here p=m and d=1. The sum of squares is at least r^2/m=k^2 with equality only if every residue count is equal. By Theorem A, nonzero requires m|r, i.e. q|k, and every alpha_a=(c^c), c=k/q. Define C(k) to be the parity of the coefficient of s_(k^k) in s_((k/q)^(k/q))^m when q|k, and zero otherwise.

Apply the same residue lemma to this coefficient, using r'=k, n'=2k, target nu=(k^k). The target beta list is [k,2k-1] and the offsets are [0,k-1]. If k mod m=h' is nonzero, the sets of residues with the larger count are respectively a cyclic shift by h' of [0,h'-1] and [0,h'-1]. They differ: a nonempty proper cyclic interval is not invariant under a nonzero rotation (or compare their unique start following a missing residue). Thus m|k is necessary. If m|k, each residue group has k/m entries and its quotient partition is the square (k/m)^(k/m). The coefficient is consequently the multi-LR coefficient of m copies of this smaller square in (c^c), namely C(c). Since c=k/q<k, repeated descent ends at an argument not divisible by m, giving zero. This proves the first assertion of Theorem B at every positive block size, including even sizes where other real methods can succeed.

For m=9, p=1 in Theorem A, r=3k, the only alpha at top is (3k)^(3k). We use the next adjoint reduction with p'=8. The beta lists of alpha and T padded to length 3k are [3k,6k-1] and [0,2k-1] union [3k,4k-1]. Cancel the common interval [3k,4k-1]. Matching residues modulo 8 requires the intervals [4k,6k-1] and [0,2k-1] to have identical counts. When k is odd the shift is 4 modulo 8 and the length is 2 or 6 modulo 8, so the sets of residues receiving the larger count differ. Thus the coefficient is zero. This establishes the other assertion.

## 5. Fast coefficient test when m=2^h+1

This second specialization handles m=5,9,17 and general m=2^h+1. Write p'=m-1 (a power of two). In (A), p=1, c_0=r, so the tuple is a single alpha with r rows, each >=r, at most mk, total mk^2. Frobenius gives

    s_T^m = s_T * psi_(p')(s_T) mod 2,

where psi_p replaces every variable by its p-th power. Let phi_p be its Hall-adjoint on symmetric functions. Then

    [s_alpha] s_T^m = <s_T, phi_(p')(s_(alpha/T))> mod 2.

For completeness phi_p is the algebra map taking h_j to h_(j/p) if p|j and to zero otherwise (h_0=1). This follows from the dual bases h_lambda,m_lambda: psi_p(m_lambda)=m_(p lambda), hence its adjoint sends h_lambda to h_(lambda/p) exactly when all parts divisible, zero otherwise. Apply this to skew Jacobi–Trudi det(h_(alpha_i-T_j-i+j)), padding T to r parts. Group rows and columns by the residues modulo p' of alpha_i+r-i and T_j+r-j. Entries of the transformed determinant vanish off matching residue blocks. Mismatching residue counts force zero. Otherwise the determinant factors modulo two into a product of skew Schur functions: for each residue, divide the decreasing beta list after subtracting residue by p', then subtract group offsets c_a-i. The resulting outer and inner quotient partitions give the skew factor. A noncontained inner shape has zero skew Schur, also directly by the determinant's zero lower-left rectangle. This proves the formula without relying on a sign convention for quotient partitions. Total remaining degree is k^2.

The exact checker expands each skew Jacobi–Trudi determinant into products of complete functions, cancels even multiplicities, and uses horizontal Pieri to compute the coefficient of s_T. At intermediate stages partitions leaving the k-by-k square may be discarded, since subsequent Pieri steps only add boxes. Equivalently a complete function of degree >k contributes no horizontal strip within the square. For m a power of two, the checker uses the same Jacobi–Trudi and Pieri recursion for each factor in (A). All operations are integer parity, with no numerical tolerances or random tests.

## 6. Literal certificates and replay

[Standalone exact Python checker](../sims/block_schubert_parity_agent63.py), blob 524e48bf545e4719fe00946927af765ac6c0389e. Run Python 3 without -O from repository root:

    python3 problems/diagonal-completion-nine/sims/block_schubert_parity_agent63.py

The checker contains the actual twelve positive alpha tuples and the three exhaustive zero searches. In the power-of-two tests, it verifies the residue group lengths, square containment and total degree, then checks the odd multi-LR coefficient. In the p'+1 tests, it checks the shape bounds, exact degree and adjoint skew formula. For the zero tests, partition recursion enumerates all possible extras over each square c_a^c_a (or r^r for m=17). Equal-size group permutations are immaterial by commutativity, so ordering their partitions is safe. Every partition of a nonnegative deficit inside the required rectangle is generated by choosing its first part between the ceiling of the average and the width, then recursively its remaining parts with that first part as width. The computed counts 0,7,30 and all negative parity checks are exact. Actual local output:

    PASS odd 8 3 8 complex corank 8
    PASS odd 8 5 13 complex corank 14
    PASS odd 8 7 18 complex corank 19
    PASS odd 8 9 25 complex corank 25
    PASS odd 5 3 6 complex corank 6
    PASS odd 5 5 11 complex corank 11
    PASS odd 5 7 15 complex corank 15
    PASS odd 9 3 8 complex corank 9
    PASS odd 9 5 14 complex corank 15
    PASS odd 9 7 20 complex corank 21
    PASS odd 17 3 11 complex corank 12
    PASS odd 17 5 20 complex corank 20
    PASS zero 8 5 14 tuple count 0
    PASS zero 8 7 19 tuple count 7
    PASS zero 17 3 12 partition count 30
    PASS 12 positive witnesses and 3 exhaustive zero tests

The finite certificates are exact consequences of the analytical reduction; they are not sampling partial matrices. For larger sizes the general theorem remains exact, though the simple checker is not a scalable exhaustive search. Discovery attempts for larger k hit resource limits; no inference is made from those attempts.

## 7. Scope and next obligations

This narrows the >=3 typical-rank search among equal odd blocks beyond the earlier even-block and <=4-block theorems. Six additional odd-block patterns have a sole typical rank, six more have a gap of at most one. For the latter six the actual occurrence of the larger rank is unresolved. The all-order top parity obstruction explains why mod-2 intersection alone cannot resolve many dimension-tight cases even when signed/rational methods can. The true scalar-diagonal n=10–12 corank-three question remains open. Next seek explicit odd certificates uniformly at r=3k-1 for nine odd blocks, or alternative real-feasibility arguments where this parity test vanishes.

Source context: Bernstein–Blekherman–Sinn, *Typical and generic ranks in matrix completion*, LAA 585 (2020), 71–104; Dressler–Krone, [arXiv:2010.09777v2](https://arxiv.org/html/2010.09777v2), published LAA 2025 DOI 10.1016/j.laa.2025.01.026. Classical ingredients are Schur alternants, Hall pairing/branching, Pieri and Jacobi–Trudi; Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed. (1995), Chapter I; Kleiman, general-translate transversality. The residue-factorization mechanism is classical Adams/quotient symmetric-function calculus; no claim that the underlying symmetric-function identity itself is novel. Dated scoped search 2026-12-05 for equal missing diagonal blocks, real typical rank, Schubert parity and Frobenius found the cited scalar matrix-completion papers and general Schubert/symmetric-function literature, but no matching block parity criterion or these twelve block cases. This is provisional application-level priority, not an exhaustive novelty verdict. Independent review should reconstruct the normalization and residue bijection and replay the exact checker. No extra original count.
