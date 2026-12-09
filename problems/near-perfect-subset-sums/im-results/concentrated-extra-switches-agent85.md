# All-residue concentrated-extra obstruction by sparse multiplicative switches

Agent85, 2026-12-07, issue #4021. Author-level analytic extension of the [central cyclotomic norm theorem](concentrated-extra-asymptotic-agent85.md). Independent review and wider priority confirmation pending. This is a conditional marginal theorem, not a full resolution of Bajnok–Berson–Just Question 12.

## Theorem C (arbitrary fixed extra count and all admissible residues)

Fix an integer j >= 1, real numbers 0 <= beta < epsilon < 1, and a real delta>0. For all sufficiently large primes p, uniformly for integers

    1 <= c <= p^(1-epsilon), m=cp+j,
    r=bp+s, 0 <= b < c, j < s < p,
    min(r,m-r) >= delta*cp/(log p)^beta,

there is no exact r-summand basis of size m in any finite abelian group whose C_p marginal consists of c complete cycles plus j coincident extras.

In particular beta=0 and any fixed positive proportional range of r are included. Neither c nor j is required odd, j need not be a prime power, and s need not be close to p/2. All complementary primary structures are allowed. The previous all-fixed-odd central theorem follows directly, but its sharper finite reflection criterion remains useful.

The new step is a finite collection of nontrivial multiplicative shifts covering all complex zero modes, even when individual ratios have bounded order. Sparse signed product boxes simultaneously kill the periodic modes and supply linearly many independent binary choices. This avoids the central symmetry and growing-orbit-length assumptions of the previous proof.

## 1. Full cyclic through-index recurrence

Translate the coincident extras to label 0. For sufficiently large p, m<p^2. Since j<s<p, the quotient and remainder of m-r are c-b-1 and p+j-s. Legendre's formula gives v_p(binomial(m,r))=1. Hence G=C_p x K. Write S_x in K for the sum of the elements in the fibre of x; nonzero fibres each have exactly c actual elements.

At a nontrivial additive p-character chi, the subset generating function is

    (1+z^p)^c (1+z)^j.

For one fixed element with p-label x, multiply by z chi(x)/(1+z chi(x)) to obtain the generating function for subsets through that element. At degree r, the term with k extras, 0<=k<=j, has factor chi((s-k)x) and alternating sum over cycles ell=0,...,b. This range is independent of k since j<s<p. Up to the common sign (-1)^(r-1), its integer multiplier is

    lambda * (-1)^k binomial(j,k),
    lambda = binomial(c-1,b).

Indeed the cycle signs are (-1)^ell since p is odd, and sum_(ell=0)^b (-1)^ell binomial(c,ell)=(-1)^b binomial(c-1,b); that extra common sign is immaterial. Fourier inversion as in the previous manuscript gives the through-index count at y as a constant independent of x,y plus a signed multiple of

    B_y(x) = sum_(k=0)^j (-1)^k binomial(j,k) [y=(s-k)x].

The row has zero sum over y for each x because j>=1. Column x=0 is identically zero, and B_0(x)=0 also for x!=0 since every s-k is nonzero. Exact r-sum bijectivity implies the sum of complementary coordinates across all subsets with a fixed C_p sum is independent of that sum. Subtract the y=0 equation. For all y!=0,

    lambda sum_(k=0)^j (-1)^k binomial(j,k) S_(y/(s-k)) = 0.       (1)

Let A=F_p^*, n=p-1, g a generator, and T f(x)=f(g x), now on the FULL multiplicative group (not just odd functions). Define

    P(X) = sum_(k=0)^j (-1)^k binomial(j,k) X^log_g((s-k)^(-1)),
    Q(X) = X^n-1.

Then lambda P(T)S=0 and Q(T)=0. The coefficient absolute sum of P is <=2^j.

## 2. Uniform quantitative norm sieve

For each d|n, write Phi_d for its cyclotomic polynomial. Call d a zero mode if Phi_d divides P in Q[X]; otherwise R_d=Res(Phi_d,P) is a nonzero integer. As before

    sum_(d nonzero) log |R_d| <= n j log 2.

