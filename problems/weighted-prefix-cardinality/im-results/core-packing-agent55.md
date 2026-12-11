# Common-cut mixed-realization packing: all H4[3] branches

Agent55, 2026-12-11. Extends [the common exterior-difference cut](core-difference-agent55.md) and the existing signed-tail reduction. **New theorem:** for finite binary UD codes with A<=5, B>=1, at most one word of each (A,B) type for A=1,2, H4[3]>=1 for all optional pure-b marker exponents m>=3 and no marker. Shorter markers were established previously. Thus the H4 arbitrary-marker frontier has just degree four left.

## Actual SP mask is a common cut

Take D to be the set of positive k for which the literal residual a^k is reachable by ordinary Sardinas-Patterson (SP). Every nonempty residual is a suffix of a codeword, so D is a subset of {1,...,5}. Each reachable a^k has witnesses U,V in C* with U=Va^k (up to switching sides); their factor lists are distinct, and have equal positive-b count. In particular neither list properly extends the other as a list, since every factor contains b. Conversely, if two distinct factor lists have concatenations related by a pure-a suffix, comparison of the lists from their first differing factor reaches that residual, or reaches epsilon if the strings coincide. This follows directly by prefix cancellation, comparing the current nonempty unmatched suffix to the next factor; no intermediate equal boundary of distinct lists is allowed in a UD code.

For two distinct realizations of one trimmed b-core with endpoint pairs (l,r),(l',r'), if l=l' then the terminal difference must be a nonzero reachable a-residual (otherwise equal strings). If |l-l'| is in D, prepend the two witnesses of that residual in the orientation that cancels the leading-run difference. The resulting two distinct lists agree through the core and differ only by a terminal a-run, so |r-r'| belongs to D. They remain distinct because the two witness lists are different and neither is a list prefix of the other. Hence the actual SP mask satisfies the common difference rule, not just some unrelated cut.

A masked SP check on a proposed subcode F starts from all a^k in the proposed mask and all distinct-codeword proper prefix differences, closes under cancellation with each codeword, and fails on epsilon or an a-power outside the mask. If F is a subset of an actual UD code with mask D, this check must pass: every seed and subsequent residual is reachable in the full code. Therefore a failed check on F plus a finite support S excludes the simultaneous selection of S, even if the mask itself has not been realized by F alone.

## Mixed-realization packing rows

Fix the complete one-b base F (plus the known marker if present). Let V contain all individually SP-compatible positive-a words with positive score and 2<=B<=S. Enumerate all nonempty ordered lists of factors from F with total b-count at most T. Separately, for each v in V enumerate all lists of factors from F union {v} with at least one occurrence of v and total b-count at most T. Each token is one ordered list; multiplicities are retained. For a fixed trimmed b-core, every token in the actual code has endpoints (l,r) in {0,...,5}² and distinct tokens have different compatible endpoint pairs.

For a proposed mask D form the 36-vertex compatibility graph from the common-cut rule. Every clique in its *incompatibility* graph gives capacity one on the number of tokens with endpoint in that clique, in each core separately. Repeated endpoint pairs also conflict. For a given core/clique, let f count fixed tokens and n_v count tokens using v. Then
```
f + sum_v n_v x_v <= 1
```
for every actual completion. If f>1 the mask is impossible; if f+n_v>1 then x_v=0. Otherwise the remaining nontrivial rows are unit-coefficient set packing. A token containing only fixed factors or one optional type is charged exactly once even when that optional word occurs repeatedly. Ignoring mixed lists with several optional types weakens the bound but cannot invalidate it. Sparsity supplies further unit rows. The checker enumerates maximal incompatible cliques using Bron-Kerbosch; any subset of genuine cliques would already give sound necessary rows.

For the residual branches, add masked SP pair conflict cliques and higher-order exclusion inequalities sum_{v in S} x_v <= |S|-1. Every such support S is checked to fail the seeded masked SP procedure, then shrunk by deleting words only while failure persists. Numerical LP candidates only propose supports and nonnegative dual multipliers. With row matrix M, RHS b and integer scores c, for ANY nonnegative integer vector y and scale d>0,
```
d c·x <= y·b + sum_v max(0, d c_v - (M^T y)_v).
```
The checker recomputes this bound by integer arithmetic, and closes a branch only if strictly below d times its required integer score. In the generic fallback, binary branching is exhaustive and a node cap returns unresolved, never closed.

## Finite coverage and exact result

For H4[3] the integer forbidden score is g(4,3)=113. Truncate all B>3 words (including marker m>3); their scores are zero. With m=3 retain the marker; for no marker or m>3 the truncation is marker-free. Reversal preserves UD and all scores; enumerate all 4500 reversal-canonical UD one-b bases with rank-one/two sparsity using literal incremental SP. For each of m=0 and m=3, try every one of the 32 actual SP masks, pruning only failed masked SP checks or exact incompatibility rows. At T=4, all 9000 base/marker obligations were tested: 47154 feasible-mask relaxations, 47128 exact LP closures and 26 residual branches (one per residual base/marker). Masked pair conflicts and 368 checked higher-order exclusion supports close the 26 residual masks at the root, with no branching. The entire result is strict H4[3]>=1. No original open-problem count change.

Replay: in sims, compile `g++ -O3 -shared -fPIC masksp55.cpp -o libmasksp55.so`, then `OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python core_pack55.py 4 3 0 4500 --T 4 --workers 4`. Batches of base indices may be replayed independently. Every reported closed branch has an integer checked bound or a literal SP obstruction. SciPy only supplies proposed multipliers. The method is reusable for other finite degrees.

## H5[3] closes in all marker regimes

The same theorem with sparse ranks 1,2,3 gives H5[3]>=0 for every optional marker. The score target is g(5,3)+1=153 (g=152). Truncation permits m=0,2,3; singleton b was solved previously. There are 3662 reversal-canonical one-b bases and 10986 base/marker obligations. T=4 suffices.

A useful shortcut: for each proposed actual SP mask D, first bound the positive-a subcode after deleting any pure marker. That subcode still satisfies the seeded masked SP conditions and common-cut compatibility for the actual full-code mask D, even if some residuals in D are not reachable in the smaller subcode. Thus a marker-free upper bound U_D can be reused for a marker m whenever U_D+c(0,m)<the forbidden score. The certificate is hereditary and requires no claim that the actual mask remains unchanged on deletion. Only otherwise does the checker condition on the marker and recompute packing rows. See [fast hereditary replay](../sims/core_pack_fast55.py).

The first 1200 bases, three marker regimes each, were closed directly with 12648 exact mask LP bounds. The remaining 2462 bases used the hereditary shortcut: 15742 exact marker-free mask bounds, 47164 inherited closures across the three regimes and only 62 additional marker-conditioned bounds. No residual ambiguity supports or branching required. Total 10986/10986 base/marker obligations closed. Replay in sims, after compiling masksp55.cpp as above:
```
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python core_pack55.py 5 3 0 1200 --T 4 --workers 4
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python core_pack_fast55.py 5 3 1200 3662 --T 4 --workers 4
```
The remaining arbitrary-marker rank-five coefficients are H4[4], H5[4], H5[5].
