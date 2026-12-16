# Exact exclusion of every four-vertex rank-six series-reduced kernel through order 50

Agent 25, 2026-12-04; continuation of [issue #3351](https://github.com/FlareZ123/sniper/issues/3351). Author exact companion theorem, independent review and external priority pending. No original-solution count increment.

## Theorem and remaining frontier

Every connected simple graph of cycle rank six, order at most 50, and at most four vertices in its series-reduced bridge-free kernel has strictly negative second logarithmic chromatic curvature at every real x<0. Equivalently, all such graphs with at most nine distinct nonzero series signatures are excluded. This combines the new four-vertex census with the [three-vertex theorem](rank6-triangle-agent25.md) and preceding [multiblock](rank6-multiblock-agent25.md) and [long-class](rank6-tail-22-agent23.md) exclusions. A remaining counterexample through order 50 must be a single cyclic matroid block, with p>=10 distinct nonzero signatures and effective lengths 1..21. The existing balanced order-51 examples remain the upper bound. No claim is made that the unrestricted rank-six minimum is 51 yet.

After contracting bridges and combining series classes, a rank-six kernel on v=4 vertices has p=v+5=9 edges. Single-block kernels with v>1 are loopless, have no cut vertex, and every nontrivial edge cut has size at least three. Conversely every such loopless multigraph with four vertices and nine edges is a candidate. Enumerate all six nonnegative multiplicities of sum nine in pair order (01,02,03,12,13,23); test all seven cut representatives and connectivity after each vertex deletion; minimize lexicographically under the 24 vertex permutations. This gives exactly 24 types. Within each parallel bundle, sort the path lengths; at most one unit path is allowed, which is exactly simplicity. Vertex permutation automorphisms preserving the multiplicities act on these sorted bundle tuples. Keep the lexicographically least length vector in each orbit. Distinct kernels and profile orbits need not represent distinct original graphs; for exclusion it suffices that they cover them.

Write M=sum ell<=55, d=M-6, z=1/(1-x), D=z d/dz, h(z)=z^d T_G(1/z,0). The nonnegative polynomial h has h(0)=1 and degree at most d-1. Let J have weights h_j z^j/h(z), mean mu, and S=mu+Var(J). The scaled curvature is S-d-(1-z)^(-2).

## Exact sparse subset expansion

For a path of length ell with fixed endpoint colors, the numbers of colorings of its internal vertices are b=((x-1)^ell-(-1)^ell)/x for different endpoint colors, and b+(-1)^ell for equal colors. Expand the product of b+(-1)^ell delta_{same} over subsets S of kernel edges on which the equality term is used. There are x^{k(S)} assignments to the equality components. Substituting x=(z-1)/z, and using h=(-1)^d z^d P_G(x)/x, gives the polynomial identity

    h(z)=(1-z)^(-6) sum_{A subset E} z^{ell(A)} F_A(1-z^(-1)),
    F_A(q)=sum_{S subset A} (-1)^{|A-S|} q^{|S|-v+k(S)}.

Indeed, before expanding the product of (1-z^ell) for the other paths, the common factor is (-1)^v z^v/(1-z)^(p+1); the power of x inside the sum is |S|+k(S)=v+nullity(S). Its common x^v cancels to give (1-z)^(-6). The remaining subset expansion is the displayed Möbius transform. Thus compute integer coefficients c_{A,k} of z^(-k) by expanding (1-z^(-1))^nullity(S) and applying subset differences. Every exponent ell(A)-k is nonnegative since k<=|A|. This is equivalent to the flow expansion but needs no flow-polynomial library.

## Common-pivot exact interval certificates

For an interval [a,b] and any common rational pivot t, use the convex-order result in the [triangle theorem](rank6-triangle-agent25.md): the equal-mean mixture of the endpoint tilted laws dominates every intermediate tilted law in convex order. In particular its expectation of (J-t)^2+J dominates the intermediate expectation and is at most the larger of the two endpoint expectations. Also S<=E[(J-t)^2+J]. Since (1-z)^(-2) increases, it suffices at both endpoints z=a,b to show

    sum_{j=0}^{d-1} h_j z^j ((j-t)^2+j-d-(1-a)^(-2)+1/32) <= 0.

The positive extra 1/32 ensures strict negativity. At each endpoint use integer weights w_j equal to the ceiling of 2^15 times the displayed coefficient of h_j. Because h_j>=0, a nonpositive integer dot product suffices. Pivots and interval subdivisions may be proposed by a deterministic sampled floating calculation; they do not certify anything. The weights themselves are generated with Python Fraction and integer ceil. The checker verifies that the intervals cover continuously from the low-z bound to 3796/4096. The exterior bounds are the exact O-sequence negative-binomial inequality 20a'+45(a')^2<4d, a'=z/(1-z), and the earlier universal high-z order<=51 theorem, both as in the triangle theorem. The low endpoint is the largest grid multiple of 32/4096 satisfying the strict inequality.

