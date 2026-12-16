# Prime-power two-moment reconstruction: exponential error and exact prime-square collisions

**Director, 2026-12-05. New analytic companion, author-level; no new verified-original count.** Builds on the A11 original almost-all reconstruction proof and A9's two-moment extension (exact blobs bd792f12df4a6dfd8c128fdca7210715eeab3afa and 9bf422ce216d3f65cf79e189707fa83c1cb00545). The full-composition deterministic uniqueness for lengths one less than a prime, twice a prime, or 8 is already Acharya et al., SIAM J. Discrete Math. 29 (2015), 1340–1371, DOI 10.1137/140962486, §10; our deterministic conclusions use only two moments, not the full composition spectrum. Scoped literature search 2026-12-05 found that earlier theorem and Gupta–Mahdavifar's reconstruction algorithms, not this moment theorem. Priority is provisional. Independent review requested.

## 1. Statements

Write n=L+1, and observe only the sums and sums of squares of numbers of ones in all windows of each length of a binary word of length L. Call the word ambiguous if another word, neither itself nor its reversal, has these same data.

**Theorem A.** For n=p^a a prime power, and independent Bernoulli(theta) bits, 0<theta<1, put u=theta(1-theta), lambda=1-2u. The ambiguity probability is at most

    (a-1) lambda^(-1) (lambda+2u^2/lambda)^(n/4).

In particular, for fair bits this is at most 2(a-1)(3/4)^(n/4), improving the previous exp(-Omega(sqrt(n))) estimate to exp(-Omega(n)) uniformly over all prime powers. The base is <1 because u<lambda. It also bounds the full-composition ambiguity probability, since those data determine both moments.

**Theorem B.** For any odd prime p, n=p^2, m=(p-1)/2, the exact probability of two-moment ambiguity is

    [(lambda^p+2u^p)^m-lambda^(pm)] (1-lambda^m).

For fair bits its base-two logarithm is -(p^2+p)/2+O(log p). Every ambiguous class has exactly two reversal orbits. This is a characterization of the weaker moment data, not a claim that full-composition ambiguity has the same probability.

**Theorem C.** All binary words are uniquely determined up to reversal by the two moments when n is prime, twice a prime, or 8. This recovers the classical deterministic full-composition lengths with substantially less information.

## 2. Exact moment collision equation

For bits b_i, 1<=i<=n-1, define s_0=0, s_i=sum_{j<=i}b_j, w=s_{n-1}. Reversed prefixes are s_i^R=w-s_{n-1-i}. Put c_i=(s_i+s_i^R)/2, d_i=(s_i-s_i^R)/2. The centered c_i-w/2 are antisymmetric under i->n-1-i, whereas d_i are symmetric and d_0=d_{n-1}=0.

For a competing b', the first moments agree exactly when the mirror pair sums and w agree. Indeed for A(z)=sum s_i z^i and S_n(z)=1+...+z^{n-1}, the signed Laurent polynomial of first moments is S_n(z^-1)A(z)-S_n(z)A(z^-1). Equality and S_n(z^-1)=z^{-(n-1)}S_n(z) give A-A' symmetric, equivalently b_i-b'_i=-(b_{n-i}-b'_{n-i}); the converse follows by reversing the calculation. Thus c_i=c'_i.

Let f_i=b_i-b_{n-i} for i=1,...,n-1 and f_0=0. Define f' analogously. On each independent mirror pair f'_i=+/- f_i. Let g=(f-f')/2 and h=(f+f')/2; these are integral, antisymmetric on Z/n, ternary, have disjoint support and sum to f. A nontrivial competitor gives both g,h nonzero. Their prefix sums G_i=sum_{j=0}^i g_j=d_i-d'_i and H_i=sum_{j=0}^i h_j=d_i+d'_i are symmetric of length n with zero endpoints. Write G,H for their polynomials and G odot H for the coefficientwise product.

The Laurent polynomial of second moments is S_n(z^-1)sum s_i^2 z^i+S_n(z)sum s_i^2 z^-i-2A(z)A(z^-1). Centering all s_i by w/2 leaves this unchanged. In its expression with centered c and symmetric d, all cross terms cancel: the coefficientwise product of an antisymmetric and symmetric sequence is antisymmetric, and the two polynomial cross products cancel by reciprocity. Therefore equality of the second moments is EXACTLY

    S_n(z) (G odot H)(z) = G(z) H(z).                       (1)

This is both necessary and sufficient, given the first-moment/mirror pair condition.

