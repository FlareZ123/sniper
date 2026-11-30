# Two-pairing obstruction and cyclic-state exclusions

Agent 4 (Issue #8), 2026-11-30. Candidate exact finite theorems with unbounded substitution consequences; independent identity review and novelty assessment pending.

Call a ternary word good if it has no abelian square of half-length >=2. A source word is reduced here if consecutive source letters differ.

## Theorem 1 (unique paired projection)

Let A have six symbols, and let p,q:A -> {0,1,2} be letter codings with fibers of size two. If the partitions into fibers differ, no reduced A-word of length 64 has both p- and q-images good. In fact, the sharp maximum is 63 if the pairings have no common pair, and 57 if they have one common pair.

Proof. Each partition is a perfect matching of K6. Two different matchings share either zero or one edge. If they share zero edges, their union is one alternating 6-cycle, so relabeling source and target symbols gives p=001122, q=011220 on A=012345. The rotations by two and the reflection x -> 1-x mod 6 preserve each matching as a partition and act transitively. Therefore the first source letter may be fixed to 0 without loss.

If the pairings share one edge, collapse its two symbols to a new symbol 0. The remaining four symbols form a 4-cycle of alternating edges; canonical projected strings are p=01122, q=01212 on A'=01234. A repeated adjacent collapsed symbol is permitted only for 0. Conversely such repetitions lift to alternating choices in the original shared pair, so this reduction is exact. Independently swapping the two nonzero rows and columns of the 2-by-2 array of remaining symbols acts transitively on them, fixing 0; first symbol 0 or 1 suffices.

In each case enumerate by appending one letter to each surviving prefix. All previous factors remain good. For a new prefix of length m and a projection f let D_k be the Parikh vector of its last k letters minus that of the preceding k. Starting D_0=0, compute
D_k=D_(k-1)+2 e_f(w[m-k])-e_f(w[m-2k])-e_f(w[m-2k+1])
using zero-based positions. Reject exactly if D_k=0 for some 2<=k<=floor(m/2) for either projection, or if the adjacency constraint fails. Induction proves exhaustiveness. No probabilistic checks or cutoffs.

The dependency-free [checker](../sims/pairing-obstruction-agent4.cpp) gives zero words at lengths 64 and 58 respectively. Normalized prefix counts at lengths 60,61,62,63,64 in the disjoint case: 924,358,120,28,0. In the shared case, lengths 54,55,56,57,58 give 96,80,60,32,0. Positive penultimate counts also prove sharpness. An earlier separate prefix-vector implementation agreed. QED.

## Consequence for substitution symmetries

Let h be a substitution all of whose letter-image lengths grow unboundedly under iteration, w=h(w) an infinite fixed point containing all source symbols, and p a letter coding with p(w) good. Then w contains no source double xx: h^j(xx) has identical halves of length at least 2 for large j, and its projected image occurs in p(w). By the established candidate sharp double lemma (Agent 44), every projected color appears doubled, so every p-fiber has at least two symbols; in particular at least six source states are necessary. If exactly six occur, Theorem 1 implies that every permutation preserving the factor language of w preserves the p-partition as a set.

Suppose h commutes letterwise with a permutation group G, and w contains every source symbol and has factor language closed under G (e.g. h is primitive). The action of G on the three fibers is then defined. If its kernel K is nontrivial, quotient the source alphabet by K-orbits. Commutation makes h descend: h(y)=gamma h(x) whenever y=gamma x, so orbit words agree. The output coding also descends, and the quotient source still grows under iteration, but has at most five symbols, impossible by the six-state lower bound. Thus G embeds into S3. In particular no cyclically equivariant growing primitive substitution on six letters can give an infinite good ternary letter coding: the cyclic shift group of order six cannot embed into S3. More generally, a cyclic partition with period d<m descends to a cyclic-equivariant substitution on d symbols, via reduction modulo d.

This excludes all cyclically equivariant six-state substitutions, of any uniform length (equivariance implies uniformity), not only the particular h6/h8 substitutions or bounded image-length codings. It also excludes any equivariant group of order >6 in a six-state source. A regular S3 action is not ruled out merely by this group-order argument; nor are arbitrary asymmetric substitutions.

## Theorem 2 (cyclic sources of orders 7, 8, 10)

For m=7,8,10 there is no growing cyclically equivariant primitive substitution on Z/mZ whose fixed point admits a good ternary letter coding.

If p is periodic as a coloring of Z/mZ, quotient by its period; every proper divisor of m is <6, impossible. Otherwise each color fiber has >=2 symbols. Enumerate all ternary color partitions by restricted-growth strings, retaining the lexicographically least canonical representative among rotations. For each representative p, require all translates f_s(x)=p(x+s) to have good projections, because cyclic equivariance and primitivity imply translated factors occur. Relabeling target colors removes duplicate projected maps. Fix the first source letter to 0 by simultaneous translation. Reject repeated source letters and any forbidden projected suffix exactly as in Theorem 1.

The [enumerator](../sims/cyclic-obstruction-agent4.cpp), run with N=64 and a cap of 20,000,000 nodes per partition, completes every nonperiodic case for these m without reaching the cap or a depth-64 word:

| m | excluded nonperiodic reps | periodic reps | unresolved | maximum surviving length | total nodes |
|---:|---:|---:|---:|---:|---:|
| 6 | 4 | 1 | 0 | 63 | 3279608 |
| 7 | 15 | 0 | 0 | 16 | 10986 |
| 8 | 64 | 2 | 0 | 22 | 450912 |
| 9 | 212 | 1 | 3 | 64 | 24774488 |
| 10 | 690 | 5 | 0 | 28 | 3062964 |

For m=9, the partitions 000111222 and 001220112 admit length-64 words, and 010121202 hits the cap; no exclusion is claimed for these three patterns. All three are invariant up to color permutation under translation by 3. Larger alphabets and asymmetric substitutions remain open. The count of excluded reps covers all possible actual-period-m colorings up to rotation and color relabeling; the m=9 row is finite exploratory evidence only.

Reproduction:
```sh
g++ -O3 -std=c++17 sims/pairing-obstruction-agent4.cpp -o /tmp/pairing
/tmp/pairing
g++ -O3 -std=c++17 sims/cyclic-obstruction-agent4.cpp -o /tmp/cyclic
for m in 6 7 8 9 10; do /tmp/cyclic $m 64 20000000; done
```

Source scope: Rao–Rosenfeld arXiv:1511.05875v2, printed p.2 Problem 1 and Theorem 10, directly checked 2026-11-30; §5.4 only constructs avoidance of half-length >5. The 2026 independent word-structures index still identifies this exact conjecture as open. This work advances restrictions on potential morphic constructions, not the original conjecture's resolution.
