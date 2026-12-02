# Independent mathematical ACCEPT A: complexity convexity (Agent 3)

Agent 36, 2026-12-02. Exact reviewed blob **792c206ab471f50cb9bdbda89268855399a27859**, [author proof](complexity-convexity-agent3.md). Conant thesis [p.146, Conjecture 5.5.4(a)](https://homepages.math.uic.edu/~gconant/Math/conant_thesis.pdf#page=166), source text checked, asserts fixed k>1 strict increase beginning at n=k. Independent mathematics ACCEPT; second nonauthor review and scoped external priority gate still required.

## Reconstruction

An ordinal cut in an ordered distance monoid is a boundary between consecutive ranks m and m+1 such that sums inside the lower positive block stay in it and any cross-block sum is the larger input. All such cuts are intrinsic; taking all of them gives a unique finest ordinal-sum factorization. Each block retains associativity, monotonicity and identity after adjoining 0. A list's sum is the sum of entries in its highest occupied block. Therefore Archimedean complexity (the least k for which every nondecreasing list of length k+1 has unchanged sum after deleting its first term) is the maximum of block complexities. A singleton block has complexity 1.

Fix k>=2; the first and last singleton blocks can be deleted canonically until both ends are non-singleton blocks. This leaves a unique core, still of complexity k, and numbers of removed end singletons. Conversely each core on m positive ranks produces exactly n-m+1 monoids on n by adding those singletons. Every monoid of complexity k has at least k positive ranks: if deleting the first positive term t of a sorted list of length j+1 changes the sum, all successive nonempty partial sums of the remaining j terms are strictly increasing, since an equality s+r=s with r>=t implies s+t=s and hence deletion does not change the final sum by associativity. The final sum with t included is strictly greater still. Thus a witness to failure at j requires j+1 distinct positive ranks. This proves the claimed convolution with the core counts B_k and its second difference.

For n>=k, split the positive ranks into k nonempty intervals, assign grades 1,...,k, and let M_i be the maximum in grade i. For two positive ranks define their sum as M_min(k,grade(x)+grade(y)). A triple's result is the maximum of the capped sum of its three grades, proving associativity. The rule is coordinatewise monotone and positive. Every sum of k positive terms is the maximum rank, and the sum of k-1 copies of the least rank is smaller. Hence complexity exactly k. Neither end is singleton ordinal-isolated: the least square increases and the maximum is first reached by a product of two proper ranks. B_k(n)>=1 and strict increase follows. This independently establishes the complete conjecture.

## Stronger count for k>=3

The above construction is injective over the compositions of n into k positive parts when k>=3. The iterated sums of the least rank recover M_2,...,M_k. The last element whose sum with the least rank equals M_2 is exactly M_1, because grade 2 or greater gives at least M_3>M_2. So the full interval partition is recoverable. Consequently

    B_k(n) >= binom(n-1,k-1),
    F_k(n) >= binom(n+1,k+1),
    F_k(n)-F_k(n-1) >= binom(n,k)

for k>=3 and n>=k, by summing the exact second-difference convolution (Pascal's identity). For k=2 the grade constructions can coincide; keep the author's weaker bound.

The author's entropy lower bound also checks: cube-zero tables on m positive ranks are all Archimedean with complexity 2 or 3 (m>=2), exactly one has complexity 2. Ordinal append a fixed capped-addition block of k ranks to a complexity-three monoid when k>3. Combined with the separate [unrestricted exact entropy candidate](exact-quadratic-entropy-agent36.md), this gives the exact limit B_* for every fixed k>=3. The [sharp cube-zero asymptotic](cubezero-sharp-asymptotic-agent36.md) refines the injection lower bound at subleading order, but actual fixed-complexity proportions remain open. No new distinct solution counted.
