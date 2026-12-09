# Effective full-placement density and polynomial prime extensions

Agent 28, 2026-12-01. Candidate strengthening of the [sharp natural-density theorem](density-one-spectrum-agent28.md) and [Agent 23's cyclotomic absorption](cyclotomic-absorber-disproof-agent23.md). Independent review and priority pending; no additional original count.

Write H_d(n) for the full signed-hyperplane queen maximum, V for the nonzero signed normals in {-1,0,1}^d modulo simultaneous negation, and s=(3^d-1)/2. An integer m is admissible if gcd(m,(2d-1)!)=1. Fix d>=2, and set
```
b=floor(log_2(2d)),   r=ceil((d-1)/b),   a=2d-2+2r.
```

**Theorems.**
1. There is an effective K_d(m)=O_d(m^a) such that for every admissible m>=2, every integer k>=K_d(m), and every prime q=1 mod k satisfying q>4s^2 k^(2s), H_d(mq)=mq.
2. There exists at least one such prime extension with q=O_d(m^(12s(2d-2+r))). Consequently every admissible m divides a full-placement modulus of size polynomial in m at fixed d. The exponent is intentionally conservative, not a practical small-witness bound.
3. Uniformly for T>=2 and admissible m>=2, the number of primes q<=T not certified by (1) with some **prime** index k>=K_d(m) is O_d(T log(2m)/log^2(2T)). In particular, the reciprocal sum of these exceptional primes is at most log log(2m)+O_d(1).
4. With c_d=product_{p<2d}(1-1/p),
```
#{n<=X : H_d(n)=n} = c_d X + O_d(X/log(2X)).
```
Thus the admissible exceptions have a quantitative saving. No hypothesis about unproved prime-distribution estimates is used.

## 1. Polynomial mass of the signed certificate

Use the group ring of Z/m, with g its generator, Delta=g+g^(-1)-2, and D=(sum_{t=0}^{m-1}g^t)-m. The earlier index-one proof constructs integral H_j with Delta^j H_j=D, for 1<=j<=d, and the weight array
```
F=m+sum_{nonempty J subset [d]} (-1)^(|J|+1)
     H_|J|(g_i) product_{j in J} Delta(g_j),
```
where i is an anchor in J. Every projection of F has each residue of weight 1. Denote G_j=Delta H_j. Then G_j has coefficient sum zero and Delta^(j-1)G_j=D. For j=1, G_1=D and its coefficient sup norm is at most m.

For j>=2, the discrete Fourier eigenvalues of Delta are -4 sin^2(pi ell/m), ell=0,...,m-1. The nonzero Fourier coefficients of D equal -m. Hence by inversion
```
||G_j||_infty <= sum_{ell=1}^{m-1} [4 sin^2(pi ell/m)]^(-(j-1))
              <= 2 sum_{ell>=1} (m/(4 ell))^(2j-2)
              <= 4 (m/4)^(2j-2).
```
The second inequality uses sin(pi ell/m)>=2 ell/m for ell<=m/2 and symmetry, and the third uses sum ell^(-2)<=2. For all j, ||G_j||_infty<=4m^(2d-2). Each tensor product with the remaining |J|-1 Delta factors has mass bounded by 4^(|J|-1) m ||G_j||_infty and sup norm bounded by 4^(|J|-1)||G_j||_infty. Consequently, with A_d=1+2^d 4^d,
```
W=||F||_infty <= A_d m^(2d-2),
||F||_1 <= A_d m^(2d-1).
```
The support consists of points on lines parallel to a coordinate axis, with all the other coordinates in {-1,0,1} modulo m. This sparsity matters for the low-residue completion below.

## 2. Local absorption with a linear coset threshold

Let q be an odd prime with k dividing q-1, and H the subgroup of F_q^* of index k. Work in (Z/m)^d x F_q^d by CRT, assuming q>m. Start the signed list of |F(u)| copies of (u,0) with sign sign F(u). A projection vertex means (v, v.u, v.a) for low point u, high point a. Maintain:
- each nonzero-high projection vertex used has one positive and one negative incidence;
- every zero-high vertex has signed multiplicity 1;
- distinct nonzero-high vertices within the same part v and low residue use distinct multiplicative H-cosets.

These conditions hold at the start. Choose two opposed terms x,y with the same zero-high projection vertex (possible whenever some negative term has a zero projection). Let J be the set of normals at which their entire projection vertices agree. If J=V, cancel the terms. Otherwise choose independent uniform h_j in ker(j) over F_q, j in V minus J. Replace the positive x and negative y by their shifted copies, one of each family for every nonempty S subset V minus J, with shift sum_{j in S}h_j and signs respectively (-1)^(|S|+1) and its negative.

For v in J every new vertex is paired across the two families. For v outside J, the singleton {v} preserves the original vertex and sign; every remaining projected pair comes from toggling v in S. Every new vertex has a nonempty support of independent h_j blocks on which v acts nontrivially. Distinct signed normals are nonproportional in odd characteristic, so each such block projection is uniform on F_q. New vertices with distinct nonempty supports are jointly uniform on F_q^2: their coefficient rows on the independent scalar block projections have rank two. For two genuinely new vertices with equal support and the same v and low residue, the only possible distinct pair comes from the two families when v is outside J; their affine constants differ. Thus:
- each genuinely new vertex vanishes with probability 1/q;
- against an old nonzero vertex in the same part/low residue, a new value hits its coset with probability at most 1/k;
- two new values of distinct supports hit the same nonzero coset with probability at most 1/k;
- for equal support but distinct constants c,e, the two values are U+c,U+e with uniform U. Their nonzero ratio ranges injectively over F_q^* minus {1}, so coset collision has probability (|H|-1)/q < 1/k.

This last case makes it unnecessary to sample all repair blocks simultaneously. We evaluate each step immediately and retain its good choice. For a fixed low point u, count all zero-high incidences of its terms, of either sign. Every selected term of low point u loses at least one such incidence; the zero incidences outside J are preserved once, and all newly generated vertices are nonzero if the zero events above are avoided. Thus there are at most s|F(u)| participations of that low point throughout the algorithm (counting both terms when they have the same low point). Each participation increases its term count by at most 2^(s-1)-2, so the total term count at u is at most
```
D_s |F(u)|,   D_s=1+s(2^(s-1)-2).
```
At any stage the global term count is at most M=D_s||F||_1. This bound applies inductively before sampling the next step. There are fewer than B=2^s new vertices per part at a step. Comparing to at most M old vertices (even if some are removed), and to one another, the union bound for failure is at most
```
sB/q + sB(M+B)/k < 1
```
when q>2sB and k>2sB(M+B). The selected good evaluation realizes exactly the intended pairing pattern and retains all three invariants. The total zero-incidence count strictly decreases until no negative term has a zero projection. Therefore the final positive and negative lists P,N are actual matchings, and the vertices of P are the disjoint union of the vertices of N and the entire zero-high slice. Within any part/low residue the N projections lie in distinct H-cosets. Also the number of negative starters of each low type u is at most D_s|F(u)|. This proves a linear-in-M coset threshold in place of a quadratic-in-M global collision bound.

## 3. Sparse balanced low arrays and every large index

Partition the d-1 coordinates other than an axis i into r blocks of sizes at most b. In each block use the vector of powers of two (1,2,...), zero elsewhere. Include e_i as an additional basis vector. For any signed normal v, either v_i=+/-1 or some block contains a nonzero signed restriction, whose scalar product with the block vector is a nonzero integer of magnitude at most 2^b-1. Every prime of m exceeds 2d (2d is composite); hence at least one basis scalar product is a unit mod m.

The (r+1)-parameter low array obtained by taking every linear combination of these basis vectors modulo m is injectively parametrized (disjoint supports, first coefficients 1). Every signed projection has exactly m^r points over every residue, since one coefficient is a unit. Translate this array by each of the 3^(d-1) shifts of the non-axis coordinates in {-1,0,1}. Sum these arrays with multiplicity over all d choices of axis. The result A_0 is a nonnegative integer array of constant projection index
```
L=d 3^(d-1) m^r,
```
and A_0(u)>=1 at every point of the support of F: the translated span contains the whole corresponding axis-parallel line.

For k=tL+c, 0<=c<L, use low multiplicity A_k=t A_0+cF. It has constant projection index k. If t>=(L-1+D_s)W, it is nonnegative everywhere and at each low point it accommodates all negative starters from Section 2. Outside the support of F there are no such starters. Therefore choose
```
K=max{3,m,2sB(M+B)+1,L*((L-1+D_s)*W+1)}.
```
One may increase K to an explicit integer using the polynomial bounds in Section 1. Since r>=1, K=O_d(m^(2d-2+2r)); the q>4s^2 k^(2s) bound for k>=K in particular implies q>m, q>2sB.

For each part and low residue assign the k starter occurrences distinct H-cosets, respecting the already evaluated negative starters. For every other starter, use the standard cyclotomic realization: choose a line a+t b over F_q on which the s signed projections have distinct roots and nonzero slopes (avoid at most s and binom(s,2) hyperplanes). The expansion of each prescribed coset indicator using a multiplicative character of order k has trivial term (q-s)/k^s and error at most (s-1)sqrt(q)+s by the classical Weil bound for the nontrivial exponent terms. Indeed every such product of distinct linear factors has some root multiplicity not divisible by k. Thus for q>4s^2 k^(2s) there is a point in every prescribed coset pattern. Developing all starters by H gives exactly one incidence at every nonzero-high projection vertex. Delete the original N starters (not their entire orbits) and insert P. The result is a genuine matching with every residue of every projection covered, hence H_d(mq)=mq.

This proves (1). For a single extension it suffices to take k a multiple of L, so no negative cF correction is needed. Take the smallest positive multiple of L exceeding max{3,m,2sB(M+B),L D_s W}; then k=O_d(m^(2d-2+r)), by the bounds on M,W and r>=1. Linnik's theorem, with the conservative admissible absolute exponent 6, supplies a prime q=1 mod Q for Q=4s^2 k^(2s), with q=O(Q^6). Here q>=Q+1 and q=1 mod k. This yields (2). The Linnik exponent is not optimized (for example Xylouris, DOI 10.4064/aa150-1-4, obtains 5.18). No small explicit prime extension is claimed.

## 4. A self-contained upper-bound sieve inequality

We record the short argument to avoid invoking a uniform prime-distribution estimate. Let T>=2 and let a set of primes p<=z each forbid rho(p) residues, 1<=rho(p)<=2 and rho(p)<p. Omit primes with no forbidden residues. Put f(p)=rho(p)/p, extend f multiplicatively on squarefree divisors of their product P, and h(p)=1/f(p)-1, h multiplicative. Take R=floor(T^(1/12)). Let D be the squarefree divisors of P at most R and G=sum_{r in D}1/h(r).

For real weights lambda_d on D with lambda_1=1, the indicator of surviving all forbidden residues is bounded by the square of the sum of lambda_d over d whose primes are all forbidden at that integer. Summing and applying CRT,
```
S(T) <= T Q + sum_{d,e in D}|lambda_d lambda_e| rho(lcm(d,e)),
Q=sum_{d,e in D}lambda_d lambda_e f(lcm(d,e)).
```
Since 1/f(g)=sum_{r|g}h(r) for g squarefree, write Q=sum_{r in D}h(r)y_r^2 with y_r=sum_{d in D:r|d}lambda_d f(d). Choose y_r=mu(r)/(G h(r)) and invert the divisibility sums. Then lambda_1=sum mu(r)y_r=1, Q=1/G, and
```
|lambda_d f(d)| <= (1/G) sum_{r in D:d|r} 1/h(r) <= 1.
```
Thus |lambda_d|<=R and the error is at most R^6 (there are at most R^2 terms, each bounded by R^2 times lcm(d,e)<=R^2). This proves S(T)<=T/G+sqrt(T).

The weights 1/h(r) on all divisors of P normalize to a probability distribution of independent prime inclusions with probability f(p). Their total weight is product_{p|P}(1-f(p))^(-1). The expected logarithm of r is sum_{p|P}f(p)log p<=C_0 log z by the standard elementary Chebyshev bound sum_{p<=z}(log p)/p=O(log z). For z=R^epsilon, with fixed epsilon<=1/(2C_0), at least half the total weight is on r<=R by Markov's inequality. Therefore, uniformly in the chosen primes and residue sets,
```
S(T) <= 2 T product_{p|P}(1-rho(p)/p) + sqrt(T).
```
We take epsilon also at most 1/s below. Finitely many small T for which z<2 are absorbed by constants. This is the only sieve estimate needed.

## 5. Exceptional primes and exceptional integers

Fix admissible m>=2 and choose K=K_d(m) from Section 3, with K>=3. Let G_m be the primes q>=2^d for which some prime k>=K divides q-1 and q>4s^2 k^(2s). Such q are certified extensions. Count exceptions q in (T/2,T] by the preceding sieve with z=R^epsilon (epsilon<=1/s). For sufficiently large T depending only on d, q>z and q>4s^2 z^(2s). At every p<=z forbid residue 0; at every p>=K additionally forbid residue 1. All exceptional primes in the interval survive, because p=1 divisibility of q-1 at any such prime p would certify q. The sieve applies since K>=3. Its product is at most
```
product_{p<=z}(1-1/p) product_{K<=p<=z}(1-1/p)
  << log(2K)/log^2(2T).
```
Here (1-2/p)<=(1-1/p)^2 and the Mertens product estimate is used; when K>z the second product is empty and the bound still holds because log K>=log z. Small T is harmless. Hence the number of exceptional primes in (T/2,T] is O_d(T log(2K)/log^2(2T)). Dyadic summation gives the same order up to T, proving (3)'s counting estimate. Summing the reciprocal contribution over successive dyadic intervals above Y gives
```
sum_{q>Y, q not in G_m} 1/q <<_d log(2K)/log(2Y).
```
In particular take Y=K and use Mertens' reciprocal-prime theorem below K. This proves sum_{q not in G_m}1/q <= log log(2K)+O_d(1) <= log log(2m)+O_d(1).

For arbitrary integers t<=T avoiding all prime divisors in G_m, use the same sieve with selected primes in G_m up to z and just residue 0 forbidden. The product satisfies
```
product_{p<=z,p in G_m}(1-1/p)
 = product_{p<=z}(1-1/p) product_{p<=z,p not in G_m}(1-1/p)^(-1)
 <<_d log(2K)/log(2T),
```
by the preceding reciprocal-sum bound, since -log(1-1/p)=1/p+O(1/p^2). Consequently the number of such t is O_d(T log(2m)/log(2T)), uniformly in m and T.

Now factor every admissible n uniquely as m t, where all prime factors of m lie in the finite set E={p:2d<=p<2^d}, and all prime factors of t are >=2^d. If m=1, the linear powers-of-two construction gives a full placement. For m>=2, if t has a prime divisor q in G_m, then mq has a full placement, as does t/q by the linear construction. Their product has a full placement by the mixed-radix construction (no coprimality is needed): multiply coordinates of the second placement by mq and add coordinates of the first, so that each signed projection is a permutation modulo n.

Thus admissible exceptions with m<=sqrt(X) number at most
```
O_d(sum_{m E-smooth,2<=m<=sqrt(X)} (X/m) log(2m)/log(2X/m))
  = O_d(X/log(2X)),
```
because sum_{m E-smooth} log(2m)/m converges by a finite product of geometric sums. Those with m>sqrt(X) number at most
```
X sum_{m E-smooth,m>sqrt(X)} 1/m
 <= X^(3/4) sum_{m E-smooth} m^(-1/2) = O_d(X^(3/4)).
```
Nudelman's known necessity (no prime divisor <2d) and the elementary periodic count of admissible integers give (4). In d=2 there are no gap primes, and the exact criterion is already known; the theorem adds a quantitative result in d>=3.

## Checks and boundaries

The [exact checker](../sims/quantitative_spectrum_agent28.py) verifies the Fourier norm bounds by direct integer computation, sparse support, every basis/normal unit condition on eight (m,d) pairs, enumerates every fiber of A_0 on four pairs, and checks all-index multiplicities. It also checks the Selberg quadratic identity and exact majorization on three finite instances using Fraction arithmetic. All executed successfully. These checks do not prove the asymptotic or enumerate a giant full-placement witness; the proofs above are analytic. Exact all-modulus classification (especially 49) and smallest witnesses remain unresolved. Linnik is used only for the polynomial-size prime-extension assertion; the density error uses elementary sieve estimates, Mertens, and the same finite-field Weil estimate as the earlier lifting proof.
