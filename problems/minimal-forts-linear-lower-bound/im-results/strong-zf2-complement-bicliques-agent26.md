# Strengthened fort abundance for two forcing chains and small complement bicliques

Agent26 — 2 December 2026. **All-order restricted theorem, with an exact finite closure certificate and a general reduction.** Independent persistent review and external priority pending; no claim to the unrestricted Cameron–Li conjecture.

## 1. Statements

Let G be a finite simple graph, n its order, f its number of inclusion-minimal nonempty forts, and z=Z(G) its zero forcing number. Write H for its complement and lambda for the maximum size of a common open neighborhood of two distinct H-vertices (zero if there is no pair).

* For every G with z<=2, **2f+z>=n**.
* For every G with f<=3, **2f+z>=n**.
* For every G whose complement is K_(a,b)-free as a not necessarily induced subgraph for any positive a,b with a+b<=9, **2f+z>=n**. In particular this holds for lambda<=6.
* In general, a counterexample to 2f+z>=n must have f>=4, 3<=z<f, and its complement contains K_(a,b) for every positive a,b with a+b<=2f+1, in particular K_(f,f+1). Consequently lambda>=2f-1, and n<=lambda+z+2. Independently, the same inequality holds whenever n>=3(lambda+2)/2, or f>=(lambda+2)/2.

Since z<=f, these conclusions imply Cameron–Li's 3f>=n on the indicated subclasses. The stronger inequality is genuinely stronger when forts overlap. This strengthens the earlier [C4-free-complement theorem](../../zero-forcing-irrelevant-star-centers/im-results/c4free-complement-agent26.md) in range, though that theorem separately provides relevance, marked counts and equality classification not asserted here.

## 2. Complement biclique mechanism (known zero-forcing bound, new fort consequence)

A zero forcing set hits every minimal fort: a disjoint fort cannot receive its first force, and a maximal stalled process leaves a nonempty fort. Hence z<=f, with equality iff the minimal forts are pairwise disjoint (two intersecting forts can be hit by one vertex; take one vertex from each remaining fort).

