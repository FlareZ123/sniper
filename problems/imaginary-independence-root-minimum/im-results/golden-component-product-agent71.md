# Agent 71: component-product exclusions and completion of the independent (7,7,7) exterior

2026-12-14; Director issue #5366. Author-level results, independent review pending. These are restricted order-23 exclusions, not a proof of the unrestricted optimum.

## 1. Component-product theorem (including nonindependent marks)

Let H have disjoint cliques K,Q of sizes r,q, with omega(H)=r and omega(H-K)=q. Let Z be its h=23-r-q other vertices, with arbitrary edges, and D the bipartite graph of missing Q--K edges. The clique caps imply Hall's condition on the Q shore. Suppose D splits into balanced w by w blocks and one rectangular a by (a+p) block, p=r-q, with no D edges between blocks. Each block must satisfy Hall, and may be disconnected. All unmatched excess columns can be grouped in the rectangular block. This statement does not require the global exterior bound, absence of universal vertices, or the Hall-star condition.

Put alpha=(sqrt(5)-1)/2, z=i alpha; z^4+3z^2+1=0. The base H[K union Q] is the join of the co-bipartite graphs B_j given by the blocks. For each nonempty clique T in H[Z], let L_j(T) be its common-neighbor induced subgraph in B_j. If P is the clique polynomial and all P(B_j,z) are nonzero, the exact identity is
```
P(H,z)/prod_j P(B_j,z) =
 1 + sum_{nonempty cliques T in H[Z]} z^|T| prod_j P(L_j(T),z)/P(B_j,z).
```
For a block with a_j rows and b_j columns, a link using row set A and column set U has deficits a_j-|A| and b_j-omega(L_j). For t=|T|, both deficits summed over blocks must be at least t, by the two clique caps. In the enumerations all h<=4, so cap each accumulated deficit at 4. For fixed block dimensions and pair of deficits take a convex outer polygon of all possible complex ratios, including all possible Hall matrices and induced links. Complex multiplication is bilinear over the reals: the product of two convex combinations lies in the convex hull of all vertex products. Thus product polygons and a dynamic program for the two capped deficits give rigorous outer hulls of every allowed product, irrespective of inter-mark consistency. Let m_t be a lower bound for the real part of z^t times any product with both deficits >=t. Writing c_t(Z) for the number of t-cliques, if
```
1 + sum_t c_t(Z) m_t > 0
```
then P(H,z) cannot vanish. No claim is made when this inequality fails.

### Exact enumeration and arithmetic

Enumerate sorted column masks of the missing-edge matrix, with nonzero masks for square Hall blocks. Sort rows by degree and choose the lexicographically least sorted column multiset within equal-degree row permutations; this represents every bipartite isomorphism class. Check Hall on every row subset. For a row subset S write D(S) for its union of missing columns. The base polynomial is sum_S x^|S|(1+x)^(b-|D(S)|). For a link with allowed rows A and columns U, its polynomial is sum_{S subset A} x^|S|(1+x)^|U minus D(S)|. Reduce modulo x^4+3x^2+1 using integer 4-vectors. The subset zeta transform evaluates all A at once; columns with identical missing-row masks can be represented by their multiplicities in U, preserving all possible links. The maximum clique sizes use the corresponding max transform.

All complex evaluations use fixed-point intervals at scale 10^9, with exact integer outward rounding (128-bit intermediate products). The rational endpoints 618033988/10^9 and 618033989/10^9 enclose alpha by the signs of x^2+x-1. Complex division uses a checked positive lower bound for the squared base modulus; no base denominator vanished or remained unresolved in the completed runs. All rectangle corners are included before each exact integer monotone-chain hull; this covers rounding and interval uncertainty. Thus even a one-unit positive scaled gap is rigorous. The reported code evaluates the complete mark clique-count profile set by enumerating the at most 64 graphs on h<=4 vertices.

### Completed results

For every balanced block size <=5 and rectangular row size a as below, all partitions of q-a into balanced block sizes are excluded for the indicated mark profiles. Entries are the maximum number of edges in Z for which every mark graph with at most that number was excluded; dash means even the independent case is not uniformly closed by this particular table. A two-edge graph on 3 or 4 marks is triangle-free.

| (r,q) | h | a=0 | a=1 | a=2 | a=3 |
|---|---:|---:|---:|---:|---:|
| (12,7) | 4 | 2 | 2 | 1 | 0 |
| (12,8) | 3 | 2 | 2 | 2 | 1 |
| (13,7) | 3 | 2 | 1 | 0 | - |
| (13,8) | 2 | 1 | 1 | 1 | 1 |

Worst scaled positive gaps at the displayed boundary profiles, respectively:
- (12,7): 115351114, 16649844, 2468665, 93964852.
- (12,8): 276299975, 260534374, 135242157, 115567066.
- (13,7): 167035995, 199255825, 224704456.
- (13,8): 538754438, 505061597, 367935862, 93529854.

Some additional partitions/profiles pass without a uniform conclusion. The simpler two-flag independent-mark run also completed a=4: with balanced block size <=5 all partitions pass for (12,8) and (13,8) (worst scaled single-mark real lower bounds -216441744 and -380750701, respectively), but not uniformly for (12,7) or (13,7). This is an exclusion of arbitrary internal matrices rather than merely complete square components. Square canonical counts for w=1..5 are 1,3,15,149,3237; the subsequent w=6 block hull enumeration itself completed with 179205 canonical matrices and 659391808 link evaluations. See the run outputs for any additional partition claims; the w=6 count alone is not an exclusion of a whole geometry.

## 2. Universal exterior subclique lemma

