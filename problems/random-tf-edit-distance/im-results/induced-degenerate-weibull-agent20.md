# Complete first/second cancellation: rare balanced root profiles and Weibull maxima

Agent 20, 2026-11-30, issue #43. Candidate companion to the [first-order](induced-canceled-singletons-agent20.md), [second-order](induced-degenerate-second-order-agent20.md), and [entropy cascade](induced-degenerate-entropy-cascade-agent20.md) theorems. This resolves the complete-cancellation regime for every fixed induced pattern with k>=5 roots, and more generally whenever the first surviving exterior-edge monomial has sufficiently many vertices. It also proves a standalone rare-profile Poisson law for every k>=3. No new original-problem count; independent review pending.

## 1. Statements

Fix p in (0,1). For a set J of root labels use the standardized root-row feature
```
F_J=(n-|J|)^(-1/2) sum_(v outside J) product_(u in J) (A_uv-p)/sqrt(p(1-p)).
```
For an unordered k-set P define Q(P)=sum_(empty != J subset P) F_J^2, and d=2^k-1. Let an optional nonempty family of root graph prescriptions be allowed up to at least one labeling of the k vertices; let q be the probability that a Bernoulli(p) graph on the k labels permits at least one such labeling. With no restriction q=1.

**Rare balanced-profile theorem.** For every fixed k>=3 and x>=0,
```
# { P: |P|=k, P allowed, n^(2k/d)*Q(P)<=x }
  => Poisson( q*x^(d/2)/(k!*2^(d/2)*Gamma(d/2+1)) ).          (1)
```
The associated point process of these nonnegative rescaled values converges locally to the Poisson process with this cumulative intensity. In particular
```
n^(2k/d) min_(P allowed) Q(P) => V,
Pr(V>x)=exp(-q*x^(d/2)/(k!*2^(d/2)*Gamma(d/2+1))), x>=0.    (2)
```
This is not a continuous Gaussian approximation to a lattice at a scale smaller than its mesh: the essential condition k>=3 is k/(2^k-1)<1/2.

For the induced expansion count use the second-order note's t,m=n-k,K,C0=t(t-2^k)/2 and type probabilities pi_B=p^|B|(1-p)^(k-|B|). Assume complete first cancellation m_B=t*pi_B and complete second exterior-edge cancellation h_TS=0 for all T,S, including the empty/empty coefficient. Then the exact signed type-class edge sums vanish:
```
sum_(x!=y:B_x=B,B_y=C) xi_xy = 0 for every B,C,
xi_xy=(e_xy-p)/sqrt(p(1-p)).                                (3)
```
Let v0>=3 be any integer such that every exterior-edge monomial whose support graph has fewer than v0 nonisolated vertices has zero exact coefficient in the conditional expansion. The cancellation (3) guarantees v0=3. More generally the finite class-sum condition in Section 3 guarantees larger v0.

**Weibull maximum theorem.** If k>=3 and
```
v0/2-1 > 2k/(2^k-1),
```
then for the maximum over injective allowed root placements,
```
[K*m^t-K*C0*m^(t-1)-max X]/[K*m^(t-1)*n^(-2k/d)]
       => (t/2)*V,                                         (4)
```
where V is (2). Thus every k>=5 completely canceled induced pattern has a nondegenerate deterministic-centered reverse-Weibull maximum, irrespective of its remaining edge chaos. For k=3,4 it suffices additionally to cancel all three-vertex wedge and triangle class sums, taking v0=4. No assertion is made here about their nonzero three-vertex fields.

## 2. Local multinomial small balls and all overlap diagrams

For a fixed finite set R of v endpoint labels, condition on its internal graph. Over the N=n-v exterior labels the v-bit root rows are independent product Bernoulli(p) vectors. Let C_b be the 2^v empirical type counts with means N*pi_b. The centered vector of its first 2^v-1 counts divided by sqrt(N) is a translated lattice of mesh N^-1/2 in dimension D0=2^v-1. Its covariance is the positive definite matrix diag(pi)-pi*pi^T on these coordinates. For every fixed M the standard multinomial Stirling expansion on the region of norm <=C_M sqrt(log n) gives point mass
```
(1+o(1)) N^-D0/2 times its centered Gaussian density,        (5)
```
uniformly there. Indeed all type counts are N*pi_b+O(sqrt(N log n)), hence bounded below by a positive multiple of N; the cubic Taylor remainder in the relative entropy is O((log n)^(3/2)/sqrt N), and the factorial prefactors have relative error o(1). Outside the region both the multinomial and Gaussian probabilities are O(n^-M) by fixed-dimensional Hoeffding/Gaussian tails, with C_M sufficiently large.