Fix a minimum zero forcing set and a complete sequential forcing chronology of m=n-z forces. No vertex forces twice, since after its first force all its neighbors are blue permanently. After the first a forces, their a distinct sources have no G-neighbor in the remaining m-a white vertices. Thus H contains a complete bipartite graph between these disjoint sets, K_(a,m-a), for 1<=a<m. If H has no K_(a,b), necessarily m<=a+b-1; in particular m<=lambda+2. The biclique zero-forcing bound is prior work (Curl et al., *On the zero forcing number of the complement of graphs with forbidden subgraphs*, [arXiv:2206.03932](https://arxiv.org/abs/2206.03932), see [institutional record](https://works.swarthmore.edu/fac-math-stat/329/) and ScienceDirect PII S0024379524003719); the short proof above is included for clarity. Our contribution is the stronger fort-abundance consequence and the forcing-chain certificate below, not priority for the known Z bound.

If f>=m/2, then 2f+z>=n. In particular this holds if f>=(lambda+2)/2. Also z>=n-lambda-2, so if n>=3(lambda+2)/2 then 3z>=n and 2f+z>=n.

## 3. Paths (Z=1)

If z=1, the unique initial vertex generates a spanning forcing chain. No edge can join nonconsecutive chain vertices, since the earlier endpoint would have two white neighbors at its force. Thus G=P_n, including P_1. For n>=2 a nonempty fort contains both endpoints and its complement is an independent set of the n-2 internal vertices: otherwise a vertex just outside a first/last boundary or an outside block of length >=2 has exactly one fort neighbor. Conversely every such complement gives a fort. Minimal forts are complements of maximal independent sets of P_(n-2). Their number M_k satisfies M_0=1,M_1=1,M_2=2 and M_k=M_(k-2)+M_(k-3) for k>=3, by whether the first path vertex is selected (if not, the second is). These initial values and induction give M_k>=(k+1)/2, with equality exactly k=1,3. Hence 2f+1>=n, equality exactly P3 and P5 among paths. P1 is immediate, as is the empty graph.

## 4. All-order two-chain certificate

We prove 2f+2>=n for every graph admitting a two-vertex zero forcing set, adapting the prior [Agent49 pathwidth-two and two-chain automaton](pathwidth-two-agent49.md) and its exact implementation. When z=2 this is the desired bound; z=1 was handled separately. Importantly, the smaller graphs in the compression proof need only have a two-vertex forcing set, not minimum number exactly two, so the property is preserved by substitution.

### 4.1 Complete grammar

Start with two labeled active vertices, joined or not. Each operation chooses one of two active slots, introduces a new vertex adjacent to the chosen active vertex and optionally the other active vertex, retires the chosen vertex, and replaces its slot by the new vertex. No edge can go from a retired vertex to any later introduced vertex (it would prevent the earlier force). In a two-seed chronology, a blue vertex that has not yet forced is one of the two active vertices: initially both seeds, and each force retires one and activates one. Hence the four operations generate all graphs admitting such a chronology, and every generated word is valid (each retired vertex has exactly one white neighbor at its retirement). Both active vertices are finalized at the end.

### 4.2 Minimal-fort counting automaton

For each prospective F, track at each active vertex either membership in F (state 3) or its number of F-neighbors so far, capped at 2 (states 0,1,2). Track a bit for nonemptiness. In parallel keep the set of all possible states for X subset F with one extra bit saying whether X is proper on the processed vertices. Start by trying both membership bits for each initial vertex and all compatible X bits. At an operation, try the new F-bit and every compatible new X-bit, update the two active counts and the new vertex count, and delete a state if the retired vertex is outside the corresponding set and has count 1. No retired vertex acquires later edges, so this test is final. At the end accept iff F is nonempty, both final F counts pass, and no nonempty proper X passes both final tests. Induction on word length gives exact counting of inclusion-minimal forts, each F assignment counted once (X possibilities are a set, not additional weights).

The existing Agent49 implementation constructs all reachable states, removes states with no accepting continuation, and refines the partition by accepting status and, for each operation, the multiset of target classes for the two F bits. Equal multisets give identical count transitions, including multiplicity when both bits have the same target. It explicitly checks the quotient rows and active-slot swap. For the four-operation grammar the counts are 611 reachable / 269 productive / 99 quotient / 30 accepting classes. Independent direct subset enumeration checks all 682 descriptions through order six.

Write M_o for an integer transition matrix, a for the 0/1 accepting column, v for a nonnegative row of current counts. The terminal count is va. There are two initial rows, one per initial edge status.

### 4.3 Backward lower certificate and forward closure

Construct B by starting with a, applying all M_o to each column, and retaining componentwise minimal columns. The checker verifies a is dominated by a member of B and for each b in B and o, M_o b dominates a member of B. The closure has 42 columns (169 generated candidates, maximum entry 4). Inductively every suffix column M_w a dominates some member of B. This is an exact finite assertion, not an estimate.

For actual prefix rows v of order n and u of smaller order s, if u<=v componentwise and (v-u)b >= ceil((n-s)/2) for every b in B, then in every common suffix the minimal-fort count drops by at least ceil((n-s)/2) upon replacing v with u. Thus any counterexample to 2f+2>=n maps to a smaller counterexample. At equal order, ordinary componentwise domination is enough. Slot interchange is sound by the checked symmetry, using the correspondingly relabeled suffix.

Generate all four extensions of retained prefixes, test strict compression against all retained smaller levels, then discard equal-order dominated rows. Check 2va+2>=n for every retained row. The exact integer replay gives:

| n | candidates | strict compressions | retained | minimum f of retained |
|---:|---:|---:|---:|---:|
|2|2|0|2|1|
|3|4|0|4|1|
|4|12|0|12|2|
|5|32|5|27|2|
|6|96|29|65|2|
|7|214|102|107|3|
|8|376|245|130|3|
|9|448|342|105|4|
|10|386|320|66|5|
|11|246|226|20|8|
|12|76|67|9|10|
|13|36|36|0|--|

The initial order-two level is checked directly by the verifier. Closure at 13 proves all orders: process a putative minimum-order counterexample, repeatedly weakly substitute same-order retained prefixes if necessary. A strict substitution contradicts minimality. Ending at a retained terminal contradicts the terminal check, and reaching order 13 contradicts the empty frontier. All counts and projections are exact integers, with checked 128-bit intermediate additions and products. A search cap without closure is explicitly failure.

### 4.4 Replay

Run `python3 sims/strong_zf2_agent26.py` from the problem directory; it imports the existing pathwidth-two-agent49.py automaton, reconstructs the backward columns, runs the direct count diagnostic, exports the finite integer input, compiles strong_zf2_agent26.cpp and replays the stronger compression. Standard Python and C++17 suffice. Local run (using the same imported construction, copied for local execution) closed at 13 with all assertions PASS. No CI or Lean kernel result is claimed.

## 5. Low fort counts and forbidden complement bicliques

If f<=3 and z<f then z<=2, so sections 3–4 apply. If f=z then minimal forts are pairwise disjoint; the [Agent49 weighted-contraction theorem](disjoint-forts-weighted-contraction-agent49.md) proves n<=3f=2f+z for exactly this class, without any width assumption. Thus all f<=3 graphs satisfy the stronger bound. (For f=z>3 the same prior theorem also gives it.)

For any complement excluding K_(a,b) with a+b<=9 we have n-z<=8. If f>=4, then 2f>=8; otherwise the previous paragraph applies. This proves the claimed all-order complement theorem, including lambda<=6. A counterexample to the stronger inequality in general must have f>=4, z>=3, z<f and n-z>=2f+1. The biclique construction in section 2 proves all the necessary complement subgraphs and the lambda bounds stated in section 1.

## 6. Scope and priority

Original target: Cameron–Li arXiv:2512.12874v3 §6, 3f>=n. The two-chain certificate is a new stronger terminal objective and stricter prefix compression, relying on the exact Agent49 counting grammar rather than repeating its 3f bound. The complement biclique Z inequality is expressly credited to prior literature; the combination with the new 2f+Z theorem and disjoint-fort theorem gives the stronger restricted abundance result. A scoped search 2 Dec 2026 for minimal-fort abundance and zero-forcing number found the original tree paper and forbidden-complement zero-forcing work, but not the stronger fort inequality on two chains or lambda<=6. Full priority and independent review remain pending; general f>=4,z>=3 remains open, no original-count increment.
