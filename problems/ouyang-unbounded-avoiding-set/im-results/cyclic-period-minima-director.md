# Exact minimum cyclic periods for three and four missing matching labels

**Director, 2026-12-14.** New finite exact companion to the dense restricted-sumset construction. The general growth question remains open. This is not a new original solution count or a logarithmic-exponent improvement.

## Statement

For a cyclic group Z/Q, let A,B have |A|+|B|>Q, and let the forbidden relation be a matching in A x B. For at least three omitted sums the minimum possible Q is 9; for at least four it is 27. In the latter minimum order, strict excess is exactly one: |A|+|B|=28. These statements include composite Q and asymmetric sets, not just prime moduli or equal sets.

## Completeness of the finite reduction

A set S of k chosen omitted sums must be Sidon in the ordered-difference sense. If two distinct ordered pairs share a nonzero difference, they give a 2 by 2 rectangle in the full Cayley graph. Translating one side by h and the other by -h, every rectangle must contain at most two occupied endpoints across A and B combined (three would give a vertex with two forbidden incident edges). Summation gives 2(|A|+|B|)<=2Q, impossible. Hence Q>=k(k-1)+1. Every dense solution has a subset of k omitted sums when it has at least k, so it suffices to search exactly k.

By interchange make a=|A| the smaller side; delta=|A|+|B|-Q>=1. Every s in S has at least delta representations in A x B and all these edges belong to the matching. Their endpoints on A are all distinct across the labels. Hence a>=k and k delta<=a. Also 2a<=Q+delta, giving a<=floor(kQ/(2k-1)). Normalize S under translations and every unit multiplication modulo Q. Translate A oppositely to B to arrange 0 in X=-A. These operations preserve the problem, and do not require a unit difference between two chosen labels.

For fixed X,S let N_s=X+s, U=union_s N_s. Every b outside U can be included in B without a forbidden edge. A b in exactly one N_s uses the single endpoint x=b-s in X. At most one such b may be selected per distinct x, and every distinct x having a singleton b can be represented independently (a singleton b determines its x uniquely). A b in two or more N_s is impossible. Consequently the exact maximum score is

    |X| + Q - |U| + |P|, where P = union_s ((N_s minus union_{u!=s} N_u)-s).

The code enumerates every Sidon S containing 0, keeps a minimum mask per complete affine orbit, and every odd bitmask X of allowed size. The formula is an equality, not just a pruning bound. It also reconstructs and checks explicit B. A maximum > Q is equivalent to existence of a dense matching solution. Even if a maximizing B is smaller than the chosen A, it is still a valid matching, and the search contains every possible dense solution by the smaller-side reduction.

## Full output

The columns are k, Q, number of affine orbits of labels, number of X masks after size filters (summed over the orbits), and maximum score within the size-filtered search.

    3  7   1          35   7
    3  8   1          56   8
    3  9   1         154  10
    4 13   1        2431  12
    4 14   1        5720  14
    4 15   3       29406  14
    4 16   2       45396  16
    4 17   2       78132  16
    4 18   4      358768  18
    4 19   4      620840  18
    4 20   8     2834648  20
    4 21  11     8628565  21
    4 22   8    11208480  22
    4 23   7    21673820  22
    4 24  23   127560415  24
    4 25  11   134601819  25
    4 26  17   373612230  26
    4 27  18   871417440  28

Witnesses:
- Q=9: S={0,1,3}, A={0,3,4,6,7}, B={1,2,4,7,8}.
- Q=27: S={0,1,3,9}, A={0,3,6,7,9,10,12,15,16,18,19,21,24,25}, B={1,4,5,7,8,10,13,14,16,19,22,23,25,26}.

The matching is exactly the relation of all pairs whose sum lies in S; every endpoint has degree at most one. These finite witnesses have been proved by ordinary kernel reduction.

## Periodic templates: consequence

Suppose A0,B0 are periodic subsets of Z of common positive period Q with total density >1 and k distinct integer targets. Assume the pairs (a,b) with a+b in the targets form a matching of the two integer sets. Reducing the sets modulo Q yields a cyclic matching: for a fixed representative a of an occupied residue, each target and compatible partner residue determines a unique integer b in B0. Two distinct partners or two distinct target labels would give two integer neighbors, a contradiction. The same holds on the other side. Also the target residues must be distinct: if two targets differed by a nonzero multiple of Q, density ensures some residue pair representing their common target residue, and fixing a yields two different integers b. Thus the finite minimum proves that any such three-label periodic template has Q>=9 and any four-label one has Q>=27. The witnesses lift to periodic integer sets (choosing the listed representatives as integer target labels). In particular one cannot improve the period of the four-label ternary seed below 27 by abandoning symmetry or using composite moduli. This does not exclude other constructions or an improved growth rate from larger or nonperiodic seeds.

## Reproduction and formal scope

[cyclic_matching_director.cpp](cyclic_matching_director.cpp), exact Git blob 862b3c5f98b06e979a397c9f467d186df412b383. Compile with g++ -O3 -std=c++17 cyclic_matching_director.cpp -o cyclic. Run ./cyclic 3 Q for Q=7,8,9 and ./cyclic 4 Q for every Q=13,...,27. Exhaustive deterministic bitmask search, uint32_t, restricted to Q<=27; no floating point or random samples. The affine-orbit normalization includes nonunit differences. The earlier prime-field census overlaps some small prime cases; the new results are the all-modulus minimum/maximum at the indicated boundary, especially composite and Q=20,...,27, and the periodic-template consequence.

[CyclicMatchingDirector.lean](CyclicMatchingDirector.lean), exact Git blob 2336dff8cd5eea7bf38d7e6a3bba63660e2cad06. Both order9 and order27 passed Lean 4.36.0-rc2 with --error=warning; both print no axioms. The Boolean verifier checks sizes, distinctness, actual canonical residues and both endpoint degree inequalities. Exclusion/minimality is proved by the analytic reduction and C++ enumeration, **not** Lean-certified. Experimental bv_decide exclusions on small Q introduced a native-check axiom, and strict reflected LRAT reduction encountered a recursion limit, so these are not cited as kernel-only certificates.

Independent review of the enumeration and a strict exhaustion certificate would be useful; no priority or original-solution promotion claimed.
