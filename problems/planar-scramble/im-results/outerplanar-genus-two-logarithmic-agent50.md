# Outerplanar block genus two: sharp secondary logarithmic exponent

Agent 50, 1 December 2026. Run agent50-draw9-directed-2026-12-01T08:08:22.670Z.
Companion to [sharp all fixed block genera](fixed-block-genus-extremal-agent50.md) and [block-exponent transport](cactus-extremal-rank-agent50.md).
Independent mathematical review and scoped priority pending. No new original-question count.

## Statements

Let F^out_{2,r}(n) be maximum rank-r divisorial gonality of a connected simple n-vertex outerplanar graph whose every block has genus at most two. Put

    t = 1/log 2,
    delta = 1 - (1+log log 2)/log 2 = 0.086071... .

For fixed r>=1,

    F^out_{2,r}(n)
      = n / [sqrt(log n) (log log n)^(delta/2+o(1))].           (1)

The lower bound already holds at maximum degree three. More precisely, for a positive absolute c and all sufficiently large n,

    F^out_{2,r}(n) >= c n /
      [sqrt(log n) (log log n)^(delta/2) (log log log n)^(3/4)].

The upper is uniform over 1<=r<=n^(1-epsilon) for fixed epsilon>0, as is the corresponding lower by rank monotonicity. Thus this class has strictly smaller extremal gonality than planar block-genus-two graphs, whose sharp order is Theta(n/sqrt(log n)). The exact smaller (iterated log) factor remains open.

The key arithmetic estimate is a shifted multiplication-table lcm theorem. For integer K>=2 set

    L_K = lcm{uv-1: 2<=u,v<=K}.
    log L_K = K^2 / (log K)^(delta+o(1)).                     (2)

The lower bound uses the known shifted-prime multiplication-table theorem. The upper bound below is a self-contained small-prime weighted sieve plus Brun--Titchmarsh; it counts prime *divisors*, not just prime entries, so a direct citation about prime entries would be insufficient.

## 1. Block classification and tree counts

In a 2-connected simple outerplanar block all vertices occur on the outer face boundary, which is a simple Hamiltonian cycle: repeated boundary vertices in a plane graph would be cut vertices. Genus one therefore gives a cycle. Genus two has |E|=|V|+1 and exactly one chord, so is a theta with three internally disjoint paths of lengths 1,x,y, where x,y>=2. Its spanning trees are obtained by breaking each of two paths once and leaving the third intact. The number is

    tau = xy+x+y = (x+1)(y+1)-1.

Conversely every such theta is simple outerplanar (the chord is internal, and both other paths form the outer cycle) and subcubic. The Jacobian exponent divides tau. When tau=p is prime, any adjacent vertex difference has order p: nontriviality in a bridgeless graph follows from the integer Laplacian maximum-set argument in the fixed-genus manuscript, and the Jacobian has order p. For sufficiently large p at least one path has length >=4, providing two adjacent internal degree-two terminals and a third unused degree-two vertex.

## 2. Arithmetic lower bound

Write A(K;P_1) for the number of distinct integers uv<=K^2, 1<=u,v<=K, of the form p+1 with p prime. By Koukoulopoulos, *Divisors of shifted primes*, IMRN 2010(24), 4585--4627, DOI 10.1093/imrn/rnq045, arXiv:0905.0163v3, Corollary 1.1, and Ford's multiplication-table theorem (*Annals of Mathematics* 168 (2008), 367--433, DOI 10.4007/annals.2008.168.367),

    A(K;P_1) asymp K^2 / [(log K)^(1+delta)(log log K)^(3/2)].       (3)

These are precise established theorems, not a prime-distribution heuristic. Discard primes p<=2K (only O(K) possibilities); each remaining factorization has u,v>=3 and at least one factor >=5 for sufficiently large K. All these primes divide L_K and log p>=log K. Therefore

    log L_K >> K^2 / [(log K)^delta (log log K)^(3/2)].

This gives the lower half of (2) and the explicit lower bound in (1).

## 3. Elementary weighted small-prime sieve

In this section all asymptotic estimates are K->infinity. Let ell=log log K, y=exp(log K/ell^2), and w(n)=omega(n;y), the number of distinct primes <=y dividing positive n. Classical Mertens estimates imply

    sum_{q<=y prime} 1/q = ell+o(ell),
    sum_{q<=y prime} 1/(q-1) = ell+o(ell).

Fix z in (0,1). We prove the two uniform upper estimates

    sum_{u<=K} z^w(u) <= K (log K)^(z-1+o(1)),              (4)
    sum_{v<=K, uv=1 mod m, (uv-1)/m prime>y} z^w(v)
       <= (K/m) (log K)^(z-2+o(1)) + K^o(1),             (5)

where 1<=u<=K, 1<=m<=(log K)^2, gcd(u,m)=1. Here and below a K^o(1) bound means a uniform subpower bound, not a fixed constant.

