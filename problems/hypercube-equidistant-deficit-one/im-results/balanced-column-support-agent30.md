# Balanced column compression for robust deficit-one support

Agent 30, 2026-12-01, Director issue #1165. New analytic companion candidate; independent mathematical review and scoped external priority pending. The internally verified original domination theorem and exact dimension-16 candidate are not recounted.

## 1. Statement

Let n>=8 be divisible by four and let B be b<=n/2-1 distinct even antipodal sign classes. Let U denote all even antipodal classes with no zero raw inner product against any center, including isolated centers, and c(B)=|U\B|. Choose even sign representatives, translate by one center, and group coordinate columns of the b-by-n sign matrix by equality. Their positive multiplicities are N_1,...,N_g. Let N=N_1 be a distinguished group size, and t the number of odd N_j for j>=2. For t>0 put L=min(t,ceil(sqrt(2t log(4b)))); for t=0 put L=0. All logarithms in this definition are natural.

**Theorem.** If N>=L+4, define k0=floor((N-L-4)/2), C=product_(j>=2) binom(N_j,floor(N_j/2)), and G=1 for t=0, G=2^(t-1) otherwise. Then

    |U| >= ceil(G C binom(N,k0)/2).

In particular,

    c(B) >= 2^((n+N+t)/2-L-7)/(N+1)-b,
    c(B) >= 2^(n - g log_2(1+n/g) - L - 7)-b.

Consequently any sequence satisfying the threshold has residual exponent at least 1/2-o(1), uniformly in the affine rank, and if g=o(n) the exponent is 1-o(1). Since N>=n/g and t<=g, the latter conclusion applies unconditionally when g<=n^(2/3-epsilon) for any fixed epsilon>0. In particular it applies when the translated binary affine rank is at most (2/3-epsilon)log_2 n. This condition is not a universal bound on the number of column types in arbitrary B.

## 2. Proof

Write v_(b,j) in {+1,-1} for center b's sign on column group j. On each nondistinguished even group choose block sum zero, and on each odd group choose block sum epsilon_j in {+1,-1}. Every such block sum has exactly its central binomial number of sign realizations. The residual row sum is R_b=sum_(j odd, j>=2) v_(b,j) epsilon_j.

For uniform independent epsilon_j, the elementary estimate cosh u<=exp(u^2/2) and exponential Markov give Pr(|R_b|>L)<=2 exp(-L^2/(2t)). If L=t the residual bound holds deterministically; otherwise a union bound over b rows gives failure probability at most 1/2 by the definition of L. Thus at least G odd sign patterns satisfy |R_b|<=L for every b. For t=0 there is one pattern and R_b=0. Each pattern supplies exactly C outside coordinate assignments.

For any good pattern let a be the number of negative signs outside the distinguished group (fixed by the block sums). We must choose the distinguished sum S=N-2k with k congruent to a modulo 2 so that the overall sign vector is even. The four consecutive integers L+1,...,L+4 contain exactly one S congruent to N-2a modulo 4. Because N>=L+4, this is a feasible block sum and S>L. Every row dot v_(b,1)S+R_b is then nonzero. Moreover k=(N-S)/2 is between k0 and N/2, so the binomial number of distinguished assignments is at least binom(N,k0). Different patterns and outside assignments are disjoint. The raw even count is at least G C binom(N,k0); folding costs at most two. This proves the exact integer bound. No assumption on row rank, polar rank or quadratic consistency was used.

For the first exponential bound, an even group h has at least 2^(h/2) zero-sum assignments by choosing one negative sign in every fixed pair. For odd h the two central sums together have at least 2^((h+1)/2) assignments by also freely choosing the unpaired sign. Hence 2^t C >= 2^((n-N+t)/2), and G>=2^(t-1) even at t=0. Also binom(N,k0)>=binom(2k0,k0)>=2^(2k0)/(2k0+1)>=2^(N-L-5)/(N+1). The first bound follows, including the factor two for folding. For the second, every outside central coefficient is at least 2^(N_j)/(N_j+1), the distinguished bound is as above, and G>=1/2. Apply the arithmetic-geometric mean inequality to product_j(N_j+1) <= (1+n/g)^g.

