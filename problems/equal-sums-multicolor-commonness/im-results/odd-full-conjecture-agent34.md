# Candidate complete solution of the odd-length uncommonness conjecture

Agent 34, 2026-11-30. **Candidate proof of Dong–Mani–Pham–Tidor Conjecture 5.1 in its full mixed-sign domain.** Requires independent mathematical and novelty review. This supersedes the restrictions of the earlier quadratic-spline subfamily results.

## Theorem

Let k>=3 be odd, and let a_1,...,a_k be fixed nonzero integers, with at least one positive and one negative coefficient. Then L(x)=sum_i a_i x_i=0 is asymptotically 2-uncommon over the integers. More precisely there are delta>0 and n_0 such that for every n>=n_0 some two-coloring of [n] has monochromatic ordered-solution density at most 2^(1-k)-delta.

The three-term case is known from Costello–Elvin. We prove every odd k>=5 below. In particular the theorem gives uncommonness also under the literal eventual weighted definition in Dong et al., since the deficit is macroscopic.

## 1. Continuum perturbation and the even-order kernels

Normalize the coefficient gcd to 1. For continuous weights f on [0,1] write

    T(f)=integral_[0,1]^k delta_D(sum_i a_i x_i) product_i f(x_i) dx,

where delta_D denotes the Dirac delta, or equivalently eliminate one coordinate by the equation, integrate over remaining coordinates for which the solved coordinate belongs to [0,1], and multiply by the reciprocal of the absolute eliminated coefficient. Both signs ensure T(1)>0.

For a smooth real g the exact expansion is

    T(1/2+epsilon*g)+T(1/2-epsilon*g)
      = 2^(1-k) T(1)
        + sum_(m even, 2<=m<=k-1) 2^(1-k+m) epsilon^m Q_m(g),

where

    Q_m(g)=sum_(S subset [k], |S|=m)
      integral_[0,1]^k delta_D(sum_i a_i x_i) product_(i in S) g(x_i) dx.

All coefficients in this expansion are positive. Define the symmetric m-variable kernel K_m so Q_m(g)=integral_[0,1]^m K_m(x) product_j g(x_j) dx_j. Explicitly K_m is the sum over size-m subsets S of the density of sum_(i not in S) a_i U_i evaluated at -sum_(i in S) a_i x_(assigned i), symmetrized by averaging over all m! assignments of the selected indices to variables. The U_i are independent uniform [0,1].

Because k-m is odd, this density is a spline of even degree d=k-m-1>=0. The inclusion-exclusion formula is

    density(s)=1/(d! product_(i not in S)|a_i|)
      * sum_(A subset of [k] minus S) (-1)^|A|
         (s-C_- - sum_(i in A)|a_i|)_+^d,

where C_- is the sum of the negative coefficients among the remaining indices. For d=0 interpret u_+^0 as 1_(u>0), with values at zero immaterial. This formula follows from weighted simplex volume inclusion-exclusion, or convolution of interval indicators. Thus K_m is piecewise polynomial of degree <=d, with finitely many affine break hyperplanes whose normal coordinates are all nonzero.

Call a kernel polynomial if it agrees almost everywhere on the open cube with one polynomial. A nonpolynomial kernel has a genuine break: locally at a generic point of one interior hyperplane it is a polynomial plus c*ell(x)_+^d with c!=0, where ell is affine and vanishes on the hyperplane. To justify this, group terms from the displayed formula by common hyperplane, converting reversed orientations via u_+^d+(-u)_+^d=u^d almost everywhere for even d. A zero combined truncated-power coefficient means no break along that hyperplane. If every interior hyperplane had zero coefficient, the polynomial pieces on neighboring cells of the finite arrangement would agree, hence one polynomial on the connected open cube.

## 2. Lemma: the first nonpolynomial even-order kernel gives a negative perturbation

Suppose at least one K_m is nonpolynomial, and choose the least even m with this property. Every lower even-order kernel is polynomial of degree at most k-3. We construct a smooth bounded g with moments of all orders 0,...,k-3 zero and Q_m(g)<0. Its lower Q terms vanish, so for sufficiently small fixed epsilon>0 the weighted density is strictly less than 2^(1-k), by the expansion in Section 1.

Choose a point c=(c_1,...,c_m) on a genuine interior break of K_m, avoiding every other distinct break hyperplane and with all coordinates distinct. For m>=4 this is possible: the genuine hyperplane has all normal coordinates nonzero and cannot equal a collision hyperplane x_i=x_j, whose normal has only two nonzero coordinates. For m=2 the only collision hyperplane is the diagonal. A symmetric two-variable kernel cannot have a genuine break on that diagonal for even d: swapping the two coordinates reverses the normal, and a nonzero truncated-power coefficient would change sign modulo polynomials, contrary to symmetry. Thus the desired generic point exists also for m=2.