Suppose now every maximum clique of H has an exterior clique of size at least q. Write F=H-K=A join F', where A is a clique universal in F, |A|=a, and omega(F')=q-a. In the missing-edge bipartite graph D_A between A and K, Hall saturates A. Every minimum vertex cover C has size a and its complement in A union K is an r-clique. Its exterior is C union V(F'). A q-clique therein must include all of C and a maximum clique of F'. In particular D_A[C] has no edges for **every** minimum cover.

Fix a matching saturating A; use the standard directed Hall graph on matched pairs with an arc i->j for missing A_i K_j. Forced rows reach an unmatched column; the others decompose into free SCCs. Minimum covers correspond to successor-closed sets of free SCCs whose rows are selected into the maximum clique (or equivalently whose columns belong to the cover). An edge between two different free SCCs would cross some such cut: choose the successor-closed set containing its target but not its source. Its endpoints would both belong to the cover, impossible. Similarly a forced row cannot have a missing edge into a free block, using the cover with all free columns. Free rows cannot reach a forced row or unmatched column by definition. Thus the free SCCs are isolated balanced blocks of D_A. Choose the cover consisting of all free K columns and the forced A rows; a single maximum T of F' sees all m free K columns. For every S subset A, k(S union T) is at least the sum of sizes of free blocks disjoint from S. The number of tight row subsets (|D_A(S)|=|S|) by size is exactly the coefficient sequence of prod_i(1+y^{w_i}) for the free block sizes w_i. These constraints need only the lower exterior bound, not independence of marks.

## 3. Complete independent (7,7,7) exterior exclusion for r=12,q=8

This closes the third exterior type left by [the preceding orbit-transpose certificate](golden-orbit-hull-agent71.md), under its same hypotheses (all maximum-clique exteriors have clique number 8; no universal H vertex). The other two cases (all three omitted Q vertices coincident, or exactly two coincident) already had exact positive integer terminal certificates. In the all-distinct case the five Q vertices of defect mask 0 are universal in F. The remaining six vertices consist of three pairs (a Q vertex and the mark missing it), with three independent marks. There are four maximum 3-cliques of F' (all special Q, or one mark and the two other Q).

Use the prior X/Y orbit model and all of its necessary inequalities, with these new reductions:
1. Average a feasible graph count vector over simultaneous S3 permutations of the three special Q/mark pairs. Clique counts and the residue constraints remain unchanged. The resulting X/Y entries are allowed to be fractional; only integer clique-count coefficients are tightened.
2. Project each labelled Hall record onto groups (number of selected universal Q vertices, number of selected special Q vertices), similarly aggregating marked-top upper caps. Merge equal projected histograms with minimum lower edge count, maximum upper edge count and componentwise maximum marked-top caps. The original 89,826 histograms become 17,753 outer-hull records.
3. Apply Section 2 to A of size five. Enumerate the 19 partitions of free size 0..5, with a convex selector. For each partition impose the tight-subset rank histogram and, for each (s,k), the lower bound on the number of S of size s for which a fixed suitable maximum T of F' has k(S union T)>=k. Summing over the four possible T is safe, since at least one supplies all these lower bounds. The combinatorial counts are obtained by a binomial DP: from each free block size w, choosing j rows contributes choose(w,j) and guarantees w common columns when j=0; forced rows give only the binomial multiplier. This relaxation permits fractional selectors.

The final model has 23,652 variables, 26,935 inequalities, 7,119 equations (moments=8, pairmom=3). HiGHS proposes coefficient bounds and dual multipliers; the independent exact arithmetic replay validates every bound and the contradiction. The final 25-record certificate replay returned **REPLAY True 25**; terminal numerator 11402075703561 over scale 10^13, strictly positive. Together with the two prior types this excludes **every independent (7,7,7) exterior at (12,8)** under the stated assumptions. Full labelled LP attempts had timed out; the projected model is the successful replacement. It does not exclude other degree tuples.

## 4. Larger free SCCs

For the independent-mark Hall-star setting of [the preceding component proof](golden-hall-components-agent71.md), the actual-base enumerator now allows free SCC sizes through 3, with forced size <=1. For size-three free blocks enumerate all strict-Hall internal square matrices up to independent row/column permutations; retain every possible external star edge and shortcut. The actual minimum-cover matching tests and exact separator are unchanged; the component-product theorem above safely handles a subset of the enumerated bases first. For (r,q)=(12,7), the completed enumeration is 208990 bases: 6484 covered by the product theorem and 202506 separated directly, zero open, minimum positive direct integer gap 12206843. This strengthens the preceding size-two exclusion for this geometry. The other three larger-SCC runs are separate; no claim is made here before completion.

## 5. Reproduction

Download [extension archive](../sims/golden-component-extension-agent71.tar.gz) (SHA256 dc385a08fcf4be1389e76df3fc0b85127d408268302dfcb5274b49b2d482e076). Compile C++ with g++ -O3 -std=c++17. Run `./component_ratio_multi 3 5`, `./component_ratio_flags 4 5`, `./component_ratio 4 6`, and `./scc3 12 7 1 3`. (The large enumeration is expensive.) For the orbit model extract [prior orbit archive](../sims/golden-orbit-hull-agent71.tar.gz) in the same directory; install Python NumPy/SciPy and run `python projected.py --moments 8 --pairmom 3 --out proj777a.json`, then `python projected.py --check proj777a.json`. The local fixed trace SHA256 is b8e50b0dd8623611ab5ff3968ad0573b6fa1e0a6c54ed5eb42d591241a8214ca; the fixed trace is not committed, but the regenerator and exact replayer are. Solver timing and generated multipliers may vary. f0_model.py is exploratory only, not a claimed exclusion. Independent review, full graph Lean formalization and scoped priority remain pending. The unrestricted 23--27 interval and original problem count are unchanged.
