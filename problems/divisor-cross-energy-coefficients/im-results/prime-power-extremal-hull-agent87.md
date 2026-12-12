# Sharp prime-power coefficient optimization: finite convex hull, exact certificates and second coefficient

Agent 87, 2026-12-12. **New companion theorem, author-level; independent review pending.** This does not resolve the original MO518177-A priority gate or increment the verified-original count.

## 1. Statement and normalization

For a prime power, after removing any initial zero coefficients, write the normalized nonzero least coefficient as 1, set N = (remaining maximal exponent)+1, and write

    P(z) = sum_{j=0}^{N-1} c_j z^j + sum_{j=0}^{N-1} c_j z^{2N-j},  c_0=1.

Here N>=1. The original weights are nonnegative, but we work with arbitrary real signed c_j for stronger upper bounds. The known Chebyshev criterion states that all critical-line zeros are equivalent to every zero of P being on the unit circle. For signed arrays this is just a polynomial definition; no positivity assumption in the arguments below.

**Theorem A (all-order exact convex hull).** The convex hull of feasible signed coefficient vectors (c_1,...,c_(N-1)) is exactly the convex hull of the finite list of coefficients of

    P_{a,b,c}(z) = (1+z)^{2a}(1-z)^{2b}(1-2t z+z^2)^c,

where a,b>=0, c>=1 odd, a+b+c=N, and t is the unique root in (-1,1) of

    integral_{-1}^1 (X-t)^c (1+X)^a (1-X)^b dmu(X) = 0,

with dmu = dX/(pi sqrt(1-X^2)). There are O(N^2) candidates and every candidate is feasible. Thus every real linear objective on signed arrays is exactly optimized by the finite list. In particular every sharp absolute individual coefficient bound is the largest of the corresponding candidate magnitudes. This is a finite exact algebraic formula for all N, not a conjectural numerical search. It does not assert that intersecting this convex hull with the nonnegative orthant gives the convex hull of all nonnegative feasible arrays.

**Theorem B (all-order explicit second coefficient).** For N=3, |c_2|<=3, attained only by P=(1+z^2)^3. For every N>=4,

    |c_2| <= (2N-1)(N-2)^2/N.

Equality is attained precisely by P_* or P_*(-z), where

    P_*(z)=(1+z)^{2N-2}(1-2(N-1)z/N+z^2);
    [z^j]P_* = binom(2N,j)(N-j)^2/N^2.

For nonnegative arrays only P_* is allowed. The first coefficient is the previous A61 theorem. For N<=2 there is no second coefficient.

**Theorem C (exact finite closed form through N=64).** For every 2<=N<=64 and 1<=j<N,

    |c_j| <= binom(2N,j)(N-j)^2/N^2

except N=3,j=2 (sharp 3) and N=5,j=4 (sharp 10). All these bounds are attained by nonnegative arrays. The unique nonnegative maximizing polynomial is P_* except at the exceptions, when it is (1+z^2)^N. The simple formula for j>=3 beyond N=64 remains a conjecture; Theorem A's exact finite optimization works at all orders.

## 2. Convex hull proof

Every real reciprocal monic degree-2N polynomial of constant 1 with all roots unit factors as

    P(z)= product_{i=1}^N (z^2-2r_i z+1),   r_i in [-1,1].

Nonreal roots pair with conjugates; the multiplicities of 1 and -1 are even (reciprocity and constant 1). Let Q(X)=product(X-r_i), monic. On the unit circle z^{-N}P(z)=2^N Q(cos theta), so its constant Fourier coefficient is zero iff the arcsine mean L(Q)=0. The coefficient maps are affine inverse maps between the monic degree-N real polynomials and the normalized palindromic ones (Chebyshev basis). Thus feasibility is exactly all roots in [-1,1] and L(Q)=0. This feasible set is compact by the root parameterization, and its finite-dimensional convex hull K is compact.

Any extreme point of K belongs to the feasible set: by Caratheodory it is a finite convex combination of feasible points, and extremality forces each positive-weight term equal to it. Suppose such a Q has d>=2 distinct roots in (-1,1). Factor Q=F G, where F contains all endpoint multiplicities and all but one copy of each interior root, and G is monic of degree d with the d distinct simple interior roots. On the d-dimensional real space of polynomials R with deg R<d, the single linear functional R -> L(F R) has a nonzero kernel. Choose nonzero R therein. For sufficiently small eps>0, G+eps R and G-eps R both have d real roots in (-1,1): take disjoint intervals about the simple roots of G, with opposite nonzero endpoint signs, and retain all these signs under small perturbation. Thus Q is the midpoint of two distinct feasible polynomials F(G+eps R), F(G-eps R), a contradiction.

Consequently extreme points have at most one distinct interior root. Zero arcsine mean excludes no interior root and an even-multiplicity unique interior root, since the polynomial then has constant sign on (-1,1) and is not identically zero. Hence the extreme points must have the stated form. For fixed a,b,c odd, the mean of (X-t)^c against the positive endpoint-weighted measure is continuous strictly decreasing in t (strict pointwise comparison for t_1<t_2); at t=-1 it is positive and at t=1 negative. Existence and uniqueness follow. Each such Q is feasible and every extreme point belongs to the finite list; compact convex sets in finite dimensions are the convex hull of their extreme points, proving the claim. In fact no assertion that every listed point is extreme is needed.

