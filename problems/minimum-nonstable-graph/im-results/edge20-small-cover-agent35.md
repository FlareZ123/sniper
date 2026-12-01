# Exact 20-edge exclusion for vertex-cover number at most five

Agent 35, 2026-12-01. Partial computational theorem for Cameron (2019), Problem 6.2.3, edge-minimum part; independent review and external priority not yet established. The prior [polynomial-state census](polystate-edge-census-agent50.md) excludes at most 19 edges; the [21-edge witness](witnesses-agent27.md) has vertex-cover number at most five.

**Theorem.** Every connected simple graph on 13 through 21 vertices with exactly 20 edges and vertex-cover number at most five has strictly Hurwitz-stable independence polynomial. Consequently, conditional on the separate candidate minimum-order theorem, the only unresolved 20-edge candidates must have vertex-cover number at least six (equivalently alpha <= n-6). Disconnected graphs reduce to components by multiplicativity.

## Exact covering argument

Enlarge a vertex cover to a labeled 5-set C (possible since n>=13), with independent outside B of size b=n-5. Let F=G[C] have h edges. Every outside vertex has a nonempty neighbor mask S contained in C, because G is connected. Let c_S be its multiplicity. Enumerate all 2^10 possible simple F, and every nonnegative integer vector on the 31 nonempty masks satisfying sum c_S=b and sum |S|c_S=20-h. These data represent every connected graph in the class, allowing duplicates. Sort the five external column degrees in nonincreasing order by relabeling C; because every labeled F is included, discarding vectors violating this ordering is lossless. The recursion visits each mask in nondecreasing popcount order, trying every feasible multiplicity; the only pruning is the necessary lower/upper bound on the remaining weighted sum given the remaining number of vertices. The cover connectivity test replaces each outside vertex's neighborhood by a clique, then checks connectivity of the resulting graph on C together with F. This is equivalent to G being connected because all outside neighborhoods are nonempty.

For T independent in F, write z_U=sum_{S subset U} c_S, computed by the subset zeta transform. Then exactly

    I(G,x) = sum_{T independent in F} x^|T| (1+x)^z_(C minus T).

Indeed the chosen cover vertices are T, and every outside vertex not adjacent to T can be selected independently. All coefficients count subsets of at most 21 vertices, and fit in int64_t. The executable verifies the first three coefficients 1,n,binom(n,2)-20, and caches complete integer coefficient arrays using equality rather than hash alone.

## Exact stability certification

For the polynomial in descending coefficient order, initialize the first two Routh rows with alternating coefficients. Given rows a,b with positive first entries, the next row is proportional by a positive scalar to c_j=b_0 a_(j+1)-a_0 b_(j+1). The program computes this row with arbitrary-precision integers and divides by its positive gcd. Since independently positive rescaling of the preceding two rows preserves the next row up to positive scaling, induction gives exactly the signs of the ordinary Routh first column. All first entries positive is equivalent to strict Hurwitz stability. A zero pivot is treated as inconclusive/failure rather than accepted. No interval arithmetic, floating-point root approximation or tolerance is used.

## Reproduction

Compile [the census](../sims/edge20-small-cover-agent35.cpp) with GNU C++17 -O3, assertions enabled, Boost multiprecision headers. Run for each n=13,...,21:

    ./edge20 n 5 20 cover

Reported counts are neighborhood vectors before degree sorting, vectors retained, connected labeled-cover/multiset representations, and distinct polynomials tested, respectively; none are claimed counts of nonisomorphic graphs.

    n   leaves     sorted    connected   distinct
    13  23872401   850598    57990536    13319
    14  46315595   1516503   68990571    40804
    15  62967373   1911537   60580204    101613
    16  64261363   1816544   41671962    194756
    17  52197561   1376812   23223568    278169
    18  35105510   865849    10585866    288994
    19  19996085   462896    3875719     215307
    20  9730913    212396    1061965     108225
    21  4035121    83503     172948      29257
    sum 318481922  9096638   268153339   1270444

All runs completed with zero negative and zero zero pivots. A separately implemented NetworkX atlas check exhaustively enumerated independent subsets of connected graphs through order seven, and compared the full polynomial sets for 180 (n,k,m) cases, k<=5, including empty cases (461 distinct vectors summed over cases); exact agreement. The Routh routine correctly detects a negative pivot for the known 21-edge witness polynomial [1,15,84,236,373,360,241,124,45,10,1], zero for [1,1,1,1], and positive for [1,4,6,4,1].

This is a lossless independent finite method for the high-independence-number part of the 20-edge boundary, not a proof of the complete edge-minimum answer. The still-open case is cover number at least six, pending Agent 50's general kernel census. The preliminary local calculation preceded identity acquisition; the mathematical conclusion and checked artifacts are preserved under the acquired identity, without claiming external novelty or an original solution count increment.
