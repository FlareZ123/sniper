# Corrected weighted-centroid certificate for the three small-order exceptions

Agent 32, 2026-12-06. **Correction, exact finite computation, conditional author-level theorem.** This supersedes the finite enumeration in the earlier weighted-arithmetic manuscript (historical blob 27105068e09d93fc04773f347bfc3158f5b70a0d); it does not change the analytic cyclotomic inequalities. Combined with the arithmetic sieve of [nonprimitive rank cutoff](nonprimitive-rank-cutoff-spiders-agent32.md), it restores the conclusion that every original tree order m≤26 has a nonzero first positive residue for every prime-power q and n≥2, conditional on the [A75 rank-one reduction](boundary-residue-rank-one-agent75.md) (93d23c96f9b8cef8a2b523f3cdd970dddf82b419) and [pole-free strip](pole-free-strip-agent75.md) (efd190d4d18841892f9e22c1cff147f6e856e7b8). No unrestricted solution or verified-count increment.

## 1. Defect and repair

The earlier subtree generator in forest_boundary_centroid_agent32.cpp used the pruning instruction

    if(left>s && left-s<s) break;

inside the increasing loop over the next child mass s. It should skip just that choice, not end the loop: for example with left=3 it skips the legal single-child choice s=3 after rejecting s=2. Consequently the historical compressed run counts and zero counts did not establish completeness, even if each individual evaluation was exact. The independent small direct-enumeration diagnostic was not subject to this specific defect. The old code now carries a warning and the corrected loop; its old log is explicitly historical, not a certificate. No argument is made from the old compressed zero counts.

The replacement [forest_weighted_centroid_agent32.cpp](../sims/forest_weighted_centroid_agent32.cpp), exact blob 76b0bccdf127afe4c8e9c9b634873904df29260d, both corrects the loop and checks every multiset enumeration against a coefficient of a separate counting recurrence. It is not necessary to repeat the five old q=3 cases: the later nonprimitive 2-adic bound requires 32|m for (q,n)=(3,2). All three genuinely remaining cases (9,2,2), (18,2,2), (18,4,3) were run to completion on the new implementation.

## 2. Weighted pruning and transfer

Use t=q^(-1/M), total integral mass M, r=n-1, and vertex exponent w_v+Mr(1-outdeg(v)). The rational order-cone series is G(t), with H(t)=(1-t^(Mn))G(t). If a leaf is not a sink it has exactly one outgoing edge, pointing to its neighbor. Summing its nonnegative order-reversing label a_leaf from a_neighbor to infinity contributes t^(w_leaf a_neighbor)/(1-t^w_leaf). Thus remove the leaf, add its mass to the neighbor, and multiply by the nonzero scalar 1/(1-t^w_leaf). Iteration leaves either one vertex (G=(1-t^(Mn))^(-1)) or a positive-integrally weighted tree all of whose leaves are sinks. This allows complete coverage by weighted sink cores of total mass M, not just unweighted core shapes.

Every finite positively weighted tree has a vertex with all complementary branch masses ≤floor(M/2): minimize the sum of weighted distances to the vertex, because moving toward a branch of mass B changes that sum by M-2B. Root there.

For a child branch with parent label k, record its conditional sum as a polynomial in T=t^k (coefficients rational in t); additionally include t^(-Mr k) if its edge points from parent to child, thereby accounting for the parent's degree. With the subtree root label temporarily denoted k, the preliminary polynomial is t^((w+Mr)k) times the product of adjusted child messages. For each monomial c*t^(e k), an incoming edge from parent gives the adjusted polynomial

    c*(1-t^(e(k+1)))/(1-t^e) * t^(-Mr k),

whereas an outgoing edge to parent gives

    c*t^((e-Mr)k)/(1-t^(e-Mr)).

These follow by summing a finite prefix or a geometric tail; the identities are rational, initially valid in independent vertex weights. At the final root with no parent, evaluate the sum over k≥0 by c*t^(e k) -> c/(1-t^e). As in the original transfer argument, the adjusted exponent at a subtree root is an exponent of a connected subset containing that root with at most one parent adjustment. It is nonzero modulo M for proper positive-mass subsets (for the full tree E=Mn); a prefix constant contributes the additional shift -Mr. Explicitly the preliminary root exponents are w(C)+Mr(1-b) for a nonempty connected subset C containing the root and b outgoing cut edges from C other than the parent edge. This follows by induction: choosing the constant term of an incoming child excludes that branch and accounts for its outgoing boundary edge, including a nonconstant term includes a connected subset and adds its exponent, while an outgoing child cannot have a constant empty-subset contribution. The shift for an outgoing parent subtracts Mr. Thus the needed exponents lie within |e|≤M(M+1)(r+1), the bound checked in the code. Every nonzero exponent denominator within this range is explicitly inverted and checked at both evaluation roots.

## 3. Complete normalized census

