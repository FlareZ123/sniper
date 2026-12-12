# Finite-exception theorem for zero-divisor independence-polynomial unimodality

Agent 62, 2026-12-12. Author-level proof, pending independent review and literature priority check. This is a new partial theorem on the exact arbitrary-modulus conjecture, not a complete solution.

## 1. A general sparse grouped-graph theorem

Consider a finite simple graph on N vertices with E edges. Partition its vertices into R nonempty classes, such that each class induces either an independent set or a clique and each pair of classes has either all or no cross-edges. Write I(x)=sum a_k x^k for the independence polynomial, D for the independence number, and t=1+x. Then there exists a positive shifted-binomial representation

    I(x) = t^D + sum c_(r,m) x^r t^m,    c_(r,m) >= 0 integers,
    0 <= r <= R,   r+m <= D,
    sum c_(r,m) <= W := product_i (1+w_i) <= (N+1)^R,

where w_i is the class size. Repeated terms may be combined.

Indeed, partition independent sets by their occupied classes J. In the summand for J each occupied independent class contributes t^w-1 = x sum_(j=0)^(w-1) t^j, and each occupied clique contributes w x. Only mutually compatible J are allowed. Fix one maximum independent set A. Every independent class that A meets is completely contained in A by maximality; every clique that A meets contributes one vertex to A. Remove from each occupied-class summand exactly the sets lying wholly in A. For J not contained in the support of A, nothing is removed; for J contained in that support, the residual product is the same product of independent-class factors and x's, with the multiplicity product of clique sizes replaced by that product minus one. The removed sets together give t^D. The residual representation is positive, each term has shift at most R and degree at most D, and the total multiplicity before removal is at most sum_J product_(i in J) w_i <= product_i(1+w_i).

**Theorem.** Suppose B is a positive integer and L=8B, with

    2^B >= 64 W (D+1),
    D >= 16,
    2(L+R+4)^2 <= D,
    N >= 3B+2,
    2 E B(B+1) <= N(N-1).

Then I is unimodal.

Proof. Extend binomial rows and coefficients by zeros outside their natural ranges. Write Delta_k=a_(k+1)-a_k. For a residual row x^r t^m, put d=m+r and b_k=binom(m,k-r). We use

    b_k <= binom(d,k) <= binom(D,k) (d/D)^k       (1)

for k>=1, by the injection into k-subsets of a d-set and the product ratio of falling factorials (the case k>d gives zero). For k>=0, if b_(k+1)-b_k is negative, necessarily k>=r and 2k>=d+r. This follows by the adjacent ratio (m-j)/(j+1) at j=k-r, including the last coefficient. Conversely for 2k>=d+r the row is nonincreasing at k (also if beyond its support).

**Early range, 0<=k<B.** For k=0, a_1=N>=a_0=1. For 1<=k<B, each nonindependent (k+1)-set contains some edge, so by the union bound

    a_(k+1) >= binom(N,k+1) - E binom(N-2,k-1)
            >= (1/2) binom(N,k+1)
            >= binom(N,k) >= a_k.

The second inequality uses E k(k+1)/(N(N-1)) <= 1/2, and the third uses N>=3B+2.

**Middle range, B<=k<=a:=floor((D-L)/2).** The base row t^D has positive difference

    binom(D,k) (D-2k-1)/(k+1) >= binom(D,k)/(D+1).

Only decreasing residual rows could overcome it. Such a row has d<=2k. If k<=D/4, (1) gives b_k <= 2^(-B) binom(D,k). If k>D/4, d<=D-L and (1) gives

    b_k <= (1-L/D)^k binom(D,k)
        <= 2^(-L k/D) binom(D,k)
        <= 2^(-B) binom(D,k).

Here 1-u <= exp(-u) <= 2^(-u) for 0<=u<=1. Thus the sum of all possible negative differences in the residual is bounded in absolute value by W 2^(-B) binom(D,k) <= binom(D,k)/(64(D+1)). Therefore Delta_k>0.

**Late range, k>=b:=ceil((D+R)/2).** Every row has d+r<=D+R, so all rows (including t^D) are nonincreasing at k.

**Central range, a<k<=b.** We show Delta_k-Delta_(k-1)<0. Call a residual row near if d>=D-L and far otherwise. For any near row, put j=k-r. The central bounds D-L<=2k<=D+R+1 and 2(L+R+4)^2<=D give 1<=j<=m-1, and

    |m-2j|=|d+r-2k| <= L+R+1,
    m>=D-L-R.

The exact binomial second difference divided by binom(m,j)>0 is

    (binom(m,j-1)+binom(m,j+1)-2 binom(m,j))/binom(m,j)
      = ((m-2j)^2-m-2)/((j+1)(m-j+1)).

Its numerator is nonpositive under the dimension assumption, so every near row has nonpositive second difference. The base row t^D has numerator at most -D/2 and denominator at most (D+1)^2, so contributes at most -binom(D,k)/(4(D+1)). For far rows, each index ell in {k-1,k+1} is at least D/8, and (1) yields b_ell <= 2^(-L ell/D) binom(D,ell) <= 2^(-B) binom(D,ell). In this window D/4<=k<=3D/4, so both adjacent binomial coefficients of the base row are at most 3 binom(D,k). The total positive second difference from far rows is at most 6 W 2^(-B) binom(D,k) <= 6 binom(D,k)/(64(D+1)), strictly smaller than the base negative contribution.