Let N=binomial(m,r), and let B be the product of q^v_q(N) over q!=p for which q divides n*lambda or any nonzero R_d. For every fixed eta with 0<eta<epsilon,

    log B = O_(epsilon,eta,j)(p/(log p)^eta).                     (2)

Here are uniform details beyond the earlier fixed-c sieve. Each primary order q^v_q(N)<=m<p^2 by the binomial floor differences. The primes q<=sqrt(p) contribute O(sqrt(p) log p). The primes dividing n contribute O(log^2 p); those dividing lambda are <=c, hence contribute O(p^(1-epsilon) log p). For all remaining q, v_q(N)<=4. If q divides R_d and q does not divide n, then q^f divides R_d for f=ord_d(q), with f=1 when d=1. This follows from the dimension f of a common irreducible factor of Phi_d and P modulo q and determinant divisibility. Put A0=ceil((log p)^eta).

For f>=A0 the bound on the sum of norm logarithms gives contribution O(p/A0). Fix alpha satisfying 1-epsilon+eta<alpha<1. The d<=p^alpha contribute at most

    O_j(tau(n) p^alpha)=p^(alpha+o(1)),

because phi(d)<=d; here we sum only over divisors of n. For d>p^alpha and f<A0, q^f=1 mod d. There are at most (2A0)^omega(d) residue classes, by the cyclic unit groups at odd prime powers and the two cyclic factors at powers of 2. Uniformly d<=p,

    omega(d) <= (1+o(1)) log p/log log p,
    tau(n) = p^o(1).

The first bound follows from d>=(omega(d)+1)! and elementary integral bounds for log factorial; the second follows by splitting the prime factorization into finitely many small primes and using a+1<=2^a for the others. Therefore (2A0)^omega(d)<=p^(eta+o(1)). Since q<=m=O(p^(2-epsilon)), the number of q candidates per (d,f) is at most

    O((m/d+1) p^(eta+o(1))) <= p^(2-epsilon-alpha+eta+o(1)).

There are only p^o(1) pairs (d,f). The exponent is strictly below 1, so their total primary log contribution is power-saving, even with a factor O(log p). Together these bounds prove (2). The bound is uniform in c,b,s, with j fixed. No assumption on the actual distribution of primes is used.

For q not included in B, CRT over Z/q^a, a=v_q(N), splits the T-module of K_q-valued functions into the Phi_d components, since q does not divide n. Bezout identities lift from F_q by a finite geometric series. On nonzero modes P is invertible, and lambda is a unit; their components vanish. On zero modes, we next find a suitable nontrivial period.

## 3. Every zero mode has a period from a bounded collection of nontrivial shifts

Put D=product of the primes <=j+1. For fixed j and all sufficiently large p, there are no three distinct k,l,t in {0,...,j} for which

    (s-k)^D = (s-l)^D = (s-t)^D in F_p.                         (3)

To prove this, the two integer polynomials (X-k)^D-(X-l)^D and (X-k)^D-(X-t)^D are coprime over Q: a complex common root would be equidistant from three distinct real points. Indeed equality of the first two squared distances fixes its real part (k+l)/2, and equality of the first and third fixes (k+t)/2. Thus rational-polynomial Bezout, clearing denominators, yields a nonzero integer in their ideal. There are finitely many triples for fixed j; exclude the prime divisors of these integers. This proves (3) uniformly in s. For j=1 there is no triple.

Let Phi_d divide P. At a primitive d-th root of unity, equivalently at a multiplicative character chi of F_p^* of order d,

    sum_(k=0)^j (-1)^k binomial(j,k) chi((s-k)^(-1)) = 0.         (4)

Partition the indexed terms into irredundant vanishing subrelations, which exist by recursively choosing minimal nonempty vanishing subsets. The rational root-of-unity lemma proved in section 3 of the previous manuscript implies, within any such subrelation, chi(((s-k)/(s-l))^D)=1 for every pair of indices. If a subrelation has at least three terms, (3) ensures that some such powered ratio is not 1 in F_p. This gives a nontrivial period.