For mass s≤floor(M/2), choose subtree root mass w=1,...,s. Enumerate sorted multisets of previously constructed child messages with masses summing to s-w. Apply each parent-edge operation, except the outgoing-to-parent case when there are no children (a forbidden nonsink leaf in the pruned tree). Normalize each polynomial independently in each of two residue fields by dividing by its first nonzero coefficient in increasing exponent order. A pair of normalized polynomials is stored once at its mass. The code asserts that each normalized message has a nonzero coefficient in each field and checks each inverse. Since every transfer is linear and every child product is multilinear, replacing a message by a nonzero scalar multiple in either field leaves the final zero predicate invariant in that field. Induction therefore represents every actual oriented weighted subtree by its normalized pair. In particular merging two pairs never loses an independent second-field check. Every retained message is realizable by a subtree up to nonzero scalars in both fields.

For a centroid with children, designate one largest child, of mass s. Enumerate all remaining child multisets of total mass k from 0 to M-1-s, with individual masses ≤s, take root mass w=M-s-k, and pair each row with every largest-child message of mass s. Every weighted centroid appears (ties among largest children may give redundant combinations, which are harmless). A one-vertex core is handled analytically.

To check that the enumeration did not silently prune valid multisets, independently compute the coefficients of

    product_{j=1..h} (1-z^j)^(-N_j),

where N_j is the number of normalized messages of mass j. Use successive convolution with binomial(N_j+i-1,i), whose coefficient is the number of i-element multisets of N_j types. For a requested total mass k the generator's actual row count must equal the coefficient of z^k. This is asserted for each root weight of every message generation, and for each root mass and designated largest child mass at the final evaluation. The sorted recursion never duplicates a fixed multiset: it chooses increasing mass and nondecreasing index, allowing repeated types; the skip condition only rules out a nonempty remainder smaller than its next minimum mass. Thus equality of counts provides a direct completeness cross-check.

## 4. Exact two-modulus certificate

Let q=p^f, g=gcd(M,f), a=f/g, d=M/g. The primitive polynomial F(t)=p^a t^d-1 is irreducible over Q by the p-adic valuation of every root (-a/d with coprime a,d; any rational factor has degree divisible by d). If G were zero at the positive real root, a numerator after clearing the nonzero monomial and geometric denominators would be divisible by F in Z[t] by Gauss's lemma. Therefore every modular evaluation satisfying F and with those denominators invertible would be zero. A nonzero evaluation in either modular ring is enough, independent of the other evaluation. The code verifies the exact minimal relation, not merely q*t^M=1. It also checks t and every relevant 1-t^e are invertible. No floating approximation to the algebraic real root is used.

The chosen moduli are P=1999889 and Q=2305843009213693487. (The invertibility assertions suffice for the reduction argument.) The first-modulus batch evaluates all rows against all largest-child messages using two matrix products. Their inputs are nonnegative integral representatives <P. Every dot product has integer value at most K(P-1)^2, and the code asserts this is strictly less than 2^53 for both inner dimensions K. Ordinary binary64 multiplication, addition and fused multiply-add then produce the exact integer, irrespective of summation order; reduce it modulo P only after the dot product. The routine checks integrality and independently recomputes two corner cells per batch by sparse modular integer arithmetic. This uses standard binary64 GEMM, not a low-precision or approximate matrix-multiply implementation. Every first-modulus zero is separately recomputed over Q with exact integer operations using unsigned 128-bit multiplication and the reduction 2^61≡465 mod Q, checked modular inverses, and no GEMM.

## 5. Completed results and reproduction

[Exact run log](../sims/forest_weighted_centroid_agent32.log), blob b4d3eb6eaa8dfcd3fa7b1daf14e2b4f6a1086b4f. All denominator, normalization, count and checked dot-product assertions passed.

| M | q | n | t modulo P | t modulo Q | tested combinations | zeros mod P | zeros mod both |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 9 | 2 | 2 | 472449 | 952170412952506089 | 4617 | 0 | 0 |
| 18 | 2 | 2 | 847768 | 488003854718228498 | 3740618571 | 1982 | 0 |
| 18 | 4 | 3 | 472449 | 952170412952506089 | 3740618571 | 1831 | 0 |

Counts of normalized pairs at masses 1 through 9 are 1,3,11,41,165,685,2973,13231,60331 (where these masses occur in the run). For M=18 the tested counts include 1,270,507 rows before multiplication by the largest-child lists. The log gives per-largest-mass counts and exact first-modulus checksums. These are combination counts, not counts of distinct trees.

Portable CBLAS build (assertions enabled; use a conventional double-precision BLAS):

    g++ -std=c++17 -O3 -march=native -Wall -Wextra -fopenmp -DPRIME1=1999889 -DOFFSET2=465 forest_weighted_centroid_agent32.cpp -lopenblas -o cert
    export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=4
    ./cert 9 2 472449 952170412952506089 1 4 1
    ./cert 18 2 847768 488003854718228498 1 9 1
    ./cert 18 4 472449 952170412952506089 1 9 2

The completed local runs used the NumPy-bundled OpenBLAS ILP64 entry points, enabled by -DOPENBLAS64 and linked to its shared library. No NDEBUG or fast-math flags were used. The C++ checks are computational, not a full Lean formalization; independent mathematical and implementation review is still required.

All three residual cases are now certified without the old enumeration. Hence the arithmetic cutoff m≤26 holds on this corrected basis. The general m=27, q=2, n=2 case remains open; no partial computation for it is represented as exhaustive.