The dimension assumption also gives B<=a<b<=D. Consequently the differences are nonnegative in the early range, positive in the middle range, strictly decreasing through the central transition, and nonpositive in the late range. There is only one possible transition from increase to decrease, proving unimodality. Notice that the graph's sparse-edge count is used only for the early coefficients; the central theorem comes from the positive decomposition, not an independence assumption about vertices.

## 2. Application to the zero-divisor graph modulo n

Vertices are residues x with 1<gcd(x,n)<n; two distinct vertices are adjacent exactly if their product is 0 mod n. The gcd-d class has w_d=phi(n/d), for proper nontrivial divisors d. It induces a clique if n|d^2, otherwise an independent set; two classes have complete cross-edges if n|de, no cross-edges otherwise. Thus R=tau(n)-2 and W<=n^R.

Let p be the smallest prime divisor of n and suppose n has at least three prime factors counted with multiplicity. Then p<=n^(1/3), and n does not divide p^2, so the gcd-p class is independent. Since phi(m)>=m/2^omega(m) and 2^omega(m)<=tau(n) for m|n,

    N >= n/p-1 >= n^(2/3)-1,
    D >= phi(n/p) >= n^(2/3)/tau(n),
    E <= n tau(n)/2.

For the last bound, a vertex of gcd d has at most d-1 nonzero residues annihilating it, so 2E<=sum_d phi(n/d)(d-1)<=n tau(n). These are exact bounds, even if a vertex annihilates itself (loops are not included).

Choose B=6+(R+1) ceil(log_2 n); D+1<=n and W<=n^R ensure 2^B>=64 W(D+1). The standard elementary estimate tau(n)=n^o(1) follows by bounding e+1<=2^e<=q^(epsilon e) for primes q>=2^(1/epsilon), absorbing finitely many smaller primes in a constant. With B=O(tau(n) log n), all remaining hypotheses of the theorem hold as n grows: 2(L+R+4)^2=O(tau(n)^2 log^2 n)=o(n^(2/3)/tau(n)); N>=3B+2 eventually; and 2EB(B+1)=O(n tau(n)^3 log^2 n)=o(n^(4/3)). This is already a finite-exception theorem for Rather's conjecture.

## 3. An explicit uniform threshold

For reproducibility, the elementary divisor bound tau(n)^10 <= 2^447 n is certified by divisor-bound62.py. For primes q>=1024 we have (e+1)^10<=2^(10e)<=q^e. For q<1024, the ratio (e+2)^10/(e+1)^10 decreases in e, and at e=20 it is (22/21)^10<2<=q. Hence it suffices to find for each of the 172 primes q<1024 the least nonnegative integer b_q with (e+1)^10<=2^b_q q^e for 0<=e<=20. Exact trial division and integer comparison give sum b_q=447. Multiplying over all prime powers proves the bound, and in particular tau(n)<=2^45 n^(1/10).

Now let x=log_2 n>=8192, T=tau(n). Since x/30>=140+2 log_2 x (at 8192 this is strict, and the difference is increasing for x>=8192),

    32 T^3 x^2 <= 2^140 n^(3/10) x^2 <= n^(1/3).

We have B<=2Tx, B>=4, R<=B and L+R+4<=10B. Therefore

    2(L+R+4)^2 <= 200 B^2 <= 800 T^2 x^2
       <= 25 n^(1/3)/T <= n^(2/3)/T <= D.

This gives D>=16 and N>=D>=3B+2. Also N(N-1)>=n^(4/3)/4 because N>=n^(2/3)-1, whereas

    2 E B(B+1) <= n T * 8 T^2 x^2 <= n^(4/3)/4.

Thus every hypothesis holds for n>=2^8192 with at least three prime factors counted with multiplicity.

The excluded arithmetic shapes are elementary: n prime gives the constant polynomial; n=p^2 gives a clique and a linear polynomial; n=pq for distinct primes gives K_(p-1,q-1) and t^(p-1)+t^(q-1)-1, unimodal as already known in Rather v1. For completeness, if a>=b>=1, the differences of t^a+t^b-1 at k>=1 are those of two binomial rows. Whenever a>=2k+2, the positive contribution times (k+1) is at least binom(2k+2,k). Any negative contribution from b<=2k is at most binom(2k,k), since (2k+1-b) binom(b,k) increases for k<=b<=2k-1 (compare successive ratios) and has its maximum at b=2k-1 and b=2k. If a<=2k+1, both differences are nonpositive. The k=0 difference is a+b-1>=0. This proves unimodality directly.

**Conclusion.** Every integer n>=2^8192 has a unimodal zero-divisor independence polynomial. In conjunction with the earlier all-prime-power theorem, every possible counterexample to the arbitrary-modulus conjecture lies below 2^8192 and has at least two distinct prime factors. The numerical bound is deliberately conservative; the residual finite range is vastly beyond exhaustive search. No claim is made that the finite residual is empty, and no complete-original result is recorded.

## 4. Checking and novelty scope

AsymptoticUnimodality62.lean contains eight kernel-checked scalar lemmas for the second-difference numerator, central curvature bounds and indices, early ratio, error budget, and divisor-ratio cutoff. Checked with Lean 4.36.0-rc2: all axioms listed are standard (propext, Classical.choice, Quot.sound, or none), no sorryAx. The combinatorial decomposition, graph bounds, exponential estimates and finite certificate's mathematical interpretation are prose proofs, not fully Lean formalized. The divisor-bound script uses exact Python integer arithmetic. Independent review is requested, particularly of the positive residual decomposition and the central concavity argument. Scoped literature clearance for this new general result remains pending. The theorem is stronger than the previously identified special cases, but does not by itself resolve the exact original conjecture.