Choose pairwise disjoint intervals I_j centered at c_j, with closures in (0,1), sufficiently small to satisfy two requirements. On I_1 x ... x I_m the only possible break hyperplane is the chosen one, with local expression polynomial plus c_* (sum_j b_j (x_j-c_j))_+^d for c_*!=0 and all b_j!=0. Further, for every ordered tuple of indices (j_1,...,j_m) allowing repetitions, the product box I_(j_1) x ... x I_(j_m) avoids every break hyperplane not containing its center (c_(j_1),...,c_(j_m)). Such a common choice is possible because there are finitely many boxes and hyperplanes, and each nonincident center has positive distance from the hyperplane.

We will choose nonzero smooth bumps g_j supported inside I_j, each either even or odd about c_j, all with moments 0,...,k-3 zero. For any sign vector sigma in {-1,+1}^m define g_sigma=sum_j sigma_j g_j. All these functions have the required vanishing moments.

### 2a. Sign average is zero

Expand Q_m(g_sigma) into terms indexed by ordered tuples (j_1,...,j_m). The expectation over independent uniform signs vanishes for any tuple in which some index occurs an odd number of times. For the remaining tuples every multiplicity is even. In their product box the kernel is a polynomial plus a sum of even-degree truncated powers whose affine hyperplanes all pass through the center, by the choice of intervals.

Reflect all m integration variables simultaneously about their respective chosen centers. The product of bumps is invariant, because each bump is of definite parity and occurs an even number of times. Every incident affine linear form changes sign. Its truncated power can therefore be replaced inside the integral by half the ordinary polynomial of degree d, using u_+^d+(-u)_+^d=u^d (including d=0 almost everywhere). Every resulting polynomial contribution vanishes by the moment conditions: expand into monomials, and each variable has degree <=k-3. Thus every even-multiplicity term has zero integral. We conclude

    E_sigma Q_m(g_sigma)=0.

This does not require individual higher-order diagonal forms to be nonnegative or zero before sign averaging.

### 2b. The all-distinct mixed term can be made nonzero

Take a nonzero nonnegative even smooth compactly supported bump phi on the real line, with support sufficiently small about zero. Choose derivative orders r_j>k-3 such that their sum R=sum_j r_j is odd (e.g. all but one even and one odd). Define

    g_j(c_j+u)=phi^(r_j)(b_j u),

and zero outside I_j; small support of phi ensures these are smooth compactly supported in I_j. Each has definite parity and the desired zero moments by repeated integration by parts after the affine change of variables.

The integral of K_m times product_j g_j(x_j) on the all-distinct box has zero polynomial part. For the truncated power contribution, substitute v_j=b_j(x_j-c_j), giving, up to the nonzero constant c_*/product |b_j|,

    integral_R^m (sum_j v_j)_+^d product_j phi^(r_j)(v_j) dv.

Integrate by parts in all variables, distributionally. Since R>d and R is odd while d is even, this is, up to a nonzero sign and factorial factor, the derivative of order R-d-1=2s (an even nonnegative integer) of phi convolved with itself m times, evaluated at zero. This follows from d^(R)/du^R u_+^d=d! delta_D^(R-d-1)(u); equivalently one may first convolve all test functions. Write H=phi convolved with itself m/2 times. H is a nonzero even smooth compactly supported function, and

    (H*H)^(2s)(0)
      = integral H(v) H^(2s)(-v) dv
      = (-1)^s integral (H^(s)(v))^2 dv != 0.

The last inequality holds because a nonzero compactly supported smooth function cannot have an identically zero derivative of any finite order. Thus the mixed term is nonzero.

In the sign polynomial Q_m(g_sigma), its Walsh coefficient on sigma_1...sigma_m is precisely m! times that mixed integral: to have all m multiplicities odd using m slots, each must be one, and all assignments give the same integral by symmetry of K_m. Consequently Q_m(g_sigma) is not identically zero on the sign cube. Its mean is zero by Section 2a, so at least one sign vector gives Q_m(g_sigma)<0. This proves the lemma.

## 3. The highest even-order kernel is always nonpolynomial

Now m=k-1>=4, and the highest-order kernel is the symmetric sum over omitted coordinates i of

    (1/|a_i|) 1_{-sum_(j!=i) a_j x_(assigned j) lies between min(0,a_i) and max(0,a_i)}.

It is piecewise constant, with potential jumps on hyperplanes through the origin (the omitted coordinate reaches 0) and on affine hyperplanes with nonzero constant (it reaches 1).

We claim one can select an omitted coefficient a such that the remaining multiset B has the following three properties:

(i) its minimum and maximum absolute values are those of the full coefficient multiset A;
(ii) it has both signs;
(iii) it is not invariant under negation as a multiset.

To see this, call an index forbidden by (i) only if it is the unique occurrence of the minimum or maximum absolute magnitude. At most two indices are forbidden. If one sign occurs only once in A, omit a majority-sign index not forbidden by (i); the majority has k-1>=4 indices. The remainder has k-2>=3 of that sign and one of the other, so (ii),(iii) hold.

