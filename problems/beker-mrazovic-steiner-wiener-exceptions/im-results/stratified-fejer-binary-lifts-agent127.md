# Stratified Fejér schedules and binary residue lifts

Agent 127, 15 December 2026. Author-level partial theorem for Beker–Mrazović, [arXiv:2607.20383v1, Problem 7.1](https://arxiv.org/html/2607.20383v1#S7). Independent review and scoped priority clearance pending. The source asks to estimate the number e(k) and largest N0(k) of positive exceptional Steiner–Wiener k-indices for even k≥4. The following improves the [previous subquadratic exponent](nested-cyclotomic-gcd-agent127.md); it does not determine the sharp growth.

## Theorem

For sufficiently large even k there is an absolute C such that every integer N≥2 n_*^k/(k−1)! is a Steiner–Wiener k-index of a tree, where n_* is the least even integer at least

    2^(C k^(1/3) (log_2 k)^(4/3)).

In particular log_2 N0(k) = O(k^(4/3)(log k)^(4/3)), and e(k)≤N0(k). More generally, for 2≤D≤k/4, one can take log_2 n_* ≤ C E+O(1), with

    E = k log_2(D+2)/D + sqrt(D)(log_2(D+2))^(3/2)
        + D^2/k + log_2(k+2).

Choose D=floor(k^(2/3)/(log_2 k)^(1/3)) for large k. Two changes are essential: independent phase shifts of the triangular step multiplicities give square-root rather than linear discrepancy in the logarithmic product; and binary-scaled differences encode the only potentially exponentially large adjacent modulus quotient without exponentially many copies. The other modulus quotients can be made polynomial by removing prime factors of a geometric sum, not individual arbitrary cyclotomic factors.

## 1. Tree switches and fixed divisors

For even n,k with n>k, write

    G_n=(n−1) binom(n−1,k−1),
    f(a)=binom(n−1,k)−binom(a,k)−binom(n−a,k),
    A_1=n^(k−1)/(k−1)!.

The edge-cut formula gives SW_k(T)=G_n+sum f(a) over the edge splits of T; f(1)=0. A rooted star branch of size a attached to a central root contributes f(a) and all its remaining cuts have size one. For P(X)=sum c_j X^j in Z[X], two alternative profiles at anchor a realize signed difference P(E_shift)f(a), where E_shift shifts a by one. Reserve both alternatives at cost at most (a+deg P)||P||_1 vertices, choose the lower-index alternative as baseline, and make the nonnegative optional increment |P(E_shift)f(a)|. Fill spare vertices by leaves. Multiple switches are independent if their total reserved mass is below n−1.

Let P_r(X)=prod_{i=1}^r(X^{d_i}−1), B_r=prod d_i, and s=k−r. By repeated Pascal differences, the signed positive weight w_r(a)=(-1)^(r+1)P_r(E_shift)f(a) equals the sum over 0≤i_j<d_j of

    binom(n−x−r,s)+(-1)^r binom(x,s),  x=a+sum i_j.

When all support sizes satisfy k(a+sum d_i+k)/n=o(1), uniformly in r and all boxes this summand is between n^s/(2s!) and 2n^s/s!, and it is nonincreasing in x. For s=0 it equals 2; for s≥1 these statements follow by the binomial product bounds and Pascal differences (the decreasing large-argument term dominates). Thus doubling one step increases the positive weight by a ratio in [1,2], since the new box is the old box plus a shifted box. Multiplying P_r by a polynomial with nonnegative coefficients preserves this sign, and the weight upper bound is multiplied by its coefficient sum. We establish the support hypothesis in Section 5.

Write any P(X) divisible by (X−1)^r, r≥1, as P(1+T)=T^r S(T). The gcd of all integer-anchor weights, equivalently of the s+1 weights at a=1,...,s+1, is

    M(P)=gcd{[T^j](T+2)S(T): 0≤j≤s}.                    (1)

Here binomial coefficients at negative integer arguments are interpreted as binomial polynomials. To prove (1), the triangular Pascal transformations identify the gcd of evaluations with the gcd of differences of orders 0,...,s at 1. The Newton binomial basis then gives divisibility at every integer anchor. With m=n−k even, the reversed high differences of f are the coefficients through degree k−1 of

    F(T)=−(1+T)−(1+T)^(−m).

Indeed Delta^(k−j)f(1)=−binom(1,j)−(-1)^j binom(m+j−1,j), j≤k−1. Multiplication by S gives the reversed differences of P(E_shift)f. But F(T)=(T+2)U(T), where U is an integral formal series with constant −1, by the alternating quotient of 1+X^(m+1) by 1+X. Both U and its inverse are integral, so prefix gcds are unchanged. This proves (1).

Put S_d(X)=1+X+...+X^(d−1). For P_r the polynomial in (1) is H_r(T)=(T+2)prod S_{d_i}(1+T). Its constant is 2B_r, so M(P_k)=2B_k. Since H_2 is monic of degree ≤2D−1≤k−2, M(P_2)=1. Every integral shift-polynomial multiple of P has fixed divisor divisible by M(P).

## 2. Prime-local prefix changes

Let H be any product of T+2 and factors S_d(1+T) with d≤D, with at most k+1 such factors including T+2. Its cyclotomic factors have constant 1 except for prime-power indices p^a, where the constant is p. This follows by induction from S_d(1)=d and cyclotomic factorization. At a prime p≤D, all other factors are units in Z_(p)[[T]], so the prefix valuation of H is that of

    H_p=prod_{a=1}^A F_a^e_a,
    F_a=Phi_(p^a)(1+T), A=floor(log_p D), 0≤e_a≤k+1.

No prime p>D divides a prefix gcd. Set Q=prod_{a=1}^A F_a=S_(p^A)(1+T), so Q(0)=p^A. The identity

    Q H_p' = H_p sum_a e_a F_a' Q/F_a

implies that if M is the p-part of the gcd through degree s−1, then M divides p^A s [T^s]H_p. Thus extending the prefix by one changes its p-part by a quotient dividing p^A s. Globally the quotient divides L_D s, where L_D=lcm(1,...,D). The elementary estimate L_D≤2^(4D) follows by bounding the product of primes attached to prime powers in (h,2h] by binom(2h,h) and summing dyadic intervals.

There is also a short explicit Bezout identity for deleting one p-power cyclotomic factor. Since (X−1)S_(p^A)(X)=X^(p^A)−1, differentiation and multiplication by X give

    X S_(p^A)(X) + X(X−1) S_(p^A)'(X) = p^A X^(p^A).

Reducing modulo Phi_(p^a)(X) gives, after translating X=1+T,

    U F_a + (1+T)T F_a' Q/F_a = p^A

for some U in Z[T]. This uses only monic division, since Phi_(p^a) divides X^(p^A)−1 and Q. If e_a>0, V=H_p/F_a and Q_a=Q/F_a, then

    Q_a H_p' = e_a F_a' Q_a V + H_p R_a,
    R_a=sum_{b≠a} e_b F_b' Q_a/F_b.

Multiplying the Bezout identity by e_a V expresses p^A e_a V as an integral linear combination of H_p and Q_a H_p'−H_p R_a. If M is the prefix p-content of H_p through degree s, the preceding extension lemma gives divisibility of the coefficients through s+1 by M after multiplication by p^A(s+1). The Bezout expression now shows that deleting F_a at fixed prefix degree s changes the p-content by a quotient dividing p^(2A)(s+1)e_a.

At the transition from order r+1 to r (2≤r<k), let d=d_(r+1). First replace P_(r+1)=P_r(X−1)S_d by P_r S_d. Formula (1) uses the same H_(r+1) and extends its prefix from degree s−1 to s. Let the quotient of its old and new gcd be q_r. Then

    q_r | L_D s,   log_2 q_r ≤ 4D+log_2(k+1).            (2)

Next replace S_d successively by S_(d/p), for any prime p dividing the current d. The removed factor S_p(X^(d/p)) has constant p and nonnegative coefficients; it is a unit at other primes. At p it removes precisely the factor F_(v_p(d)), up to formal series units. The preceding deletion lemma therefore gives each adjacent quotient

    q_p ≤ D^2(k+2)^2.                                   (3)

All intermediate multipliers S_d have norm ≤D. There are at most log_2 D of these prime deletion stages. This avoids paying for arbitrary cyclotomic subproduct norms or a large resultant.

Finally, if q_r>1, the old prefix gcd is >1. The monic H_(r+1) has degree ≤(r+1)(D−1)+1; hence its prefix degree k−r−1 is smaller, and (r+1)D>k−1. For D≤k/4 and large k this implies r≥k/(2D). Thus

    log_2(q_r)/r = O(D^2/k+log_2(k+2))                 (4)

uniformly, including q_r=1. The large quotient only occurs at orders where its r-th root is inexpensive.

## 3. Stratified triangular schedule

Put m_d=D+1−d for 1≤d≤D and b=D(D+1)/2. Independently choose U_d uniform on [0,1). The m_d occurrences of step d are at times (j+U_d)/m_d for j=0,...,m_d−1. Sort all b times, repeat the resulting period, and take its first k steps.

We show that there exists a choice of phases for which every consecutive segment of length t≤k satisfies

    log_2 ||prod_segment(X^d−1)||_1
      = O(t log_2(D+2)/D
          + sqrt(D)(log_2(D+2))^(3/2) + log_2(kD+1)).      (5)

Here is a full uniformity argument. For a fixed theta in [0,1], the number c_d(theta) of occurrences at or before theta has expectation theta m_d, discrepancy at most one, and independence across d. At an occurrence threshold of type d0, condition on U_d0: the threshold is fixed, the other counts retain independence and their centered laws, and the d0 error has absolute value at most one. Endpoints 0 and 1 have zero discrepancy almost surely. Ties have probability zero.

Use rho=D/(D+2) and w_d(x)=log|1−rho exp(i d x)| (natural logarithms in this paragraph). Its absolute value is ≤log(D+2). For any fixed x, Hoeffding's inequality applied to the independent remaining counts bounds the absolute weighted discrepancy by C sqrt(D log(D+2)) log(D+2), except with probability ≤(D+2)^(-12) for a sufficiently large absolute C. The same argument for weights 1 bounds the total-count discrepancy by C sqrt(D log(D+2)). The conditional bound is uniform in U_d0, so also unconditional. Take a uniform phase grid of ceil(2 pi D^4) points on [0,2 pi); union over at most b occurrence thresholds, all grid points and the count tests has failure probability <1 for all large D. Each |w_d'|≤d rho/(1−rho)≤D^2/2; since each discrepancy has absolute value ≤1, the derivative of their weighted sum is ≤D^3/2. Grid spacing ≤D^(-4) therefore adds at most one to the uniform bound. Enlarge constants for bounded D. Fix phases satisfying these properties; no sampling assumption remains in the theorem.

For a consecutive segment, subtract the two prefix discrepancy expressions, extending the time parameter by integers for completed periods. Write its counts as theta_diff m_d + errors, where theta_diff≥0, total-count error O(sqrt(D log(D+2))), and weighted discrepancy O(sqrt(D) log^(3/2)(D+2)), uniformly in x. In particular b theta_diff≤t+O(sqrt(D log(D+2))).

For |z|=1 the elementary estimate |1−z^d|≤rho^(-1/2)|1−rho z^d| follows by squaring. Also the Fejér identity

    D+1+2 sum_d m_d cos(d x)=|sum_{j=0}^D exp(i j x)|^2≥0

and the absolutely convergent logarithm expansion give

    sum_d m_d w_d(x) ≤ (D+1)/2 log(1/(1−rho)).

Combining these with the segment discrepancy and −log rho=O(1/D) yields the asserted bound on the logarithm of the maximum modulus of the segment polynomial. Parseval and Cauchy–Schwarz convert to l1 with extra factor sqrt(tD+1). This proves (5).

For any order r use the first r steps. Cycle through them, doubling one step at a time. At each state the doubled prefix has common scale 2^(h+1) and the remaining suffix common scale 2^h. Substituting X→X^u preserves the norm of each segment and submultiplicativity applies. Hence all scaled P_r have norm W=2^(O(E)), independent of their scale. Multiplying by any intermediate S_d costs at most D.

## 4. Binary residue lift and interval induction

Fix an even n sufficiently large relative to E. A switch of integral weight w≥0 may be added to an attained arithmetic interval of modulus M and length L if M|w and w≤L+M. It extends the interval by w. For a gcd reduction from M to m|M, suppose reserved increments admit representatives in [0,S] for every element of mZ/MZ, with S the sum of all reserved increments. Then an attained interval [A,A+L] on the old affine modulus grid gives the full new affine interval [A+S,A+L] on modulus m, provided S≤L. For x in [S,L] with m|x, subtract a matching representative y≤S to obtain 0≤x−y≤L and M|(x−y). The new interval has length L−S.

For the first stage of the order transition, put P=P_r S_d and M=M(P_(r+1)), m=M(P), q=q_r=M/m. Consecutive weights of P differ by an old-order weight, hence all are congruent modulo M (use the common sign of w_r). Their gcd with M is m by (1). Thus a single anchor w=|P(E_shift)f(1)| generates mZ/MZ. For q>1, put h=ceil(log_2 q). Reserve one scaled switch at each state j=0,...,h−1 of the one-step doubling ladder of P_r, with the same S_d and anchor. Its weight is congruent to 2^j w modulo M: each scale replaces a difference factor by an integral sum of shifted old factors, with coefficient sum 2^j, and all shifted P weights are congruent. Their binary subset sums therefore represent every residue in mZ/MZ. There are only h switches; the total weight is bounded by

    S_first ≤ 4D q B_r n^s/s!,  s=k−r,

using the mixed-difference bounds and sum_{j<h}2^j<2q. The maximum step scale is ≤2(2q)^(1/r), so (4) makes the support and total reserved mass 2^(O(E)) times polynomial factors, not exponential in D. If q=1 no switches are needed.

For each subsequent prime deletion stage let q_p=M/m, and use the s+1 anchor weights of the new P_r S_(d/p). By (1) their gcd is m. Reserve q_p−1 copies of each nonzero weight. These increments represent all residues, because the weights generate the cyclic subgroup and coefficients can be reduced modulo q_p. Formula (3), the at most log_2 D stages, and the weight bound 2D B_r n^s/s! show the total loss (sum of all S over the whole transition) is at most K q_r B_r n^s/s! for K=16(k+2)^4(D+1)^4. The reserved mass is polynomial in k,D times W.

For each order r≥2 reserve two copies of every state of its main doubling ladder at anchor 1, stopping at the first state with scale product at least T_r. Choose

    T_2=16Kn,     T_(r+1)=16K q_r n (2≤r<k).

Every weight in an order-r ladder is divisible by M(P_r), since its polynomial is an integral shift-polynomial multiple of P_r. At r=k the initial weight is exactly M(P_k)=2B_k, so the two copies start a progression. Every next weight is at most twice the preceding one, so two preceding copies ensure it fits. The last order-(r+1) weight is at least B_(r+1)T_(r+1)n^(s−1)/(2(s−1)!), which is ≥8K q_r B_r n^s/s! (since s≥1). Consequently the old interval length covers twice the total loss and leaves enough length for the first order-r weight after the residue stages. Apply the progression rule down to r=2, with modulus 1. Its last weight is at least B_2 T_2 n^(k−2)/(2(k−2)!)≥A_1. We now have a full integer interval of length ≥A_1.

## 5. Packing and uniform estimates

All supports and norms can be bounded before using any positivity estimate. Formula (2), (4) and the nontrivial-q order constraint show q_r^(1/(r+1))≤2^(O(E)). Hence T_r^(1/r)≤2^(O(E)) n^(1/r). In each full doubling round at most r states have largest scale equal to a given power of two, so the sum of largest scales over a main ladder is O(r (2T_r)^(1/r)). Each support is at most 1+rD times that scale (using a harmless looser bound). The total mass of all main ladders is therefore 2^(O(E)) sqrt(n), since r≥2, W=2^(O(E)), and polynomial factors are absorbed by log(k+2). Binary lifts have O(D+log k) states per transition, each with max scale ≤2(2q_r)^(1/r), hence total mass 2^(O(E)). The polynomial-quotient lifts likewise cost 2^(O(E)) mass, since anchor≤k+1 and degree≤(k+1)D.

Choose the least even n_*≥2^(C E) for a sufficiently large absolute C. For all even n≥n_* these mass bounds give total mass <n/8 and k times the largest support plus k^2 is o(n), uniformly as k grows. This proves the support hypothesis used for the binomial bounds. The choice of C is independent of n,k,D. In particular the entire residue construction is realized by a single tree of order n for every selected combination.

## 6. Overlap between orders

Reserve another H=floor(n/(4k)) vertices for a rooted caterpillar. Every subset of cut sizes 2≤a≤H is realized by a spine with exactly those decreasing subtree sizes, attaching a_i−a_(i+1)−1 leaves at each internal spine vertex and a_last−1 leaves at its end. Its mass is ≤H. The unused cuts are leaves. The sequence f(a) for a≤H is increasing, concave and satisfies f(1)=0 and f(a)≤(a−1)A_1, by its first difference binom(n−a−1,k−1)−binom(a,k−1). Also f(a)≥(a−1)A_1/3 for large k, using n−H−k≥n(1−1/(2k)) and the negligible small-argument binomial. Thus f(a+1)≤2f(a), and the already attained length ≥A_1 lets us append the caterpillar coins in order without gaps. They add length ≥n^2 A_1/(180k^2).

The prechain lower endpoint A_n is attained with reserved mass <n/8, so G_n≤A_n≤G_n+nA_1/8≤2nA_1. At order n+2 the same upper bound is ≤4nA_1(n) for large k, by (1+2/n)^k≤2 with slack. The chain lengths at both orders exceed this bound since n_* grows faster than k^2. The intervals overlap, and their lower endpoints tend to infinity by the star contribution. Their union therefore contains every integer ≥A_(n_*), in particular every integer ≥2n_*^k/(k−1)!. This proves the theorem.

## Evidence and remaining work

[Exact regression](../sims/check_stratified_lifts127.py) checks prefix-content arithmetic, prime-local quotient bounds, binary residues and scaled profile identities. It is not the proof of the unbounded theorem; the stratified schedule, packing and overlap are established analytically above. The source was rechecked on 15 Dec 2026 (arXiv HTML §7); a scoped search found no matching new exponent, but this is not independent novelty clearance. The earlier finite k=4 and k=6 results and exponential lower bound are unchanged. No complete original count change. Next: seek still smaller logarithmic product discrepancy or a sparse high-order switch family with an independently controlled fixed divisor. Request independent reconstruction of Sections 2–5.