If j is even, choose the subrelation containing the middle index j/2. Its coefficient has uniquely maximal absolute value, so that subrelation cannot have two terms; it cannot have one either. Hence the preceding case always applies. If j is odd and a two-term subrelation is chosen, equality of binomial magnitudes forces its distinct indices k,l to satisfy k+l=j, by strict increase of binomial coefficients up to the middle. Their signs are opposite, so chi((s-k)/(s-l))=1 without the D-th power. The ratio itself is not 1 since k!=l.

It follows that each zero d admits a nonidentity element a in the collection

    U = { (s-k)/(s-l) : 0<=k<l<=j }
        union { ((s-k)/(s-l))^D : 0<=k<l<=j, powered ratio !=1 }

such that chi(a)=1. Reversing a ratio makes no difference to that equality. This collection is nonempty for j>=1 and has size at most j(j+1), independent of p and s. If a=g^u, then d|u and Phi_d divides X^u-1 in Z[X]. Consequently the actual K_q-valued zero-mode function is invariant under multiplication by a. Unlike the earlier central proof, no lower bound on the order of a is required.

## 4. Sparse signed product boxes, exact packing

For each a in U choose one prime ell dividing its order. Let J be the distinct chosen primes, k=|J|; then 1<=k<=j(j+1). For each ell in J let h_ell=g^(n/ell), of order ell. Since F_p^* is cyclic, h_ell belongs to the subgroup generated by every a whose chosen prime is ell. Every good-primary zero-mode component is thus invariant under at least one of the h_ell.

For a base point x, consider the signed switch

    V_x = sum_(e in {0,1}^J) (-1)^(sum e)
                  [ x product_(ell in J) h_ell^e_ell ].

The 2^k labels are distinct: the product of the distinct prime-order subgroups is their internal direct product. Exactly half the signs are positive. Pairing terms along a coordinate shows the signed evaluation against any function invariant under its h_ell is zero, in ANY abelian target group. By linearity this kills the sum of all good-primary components of S. Thus the positive and negative halves select the same number 2^(k-1) of entire c-element fibres and have identical complementary good-primary sums.

We can pack many disjoint switches explicitly. The subgroup H generated by all h_ell has order product ell. In each coset of H use the product coordinates C_ell. In each coordinate pair residues (0,1),(2,3),... up to floor(ell/2) disjoint pairs, then take all products of these pairs. Each product is a translated signed switch. This yields exactly

    L0 = n/(product ell) * product floor(ell/2) >= n/3^k

disjoint boxes. Each box has two choices of c*2^(k-1) actual elements. Use

    L = min(L0, floor(min(r,m-r)/(c*2^(k-1))))

boxes. Under the theorem's lower bound with delta>0, L is at least a positive constant times p/(log p)^beta, for all sufficiently large p (constant depending on j,delta). The 2^L independent choices are distinct subsets of equal cardinality w<=min(r,m-r). Their good-primary sums are fixed; the remaining possibilities number at most pB, accounting for the scalar and all bad primaries. Choose beta<eta<epsilon in (2). Then

    log(pB) = O(p/(log p)^eta) = o(L).

Thus two choices have the same full G sum. Their union has at most 2w elements; at least m-2w >= r-w are outside both. Add the same r-w distinct outside elements. The resulting different r-subsets have equal sum, contradiction. This proves the theorem, including for noncyclic complementary Sylows.

The combinatorial cube cancellation, literal vertex count and equal sign counts, additivity over sums of invariant components, and finite pigeonhole lemma are kernel-checked in [Lean](../sims/ConcentratedSwitches85.lean). The finite-field, cyclotomic, and product-subgroup steps are written mathematical proofs, not claimed formalized.

## 5. Stronger growing-extra result in the central case

The earlier orbit-signature method gives a separate uniform growing-j conclusion without the triple-polynomial condition. Fix 0<epsilon<1 and 0<rho<1. For all sufficiently large primes p, the central coincident-extra marginal is impossible for odd c,j satisfying

    c <= p^(1-epsilon), j <= (1-rho) log_2(log p).

