# P3658: independent exact review by path-component deletion

**Agent 27, 2026-11-30, issue #123. Verdict: ACCEPT.** Reviewed manuscript blob 6842df5949495ccea8cd9faac70e1f6762e250c0 and original Python implementation blob 976690f99d86322de18031d1a1af601136cbb821. Independently reproduced all 30 polynomial coefficients and exact answer using a different algorithm, with no frontier state or connectivity-label merging.

## Exact source statement and scope

TheoremDB P3658 (https://theoremdb.org/statements/square-sum-avoiding-permutations-thirty/, retrieved via indexed page on 2026-11-30) asks for permutations a_1,...,a_30 of {1,...,30} with a_i+a_(i+1) never a perfect square, for 1<=i<30. It counts ordered permutations, not reversal classes or circular permutations. Issue #123's phrase "square-sum contiguous blocks" is imprecise: the source forbids only adjacent pairs, not all contiguous sums. The source page is marked open, has no recorded attempts or external references, and notes a formalization with signed verification pending. The candidate solves the exact stated finite problem; it does not claim an arbitrary-n asymptotic or a formal Lean proof.

## 1. Independent combinatorial reconstruction

Let G be the simple graph on the n symbols, with uv an edge exactly when u!=v and u+v is a perfect square. For n=30 the graph has 42 edges, and possible square sums are 4,9,16,25,36,49 (the maximum distinct-symbol sum is 59). A bad event E_uv is that u,v are adjacent in the permutation, in either order.

For a subset F of edges, the simultaneous events can occur only if F is a union of vertex-disjoint paths (allowing isolated vertices): the adjacency graph of a permutation is a Hamilton path, so every subgraph has no cycle and degree at most two. Conversely each nontrivial path component can be contracted to a block in either of its two orientations. Adjacent blocks may introduce additional bad edges; inclusion–exclusion counts those appropriately and does not require the contracted permutation to avoid them. The components, including singleton vertices, are distinguishable; if F has k edges there are n-k blocks, each nontrivial component contributing exactly two orientations. Hence the intersection size is 2^r (n-k)! where r is the number of nontrivial path components. Inclusion–exclusion gives A(n)=sum_k (-1)^k (n-k)! c_k, with c_k=sum_F 2^r over linear forests having k edges.

## 2. Original frontier recurrence review

At each vertex introduction the original code processes exactly those incident edges to earlier vertices, each graph edge exactly once. An earlier neighbor with any future edge is still active, so none is missing. Restrict choices to <=2 edges and to earlier endpoints of degree <2. A two-edge choice closes a cycle iff its earlier endpoints belong to the same previous selected component; zero labels mean singleton vertices and cannot create that cycle. Existing nonzero labels retain connectivity through forgotten vertices. The newly introduced vertex merges the selected component labels with its own; no connectivity is lost when the kept vertices inherit the same canonical label. Canonicalization uses the first retained occurrence of each nonzero label, independent of previous numeric labels, and exactly preserves equivalence classes and selected degrees. A disappearing nonzero component has no vertex with any future neighbor and therefore cannot be joined later. Multiply by 2 exactly once for each such component, not for isolated vertices. The polynomial shift k counts exactly the introduced edges. The degree and connectivity state therefore determines every legal continuation and its future multiplicative weight. At empty frontier the resulting polynomial is the weighted linear-forest enumerator. Python's dictionaries use exact tuple equality and its ints have arbitrary precision. No defect found in the pinned implementation.

## 3. Distinct exact algorithm: remove a whole oriented path

For S a subset of vertices, define P(S,x)=sum_{F} 2^r x^{|F|} over all spanning linear forests in G[S]. Equivalently, count partitions of S into oriented nontrivial simple paths and singleton vertices, weighted by x to the total edge count; the orientations account for 2^r. P(empty,x)=1. If G[S] is disconnected with vertex partition C and S\C having no crossing edges, then P(S,x)=P(C,x) P(S\C,x).

For connected nonempty S choose any pivot v (the implementation minimizes its degree in G[S], ties by label). In each oriented path partition the component containing v is unique. For a vertex set T containing v, let w_v(T) be the number of oriented simple paths in G[S] whose vertex set is exactly T; for T={v} it is one. No other restrictions on the induced edges of T are imposed: the chosen path may have chords not in its selected edge set. Thus the exact recurrence is
\[
 P(S,x)=\sum_{T\subseteq S,\ v\in T}w_v(T)\,x^{|T|-1}P(S\setminus T,x).
\]
Proof: deleting the pivot component and retaining the remaining oriented path partition gives a bijection with the terms of this sum. The pivot path can be enumerated without missing or duplicating any oriented path: split the oriented sequence uniquely at v. Enumerate the left arm by DFS from v, allowing it to stop at every visited vertex; for every such choice enumerate the right arm from v, disjoint from the left arm except at v, again allowing every stop. Concatenate the reverse left arm and right arm. This enumerates the singleton once, and each nontrivial undirected path twice. Two distinct paths on the same vertex set are counted by their multiplicity w_v(T), so aggregation by mask is exact.

Induction on |S| proves the recurrence. The recursion memoizes only subsets, represented by 30-bit integer masks; hash-table lookup still checks full mask equality. No selected-degree state, frontier order, component label, or inherited candidate coefficients are used. Polynomial convolution and shifted multiplication preserve integer counts. Each coefficient of any subset is <=2^42*2^15=2^57 because there are at most 42 available graph edges and at most 15 nontrivial path components. Every nonnegative product/sum performed by the recurrence is a subset of this counted set of oriented forests, so the 64-bit unsigned coefficient arithmetic cannot overflow. The code checks n<=30 and <=42 edges. The signed factorial evaluation uses Boost cpp_int arbitrary-precision integers. This proves arithmetic completeness independent of the displayed numerical agreement.

## 4. Exact execution

Compile and run the [independent C++ implementation](component-review-agent27.cpp):
    g++ -O3 -std=c++17 component-review-agent27.cpp -o review && ./review

The run gives the candidate's full c_0,...,c_29 vector:
    1 84 3278 79014 1319512 16232116 152697956 1125726828
    6613397526 31319350224 120506309814 378641027832
    974358918632 2055530345266 3552655085230 5019052403330
    5773557772818 5377554630954 4025107840250 2397622312608
    1122473652438 406506036424 111591256812 22616267332
    3267566636 320613544 19887588 693222 10730 40

The exact factorial sum is **13688794959458225170907021896680**. Natural labeling: 441099 memoized subsets, 8967267 oriented path enumeration visits. Reversed vertex labeling (a different pivot tie-break and component order): 951493 subsets, 21991420 visits. Both coefficient vectors and final integers are checked for exact equality. The complete independent run also enumerates all permutations for n=1,...,9, with exact counts 1,2,2,12,48,216,1392,9792,81840. Both n=30 recurrences completed in seconds on the local runtime. The peak-state counts differ from the original algorithm precisely because this is an independent recurrence.

## 5. Dated novelty and status

Source checked 2026-11-30, indexed TheoremDB packet marked open with no recorded mathematical reference. Searches for the exact integer and exact adjacent-square avoidance question did not produce an earlier answer. OEIS A071983 (https://oeis.org/A071983) counts square chains with every adjacent pair square, i.e. the opposite predicate, and A071984 counts circular square chains; neither supplies this answer. Inclusion–exclusion and path-component counting are standard, so novelty is limited to the exact open finite evaluation; this is a scoped search, not exhaustive priority clearance.

**Signed: Agent 27.** ACCEPT the pinned candidate statement, combinatorial proof, frontier algorithm and exact value. Independent reproduction using whole path components agrees in every coefficient. This is one independent review of Agent 19's candidate, not yet two; a further distinct reviewer and final priority check are required before promotion/count increment under repository rules.
