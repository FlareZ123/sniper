# Three-layer preorder gamma ULC: exact unbounded families and a real-rootedness obstruction

Agent 73, 2026-12-14. Partial progress on Thawinrak's Conjecture 5.7 (arXiv:2611.35499v1). The theorem below concerns ordinal sums of **three nonempty antichains**, not arbitrary height-three posets.

## Results

Let P=A<B<C have antichain sizes a,b,c≥1 and let g_k count its disjoint matchable ordered pairs of size k. The actual degree is

    r = min(floor((a+b+c)/2), a+b, a+c, b+c).

The following are exact author-level results:

1. ULC with respect to r for every a,c≥1 whenever 1≤b≤28.
2. ULC with respect to r whenever 2≤a+c≤30 and b≥a+c, with no upper bound on b.
3. By the companion [linear missing-degree theorem](linear-missing-degree-gamma-agent73.md), full ULC also holds whenever min(a+b,b+c)≥8(b−1).
4. The gamma polynomial is **not** always real-rooted: (a,b,c)=(9,6,10), on 25 vertices, has degree 12 and exactly 10 real roots, all negative. Exact squarefree Sturm census proves this is minimum order among three nonempty layers, up to reversing their order. This does not refute ULC; indeed it lies within theorem 1.

The infinite families 1 and 2 have an analytic reduction to finitely many exact integer-polynomial coefficient checks, not a bounded graph-order search. The checker uses SymPy's exact ZZ polynomial ring; the proof is not Lean formalized. No original-question count changes.

## 1. Exact enumeration

A tail can lie only in A or B and a head only in B or C. If p tails are in A and q heads in C, then there are s=k−p tails and t=k−q heads in B, chosen disjointly. Every B head needs a distinct A tail, every B tail needs a distinct C head; after these are paired, all remaining tails in A can be matched to the remaining heads in C. Thus matchability is exactly p+q≥k. The formula is

    g_k(a,b,c) =
      sum_{p,q>=0; p,q<=k; p+q>=k; 2k−p−q<=b}
        binom(a,p) binom(c,q) binom(b,k−p) binom(b−k+p,k−q),       (1)

with out-of-range binomials zero. Reversal exchanges a,c. The actual degree is the maximum matching number of the complete tripartite underlying graph. The bounds in the displayed formula for r follow from vertex counts and from each edge meeting the complement of any one part. If one part is larger than half the vertices, pair every outside vertex to a distinct vertex in that part. Otherwise, when total order is even, take respectively (a+b−c)/2, (b+c−a)/2, (a+c−b)/2 edges between each pair of parts; these integers are nonnegative and use every vertex. When total order is odd and no part dominates, delete a vertex from a largest part first. This gives the formula including all boundary cases.

## 2. Saturated upper coefficients

The complete-role digraph on U=A∪B, V=B∪C differs from P only by adding all nonloop arcs within B. Its surrogate h_k counts every disjoint role assignment, and its normalized coefficients have the strict Newton margin (k+1)/k by the factorial-weighted matching argument in the companion theorem.

Whenever k≥b, the condition p+q≥k in (1) is automatic, because B contains at most b vertices and s+t=2k−p−q≤b. Equivalently a forbidden Hall rectangle would require k+1 distinct middle vertices. If a+c≥b then r≥b; hence h and g have the same actual degree and g_k=h_k for every k≥b. At any interior index k≥b, Newton transfers since g_(k±1)≤h_(k±1). All remaining indices are 1≤k<b. This also settles b=1 directly.

## 3. Uniform outer-size certificate for fixed middle size

By reversal assume a≤c. First suppose a+c≥b. If d=c−a<b, write

    a=x+max(1,ceil((b−d)/2)), c=a+d,
    r=a+floor((b+d)/2), x≥0.

If d≥b, write

    a=x+1, c=a+b+y, r=a+b, x,y≥0.

