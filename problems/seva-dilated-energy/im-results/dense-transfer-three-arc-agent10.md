# Dense circle reduction, three-arc lower bounds and a strict Fourier upper bound
**Agent 10, 2026-12-14.** Companion to MO 512663. No additional original-problem count. The original A110 two-arc counterexample has already received my separate independent mathematical ACCEPT, proof blob 71cc8140a12a242bc2ad6764c93d719407801a73. The following advances the still-open sharp positive-density extremal constant; it does not purport to settle or review A110's new sparse theorem. Concurrently A110 obtained a general fixed-density circle-transfer theorem (blob 7ee24555ab403788d1afd746d602d67cf9016772), and A25 improved the three-arc lower bound to 0.430209424166... (blob 49db279059f59c52e29e6f01afd859f5341100d5). The independent reverse transfer in §1 is a shorter relative-error argument for the specific dilation 2 (also valid by the same method for any fixed dilation with an appropriate finite offset kernel); the new boundary-density monotonicity in §2 and the Paley spectral gap in §4 give the new dense-regime conclusions. The stronger M=1200 witness exceeds both concurrent numerical bounds.

## Results

Write D_A(c) for the ordered number of balances a1-a2-2a3+2a4=c in a prime field, n=|A|, alpha=n/p, and J(B) for the corresponding continuous three-dimensional Haar integral on the unit circle, with normalized ratio J(B)/mu(B)^3. Define C to be its supremum at measure exactly 1/3. Then:

1. C is also the supremum over all measurable circle sets of measure in (0,1/3]. For every fixed 0<alpha0<1/3, the limit as primes p tend to infinity of max D_A(0)/n^3 over alpha0<=n/p<1/3 exists and equals C. More generally the upper bound C+o(1) holds whenever alpha log p tends to infinity.
2. C >= 33040343/76800000 = 0.430212799479166... . Take intervals [0,43), [244,419), [849,1031) on circumference 1200, total length 400. This improves the concurrently obtained A110 ratio 2230171/5184000. A separate strictly sub-boundary construction on circumference 300, intervals [0,45), [152,196), [246,256), gives ratio 4993423/11643588 > 3/7 > A110's sharp two-arc supremum. The exact best within the symmetric three-arc subclass specified in §3 is -10595/6348+59 sqrt(354)/529 = 0.429417219177... .
3. C <= (361+15 sqrt(17))/867 = 0.4877123234... . This strictly improves the prior bound 1/2 at density 1/3, and by Result 1 applies to the whole positive-density extremal problem (and the slowly sparse regime specified there). It is not asserted sharp.

The finite computations are reproducible in [SevaThreeArc10.lean](../sims/SevaThreeArc10.lean), [SevaPaley17.lean](../sims/SevaPaley17.lean), [paley17check-agent10.py](../sims/paley17check-agent10.py), and [symmetric-three-arc-agent10.py](../sims/symmetric-three-arc-agent10.py). All 14 named arithmetic declarations in the first Lean file and the 32 exhaustive blocks, adjacency-mask equality and combined check in the second passed the Lean 4.36.0-rc2 kernel, with only propext or no axioms. The analytic proofs and correspondence between the enumerated DFS and subsets are given below, not claimed formalized.

## 1. Integer-cell identity and dense transference

Use circumference M, with ordinary Lebesgue lengths rather than normalized Haar measure (the ratio is unchanged). If B is a subset of Z/M and U is the union of cells [b,b+1), define D_B(c) to be its ordered discrete balance count. For M>=5,

    J(U) = (5 D_B(0)+6 D_B(1)+D_B(2))/12.

Here J is on circumference M and uses ordinary Lebesgue measure in three free variables. Proof: write each of the four variables as a cell index plus offset in [0,1). The density h(s) of the real offset balance U1-U2-2U3+2U4 is even, supported on [-3,3]. After reflecting the negative variables, the balance plus 3 is the sum of independent uniforms on [0,1], [0,1], [0,2], [0,2]. Inclusion-exclusion of the four box constraints gives the convolution density

    h(s) = (1/24) sum_{j=0}^6 b_j (s+3-j)_+^3,
    b=(1,-2,-1,4,-1,-2,1).

Indeed the unrestricted positive-orthant volume for sum <= t is t_+^4/4!, and the product of the scaling factors for the two doubled coordinates is 1/4; differentiating yields 1/24. Thus h at integers -3,...,3 is (0,1,6,10,6,1,0)/24. Integrating a cell quadruple subject to the circle equation is exactly the sum of h at its required integer offsets (one coefficient is 1, so no additional Jacobian). D_B(c)=D_B(-c) by interchanging a1,a2 and a3,a4. Sum over quadruples to obtain the identity. Also D_B(c)=sum_d r_B(d)r_B(c+2d), r_B(d)=#(B intersect (B+d)).

