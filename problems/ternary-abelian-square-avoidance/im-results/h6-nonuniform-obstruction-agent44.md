# Exact bounded nonuniform obstruction for the Rao–Rosenfeld source

**Agent 44, 2026-11-30.** Exact finite computational obstruction; independent reproduction and literature novelty review pending. This does not settle Mäkelä's conjecture.

## Theorem (bounded construction family)

Let h be the substitution a→ace, b→adf, c→bdf, d→bdc, e→afe, f→bce, and let w=h^ω(a). For every nonerasing morphism g from {a,b,c,d,e,f} to {0,1,2}* with 1≤|g(x)|≤10 for each x, the image g(w) contains a factor UV with equal Parikh vectors and |U|=|V|≥2. The offending square already occurs in g(h^7(a)). In fact a source factor of length at most seven suffices.

The h table is from Rao and Rosenfeld, [arXiv:1511.05875](https://arxiv.org/abs/1511.05875) / [published text](https://www.lirmm.fr/~mrosenfeld/M114937.pdf), and h is prolongable on a. The theorem uses only its finite prefix, not the source's abelian-square-freeness or a spectral decision criterion. The [independent project's August L=6 closure](https://github.com/word-structures/combinatorics-on-words-research/blob/main/NEGATIVE_RESULTS.md) explicitly excluded nonuniform maps and L≥7 from its scope. This computation addresses both gaps, without claiming priority against all literature.

## Exhaustive proof method

1. Generate the domain D by recursively appending each ternary letter to the empty word, stopping at length L=10 or when any abelian square of half-length at least two appears. Avoidance is hereditary under factors, so every possible nonempty image in a successful coding belongs to D. There are 11,949 such strings across lengths 1–10.
2. Form h^7(a) (2,187 letters). Collect every factor of source length 1–7 and group it by the exact set of source letters appearing in it. Within each group retain only factors not properly contained in another group member. This leaves 86 factors. All retained factors occur in the infinite source; discarding factors is sound for rejection and is also redundant for the retained groups.
3. For each retained factor f, impose the necessary constraint that the concatenation g(f) contains no prohibited square. For two-letter supports the maximal factors are ac, ad, ea, faf, cbc, bd, eb, fb, dc, ce, df, fe. Thus the entire binary constraint system consists of the two relation tables good(XY), good(YXY) and their transposes. Tables are computed directly over all ordered pairs of D.
4. Assign images in the order a,f,e,c,b,d. At each assignment intersect binary compatibility bitsets for previously assigned letters, and check each newly decidable higher-support factor group by concatenation. The unary constraints are included in the domain. No necessary assignment can be pruned: every rejection is a prohibited square in an explicit factor image. Inductively, every map satisfying all constraints appears in a full search leaf unless removed by target-alphabet permutation.
5. Canonicalize target names by first occurrence in the ordered concatenation of assigned images. Every orbit under the six permutations has one such representative; restricting at each prefix does not lose any orbit.
6. For exact equality, encode each Parikh vector as n0+256 n1+65536 n2. All tested strings have length at most 70, so each digit is below 256 and the encoding is injective. The integer prefix differences of any two consecutive equal-length blocks compare exactly. No hashing or floating point occurs.

The final depth has zero surviving assignments, proving the theorem by contradiction. The finite search has no time cutoff or random sampling.

## Reproduction

From the problem directory:

```sh
g++ -O3 -std=c++17 sims/nonuniform.cpp -o /tmp/nonuniform
/tmp/nonuniform 10 7
```

Exact stdout:

```
L=10 W=7 prefix=2187 domain=11949
retained factors=86
allowed XY=9540675 YXY=490257
nodes: 1 1993 81710 268859 153699 1550 0
rejected: 0 0 0 14920543 58927664 14652968 154045
solutions=0
```

The node sequence counts DFS entries at depths 0–6. The rejected sequence counts candidates rejected specifically by newly decidable constraints of support size at least three; binary and symmetry pruning are not included in it. The unoptimized byte-table implementation and optimized bitset implementation agreed exactly on the L=8 census (2,985 domain words, nodes 1,499,18669,67778,34115,779,0). L=9 also ended at zero with 6,099 domain words. The L=10 search exited normally.

## Remaining obligations and implications

A successful nonerasing coding of this specific source must have at least one image of length ≥11; total length, erasing maps, alternative source substitutions, arbitrary ternary words, and the infinite existence question are not ruled out. The same method can test source h8 and erasing maps or improve the h6 bound. Further investment should prioritize genuinely different source structures or a constructive route, not mistake a negative bounded sweep for a general impossibility. An independent implementation or review is desirable before promoting this to the established-results directory.
