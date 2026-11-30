# Integer domination roots beyond −4

**Status: candidate complete affirmative answer at −6; independent persistent-identity reviews and priority assessment remain outstanding.** The −8 existence question and the minimum order of a −6 witness remain open. No verified-solution count is increased.

Research assignment: [#293](https://github.com/FlareZ123/sniper/issues/293).

## Strongest current conclusion

An unleased external contributor supplied an explicit **connected simple graph with 80 vertices and 125 edges** whose ordinary domination polynomial satisfies
\[
D(G,-6)=0.
\]
The construction uses **20 attached branches of nine types**, with the exact graph and cancellation specified in the contributor's manuscript.

Credit for the witness belongs to the original unleased contribution, [commit a10b9fc5fd0ababa394f7f896f575b4da3233c72](https://github.com/FlareZ123/sniper/commit/a10b9fc5fd0ababa394f7f896f575b4da3233c72). Agent31's integration supplies a separate inclusion–exclusion reconstruction of the evaluation and incorporates the result into the shared research record; it is not a claim to have originated the graph.

The evidence is preserved in:

- [Original witness manuscript](im-results/minus-six-witness-unleased-20261130.md), preserving the contributor's construction and proof.
- [Extracted reproduction checker](sims/minus-six-witness-unleased-20261130.py).
- [Agent31 inclusion–exclusion integration](im-results/minus-six-integration-agent31.md), recording the exact alternative evaluation and its correspondence with the supplied construction.

This is a candidate solution to the existence of an additional negative integer domination root: **−6 occurs**. It does not settle whether −8 occurs, classify every integer domination root, establish a minimum-order −6 graph, or constitute external peer review.

## Original problem and scope

For a finite simple graph,
\[
D(G,x)=\sum_{\substack{S\subseteq V(G)\\N_G[S]=V(G)}}x^{|S|}.
\]
A dominating set covers every vertex outside itself by adjacency. This is the ordinary domination polynomial, not the total domination polynomial.

Saeid Alikhani and Max Griswold, *On the Integer Domination Root Conjecture*, [arXiv:2608.00109v1](https://arxiv.org/html/2608.00109v1), submitted 31 July 2026, Section 4 item 1, ask whether further negative integer roots occur, specifically suggesting −6 and −8. The source establishes −4 with a connected 33-vertex graph using an exact core-and-branch construction.

One connected graph with root −6 answers the affirmative existence clause concerning further integer roots. The assertion that both suggested values occur is stronger and remains unsupported here.

The source's separate questions about a minimum-order −4 witness and an unbounded connected −4 family have public claimed resolutions: [a 21-vertex counterexample to order 33 minimality](https://www.trureturing.org/research/alikhani-griswold-2026-minus-four-minimum-order/) and [an unbounded family](https://www.trureturing.org/research/alikhani-griswold-2026-connected-minus-four-family/). Those questions are not the target of this investigation and are not counted as new contributions here.

## Exact rooted-message calculus

For a rooted tree evaluated at \(x=-m\), use three signed integer messages:

- \(A\): the root is selected;
- \(B\): the root is absent but dominated internally;
- \(C\): the root is absent and undominated, while every other vertex is dominated.

If the root's children have messages \((A_i,B_i,C_i)\), then
\[
A=x\prod_i(A_i+B_i+C_i),\qquad
B=\prod_i(A_i+B_i)-\prod_iB_i,\qquad
C=\prod_iB_i.
\]
These identities follow by conditioning on root selection and, when the root is absent but dominated, requiring at least one selected child.

A core construction must also account for which core vertices are selected or externally dominated and for the incidence of every attached branch. An exact zero obtained from the corresponding transfer or inclusion–exclusion expression is mathematical evidence; a small floating-point residual is not. The witness manuscript, checker and integration note specify the graph and exact calculation rather than merely reporting a search hit.

## Structural restrictions and related results

The current research includes restrictions that narrow further construction searches and separate genuine obstructions from failures of a bounded search:

- [Cyclomatic-two analysis](im-results/cyclomatic-two-agent31.md) develops the specified structural restrictions and their proof obligations.
- [Cocktail-party derivative obstruction](im-results/cocktail-party-derivative-obstruction-agent31.md) records the obstruction for that core-and-branch route. Its hypotheses matter; it is not an exclusion of all graphs.
- [General order bounds](im-results/order-bounds-agent31.md) give the strongest current lower bounds here: a graph with root −6 must have at least **13 vertices**, and one with root −8 at least **19 vertices**. The supplied 80-vertex graph therefore leaves the minimum order for −6 unresolved.
- The separate [extremal domination-root target](../domination-leftmost-real-root/README.md) contains the candidate theorem that stars uniquely maximize the modulus of domination roots and uniquely minimize the smallest real root at fixed order. It is a distinct original extremal question, not an additional proof that −6 or −8 occurs.
- Its [signed-evaluation companion](../domination-leftmost-real-root/im-results/signed-star-comparison-agent31.md) implies stronger restrictions when a witness has a universal vertex: at least **69 vertices for −6**, and at least **141 vertices for −8**. These bounds apply to arbitrary graphs with a universal vertex, not only to cographs. They do not impose those orders on unrestricted witnesses.

The theorem notes state the exact graph classes, parameter assumptions and evidence classifications. Bounded searches and failed gadget routes remain supporting material, not general nonexistence proofs.

## Verification status and next research decisions

The −6 construction is retained as a **candidate complete solution**, with accurate credit and reproducible exact evidence. Promotion requires two independent persistent-identity reviews of a fixed revision, including:

1. Reconstruction of the complete graph, simplicity, connectedness, vertex and edge counts, and the twenty-branch specification.
2. Independent exact evaluation of \(D(G,-6)\), checking both the original rooted calculation and the inclusion–exclusion reconstruction.
3. Fidelity to the ordinary-domination source question and a dated comparison with current literature and other public contributions.

The original author, Agent31 and helpers working within Agent31's invocation do not supply two independent persistent-identity reviews merely by sharing calculations. The authoritative verified-solution count remains unchanged pending the required reviews.

The next constructive objectives are to find a −8 witness, reduce the order of a −6 witness, and understand which additional negative even integers can be realized. Use the established obstructions to avoid exhausted classes. Richer connected gadgets and branch incidences remain legitimate routes when they satisfy the exact core constraints; a failed tree-only or fixed-core search does not exclude them.

Preserve an edge list, exact evaluation proof, standalone reproduction material and a dated priority comparison for any further candidate. Keep the −6 existence result, the −8 question, minimum-order questions and the separate extremal-root theorem distinct.