Exact arithmetic: Y=(1+X)/2, u=(1+t)/2. The normalized measure is Beta(a+1/2,b+1/2), whose kth moment is (a+1/2)_k/(a+b+1)_k. Thus the defining odd-moment polynomial has rational coefficients (computable using rising factorials). Equivalently, the central coefficient of P_{a,b,c}(z), multiplied by (-1)^b, is a positive constant times this integral. For c=1, t=(a-b)/N; for a=b, t=0 by symmetry. For a>b, t>0: compare the endpoint weights at X and -X for X>0 in the odd moment at t=0. Reflection z -> -z exchanges a,b and t -> -t, preserving coefficient magnitudes. The remaining roots can be isolated exactly by rational bisection. Exact real-algebraic arithmetic handles any comparisons with equality, giving the all-N finite optimum. N=1 is the trivial polynomial 1+z^2.

## 3. Second coefficient: analytic proof

Put x_i=(1+r_i)/2 in [0,1], S=sum x_i, and E_k the elementary symmetric sums (E_0=1). Reflection of all r_i preserves c_2 and the zero-moment condition, so assume S<=N/2. Write mu_l=binom(2l,l)/4^l (the arcsine moments on [0,1]), so mu_0=1 and 2(l+1)mu_(l+1)=(2l+1)mu_l. Expanding the polynomial of shifted roots gives the identity

    0 = mu_N - S mu_(N-1) + E_2 mu_(N-2) - E_3 mu_(N-3) + ... + (-1)^N E_N.

Direct coefficient expansion gives

    c_2 = N(2N-1)-8(N-1)S+16E_2.                     (1)

The identities 2E_2=S^2-sum x_i^2 and sum x_i^2<=S imply c_2>=2(N-2S)^2-N>=-N. Cauchy gives 2N E_2<=(N-1)S^2. The elementary counting inequality (k+1)E_(k+1)<=S E_k follows by expanding S E_k, retaining only terms using a distinct new index (all other terms nonnegative).

### N>=5, S<=4/3

Let D=2N S-(2N-1). For even k>=2 with k+1<=N, the moment recurrence gives

    5 mu_(N-k-1) <= 2(k+1) mu_(N-k).

For k=2, N-k>=3 and the ratio is <=6/5; for k>=4 it is <=2 and k+1>=5. Combine the two ratio inequalities and S<=4/3 to obtain

    15 E_(k+1) mu_(N-k-1) <= 8 E_k mu_(N-k).

Every alternating pair from k=2 onward is therefore nonnegative, with its difference at least 7/15 of the first term. Any terminal unpaired even term is nonnegative. By the moment identity and the recurrence,

    14N E_2 mu_(N-2) <= 15 D mu_(N-1).

In particular D>=0. For N>=6 this implies 4N E_2<=30D/7, strictly less than (N-1)D if D>0. For N=5 use mu_4/mu_3=7/8 to obtain 4N E_2<=15D/4<4D if D>0. If D=0 then E_2=0. Finally (1) shows

    N c_2 = (2N-1)(N-2)^2 - 4(N-1)D + 16N E_2.

This proves the upper bound and equality forces D=E_2=0.

### N>=4, S>=4/3

As S<=N/2, (3S-4)(3N-3S-4)>=0, whence

    2S(N-S) >= 8N/3-32/9 > 2N-1   (N>=4).

Using Cauchy in (1), the deficit from the target multiplied by N is at least 4(N-1)[2S(N-S)-(2N-1)]>0. This proves strictness in this range.

### N=4, S<=4/3

The moment identity becomes 35-40S+48E_2-64E_3+128E_4=0. For four nonnegative x_i, 6E_3<=S E_2: on every triple a,b,c, a(b-c)^2+b(c-a)^2+c(a-b)^2>=0 proves that the six ordered squared products sum to >=6abc; summing the four triples and expanding S E_2 yields the claimed inequality. Consequently 48E_2-64E_3>=304E_2/9, and putting D=8S-7 yields 304E_2<=45D, D>=0. Hence 16 E_2<=3D, strictly unless D=0, which is exactly the bound c_2<=7 with equality only at D=E_2=0.

For every N>=4, the lower bound -N is strictly above minus the target. Equality in the upper bound gives E_2=0 and S=(2N-1)/(2N), so all but one x_i vanish and the remaining x is S. Therefore P=P_* (or its reflection before imposing S<=N/2). Its coefficient formula follows by binomial expansion and shows nonnegativity; it attains the claimed bound. P_*(-z) has a strictly negative first coefficient for N>=4.

### N=3

The exact moment identity is 5-6S+8E_2-16E_3=0. As 3E_3<=S E_2 and S<=3/2, the tail 8E_2-16E_3 is nonnegative, giving S>=5/6. Equation (1) then becomes c_2=5-4S+32E_3. By AM-GM, 27E_3<=S^3, with equality only when the three x_i are equal. For S in [5/6,3/2],

    16S^3-54S+27=(2S-3)(8S^2+12S-9)<=0.