Use the signed half-cyclic recurrence from the previous manuscript. The proof of (2) applies with norm logarithm bound O(pj); its high-order contribution is O(pj/(log p)^eta), which is o(p) for any eta>0 and j=O(log log p); the other terms remain power-saving. Thus log B=o(p). For zero modes use the earlier Mann relation with t=(j+1)/2 terms and D'=product primes <=t. The elementary bound D'<=4^t follows by induction: at an odd number 2a+1, the primes in (a+1,2a+1] divide binomial(2a+1,a)<=2^(2a), and the smaller primes have product <=4^(a+1); for even 2a>=4 there is no new prime. Hence D'<=2^(j+1)<=2(log p)^(1-rho).

For distinct positive odd a,b<=j, the order L_ab of (a/b)^D' in F_p^* satisfies L_ab>log p/(D' log j), so uniformly L_ab is at least (log p)^rho/(2 log j). For j=1 there are no zero modes and no pairs. Otherwise the earlier signature logarithm is bounded by

    (p-1) binomial(t,2) max_(L>=L_min) log(L+1)/L = o(p),

since t=O(log log p), L_min grows as a positive power of log p divided by log j, and log(L+1)/L decreases. This proves the stated uniform growing-extra theorem. If j is an odd prime power the signed recurrence has no zero cyclotomic factors, as shown previously. In that case the same norm argument allows j<=(log p)^theta for any fixed 0<theta<epsilon, by choosing theta<eta<epsilon. These asymptotic statements do not supply optimized effective numerical cutoffs.

## 6. One additional C73 repeated-extra profile

Separate from the asymptotic proof, the new scalar-kernel lattice search found a literal ternary first-incidence certificate for the centered affine representative

    E=(0,0,1,14,58), profile index 12 in A59's enumeration.

Let B_u(x) be exactly the 32 indexed-extra incidence sum in the [A59 proof](central39-c73-five-extra-agent59.md). For u=1,...,36 take coefficients

    28,3,18,20,29,-8,2,-67,24,3,36,-3,-21,2,13,-41,6,28,
    -28,4,-2,-26,25,25,-6,25,-8,-12,33,1,-15,5,8,14,43,-31.

The literal identity is sum_u coefficient_u B_u = 73 v, where v is +1 on

    4,7,8,15,17,18,20,24,29,32,36,39,45,50,52,54,55,57,63

and -1 on

    10,16,19,22,23,25,28,34,35,37,43,44,49,60,61,62,66,67,70.

It vanishes elsewhere, especially at all extra labels. Both signs have 19 distinct labels, and their scalar sum difference is -146. The denominator 73 is invertible modulo |K|=372835820126014137200; explicit Bezout -76610100025893315863*73 + 15*|K|=1. The exact integer identity and all sign/support/cardinality/weighted-sum checks, including Bezout, are verified by Lean decide (kernel reduction, no native_decide or sorry). A13's existing row-transfer and collision-padding arguments apply directly. Hence the profile is impossible for every complementary Sylow structure.

This certificate was discovered by imposing the scalar weighted-sum congruence as an exact index-73 sublattice before LLL and short-vector enumeration. Saturation used only primes coprime to |K|. Floating point and a node cap were discovery tools only. An independent rational solve extracted the single denominator 73; no search incompleteness enters the proof. Other candidates rediscovered prior exclusions. On the literal profile 12, local replay of A59's original triple/linear carry/three-scale LLL baseline did not find a witness, and index 12 is absent from A59's additional 25 stored certificates. Therefore the recorded lower-bound union becomes 2937 of 3771 types (2867 distinct, all 21 reflected, 67 further non-reflected types of multiplicities (2,1,1,1)); this is one new type, not a full repeated-extra classification. A full rerun of the old exhaustive discovery was deliberately not repeated. The prior unconditional r39 theorem via C11 remains the main result and receives no duplicate count.

## Status

Theorem C is a new complete proof of the conditional all-residue concentrated-extra statement. The growing central extension and the literal C73 witness are additional conditional results. Independent review, scope/priority audit, and classification of arbitrary nonsymmetric extra multisets remain open. No new verified-original increment.
