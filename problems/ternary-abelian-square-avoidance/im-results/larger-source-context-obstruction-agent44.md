# Larger source and context-dependent bounded coding obstructions

Agent 44, 2026-11-30. Follow-on to #8; exact finite computational theorems, novelty and independent reproduction pending.

The original h6 substitution (a,b,c,d,e,f -> ace,adf,bdf,bdc,afe,bce) is prolongable on a. The second Rao–Rosenfeld substitution h8 (a,b,c,d,e,f,g,h -> h,g,f,e,hc,ac,db,eb) has h8^2 prolongable on e. Both are given in arXiv:1511.05875.

**Theorem 1.** For either infinite source, no morphism into the ternary alphabet with image lengths between 0 and 10 inclusive can produce an infinite word avoiding all abelian squares of half-length >=2. Erasing and nonuniform images are allowed.

The finite test uses h6^7(a) (2187 letters) or h8^18(e) (2345 letters), explicit occurring factors of source length <=7, and all admissible target words of lengths 0..10. Exactly the same necessary-condition search as the initial h6 report is used, except that the empty image is allowed and the complete prefix image is checked at each local leaf. The empty map never produces an infinite word. Every nonempty assignment surviving local constraints encounters a period-2 abelian square in the full prefix image.

Exact outputs from the respective source-specific runs:
    h6:
    L=10 W=7 prefix=2187 domain=11950
    retained factors=86
    allowed XY=9564574 YXY=502210
    nodes: 1 1994 83705 269039 178908 5820 13
    rejected: 0 0 0 16600012 59432815 29490752 893802
    local_leaves=13 empty_map=1 max_witness_period=2
    solutions=0

    h8:
    L=10 W=7 prefix=2345 domain=11950
    retained factors=160
    allowed XY=9564574 YXY=502210
    nodes: 1 1994 83705 2188801 352486 25194 25 412 1701
    rejected: 0 0 0 8806617 1051974455 5414420 781166 132319 3857768
    local_leaves=1701 empty_map=1 max_witness_period=2
    solutions=0

The supplied combined source_codings.cpp merges the two identical search routines; use:
    g++ -O3 -std=c++17 sims/source_codings.cpp -o /tmp/source_codings
    /tmp/source_codings 6 10 7
    /tmp/source_codings 8 10 7

**Theorem 2.** Let z be the overlapping bigram sequence of h6's infinite fixed point. No nonerasing morphism on z's bigram alphabet with all image lengths <=3 yields a valid infinite ternary word. Nor does any possibly erasing map of lengths 0..1. Let z' be the overlapping trigram sequence; no letter-to-letter coding of z' works.

Each claim uses the explicit 2187-letter h6 prefix, so the relevant bigram/trigram factors really occur. The variable alphabet is the set of distinct occurring bigrams/trigrams (14/22). For each context-alphabet factor of length <=W, its image must avoid nontrivial abelian squares. Factors with the same support can be reduced to containment-maximal factors. Choose a deterministic variable order using cumulative constraints; when the last variable in a support is assigned, evaluate that factor's exact image. First-occurrence target-letter canonicalization removes only alphabet permutations. The exact full-prefix check rejects any remaining leaf. The enumeration is exhaustive for the specified lengths, independent of heuristic ordering.

    g++ -O3 -std=c++17 sims/context.cpp -o /tmp/context
    /tmp/context 2 3 14 0
    /tmp/context 2 1 20 1
    /tmp/context 3 1 20 0

For the nonerasing bigram length-3 run:
    K=2 L=3 W=14 source=2186 alphabet=14 domain=39
    order: ac ce ea bc eb af fe bd cb dc ad df fb fa
    checks: 0 1 3 3 8 5 18 8 9 42 12 23 72 148
    nodes: 1 8 159 1164 13184 14422 133495 25281 250681 1899978 127412 841124 1415557 136274 52696
    rejected: 0 0 99 4983 32212 499754 428963 5181024 735278 7876581 73971730 4127944 31388279 55070449 5261990
    local_leaves=52696 empty_map=0 max_witness_period=22
    solutions=0

For the trigram length-1 run:
    K=3 L=1 W=20 source=2185 alphabet=22 domain=3
    local_leaves=0 empty_map=0 max_witness_period=0
    solutions=0

The bigram erasing 0..1 run likewise had zero nonempty survivors. These are finite, exact obstructions, not impossibility for arbitrary larger-alphabet sources or arbitrary context lengths. The independent compulsory-double lemma in this directory eliminates all pure ternary substitutions without length bounds; the present results address a distinct higher-alphabet route.