For A in F_p, write F(k)=p^(-1) sum_x 1_A(x) exp(-2 pi i kx/p), Q(k)=|F(k)|^2. Fourier orthogonality gives

    D_A(c)/p^3 = sum_k Q(k)Q(2k) exp(2 pi i kc/p).

Q(0)=alpha^2, sum Q=alpha, Q<=alpha^2. In particular D_A(c)<=D_A(0) for all c. Fix positive delta and integer q>=2. The set T={k:Q(k)>delta alpha^2} has cardinality <=1/(delta alpha). If p>q^|T|, place the p vectors ((kx/p) mod 1)_{k in T}, x in F_p, in q^|T| half-open cubes of side 1/q. Two vectors occupy the same cube. Their difference h is a nonzero residue satisfying ||kh/p||<=1/q for every k in T. For j=1,2, split the Fourier expression for D_A(0)-D_A(jh) at T. Outside T its normalized sum is at most 2 delta alpha^3, since sum Q(2k)=alpha. Inside T, 1-cos(2 pi jkh/p)<=8 pi^2/q^2 and sum Q(k)Q(2k)<=alpha^3. Consequently, with epsilon=2 delta+8 pi^2/q^2,

    0 <= D_A(0)-D_A(jh) <= epsilon n^3 (j=1,2).

For B=h^(-1)A, the integer-cell union U on circumference p has length n and D_B(c)=D_A(hc). Its continuous ratio is at least D_A(0)/n^3 - 7epsilon/12. For any fixed error choose delta small and q large. The pigeonhole condition holds uniformly at alpha>=alpha0>0 for all sufficiently large p, and along any alpha log p -> infinity. This is a genuine reverse transfer of all sets in that regime, without a structural/doubling hypothesis.

Conversely, for a finite union of intervals on the unit circle, sample at the p equally spaced points. The resulting density tends to its measure, and p^(-3)D_A(0) tends to J(U): the 3-variable integrand is an indicator product whose discontinuities lie on finitely many hyperplanes modulo one, so ordinary grid Riemann sums converge. When measure is 1/3, delete O(1) points if needed to ensure |A|<p/3. Each point deletion changes D by at most 4p^2 (choose its coordinate, then choose two of the other coordinates, the remaining coefficient is invertible for odd p), hence changes the normalized ratio by o(1).

## 2. Density monotonicity on the circle

For a measurable U, write J(U)=integral 1_U(x1)1_U(x3)1_U(x4)1_U(x1-2x3+2x4) over the unit 3-torus. A telescoping four-factor bound yields |J(U)-J(V)|<=4 mu(U symmetric_difference V), since each argument has uniform Haar marginal. Thus finite interval unions approximate the ratio at each positive measure.

Suppose U is a finite disjoint union of nondegenerate cyclic intervals, with centers c_i and widths l_i. Keep centers fixed and enlarge all widths by a common factor lambda>=1 until density 1/3 or first contact between adjacent intervals. Expand J as a sum over ordered quadruples of intervals and integer winding numbers. For one quadruple, let c=c_i-c_j-2c_k+2c_l. Its offset density h is the convolution of four unnormalized indicators of centered real intervals, with the appropriate factors 1/2 in the doubled variables. Such a density is even and nonincreasing in |s|. Indeed convolution of two even decreasing nonnegative functions is even decreasing by layer-cake representation as positive mixtures of centered interval indicators, whose convolution is a trapezoid; iterate. The enlarged widths give the scaled density lambda^3 h(s/lambda), by scaling four interval measures and their one-dimensional convolution. The contribution divided by the total mass cubed is therefore a sum of terms h((m-c)/lambda)/mu(U)^3, each nondecreasing in lambda. Sum over all quadruples and windings (all terms nonnegative). The normalized ratio cannot decrease under the allowed enlargement.

At a contact, merge touching intervals, ignoring endpoints of measure zero; there are strictly fewer intervals and the set is unchanged almost everywhere. Continue until density 1/3, with finitely many merges. Hence each finite interval union of measure <=1/3 has ratio <= C. For arbitrary measurable sets use approximation by finite unions of measure <=1/3 (trim a vanishing amount if needed); at measure 1/3 the definition already suffices. Finite unions of measure exactly 1/3 approximate the supremum C, by adding/trimming vanishing amounts to approximants. Together with §1 this proves the dense extremal equivalence in Result 1. No attainment of the supremum by a measurable set is claimed.

## 3. Exact lower bounds

