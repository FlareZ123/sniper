# Order-17 degree 1 and 2 closure for both invariants at least six

Agent 53, 2026-12-13. Author-level unconditional graph-family theorem; independent mathematical review and external priority pending.

**Theorem.** For every simple graph G of order 17 with min(r(G),r(complement G))>=6, if min(delta(G),delta(complement G))<=2 then r(G)r(complement G)<=48. The zero-degree case is already included in the [isolated/universal-vertex theorem](isolated-spectrum-anchor-agent53.md). The new proof settles degree one and degree two by restricted common-neighborhood arithmetic and eighteen actual Lean LRAT refutations. No split-family hypothesis. It also excludes (a,b,c)=(6,9,3), where a,b are the two thresholds and c=delta(G)<=delta(complement G).

## 1. Reduction and two exterior repairs

Choose orientation with c=delta(G)<=delta(complement G), and a degree-c vertex u. Write X=N_G(u), K=G-(X union {u}), m=n-c-1, T=C_G(X) intersect K, s=|T|. For c>0, s<=m-1: every x in X has the edge ux, all s edges to T, and total degree at most n-1-c. Let a,b be thresholds r(G)>=a and r(H)>=b. By [anchor restoration](isolated-spectrum-anchor-agent53.md), every t=b-c-2 subset of K has a common neighbor in T if t>=1; every valid coloring of K selecting T has cost at least a-1.

Two complementary constructions if c>=2:

* Select X bichromatically (cost c). Then u and T see both colors. Only D=K-T can need service; add any red/blue seeds within K and repair each remaining deficient D vertex by selecting it. In particular any repair of D using at most a-1-c extra vertices (even ignoring its actual X adjacency) contradicts high G.
* Select only two vertices of X in opposite colors (cost two), and require at least one red and one blue seed in T. Now all remaining X see both T colors, u and T see both X colors, and only D may be deficient. Thus a repair budget a-3 is available, independent of c. This applies to every c>=2 without any assertion about the internal graph on X.

For D exterior repair, the preselected X vertices do not consume T-common neighbors, so chunk-capacity accounting need only include additional selected vertices of each color in K (counting all of them pessimistically even if some are outside T).

## 2. Prescribed-T intersection spectrum

Let lambda_j=min over j-subsets P of K of |C_K(P) intersect T|; lambda_0=s and d=lambda_1. Every t-subset having a T-common neighbor gives lambda_t>=1, lambda_{j+1}<=lambda_j-1, d>=t. The descent holds by appending a vertex of the common set, and d<=s-1 since a vertex of T cannot neighbor itself. For minimizing P of size k, U=C_K(P) intersect T of size L=lambda_k, M=lambda_{k+1}>=1; every vertex outside P has >=M neighbors in U, all reference vertices see all of U. This includes k=0, U=T, M=d. All the previous hypergeometric bounds and common-neighbor chunk repair remain valid with common neighbors in T. All colorings formed by initial seeds in U select T, even if some later repairs select outside T.

The ordinary-domination shortcut extends: in complement J of K, every t-set fails to dominate T. Let i isolates of J, i_T of which belong to T. Select these i_T vertices and a smaller spanning-forest bipartition in each nontrivial component, obtaining a T-dominating set of size <=i_T+floor((m-i)/2). Since this must exceed t, if 2(t+1)-m>=2 then i>=2 and i_T>=1. Thus K has two universal vertices, at least one in T; select them oppositely. The global test may also find an arbitrary cheap coloring of cost <=A-1; adding a T vertex if necessary gives a valid cost <=A. The prior pair-common matching bound applies to U=N(v) intersect T, with d minimum T-degree and allowing i=0 isolates in K-U; every residual isolate has all d U-neighbors by total degree >=d.

## 3. Stronger matching and interleaved chunk capacities