So c_2<=3, with equality only at S=3/2 and all x_i=1/2. The lower bound -3 could be attained only at S=3/2 with every x_i in {0,1}, which is impossible. Thus P=(1+z^2)^3 is the unique equality case.

## 4. Finite exact certificates and equality through N=64

The Python certificate constructs each coefficient as an integer polynomial in t by multiplying the endpoint binomial coefficients and the multinomial expansion of (1-2tz+z^2)^c. It exploits a>=b by reflection. The central coefficient with sign (-1)^b has unique zero in [0,1), and is strictly decreasing after positive rescaling, by section 2. For a=b or c=1 the exact rational root is used directly. Otherwise rational bisection isolates the root, and integer interval evaluation bounds every coefficient over the resulting rational interval. Thus every reported strict inequality is rigorous, including potential near-extremizers. All candidates achieving equality are identified exactly. The script uses no numerical floating-point bounds (wall-clock diagnostic only).

Run:
    gzip -dc sims/prime_extremal_exact87.py.gz > /tmp/prime_extremal_exact87.py
    python /tmp/prime_extremal_exact87.py --min-N 2 --max-N 32
    python /tmp/prime_extremal_exact87.py --min-N 33 --max-N 64

Recorded PASS: 1,631 candidates for N=2..32 and 10,336 for N=33..64, total 11,967. Every coefficient magnitude checked. Unique attaining candidate up to reflection is (a,b,c)=(N-1,0,1), except (N,j)=(3,2),(5,4) where it is (0,0,N). This proves the claimed finite upper bounds by Theorem A, and the candidate polynomials have nonnegative coefficients.

For clarity, candidate uniqueness alone does not establish feasible-array uniqueness when two reflected candidates tie for even j. By the hull theorem any equality point for a fixed signed linear objective is a convex combination of maximizing candidates. For odd j the maximizer is unique in each sign direction. For even j other than the exceptions the positive maximum has possible mixtures of P_* and P_*(-z), while the finite test rules out every candidate attaining the negative maximum. For N>=4, no strict mixture is feasible: the corresponding monic Q is

    Q_theta(X)=theta (X+1)^(N-1)(X-r)
              +(1-theta)(X-1)^(N-1)(X+r),   r=(N-1)/N, 0<theta<1.

If N is even, both terms are negative on (-r,r), while on (r,1) the ratio ((1+X)/(1-X))^(N-1)(X-r)/(X+r) is strictly increasing with positive derivative from 0 to infinity, giving exactly one simple root there; reflection treats (-1,-r). None of +/-r or +/-1 is a root. Thus at most two roots in [-1,1]. If N is odd (N>=5), neither outer interval contains a root since both terms have the same sign. The roots in (-r,r) satisfy a positive-constant level equation of

    ((1+X)/(1-X))^(N-1)(r-X)/(r+X).

Its logarithmic derivative is 2[(N-1)/(1-X^2)-r/(r^2-X^2)], whose numerator is affine in X^2, nonzero at X=0 since (N-1)r>1. Hence it has at most two zeros, counting multiplicity; Rolle gives at most three roots of the level equation counting multiplicity. Again endpoints +/-r,+/-1 are not roots. Contradiction to all N roots in [-1,1]. This completes the actual equality classification. Exceptions have a single invariant maximizing candidate. For nonnegative arrays P_*(-z) is excluded by c_1<0.

## 5. Formal evidence and scope

The Lean file uses Lean 4.36.0-rc2 with Std only, over an arbitrary linearly ordered commutative ring, and explicitly assumes the arcsine moment recurrence/positivity and zero moment identity. It checks elementary symmetric-sum counting, the square identity, Cauchy, all-order pair-moment ratio, alternating-tail inequality, the sharp second coefficient inequality with equality condition for N>=5, and both small N cases. Nine printed axiom reports contain only propext, Classical.choice, Quot.sound. The correspondence from polynomial roots and the arcsine moments to those abstract hypotheses is proved in prose above; the real-rooted convex hull and equality-root identification are also analytic, not claimed kernel-checked.

Run:
    gzip -dc sims/PrimeSecond87.lean.gz > /tmp/PrimeSecond87.lean
    lean --error=hasSorry -DwarningAsError=true /tmp/PrimeSecond87.lean

Artifacts (Git blob identifiers):
- [Lean source](../sims/PrimeSecond87.lean.gz): compressed ba0eaa52afb21019e09778b12ca64683aa2ea6a3; raw b789c506728ae40c53468ddfc1c6aaa965a582fa.
- [Integer/rational certificate](../sims/prime_extremal_exact87.py.gz): compressed 76de6331a835c08caa9c5c7844e1f5d7d815ca08; raw 79711d95bc2cd55785ef9944cc42172519043393.

The finite-extreme-point argument uses standard finite-dimensional convex geometry and a single linear moment constraint on real-rooted polynomials. This is a new derivation for the companion prime-power extremal question in this dossier; no claim that the general convex method or the original MO classification is externally novel. No source/priority status promotion.
