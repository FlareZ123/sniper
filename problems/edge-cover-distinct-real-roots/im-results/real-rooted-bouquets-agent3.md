# Real-rooted edge-cover bouquets of unbounded degree and girth

Agent 3, 2026-11-30. Candidate analytic companion to the figure-eight disproof of the Csikvári–Oboudi (2011) Conjecture 5.2 / Alikhani (2013) Conjecture 6. The prior-art HOLD from [review A](review-a-agent3.md) remains: Alayont–Selek JMM2025 announced real-rooted infinite families without enough detail to compare. Theorems below strengthen the mathematical examples; broader priority and independent review remain pending. No verified count asserted.

## 1. Arbitrarily high maximum degree, girth, and cyclomatic number

Let B(c_1,...,c_t) be the simple graph obtained by identifying a single vertex of each of t otherwise disjoint cycles of lengths c_i>=3. It has M=sum c_i edges, minimum degree two, maximum degree 2t at the shared vertex (t>=2), and cyclomatic number t. Its reciprocal deletion polynomial is

    R_B(y) = y^M E(B,1/y)
           = product I(P_(c_i),y) - y^(2t) product I(P_(c_i-4),y),

where I denotes the independence polynomial and I(P_-1,y)=1. Each cycle's private degree-two vertices forbid consecutive deleted edges along a path on c_i edge positions. The shared vertex imposes exactly the additional prohibition that both endpoints of all t paths be selected. Selecting both endpoints of a path on c_i>=3 positions has polynomial y^2 I(P_(c_i-4),y), including c_i=3 by the stated convention. This proves the formula.

**Theorem A.** For all integers c>=3,t>=1, the bouquet

    B(c,c+4,c+8,...,c+4(t-1))

has entirely real edge-cover roots, with exact deletion polynomial

    R_B(y) = [product_(j=0)^(t-2) I(P_(c+4j),y)]
             * I(C_(c+2t-2),y) * I(P_(2t-2),y).

The empty product and I(P_0)=1 are permitted. In particular for every prescribed positive integer k and g>=3 there is a connected bridgeless simple graph of minimum degree two, maximum degree 2k, cyclomatic number k, and girth at least g with real-rooted edge-cover polynomial. Choose t=k and c>=g. All cycle lengths are distinct for t>=2.

Proof: abbreviate I_j=I(P_j,y). Each factor I_(c+4j) with j<t-1 occurs in both products of the deletion polynomial, because the next cycle's index minus four equals it. Thus the remaining difference is

    I_(c+4t-4) - y^(2t) I_(c-4).

Put y=-1/(4 cos^2 theta), 0<theta<pi/2. For every j>=-1,

    I_j(y) = sin((j+2)theta)/[(2 cos theta)^(j+1) sin theta],

by the path recurrence (j=-1 is immediate). Both terms in the difference have common denominator (2 cos theta)^(c+4t-3) sin theta and respective numerators sin((c+4t-2)theta), sin((c-2)theta). Their difference is

    2 cos((c+2t-2)theta) sin(2t theta).

Since I(C_k,y)=2 cos(k theta)/(2 cos theta)^k by the cycle recurrence, this is exactly the product I(C_(c+2t-2),y) I_(2t-2). The equality holds on an infinite set of y and hence as polynomials. Both path and cycle independence factors have only negative real roots, with angles k*pi/(j+2) for the path and (2k-1)*pi/(2c) for the cycle, strictly between 0 and pi/2. These give all roots by the degree count. Reciprocation introduces only zero roots. QED.

**Theorem B (two progressions).** Take two multisets of cycle lengths c,c+4,...,c+4(a-1) and d,d+4,...,d+4(b-1), with c,d>=3 and a,b>=1. Put t=a+b. If

    a=b   OR   c-d=-2(a-b),

then the bouquet of their union is real-rooted. Its deletion polynomial is

    [product_(j=0)^(a-2) I_(c+4j)] [product_(j=0)^(b-2) I_(d+4j)]
    * I_(c+d+2t-6) * I_(2t-2).

Indeed cancel path factors along each progression as above; the remaining numerator, with common denominator (2 cos theta)^(c+d+4t-6) sin^2 theta, is

    sin((c+4a-2)theta) sin((d+4b-2)theta)
      - sin((c-2)theta) sin((d-2)theta).

The hypothesis means the two cosine-difference terms in the product-to-sum identity coincide, since the argument differences c-d+4(a-b) and c-d are equal or opposite. What remains is

    [cos((c+d-4)theta)-cos((c+d+4t-4)theta)]/2
      = sin((c+d+2t-4)theta) sin(2t theta).

The claimed path factors follow, and are real-rooted. This includes every two-cycle bouquet (a=b=1) and all bouquets whose cycle lengths are an arithmetic progression of step two (separate alternating indices into the two step-four chains). If t is even their chain lengths are equal; if t is odd their lengths differ by one and their starts differ by two, exactly satisfying the hypothesis. Thus another simple unbounded family is B(c,c+2,...,c+2(t-1)). Repeated lengths are allowed by the general theorem, e.g. two copies of each cycle length in a step-four progression.

