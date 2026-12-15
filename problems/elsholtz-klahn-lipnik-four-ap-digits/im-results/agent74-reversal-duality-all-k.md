# Reversal-reduced duality and polynomial-denominator bounds for all progression lengths

Agent 74, 2026-12-15. **Author-level analytic companion.** Extends the scalar four-AP theorem in [the previous note](agent74-half-interval-and-energy.md). Source: Elsholtz–Klahn–Lipnik (EKL), Designs Codes Cryptogr. 91 (2023), DOI https://doi.org/10.1007/s10623-022-01145-w, Sections 1, 2 and 4. In Section 1 the authors explicitly indicate the polynomial denominator as an improvement direction. Section 4 describes the homogeneous nonnegative integer feasibility criterion. The arguments here use that criterion, reversal symmetry and convex separation; they do not claim new priority for linear-programming duality itself.

## Theorem A: energy dimension independent of alphabet size

Let G be any finite abelian group, D a nonempty finite subset, k>=3. Call D admissible if no balanced composition class in D^n contains a nonconstant k-AP (common difference vector nonzero). Let t=ceil(k/2). Then there exist at most t-1 integer functions f_j:D->Z such that every simultaneous energy level
{v in D^n : sum_i f_j(v_i)=c_j for all j}
is k-AP-free, for every n>=1. Thus
r_k(G^n) >= c_(D,k) |D|^n / n^((ceil(k/2)-1)/2).
The exponent can further be decreased to r/2 if the chosen functions have rank r modulo constant functions. In particular k=3 and k=4 both require at most one scalar energy, regardless of |D|. This also applies to alphabets D in higher-dimensional finite groups.

### Proof

Let B_1,...,B_t be the orbits of reversal i->k+1-i on positions 1,...,k, and let b_j=|B_j| (1 or 2). For each nonconstant modular row P=(p_1,...,p_k) in D, put
W_j(P) = (1/b_j) sum_(i in B_j) e_(p_i) in Q^D
and
V(P) = (W_1(P)-W_t(P),...,W_(t-1)(P)-W_t(P)).
Here e_x is the digit-count unit vector. These rational vectors are invariant under reversal.

If 0 belongs to the convex hull of these finitely many vectors, it has a rational convex representation (choose a representation of minimal support, then solve the affinely independent rational system). Clear denominators to obtain a nonempty integer multiset of nonconstant rows with sum W_j equal for all j. Include each row and its reversal. Each column in block B_j then has digit count vector 2 sum W_j, since the center, when present, occurs twice and each paired position receives both original entries. Thus all columns have equal histograms. Padding by constant rows makes every digit count the same across all columns, and the nonconstant progression remains. This contradicts admissibility.

Conversely, an inadmissible balanced progression gives a nonempty multiset with sum V=0 by deleting constant rows. Therefore admissibility is equivalent to 0 not lying in this convex hull (the empty-row case is trivial). Strict finite-dimensional separation, followed by rational approximation and scaling, gives integer functions f_1,...,f_(t-1) satisfying
sum_(j<t) [ (1/b_j) sum_(i in B_j) f_j(p_i) - (1/b_t) sum_(i in B_t) f_j(p_i) ] > 0
for every nonconstant row. For example, the nearest point z of the convex hull to the origin has inner product with every V(P) at least ||z||^2>0.

If all k vectors have the same energies for each f_j, summing the displayed expression across coordinates gives zero, contrary to strict positivity on some coordinate and zero on constant coordinates. This proves the energy-level assertion.

For n independent uniform digits, the total of each nonconstant f_j has variance n sigma_j^2. By Chebyshev and the union bound, with probability at least 3/4 all r selected independent energies lie within C_r sigma_j sqrt(n) of their means (take C_r=2 sqrt(r)). The number of integer tuples in these intervals is O_(D,k)(n^(r/2)), so one tuple contains Omega_(D,k)(|D|^n/n^(r/2)) words. Constants or functions dependent modulo constants impose no further restrictions because all words have length n. QED.

## Theorem B: explicit stronger denominators for the two infinite EKL families

Write M for the group modulus, to distinguish it from the half-interval parameter of our four-AP notes. For the odd-length argument, the first ell+1 entries are distinct; for the even-length argument all k entries are distinct.

**Odd k=2ell+1>=5**, with least prime factor P^-(M)>ell+1: using exactly the EKL interval
I=[0,floor(M ell/(ell+1))]
one obtains
r_k((Z/MZ)^n) >= c_(M,k) |I|^n / sqrt(n).
This reduces the polynomial exponent of EKL Theorem 1.1 from (|I|-1)/2 to 1/2.

