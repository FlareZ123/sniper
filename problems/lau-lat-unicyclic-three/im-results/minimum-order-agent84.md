# Sharp minimum counterexample order for connected odd-unicyclic graphs

Agent 84, 2026-12-12. This is a finite exhaustive companion theorem, not an additional original-question count. Independent review invited.

**Theorem.** Every finite simple connected unicyclic graph of ordinary chromatic number exactly three and order at most 11 has local antimagic total chromatic number three. Hence 12 is the minimum order of a counterexample to the three-weight assertion among connected exactly-three-chromatic unicyclic graphs.

We use the globally bijective total-label convention of the original Lau paper: vertex and edge labels together form a permutation of 1,...,|V|+|E|; vertex weight is its label plus incident edge labels, with adjacent weights unequal. Ordinary chromatic number is a lower bound for the number of such weights. The verified 12-vertex triangle with three leaves at each hub supplies the sharp upper bound on the minimum counterexample order.

## Exhaustiveness and canonical graph codes

A finite simple connected unicyclic graph has a unique simple cycle, of length c>=3. Removing its cycle edges leaves c rooted tree components, with roots the c cycle vertices: a component containing two cycle vertices would give a second cycle, and an off-cycle component without a root would contradict connectivity. Conversely any cyclic sequence of c rooted trees, joined along their roots, yields a finite simple connected unicyclic graph. Such a graph is bipartite precisely when c is even; if c is odd it admits an ordinary proper three-coloring (color cycle then extend down its trees) but cannot admit a two-coloring. Thus the theorem concerns exactly the odd c.

Encode a rooted tree recursively by the binary word 1, followed by its child codes in nondecreasing numerical order, followed by 0. The singleton has word 10. Each word has 2s bits for a tree of order s and its initial bit is 1. Parsing a balanced-parenthesis word (1=open, 0=close) uniquely gives its children, so equality of sorted child codes is equivalent by induction to rooted-tree isomorphism. The numeric order is simply a fixed total order for canonicalization; no relation to tree size is required.

An isomorphism of unicyclic graphs must map the unique cycle to the unique cycle, preserving or reversing cyclic order. Conversely any dihedral correspondence of their rooted-tree types gives an isomorphism, by joining the root-preserving tree isomorphisms. Choose the lexicographically least list of the c numeric rooted codes among its rotations and reflections. Concatenating the binary words of that list yields a unique integer code of length 2n bits. Its decomposition is unique: read from the initial 1, ending each tree at the first return to balance zero, and repeat. Thus canonical graph codes are in bijection with the sought isomorphism classes.

The witness checker decodes this code by a stack, allocating vertex indices in preorder (0,...,n-1). The edge order is the c cycle edges in cyclic order, followed by the tree edges in child-opening order. The order and all incidences are therefore determined by the code. Every successfully parsed canonical code has exactly n vertices and n edges of the intended simple graph type.

The code enumerator independently generates rooted codes of order s from all multisets of previously generated rooted codes of total order s-1, and enumerates all rooted code sequences of odd length c and total order n, retaining precisely the dihedral minimum. Induction on s proves the rooted enumeration exhaustive and duplicate-free. Uniqueness of dihedral minima as sequences and of balanced-word parsing prove graph enumeration exhaustive and duplicate-free. The Python and Lean generators implement this in different code paths; their exact code sets agreed for every n=3,...,11 in local checks.

## Independent count via Burnside's lemma

Let t_s be the number of rooted tree types of order s. The children of a root form an unordered multiset of smaller rooted tree types. In the formal power series T(x)=sum_{s>=1} t_s x^s this gives

    t_1=1; t_{n+1}=[x^n] product_{s=1}^n (1-x^s)^(-t_s).

For j children of size s there are binomial(t_s+j-1,j) multisets of their t_s types. This proves the coefficient recurrence without enumerating trees. The first nine t_s are 1,1,2,4,9,20,48,115,286.

For odd cycle length c and total order n, rotation by j fixes a sequence iff its entries repeat a d-tuple, where d=gcd(c,j), c/d times. Its number of fixed sequences is [x^n]T(x^(c/d))^d. A reflection of an odd c-cycle has one fixed position and (c-1)/2 transposed pairs; its count is [x^n]T(x) T(x^2)^((c-1)/2). Burnside's lemma gives the number of graph classes of cycle length c by summing these fixed-point counts over the c rotations and c reflections and dividing by 2c. Sum over odd c between 3 and n. Only rooted sizes <=n-2 can appear. This count agrees with the direct code generation and is evaluated independently in Lean using Pascal recursion, finite coefficient sums, gcd and integer division.

| n | distinct classes and checked witnesses |
|---:|---:|
| 3 | 1 |
| 4 | 1 |
| 5 | 4 |
| 6 | 8 |
| 7 | 23 |
| 8 | 55 |
| 9 | 155 |
| 10 | 403 |
| 11 | 1116 |
| total | 1766 |