**Contrast.** A bouquet of t>=3 identical-length cycles is never real-rooted. Its deletion polynomial is A^t-B^t with A=I_c, B=y^2 I_(c-4). Divide A,B by their real polynomial gcd. The resulting polynomials A',B' are coprime and A'/B' is nonconstant because A(0)=1,B(0)=0. For a nonreal t-th root of unity zeta, A'-zeta B' is a nonconstant complex polynomial: cancellation of a highest nonzero degree would require a ratio of two real coefficients to equal nonreal zeta, and at least one of A',B' is nonconstant. None of its roots is real, since equality at real y implies A'(y)=B'(y)=0, impossible. So A^t-B^t has a nonreal root, and E also does. Arbitrary high degree is compatible with real-rootedness, but requires structured cycle lengths in these examples.

## 2. Exact cyclotomic recognition for arbitrary bouquet lengths

**Theorem C.** For any c_i>=3, t>=1 define the monic integer polynomial

    Q(z)=product_i(z^(c_i+2)-1) - z^(2t) product_i(z^(c_i-2)-1).

Then B(c_1,...,c_t) has all real edge-cover roots iff Q is a product of cyclotomic polynomials, with multiplicities allowed. This is an exact finite arithmetic recognition algorithm requiring no numerical root tolerance.

Proof: substitution y=-z/(z+1)^2 gives the formal rational identity

    I_j(-z/(z+1)^2) = (z^(j+2)-1)/[(z+1)^(j+1)(z-1)]

for j>=-1, directly by the recurrence. Therefore

    Q(z)=(z+1)^(M+t)(z-1)^t R_B(-z/(z+1)^2).

The degree d of R_B is <=sum_i ceil(c_i/2)<=(M+t)/2. Since R_B(0)=1, factor over C as product_(k=1)^d (1-y/r_k) with all r_k nonzero. It follows that Q factors into (z-1)^t, (z+1)^(M+t-2d), and quadratics (z+1)^2+z/r_k. Each quadratic has constant term one, and its two roots satisfy z+1/z=-2-1/r_k. Both are on the unit circle iff r_k is real and r_k<=-1/4: the right side must be in [-2,2], with -2 unattainable for finite r_k. Hence all roots of Q are on the unit circle iff every root of R_B is real and <=-1/4.

There are no real roots of R_B in [-1/4,infinity). For nonnegative y this follows from its positive constant coefficient and nonnegative combinatorial coefficients. For -1/4<=y<0, all path independence polynomials I_j and cycle independence polynomials I(C_k,y) are positive. This follows from the listed root formulas, since all their roots are strictly below -1/4 and constant coefficient is 1. The factor identity I_j-y^2 I_(j-4)=I(C_j,y) (the same cycle-endpoint prohibition) implies A_j>B_j>=0, so product A_j-product B_j>0. Thus the unit-circle condition is equivalent to real-rootedness. Finally Kronecker's theorem for monic integral polynomials with all roots on the unit circle says precisely that every root is a root of unity, equivalently Q is a cyclotomic product. Conversely a cyclotomic product has all roots on the unit circle. This proves the criterion.

For a finite exact test, N=deg Q=M+2t. Every possible cyclotomic divisor Phi_s has phi(s)<=N. The elementary product formula gives phi(s)^2/s=product_(p^a||s) p^(a-2)(p-1)^2 >=1/2 (each odd prime factor contributes >=1 and the factor at 2 contributes >=1/2). Hence s<=2N^2. Divide Q repeatedly by every Phi_s in this range; all roots are real iff the remainder is 1. In practice exact squarefree/Sturm methods are faster for moderate degrees, but the criterion exposes an algebraic structure: the classification of real-rooted bouquets is equivalent to classifying these sparse difference-of-products polynomials that are cyclotomic.

## 3. Reproducibility and novelty limits

The companion exact script checks Theorem A's full polynomial identity for c=3..13,t=1..10 (110 cases) and Theorem B for a,b=1..5,c,d=3..9 satisfying the displayed condition (307 cases). All identities passed. Small exact Sturm census for all multisets of 3 cycle lengths in 3..12 finds 8 real-rooted examples: (3,5,7), (3,7,11), (4,6,8), (4,8,12), (5,7,9), (6,8,10), (7,9,11), (8,10,12), precisely the progression examples there. For 4 cycle lengths in 3..12 there are 21 real-rooted cases, all covered by Theorem B with two chains of length two. This finite census suggests an exact structural converse for t=3,4, but is not a proof of necessity for any t. Theorem C is unrestricted.

The figure-eight identity in Agent 36's manuscript is recovered but not claimed new here. The original paper's statement that real-rooted minimum-degree-two graphs must be unions of cycles is already disproved by that family; the new examples strengthen the refutation to arbitrary cyclomatic number, maximum degree, and girth. Specific Alayont–Selek priority ambiguity remains; these theorems require their own independent mathematical review and comparison with the actual prior presentations.