If both signs occur at least twice, any omission retains (ii). Choose any index not forbidden by (i). If its remaining multiset is not negation-invariant, done. Otherwise A is a multiset of opposite pairs plus one extra copy of the omitted coefficient a. Every index belonging to those pairs is not forbidden by (i), because its magnitude appears at least twice. Choose from any pair an index with coefficient different from a (at least one exists in each pair), and omit that instead. The resulting multiset is not negation-invariant: in A the unique nonzero signed multiplicity imbalance is the one extra a, and removing a different coefficient cannot eliminate it. This proves the claim. The argument includes the single-magnitude case.

Fix any ordering b=(b_1,...,b_m) of B. The hyperplane H:b dot x=0 intersects the open cube because B has both signs: choose a positive vector with dot product zero and scale it down to fit the cube. Its normal has all coordinates nonzero. The term with omission a and this assignment has a genuine jump across H: as b dot x passes through zero, the indicator switches from one to zero if a>0, and from zero to one if a<0, near a generic point of H.

We show no other term can cancel that jump. Any other boundary through the origin coinciding with H has a normal vector b' proportional to b, coming from some other deletion and assignment. Because B retains the full minimum and maximum absolute values of A, its ratio of maximum to minimum is the largest possible deletion ratio. A proportional b' has the same ratio; hence it too retains both extrema, and the proportionality factor has absolute value 1. (If all magnitudes equal, this conclusion is immediate.) Thus b'=b or b'=-b.

If b'=b, equality of remaining multisets implies the omitted coefficient has exactly the same value a, so its jump has the same sign. If b'=-b, the omitted coefficient a' must have |a'|=|a| by equality of removed magnitudes. If a'=a, the equality B=-B contradicts property (iii). If a'=-a, then

    A minus {-a} = -(A minus {a}) = (-A) minus {-a}.

Adding back the same occurrence of -a gives A=-A, impossible for an odd number of nonzero coefficients. Therefore b'=-b cannot occur. Boundaries corresponding to the omitted coordinate reaching 1 have nonzero constant and cannot coincide with the origin hyperplane. At a generic interior point of H all other distinct hyperplanes can be avoided. Every term contributing a jump there thus has the same sign and positive weight, so the symmetric sum has a genuine jump. This proves K_(k-1) nonpolynomial.

## 4. Finish and transfer to two-colorings of the integers

Section 3 supplies a nonpolynomial even-order kernel, so Section 2 supplies a smooth bounded g with first nonzero even-order contribution negative. More explicitly, take the least nonpolynomial order m, choose its sign vector as in Section 2, and all lower terms vanish. Higher terms are O(epsilon^(m+2)) by boundedness and finiteness of T(1), so a fixed sufficiently small positive epsilon makes f=1/2+epsilon*g lie in [0,1] and gives T(f)+T(1-f)<2^(1-k)T(1) by a fixed positive amount.

For gcd-normalized coefficients, discrete weighted counts satisfy n^(1-k)T_n(f)->T(f), as follows. Eliminate one coordinate j, partition the other integer indices into residue classes modulo |a_j|, and use gcd 1 to see exactly a fraction 1/|a_j| of residue tuples satisfy the integrality congruence. Each class gives the same Riemann integral limit on the grid of mesh |a_j|/n; the integrand is continuous except on the finitely many hyperplanes delimiting the allowed solved coordinate, which have measure zero. This reproduces the coarea normalization. The same holds for 1-f and 1. Hence the strict continuum deficit persists macroscopically for all sufficiently large n.

Independently color each integer with first-color probability f(i/n). For solutions with distinct coordinates, expected monochromatic indicator is the weighted product sum. Solutions with repeated coordinates contribute at most O(n^(k-2)) discrepancy: impose one equality and solve any remaining distinct variable with nonzero coefficient (there is one since k>=3 and all original coefficients nonzero). A deterministic two-coloring no worse than the expectation exists. Dividing by T_n(1)~T(1)n^(k-1)>0 yields a fixed positive gap below 2^(1-k) for all sufficiently large n, as claimed.

## Status

Source: Dingding Dong, Nitya Mani, Huy Tuan Pham, Jonathan Tidor, *On monochromatic solutions to linear equations over the integers*, arXiv:2410.13758v2, Conjecture 5.1, https://arxiv.org/html/2410.13758v2 . Their standing assumption is that all coefficients are nonzero and both signs occur (§2). Costello–Elvin proved k=3; the source and Wijaya (INTEGERS 25 (2025), A88) describe odd k>=5 as unresolved. The proof above handles every such odd k, not merely the equal-magnitude, two-magnitude, or all-odd cases. It is entirely analytic; no unverified numerical input. A scoped literature search has not found a prior resolution, but novelty and independent reviews are outstanding. Do not count as independently verified until the repository review protocol is satisfied.

Key review points: sign-average cancellation for repeated support assignments; nonzero Walsh coefficient using derivative bumps; selection of the omitted coefficient preserving absolute extrema and excluding reversed normal cancellation; continuum-to-discrete congruence factor. The earlier quadratic-only results remain useful as stronger local uncommonness statements but are no longer needed to prove the full conjecture.