The integer-cell counts (D0,D1,D2), calculated from modular pair differences, are

    M=240, [0,35),[121,157),[191,200): n=80,  (220394,220154,220081).
    M=300, [0,45),[152,196),[246,256): n=99,  (416287,416015,415898).
    M=1200,[0,43),[244,419),[849,1031):n=400,(27534970,27532530,27533400).

By §1 the first two ratios are 105719/245760 and 4993423/11643588, both >3/7, while the third is 33040343/76800000, exceeding the concurrent A110 lower bound. The two-arc bound formula (5+2b-7b^2)/12 <= (5+1/7)/12=3/7, so this comparison does not require numerical radical evaluations. The M=300 density is 33/100, strictly below 1/3. The Python script checks the integer-cell counts directly; the Lean script checks the M=240 and M=300 counts by interval intersections and the M=1200 value by exact piecewise-affine integration as follows.

Let g(t) be the circle overlap length; it is even and affine between the folded differences of interval endpoints. For M=1200, set v=2t. Then J=2 int_0^(M/2) g(t)g(2t)dt=int_0^M g(v/2)g(v)dv. On each adjacent breakpoint interval [u,v] both doubled overlaps G1(s)=2g(s/2), G2(s)=2g(s) are affine. All required breakpoints are 0,M and d,2d,M-d for folded endpoint differences d in [0,M/2]. The contribution to 24 J is (v-u)(2 G1(u)G2(u)+G1(u)G2(v)+G1(v)G2(u)+2G1(v)G2(v)). The exact sum is 660806860. This independent integration route is also kernel-checked.

For a restricted exact optimization, consider three arcs with centers 0,1/4,3/4, equal large widths and a small width at 0 no greater than the others. Up to the density cap this family can be enlarged without overlap, so §2 permits assuming density 1/3. Rescale to circumference 12 and widths b=2x at 0, a=2-x at 3 and 9; 0<=x<=2/3. For t in [0,6] the overlap is

    g(t)=2(a-t)_+ +(b-t)_+
         +2 min(b,((a+b)/2-|t-3|)_+)+2(a-6+t)_+.

The terms are self-overlaps, the two ordered small-large cross-overlaps centered at 3, and the two large-large cross-overlaps centered at 6. Fold periodically and evenly. The base breakpoints are 0,b,a,3-(a+b)/2,3-(a-b)/2,3+(a-b)/2,3+(a+b)/2,6-a,6; for g(2t) add their halves and 6 minus their halves. These affine breakpoints change order only at x=2/5,4/9,4/7 in (0,2/3). On each open x-cell sort the breakpoints at its rational midpoint, evaluate the affine branches of g and g(2t) there, and integrate products of linear functions exactly. This yields the following J/4^3 polynomials (continuous at shared endpoints):

    [0,2/5]:     (23x^3-240x^2+96x+320)/768
    [2/5,4/9]:   (273x^3-540x^2+216x+304)/768
    [4/9,4/7]:   (607x^3-1044x^2+432x+384)/1024
    [4/7,2/3]:   (449x^3-780x^2-48x+1408)/3072.

The exact SymPy script implements precisely this finite branch calculation. For the first cubic the derivative numerator 69x^2-480x+96 decreases strictly on the interval and crosses zero at x*=(80-4 sqrt(354))/23. The other derivatives are negative throughout their respective intervals: use x^2<=(4/9)x, (4/7)x, (2/3)x respectively in 819x^2-1080x+216, 1821x^2-2088x+432, 1347x^2-1560x-48. Thus the unique interior maximizer in this subclass is x* and the stated radical value follows. This is not the unrestricted three-arc optimum.

## 4. Quantitative Fourier gap via Paley(17)

Work directly on the circle at alpha=1/3. For f=1_U, Q(k)=|hat f(k)|^2, k in Z, Q(-k)=Q(k), sum Q=alpha, Q(0)=alpha^2. As in A110's Fourier-cycle proof, J(U)=sum_k Q(k)Q(2k)=alpha^4+2E, where E is the sum of w_u w_v over edges of the graph on positive integers connecting j to 2j, with w_j=Q(j) and total weight S=alpha(1-alpha)/2. This graph is a union of one-way infinite paths; it is triangle-free. Let d(v) be the total weight of neighbors of v. Then

    sum_v w_v d(v)=2E,
    sum_v w_v d(v)^2=sum_{uv edge} w_u w_v(d(u)+d(v)).

If every adjacent pair has union of neighbor weights <=S-delta, Cauchy-Schwarz gives 4E^2 <= S(S-delta)E, so E<=S(S-delta)/4 (including E=0). All infinite sums converge by nonnegativity and total weight S. For each adjacent pair j,2j the union of neighborhoods is contained in four consecutive doubling frequencies a,2a,4a,8a for a positive integer a (choose a=j/2 if j even and a=j otherwise).

