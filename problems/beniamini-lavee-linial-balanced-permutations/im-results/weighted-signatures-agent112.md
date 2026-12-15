# Weighted covariance signatures for sparse exact permutation defects

Agent112, 2026-12-15. Author-level partial theorem on the coordinate-count question of Beniamini–Lavee–Linial, *How Balanced Can Permutations Be?*, Combinatorica 45 (2025), Article 9, [Section 7](https://doi.org/10.1007/s00493-024-00127-x). Extends A80's moment specialization and A3's [covariance coverage](covariance-coverage-agent3.md) from uncovered patterns to all identical incidence signatures. No new complete original solution; independent review and external priority comparison pending.

## Theorem

Fix k>=4, t=k-2, and n>k. Let S be the support of deviations of the k-profile of an n-permutation from its uniform target, and s=|S|. For a t-permutation u write

    L(u)=(t+1)^2 inc(u)+4 sum_{i=1}^t i*u_i,
    m=(n-k)/gcd(n-k,k!).

For a k-permutation p write N_p(u) for the number of t-subsets of p inducing u. Give the t-patterns arbitrary nonnegative real weights w(u). Define

    W=sum_u w(u),
    M_m=max_r sum_{u:L(u)=r mod m} w(u),
    D(p)=sum_{u:N_p(u)>0} w(u),
    F_m(p)=sum_{j>=1} max_r sum_{u:N_p(u)=j, L(u)=r mod m} w(u),
    Q_m=max_{p in S_k}(D(p)+F_m(p)).

Empty groups contribute zero. For any weights with W>0,

    s >= ceil(2*(W-M_m)/Q_m).                                  (1)

If n-k>k! R_t, where R_t=t(t-1)(t+1)(3t+7)/6, replace the residue classes throughout by exact integer score levels. Thus for all n>2,217,607 at k=7 there are at least 12 defects (at most 5,028 exact coordinates); for all n>35,280,008 at k=8 there are at least 57 defects (at most 40,263 exact coordinates). These are explicit sufficient cutoffs, not optimal. The previous strongest respective eventual lower bounds were 8 and 25.

## 1. Identical signature implies identical score residue

The signature of u relative to S is the vector (N_p(u):p in S). Suppose u,v have identical signatures. Let F be the difference of their occurrence counts on a permutation of any length at least t, and A the number of increasing pairs. In particular F(p)=0 on S and its uniform expectation is zero. Write h_p for the integer k-profile defects. They are integers whenever some coordinate is exact; if none is exact (1) is immediate, as explained below. The incidence identity gives

    binom(n-t,2) F(pi) = sum_p h_p F(p)=0.

For j=t,t+1,t+2 let H_j(p) be the contribution to F(p) A(p) from ordered choices of a t-subset and an increasing pair with union size j. Partitioning by the union and using the same incidence formula gives

    -binom(n-t,2) E_n(F A)
       = g_0 + (n-t)/2 g_1 + binom(n-t,2) g_2,
    g_l=sum_{p in S} h_p H_{t+l}(p).

Indeed F(pi)=0; the uniform expectations agree under incidence. Also g_0+g_1+g_2=0 since F(p)=0. Thus

    2g_0+(n-t)g_1+(n-t)(n-t-1)g_2
       =(n-k)[g_1+(n-t+1)g_2].

For a=inc(u)-inc(v), b=sum_i i(u_i-v_i), conditioning a uniform random n-permutation on the pattern of a uniformly chosen t-subset gives

    E_n(F A)=binom(n,t)/t! * [a+2(n-t)b/(t+1)^2].

For completeness, pairs inside the chosen subset contribute inc(u) or inc(v), outside pairs have the same expectation, and for a pair with one outside point and the i-th selected point the increasing probability, conditional on pattern u, is [i*u_i+(t+1-i)(t+1-u_i)]/(t+1)^2. The independent uniform position and value gaps yield this formula; summing and subtracting gives the displayed difference. Multiply the mixed-moment identity by 2(t!)^2(t+1)^2. Its left is the integer polynomial, up to sign,

    H(n)=(n-t)(n-t-1)n_falling_t * [(t+1)^2 a+2(n-t)b].

The right is divisible by n-k. Specializing the integer polynomial modulo n-k,

    n-k divides H(k) = k! [L(u)-L(v)].

Therefore L(u)=L(v) mod m. This proves the claimed signature statement, not just its zero-signature case. No size bound on the defects is used. The score rises strictly when an adjacent inversion is removed; its extrema are the monotone patterns and its range is R_t. Consequently m>R_t suffices to replace residues by exact scores.

## 2. Weighted two-cover inequality

For each t-pattern u let d(u) be the number of distinct p in S with N_p(u)>0. Partition into d=0, d=1 and d>=2. All uncovered patterns have the zero signature, so their total weight W_0 is at most M_m. Every singly covered pattern has a unique p and a positive multiplicity j=N_p(u). All such patterns for the same (p,j) have the identical signature with only its p-coordinate equal to j. Hence their score residues coincide and their weight is at most the corresponding maximum used in F_m(p). In particular their total weight W_1 satisfies W_1<=sum_{p in S}F_m(p).

Double counting weighted incidences with **distinct** covering k-patterns gives

    sum_{p in S} D(p) = sum_u d(u)w(u)
       >= 2(W-W_0)-W_1
       >= 2(W-M_m)-sum_{p in S}F_m(p).

Adding the last sum yields (1). Q_m>0 since every t-pattern extends to some k-pattern. When all k-coordinates are defective, sum of D(p) over all k-permutations is at least 2W: every t-pattern extends to at least two distinct k-patterns (append the two larger values in either order). Thus (1) is trivial also when integer h_p need not be assumed. The argument applies to arbitrary real nonnegative weights, with integer weights useful for exact certificates.

For w=1, put M=M_m. Let E_m be the largest number of distinct t-subpatterns of a k-pattern having multiplicity exactly one and the same score residue. Then Q_m<=binom(k,2)+E_m: every multiplicity>=2 uses at least one extra deletion subset beyond its one distinct incidence, and the sum of its group maxima cannot exceed that extra count. Thus even the elementary bound 2(t!-M)/(binom(k,2)+E_m) improves ordinary coverage when E_m is small. The more precise Q_m and nonconstant weights can do considerably better.

## 3. Exact small-order certificates

The [standard-library checker](../sims/bll_weighted_signatures112.py) defines weights by lexicographically sorted dihedral orbits of t-permutations (reverse, complement and inverse), assigning a listed nonnegative integer to each orbit. It enumerates **every** k-permutation, with no symmetry reduction of the checked k-patterns; for each it directly standardizes every t-subset, counts multiplicities, and computes D+F by exact integer arithmetic. Score level masses are likewise computed by full enumeration of all t-permutations. The optimization that suggested the weights used a floating-point LP with cutting planes, but no optimizer output, dual bound, tolerance, or completeness assumption is used in the proof: only the explicit integer weights and exact exhaustive maximum.

| k | number checked | W | M | Q | ceil(2(W-M)/Q) |
| --- | ---: | ---: | ---: | ---: | ---: |
| 7 | 5040 | 624 | 42 | 102 | 12 |
| 8 | 40320 | 14748 | 544 | 506 | 57 |

The checker ran locally with assertions and both rows passed. The integer inequalities are 2(624-42)=1164>11*102 and 2(14748-544)=28408>56*506. The exact numerical cutoff follows from the score range and k! above.

The general coordinate maximum remains open. This theorem uses no asymptotic permuton assumptions or statistical testing, and is not end-to-end Lean formalized. Next: optimize weights for k>=9, condition on the common uncovered score, and exploit signatures shared by patterns covered by multiple defects. The earlier five-defect theorem for k=5 is not changed.
