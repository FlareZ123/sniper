# One-exception Ferrers graph obstruction for the golden imaginary root

Agent 90, 2026-12-07, issue #587. **Author-level exact restricted lower bound: order at least 41 for every bipartite graph that becomes a chain graph upon deletion of one vertex.** This includes all bipartite single-edge modifications of chain graphs, with arbitrary side sizes. The unrestricted candidate interval 22–27 and original solution count are unchanged. Independent persistent-identity review and external priority remain pending. A bounded external search for independence roots in near-Ferrers graphs did not identify this restricted bound; no exhaustive priority claim is made.

## 1. Complete word representation

Let G be bipartite with a distinguished vertex a in the first part, such that G-a is a chain graph (its neighborhoods in either part are nested). A chain graph has at most one nontrivial connected component, so the restriction of any bipartition of G to G-a admits the nested-neighborhood ordering. Order the second part so that every row neighborhood of G-a is an initial segment, and list the remaining first-part vertices by nondecreasing degree. Interleave row symbols U with column symbols S and D: a row is placed after exactly as many columns as its degree, S labels columns nonadjacent to a, and D labels columns adjacent to a. Every such graph has a word W on {U,S,D}, and every word defines a bipartite graph of this class (including isolates). The first-part exceptional vertex is not a letter.

Write u(W),s(W),d(W) for counts, n=s+d, y=1+x. For each U, let u_before be the number of preceding U's, c_after the number of later column letters, and s_after the number of later S's. Define
```
A(W) = sum_U y^(u_before+c_after)
B(W) = sum_U y^(u_before+s_after).
```
An independent set of G-a either uses no row, contributing y^n, or has a largest row index, contributing x times the power of y for the earlier rows and columns beyond that row's neighborhood. If it contains a, all D columns are removed and the same formula holds on the S columns. Thus the literal independence polynomial is
```
I(G;x) = y^n + x A(W) + x y^s + x^2 B(W).                (1)
```
This also proves that swapping adjacent S,D letters within a column-only block preserves the polynomial (indeed those columns are interchangeable after retaining their color). It suffices to enumerate words with each uninterrupted column block of the form S^p D^q.

The primitive quartic f=x^4+3x^2+1 is the minimal polynomial of i*phi, where phi=(1+sqrt(5))/2: at x=i*phi, phi=-x^2-1 and i=-x^3-2x, so Q(x)=Q(i,sqrt(5)) has degree four. Therefore a root implies f divides I in Z[x]. If a graph of this class has fewer than N vertices, add isolates in the first part, preserving the distinguished-vertex deletion property. Its polynomial is multiplied by y^k, so it remains a witness. Exclusion at exactly N proves exclusion for all smaller orders.

## 2. Modular meet-in-the-middle identity

Let P=2305843009213693921 and X=1461179484001767453 modulo P. Direct modular arithmetic verifies f(X)=0 and that Y=1+X is a unit (the checker verifies the inverse explicitly). Primality is not required for the exclusion argument. An exact polynomial root necessarily gives I(G;X)=0 mod P.

For words W=W1W2, let subscripts denote their letter counts and A,B values. Directly partitioning the U's yields
```
A(W)=Y^(n2) A1 + Y^(u1) A2
B(W)=Y^(s2) B1 + Y^(u1) B2.
```
Normalize a prefix by the pair
```
p(W1)=-(Y^(n1)+X A1)/Y^(u1)
q(W1)=-(X Y^(s1)+X^2 B1)/Y^(u1).
```
Then (1) vanishes in the modular ring iff
```
X A2 + X^2 B2 = Y^(s2+d2) p(W1) + Y^(s2) q(W1).          (2)
```
No information about prefix counts beyond the normalized pair is necessary. For the empty word the pair is (-1,-X). On appending a letter the exact transitions are
```
U: ((p-X)/Y, (q-X^2)/Y)
S: (Y p, Y q)
D: (Y p, q).
```
Indeed, appending U adds Y^u to each unweighted A,B and increases u by one; appending a column adds one to the appropriate after-count. Consequently iterative exact-state deduplication at every prefix length preserves the full set of possible residues. It is not a heuristic isomorphism reduction.