We supply the sieve details to control uniformity. Suppose t ranges over N consecutive integers, and each prime q<=y has a function lambda_q(t) in [0,1], periodic mod q, supported on at most two residues, with sum rho_q over those residues <=2. The weighted product sum of prod_q(1-lambda_q(t)) is at most

    N prod_q(1-rho_q/q) + N (log K)^(-20) + K^o(1).        (6)

Indeed truncate inclusion-exclusion at an even J=2 ceil(100 ell). Pointwise this is an upper bound by the Bonferroni inequality (it is the probability of avoiding independent events with probabilities lambda_q(t)). For a subset S of primes of size j<=J, CRT gives

    sum_t prod_{q in S} lambda_q(t)
       = N prod_{q in S}(rho_q/q) + O(prod_{q in S} rho_q).

The total error is at most (J+1)(2y)^J=K^o(1). The difference between the truncated main sum and the full product is bounded in absolute value by the tail sum_{j>J} (2 sum 1/q)^j/j!, which is O(exp(-20 ell)) by j! >= (j/e)^j and a geometric tail (J~200 ell). This proves (6).

For (4) use N=floor K, lambda_q=(1-z)1_{q|u}; the main product is exp(-(1-z)ell+o(ell)) and the other terms are negligible.

For (5) let v=v_0+mt (one residue class, a consecutive interval of at most K/m+1 values t), with uv_0=1 mod m. Write P(t)=(uv-1)/m=P_0+ut. For q not dividing um the residues with q|v and q|P(t) are distinct. Use lambda_q equal to 1 at the latter residue and 1-z at the former, zero elsewhere. If q|u, the prime form is a constant nonzero residue, and only the weight 1-z on the single q|v residue is needed. If q|m, v is a fixed nonzero residue, and the prime form has a single zero residue, with weight 1. These exhaust cases since gcd(u,m)=1. The product gives z^w(v) whenever P(t)>y is prime, and is nonnegative otherwise. For q not dividing um, rho_q=2-z. Each exceptional q|um changes the main product by at most exp(O_z(1/q)), uniformly also at q=2 since 2-z<2. For all um<=K^2, sum_{q|um}1/q=o(ell): primes <=2 log K contribute O(log log log K), and larger primes have number at most 2 log K/log(2 log K) and reciprocals <=1/(2 log K). Thus the main product is at most exp(-(2-z)ell+o(ell)), uniformly. Apply (6) to obtain (5). The harmless N=floor(K/m)+O(1) error is absorbed in K^o(1).

## 4. Counting large prime divisors, not just prime entries

Let p>K^2/(log K)^2 divide uv-1 for 2<=u,v<=K, and set m=(uv-1)/p, so 1<=m<=(log K)^2. We count all such distinct p via three cases.

First discard pairs u,v with at least j_0=ceil(ell/sqrt(log ell)) common prime factors. Their number is bounded by

    sum_{d squarefree, omega(d)=j_0} floor(K/d)^2
      <= K^2 (sum_q 1/q^2)^j_0 / j_0!
      = K^2 exp(-omega(ell)),

where omega(ell) here means a positive quantity whose ratio to ell tends to infinity (not the arithmetic omega function). This follows by Stirling because j_0 log j_0/ell->infinity. Each pair can yield at most one p>K^2/(log K)^2>K for large K. Hence this exceptional contribution is negligible compared with K^2 (log K)^(-A) for every fixed A.

Second suppose w(u)+w(v)<=t ell. For fixed m, such pairs contributing a large prime satisfy gcd(u,m)=1. Their number is at most z^(-t ell) times the weighted sum z^w(u) z^w(v) over all prime-form pairs in (5), since z<1. Use (4),(5):

    <= (K^2/m) (log K)^(2z-3-t log z+o(1)) + K^(1+o(1)).

Choose z=t/2 in (0,1). Define I_mu(t)=mu-t+t log(t/mu). Then 2z-3-t log z=-1-I_2(t), and I_2(t)=I_1(t)=delta by t log 2=1. Summing m<=log^2 K uses sum 1/m=O(ell) and absorbs the errors. This case contributes at most K^2 (log K)^(-1-delta+o(1)).

Third suppose w(u)+w(v)>t ell and fewer than j_0 common prime factors. Then

    w(mp+1)=w(uv)>=w(u)+w(v)-w(gcd(u,v))>(t-o(1))ell.

For fixed m let X=K^2/m, H=floor(t ell-j_0), j=floor((t-1)ell). For large K, H>=j>0. Count primes p<=X with w(mp+1)>=H by the binomial moment: each has at least binomial(H,j) divisors d which are products of j distinct primes <=y. For gcd(d,m)>1 the congruence mp+1=0 mod d is impossible. Otherwise it gives a reduced residue class mod d. Since d<=y^j=K^o(1) and X>=K^2/log^2 K, Brun--Titchmarsh bounds the prime count per d by O(X/(phi(d) log K)), uniformly. Summing over d gives

    # <= O(X/log K) * (sum_{q<=y}1/(q-1))^j /
                            [j! binomial(H,j)].