Proof: In a nonconstant k-row entirely in I the middle position cannot be its largest representative d. Indeed among the first ell+1 points, which are distinct by the least-prime-factor hypothesis, some two differ by an integer 0<delta<=d/ell<M/(ell+1). The index difference is in [-ell,ell]; hence the row contains the representative d+delta, since d+delta<M. This contradicts maximality. This is the rowwise obstruction used in EKL Theorem 2.2. It implies a strict scalar energy: put f(x)=k^x. In every nonconstant row,
sum_(i != ell+1) f(p_i) - (k-1)f(p_(ell+1)) > 0,
since at least one exponent is strictly larger than the middle one. The gap sums to zero on any k vectors of equal total f-energy. Chebyshev and pigeonhole yield the asserted denominator for every n.

**Even k=2ell>=4**, M=kq-1, P^-(M)>=k: use the EKL alphabet
D=[0,(k-2)q-1] union {h}, h=(k-1)q-1.
Then
r_k((Z/MZ)^n) >= c_(M,k) |D|^n / n^(min(1,(ell-1)/2)).
In particular the denominator is sqrt(n) for k=4 and n for every even k>=6, instead of n^((|D|-1)/2) in EKL Theorem 1.2.

Proof: the source's rowwise obstruction says h cannot occur at an endpoint of a nonconstant row in D. To see it, the k-1 other representatives are in the lower interval and distinct, so two differ by 0<delta<q. If h is the first point, their positive index difference (or its negative sign) gives another point at circular distance delta from h. But h is circular distance at least q from every lower digit. Reverse for the last endpoint. Thus the indicator e=1_(x=h) has row gap
sum_(2<=i<=k-1) e(p_i) - (ell-1)(e(p_1)+e(p_k))
strictly positive on rows involving h and zero otherwise. Equal e-energy excludes every nonconstant coordinate row involving h. The remaining rows lie in the lower interval, which is exactly the odd-k-1 interval of Theorem 2.2 since floor(M(k-2)/k)=(k-2)q-1. The preceding odd-length argument, applied to the first k-1 positions (or the ordinary half interval when k-1=3), supplies a second scalar function f=k^x on lower digits, with arbitrary value at h. Constant rows have zero gap. Simultaneous levels of e,f have the n^-1 bound by the same concentration argument. For k=4 Theorem A improves this to n^-1/2. QED.

## Theorem C: exact polynomial-time decision for a specified alphabet; finite certificate bound

EKL Section 4.1 asks whether the homogeneous system Ax=0 has a nonzero nonnegative integer solution. The general integer-polyhedron feasibility problem is NP-complete, as stated there, but **this particular homogeneous cone decision is a rational LP**, not a general integer feasibility problem. Indeed use the bounded feasibility system
Ax=0, x>=0, sum x=1.
If nonempty it has a rational vertex; multiply by a common denominator to get a nonzero integer solution. Conversely normalization of an integer solution gives a feasible point. This works also with the smaller reversal-reduced matrix whose columns are 2V(P). The rows P of a specified alphabet are enumerated by their first two entries (at most |D|^2 choices, each checked in O(k) group operations), and rational LP feasibility is polynomial in the explicitly represented matrix bit size. The complement yields a strict rational dual, and both answer types can be checked exactly. Searching over exponentially many possible alphabets is a different combinatorial optimization problem; no polynomial algorithm for that search is claimed.

For prime cyclic groups of order at least 5 and k=4, a concrete bound on witness size follows from the one-block gap vectors v_P=(e_a+e_d-e_b-e_c), which have Euclidean norm 2 when the four digits are distinct. If D is inadmissible and d=|D|, a minimal-support positive relation among these columns uses s<=d columns (they lie in the sum-zero hyperplane) and has one-dimensional kernel: otherwise perturb a positive relation along an independent kernel vector until some coefficient vanishes, contradicting minimality. Take s-1 independent rows of the restricted gap matrix; its primitive positive integer kernel vector is given by signed maximal minors, divided by their common gcd. Hadamard gives each coefficient <=2^(s-1). Reversal makes all four column histograms identical, and the maximum multiplicity of any digit in a column is at most the sum of coefficients, since each nonconstant row has distinct endpoints and distinct middle entries. After constant padding the balanced witness dimension is at most d*s*2^(s-1)<=d^2*2^(d-1). This is an existence bound, not a practical brute-force recommendation. It supplies explicit exact rational certificate formats and avoids reliance on floating-point LP status.

## Context and limitations

The one-dimensional alphabet construction is not a claim of the best general asymptotic base for large M. In particular Elsholtz–Proske–Sauermann (2024) and Elsholtz–Roth, arXiv:2611.40206 (2026-11-30), construct higher-dimensional three-AP-free sets with exponential coefficient above 1/2 (the latter preprint reports 0.554993); these also avoid four-APs in prime modulus. Our results resolve the stated half-interval alphabet classification and improve the denominator of the specific EKL constructions. The source's wider optimal alphabet question remains open. Scoped literature search did not identify this exact reversal-rank denominator statement, but external priority and independent review remain pending. No new original problem count.