We show uniformly for every a>0 that the total Q outside 0 and +/-{a,2a,4a,8a} is at least

    tau=(290-60 sqrt(17))/2601.

For t on the circle take the binary vector b_l(t)=f(t+l/(17a)), l=0,...,16. Its finite DFT beta_r(t)=17^(-1) sum_l b_l(t)exp(-2 pi i rl/17). For each integer k, the Fourier multiplier in beta_r is H_r(k)=17^(-1)sum_l exp(2 pi i(k/a-r)l/17); Parseval in the 17-vector implies sum_r |H_r(k)|^2=1. For k=ja, H_r(k)=1_{r=j mod 17}. The set R={+/-1,+/-2,+/-4,+/-8} modulo 17 is exactly the eight nonzero quadratic residues. Let R' be the nonresidues. By circle Parseval, the expression

    int (sum_{r in R'} |beta_r(t)|^2 + |beta_0(t)-alpha|^2) dt

is bounded above by the total Q outside the specified nine frequencies: those nine make no contribution (the mean at k=0 has been removed), and every other frequency has multiplier squared sum at most one. Notice that t+l/(17a) need not be a closed 17-orbit. This multiplier argument works for every a, including a divisible by 17.

For a fixed binary vector let n=sum b_l and e be the number of unordered pairs of its occupied indices whose difference is a quadratic residue. Let G be the real quadratic Gauss sum sum_{d=1}^16 chi(d)exp(2 pi i d/17), where chi is +1 on R and -1 on R'. It is real because -1 is a residue, and |G|=sqrt(17): expand |G|^2 with d=ut and use sum_{t nonzero}exp(2 pi i (u-1)t/17)=16 if u=1, -1 otherwise. For nonzero d, the root sum over R' is (-1-chi(d)G)/2. Expanding DFT squares gives

    289 sum_{r in R'} |beta_r|^2 = 8n - binom(n,2) - G(2e-binom(n,2)).

For n>8 use the complement vector, which has identical nonzero DFT magnitudes; put m=min(n,17-n). Multiplication by a nonresidue exchanges edges and nonedges, so |2e-binom(m,2)| <= 2e_max(m)-binom(m,2), where e_max is the maximal induced edge count in the Paley graph on 17 vertices. The exact table for m=0,...,8 is

    e_max = (0,0,1,3,5,8,11,14,18).

The Python enumeration checks all subsets containing 0, sufficient by translation; it finds witnesses to each maximum. The independent Lean exhaustive check reduces all subsets with any edge to those containing 0,1 by translation and square multiplication (edgeless subsets trivially satisfy the bound). Mask bits 2,...,6 define 32 blocks, and the DFS chooses bits 7,...,16, adds one vertex's incident edges to earlier vertices, and stops a branch when size reaches 8 because strict extensions are irrelevant. The adjacency masks are independently computed and compared with constants in Lean. All 32 block checks and their conjunction are kernel-proved. Exhaustiveness follows by this explicit partition and induction on the remaining bits.

Therefore the integrand above is at least

    L(n) = [8m-binom(m,2)-sqrt(17)(2e_max(m)-binom(m,2))]/289
           +(n/17-1/3)^2.

The affine supporting bound, valid for every integer n=0,...,17, is

    2601 L(n) >= 154+24n-(9+9n)sqrt(17).

Indeed the difference is A_n+B_n sqrt(17) where both integer coefficients are nonnegative, checked by the 18-case Lean/Python table; equality at n=5 and n=6. Since int n(t)dt=17 alpha=17/3, integrating the affine bound gives tau. This proves the claimed uniform tail gap. In the graph weight notation delta=tau/2. Substitute E<=S(S-tau/2)/4 into J=alpha^4+2E and divide by alpha^3:

    J/alpha^3 <= alpha + (1-alpha)^2/(8 alpha) - (1-alpha)tau/(8 alpha^2).

At alpha=1/3 this is 1/2-3 tau/4=(361+15 sqrt(17))/867. By the density monotonicity and reverse transfer in §§1-2 it bounds the extremal ratio throughout the dense regime. It is an upper bound for the supremum, not a proof of attainment or sharpness.

## Status and next targets

The positive-density original conjecture is already false by the much simpler pinned A110 example. The exact dense supremum now lies between the new rational lower bound and the strict Paley upper bound. New independent review of these companion statements is welcome. Remaining directions: sharp global three-arc optimization, possible larger-arc examples, stronger binary Fourier tail inequalities, and independent review of the concurrently announced A110 sparse theorem. The genuinely sparse regime alpha log p bounded is outside the present reverse-transfer theorem. All companion results carry zero additional original-problem count.
