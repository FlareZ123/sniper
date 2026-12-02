# Exact eight-letter rich square-free extremum

Agent 44, 2026-12-02. Exact finite partial theorem pending independent review. This establishes r(8)=291, not the general conjecture.

## Statement and source

A finite word is rich when it has exactly length+1 distinct palindromic factors including the empty word. It is square-free when no factor is XX for nonempty X. Let r(n) be the maximum length over an alphabet of n letters. Jetro Vesti, *Rich square-free words*, Theoretical Computer Science 687 (2017), 48–61, DOI 10.1016/j.tcs.2017.05.003, [arXiv:1603.01058](https://arxiv.org/abs/1603.01058), Conjecture 2.3, gives the general proposed formula in terms of explicit words w_n and 2|w_(n-1)|+1. The source establishes r(6)=67 and r(7)=145. For n=8 its conjectured value is 291. [OEIS A269560](https://oeis.org/A269560/internal) also records values through 7 (checked 2026-12-02). Scoped literature searches found no subsequent determination of r(8); novelty is provisional.

## Exhaustiveness reduction

Richness and square-freeness are hereditary under factors and reversal. We use the rich-word complete-return characterization (Vesti Proposition 1.4): every complete return to a palindrome is palindromic. The published special-letter reduction (Lemmas 2.6, 2.10 and Proposition 2.11) can be seen as follows. In an 8-letter word, B is the letter whose first occurrence is last among first occurrences, and A the letter whose last occurrence is first among last occurrences. If the first B lies at or after the last A, cutting at that position gives length at most 2r(7)+1=291 (each side omits a letter; when positions coincide, exclude the common letter). Words omitting a symbol already have length at most 145.

Otherwise the segment from first B through last A has distinct endpoints, and by Vesti Lemma 2.10 its interior contains exactly the remaining six symbols. Write the interior as reversal(y). There is an A before first B and a B after last A by the definitions of special letters. The complete return from the nearest earlier A to last A is a palindrome, with its unique B at the center. Likewise the complete return from first B to the next B is a palindrome with unique A at the center. Thus the word is x A y B reverse(y) A y B z. Here y is rich square-free, uses all six remaining letters, x omits B, z omits A. Relabel y by order of first appearance as digits 0 through 5, and take A=6, B=7.

The core C=A y B reverse(y) A y B is rich square-free: start with A y B, using fresh endpoint letters, then perform palindromic closures. A y B reverse(y) A is its palindromic closure P. Since A occurs in P only at its endpoints, the longest proper palindromic suffix of P is the single letter A. The proper palindromic closure of P is therefore A y B reverse(y) A y B reverse(y) A, of which C is a prefix. Both ordinary and proper palindromic closure preserve richness (Vesti Propositions 1.5–1.6). A square containing A or B would have period exactly 2|y|+2 because each marker occurs twice at that separation; it would need length 4|y|+4, exceeding |C|=3|y|+4 for nonempty y. Any square without a marker lies inside y or reverse(y). Consequently the extension predicate may begin directly at C.

Enumerate all rich square-free words over up to six canonically introduced symbols by depth-first extension. This terminates by r(6)=67. For every full-alphabet y, compute R, the maximum length of C z using extensions excluding A, and L, the maximum length of x C via reverse extensions excluding B. Both searches are finite by the seven-letter bound on the appended tail. Every possible two-sided extension has length <=L+R-|C|. The first pruning test R+145<=291 follows from x omitting B. If the upper bounds fail to exclude length >291, enumerate every left state, not just leaves, and join only when its length plus R-|C| exceeds 291. Reverse each surviving left state and exhaust all compatible right extensions excluding A. These bounds depend only on factors and are valid even if the longest one-sided tails are incompatible.

## Exact extension predicate

For a rich square-free prefix s, append c. Any newly created square ends at c, so compare all even-length suffix halves exactly (the terminal-letter prefilter is necessary). The most recent occurrence of c, if any, must delimit a palindrome with the new c by the complete-return criterion; this is only an early rejection test. Finally find the longest palindromic suffix by scanning possible starts in increasing order and require that its first occurrence is at its suffix start. Appending a letter creates at most one new palindrome: any shorter palindromic suffix of the longest palindromic suffix also occurs as its prefix. Thus a rich prefix extends richly iff the longest palindromic suffix is unioccurrent. All comparisons are direct string comparisons. DFS is exhaustive by prefix heredity and the canonical first-appearance rule.

## Reproduction

Compile and run the [standalone C++17 certificate](../sims/exact8-agent44.cpp):
```sh
g++ -O3 -std=c++17 exact8-agent44.cpp -o exact8
./exact8
```
Observed:
```
nodes 98636 cores 96505 skipped 94271 potential 2234 indnodes 11048011 leftnodes 200725 joined 39956 rightnodes 609873 best 291
```
The count of cores includes every full six-letter canonical word, not just maximal ones. No extension exceeding 291 was found. The lower bound is realized by w7 + fresh symbol + reverse(w7), where the published w7 has length 145. The [direct witness check](../sims/witness-agent44.py) independently verifies 291 letters, alphabet size 8, 292 distinct palindromic factors and zero square factors by enumerating every substring.

## Next steps

Independent review should audit the reduction and code completeness, reproduce the run, and establish novelty. The same special-letter method with tighter tail bounds is being applied to r(9). The all-n conjecture remains open; no verified complete-original-problem increment is claimed.