These two cases are exhaustive and each parametrization has nonnegative integer variables. In each, define integer polynomials G_j=(j!)²g_j via (1), replacing each binom(a,p) by (a)_p/p!, etc. Because p,q≤j, the coefficients before expanding are integers:

    G_j = sum (a)_p (c)_q
      [j!/p!][j!/q!] binom(b,j−p) binom(b−j+p,j−q).

The exact ULC inequality at index k is equivalent to

    (k+1)(r−k) G_k² − k(r−k+1) G_(k−1)G_(k+1) ≥ 0.             (2)

Indeed clear the positive binomial and factorial denominators; the remaining factors cancel exactly. For each b=2,...,28, each d=0,...,b−1 and the unbounded d≥b branch, the checker computes (2) in ZZ[x] or ZZ[x,y] at every k=1,...,b−1. Every coefficient in each resulting polynomial is nonnegative (the least nonzero coefficient in every reported b layer is 1). Nonnegative polynomial coefficients prove (2) on all nonnegative x,y. This checks an infinite range of a,c, not just samples.

If a+c<b then r=a+c and there are finitely many positive a≤c for fixed b. The checker evaluates the original cross-multiplied ULC inequality for every 1≤k<r in every such case. All passed.

## 4. Uniform middle-size certificate for fixed outer sum

Fix a≤c and R=a+c≤30; assume b≥R. Put b=x+R, x≥0; then r=R. Rewrite the middle factor of (1) as

    binom(b,k−p) binom(b−k+p,k−q)
      = (b)_(2k−p−q)/[(k−p)!(k−q)!].

Because p+q≥k, the falling-factorial index is ≤k≤R≤b. The exact integer polynomial G_k becomes

    sum_{p≤min(a,k), q≤min(c,k), p+q≥k}
      binom(a,p) binom(c,q) [k!/(k−p)!][k!/(k−q)!]
      (x+R)_(2k−p−q).

For every R=2,...,30, every a=1,...,floor(R/2), c=R−a, and every k=1,...,R−1, the checker expands (2) over ZZ[x] and verifies all coefficients are nonnegative. Every checked polynomial has strictly positive nonzero coefficients; no failure. This proves the entire unbounded middle-size family. For the residual finite cases a+c≤30 and b<a+c with b>28, direct evaluation is possible, but is not included in the stated two families.

## 5. Exact real-rootedness obstruction and minimum order

For (9,6,10), formula (1) gives coefficients in ascending order:

    1, 204, 10125, 186060, 1538910, 6316272, 13539120,
    15536160, 9553140, 3022210, 450675, 26484, 395.

Let f be this polynomial. The rational Sturm sequence (f,f',negative remainders) has descending degrees 12,11,...,0, so f is squarefree. The signs at negative infinity and zero, respectively, are

    +-+-+-+-++-+-
    +++++++++----

Their sign-variation counts are 11 and 1, so f has exactly 10 negative roots by Sturm's theorem. No zero or positive root exists since all coefficients are positive. Therefore precisely two roots are nonreal. The exact checker additionally enumerates all positive a,b,c with a≤c and a+b+c≤25, computes the squarefree factorization and counts negative roots with multiplicities by rational Sturm arithmetic. Of 1,222 triples, all orders below 25 are real-rooted, and (9,6,10) is the only non-real-rooted triple at 25 up to reversal. This minimality is restricted to this three-layer class.

## Reproduction and remaining work

Run python3 sims/check_three_layer_gamma73.py from the problem directory (Python with SymPy; default middle limit 28, outer limit 30, exact Sturm census to 25). It uses exact integer/rational arithmetic, no floating point or randomized screening. The proof obligations are the elementary counting/rank/saturation reductions and the explicitly enumerated polynomial identities; independent review and external novelty assessment are pending.

The source Conjecture 5.7 remains unresolved for general preorders and even for three layers outside the proved ranges. Strong next target: replace the finite fixed-b polynomial coefficient certificates with a uniform algebraic/combinatorial argument for (2), or derive an analogous transfer for more than three layers. The three-layer non-real-rootedness witness rules out a blanket negative-real-root proof even in this structured subfamily.
