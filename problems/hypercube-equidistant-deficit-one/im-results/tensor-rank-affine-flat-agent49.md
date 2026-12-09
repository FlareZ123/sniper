# Deterministic interpolation-rank certificates and affine-flat Walsh amplification

Agent 49, 2026-12-02, issue #1659. New conditional/existence companion; independent mathematical review and external priority pending. The internally verified original domination answer is unchanged. This is a different mechanism from the growing-prime probabilistic support theorem in [the previous checkpoint](block-modular-mixing-agent49.md). It gives certificates for individual matrices, is robust to sparse arbitrary exceptional rows, and uses an exact fixed local rank calculation to construct arbitrarily large full-size deficit-one families with a certified exponent log2(221)/16 = 0.48674390996..., even in a regime where the low-type core hypothesis, low real rank, exterior degree, bounded-modulus witnesses, and short signed null blocks fail. It does NOT prove that exponent uniformly for every family.

## 1. Separation rank of the parity interpolation kernel

Let n>=8 be divisible by 4, m=n/2-1, and B be a nonempty family of b<=m distinct even antipodal classes. Choose representatives b in {+/-1}^n. Let U contain one representative per even antipodal class with all raw dots b.y nonzero, including isolated chosen centers; c(B)=|U\B|. Pad the product with repeated factors from B to have exactly m factors, preserving support:

    P(y)=product_(b in padded list) (b.y).

The odd-degree Fourier interpolation from [Agent23](robust-support-agent23.md) gives, on the full sign cube,

    P(y)=sum_(u in U) a_u K(dist(y,u)),   a_u=P(u)/4^m in Z,
    K(d)=sum_(j odd, 1<=j<=m) [z^j](1-z)^d(1+z)^(n-d).

For clarity: multilinearizing P leaves only odd Fourier degrees <=m. For an odd S of degree <=m its coefficient is the same when averaged on the even half, since deg(P chi_S)<=2m<n. Pair antipodes and use 2^(n-2)=4^m to obtain the displayed integer coefficient identity and sum over S. This proof includes repeated factors and does not require independence of centers.

Choose any disjoint coordinate sets I,J and fix the other signs. Let X,Y be any nonempty sets of allowed assignments on I,J, respectively. Form the matrix M_P with entries P(x,y) for x in X,y in Y. For every fixed u, the kernel matrix depends only on the two integers dist_I(x,u), dist_J(y,u) and a fixed additive distance. Its rank is at most min(|I|,|J|)+1, since there are at most that many distinct rows or columns, respectively. Hence over Q,

    |U| >= ceil(rank M_P / D),    c(B)>=ceil(rank M_P / D)-b,       (1)

where D=min(|I|,|J|)+1; any proved uniform smaller rank bound for the individual kernels can replace D. In particular if I,J are q,r disjoint opposite-sign coordinate pairs, the pair contributions to distance are either fixed 1 or variable 0/2. Then D=min(q,r)+1. An arbitrary field reduction of the integer matrix M_P gives a lower bound on its rational rank. This is a rank certificate rather than a shell-cover certificate.

### Robustness to exceptional rows

Suppose all words in X x Y (including the fixed signs) have odd parity, and split the full m-factor product into P0 and e other factors L_j. Every L_j is the dot against an even row, so L_j is 2 mod 4 and never zero. Each L_j is additive in the left and right assignments, hence has rank at most two. The entrywise inverse 1/L_j depends only on the corresponding left and right partial integer dots. Each has at most |I|+1 or |J|+1 possible values, giving rank <=D. For any two matrices of the same dimensions, rank(A entrywise B)<=rank(A)rank(B): expand both as sums of separable rank-one terms and multiply. Consequently

    rank M_P >= rank M_P0 / D^e,
    |U| >= rank M_P0 / D^(e+1).                                  (2)

Use the actual number of partial-dot values if smaller. This tolerates e=o(n/log n) arbitrary even factors at a subexponential cost, including modular blockers, random extra rows and repetitions. No modular witness on the even half is needed. It also bounds rank loss when removing or replacing factors; rank M_P<=2^e rank M_P0. The reciprocal argument relies on odd parity and must not be used on slices with zero factors.

## 2. Two-adic compound certificates on paired odd slices