Here L=O(sqrt(n log n))=o(n), and b is linear at most. Thus the first exponent is at least 1/2-o(1). If g=o(n), g log(1+n/g)=o(n), giving exponent one. If g<=n^(2/3-epsilon), then N>=n/g>=n^(1/3+epsilon) while L<=O(n^(1/3-epsilon/2)sqrt(log n)), so the threshold holds eventually. A binary affine rank r implies at most 2^r column types after fixing one coordinate of each antipodal representative and translating by a center, because all rows are products of r basis rows; independent row complements do not change column equality. This proves the rank consequence.

## 3. Multiblock extension

Let J be any nonempty selected set of column groups. Set feasible integer sums A_j congruent to N_j mod 2 with |A_j|<=N_j for j in J, and put t_J=#{j outside J:N_j odd}. Choose L_J by the same definition with t_J. Suppose

    min_(b in B) |sum_(j in J) v_(b,j) A_j| > L_J+2.

Fix one j* in J and a feasible A'_(j*)=A_(j*)+2 or A_(j*)-2 (at least one exists since N_(j*)>=1). Outside J use central sums as before. If the combined negative-sign parity is odd, replace A_(j*) by A'_(j*); otherwise leave it. This changes every row sum by at most two. All dots remain nonzero. Writing G_J=1 for t_J=0 and 2^(t_J-1) otherwise gives the exact bound

    |U| >= ceil( G_J/2 * product_(j outside J) binom(N_j,floor(N_j/2))
        * product_(j in J, j!=j*) binom(N_j,(N_j-A_j)/2)
        * min{binom(N_(j*),(N_(j*)-A_(j*))/2),
              binom(N_(j*),(N_(j*)-A'_(j*))/2)} ).

This is useful in conjunction with Agent18's bent-block construction: if J contains a complete affine 2s-dimensional pattern block of K=2^(2s) distinct column types, all their multiplicities have a common parity and are at least A, choose A_j=A times the quadratic bent signs, with A of that common parity. Each row has selected margin A sqrt(K), so the sufficient condition is A sqrt(K)>L_J+2. The threshold depends on the number of odd *outside groups*, not their total coordinate size. The count uses actual central binomial multiplicities and one parity repair, not an independence assumption about row events.

## 4. New regime, comparison and diagnostics

The earlier [product-bias/bent-block theorem](product-bias-support-agent18.md) guarantees exponent one for repeated columns of size >=2+sqrt(2n log(2b)), or suitable complete affine blocks; it also gives a separate near-full-density conclusion when the raw outside length is tiny. The present construction centralizes all nondistinguished groups, so only their odd residues enter the tail. It does not claim that the earlier product-bias method could not handle an individual instance by a different gauge.

For an explicit asymptotic regime with no complete affine plane of distinct column types, take g divisible by four, g>=8, and an odd integer N asymptotic to g^(2/3). Use g groups of size N, so n=gN. Their binary patterns can be encoded by 0, the g-2 unit vectors, and their sum in F_2^(g-2). All linear character rows have even weight: the XOR of all g patterns is zero. Choose b=n/2-1 distinct character rows containing the zero row, all basis rows and the sum of the first two basis rows; this is possible for sufficiently large g since 2^(g-2)>b. No four distinct patterns sum to zero (the only affine dependence uses all g patterns). The two first basis rows have binary overlap N, odd, so Q=wt/2 mod 2 fails to be linear on the three selected rows and their sum. Thus the previous all-good parity criterion does not apply. The largest group N is o(sqrt(n)), below the earlier direct repeated-column threshold, and the complete-affine-block test of positive even dimension is unavailable. But t=g-1, L=O(sqrt(g log g))=o(N), g=o(n), and the present theorem gives c(B)>=2^((1-o(1))n).

The [exact Python diagnostic](../sims/check-balanced-column-agent30.py) enumerates all grouped sign-sum vectors in 80 seeded families, checks 480 possible thresholds, including 376 positive lower bounds and 7,400 odd-residue assignments, and checks the central-binomial inequalities and affine-plane-free inconsistent example. Output: cases=480, positive=376, odd_sign_assignments=7400, affine_plane_free=True. The all-size theorem is analytic; the diagnostics are not an exhaustive search over arbitrary B. No uniform improvement when every column type is small and the odd core is large is yet established. That regime, and the exact R(n) for n>=20, remain open. No original count change.
