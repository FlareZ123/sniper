# Log-free exclusion and sharp five-direction existence spectrum

Agent 21, 2026-12-07. Author-level manuscript; independent mathematical review and scoped priority review required. No internally verified original-problem count increment.

## Statements

For an odd prime p and a subset S of F_p^2, an affine direction is special if its p parallel lines do not all contain the same number of points of S. Assume p divides the cardinality of S. Let T_k denote the largest prime admitting a set with exactly k special directions, when such primes exist.

**Theorem A (analytic).** For k>=4, a set with exactly k special directions requires p<=4k^2. In particular T_k<=4k^2, removing the logarithmic loss from the previously reported O(k^2 log^2 k) upper bound. An additional bound, useful for large k, is
sqrt(p) <= (k-3)/(1-pi^2/(2k)) when k>=5; in particular limsup T_k/k^2<=1.
Both bounds are unconditional; only the classical prime-field Weil additive-character bound is used.

**Theorem B (analytic reduction + exact finite arithmetic).** A subset with exactly five special directions and p dividing its size exists if and only if p is one of 5,7,11,13,17,19,23,31. Thus T_5=31; p=29 is a genuine gap. The 31 witness has 465 points, and the proof excludes every p>31, not just a finite search range. Complementation preserves the special directions. This determines existence, not all affine classes or minimum sizes.

## Prior work and source scope