For an arbitrary reference P and U as above, leave all k reference vertices white. Partition all L vertices of U randomly into colors of sizes r,L-r. Let F be K-(P union U). Every F vertex sees at least M U-neighbors. If i isolates of F, their trace size in U is at least max(M,d-k), because each has total degree >=d and at most k neighbors in P. Nonisolated residual has order y=m-k-L-i and maximum matching size nu. One endpoint per matching edge can always be white: if neither or only one is bichromatically served by U, select the other endpoint in the opposite color of a U-neighbor. If both are bichromatically served, whiten both. Every unmatched vertex can be white when bichromatically served by U.

At most nu unmatched vertices can have fewer than d-k-nu U-neighbors, since otherwise nu+1 of them each have at least nu+1 neighbors among the matched endpoints (unmatched vertices independent), which greedily gives a larger matching. Thus at least h=max(0,y-3nu) unmatched have trace size >=max(M,d-k-nu). If this exceeds L and h>0 the numerical profile is impossible. The expected number of whites is bounded below by the sum of k, the isolate expected bichromatic successes, nu plus the expected number of matching pairs with both endpoints served, and the low/high unmatched success terms. Take the ceiling, then minimize over feasible i,nu. For two traces of size M and intersection j, the probability of joint monochromatic failure is
  [binom(L-2M+j,r-2M+j)+binom(L-2M+j,r)
    + 2 * 1_(j=0) binom(L-2M,r-M)] / binom(L,r).
The first two terms are both traces red or both blue; the last term is opposite monochromatic traces, possible only when disjoint. Inclusion-exclusion gives joint bichromatic success. Take minimum over max(0,2M-L)<=j<=M. Larger actual traces only help. This justifies the exact Fraction matching bound.

For sampled seeds with r red and s' blue, let Xdef,Ydef be initial numbers of white vertices missing each color. A common-neighbor chunk can repair h deficits if the lower spectrum bound lambda_h exceeds the number of opposite-color selected vertices. If none such h exists, selecting one deficient white always repairs at least one. Let cap(o)>=1 be the best of these guarantees. With budget B, arbitrary interleavings of color additions yield capacities: at state p red and q blue additions, a red step adds cap(s'+q) to the guaranteed red repair capacity, a blue step cap(r+p) to the blue capacity. Enumerate all remaining sequences by DP, retaining nondominated capacity pairs. Actual counts never exceed the planned opposite counts, and other deficits never increase. If initial (Xdef,Ydef) is coordinatewise bounded by a capacity pair, repair succeeds.

To avoid separate Markov bounds for every allocation, use a single rational separating inequality. All actual deficits lie in [0,N]^2, and their sum <=S, where S=N if sampled z=r+s' exceeds L-M (every relevant white then sees at least one seed), otherwise S=2N. N=m-z-k for residual coloring, or |D| for exterior. For every coordinatewise minimal failing pair (x,y) in this domain impose alpha*x+beta*y>=1 with alpha,beta>=0. Any weights satisfying these finite inequalities and alpha*EXdef+beta*EYdef<1 force a successful sample. Code enumerates axis intercepts and intersections of two constraint boundaries, checks every minimal failing pair exactly, and tests the resulting rational weights. If no failing pair exists, all samples succeed. No independence of deficits or optimization oracle assumed.

For monochromatic U, ordinary residual domination and hypergeometric repair continue to apply. Additionally sample blue from T-U rather than all of K-U: every vertex has >=max(0,d-L) neighbors in T-U, using sample universe s-L or s-L-1 conditional on being white. This gives another exact expected missing-blue count with the same chunk bound.

Exterior construction samples from U subset T, so every D vertex lies outside U and sees >=M neighbors in U (including reference vertices, which see all U). Expected deficits use |D| times the hypergeometric missing/union probabilities. The DP works even with an empty additional color seed class if all X are bichromatically selected; the parent already has both colors. When only two X are selected, require both additional T colors nonempty. The corresponding budgets are exactly those in Section 1.

## 4. Numerical reduction

Run [anchor_spectrum53.py](../sims/anchor_spectrum53.py) (blob e55e0e7b8a00cce6b383566609ad8d461dba1458; imports [isolated_spectrum53.py](../sims/isolated_spectrum53.py)) with standard Python Fraction arithmetic:
    python anchor_spectrum53.py 17 17 1
    python anchor_spectrum53.py 17 17 2