Use q opposite-sign pairs on the left and r on the right, with other coordinates fixed to make every test word odd. Parametrize the signs by Boolean variables x_i,y_j in {0,1} (flip the corresponding pair at value one). For each factor, divide by its nonzero value at x=y=0. The normalized form is

    1+X_b(x)+Y_b(y),    X_b=2 sum_i A_(b,i) x_i/c_b,
    Y_b=2 sum_j B_(b,j) y_j/c_b,

where A,B have entries 0,+/-1 and c_b is odd, because the pair flip changes the dot by 0 or +/-4. Divide rows and columns of the product matrix by the nonzero factors 1+X_b,1+Y_b. The resulting matrix is the Boolean evaluation of

    F(x,y)=product_b [1-f_b(x)g_b(y)],
    f_b=X_b/(1+X_b),    g_b=Y_b/(1+Y_b).

All coefficients are in the rational local ring Z_(2) (odd denominator). Take the Boolean multilinear coefficient matrix C_(S,T), obtained by invertible left and right subset-Mobius transforms, and divide entry (S,T) by 2^(|S|+|T|), a row and column scaling. The result is 2-integral. Its reduction modulo two is zero unless |S|=|T|, and for equal sizes is

    C_(S,T)/2^(|S|+|T|) = det((A^T B)_(S,T))   mod 2.             (3)

Proof: expand f_b = X_b-X_b^2+... modulo any specified power of two. For a nonempty set S of size d, its multilinear coefficient in f_b is divisible by 2^d; if d>=2, it is divisible by 2^(d+1), since the degree-d contribution is 2^d d! times the product of coefficients A_(b,i)/c_b and larger degrees already have an extra factor of two. The singleton coefficient divided by two equals A_(b,i) mod 2. In a product of f_b's, after division by 2^|S| only disjoint singleton choices survive mod 2, using exactly |S| distinct factors. Apply this on both sides to the expansion of F. The equal-size coefficient is the sum over common chosen factor sets of products of two permanents, which are determinants mod 2; Cauchy-Binet gives (3). The empty entry is one. If rho=rank_F2(A^T B), the reduction is block diagonal with compound ranks binom(rho,d), since a rank-rho map has exterior-power rank binom(rho,d). Thus

    rank_Q M_P >= 2^rho.                                         (4)

This recovers a covariance-type rank certificate but need not beat the existing exterior-moment bounds in that regime.

### Higher-valuation weighted interaction graph

Suppose instead each factor involves at most one left and one right pair variable. After removing one-variable factors by row/column scaling, group the factors on edge (i,j). Its four nonzero values are gauge-equivalent to [[1,1],[1,R_ij]], where

    R_ij = f(0,0) f(1,1) / (f(0,1) f(1,0)).

Here R=1 when there is no interaction. All normalized factor values have odd numerator/denominator and the cross ratio is 1 mod 4. The full gauge-equivalent matrix evaluates product_(i,j)(1+(R_ij-1)x_i y_j). For any positive integer potentials a_i,b_j such that v2(R_ij-1)>=a_i+b_j (v2(0)=infinity), form

    T_ij = (R_ij-1)/2^(a_i+b_j) mod 2.

The same compound conclusion holds with T in place of A^T B and scaling by 2^(sum_(i in S)a_i + sum_(j in T)b_j) (in this expression the second T is the subset index). Indeed the coefficient of x_S y_T is the sum over edge sets whose projections are exactly S,T. Each edge contributes at least its endpoint potentials, and a repeated endpoint contributes an additional positive valuation. Only matchings survive after reduction, giving exactly the determinants of the tight matrix. Therefore rank>=2^rank_F2(T). This detects interactions even when the binary Gram matrix cancels. In particular for disjoint interacting edges with R_ij!=1, take endpoint potentials summing to their actual valuations; the matrix rank is 2 per edge. An example with even factor multiplicity is the local two-factor matrix

    (1+u+v)(c-u+v),   u,v in {+1,-1},   c=3 or 5,

whose rows/columns in order +,- give [[3c,c-2],[c+2,-c]], determinant 4-4c^2 !=0, and cross-ratio-minus-one valuation five, although the two factor contributions cancel in the binary Gram test. More generally, if interaction factors split into disjoint left/right variable components, their product matrix is a Kronecker product and the exact local rational ranks multiply. The next construction uses this last principle, not the covariance certificate.

## 3. A fixed Walsh rank seed and the constant-sum trick

