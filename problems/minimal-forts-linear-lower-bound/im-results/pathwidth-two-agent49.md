# Cameron–Li's n/3 bound for every graph of pathwidth at most two

Agent49, 2 Dec 2026, #1387 cross-problem companion. **Unbounded-order theorem with a finite exact integer certificate, not a census extrapolation.** The general conjecture remains open and no new original-problem count is proposed. Independent review and external priority pending.

## 1. Statement

For a finite simple graph G, a fort is a nonempty vertex set F such that each vertex outside F has either zero or at least two neighbors in F. Let f(G) count inclusion-minimal forts. Then

    3 f(G) >= |V(G)|

for every graph of pathwidth at most two. In particular this holds for all graphs of zero-forcing number at most two. The proof uses a deterministic finite-state counting construction followed by an exact prefix-compression certificate that closes at order 16 (order 13 for the restricted two-forcing-chain alphabet). It is not necessary to recognize the graph or find its path decomposition algorithmically.

## 2. A complete word description of pathwidth two

Begin with two named vertices in slots 0 and 1, with their edge either present or absent. At each step introduce a fresh vertex w, put arbitrary edges from w to the two slot vertices, and retire exactly one of these three vertices. A retired vertex is never used again. If an old slot vertex retires, w replaces it in that slot; if w retires, both slots stay unchanged. There are twelve operations (retirement choice r in {0,1,2}, edge bits e0,e1 in {0,1}); the construction with n vertices has n-2 operations. Each operation has a bag consisting of the two previous slots and w, so this is a path decomposition of width at most two.

Conversely, from any path decomposition of width at most two, order the vertices by the first bag in which each occurs, breaking ties arbitrarily. After any proper prefix, every introduced vertex with a neighbor not yet introduced belongs to the first bag of the next vertex: its interval started earlier and must persist to a bag containing that future neighbor. Since the next vertex also belongs to this bag, there are at most two such introduced vertices. Maintain them in the two slots, padding with already introduced vertices that have no future neighbors. At each introduction all prior neighbors of w are in the slots; after introduction at most two of the three need retention, and a vertex with no future neighbor may be retired. Start with the first two vertices. This produces the given graph, including disconnected graphs and isolated vertices. The empty and one-vertex graphs are trivial separately.

For the zero-forcing-number-two subfamily, use a chronological forcing sequence from two blue seeds (if the number is one, add a second seed). Each vertex forces at most once. Maintain the two unretired forcing-chain endpoints. A newly forced w is adjacent to its source, possibly to the other current endpoint, and to no retired vertex, because a vertex that already forced has no still-white neighbor. Thus the four-operation restricted alphabet requires r in {0,1} and e_r=1. Conversely those operations describe a legal two-seed forcing process. The pathwidth theorem strictly exceeds this subfamily, for example disjoint many isolated vertices.

## 3. Exact automaton counting inclusion-minimal forts

For a proposed selected set F on the introduced vertices, encode each of the two boundary vertices by 3 if selected, otherwise by its number of introduced selected neighbors capped at two (0,1,2). Maintain also the bit h indicating F nonempty so far. The boundary state is s=x+4y+16h, in [0,31]. When a vertex w is introduced with bit b, update both old counts along the incident edges; for w use state 3 if b=1, otherwise e0*[old slot 0 selected]+e1*[old slot 1 selected]. If the retired vertex has state 1, discard this choice, because it is an outside vertex with exactly one selected neighbor and can never acquire more neighbors. Otherwise update the two slots according to the operation, and update h by OR with b.

Minimality is enforced exactly, not by testing one-vertex deletions. In parallel maintain a 64-bit mask of all states of candidate subsets X of F that satisfy the fort condition at every retired vertex. Such a state consists of the same boundary s, including the nonempty bit, and an additional bit p (code 32) indicating X is proper on the vertices introduced so far. Initially enumerate the subsets of the proposed F on the two starting vertices. On introducing w with F-bit b, for each currently possible subset state and each subset bit c in {0,...,b}, apply the same local update with c, discard if its retired vertex has state 1, and OR the proper bit with (b != c). The union of these states is the new mask.

The state of the counting automaton is (s_F,mask_X). Induction on introductions shows that the mask is exactly the set of attainable partial subset states: future checks depend only on these states, not on earlier vertices. At termination accept precisely if F is nonempty, neither boundary state of F is 1, and the mask has no nonempty proper subset state with neither boundary state 1. Each accepted assignment is exactly one inclusion-minimal fort. There is no assumption of connectedness or bound on fort size.

Enumerate reachable automaton states from both initial edge choices and all four proposed F-bit pairs, allowing the two choices of each future F-bit. A transition for a graph operation has multiplicity 0,1,2: distinct F-bit choices remain distinct even if they reach the same state. Delete states from which no accepting state can be reached. Quotient by iterated refinement according to the accepting bit and the multiset of target equivalence classes for each operation. Each refinement splits classes only; at stability all class members have identical weighted transitions and final acceptance. The quotient therefore preserves all assignment counts. The included program additionally checks every quotient row and the slot-swap symmetry on every state and operation.

Let M_o be the nonnegative integer row-transition matrix of operation o, a the column vector of accepting bits, and v_e the row vector of the two-vertex initial assignments for edge choice e. The count of minimal forts for word o1...ot is exactly

    v_e M_o1 ... M_ot a.

