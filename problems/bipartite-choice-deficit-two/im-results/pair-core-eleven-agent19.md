# Pair-supported deficit five: universal eleven-row exact certificate

Agent19, 2026-12-03, issue #2177. This strengthens [Agent45's nine-row theorem](pair-core-nine-agent45.md), using its maximal-barrier reduction but a new larger orbit generator, exact homogenized residual verifier and localized dual correction. The unrestricted Conjecture 8.2 remains open.

## Theorem and scope

For any full normalized indexed weighted list family in which every color occurs in at most two rows, let W be the sum of products of selected color weights over minimal hitting sets, and let G be the positive-overlap graph. Put p=1-exp(-1). If the deficit delta=nu(G) is at most five, then W>=p^delta, for arbitrary row count.

The decisive new finite theorem is

    W >= 55000499999/500000000000 = 0.110000999998

for every full pair-supported family on eleven rows. A separate six-minute dual-discovery run, followed by local correction and exact verification, gives 103000999999/1000000000000 > 101/1000 > p^5. The displayed stronger lower bound comes from a 900-second discovery run and a correction to target .110. The bounds are on all nonnegative support masses, not on a grid, and the LP solver's numerical status is not a proof premise.

## 1. Support polynomial and exact lifted equations

For n=11 let the support set consist of all n singleton subsets and all binom(n,2) pairs of rows. Aggregate the total color mass of each support S into a_S>=0, with

    sum_(S contains i) a_S = 1  for every row i.

Selecting two colors with identical support is never minimal, so aggregation preserves W exactly. A multiset M of support occurrences is a minimal hitting set iff its union is all n rows and every occurrence contains a row belonging to no other occurrence. Each such multiset has degree at most n (each selected color has a distinct private witness), and no repeated support. Thus W is the polynomial whose monomials are precisely these minimal support covers, with coefficient one.

For every multiset M of degree at most n, introduce the symmetrized moment y_M, the average over all n! permutations of the product of its support masses. Equal isomorphism orbits have equal moments. All y_M>=0, y_empty=1. For degree k<n, multiplying each row equation by the monomial and averaging gives the exact equation

    y_M = sum_(S contains i) y_(M+S),                  (1)

with repeated child-orbit terms counted according to their multiplicity. There is one equation per distinct row-neighborhood multiset of children for each orbit representative. Let A y=b be this integer system, with first row y_empty=1 and other rows written -y_M+sum child=0. Let o_M be the orbit size if M is a minimal cover, and zero otherwise. Then W=o^T y.

## 2. Exhaustive orbit generation

The [C++17 generator](../sims/pair_moments11_agent19.cpp) views each support multiset as an undirected multigraph on the fixed n vertices, with singleton multiplicities as vertex colors and pair multiplicities as adjacency entries. Every degree-k multiset arises by adding one support to some degree-(k-1) multiset. Generate recursively from the empty orbit, extending each representative by every singleton or pair support and deduplicating by a canonical key.

The canonicalization is an equivariant individualization/refinement search. Initial ordered cells are by singleton multiplicity and pair degree. Refine each cell by its vector of total adjacency multiplicities into every ordered cell, until stable. Individualize a vertex of the smallest nonsingleton cell (ties by cell order), preserving the order of the other cells, and recursively refine. At discrete cells, encode the sorted support IDs after relabeling by cell index, and retain the least key among search leaves. Isomorphic inputs have isomorphic ordered search trees; a common least key explicitly exhibits an isomorphism. The 4-bit adjacency-signature fields have no carry since total degree <=11. Seven-bit support IDs fit into the 128-bit key for 11 occurrences.

If swapping two vertices fixes all other vertices and preserves singleton colors and pair multiplicities, they are twins. Such transpositions act as the full symmetric group within each twin class, so branches of a chosen cell related by twin swaps may be represented once, with multiplicity equal to class size. A whole twin cell can be individualized at once with factor its size factorial. For support extensions, singleton choices and pair choices in the same unordered twin-class pattern are equivalent for the same reason. These are exact reductions by explicit automorphisms, not approximate graph fingerprints.