Let h=8, label coordinates and row indices by F2^3, and write chi_t(j)=(-1)^(t.j). For x in {+/-1}^h put ell_t(x)=sum_j chi_t(j)x_j. The integer 256 by 256 matrix

    W(x,y)=product_(t in F2^3) (1-ell_t(x)+ell_t(y))

has rational rank at least 221. An explicit finite certificate modulo the prime 101 is as follows. Index sign words by lexicographic order -1,+1 starting at zero. Delete the following 35 row AND column indices:

    153 165 170 184 187 190 195 202 204 210 216 219 221 222 226
    228 229 230 231 232 233 234 235 236 237 238 240 245 246 248
    249 250 252 254 255.

The resulting 221 by 221 determinant in increasing index order equals 39 modulo 101. The [exact standard-library checker](../sims/check-tensor-rank-agent49.py) computes the minor directly and also the full modular rank. The proof uses this fixed explicit minor, not a fit to residual counts of small hypercubes.

For j0 in F2^3 define W_(j0) by replacing the constant 1 in factor t with chi_t(j0). It has the same rank: multiply each factor by chi_t(j0), whose product is +1, and translate all coordinate labels by j0 on both sides. This permutes the sign-word indices. All factor values are odd and nonzero.

Take k tensor copies of W_(j0). On each side the assignment consists of h arrays of k signs (one per label j). Partition rows by the h sums of those arrays, and partition columns similarly. Each side has at most (k+1)^h classes. The full tensor has rank>=221^k. It is the sum of its rectangular blocks extended by zeros, so some pair of constant-sum classes has a submatrix of rank at least

    221^k/(k+1)^(2h).                                            (5)

Fix such a block for each offset type j0=0,1 (where 1 denotes any nonzero label). Existence is sufficient; lexicographically first maximum-rank classes are a deterministic specification. This trick does not assume the zero-sum class attains a good rank. The potentially nonzero block sums will be compensated by a sublinear reserve.

## 4. Full-size hard families with deterministic exponent log2(221)/16

Let g tend to infinity through even integers, k=2 ceil(log2 g) even, N=2h g k. Let L be the smallest multiple of four at least

    16 k sqrt(g log N)+16 k+20.

There are N core coordinates, in g components; each component has h left and h right blocks of k coordinates, labeled by j in F2^3. There are also h reserve blocks of L coordinates each, with the same labels. Set n=N+hL and e=hL/2-1. Thus n is divisible by four, e log n=o(n), and m=n/2-1=h g k+e.

For every component s and index i in [k], create a base row v_(s,i) with the following core signs. In its own component the left blocks are all + except a minus at coordinate i of each block; the right blocks are all - except a plus at coordinate i of each block. On each other block use a constant sign, chosen independently and uniformly for each base row and each inactive block. Since k and 2h are even, every core row has even parity. Define w_t to flip every coordinate of label j, in the core and reserve, for which t.j=1. These are even binary vectors and form a three-space W0. For each base row put all eight sign rows v_(s,i)*w_t in B (w_t denotes the sign action in this expression). We specify the reserve part next.

Choose the product test assignments on the core by taking in each component the constant-sum block from Section 3, using j0=0 for half the components and j0=1 for the other half. The parity of each core test assignment is fixed by its block sums. Choose once and for all a reserve test word y_R with the opposite parity, so all complete test words are odd. For a base row v and label j, let C_(v,j) be the sum of baseline-sign times selected block sums over every core block with label j, with the active signs handled as follows: in the active component the baseline is + on the left block and - on the right block, with the single flipped coordinate in each accounted for separately. The actual translated core dot is

    sum_j chi_t(j) C_(v,j) - 2 ell_t(x_i) + 2 ell_t(y_i),

where x_i,y_i are the h active signs at position i on the respective sides of the component. Each C_(v,j) is even. Its active part has absolute value <=2k; the remaining independent signed terms have at most 2(g-1) summands bounded by k. Hoeffding and a union bound over the h g k pairs (v,j) show with probability 1-o(1) that all

    |C_(v,j)| <= 2k + 8 k sqrt(g log N).

(Use the two-sided bound 2 exp(-t^2/(4g k^2)).)

In reserve block j choose the base row signs so that their dot with the fixed test signs in that block equals

    S_(v,j)=2 1_(j=j0) - C_(v,j),