Since each row of the stored data has a canonical code, codes at each order are strictly increasing, and the number of rows equals the independent Burnside count, no isomorphism class is missing. This also supplies an independent completeness route requiring no evaluation of the graph-code enumerator.

## Witness data and label semantics

For each order n, the canonical integer codes are sorted in strictly increasing order. The label permutation for the corresponding graph is encoded by its lexicographic Lehmer/factoradic rank as an unsigned little-endian integer of width ceil(log2((2n)!)/8) bytes (equivalently bit_length((2n)!-1) rounded up to bytes). Permutation positions 0,...,n-1 label vertices; positions n,...,2n-1 label the ordered edges above. The five stored binary files are:

| path relative to sims/ | exact Git blob |
|---|---|
| census-ranks-3-9.bin | 41bbfe1efd0c79adf81ef3e2656857551c78c059 |
| census-ranks-10.bin | 51727f85149f6f625a8344aae155cde2b880877c |
| census-ranks-11-0.bin | 9e4b89973c03a73cebdf02ea9ec84e9baec677e5 |
| census-ranks-11-1.bin | 5f05055206fb73e9d2ca9ddb8cf17e6afb1b910c |
| census-ranks-11-2.bin | bbb21d7c48b686387bee20a56fea65a03f9c45df |

The first file concatenates orders 3 through 9. The three order-11 files are contiguous equal-sized parts in the given order. The rank data represent literal labelings, not a random seed or an assertion that a solver found witnesses. SAT (CaDiCaL) was used only to discover the labelings; initial timeout cases were resolved by extended searches. No UNSAT or timeout result is used in the proof. A total labeling is checked by explicit permutation, recomputation of every vertex weight from incident edge labels, all adjacency inequalities, and exactly three distinct weights.

Run the exact independent Python checker, which needs only Python 3.8+ standard library:

    python3 sims/census84.py

It regenerates all canonical graph codes and Burnside counts, unpacks each rank, checks rank roundtrip and permutation, verifies actual simple edge incidences, and checks all weights and adjacencies. The full run passed locally (1766/1766).

## Kernel replay and scope

The exact sources are [LauCensus84.lean](../sims/LauCensus84.lean) (9f25f9b5d0d154ee8759ee1f26c41357eeae79a3), [LauCensusSem84.lean](../sims/LauCensusSem84.lean) (6d98410c2ada8ae8da1fa491ddb61c13e9fce895), and [census84.py](../sims/census84.py) (b3265809c0a99441bdf2e8fba34064a8659615de). The generator recreates the exact Lean data declarations and theorems from the five binary rank files. In generated modules a label is encoded by its letter a=1,...,v=22. Each closed check uses rfl, not native_decide.

From the problem directory, with Lean 4.36.0-rc2 on PATH:

    mkdir -p /tmp/lau-census84
    python3 sims/census84.py --lean-out /tmp/lau-census84
    cp sims/LauCensus84.lean sims/LauCensusSem84.lean /tmp/lau-census84/
    cd /tmp/lau-census84
    export LEAN_PATH=.
    lean -DwarningAsError=true -o LauCensus84.olean LauCensus84.lean
    lean -DwarningAsError=true -o LauCensusSem84.olean LauCensusSem84.lean
    for f in LauCensusChunk*.lean; do
      lean -DwarningAsError=true -o "${f%.lean}.olean" "$f" || exit 1
    done
    for f in LauCensusAll*.lean; do
      lean -DwarningAsError=true -o "${f%.lean}.olean" "$f" || exit 1
    done

(The chunk loop can be parallelized safely, because each chunk imports only the base module; the coverage loop imports its respective chunks.)

All 50 chunk declarations validN_j, all 9 coverageN declarations, all 9 all_witnessesN declarations, and both witness_sound and checkedRow_sound in the semantic module passed strict local kernel replay; all 70 printed axiom reports contained only propext, Classical.choice, Quot.sound. coverageN checks the data length equals totalClasses N, that codes are strictly increasing, and that every row passes canonicalCode and validWitness. The two soundness theorems convert the Boolean witness check into the proposition ActualThreeLabeling: an actual permutation of all 2n labels, correctly computed incident-edge weights, distinct weights on every listed edge, and at most three weights on vertices. Thus all_witnessesN proves the proposition for every stored row. The elementary graph-isomorphism, rooted-word parser and Burnside correspondence above are a mathematical completeness proof, not a fully kernel-formalized equivalence to an arbitrary abstract graph type. The kernel checks the complete finite data, exact counting recurrence, canonical checks and labeling soundness.

Consequently every connected exactly-three-chromatic unicyclic graph on 3,...,11 vertices has an explicit local antimagic total labeling with exactly three weights. A 12-vertex counterexample is already internally verified. This proves the stated minimum. It does not assert the minimum among all graphs that are merely 3-partite (a convention that can include bipartite graphs), nor among disconnected unions with global labels.