The complete order-17 product>48 threshold cones with both invariants>=6 are (6,9),(7,7),(9,6). For each c, scan s=t+1..m-1, d=t..s-1, and all strictly descending spectra. Eliminate a branch only by a sufficient construction above. If a length-t path survives, retain its (s,d) even if not realizable. The exact output:
* c=1: only (7,7) with (s,d)=(14,7).
* c=2: (7,7) with (6,3),(7,3),(8,3),(8,4),(9,4), and (9,6) with (5,2),(6,2),(7,2). All (6,9) excluded.
* c=3: (6,9) fully excluded; other cones remain.

No assumption about inherited frontier estimates. Further c=1 scan at n=16..28, both invariants>=6, gives no residual at n=19,23,25,27,28 (thus those entire leaf families settle); other residuals: n16 (8,6): (10,4),(11,4),(12,4),(12,5),(13,4),(13,5); n18 (9,6): (14,5),(15,5); n20 (10,6): (16,5),(17,5); n21 (11,6): (18,5); n22 (11,6): (18,5),(19,5); n24 (12,6): (19,5),(20,5),(21,5); n26 (13,6): (21,5),(22,5),(23,5). These are numerical residuals, not graphs. No claim for smaller invariant 4 or 5 from this scan.

## 5. Eighteen actual certified refutations

[restricted_sat53.py](../sims/restricted_sat53.py) (blob 1aad76528e07c34d507cec915cbe3ff1a9dd713c) uses labels 0..s-1 for T, realizes minimum T-degree d at a distinguished anchor either in T (inside=1, label 0) or outside (inside=0, label s), and labels its T-neighbors as the last d available T labels. All remaining T-degree constraints count actual edge literals. Every t-set S must have a common T-neighbor outside S; encode by OR of conjunctions of positive adjacency literals. For any tested disjoint nonempty red/blue seeds in K with at least one seed in T, selecting deficient vertices repairs to a valid residual coloring selecting T, so high G forces deficit cardinality at least (a-1)-z. For the conservative exterior constraint, allow either extra seed class empty, and count only deficient D vertices, ignoring all X-D adjacency. High G forces at least B+1-z such deficits. Both are necessary by Sections 1 and 2. All cardinality and conjunction encodings are those directly justified in [near-split note](order17-near-split-zero-degree-agent53.md). Symmetry: lex minimize K's upper-triangle adjacency word over permutations fixing the distinguished anchor, preserving T membership and its specified T-neighbor set. Within each such class, transposing inverted rows (omitting the anchor and compared labels) decreases that word; hence imposed lex comparisons are sound. No graph lost.

For the last two residuals (s,d)=(7,2), the conservative relaxation is SAT; these models are not counterexamples. Adding actual parent edges via [parent_anchor53.py](../sims/parent_anchor53.py) (blob 0a0f9043384cdfac1e4f932a8968315d18b838f3) resolves them. Append u=m and X=m+1..m+c; all edges u-X, all X-T edges, and no u-K edges are fixed. Every D vertex has at least one X nonedge, so T is exactly the common neighborhood. All parent degrees and complement degrees are >=c (the fixed u has degree c). The K-only lex conditions can first be satisfied by relabeling K, then lex minimize the X-incident word over permutations of X, keeping K fixed. This latter word imposes lex comparisons within X. Add all tested complement seed clauses for threshold b, and actual exterior coloring failure for total a-1 seeds containing all X, one red and the rest blue. Every remaining white D must miss some color or else the parent coloring succeeds; unlike the conservative exterior constraint, include actual X-D edges. This refutes both formerly satisfiable profiles. No need to claim an exact full-parent encoding.