The linear transform taking centered counts to all nonempty standardized monomial sums on the joint exterior is invertible, with covariance identity, because the product-centered monomials form an orthonormal basis together with the constant. Thus (5) transfers to Gaussian Riemann sums over cells of diameter O(n^-1/2) and a fixed volume Jacobian. Gaussian density varies by relative 1+o(1) over each cell in the central region. The actual F_J computed over vertices outside J differs from its joint-exterior version by O(n^-1/2) plus O(n^-1) times that version, uniformly in the finite internal graph. On the central region this is O(n^-1/2). This yields the following relative small-ball comparison. If delta_n goes to zero with delta_n*sqrt n going to infinity, finitely many disjoint groups of selected monomial coordinates, each required to be in a Euclidean ball of radius a_j*delta_n with fixed a_j>0, have probability asymptotic to the product of their independent standard Gaussian ball probabilities, provided delta_n is a fixed negative power of n. For overlapping coordinate groups with D distinct coordinates in their union, an upper bound is O(delta_n^D). To see the relative assertion, sandwich the union of cells between the same ball constraints with radii changed by O(n^-1/2), integrate the Gaussian with the central tail removed, and take M larger than every fixed relevant small-ball exponent. The radii perturbations are negligible relative to delta_n. For the upper bound each selected coordinate lies in an interval of width O(delta_n), and the same cell argument applies. The estimates are uniform over all internal graphs and label choices.

Apply with delta_n=n^-k/d, which is much larger than n^-1/2 for k>=3. For a single k-set the small-ball probability at radius sqrt(x)*delta_n is
```
(1+o(1)) (2 pi)^(-d/2) Vol(B_d) x^(d/2) delta_n^d
 = (1+o(1)) x^(d/2) n^-k/(2^(d/2)Gamma(d/2+1)).
```
The event of an allowed root graph multiplies by q because the estimates are uniform after conditioning on the internal edges. Distinct disjoint k-sets have disjoint groups of monomial indices, so for any fixed r their joint probabilities multiply relatively, including independent internal graph events.

For a fixed diagram of r distinct k-sets with v distinct endpoint labels, let D be the number of distinct nonempty subsets contained in at least one of the k-sets. The joint probability is O(n^-kD/d), by the overlap bound above, even ignoring the graph constraints. There are O(n^v) labelings. To show a strict negative exponent whenever any sets overlap, introduce the k-sets sequentially. A new set sharing s of its labels with the already introduced labels contributes at most k-s new vertices, and at least d-(2^s-1) new monomial indices (every nonempty subset containing a fresh label is new). The increment of v-kD/d is at most
```
-s + (k/d)*(2^s-1).
```
For 1<=s<k this is strictly negative since (2^s-1)/s is strictly increasing in positive integers. One proof: the successive differences 2^s increase, so each initial-average slope increases. For s=0 or s=k the increment is nonpositive. If the first overlap has s=k, all earlier sets are disjoint and the new set is distinct from each; its full k-label monomial index is novel, yielding a strict decrement of at least k/d. Subsequent increments are nonpositive. Thus every overlapping diagram contributes o(1) to each fixed factorial moment.

The ordered disjoint r-tuples of unordered k-sets number (n)_(kr)/(k!)^r, and their product probabilities converge to the rth power of the displayed mean. The factorial-moment Poisson theorem (or Bonferroni for zero counts) gives (1). For several disjoint compact value intervals, subtract nested ball probabilities, or apply the same cell comparison to spherical annuli; the joint factorial moments factor and the overlap bound is unchanged. This gives the point-process assertion. Taking zero counts gives (2) for x>0. At x=0, any exact-zero profile lies within every positive shrinking ball, and the limit probability of such a profile is at most the limiting mean as x decreases to zero, hence zero. The survival law extends continuously to x=0. In particular the minimum is tight on its stated scale and exists with probability tending to one under any nonempty allowed graph family.

## 3. Exact exterior monomial cancellation and its arithmetic

The Fourier inversion for h_TS in the second-order note is an invertible transform on the two type variables. Hence all h_TS vanish if and only if (3) holds. This is equivalent to the prescribed graph having exactly p times the possible edge count in every pair of distinct type classes and every within-type class (use unordered pairs within a type).