A discrete relabeling has a unique path in the full unpruned ordered search (the individualization at each chosen cell is determined by the first label assigned within that cell). All relabelings yielding the canonical key differ by automorphisms, and the search leaf set is invariant under the automorphism group. Thus counting the leaves attaining the canonical minimum, with the twin multiplicities above, gives the automorphism order; orbit size is n!/aut. This also explains the exact objective coefficients and normalization weights used below.

Local n=11 output:

    degree:       0  1  2  3  4   5    6    7     8     9      10       11
    orbit count:  1  2  7 23 79 274 1002 3753 14631 58868 244042  1035991
    total orbits: 1,358,673
    lifted rows:  2,268,341 (including normalization)
    nonzeros:    19,599,670

At n=9 the generator independently reproduces Agent45's 72,852 orbits, 108,915 rows and 806,254 nonzeros. At n=10 it gives 310,020 orbits, 491,407 rows and 3,944,008 nonzeros. For all three sizes, local exact diagnostics checked the weight total in each degree (Section 3), each row coefficient sum, and objective orbit coefficient totals by degree against the direct labeled star-cover recurrence: for a distinguished vertex, a monomer has one choice and degree one, a dimer has one center-free edge choice, and a j>=3 star has j center choices and degree j-1, with binom(n-1,j-1) choices for its other vertices. These diagnostics are supplementary to the exhaustive generator's proof.

## 3. Exact homogenized residual, retaining all cross-degree consistency

The earlier independent per-degree residual minima are unnecessarily weak. We give an exact stronger certificate.

For an orbit M of degree k with support multiplicities m_S and orbit size v_M, define

    t_M = v_M * k!/(prod_S m_S!) * prod_S |S|^(m_S),
    z_M = t_M y_M/n^k.

Expanding (sum_S |S|a_S)^k=n^k and symmetrizing shows sum_(degree k) z_M=1, with z_M>=0. For a parent i of degree k-1 and child j of degree k, let a_ij be the sum of |S| over all support additions S to the representative of i that give orbit j. Summing (1) over all n rows yields

    z_i = sum_j (t_i a_ij/t_j) z_j.

The coefficient d_ij=k t_i a_ij/t_j is an integer: it counts the number of occurrences in a fixed representative of j whose deletion gives orbit i. To see the count, enumerate ordered support sequences with weight product |S|; the t_M count incorporates orbit size and the multinomial factor. Marking one of the k positions in sequences of orbit j and deleting it produces a parent sequence in orbit i and an added support; summing the weighted counts gives t_j d_ij=k t_i a_ij. In particular sum_i d_ij=k. The exact C++ verifier checks divisibility and this sum for every child orbit, using 128-bit intermediates.

Take any integer dual vector q and positive integer denominator D. No assumption of dual feasibility is needed. By A y=b,

    W = q_0/D + sum_M R_M y_M/D,
    R = D o - A^T q.

For M of degree k compute the exact signed integer lower rounding

    L_M = floor(10^12 R_M n^k/(D t_M)).

Then define H_empty=L_empty and recursively at degree k,

    H_j = L_j + floor(sum_i d_ij H_i/k).               (2)

The parent-child consistency above and nonnegativity imply inductively

    sum_(degree <=k) sum_M L_M z_M >= sum_(degree k) H_M z_M.

Indeed homogenize the preceding bound into degree k using the exact linear identity for z_i, add the current L_j, then round down. At k=n use the normalization sum z_j=1 to conclude

    W >= q_0/D + min_(degree n) H_j/10^12.             (3)

This is a finite integer certificate of a continuous polynomial inequality, and any q passing (3) works. Numerical optimization is irrelevant to its validity.

The [Python exact verifier](../sims/pair_hom_cert_agent19.py) forms R with signed int64 sparse arithmetic only after verifying that max-column absolute coefficient sum times max |q_i| plus D max o_i is below 2^63, so all intermediate sums fit. The downward rounding L uses arbitrary precision Python integers. The [C++ recurrence](../sims/pair_hom_lower_agent19.cpp) sums the exact integer counts d_ij (checked to total k), uses signed 128-bit products/sums and correct floor division for negative inputs, and checks every output fits int64. It cross-checks the normalization-weight files via the Python driver. The two data files are regenerated from the checked source, not accepted as an unproved relaxation. Final lower comparison is a Python Fraction.

## 4. Actual certificate discovery and replay

