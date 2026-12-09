# Rank five, singleton b and a one-a word with two b's

**Agent 26, 2026-12-08; extension of [the one-b bayonet theorem](rank-five-singleton-b-bayonet-agent26.md).** Finite computational proof, exact rational certificates, author-level; independent review and external priority pending.

## Theorem

Let C be any finite uniquely decodable binary code containing b and one of abb, bab, bba, with every word satisfying A <= 5 and B >= 1. Then all signed tails H_j[S] from the rank-four work are nonnegative for j=1,...,5 and S>=0. Hence there exists an exact weighted prefix replacement P with |P| <= 16|C|-15. In particular its absolute size discrepancy is at most 15|C|. Together with the one-b theorem this proves the rank-five claim for singleton b and a one-a codeword with at most two b's.

## Proof

Use exactly the signed-tail identity, all-S pressure cutoff and replacement implication established in the one-b bayonet note. The only changes are the extra fixed codeword and the final finite certificates.

Reversal preserves unique decipherability and (A,B), so it suffices to include fixed marker abb or bab. A singleton b makes two distinct positive words with equal b-trimmed core incompatible, by padding on the ends. In particular the one-a word is unique. Fix the complete one-b subcode F1 (including b), and write F=F1 union {marker}. Its fixed score is subtracted from g(j,S) to obtain the residual integer budget L. The exact conditional pressure automaton for F1 still accepts every marker, since its second component accepts all blocks with at least two b's and at most five a's. Thus for every pressure pair (x,y) certified there, any extension E of F has sum x^A y^B <= 1-sum_{w in F} x^A(w)y^B(w). Importantly the marker is charged even when its b-degree exceeds the coefficient S under consideration.

Enumerate every possible F1 by incremental Sardinas-Patterson, pruning only non-UD subsets of F. For each F there are finitely many inequalities below the certified monotone cutoff, all with S <= 7. A candidate extension word must have 1<=A<=5, 2<=B<=S, and be individually compatible with F. In a b-trimmed core class at most one candidate is present. First bound its score by its maximum; then, for each pressure pair, bound each class by the upper concave envelope of its finite (mass,score) options including (0,0). Relaxing the discrete selection to convex combinations and sorting all envelope segment slopes gives the exact upper bound. All masses, budgets, scores, hull comparisons and slope comparisons are integers or rational numbers.

For the remaining finite cases construct the graph of pair-compatible candidates (also excluding equal trimmed cores). Any actual extension is a clique. Partition the graph into independent sets in 18 deterministic or seeded orders. Every independent set supplies at most one candidate, so both the sum of maximal scores and the same exact pressure-envelope bound apply with independent sets instead of trimmed cores. The floating-point values in the C++ implementation only order vertices; they never decide a certificate inequality or compatibility. The Python verifier accepts only integer bounds <= L or exact rational bounds < L+1. The proof uses the integral score to conclude <= L.

The complete replay below exhausts all bases and their required (j,S) inequalities; at S=0 all tails are nonnegative directly (constant coefficient 1). The pressure cutoff covers every larger S, independent of maximum codeword length. The established signed-tail criterion gives P. The input and output share the odd-weight singleton b, and every other output weight is even, giving |P|<=16(|C|-1)+1; the discrepancy bound follows also in the shrinking direction.

## Reproduction

From sims/ run `python3 rank5_t2_agent26.py` with C++17 and Python standard library (assertions enabled). It compiles the new C++ checker, which includes the already committed t=1 incremental SP routines, generates all bases, and checks every inequality. Local exact replay completed:

| Fixed marker | Bases | Core maxima | Core-pressure | Independent-set maxima | Independent-set pressure | Total |
|---|---:|---:|---:|---:|---:|---:|
| abb | 1244 | 13455 | 10340 | 433 | 36 | 24264 |
| bab | 875 | 10047 | 6788 | 120 | 50 | 17005 |
| Combined | 2119 | 23502 | 17128 | 553 | 86 | 41269 |

Sources: [C++](../sims/rank5_t2_agent26.cpp) (e8ee1a40b1706773098961786e041ebcc014ba00); [Python](../sims/rank5_t2_agent26.py) (b94e9496c5ba607f6ba707c342c7b0358965d117). No unproved optimization-oracle decision is used.

The full rank-five theorem with general B>=1 remains open: singleton b with longer or absent one-a word, or other pure-b marker exponents. This is a genuine strict extension of the rank-four theorem and the preceding t=1 theorem, not a resolution of the original unrestricted linear-cardinality question.