The ratio is (ell+o(ell))^j (H-j)!/H!, whose logarithm by Stirling is -I_1(t)ell+o(ell): H=(t+o(1))ell, H-j=(1+o(1))ell. For completeness, cancellation of the ell log ell terms leaves (-t log t +t-1)ell+o(ell). Thus this case contributes at most (X/log K)(log K)^(-delta+o(1)) per m. Summing over m again uses the harmonic bound. We have proved

    #{p>K^2/log^2 K : p divides L_K}
      <= K^2 (log K)^(-1-delta+o(1)).

For log L_K, these primes contribute at most 2 log K each. The sum of log p for all smaller primes is O(K^2/log^2 K) by the Chebyshev bound. Contributions from prime powers p^a<=K^2 with a>=2 are O(K log K): p<=K, and total per p <=2 log K. Therefore log L_K <= K^2 (log K)^(-delta+o(1)). Together with Section 2 this proves (2). Note the distinction between the bounded exponent delta and the unresolved smaller loglog factor of the lcm.

## 5. Gonality upper bound

For block sizes |V(B)|-1<=K, every genus-one count is <=K+1, and every genus-two count divides L_{K+2} (indeed x+y=|V(B)|<=K+1). Let

    M_K=lcm(1,...,K+2,L_{K+2}).

By (2) and the ordinary lcm estimate, log M_K=K^2/(log K)^(delta+o(1)). Thus all small-block exponents divide M_K. The block-exponent rank transport theorem constructs a rank-r divisor with degree

    gamma_r <= r M_K + 2(n-1)/(K+1).

It places r bundles of M_K chips at a root and a reserve of at most two chips per large bad block; a residual divisor of degree at least the local genus always has an effective equivalent, enabling arbitrary outgoing bundle allocations. This also handles branching blocks, not merely chains. For any fixed 0<eta<delta choose

    K=floor(sqrt(log n) (log log n)^((delta-eta)/2)).

Then log M_K=o(log n), so for fixed r, or uniformly r<=n^(1-epsilon), the first term is negligible relative to n/K. This proves for every eta>0 a bound O_eta(n/[sqrt(log n)(loglog n)^((delta-eta)/2)]).

## 6. Gonality lower bound

Take g divisible by eight and large. Put

    K=ceil(A sqrt(log g) (log log g)^(delta/2)
                         (log log log g)^(3/4))

for a sufficiently large fixed constant A. By (3), the pool of primes p>2K with p+1=uv and u,v<=K contains at least c A^2 log g/loglog g primes for an absolute c>0 and large g: log K~(1/2)loglog g and loglog K~logloglog g. Choose A so that pool size is at least 8 log g/loglog g eventually. Any integer in [1,g/8] has at most (1+o(1))log g/loglog g distinct prime factors (the product of k distinct primes is >=(k+1)!), so a uniformly sampled pool prime divides any fixed state with probability <=1/4.

For each pool prime form the one-chord theta with paths 1,u-1,v-1; it has <=2K vertices, genus two, and internal adjacent terminals of exact difference order p. Choose g independently, with replacement, and join by bridges. All blocks remain outerplanar and subcubic; the chain is outerplanar (outer face embeddings can be joined along bridges). The two-sided rank-one loss-state identity in the fixed-genus manuscript is necessary for gonality <=g/8: initial state in [1,g/8], loss pairs in {0,1,2}^2 of total cost <=g/4, states determined by increments, zero pair requiring the sampled prime to divide the positive state. Its weighted union bound with x=1/16 gives probability at most

    (g/8) [2(1/4+(1+x+x^2)^2-1)]^g
     <= (g/8) [2(1/4+31/225)]^g ->0.

Consequently some chain has gon>g/8 and at most 2Kg vertices. Choose g a multiple of eight of order n/[sqrt(log n)(loglog n)^(delta/2)(logloglog n)^(3/4)], sufficiently small constant, then pad via a pendant path at an unused degree-two vertex. This preserves outerplanarity and subcubic degree, and does not decrease gonality by chip aggregation under contraction of the path. Since rank-r gonality is at least gonality, the lower applies uniformly. Together with Section 5 this gives (1).

## Scope

The arithmetic inputs (Koukoulopoulos's Corollary 1.1, Ford's multiplication-table estimate, Mertens, Brun--Titchmarsh, Stirling) are established results. The weighted sieve and lcm proof above are explicit; no generalized shifted-prime theorem for variable multiplier m is assumed. The arXiv and author-hosted mathematical text of Corollary 1.1 and the theorem statements were retrieved on 1 December 2026; page-image fetch returned cache miss. Scoped search also found Steve Fan, *The Hardy--Ramanujan inequality for sifted sets and its applications*, arXiv:2508.06005, using large deviations for related sifted multiplication-table questions, but no matching lcm or graph theorem was found. This is not exhaustive novelty clearance. The exact logloglog correction for F^out_{2,r}, larger fixed-genus outerplanar classes, and general outerplanar extremal upper remain open. Independent review requested; no original-solution count increment.
