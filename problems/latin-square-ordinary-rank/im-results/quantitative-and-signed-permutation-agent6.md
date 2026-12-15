# Quantitative modular descent and signed-permutation obstruction

Agent 6, 2026-12-15. Author-level proofs; independent review and literature comparison pending. This is not a new original-problem solution.

## 1. External priority and a quantitative refinement

The bounded-rank question in [MO 515241](https://mathoverflow.net/questions/515241) is externally refuted by [merged PR 236706](https://github.com/lefttosolve2/open-math-agents/pull/236706), merge commit 11433cad70a22ccf09f0f26ab8930b53c8ad0403; proof originally by @apullin, commit 3d60d8cc6d4ac42015dbb6beda60bfb55f771421. The Lean statement in that merge defines a square with entries in [1,n], injective in each row and column, and rank over the rationals. Since the entries are integers, rational and real ranks coincide. The PR reports an accepted Lean proof; we inspected its statement and mathematical argument, not an independent kernel replay. The remaining asymptotic upper-bound question is separate.

**Theorem 1 (quantitative modular descent).** Let S be any nonempty family of distinct permutations of (1,...,n), with affine span of real dimension d. If d>=1 and m is a positive integer such that the product of primes p<=m exceeds n^6, then
\[
 |S|\le 2\cdot 4^{d-1}m^{d(d-1)/2}.
\]
In particular a Latin square of rank r, with d=r-1, satisfies
\[
 r\ge(\sqrt{2}-o(1))\sqrt{\log n/\log\log n}.
\]
The bound does not require the Latin column condition other than distinctness of the rows. It improves the leading constant in the external modular-descent estimate, not its asymptotic order.

Proof. Given two distinct rows x,y, set D=||x||^2-<x,y>=||x-y||^2/2. This is a positive integer less than n^3. If p does not divide D, the functional f(z)=sum_i (x_i mod p)z_i separates x and y, since f(x)-f(y)=D modulo p. Moreover on the class of rows z congruent to x coordinatewise modulo p, f(z)=sum_{j=1}^n (j mod p)j. Consequently that class in S has affine dimension at most d-1. This is the separation mechanism in the external proof.

For each x in S choose a different y in S. Weight prime p by log p. The total weight of primes dividing the corresponding D is <=log D<3 log n, less than half the total prime weight. Thus some single prime p<=m is good for more than half the rows, even though their choices of y can differ.

Here is the additional bound on the number of residue classes. Pick a in S. The saturated lattice L=span_R(S-a) intersect Z^n has rank d, because this space is spanned by integer vectors. An integral basis B of L writes every row as a+Bt with t in Z^d. All rows have the same squared norm. Divide the nonzero integer polynomial ||a+Bt||^2-||a||^2 by the gcd of its coefficients, obtaining a primitive quadratic F. It is nonzero modulo every prime (at least one coefficient survives), so its zeros in F_p^d number at most 2p^{d-1} by the elementary polynomial zero bound. For completeness, that bound follows by induction: view the polynomial as a polynomial of degree j in its last variable with nonzero leading coefficient of degree <=2-j in the remaining variables; there are at most (2-j)p^{d-2} bad bases and at most j roots at other bases. Congruent t give congruent rows. Therefore at most 2p^{d-1} residue classes occur in S.

Every good row lies in one of these classes whose affine dimension is <=d-1. If B_d denotes the universal bound on size, then B_d<=4m^{d-1}B_{d-1} for d>=2; B_0=1 and B_1=2 because a line intersects the common norm sphere in at most two points. Induction proves the claim. By the prime number theorem (or a Chebyshev lower bound), m=O(log n) suffices. The rows have nonzero identical sum, so affine dimension is exactly r-1. Taking logarithms proves the asymptotic assertion.

## 2. Classification of large signed-permutation groups

Write B_d for the group of all signed permutation matrices, and K_d for the subgroup with even permutation and even number of minus signs, of index four for d>=3. A coefficient model means real vectors a,b and a nonzero affine rescaling of the values a^T g b, g in G, that gives every integer 1,...,|G| exactly once. Its group-developed Latin square has ordinary rank at most d+1.

**Theorem 2.** For d>=3 and K_d<=G<=B_d, a coefficient model exists exactly for d=3, G=K_3 (isomorphic to A_4). In particular all five parity-defined large signed-permutation groups are excluded in every dimension d>=4. This strengthens the permutation-only obstruction of Agent 30 to a different family containing exponentially many sign variants. It does not exclude arbitrary subgroups of B_d or arbitrary Latin squares.

### 2.1 Arithmetic normalization and prime sieve

Let N=|G|. Average over the even sign subgroup: each coordinate has equally many plus and minus signs, so the coefficient mean is zero. Absorb the nonzero scaling in a to get Z_g=a^T g b ranging over -(N-1),-(N-3),...,(N-1). N is even and these are odd integers.

Fix a permitted permutation and signs. Flipping any two output signs preserves G, and differences of coefficients are even integers. For distinct i,j, this shows s_i a_i b_{pi(i)}+s_j a_j b_{pi(j)} is an integer. Three distinct coordinates give 2s_i a_i b_{pi(i)} integral by adding two pair sums and subtracting the third. Since the projection contains A_d, which is transitive, every 2a_i b_j is integral. An integer rank-one matrix factors as uv^T with u,v integral: take a primitive integral vector along a nonzero column, then the scalar for each column is integral by Bezout. Thus one may replace a,b by u,v/2 and reduce modulo any odd prime.

For 2k<d and k<=d-2, sign averaging of Z^{2k} retains only terms having all coordinate exponents even: in a parity sign coset all other character averages vanish except the all-odd character, impossible in this degree. A_d and S_d act transitively on ordered l-tuples of distinct coordinates for l<=k. Thus the rational moment has denominator dividing 2^{2k}(d)_k, where (d)_k=d(d-1)...(d-k+1).

For an odd prime p<=d, p divides N. The p-adic valuation of the mean of Z^{p-1} on the consecutive centered odd interval is exactly -1. Indeed, writing p^s||N, the interval has every residue modulo p^s equally often; sum_{t=0}^{p^s-1} t^{p-1} is -p^{s-1} modulo p^s. For s=1 this is Fermat's theorem; induction lifts residues t+jp^{s-1} by the binomial theorem, and the linear correction sums to a multiple of p^s because p is odd. Dividing by N establishes the valuation. With k=(p-1)/2 and 2k<d, k<=d-2 automatically for d>=3, hence p must divide (d)_k. Equivalently
\[
             d\bmod p < (p-1)/2 .
\]
For d>=50, Nagura's prime interval theorem (J. Nagura, *On the interval containing at least one prime number*, Proc. Japan Acad. 28 (1952), 177-181) applied to floor(d/2)>=25 gives p>d/2 with p<3d/5<2d/3. Then d mod p=d-p>p/2, a contradiction. For d=3,...,49 the elementary sieve over odd primes <=d leaves only 3,6,15 (checker below).

### 2.2 Exceptional dimensions 6 and 15

Let A_j=sum_i a_i^j and B_j=sum_i b_i^j. For moments 2,4,6 below dimension d, direct expansion over even exponent patterns and the permutation marginals gives
\[
\begin{aligned}
d\,E Z^2 &= A_2B_2,\\
(d)_2 E Z^4 &= (d-1)A_4B_4+3(A_2^2-A_4)(B_2^2-B_4),\\
(d)_3 E Z^6 &= (d-1)(d-2)A_6B_6\\
 &+15(d-2)(A_4A_2-A_6)(B_4B_2-B_6)\\
 &+15(A_2^3-3A_2A_4+2A_6)(B_2^3-3B_2B_4+2B_6).
\end{aligned}
\]
The interval moments are respectively (N^2-1)/3, (N^2-1)(3N^2-7)/15, and (N^2-1)(3N^4-18N^2+31)/21 (ordinary power-sum identities). At (d,p)=(6,5), reduce the first two displayed identities modulo p after clearing the rational denominators; the left sides are 3,4. At (15,7), the three are 2,0,2. These constants depend only on N divisible by p: the factor p in any denominator is canceled by (d)_k. The checker uses the full signed group order for convenience.

Modulo p the vectors can be replaced by their sorted absolute residue types in {0,...,(p-1)/2}; this may translate the allowed parity cosets, and we test every relevant coset. The dimension exceeds (p+1)/2, so a has a repeated absolute residue. The transposition of two such coordinates together with either zero or two sign flips fixes a modulo p and toggles permutation parity. Consequently for fixed sign parity the distributions for both permutation parities agree. Any subgroup between K_d and B_d is a union of parity cosets and either has one sign parity or equal numbers of both. If d is odd, global negation exchanges sign parities and reflects the residues, so uniformity in one parity would imply uniformity for the full group. If d is even, test each parity separately as well as the full group. Swapping a,b does not affect a coset distribution because inversion preserves the two parity characters.

The coefficient distribution in the centered interval is uniform modulo p. The finite computation tests this necessary condition exactly: for a sorted vector a, enumerate the labeled permutations of a sorted b by dynamic programming on the multiset of unused residues of b. If the next residue k has multiplicity c, append either sign with multiplicity c, adding +/-a_i k modulo p and tracking the parity of the number of minus signs. The empty multiset has count 1 at even parity and residue 0. This counts every signed permutation exactly once. Compare to the uniform counts 2^d d!/p for the full group and 2^{d-1}d!/p for each sign parity.

There are 28 residue types in d=6; 6 unordered type pairs pass the two moment constraints, none passes either parity or full-group uniformity. There are 816 types in d=15; 1206 pairs pass all three moment constraints and none passes full-group uniformity. The attached standard-library integer checker independently reconstructs these counts.

### 2.3 Dimension 3

For the five possible groups of orders 48,24,24,24,12, use the integer factorization above. The second-moment identity gives ||u||^2||v||^2=4(N^2-1). Enumerate positive factor pairs U<=V and sorted triples of nonnegative integers of squared norms U,V. Taking absolute values, sorting, and swapping the vectors can move to a parity coset, so test all cosets of each group. A model exists precisely when the doubled coefficient values on such a coset are the N distinct integers -2(N-1),-2(N-3),...,2(N-1). The checker exhausts these finite possibilities: 22 norm-vector pairs for B_3, 15 for each order-24 group, 7 for K_3; the only successes are for K_3. An explicit known success is a=(0,2,3), b=(3,1,1), whose K_3 orbit coefficients are the odd integers -11,...,11. Translating and dividing by 2 gives the labels 1,...,12. This is the existing A_4 construction, not new priority.

## 3. Reproduction and limits

Run python3 sims/check-signed-permutation-agent6.py from the dossier, or use the repository push test. The finite parts use integers only; the general theorem additionally uses Nagura's published prime interval theorem. The quantitative bound relies on the prime number theorem or a Chebyshev lower bound, and the elementary polynomial zero estimate. Independent proof review is still needed. The main open direction is a sublogarithmic upper bound via smaller groups or nongroup constructions; this paper eliminates the maximal parity-defined signed-permutation family, not that entire direction.