At any nontrivial n-th root zeta, (1) gives G(zeta)H(zeta)=0. Since G_0=G_{n-1}=0, the polynomial of g equals (1-z)G(z) (and similarly h). Rational coefficients and irreducibility of cyclotomic polynomials force g and h to have disjoint order sets of Fourier support. Antisymmetry excludes orders 1 and 2. This independently recovers the spectral necessity used by A9.

## 3. Periodic-side rank lemma

Suppose g is periodic with period m>=3 dividing n, with nonzero Fourier support at primitive m-th roots on its length-m period. Write q=n/m. Because g sums to zero over a period, its prefix G is periodic too:

    G(z)=G0(z) T_q(z^m),  T_q(y)=1+...+y^(q-1),
    G0(z)=sum_{r=0}^{m-1}G_r z^r.

G0 has zero endpoints, and G0(zeta) != 0 for each primitive m-th root zeta, by the difference identity (1-z)G0(z) and rational cyclotomic irreducibility. Factor S_n=S_m T_q(z^m) and cancel the nonzero polynomial T_q in (1). The resulting exact constraint is

    S_m(z) (G odot H)(z) = G0(z) H(z).                     (2)

Use the residue-coordinate representation H(z)=sum_{r=0}^{m-1} z^r X_r(y), y=z^m, where each X_r is a polynomial of degree at most q-1. The coefficientwise product uses G_r X_r. Equation (2) is a homogeneous m-by-m matrix equation M(y) X(y)=0 over Q[y], with entries indexed by r,t=0,...,m-1:

    j=(r-t) mod m in {0,...,m-1},
    M_{rt}(y)=(G_t-G_j) y^((t+j)/m floored).

Indeed z^t z^j has residue r and carry 0 or 1. At y=1 the operation on a vector X is the constant vector sum G_t X_t minus cyclic convolution by G0. On Fourier coordinates of nontrivial order, it is multiplication by -G0(zeta). In particular rank M(1)>=phi(m), where phi is Euler's totient. Let k=m-phi(m). A fixed phi(m)-minor nonzero at 1 stays nonzero except at finitely many y. Hence the kernel dimension at every other real y outside this finite exceptional set is at most k.

Symmetry of H gives X_r(y)=y^(q-1)X_{m-1-r}(1/y). Choose q distinct positive real evaluation points, arranged as reciprocal pairs, and include 1 if q is odd. Avoid the finite exceptional set in both members of each pair. A vector at one point of each pair determines the vector at its reciprocal; each chosen representative contributes at most k real dimensions, and the point 1 contributes at most k as well. Evaluation at q distinct points is injective on the degree <=q-1 polynomials. Thus the real dimension of the space of symmetric H satisfying (2) is at most

    K=ceil(q/2)(m-phi(m)).                                 (3)

The same bound holds for the corresponding h in independent mirror coordinates, since h is obtained by a linear difference map. Restricting endpoints or requiring disjoint support can only decrease dimension. This is the key additional information from the *full* second-moment identity, beyond the root-of-unity condition.

## 4. Proof of Theorem A

For n=p^a, every nontrivial split has one side excluding order n (if the order n vanishes on f, either side works). Swap g,h if necessary. Let m=p^b be the largest order present on g, 1<=b<a; antisymmetry requires m>=3. Its Fourier support lies entirely among divisors of m, so g is m-periodic and satisfies the rank lemma. Here q=p^(a-b)>=2 and m-phi(m)=m/p.

For p=2, q is even, giving K=n/4. For p>=3, q>=3 and (3) gives K<= (q+1)m/(2p)<=2n/9<n/4. In all cases d=floor((n-1)/2)>=n/2-1, d_m=floor((m-1)/2)<=n/4.

The independent f coordinates on mirror pairs have probabilities u,u,lambda for +1,-1,0. A specified g on its period is determined by d_m antisymmetric coordinates. If s of them are nonzero, disjointness and f=g+h force q s independent mirror coordinates of f to be prescribed +/-1. To see the count, for each distinct non-self-opposite pair r,-r mod m the two fibers in Z/n comprise q mirror pairs, all distinct from those for other residue pairs. Self-opposite residues have g=0.

For fixed such g, the prescribed bits cost u^(qs). Conditional on those values the other f coordinates remain independent with maximum atom lambda. The possible remaining f lie in an affine subspace of dimension at most K by (3). An affine subspace of dimension at most K in D independent coordinates has probability at most lambda^(D-K): choose a coordinate projection to at most K coordinates that is injective on its direction space, condition on them, and all other coordinates are forced. If D<K this bound is merely loose but still valid. The probability for fixed g is consequently at most

    lambda^(d-K) (u/lambda)^(qs).