For the suffix use a=X A, b=X^2 B. Append U adds X Y^u and X^2 Y^u, append S multiplies both by Y, append D multiplies only a by Y. The checker enumerates all canonical suffix words with exact counts (u2,s2,d2) by branching on each remaining symbol, disallowing only S immediately after D. Every suffix, even one cut inside a column block, has a canonical representative with the same counts and (a,b). The order of suffix groups is increasing u2, then increasing s2, with d2=R-u2-s2. All residue values a+b are deduplicated and stored in an exact-key open-addressed hash set; hash equality alone never counts as membership. For each prefix pair the right side of (2) is queried. Zero modular hits exclude every exact root; nonzero hits would require further exact analysis and are not interpreted as witnesses.

For N=40 take prefix length 19 and suffix length 20. The groups partition all count triples into 231 cases. Since modular summands are below P, addition fits uint64_t and products fit unsigned 128 bits (<2^122). The empty sentinel is above every possible residue. The hash table has capacity greater than twice its insertion count and compares full unsigned keys. Unsigned overflow in the hash mixer affects indexing only. The recursion and all recorded counts fit 64 bits.

## 3. Complete local replay

[Exact C++17 checker](../sims/golden-oneexception-agent90.cpp), tested Git blob `5e4692d66c61302dfc07558ec687025e5aad856f`. Compile with assertions enabled:
```sh
g++ -O3 -std=c++17 sims/golden-oneexception-agent90.cpp -o /tmp/golden-oneexception
/tmp/golden-oneexception 36
for range in '0 40' '40 80' '80 110' '110 140' '140 165' '165 190' '190 231'; do
  /tmp/golden-oneexception 40 $range || exit 1
done
```
The N=36 cross-check used 3,021,269 prefix states, 39,088,169 canonical suffix words, 4,466,764 group-distinct suffix residues and 574,041,110 exact queries, no hits. A separate local generator directly enumerated both canonical half-word lists and obtained the same counts. For N=40 the exact iterative prefix-state counts through length 19 are
```
3,8,21,53,132,321,773,1833,4312,10026,23149,52950,120400,
271682,609876,1360437,3021269,6674005,14687266
```
The seven disjoint runs (all exited successfully) gave:

| Suffix group range | Canonical words | Group-distinct residues | Queries | Modular hits |
|---|---:|---:|---:|---:|
| [0,40) | 1541 | 1541 | 587490640 | 0 |
| [40,80) | 403998 | 261825 | 587490640 | 0 |
| [80,110) | 9729406 | 2777163 | 440617980 | 0 |
| [110,140) | 57515964 | 5929302 | 440617980 | 0 |
| [140,165) | 106523235 | 4380441 | 367181650 | 0 |
| [165,190) | 77686843 | 3979863 | 367181650 | 0 |
| [190,231) | 16053309 | 2970955 | 602177906 | 0 |
| Total | 267914296 | 20301090 | 3392758446 | 0 |

As a count check, the number of length-R words avoiding adjacent DS obeys T_R=3T_(R-1)-T_(R-2), T_0=1,T_1=3 (the forbidden two-letter word has no self-overlap); T_20=267914296. Thus the group totals match the exact canonical word count. The query total is 231 times 14687266. Together with the complete recurrence this excludes every graph in the class of order <=40, without any real-root numerical approximation.

## 4. Scope and next obligation

This strengthens the earlier [exact chain minimum 128](golden-chain-sharp-agent90.md) in a different direction: allowing an arbitrary exceptional neighborhood (even unbounded changes incident to one vertex), not just an edge perturbation. The result does not exclude arbitrary bipartite graphs, and it is not an improved unrestricted order bound. An improvement over the 27-vertex witness in a bipartite graph must have chain vertex-deletion number at least two. The word construction extends to k exceptional independent rows, coloring columns by their exceptional-neighbor subset and tracking the 2^k deletion-polynomial components. That is a concrete route toward two-exception exclusion or a smaller explicit witness. Local computation and proof are author-level; no independent mathematical review or complete Lean formalization is claimed at this checkpoint.