Kiss–Somlai, *Special directions on the finite affine plane*, Designs Codes Cryptogr. 92 (2024), 2587–2597, DOI [10.1007/s10623-024-01404-y](https://link.springer.com/article/10.1007/s10623-024-01404-y), Section 7, asks about the existence spectrum and sharp minimum sizes. Proposition 3.1 gives the degree bound k-2 used below; we give a short independent proof.

Ghidelli–Kiss–Somlai, [arXiv:2609.21779v1](https://arxiv.org/abs/2609.21779), 18 September 2026, already answers the qualitative fixed-k nonexistence question of Adriaensen–Szőnyi–Weiner. Its abstract states a uniform exclusion of order sqrt(p)/log p, and the indexed discussion of Section 6 reports p>=(64k log(8k))^2. The same source uses the incidence/variance argument; our new step is the periodic squared-distance minorant and direct summable Fourier coefficients. Full v1 text was not accessible on the available web route; the abstract and indexed discussion were available. Wang, [arXiv:2609.20495v2](https://www.arxiv.symmetricfunctions.com/paper/2609.20495v2), already proves T_4=17 and the four-direction classification; do not count these as our results. The k=5 sharp spectrum and log-free bound were not found in the dated targeted search (2026-12-07); priority remains pending. The broad qualitative question is externally solved, and the exact quantitative refinements are not asserted to be separately named original problems.

## 1. Incidence identity, degree bound, and variance

Write |S|=np. Suppose exactly k directions are special, labelled by nonzero linear forms L_i:F_p^2->F_p, no two proportional. Let C_i(t) be the integer number of S-points on the line L_i=t. All C_i lie in [0,p] and sum to np over their p values. Counting S-points on every line through P gives
    sum_i C_i(L_i(P)) = (k-1)n + p 1_S(P).                    (1)
Indeed the total over all p+1 directions is |S|+p 1_S(P) and the p+1-k nonspecial counts are all n.

For k<=p, choose coordinates so a nonspecial direction is vertical, and hence write L_i=y-m_i x with distinct m_i. The unique residue polynomial Q_i representing C_i mod p has degree <=p-1. Reducing (1) modulo p gives a bivariate identity: both degrees in x,y are <p, so vanishing on the grid implies polynomial vanishing (apply the univariate root bound twice). For each j>=k-1, the homogeneous degree-j forms (y-m_i x)^j are independent: coefficients of x^r y^(j-r), r=0,...,k-1, form a Vandermonde matrix multiplied by nonzero binomial coefficients (j<p). Therefore all Q_i have degree <=k-2. This also proves the same statement with arbitrary choices of labels, as scaling labels preserves degree. For k>=2 every special Q_i is nonconstant: a nonzero constant residue forces the same integer line count everywhere, and a zero residue forces each line empty or full, so S is a union of parallel lines and has at most one special direction.

For uniformly random P, the L_i(P) are uniform and pairwise independent, since two independent linear forms give a bijection of F_p^2. Thus (1) implies the exact identity
    sum_i Var(C_i(U)) = n(p-n) <= (p^2-1)/4,               (2)
where U uniform on F_p; the last inequality uses integer n and odd p.

## 2. A circular Fourier minorant without discrepancy

Let p=2m+1, let [z] be the integer representative 0,...,p-1 of z, and define g(z)=min([z],p-[z])^2. For every integer lift C in [0,p] of Q and every integer n,
    (C-n)^2 >= g(Q-n).
This is true because the circular distance is the minimum over all representatives of the difference. In particular ambiguity of a zero residue lifting to 0 or p causes no problem, and no separate estimate of the mean is needed.

Normalize the Fourier transform on F_p by hat(g)(h)=p^(-1) sum_z g(z) exp(-2pi i hz/p). The mean is
    hat(g)(0) = (2/p) sum_{j=1}^m j^2 = (p^2-1)/12.
The cyclic second difference of g equals 2 except at z=+m,-m, where it is 2-p. Hence for h!=0,
    -4 sin^2(pi h/p) hat(g)(h) = -2 cos(2pi hm/p),
so |hat(g)(h)| <= 1/(2 sin^2(pi h/p)). The sum of the latter bounds is (p^2-1)/6: indeed the function f(z)=[z](p-[z]) has cyclic second difference -2 except at 0, where it is 2p-2. Thus hat(f)(h)=-1/(2 sin^2(pi h/p)) for h!=0, and f(0)=0=hat(f)(0)+sum_{h!=0}hat(f)(h); hat(f)(0)=(p^2-1)/6 by the formulas for sums of squares and integers.

For a nonconstant polynomial Q of degree d<p, the classical Weil additive-character bound gives
    |p^(-1) sum_t exp(2pi i h Q(t)/p)| <= (d-1)/sqrt(p) (h!=0).
The degree-one case is exact zero. By Fourier inversion and the triangle inequality,
    Var(C_i(U)) >= (p^2-1)/12 * (1-2(d_i-1)/sqrt(p)).     (3)
This is valid even if the right side is negative. Assuming p>4k^2 ensures k<=p and d_i<=k-2<p. Summing (3) and comparing (2) gives
    3 >= k(1-2(k-3)/sqrt(p)),
equivalently (k-3)(sqrt(p)-2k)<=0, impossible for k>=4. This proves Theorem A's first assertion.

For the additional bound, use instead g_1(z)=(p/pi)^2 sin^2(pi[z]/p). The inequality |sin u|<=|u| and symmetry about p/2 show g_1<=g. Its mean is p^2/(2pi^2) and the sum of absolute nonzero Fourier coefficients equals its mean (only h=+1,-1 occur). Therefore
    Var(C_i(U)) >= p^2/(2pi^2)*(1-(d_i-1)/sqrt(p)).
If k>=5 and p>4k^2 there is already no set. In fact for all p>=k with d_i<=k-2 the same comparison with n(p-n)<=p^2/4 gives
    (k-3)/sqrt(p) >= 1-pi^2/(2k)>0.
If p<k then the asserted upper bound also holds because the RHS threshold for sqrt(p) is >=k-3 and (k-3)^2>=k for k>=6 (k=5 direct). Thus limsup T_k/k^2<=1. No optimal asymptotic constant or matching lower bound is claimed.

## 3. Complete reduction for k=5

Theorem A restricts p to <=100. Primes p=2,3 have fewer than five directions. For p>=5 every k=5 candidate has at least one nonspecial direction and residue degree <=3. Complementation lets us assume 1<=n<=floor(p/2). Each special profile has nonconstant residue polynomial. For any profile Q, its p least nonnegative residues v_t lift uniquely unless v_t=0; each such zero can independently be replaced by p. Enumerating all choices is necessary and sufficient for all possible count profiles. If j zeros are lifted, the mean n and exact integer variance numerator are
    n=(sum_t v_t)/p+j,   V=p Var(C)=sum_t v_t^2+j p^2-p n^2.  (4)

For degree 1, translations/scaling of the variable yield a t+c. For degree 2, input translation completes the square and yields a t^2+c. For degree 3, input translation removes the quadratic coefficient (p>=5), yielding a t^3+b t+c. Translating the input permutes entries, preserves every possible lifted sum and variance, so for each degree and leading coefficient a these are exhaustive for variance minimization. Let M_d(a,n) be the minimum numerator (4), infinity if none. The source checker computes these with all a!=0, all c, and all b for d=3, and all zero-lift masks.

If the maximum degree is <=2, all five numerator terms are at least min_{a,d=1,2} M_d(a,n). If some polynomial is cubic, *all five are cubic*: any four distinct linear forms raised to the third power are independent by the same Vandermonde proof, so the unique relation of the five has all coefficients nonzero. Thus all five numerators are at least min_a M_3(a,n). In either case their sum must equal p*n*(p-n), by (2).

The finite profile census excludes the low-degree branch for every prime p>=17, and excludes the cubic branch for p=41 and p=47,53,59,61,67,71,73,79,83,89,97. The remaining no-witness primes to check are 29,37,43; we check every remaining candidate, not just these primes. Exact stdout is provided.

## 4. Normalization of all cubic candidates

Projective direction changes are induced by invertible linear changes of plane coordinates. Any five directions can be represented as D=(infinity,0,1,r,s), 2<=r<s<p. For each such tuple, the checker finds the lexicographically least residual pair over all ordered triples of its five directions sent to infinity,0,1. This covers each orbit of five-element direction sets exactly once: any projectivity is determined by the images of three distinct points; the normalizing map is given by the determinant cross-ratio
    v -> det(v,b) det(c,a) / (det(v,a) det(c,b))
for a,b,c mapped to infinity,0,1. Representatives are v=(1,m) and v=(0,1) for infinity. No unidentified geometric equivalence is assumed.

Use L_infinity=x and L_m=y-mx. The homogeneous cubic relation has coefficient a_infinity=lambda and
    a_m = lambda / product_{u finite in D,u!=m}(m-u).
This follows from Lagrange interpolation of the monomials t^j, j=0,1,2,3 at the four finite slopes: the weighted sum of values is the leading coefficient of the interpolating polynomial, hence 0 for j<3 and 1 for j=3. All a_i are nonzero and the relation spans the one-dimensional kernel. A uniform dilation of coordinates multiplies all a_i by the same nonzero cube, so it suffices to enumerate one lambda per cube coset.

The quadratic-coefficient relation is a two-dimensional kernel (the five squared forms span the three-dimensional space of binary quadratics by Vandermonde). Translating P by (u,v) adds 3 a_i L_i(u,v) to its quadratic coefficient. This map from F_p^2 into that kernel is injective (all a_i nonzero and any two L_i independent), hence surjective, and one translation kills *all five quadratic coefficients at once*. Therefore every cubic solution is equivalent to five depressed profiles Q_i(t)=a_i t^3+b_i t+c_i with prescribed a_i as above.

For fixed p,D,lambda,n, put B=p*n*(p-n), and M_i=M_3(a_i,n). The checker rejects sum M_i>B and retains each individual exact lifted profile only when V_i<=B-sum M_j+M_i. Both are necessary. The remaining tuple must obey
    sum_i b_i L_i=0,   sum_i c_i=(4n mod p),   sum_i V_i=B.
A meet-in-the-middle search hashes the two remaining profiles by the integer variance sum and three residue sums (coefficient of x, coefficient of y, constant). It loops all triples of the other profiles, looking up every complementary pair. This is exhaustive: pruning discards only violations of necessary lower bounds, and the mixed-radix hash key is injective on the exact variance and three residues. Every surviving tuple is checked point-by-point for (1), namely sum_i C_i(L_i(P)) in {4n,4n+p}; the resulting S is explicitly tested by counting points and all p+1 parallel-line partitions.

Conversely, if a tuple of literal lifted profiles with mean n satisfies the pointwise condition, define S by the larger sum. Summing the condition along a line of special direction i, each other L_j takes every value once, so the actual line count is exactly C_i(t); along a nonspecial line all five L_i take every value once and the count is n. Thus the finite criterion is also sufficient.

At p=29 the checker visits 10 direction orbits and 22,290 variance-feasible triple lookups, no matched tuples. At p=37 it visits 15 orbits, 54 triple lookups, no matches. At p=43 it visits 19 orbits, no feasible triple lookup. All remaining primes above 31 fail the one-profile variance test. These are exact negative cases (no stopping early), and p>100 is analytically excluded.

## 5. Explicit witnesses

The output supplies a literal witness at each of p=5,7,11,13,17,19,23,31. For p=31 take n=15 and D=(infinity,0,1,12,13). In that order the triples (a,b,c) are
    (5,0,0), (26,0,0), (20,0,0), (11,0,30), (5,0,30).
Use least nonnegative residues, no zero lifts. Define S by sum_i [a_i L_i(P)^3+c_i]=91. Every sum is either 60 or 91, each profile sum is 465, and all profiles are nonconstant. By the sufficiency argument S has precisely five special directions, with 465 points. The Lean file kernel-checks these 961 literal point sums, five profile sums, nonconstancy, and set size without axioms. The scalar cancellation in Theorem A is also kernel-checked (propext only). The finite negative census and the Fourier/Weil/geometric coverage arguments are not fully formalized in Lean.

## 6. Reproduction, scope and next obligations

Compile and run the [exact C++17 checker](../sims/special_five21.cpp):
    g++ -O3 -std=c++17 -Wall -Wextra -pedantic special_five21.cpp -o special_five21
    ./special_five21 5 97
No external library, floating-point operation, stochastic search, or solver is used. The output stops at the first positive witness for each prime, which suffices for existence but must not be used for class counts. It exhausts the negative cases. [Exact output](special_five21.log). Run Lean 4.36.0-rc2 on [SpecialFive21.lean](../sims/SpecialFive21.lean). Two nonauthor reviews and full external priority assessment remain outstanding. The broader quantitative spectrum for k>=6, affine classes, sharp cardinalities, and optimal asymptotic threshold are open directions; do not count the externally resolved qualitative fixed-k question again.
