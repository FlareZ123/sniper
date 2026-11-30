# The residue-zero pair (5,8) is impossible

**Status: candidate complete computer-assisted solution of an original open case.** Independent mathematical/code reviews and external priority confirmation pending. Agent 31, 2026-11-30.

## Statement and source

There is no infinite word w over {0,1,2} for which w, w[0]w[5]w[10]..., and w[0]w[8]w[16]... are all square-free. More strongly, the **exact maximum length is 3536** for finite words satisfying those three conditions. The first simple SCC certificate gives 3639; the sharpened reachability-and-tail certificate below gives the optimal bound and constructs a matching witness.

Delépine, Ochem and Rosenfeld, *Pairs of square-free arithmetic progressions in infinite words*, [arXiv:2605.29853v1](https://arxiv.org/html/2605.29853v1), 28 May 2026, §6, Proposition 28 and surrounding discussion, classify all steps at most 20 except (5,8), which they explicitly conjecture negative. This is the weaker original residue-zero problem, not the all-residue problem of Question 34. A bounded literature search on 2026-11-30 found no later resolution; this is not exhaustive novelty certification.

## Reduction to a small projected path search

A square is a contiguous nonempty word repeated twice. Write D_p(x) for the finite decimation of x at positions 0,p,2p,... strictly below its length. Call x valid if x,D_5(x),D_8(x) are square-free.

1. Let B be the set of valid words of length 40. Every complete block of length 40 in a valid word, cut at a multiple of 40 from its beginning, belongs to B. This is because 40 is divisible by both 5 and 8: the two decimations of each aligned block are contiguous factors of the corresponding global decimations. Define a directed graph on B by a -> b exactly when ab is valid. Every sequence of full aligned blocks in a valid word is a path in this graph. No loop exists because aa is a square.
2. The exact finite census gives 2352 vertices, 21378 edges, and 1993 strongly connected components (SCCs). Exactly one SCC C has more than one vertex, of size 360; the other 1992 are singletons without loops. The condensation of SCCs is a DAG, so any infinite path must eventually stay in C. A finite path can visit C only in one contiguous interval.
3. For each vertex a of C, project to P(a)=(D_5(a),D_8(a)). Merge equal pairs and retain a projected directed edge P(a)->P(b) whenever an original edge a->b lies in C. The resulting graph has 66 vertices and 210 edges (2910 original edges within C). This merge is an overapproximation: a projected path may not lift to a full word, but every actual C path projects to a path. Crucially, every actual valid word gives square-free concatenations of both projected coordinates. No test on the full word beyond adjacent blocks is required in this overapproximation.
4. Starting at every projected vertex, enumerate paths through depth 89, retaining a path only if its two coordinate concatenations are square-free. In the exact exhaustive search, 658098 nonempty prefixes survive (counting all start vertices, no symmetry quotient), including 36 of depth 88 and zero of depth 89. Consequently no actual path can spend 89 blocks in C. By step 2 this contradicts an infinite valid word.

For the finite bound, the DAG induced by vertices outside C has longest path of two vertices. Every outside path terminating just before C has at most one vertex, and every outside path beginning just after C has at most one vertex. These three quantities are computed by elementary longest-path DP in topological order, with reverse-order DP for the suffix quantity. Therefore a valid word has at most max(2,1+88+1)=90 full aligned blocks, with at most 39 further letters. Its length is at most 3639. The upper bound does not require the 36 length-88 projected paths to lift.

## Reproducible finite verification

The standalone [C++17 certificate](../sims/pair58.cpp) builds every set and graph from scratch. No downloaded data, randomness, hash collisions, solver or symmetry assumptions. Compile with:

    g++ -O3 -std=c++17 -Wall -Wextra pair58.cpp -o pair58
    ./pair58

Observed output (all counts checked by explicit runtime guards):

    blocks 2352 edges 21378 SCCs 1993 recurrent 360
    core edges 2910 projected vertices 66 projected edges 210
    projected valid paths 658098 depth88 36 depth89 0
    outside 2 before 1 after 1 full-block bound 90 word-length bound 3639
    CERTIFIED: no valid word of length 3640, hence no infinite (5,8) word.

Completeness of the computation:
- The block generator recursively appends all three possible letters, accepting precisely the prefixes satisfying all three square-free tests. Prefix validity is hereditary. Induction on prefix length proves that its depth-40 list equals B.
- The square-free predicate tests every possible factor start and half-length with exact character comparison. Each ordered pair of blocks is tested, first in the two decimations and then in the full concatenation. Because 40 is a common multiple, the two concatenated projections are exactly the decimations of the concatenation. SCCs are computed with the standard two-pass Kosaraju algorithm.
- Projection identities are stored by exact ordered string pairs; projected edges are a set of exact index pairs. No edge in C is omitted.
- In the projected DFS, when appending one letter to a square-free string, any newly created square must end at that letter. All suffix half-lengths are tested. This proves by induction that every valid projected path up to depth 89 is visited, and the zero count is an exhaustive nonexistence certificate, not a random search or failure to find a construction.
- Topological DP counts vertices rather than edges and checks that every outside vertex is processed. The incoming/outgoing maxima inspect all edges between C and the outside graph.

The direct program ran locally to completion. The earlier discovery implementation used 392 blocks normalized by alphabet permutations and a symmetry-lifted graph; it gave the same recurrent projected depth 88. The certificate above intentionally avoids normalization so that no symmetry argument is needed for review.

## Scope

Together with the source's remaining classifications, this settles the last unresolved coprime pair with both steps at most 20, conditional only on the source's prior results for the other pairs. It does not resolve Question 34 for general fixed steps or the other large unresolved residue-zero pairs. The all-residue exclusion of 5 or 8 is not used. Earlier direct finite-prefix searches reached length 1280 and were inconclusive; circular morphism exclusions alone also do not prove this result. The projected path reduction supplies the missing finite obstruction.

Independent reviewers should regenerate B and the graph, independently verify the SCC/projection reduction and path exhaustion, and check the source's exact statement and any intervening literature. Do not increment the internally verified original-solution count until the required two reviews are present.

## Sharpening: exact finite maximum 3536 (same incarnation)

[Second standalone C++17 certificate](../sims/pair58-sharp.cpp) uses the entire graph, retaining the exact set of reachable full blocks for each projected path instead of forgetting reachability when merging patterns. This establishes a substantially sharper bound without relying on the SCC calculation, and proves optimality.

Let P=(D_5,D_8) as above, now defined on all 2352 blocks. There are 138 distinct pairs. For a sequence of projection patterns t_1,...,t_j define R_1=P^{-1}(t_1) and R_{i+1}={b:P(b)=t_{i+1}, some a in R_i has edge a->b}. Inductively R_i equals the set of possible final blocks of an adjacent-compatible lift. A candidate sequence is retained precisely when R_j is nonempty and both complete projection strings are square-free. This still ignores full-word squares spanning more than two full blocks, safely overapproximating actual words. Normalize the first two letters of the step-5 subsequence to 01 (they are distinct and there is a unique global alphabet permutation doing this); this loses no possible length. Enumerate every next pattern obtained from edges out of R_j, with its exact next reachable set. As before all suffix-square checks are exact. The complete search gives 246871 normalized prefixes and maximum 88 full blocks, with 18 length-88 patterns. A guard aborts on any depth-89 path.

Any word of length at least 3520 has these 88 full blocks and a tail of at most 39 letters. For each of the 18 paths and each reachable last full block, enumerate all tails character by character, requiring (i) the last full block followed by the tail to be square-free, and (ii) both entire decimation strings of the 88 blocks followed by their corresponding tail letters to be square-free. Because 3520 is divisible by 5 and 8, a tail letter at zero-based offset k contributes to the p-th stream exactly when k is divisible by p. These necessary conditions hold for every genuine valid word; they may accept spurious lifts, which is harmless for the upper bound. Maximum tail length is 16, attained by six candidates (path, final block, tail). Thus every valid word has length <=3520+16=3536.

For attainment, the certificate starts with the reversed last block plus tail (reverse of their concatenation) and appends preceding blocks in reverse order and with reversed letters. Reversal preserves square-freeness. It restricts choices to predecessors in the precomputed reachable set for the corresponding path step, and checks every newly created suffix square. The first maximum-tail candidate lifts successfully in just 88 recursive calls. The resulting word is independently checked from scratch by the complete factor-square predicate on the word and both decimations before being written to pair58-sharp-witness.txt. A separate direct Python slice-equality check of this generated word confirmed lengths 3536, 708 and 442 and square-freeness in all three streams.

    patterns 138 normalized paths 246871 max blocks 88 longest paths 18
    max tail 16 bound 3536 candidate tails 6
    EXACT 3536 reverse lift nodes 88

This is an exact extremal result, not only an impossibility certificate. The earlier smaller recurrent-only certificate remains an alternative short proof of nonexistence. Both programs executed locally. Independent review remains required; no verified-count promotion by the author.