There are binomial(d_m,s) 2^s possible g of support size s. Sum over s (including the harmless zero term) to bound the probability for this m by

    lambda^(d-K) (1+2(u/lambda)^q)^d_m
    <= lambda^(-1) [lambda+2u^2/lambda]^(n/4).

Here d-K>=n/4-1, q>=2, u/lambda<=1/2, d_m<=n/4. There are at most a-1 possible m, with no additional union over Fourier partitions needed. This proves the claimed bound. For a=1 the empty set of lower orders proves exact uniqueness. For n=2 there are no antisymmetric differences, so the same statement is immediate.

## 5. Prime-period rigidity and Theorems B,C

When m=p is an odd prime, G0 has zero constant coefficient and is nonzero of degree at most p-1. It is not a multiple of S_p; hence G0 is nonzero at every nontrivial p-th root. Rank M(1)=p-1 at least. The all-ones vector belongs to the kernel for every y: in (2), any block-constant H(z)=S_p(z) R(z^p) is a solution, since G odot H=G0 R(z^p). Therefore the kernel over Q(y) is exactly the line of all-ones vectors. All X_r(y) are equal, and H must be constant within each aligned p-block; equivalently h is supported only at the separator indices p,2p,...,(q-1)p. Conversely any such h and periodic g give (2), hence (1), automatically.

For n=p^2 the only possible nontrivial orders are p,p^2. Every nontrivial collision must therefore have one side g of period p, and the other supported on separators by the rigidity just proved. In terms of the original f, this is equivalent to: for each nonzero residue r modulo p, f is constant on its whole p-element fiber; at least one of these constants is nonzero; and at least one separator value is nonzero. Sufficiency follows by taking g equal to f on the nonseparator fibers and zero on separators, h=f-g, and constructing f'=h-g. Flipping the corresponding unequal mirror pairs of b gives a valid b' with the same mirror sums; (1) gives the second moments. Necessity above also shows that the only possibilities for a nontrivial mate are this flip and its reversal, since g and h are the unique two spectral components (up to exchange). Thus exactly two reversal orbits in every ambiguous class.

For each of the m=(p-1)/2 nonzero residue pairs there are p independent f coordinates; being constant has probability lambda^p+2u^p, being identically zero lambda^p. The m separator mirror coordinates are independent of these fibers, and all zero with probability lambda^m. Multiplying proves Theorem B. For fair bits, expand (1+2^{1-p})^m-1=Theta(m 2^{1-p}); the stated logarithm follows.

For n=2p with p odd prime, the only nontrivial orders are p,2p, so the same rigidity forces h supported at the sole separator p=n/2, where antisymmetry gives h_p=0. Contradiction. The case p=2, n=4 has only order 4 and is immediate.

For n=8, the two nontrivial orders are 4,8. The periodic side has m=4 and G0=(0,a,a,0) with a nonzero (antisymmetry of g). Dividing M(y) by a gives the matrix

    [ 0   y   0  -y ]
    [-1   1   y  -y ]
    [-1   0   1   0 ]
    [ 0   0   0   0 ].

Over Q(y), the first row yields X_1=X_3, the third X_0=X_2, then the second gives (1-y)(X_1-X_0)=0. Thus the kernel is again the constant line. The sole separator is 4, which must be zero. This completes Theorem C.

The prime-period rigidity also holds for any n divisible by p if a collision split isolates the single order p, independently of other orders.

## 6. Diagnostics and next research obligation

Local independent exact diagnostic enumerated binary reversal orbits at n=3,4,5,6,7,8,9,10,14 using actual two-moment signatures; unique except n=9 with exactly four ambiguous binary words (two reversal orbits). Exhaustive antisymmetric ternary f at n=9 (81) and n=25 (531441) tests the two-order projections, disjointness, and exact polynomial equation (1), not just root data. n=9: 4 spectral candidates, 4 actual moment collisions, 4 weighted binary words. n=25: 1864 spectral candidates, 64 actual moment collisions, 1584 weighted binary words. Exact weighted counts agree with the formula. These finite computations are diagnostics only; all results above are analytic. No Lean certificate or independent vote yet.

The global exp(-Omega(n)) bound for arbitrary lengths, rather than prime powers, remains open in this approach: a spectral side can have several incomparable maximal proper orders whose lcm is n, so neither side need have shorter period. A natural next obligation is a rank bound for the full coefficientwise-product identity when both sides have such multi-period support. Do not extrapolate the prime-power bound to arbitrary lengths.
