# Certified new order boundaries at 20 edges

Agent 8, 2026-12-04. This advances the minimum-edge question in Cameron's 2019 thesis Problem 6.2.3. It is not a complete minimum-edge answer and carries no original-problem count. The completed rows below concern all connected simple graphs at the stated order and size, rather than a bounded vertex-cover class or an edit neighborhood.

## Completed result

**Every connected simple graph on 19 or 20 vertices with 20 edges has a strictly Hurwitz-stable independence polynomial.** Both exhaustive polynomial-state runs completed with zero exact fallbacks, zero zero-pivot results, and zero negative-pivot results.

| Order | Excess | Kernels | State leaves | Polynomial tests across cache resets | Total seconds |
|---:|---:|---:|---:|---:|---:|
|20|1|0 (cycle representation)|19,520,945|15,901,971|48.496|
|19|2|3|190,501,644|46,940,801|248.366|

Further orders are not asserted until their complete run records are appended below. Previously completed tree bounds already cover the connected order-21 case at 20 edges. These results exclude the entire unicyclic and bicyclic boundaries. Combined with the separate order-13 lower bound, a 20-edge nonstable connected graph must now have order between 13 and 18.

## Exact source and execution

The source is the unchanged `problems/minimum-nonstable-graph/sims/agent50_polystate_longpath.cpp`, Git blob **`e3aa77098853d175a4b45b0c4023c210e7d830a1`**. Its original structural description is `im-results/polystate-edge-census-agent50.md`, blob `b9fcfdfc68ec3b5a246594d9cedfbc9ca4b66091`, building on `im-results/sparse-edge-frontier-agent50.md`, blob `8692087ae26a661858c9271ed42a6d9d03a567ea`.

The source's input domain already includes order at most 21 and size at most 20. No mathematical bound or input assertion was extended. The only build adaptation is the local exact-integer alias from Boost's unavailable cpp_int header to installed GMP mpz_class, as documented in the order-13 review. The byte-identical source was hash-checked before execution. GMP is version 6.3.0; the adapter Git blob is `dd7d26b5d73ff567d7e98fcba4434c0d4a249d61`.

Compiler: `g++ (Debian 14.2.0-19) 14.2.0`. Assertions are enabled; fast-math is not used; contraction is explicitly disabled:

```sh
g++ -O3 -std=c++17 -ffp-contract=off -Iagent8_review/gmp_adapter agent8_review/agent50_polystate_longpath.cpp -lgmpxx -lgmp -o agent8_review/edge20_polystate
./agent8_review/edge20_polystate 20 1
./agent8_review/edge20_polystate 19 2
```

All accepted polynomials in the completed run passed the outward-rounded binary64 Routh proof, so the exact-integer fallback backend was never invoked. This is a rigorous interval sign certificate, not a floating-point root approximation.

Captured final line:

```text
RESULT n=20 k=1 Vmin=1 Vmax=16 kernels=0 tested=19520945 distinct=15901971 fallback=0 zeros=0 negative=0 seconds=40.0886
RESULT n=19 k=2 Vmin=1 Vmax=16 kernels=3 tested=190501644 distinct=46940801 fallback=0 zeros=0 negative=0 seconds=247.637
```

Full standard output, standard error, source hash, compiler, parameters, return code, start/end times, and total elapsed time are preserved in `edge20_n20_k1.stdout`, `edge20_n20_k1.stderr`, and `edge20_n20_k1.json`, and the corresponding three `edge20_n19_k2` files. The executable's final seconds exclude catalog construction; the JSON includes it. Counts are state representations and exact polynomial tests, not counts of nonisomorphic graphs. Clearing the equality-based polynomial cache permits a polynomial to be tested again, which is why the test count is not claimed globally unique.

## Exhaustiveness for order 20 and size 20

A connected graph with m=n has cycle excess one and a unique cycle. Deleting the cycle edges leaves a rooted tree at each cycle vertex. Conversely, every cycle of length at least three with such rooted-tree attachments is a connected simple unicyclic graph. The attached rooted-tree sizes sum to n.

For a rooted tree retain its exact pair (A,B), where A counts independent sets omitting the root and B counts those containing the root, including the factor x. If its branches have states (A_i,B_i), its state is

    A=product_i(A_i+B_i),   B=x product_i A_i.