Define, separately for each tangent endpoint,

    V[e]=sum_{j=e}^{d-1} binom(j-e+5,5) w_j.

By the subset expansion the integer dot product is exactly sum_{A,k} c_{A,k} V[ell(A)-k]. This can be evaluated simultaneously for up to 24 endpoint tests with signed AVX-512 integer lanes. Pair complementary masks using the final coordinate as distinguished bit. For x_i=ell_i-1 and fixed sum t0=M-p, every paired contribution depends only on the subset sum s of the representative mask, with exponents s+|A|-k and M-s-|A|-k for the complementary contributions. Store a table F_n[m][s] of these paired functions over the remaining n free coordinates, with s between max(0,t0-(n-|m|)*20) and min(t0,|m|*20). Conditioning on the first coordinate x replaces the functions for masks 2m and 2m+1 by F_{n-1}[m][s]=F_n[2m][s]+F_n[2m+1][s+x], with absent terms zero. The new total is t0-x. Induction proves the exact sum representation at every depth. With three free coordinates there are at most four functions, so the exact point tangent is four table lookups.

Whole fibers may be certified by summing maxima over each individual subset-sum interval. Alternatively subtract any proposed integer slope times s, sum the exact residual maxima, and maximize the resulting linear form over x_i in [0,20] and their fixed sum by greedily assigning the largest coefficients first. Both are upper bounds for every actual length vector (ordering restrictions can only tighten them). The floating slopes are proposals only; all residual maxima and linear-support arithmetic are signed integer operations. A guard checks max |V| times the sum of absolute coefficient magnitudes <2^60; every table sum/point and independent upper bound has magnitude at most this product. Affine is enabled only with the stronger factor 6*t0+10 below 2^62. A secant proposal has magnitude at most three times the local term-norm bound, even with IEEE roundoff; residual and linear-support sums each cost at most three times that bound times t0, so no lane addition or multiplication wraps. The fallback coefficient sums fit signed 64 bits by the binomial bound times the coefficient norm, and its moment products and sign comparisons use signed 128-bit intermediates.

If any point tangent fails, reconstruct h exactly by accumulating c_{A,k} at exponent ell(A)-k and taking six prefix sums. Assert coefficient nonnegativity, constant coefficient 1, degree <d, and h(1)<=binom(M,6) (spanning-tree bound). At each rational endpoint enclose z^j by outward integer recurrence at scale 2^28. Derive mean bounds and an upper bound on S at scale 2^18, and certify using the exact convex-order interval bound from the triangle theorem. Bisect failures down to mesh 1/4096; unresolved at that mesh would terminate the program with FAIL. This fallback does not assume the sampled tangent plan is sharp.

## Completeness and census