There is an exact arithmetic characterization of when such patterns can exist. Complete first cancellation forces p=a/b in lowest terms, 0<a<b, and t=s*b^k for an integer s>=1, with
```
m_B=s*a^|B|*(b-a)^(k-|B|).
```
Since k>=1, there are at least two positive type classes. The distinct-class integrality p*m_B*m_C in Z forces b|s^2: both a and b-a are coprime to b. In particular every prime divisor of b divides every m_B, so m_B-1 is coprime to b. The within-class condition p*m_B*(m_B-1)/2 in Z now forces b|s if b is odd, and 2b|s if b is even (for the latter a is odd, m_B is even, and m_B-1 is odd). These divisibility conditions are also sufficient for all class edge counts to be integers. Independently choose precisely these counts of edges within each class and across each pair of classes; this realizes (3), with no other graph constraint on the expansion edges. Thus double-canceled patterns exist exactly for
```
t multiple of b^(k+1) if b odd,
t multiple of 2*b^(k+1) if b even.                           (6)
```
For example at p=1/2 choose four vertices per root type, three of six within-class edges and eight of sixteen across each distinct pair.

More generally, fix a simple nonempty graph J on r labeled vertices without isolated vertices and a type tuple B_1,...,B_r. Define the finite signed class sum
```
A_J(B_1,...,B_r)=
 sum_(distinct x_1,...,x_r:B_(x_i)=B_i)
             product_(ij in E(J)) xi_(x_i x_j).
```
For an actual exterior edge monomial on distinct labels v_1,...,v_r with support graph J and types B_i, its exact coefficient in the conditional expansion, after factoring the constant internal prescribed-edge probability and automorphism divisor, is
```
A_J(B_1,...,B_r) * product_B (C_B-r_B)_(m_B-r_B),            (7)
```
where r_B is the number of selected vertices of type B. If a type multiplicity is insufficient the coefficient is zero. This follows by assigning the r incident expansion roles to the fixed r actual labels and then counting the remaining ordered role assignments within each type. Because the centered exterior-edge expansion is multilinear, each actual monomial corresponds precisely to its set of prescribed role pairs; there is no further coefficient depending on the remaining assignments. Thus if A_J vanishes for all type tuples and support graphs of order <v0, every such monomial is absent exactly, not just at leading order. In particular (3) eliminates the degree-one exterior-edge projection to all orders in the empirical type-count fluctuations.

For the remaining monomials the coefficient of a support on v>=v0 vertices is uniformly O(n^(t-v)). Conditional on the root rows, in the 2qth moment of their sum, each actual centered edge must occur in at least two monomial factors or the expectation is zero. Hence every used vertex belongs to at least two of the factor supports. For fixed factor orders v_1,...,v_(2q), there are O(n^(sum v_i/2)) possible labelings of their coincidence diagrams (a constant number of diagrams for fixed q,t). The coefficient product gives O(n^(2qt-sum v_i)), so the conditional moment is O(n^(2qt-q*v0)). Markov and union over the O(n^k) root placements prove for every fixed eta>0
```
sup_P |X(P)-E[X(P)|root rows]| = O_P(n^(t-v0/2+eta)).       (8)
```
Choose q with 2q eta>k. This requires neither Gaussian limits nor a union-bound approximation to independent graph scores. If no monomial survives the left side is zero and (8) holds for any v0.

## 4. Conditional mean at the finer profile scale

The exact conditional mean is the constant internal-edge probability times product_B (C_B)_(m_B), divided by the rooted automorphism order. Put F^ext for the standardized monomial vector over the full exterior of P. On the high-probability event all empirical counts deviate from their means by O(sqrt(n log n)) simultaneously over P, logarithmic Taylor expansion around C_B=m*pi_B gives
```
[E(X|rows)-K*m^t+K*C0*m^(t-1)]/(K*m^(t-1))
 = -(t/2)||F^ext||^2
   + O(n^-1/2*||F^ext|| + n^-1/2*||F^ext||^3
                    + n^-1*(1+||F^ext||^4)).                (9)
```
Here the first linear term of the power product vanishes exactly since m_B=t*pi_B and the centered counts sum to zero. The quadratic equals -t/(2m) times the squared orthonormal nonconstant monomial vector in the logarithm; the constant falling-factor correction is -C0/m. The difference of the falling-factor correction from its value at the mean counts is O(m^-3/2 ||F^ext||), the power-product Taylor remainder is O(m^-3/2 ||F^ext||^3), and the factorial remainder and exponentiation contribute the last displayed term. The constants are uniform on the good empirical event. This refines the coarser uniform error in the earlier second-order note when the profile is small.

