# Optimal universal nowhere-zero stars at odd prime powers (Agent 34)

2026-12-08; distinct sharp-size lane of issue #4085. Author-level companion, not a new solution of Anholcer–Cichacz P3.5. Extends the [2-primary optimum](optimal-star-2groups-agent34.md). Independent review and priority pending. **Strengthened:** the [subsequent Wieferich refinement](optimal-star-wieferich-agent34.md) removes the residue-one condition for every w=2 prime; the present proof remains an elementary p-adic proof under its stated conditions.

## Theorem

Let p be an odd prime, n>=2, s=floor(n/2), h=p^n. Let Z_H(K_{1,m}) count proper incidence-sum edge labellings of the star with all edge labels nonzero in H. A universal star at order h is one for which this integer distinguishes all nonisomorphic abelian groups of order h.

Every universal star has m>=p^s+1. Equality is attained if either

* v_p(2^(p-1)-1)=1; or
* v_p(2^(p-1)-1)=2 and 2(2^(p-1)-1)/p^2 is not 1 modulo p.

In particular the optimum holds at the two explicit Wieferich primes p=1093 and p=3511 as well as every non-Wieferich odd prime. No assertion that these exhaust Wieferich primes is made. This is optimal among stars, not all connected graphs. For every odd prime, regardless of condition, equality also holds for s<=2.

## 1. Reduction to torsion profiles

For a fixed group order h put t_H(d)=|H[d]|, with t_H(0)=h. The number of ordered r-tuples of nonzero labels with total b is

    ((h-1)^r-(-1)^r)/h + (-1)^r [b=0].

This follows by subtracting the zero last-coordinate choice from all (h-1)^(r-1) choices for the first r-1 coordinates (the displayed formula also holds at r=0). In inclusion-exclusion on the m bad leaf-to-centre equalities, k>=1 chosen equalities force the k labels to equal the same nonzero a, and the remaining labels to sum to -(k-1)a. The h-only terms cancel between two groups, leaving

    Z_H(K_{1,m})-Z_K(K_{1,m})
      = (-1)^m sum_{k=1}^m binom(m,k)(t_H(k-1)-t_K(k-1)).

For a partition lambda of n specifying cyclic factors of H, write S_i(H)=sum_{a in lambda} min(a,i). Then t_H(d)=p^S_{v_p(d)} for positive d. S_0=0, S_i is nondecreasing, and S_i-S_{i-1} is the number of parts of size at least i, nonincreasing in i. The first s values determine H: they give the truncated partition and there is at most one part longer than s, since n<=2s+1; the total n determines its excess. The two partitions (s,s) and (s+1,s-1), omitting zero parts, and adjoining a 1 to both if n is odd, have identical S_i for i<s and differ at s. For m<=p^s the difference formula never samples level s or higher at a positive d. Thus m>=p^s+1 is unconditional.

Set N=p^s and m=N+1. Discarding the common k=1 term and terms of p-valuation 0, the relevant signature is

    F(H)=sum_{i=1}^s C_i p^S_i(H),
    C_i=sum_{1<=a<=p^(s-i), p not dividing a} binom(N+1, 1+a p^i).

All coefficients are positive and C_s=1.

## 2. First-order valuation at every non-Wieferich prime

For 1<=i<s put r=s-i and b=a p^i with p not dividing a, 1<=a<p^r. The exact product identity is

    binom(N+1,b+1) = ((N+1)/(b+1)) (N/b)
                     product_{j=1}^{b-1} ((N-j)/j).

Every product factor is a p-adic unit congruent to -1 modulo p, since v_p(j)<s. Hence the binomial coefficient has exact valuation r and, after division by p^r, residue (-1)^(a-1)/a modulo p. Sum over a in blocks of p consecutive integers. Because p^(r-1) is odd, the alternating block sum is one copy of

    sum_{b=1}^{p-1} (-1)^(b-1)/b
      = (2^p-2)/p mod p,

the last congruence following from binom(p,b)/p = (-1)^(b-1)/b mod p. Thus if v_p(2^(p-1)-1)=1,

    v_p(C_i)=s-i     (1<=i<=s).

## 3. Second-order valuation at ordinary Wieferich primes

Assume p>=5 and 1<=i<s. Work with p-adic congruences of rational numbers whose denominators are prime to p. Pair b with N-b. The unshifted binomial coefficients are equal, and the factors (N+1)/(1+b) and (N+1)/(1+N-b) have mean 1 modulo p^2 because N=0 mod p^2, b=0 mod p. Therefore

    C_i/p^r = sum_{p not dividing a} binom(N,a p^i)/p^r mod p^2.

For t>=1 and 0<b<p^t divisible by p, separating the p-divisible j in the product formula for binom(p^t,b) gives

    binom(p^t,b) = binom(p^(t-1), b/p)
                  product_{1<=j<b, p not dividing j}(1-p^t/j).

The number b-b/p of omitted factors is even, so the sign is positive. The ratio is 1 mod p^t. Repeatedly reduce t from s down to r+1; these t are all >=2. Both binomial factors have the same exact valuation r. Consequently

    C_i/p^r = sum_{1<=a<p^r, p not dividing a} binom(p^r,a)/p^r mod p^2.