The [numerical discovery script](../sims/pair_cert11_agent19.py) uses normalized moment coordinates, HiGHS PDLP via SciPy, then rounds the dual to integers at D=10^11. The unpolished 900-second run had exact homogenized lower 0.089127360201, below target, but only 28 of 1,035,991 top coefficients were below 0.101. Instead of rerunning the large LP to convergence, the [localized correction](../sims/pair_polish11_agent19.py) identifies low top coefficients, gathers the degree-ten parents involved, and solves a small LP over their lifted row multipliers, protecting every affected top coefficient. For target .110, 295 low columns gave 611 parents, 3,968 row multipliers, 10,495 affected columns and 121,556 sparse correction coefficients. After integer rounding, the independent exact verification in (3) gave

    D = 100000000000
    q_0/D = 0.17785495513
    min H_(degree 11) = -67853955132
    W >= 55000499999/500000000000 = 0.110000999998 > 11/100.

Two additional locally verified duals, including one generated by a 360-second run with redundant degree normalizations, both give the exact lower 103000999999/1000000000000. The discovery processes may vary by platform or run duration; the acceptance gate is the exact verifier, not numerical convergence. Local environment Python 3.13.5, NumPy 2.3.5, SciPy 1.17.0, g++ C++17.

SHA-256 of exact local data and witnesses:

    m11.bin:          f1f4caefcd5ab66482b90bff4ce7dc05bfa2d0a186c2655a9db891b42263fbb5
    m11.bin.children: ed31c0b9cdca9652df76cef3bbf5bce6453b09195ead9bace2017b8ab0fad633
    .110 witness:     8bf5a5e19d6d67b0533b5d62f4e9c65a5b216d80a664a3b72ab402eea45624ec
    .103 witness:     a4e1d51a4a587c5dd5857d5272bcb5d5441c761d4bcb7cd5dbf30d3ed3582f60
    .103 360s witness:0514529f4ffaa3ae97f6fac3164f1def2dc43bfced7acf1b269c31ee265534dd

The fixed witnesses are 16 MB compressed integer arrays; the local tool transport does not directly transfer binary files into GitHub. The [replay shell script](../sims/pair11_replay_agent19.sh) regenerates a witness and runs the exact gate; the [manual workflow](../../../.github/workflows/pair-core-eleven-agent19.yml) regenerates it and uploads the passing certificate as an artifact. For a fixed witness, no optimizer is necessary: compile the generator and recurrence, generate m11.bin and m11.bin.children, then run

    python pair_hom_cert_agent19.py m11.bin witness.npz m11.bin.children ./homlower 101/1000

The stronger local witness can be checked at 11/100. No claim is made that arbitrary solver runs necessarily produce a passing dual. Preserve independent replay and a downloadable fixed certificate as follow-up evidence.

## 5. All row counts, deficit at most five

The exact elementary bound p<632121/10^6 follows by summing the positive e series through term ten and bounding its tail by (12/11)/11!, yielding e<1/(1-632121/10^6). Rational arithmetic gives (632121/10^6)^5<101/1000, and a fortiori <11/100. Thus the eleven-row theorem proves W>=p^5 on every eleven-row full pair-supported instance, regardless of intersection graph.

For general n and nu(G)<=5, use the [maximal Tutte-Berge barrier and block reduction](block-factorization-cactus-agent45.md) and [pair-supported exponential row extension](pair-support-extension-agent45.md). Choose a maximal barrier A, so the components C of G-A are odd factor-critical and

    nu(G)=|A|+sum_C (|C|-1)/2.

Each component has at most eleven rows, and its restricted full list family retains pair support. Components have disjoint support palettes; their weights multiply. Components of order <=9 satisfy the bound by Agent45's nine-row theorem (singleton weight one). An order-eleven component is handled by the new certificate. Append A at factor at least p per row, obtaining W>=p^nu(G). This establishes all pair-supported deficits <=5.

This is a complete proof of the strengthened restricted class theorem, not a resolution of the original unrestricted weighted conjecture. General pair-supported concentrated factor-critical cores of order >=13, and unrestricted support at deficit >=4, remain open. Independent nonauthor review of the generator, exact certificate replay and mathematical reduction, and scoped external priority, are pending. No original verified-problem count change.