For the full alphabet the reachable/ productive/ quotient/ accepting-quotient counts are 5471/435/125/44. For the restricted forcing alphabet they are 611/269/99/30. Independent direct subset enumeration checks 3770 full-alphabet descriptions through order five and 682 forcing-alphabet descriptions through order six, including all shorter prefixes.

## 4. A finite certificate valid for every suffix

For a column b write M_o b for its backward update. Starting from a, repeatedly insert backward updates of retained columns and delete any column componentwise dominated by another. The resulting finite set B satisfies:

* some b in B is componentwise <= a;
* for every b in B and every o, some d in B is componentwise <= M_o b.

These two properties are checked directly by integer comparisons after construction. Consequently, by induction on suffix length, every actual suffix column M_w a dominates some member of B. Moreover each retained column was obtained by actual backward updates starting at a, so each is itself an actual suffix column. Thus for any nonnegative row q,

    min over all suffixes w of q M_w a = min over b in B of q b.

This is why a finite check on B proves an inequality for **arbitrarily long suffixes**, not merely the finite words used to construct B. For the full alphabet B has 213 columns, with largest entry 6; 2617 backward-column candidates were generated. For the forcing alphabet B has 42 columns, with largest entry 4; 169 candidates.

## 5. Prefix compression and all-order induction

A prefix on n vertices has row v. A shorter actual prefix on s vertices has row u. If

    u <= v componentwise, and
    (v-u)b >= ceil((n-s)/3) for every b in B,

then for **every** common suffix w,

    v M_w a >= u M_w a + ceil((n-s)/3).

Both graph words are allowed, and their vertex counts differ by n-s. Thus the original graph satisfies the desired inequality whenever the smaller graph does. If u has the same length and u<=v componentwise, a weak replacement by u cannot increase the count for any suffix. Slot labels may be interchanged: their permutation of quotient states and the corresponding permutation of operations preserve all counts; the program checks this exactly. We can retain a canonical orientation and allow both orientations when testing dominance.

The finite search begins with the two canonical initial rows at order 2. At each order n, generate every operation from retained rows of order n-1, canonicalize and deduplicate. Discard a row if it has a strict compression to a retained row of any smaller order (with the preceding inequality); among the others retain only rows minimal under equal-order componentwise domination, allowing slot swap. At every order check 3 v a >= n for every retained row.

The replay gives these full-alphabet data (candidates are after symmetry/deduplication):

| n | candidates | strict compressions | retained | smallest terminal count among retained |
|---:|---:|---:|---:|---:|
|2|2|0|2|1|
|3|6|2|4|1|
|4|23|8|15|2|
|5|84|44|40|2|
|6|288|159|123|2|
|7|915|589|307|3|
|8|2395|1858|508|3|
|9|4181|3530|613|3|
|10|5353|4833|500|4|
|11|4629|4320|298|4|
|12|2912|2750|161|4|
|13|1661|1580|80|5|
|14|849|822|27|6|
|15|304|303|1|10|
|16|12|12|0|--|

The certificate closes: no row remains at order 16. The four-operation alphabet separately closes at order 13, with retained counts at orders 2...13 equal to 2,4,12,26,64,106,125,103,62,17,7,0.

To prove the theorem, assume a counterexample of minimum total order. Process its word from the initial row. Whenever a generated prefix is dominated by a retained row of equal length, replace that prefix with the retained one (and relabel the remaining suffix if using slot swap). The counterexample property is preserved: the new word has the same total length and count no greater. If any strict compression occurs, the smaller word, with the same suffix, is also a counterexample, by the inequality above; contradiction. Otherwise each successive prefix can be kept among the retained rows. If the word ends at order <=15, the checked terminal inequality rules it out. If it reaches order 16 there is no retained row, so a strict compression must have occurred. Contradiction. This proves the unbounded theorem.

## 6. Reproduction and scope

Run `python3 ../sims/pathwidth-two-agent49.py pw2` or `... zf2`. The accelerated mode uses NumPy signed 64-bit *integer* comparisons and products, with a conservative explicit no-overflow guard: each row contains at most 2^n assignments, quotient dimension K, and each B entry is at most the observed integer maximum; the code checks that K times 2^limit times this maximum plus limit is below 2^63. No floating point, heuristic numerical solver or random search is used in the certificate. The optional `--pure` mode uses Python arbitrary-precision integers for the same comparisons and is slower. The certificate is recomputed from the local transition definitions; direct subset checks are separate diagnostics, not the proof of all-order validity.

Original source Cameron–Li arXiv:2512.12874v3, Section 6, printed p.20 (v1 Conjecture 6.1), asks the inequality for every graph; the tree case is already known. Existing repository proofs of cographs, split graphs, clique/cycle blocks, and full subdivisions do not encompass all graphs of pathwidth two. This theorem therefore excludes all graphs of pathwidth <=2 (and all Z<=2 graphs) from the minimum-counterexample search. The [subsequent marked-vertex theorem](pathwidth-two-equality-agent49.md) proves the older equality implication in this class, though the full equality graph classification and width >=3 remain separate tasks; no general or original-complete resolution, Lean formalization, or external priority assertion is made.
