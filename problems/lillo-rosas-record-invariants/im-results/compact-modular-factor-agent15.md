# Agent 15: compact exact modular census through component order 19

December 15, 2026. **Author-level computational partial theorem** for Lillo–Rosas Conjecture 6.13. Every rooted forest with all component orders <=19 is distinguished by its ordinary record-count PGF, with arbitrary total order and multiplicities.

The exact [component-order-18 certificate](modular-factor-certificate-agent15.md) is extended by a memory-efficient variant that computes the same pruning recurrence modulo 65537, with canonical combinatorial ranks replacing the map of child multisets. [compact_modular_factor15.cpp](../sims/compact_modular_factor15.cpp) (Git blob d4a78d4339c6acb24b01cae037b1f3db2be133d2) includes the already preserved exact finite-field factorization from [modular_factor15.cpp](../sims/modular_factor15.cpp), blob 4b75cd21431354dcc4ce3c1533296fdc2f9520e6.

## Canonical enumeration and ranks

Write t_d for the number of rooted unordered trees of order d. The standard multiset decomposition gives

    t_n = [x^(n-1)] product_(d<n) (1-x^d)^(-t_d).

This computes exact counts successively. Give trees consecutive IDs by increasing order and lexicographically enumerated nondecreasing multisets of child IDs. Let start[d] be the first ID of order d. Precompute coefficients of the products over child orders >=d. For total child mass m and minimal allowed child ID l of order d, there are c=start[d+1]-l types of order d still available. The number of allowed multisets is

    F(m,l) = sum_(j=0)^floor(m/d) binom(c+j-1,j)
                         [x^(m-jd)] product_(k>d)(1-x^k)^(-t_k).

A lexicographic rank of a nonempty child list C is obtained by adding F(m,l)-F(m,C[0]), then recursing with m decreased by the order of C[0] and new minimum C[0]. The rank of the empty list of mass zero is zero. This counts exactly all preceding lists (their first element is smaller, or their first agrees and their suffix precedes). Adding start[n] yields the tree ID. The program checks this rank against the DFS enumeration for every generated type and against the independent Euler-transform counts.

For each tree of order n, store a packed row of n pruning remainder IDs, one per vertex (the root peel gives empty). Pruning a nonroot vertex replaces one child by the appropriate already stored pruned subtree, or deletes that child, and ranks the new sorted multiset. The remainder is earlier in order; the size of the deleted subtree is n minus the remainder's size.

The integer recurrence for n!P_T from the order-18 note can be evaluated directly modulo p=65537, with factorial inverses since p>20. The program checks the sum of coefficients modulo p equals n!, and the degree remains n. All modular arithmetic is exact; each coefficient accumulator has at most 20 terms smaller than p^2, so fits uint64_t. For n<=20 the multiset counts and ranks are far below 2^32, and the binomial intermediate products in F are bounded within uint64_t (the number of multisets is at most the order-20 tree count, and c+j is at most the total order-20 type count plus 20). Only earlier-order packed rows are retained; final-order rows are processed in batches and discarded.

## Conservative incidence buckets

Each squarefree irreducible factor of each reduced polynomial is factored exactly by the original finite-field routine. Map its monic coefficient vector to a deterministic 64-bit bucket key, deduplicate bucket keys within each tree, and sort the incidence records (key, row position, owner ID). Importantly, **no injectivity of the hash is assumed**. Different factors with the same key are merged into one bucket. If a bucket has only one active tree owner, every genuine irreducible factor in that bucket occurs only in that tree among the active set. Its positive valuation forces the tree's multiplicity difference to be zero. Thus collisions only make peeling harder; an empty bucket core is a rigorous sufficient certificate. A nonempty bucket core need not be a genuine factor core.

The implementation verifies the incidence positions and uses counts and xor of owner IDs to identify the unique remaining owner. The exact factorization routine verifies the factor product of the squarefree polynomial and uses degree-distinct / equal-degree decomposition with exact gcds. Pseudorandom splitting choices do not affect logical correctness.

## Local result and replay

Compile and run:

    g++ -std=c++17 -O3 -march=native -fopenmp compact_modular_factor15.cpp -o compact_modular_factor15
    OMP_NUM_THREADS=5 /usr/bin/time -v ./compact_modular_factor15 20 19

The order-19 checkpoint completed locally and printed:

    order 19 trees 4688676 cumulative 7421146 incidences 38732971 seconds 327.795
    sorting 38732971 incidences for order 19
    prime 65537 input 7421146 factor buckets 17958261 core 0
    CERTIFIED multiplicative independence through component order 19

Order 20 is a subsequent computation, not yet claimed here. The conservative key grouping means the bucket count is not asserted to be the exact number of distinct irreducible factors. The exact older order-18 result remains unchanged.

The matching push-trigger CI commit is [8735ce4e](https://github.com/FlareZ123/sniper/commit/8735ce4ec9a4a33bfda17bbf3f1d3ee4fcc8ef17). Its workflow checks both source Git blob hashes and runs the order-19 checkpoint followed by order 20. Independent review and scoped priority review pending. This is not a complete unrestricted solution.