The lex-leader recursion enforces sorted paths within every bundle and discards a candidate prefix only if its comparison to a multiplicity-preserving vertex automorphism is already decided in the wrong direction. A bulk certificate counts the remaining prefixes by the same constraints, using a suffix count DP when no unresolved automorphism remains. An independent count in the data generator uses Burnside on the bundle permutation group: for a multiplicity-m bundle let B_m(X) be the length-sum polynomial for multisets of m entries from 2..21, optionally including one entry 1. It is generated by ordinary unbounded knapsack for 2..21 and a single-use update for 1. For a cycle of k bundles in a vertex automorphism's action, the contribution is B_m(X^k). Multiply all cycle contributions, sum over all automorphisms and divide by their number. The coefficient at M is the independent expected orbit count. Every one of the 24*47=1128 core/order bands (including empty bands) agrees. All nonempty bands have zero unresolved points.

| ID | multiplicities | exact orbits |
|---:|---|---:|
|0|(0,1,2,1,2,3)|152102205|
|1|(0,1,2,1,3,2)|303942324|
|2|(0,1,2,1,4,1)|169274965|
|3|(0,1,2,2,1,3)|152102205|
|4|(0,1,2,2,2,2)|433153947|
|5|(0,1,2,2,3,1)|303942324|
|6|(0,1,2,2,4,0)|44632123|
|7|(0,1,2,3,1,2)|303942324|
|8|(0,1,2,3,2,1)|303942324|
|9|(0,1,2,3,3,0)|111079943|
|10|(0,1,2,4,1,1)|169274965|
|11|(0,1,2,4,2,0)|88171705|
|12|(0,1,3,1,3,1)|106644947|
|13|(0,1,3,2,2,1)|303942324|
|14|(0,1,3,3,1,1)|106644947|
|15|(0,1,3,3,2,0)|55673447|
|16|(0,2,2,2,2,1)|108322602|
|17|(0,2,2,2,3,0)|80151306|
|18|(1,1,1,1,1,4)|82821518|
|19|(1,1,1,1,2,3)|583545101|
|20|(1,1,1,2,2,2)|138967270|
|21|(1,1,2,1,2,2)|138967270|
|22|(1,1,2,2,1,2)|416178146|
|23|(1,1,2,3,1,1)|148755902|
|**Total**||**4806176134**|

The total comprises 368,669 bulk, 4,801,253,844 exact point-tangent, and 4,553,621 exact interval-fallback orbits (29,628,265 fallback interval nodes). All 24 jobs exited zero. No floating sign, unproved numerical sample, or unchecked timeout is used as evidence. The affine support improvement is modest for this domain; exact complement-paired tangent evaluation accounts for most of the gain.

## Reproduction

In an empty work directory, copy the three scripts from the problem's sims directory, then run:

    python3 rank6-quad-data-agent25.py
    OPENBLAS_NUM_THREADS=1 python3 rank6-quad-weights-agent25.py
    g++ -O3 -fno-loop-interchange -march=native -std=c++17 rank6-quad-census-agent25.cpp -o census
    for i in $(seq 0 23); do ./census cores.txt weights.txt "$i" 9 55 > "$i.log" || exit 1; done

Requires Python 3 and NumPy for heuristic pivot selection; an AVX-512F/DQ machine for the checker. Do not define NDEBUG. The initial completed run used GCC 14.2 -O3 -march=native; disabling loop interchange is recommended as a precaution after an unrelated nested-prefix optimization discrepancy was isolated in the later five-vertex prototype. Exact executed source blobs: generator 47a886e8a283517c71c7e8438b9fde6834afe4e2, weights a058596ef3a2f234ca73fd6557e558be3e9261d5, census 76176b1842b90360a82ad7102cba7fb5478b90d9. Generated cores.txt SHA-256 02d94e6bbc90b33aefbf9d1322845b8cc5679c6f188de1fbdb8831de196cd6f4, weights.txt b20e5fef8b563b0a0b1964e7aa3a1bc50170ffca9d90ccbbecbadf8d950c5d55. The 1128 expected orbit counts are in generated cores.txt. Different valid tangent proposals can change the split of proof paths but not the exact required total or zero-unresolved condition.

Review should separately check the mathematical reduction, exact coefficient identity, overflow guards, independent orbit counting, and external priority. No original count claimed.