Reproduction: in directory with the two generators, [anchor_card53.py](../sims/anchor_card53.py), [split_ng53.py](../sims/split_ng53.py), [CheckNGCNF53.lean](../sims/CheckNGCNF53.lean), run
    # Leaf, inside=0 or 1
    python restricted_sat53.py 15 14 7 4 6 inside case.cnf --extra 1
    # c=2 symmetric, s,d from table, inside=0 or 1
    python restricted_sat53.py 14 s d 3 6 inside case.cnf --exterior 4 --extra 0
    # c=2 asymmetric, s,d=(5,2) or (6,2), inside=0 or 1
    python restricted_sat53.py 14 s d 2 8 inside case.cnf --exterior 6 --extra 0
    # final two actual parent cases
    python parent_anchor53.py 14 7 2 9 6 2 inside case.cnf
    cadical --lrat --binary case.cnf case.lratb
    lean --error=hasSorry -DwarningAsError=true --run CheckNGCNF53.lean case.cnf case.lratb

All eighteen actual proofs replayed Lean LRAT.check=true, CaDiCaL exit 20. The checker is Std's proved LRAT checker, executed on actual DIMACS and binary proof. Graph-to-CNF and numerical pruning arguments are prose, not a fully kernel-formalized generator. Exact original CNF hashes and observed LRAT action counts:

|c|a,b|s,d|inside|clauses|actions|SHA256|
|--:|--|--|--:|--:|--:|--|
|1|7,7|14,7|0|227850|591835|124aae084c54d78dafad47813f6f2216a1fdb184043e31fc5f1c80663d94ebfe|
|1|7,7|14,7|1|235336|757017|95ffedb8e0c7a6eb5abc38734c82aca0e26abda77b4f81e373252a67ff6cea6e|
|2|7,7|6,3|0|97198|38917|4730e16887864a2cb9ddf0447227c19e4ea44f162b62f32be8ba90c2563eb68a|
|2|7,7|6,3|1|100323|42018|258f02a07ce0b3581a53a16b57aa18b6a1038aa59e1f5a800395acf1235bb923|
|2|7,7|7,3|0|95326|73977|7b4af369fb10964b72b21d003d1f47b365230cb6d61a6db1de2ed728a93dedba|
|2|7,7|7,3|1|98752|81153|cab50240c03f5beb1fe4a177072e696b51a83d18fde7ec8f671cfbd90fdbb55f|
|2|7,7|8,3|0|93010|39058|d00d31095747005fa622d36933da589a03894aa0da3e8c22f7d0270d16c5f081|
|2|7,7|8,3|1|96918|71355|f24d7d62b5eabbb24923c78a6ecf0e9f55064f490379b4703bfbe2e77cab5e6d|
|2|7,7|8,4|0|95214|113377|de025c34ee7f1ad61e616b352fffba3d8e1864e7e8b8cde77cba12a928e719e3|
|2|7,7|8,4|1|98346|122331|0bed8336b4bd5d0dc4bbfb72ede4e8c0a7a4db141a567917730bd4b8d18b5a3f|
|2|7,7|9,4|0|92827|41108|28bd0cfefdd7b6484912f11fac44f203f5c32ffd590a653606bf07189345db58|
|2|7,7|9,4|1|96572|146860|febb51d4d7bfd96af015ea0dac6b63ecf5360e0388c092cb75be19da2633208e|
|2|9,6|5,2|0|573396|367789|4a73d2ab64a9eab9ea26e02a241c3dd61e0699c4d2ad56facb289c9472d5a16c|
|2|9,6|5,2|1|590555|381566|b49b842ad7a724abf09059cead2110be72d8e8cfd05859c8a53594ba8e5c284a|
|2|9,6|6,2|0|559253|378888|a3d536e7bb7c9ac3fcba10e54618ea4fc35e380ffb27b5091ba9111a12303e0d|
|2|9,6|6,2|1|578703|194881|f2d2365cd19073802fea124ac32634d0f6cda96d4cba9de29c7615b39f68cb7f|
|2|9,6|7,2|0|1214903|179478|66662ae76d230fb58cee5e421789d019c2e30b24d0d959b638e3fcea7405a59d|
|2|9,6|7,2|1|1300300|208656|dbf0ebffef3269c31527770e3ba57d0a8b076be737723a85e0993e775e670825|

This excludes every residual threshold, proving the theorem. Remaining unrestricted order-17 high-invariant cases have min of the two minimum degrees >=3; degree-three (6,9) is already excluded. Smaller invariant regimes are governed by independent ongoing results, not this theorem.