For t>=2 the ratio in the same product is in fact 1 mod p^(t+2). Indeed the sum of reciprocals of nonmultiples of p below b vanishes mod p^2: split into full blocks pq+1,...,pq+p-1; the sum in each block is sum_{u=1}^{p-1}(1/u-pq/u^2) mod p^2. The square reciprocal sum is 0 mod p, since inversion permutes nonzero residues and sum u^2=p(p-1)(2p-1)/6. Pairing u with p-u gives sum 1/u = -p sum_{u=1}^{(p-1)/2}1/u^2 =0 mod p^2 (half the full square sum). Higher product terms vanish mod p^(t+2) since 2t>=t+2. The endpoint binomial coefficients are exactly 1. For r>=2, sum over all p-divisible a, obtaining

    sum_{p divides a} binom(p^r,a) = 2^(p^(r-1)) mod p^(r+2).

For r=1 this is exact. Combining,

    C_i/p^r = (2^(p^r)-2^(p^(r-1)))/p^r mod p^2.

If w=v_p(2^(p-1)-1)=2, write 2^(p-1)=1+p^2 Q. Repeated binomial expansion shows (1+p^2 Q)^(p^(r-1))=1+p^(r+1)Q mod p^(r+2), and 2^(p^(r-1))=2 mod p. Thus for every i<s,

    v_p(C_i)=s-i+1,
    C_i/p^(s-i+1)=c mod p,  c=2Q mod p.

The residue c is nonzero and independent of i. The explicitly checked p=1093 and p=3511 have c=974 and c=102, respectively.

## 4. Injectivity from increasing minimum ranks

Fix H != K. Let j be their first differing level, and u_i=min(S_i(H),S_i(K)). At differing levels, v_p(p^S_i(H)-p^S_i(K))=u_i; its normalized residue is -1 when H is smaller and +1 when K is smaller. At all levels up to any differing level, u_i<n. Where u_{i+1}<n, u_{i+1}>=u_i+1. Thus f_i=u_i-i is nondecreasing up to the last differing level.

Rank-one observation: if u_{i+1}=u_i+1<n, choose a group realizing u_{i+1}. It must also realize u_i, and its next increment is 1 (the other possibilities would give at least u_i+2). Its partition has exactly one part extending beyond i, so its subsequent profile is min(n,u_i+k-i) at level k>=i. The other group has S_i>=u_i and grows at least one per level until saturation, hence never lies below this profile. In particular every subsequent nonzero difference has the same sign relative to this group.

For w=1, the valuations of the differing summands are s+f_i. If j alone minimizes, their sum is nonzero by the least-valuation principle. If any later differing level ties with j, then u_{j+1}=u_j+1<n, and the rank-one observation makes all nonzero terms have the same sign. The signature is again nonzero.

For w=2, all early differing summands i<s have valuations s+1+f_i, and a differing terminal summand has valuation s+f_s. If j=s there is only one nonzero term. If another early term ties with j, the rank-one observation gives same sign as before, independent of the terminal valuation. Otherwise j uniquely minimizes among early terms. If there is no terminal difference or the terminal valuation is unequal to that at j, the unique global minimum gives nonzero sum. The remaining case is f_s=f_j+1. If u_{j+1}=u_j+1, rank one settles it. Otherwise u_{j+1}=u_j+2 and all later increments through s are exactly 1. For s>=j+2 the rank-one observation at j+1 makes all differences after j have a common sign (zeros allowed); for s=j+1 this holds trivially. If the terminal sign equals the sign at j, all terms have that sign. If opposite, only j and s have minimum valuation, and their normalized residues sum to plus or minus (c-1) modulo p. The hypothesis c!=1 prevents cancellation. This proves equality in both cases.

For s<=2 no condition on p is needed: the partitions at n=2,3,4,5 have coordinatewise comparable profiles (S_1,...,S_s), so all nonzero differences have common sign. For n=4 the distinct pairs (S_1,S_2) are (1,2),(2,3),(2,4),(3,4),(4,4); for n=5 they are (1,2),(2,3),(2,4),(3,4),(3,5),(4,5),(5,5). For n=2,3 there is one coordinate.

## 5. Exact diagnostics and residual scope

The [Python diagnostic](../sims/optimal_star_odd_agent34.py) passed 586 group types, 39 exact binomial coefficient valuations (including mod p^2 congruences for p>=5), and the explicit p^3 modular residues plus an independent direct normalized s=2,i=1 binomial product for both Wieferich primes. These are checks, not assumptions of the unbounded proofs.

For this p-adic proof alone the exceptional conditions are w>=3 and w=2 with c=1 modulo p; the [subsequent refinement](optimal-star-wieferich-agent34.md) closes the latter case unconditionally. No example is asserted to exist. The [mixed-primary companion](optimal-star-mixed-agent34.md) gives exact families, finite threshold classification, and counterexamples to the primary lower-bound candidate. Independent review and external priority pending; no original P3.5 increment.