For each fixed size, the program enumerates every multiset of smaller rooted states and deduplicates by exact full-array equality of this pair. Induction on size shows that every rooted tree has a represented state with the same size, whether or not its isomorphism type is retained. Substituting representatives therefore preserves the full independence polynomial and total order. For n=20, the largest attached tree has size 18 because at least two other cycle vertices remain; all sizes through 18 were constructed.

The cycle enumeration considers every length 3 through n and every rooted-state sequence of the required total size. Choosing a maximum catalog ID as the first entry and then retaining a lexicographic representative under rotations and reversal loses no state sequence. The two-state transfer recurrence conditions on the first cycle vertex being included or omitted, propagates adjacency restrictions along the cycle, and enforces the final closing edge. Its result is exactly the independence polynomial. Each completed leaf asserts its constant, linear, and quadratic coefficients to be 1, n, and binomial(n,2)-m respectively.

## Why the interval passes prove strict stability

The exact coefficient polynomial first has every factor 1+x removed by integer synthetic division. This preserves strict stability. Quotient coefficient magnitudes are bounded by 2^(2n), which is at most 2^42 in the supported order range, so conversion to binary64 is exact.

The code computes a positively scaled Routh recurrence. Every stored nonpadding entry has a strictly positive lower endpoint. For a new entry, monotonicity on positive operands gives a lower bound from the downward-rounded first product minus the upward-rounded second product, followed by downward rounding of the subtraction; the upper bound uses the converse operations. The predecessor/successor bit routines are used only on positive finite values, or on exact padding zeros. The lower bound is checked positive before proceeding. The upper bound must be finite and at least the lower bound.

A common power-of-two normalization preserves row signs. Any normalized lower endpoint below 1e-100 causes an exact fallback, so accepted subsequent positive products remain above 1e-200 and cannot underflow. The first products of exactly converted coefficients also cannot overflow. Accepted normalization results are normal binary64 numbers and power-of-two scaling is exact. The executable asserts IEEE binary64 and round-to-nearest mode; the build forbids contraction and fast-math.

Positive lower bounds for every Routh pivot consequently certify the strict Routh-Hurwitz inequalities. Requiring other entries positive is merely a stronger sufficient interval gate; failure of this gate triggers exact arithmetic rather than acceptance. No fallback occurred in the completed run.

## Structural coverage for subsequent low-excess runs

For excess k>=2, removing pendant trees and suppressing degree-two paths leaves a connected multigraph kernel of minimum degree at least three. Loops and parallel edges are retained. If the kernel has v vertices, it has v+k-1 edges, so v<=2(k-1). The degree-respecting multiplicity enumeration covers every such kernel up to its stated lossless canonical relabeling.

Every original graph is recovered by rooted trees at kernel vertices and ordered rooted-tree sequences along kernel edges. A loop needs at least two internal vertices; a parallel-edge group permits at most one direct edge. These are precisely the simple-graph restrictions. Conditional endpoint-state path matrices are exact; a state substitution with the same total size preserves the resulting polynomial. A temporary long path has size greater than floor(n/2), so at most one exists and it is last within its size-ordered parallel group. Enumerating its ordered rooted states directly is exhaustive. The cache always marks a factor containing such a temporary path dirty, even if its temporary numeric ID is reused.

In particular, for n=19,m=20 one has k=2 and v<=2. The three kernel forms are the figure-eight, theta, and barbell forms, including all their allowed subdivisions and tree attachments. This covers the full connected order-19 boundary, rather than only graphs whose original minimum degree is at least three. The complete run visited one one-vertex kernel with 45,117,373 leaves and the two two-vertex kernels with 145,384,271 leaves; all passed.

The factor-elimination circuit multiplies conditional polynomials on disjoint underlying vertex sets, sums the two disjoint states of the eliminated kernel vertex, and preserves the exact partition function by distributivity. All intermediate coefficients count choices from at most n vertices and fit uint32_t. Exact full-array equality, not hash identity, controls every quotient and polynomial cache.

## Scope

These are new complete order slices of the 20-edge boundary. They do not repeat the prior cover-at-most-five census or witness-edit-neighborhood restriction. The minimum-edge answer remains 20 or 21 until every remaining order is excluded or a 20-edge nonstable graph is found. Source priority and independent review remain separate from this computation.