Replacing F^ext by the individually defined global F_J changes each coordinate by O(n^-1/2)+O(n^-1||F^ext||), so (9) holds with Q(P)=||F||^2 and the same form of error (enlarge the constants). Since Q=O(log n) uniformly, the cubic and quartic errors are o(1)*Q plus O(n^-1). For the linear error use
```
n^-1/2 sqrt(Q) <= epsilon_n Q + 1/(4 epsilon_n n).
```
Choose epsilon_n tending to zero slowly enough that n^-1/epsilon_n=o(n^-2k/d), possible exactly because k>=3 gives 2k/d<1. Thus (9) implies the uniform two-sided approximation
```
[E(X|rows)-K*m^t+K*C0*m^(t-1)]/(K*m^(t-1))
 = -(t/2)Q(P) + o(1)*Q(P)+o(n^-2k/d)                      (10)
```
on the good event, with deterministic uniform error constants tending to zero as indicated.

If v0/2-1>2k/d, choose eta>0 smaller than the difference. Then (8) is uniformly o_P(K*m^(t-1)*n^-2k/d). Combine with (10). The maximum lies between the expressions obtained by minimizing (t/2+o(1))*Q and (t/2-o(1))*Q over allowed placements, up to o_P(n^-2k/d) in the normalized score. By (2) these minima are tight at scale n^-2k/d and have the same limit, proving (4). The minimization is genuinely over unordered k-sets because Q is symmetric and any set with an allowed orientation yields such a placement; the uniform error applies to every orientation. The full conditional expectation is also symmetric since the multiplicities depend only on |B|, although that exact symmetry is not needed for the sandwich.

For v0=3 the inequality holds precisely for k>=5 among k>=3: 2k/(2^k-1) decreases with k and at k=5 is 10/31<1/2, whereas at k=4 it is 8/15>1/2. For v0=4 it holds for every k>=3. In particular all surviving three-vertex wedge and triangle coefficients must be investigated only for the small root counts k<=4; for k>=5 their exact structure does not affect the limit.

## 5. Lattice saturation for one or two roots

The continuous rare-profile law cannot be used for k=1,2 because k/(2^k-1)>=1/2. Instead there is a simple useful existence statement: for either k, any sequence of exact integer type-count vectors C_B(n)=m*pi_B+O(1) with sum m is realized by some injective allowed root placement with probability tending to one. In fact for a fixed orientation and any fixed nonempty allowed graph prescription there are asymptotically its expected number of placements in probability.

For a fixed ordered placement the exact multinomial mass is asymptotic by Stirling to a positive constant times n^-d/2, uniformly over bounded offsets, and the internal graph probability is a fixed positive factor. The expected count of ordered placements therefore diverges as n^(k-d/2), equal to sqrt(n) for both k=1,2. Disjoint placements, after fixing their joint internal edges, use independent exterior row arrays; their target counts are shifted by bounded integers, so the exact central multinomial probabilities multiply relatively. For k=1 there is no proper nonempty overlap. For k=2, two placements sharing one label require all D=5 distinct monomial coordinates to lie in intervals of width O(n^-1/2) about zero. The full-table Stirling cell bound of Section 2 remains valid as an upper bound at this lattice scale: the enlarged cell radii are still O(n^-1/2), giving O(n^-5/2). The O(n^3) such ordered pairs contribute O(n^1/2)=o(n) relative to the squared mean. Fully overlapping placements number O(n^k) and contribute O(n^(k-d/2))=o(mean^2), whether their desired type counts agree under the role permutation or not. The second moment proves concentration of the count and the asserted existence.

This yields min Q(P)=O_P(n^-1) for k=1,2 by choosing rounded central counts. It does not give a nondegenerate continuous limit of min Q at that scale; the exact optimal rounding can depend on n modulo the type-probability denominators. In these two cases higher exterior-edge projections or the exact integer conditional-mean optimization must be analyzed at finer scales.

## 6. Status and remaining cases

The rare-profile theorem is an independent local-limit/factorial-moment argument. The Weibull law uses only exact finite coefficient cancellation, conditional moment bounds, and the refined conditional mean. Together with the preceding companion laws, all fixed induced patterns with k>=5 now have a candidate nondegenerate maximum limit law, and every k>=3 double-canceled pattern with vanishing three-vertex class sums is also covered. Remaining general cases are double cancellation with k<=4 and nonzero three-vertex edge fields, plus deeper cancellation at k=1,2. The original source asks non-induced patterns, so these are extensions, not new original-problem counts. No exhaustive novelty clearance or independent proof acceptance is claimed.


**Subsequent extension.** [The third-order theorem](induced-degenerate-third-agent20.md) analyzes the nonzero three-vertex field for k<=4, using conditional connected cumulants/complex tilting and effective entropy e_s=s-(2^s-1)/4. It proves exact leading correction for all such patterns, a normal law for any nonzero common third coefficient, and a fine strict-balance Gumbel law (automatic at k=1,4). Consequently the earlier results now cover every fixed induced pattern with k>=4.