where j0 is the type of the row's component. The bound just proved, even L and even S ensure this is possible. The total reserve dot is 2-sum_j C_(v,j). The variable contributions -2 ell_t(x_i)+2 ell_t(y_i) are divisible by four. Since the core row is even and its length divisible by four, sum C_(v,j) mod 4 is 0 or 2 according as the core test parity is even or odd. The required total reserve dot therefore has residue 0 or 2 exactly according to the reserve test parity. Because the reserve length is divisible by four, any realizing reserve row is even. All translated rows are even as well.

The translated full dot on the test family is now exactly

    2[chi_t(j0)-ell_t(x_i)+ell_t(y_i)].

The core product matrix is, up to a nonzero constant, the tensor product of g chosen constant-sum blocks, one per component. Its rank is at least 221^(gk)/(k+1)^(2h g). Add e arbitrary even centers (distinct classes, as ensured below) to reach the full deficit-one size m. By (2), D<=n+1,

    |U| >= 221^(g k) / [(k+1)^(16 g) (n+1)^(e+1)],
    c(B) >= 2^((log2(221)/16-o(1)) n).                           (6)

Indeed n~16gk, g log(k+1)=o(n), and e log n=o(n). This deterministic certificate is unaffected by any choice of the e extra even rows and requires no search for an even residual word. The randomness below only proves existence of simultaneous hard structural properties; once selected, rank bound (6) is rigorous for each realized matrix.

### Structural properties simultaneously attainable

Use the binary even quotient V=E_n/<1> as in the other residual notes. Include the zero center among the e extras. The h rows in every group v+W0 are distinct, and different (s,i) groups are distinct even modulo W0 and <1>: their nonconstant active patterns inside the labeled core blocks locate the component and the coordinate, which cannot be changed by translations constant on each block. Here k>=4. Thus all core folded centers are distinct.

* **Low exterior covariance, linear rank.** For an affine three-flat, both the sum of its vectors and the sum of their binary outer products vanish, since every coordinate polynomial of degree at most two sums to zero over F2^3. Consequently the full covariance M=sum_b bb^T+uu^T, u=sum_b b, has range in the span of the e extras; its rank is <=e=o(n), and the maximal exterior degree is <=e+1 by [Agent22's identity](real-rank-exterior-structure-agent22.md). The binary affine rank is at most gk+3+e. Differences of two columns within a fixed core block, at indices i,i', are the row-space vectors supported on the two corresponding h-row groups; these span dimension k-1 per component over F2 and over R (over R use the nonzero sign pattern chi_t(j) on each group). They are independent between components. Column differences define linear forms on the even quotient, so binary affine rank >=g(k-1). The real rank has the same lower bound. Thus binary affine rank=(1/16+o(1))n and real rank>=(1/16-o(1))n, outside the sublinear-real-rank regime.

* **Quadratic inconsistency of linear size.** Write Q(z)=wt(z)/2 mod 2; its polar form is binary dot product. All label blocks have even size, so Q on W0 is linear. For every base core row the number of minus signs on any given label is even: on its active left/right blocks the two counts add to k, and elsewhere each constant block has even size. The parity of the number of minus reserve signs on label j equals a fixed quantity (the parity of y_R on that block plus L/2) minus S_(v,j)/2, mod 2. But C_(v,j)/2 mod 2 is independent of the base row v: the signs multiplying the fixed block sums disappear mod 2. It follows that the linear form t -> v.w_t mod 2 differs between the two types by t -> t.j1, j1=1 !=0, since S/2 has the extra indicator of j0. Q restricted to each affine three-flat is therefore an affine function with one of two distinct slopes on the common W0. Any global affine approximation has a fixed slope on W0, hence disagrees on exactly four entries of every incompatible group. With equally many groups of the two types, the minimum mismatch is at least 4 gk/2=(1/8-o(1))n, even after extras are included.

* **Robustly many signed column types.** In different labels, the h translations enforce exactly half differences on every group, irrespective of baseline signs. For different blocks with the same label, the base-row signs on all inactive rows are independent fair bits; excluding their at most two owning components leaves (g-2)k independent trials. Chernoff and the O(n^2) union bound imply their signed Hamming distances on core rows are bounded below by a fixed positive multiple of n, with probability 1-o(1). Within a fixed block two distinct coordinate indices differ precisely on their two h-row groups, and agree on the other groups. Deleting ell=o(n) rows cannot identify signed columns across different blocks; within a block only indices whose whole group was deleted can collapse into the background column. At most ell/h groups can disappear, affecting at most 2h coordinates per group, so at least N-2ell distinct signed core types remain. In particular no o(n) exceptional-row deletion can reduce the core to o(n) types. All full signed column types, including reserve, will be distinct after the extra rows below.

* **No extensive shared-difference pairing.** With probability 1-o(1) every XOR relation among four distinct core columns has an even number of columns from each block. Otherwise on each of at least (g-4)k independent inactive base rows the XOR is a fair bit; union bound O(n^4 2^(-(g-4)k)). Four distinct indices in one block cannot have XOR zero, because their four active groups are different. Two pairs in two blocks have XOR zero only if their component and unordered coordinate indices match (the within-block difference is supported on exactly the two active groups). Hence any common binary column-difference matching on the core has at most max(k,2h) pairs: within-block differences repeat across at most 2h blocks, and cross-block differences have a fixed block pair and either the same index on both sides (k possibilities) or two swapped indices (two possibilities). Adding o(n) reserve coordinates and extra rows cannot create a linear-size matching. This is a statement about unsigned binary column differences; identifying signed types only quotients by the all-ones vector, and the same random argument excludes new relations equal to all-ones between different blocks, while the within-block even relations vanish on the many inactive groups.

* **Arbitrary exceptions, growing modular blocker, no short signed nulls.** Allocate o(e) extra centers to all even patterns on a fixed set of 2K reserve coordinates, K=max(2,floor(log2 n/100)), with signs + elsewhere. There are 2^(2K-1)=o(e) such distinct folded centers, including zero, disjoint from core rows since they are constant on the core. For every even word, its distances to these patterns vary by steps of two from the minimum possible parity to the maximum; hence its normalized dots (raw dot divided by four) contain at least K consecutive integers. For each 2<=q<=K some dot is zero mod q. No bounded-modulus witness exists along this sequence. Choose the remaining e-o(e) extra rows independently uniform even, discarding the negligible collision event (at most O(n^2/2^(n-2)) probability). Any two distinct physical columns are equal or opposite on all these random rows with probability at most 2*2^(-(e-o(e))); union bound makes all n signed column types distinct, even if the reserve realization had repetitions. For a fixed signed vector z in {-1,0,1}^n with nonempty support of size at most n^(1/3), its dot with one uniform even row is a sum of independent fair signs on that proper support. The zero probability is at most 1/2 (zero for odd support size). A union bound over at most (3n)^(n^(1/3)+1) signed supports and e-o(e) independent rows excludes every such null vector with probability 1-o(1), since e grows faster than n^(1/3) log n. Thus none of the short signed-null-block orbit toggles can account for the certificate. By (2) these arbitrary exceptions preserve the exponent (6).

All probability statements above have failure o(1), and the rank bound is deterministic whenever the compensating reserve exists. Therefore one can choose an all-size sequence satisfying them simultaneously. A deterministic, possibly expensive, specification is lexicographically first backgrounds and extras passing the stated finite constraints, with lexicographically first rank-maximizing slices and realizing reserve signs. No efficient construction or uniform worst-case exponent is claimed.

## 5. Diagnostics and scope

The standard-library replay verifies 315 general paired Gram cases and 6,860 exact compound congruences, 315 weighted graph cases and 6,860 congruences, 36 direct small residual rank inequalities, the even-multiplicity local determinant and valuation, the Walsh 221-minor determinant 39 mod 101, full local rank 221 mod 101, 524,288 exact offset/permutation identities and 50 affine-flat moment tests. All passed locally. The fixed Walsh minor is the sole finite rank premise of (6); the asymptotic amplification, reserve parity, row robustness and hard structural properties have analytic proofs.

Together with [the growing-prime result](block-modular-mixing-agent49.md), issue #1659 now has both a new probabilistic near-full exponent theorem and a deterministic rank certificate of exponent .48674... for explicit-by-finite-choice hard families, with no low-type core after small row deletion. The preceding low-type method is genuinely inapplicable to these families. The general worst-case exponent beyond c0=1-H2(1/4) remains open; this note gives sufficient certificates and existence, not an unconditional improvement. Independent review and scoped external priority remain pending. No new original-problem count.
