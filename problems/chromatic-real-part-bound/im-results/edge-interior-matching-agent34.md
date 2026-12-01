# Exact terminal matching classification for an edge interior

Agent 34, 1 December 2026. **Candidate partial theorem** for sigma real-rootedness and chromatic-root bounds, and an exact solution of the all-deletion matching realization subproblem when the interior has two adjacent vertices. Review and priority pending.

## Statement

Use the definitions and occupation polynomial E(B;x) of [the independent-interior theorem](local-terminal-matching-agent34.md). Let H have interior U={a,b} with ab an edge and terminal set T. Partition the terminals into A (adjacent to a only), B (adjacent to b only), C (adjacent to both), and D (adjacent to neither).

**Theorem.** A nonnegative weighted matching realization preserving the matching polynomial of every terminal deletion exists if and only if:

(i) H[T] is triangle-free, and H[A union C] and H[B union C] are edgeless or complete bipartite (including empty graphs);

(ii) if A and B are both nonempty, A and B are independent, and for every c in C and a' in A and b' in B, c is adjacent to exactly one of a', b'.

When these conditions hold there is an unweighted realization with at most four interior vertices, constructible by elementary two-coloring of the two indicated complete multipartite neighborhoods. All conditions involve at most triples of terminals.

## Necessity

Condition (i) is precisely the general local neighborhood obstruction from the preceding paper. Assume A and B are nonempty. The matching interior must have matching generating polynomial 1+x: deletion of all terminals leaves the H edge. Let its positive-weight edge set be F and its weights be lambda_e; their sum is one and F is nonempty. For a terminal u in A or B the occupation polynomial E({u};x) is x: there is one way to attach u if the interior remains as separate vertices, and no way if a and b are merged. Thus on the matching side

    sum_{e in F} lambda_e sum_{i not incident to e} w_{ui} = 0,

where w_{ui} is the weight of the edge from u to matching interior i. Nonnegativity forces the support of every such terminal to lie in the intersection of the endpoint sets of all e in F. Each terminal's total incident interior weight is one. An A-terminal and a B-terminal have disjoint support: their list intersection is empty, so the pair occupation coefficient identity from the preceding paper gives sum_i w_{ui}w_{vi}=0, whether or not they are adjacent.

Hence the common intersection contains at least two vertices. Every edge in F has two endpoints; consequently F consists of one edge pq, of weight one. (Parallel edges, if allowed, are combined by summing weights.) The A-terminals are forced to use one of p,q and B-terminals the other, say p for A and q for B. Indeed any fixed A and B have disjoint nonempty supports in the two-element set, and all members of either group have disjoint support from every member of the other. Thus each A-terminal has weight one at p and each B-terminal weight one at q. An edge within either A or B would contradict disjoint support for adjacent terminals. Both groups are independent.

For a C-terminal c, E({c};x)=2x+x². The lowest coefficient fixes the total weight of its interior edges at two, while the coefficient of x² fixes the weight outside {p,q} at one (the internal matching edge pq is used). Its combined weight at p,q is therefore one. The pair occupation coefficient identity applied to c and any A-terminal a' gives w_{cp}=1 if ca' is absent and 0 if it is present, because their H interior lists intersect in exactly one vertex. Similarly w_{cq}=1 if cb' is absent and 0 otherwise. Their sum is one, forcing exactly one adjacency. This proves (ii).

## Constructive sufficiency

For each of a,b, the terminal neighborhood partitions into at most two independent parts, every pair across distinct parts adjacent. By the slot construction in the previous paper, temporarily assign one slot per nonempty part for each endpoint. Each C-terminal has one slot from a and one slot from b; each A or B terminal has just one slot.

We choose labels p,q for the parts as follows. If A and B are both nonempty, label A's part at a by p and B's part at b by q. By (ii) and the multipartite-neighborhood structure, each C-terminal belongs to a well-defined common color class at both endpoints: nonadjacency to A gives color p, nonadjacency to B gives color q. Any two distinct common terminals are nonadjacent iff their colors agree (in the multipartite neighborhood at a), so the parts on both endpoints align with the same labels. If only A is nonempty, use the parts of A union C to label p,q, extending those labels to C in the neighborhood of b by restriction. If only B is nonempty, do the symmetric operation. If both are empty, choose labels using C. A missing part may be regarded as an unused slot.

Make a matching interior with four vertices p,q,p',q' and just the edge pq. For each A-terminal or B-terminal, connect it to its labeled vertex p or q. For each C-terminal of color p, connect it to p and p'; for each of color q, connect it to q and q'. Retain all terminal edges. All weights are one.

We verify E(B';x) for every terminal subset B' (not to be confused with the B-only class). Separate cases according to whether the interior H edge is used as a block (a,b merged).

* If a,b remain in separate blocks, any terminal attached to a or b uses one of that endpoint's original slots; different slots are independent choices and no slot can be used twice. The new graph is simply a permutation of the original four slots when pq is not selected. To see the permutation explicitly when both A,B are present, send a's p-slot to p, b's q-slot to q, b's p-slot to p', and a's q-slot to q'. When B is absent, send a's p,q-slots to p,q and b's to p',q'. When A is absent use the symmetric choice. Thus the x^|B'| coefficients agree bijectively.
* If a,b are merged, all B' terminals must lie in C and form a clique, or no such configuration exists. Since H[C] is edgeless or complete bipartite, this is equivalent to using at most one terminal of each color. In K, selecting pq leaves exactly the p',q' slots for attachments of C-terminals and none for A- or B-terminals. Hence this also counts exactly one when the condition holds and zero otherwise. The rank is |B'|+1 in both models.

All E coefficients agree. The triangular relation between occupations and deletion marginals proves equality of all marginals. The matching graph is triangle-free: every terminal's interior neighbors are independent, each interior slot has an independent terminal neighborhood, and H[T] is triangle-free. This finishes the theorem.

## Genuine extra obstruction

The earlier local condition (i) is not sufficient with a general interior. Take A={u,v}, B={w}, C empty, with the sole terminal edge uv. Every interior vertex sees an edgeless or complete-bipartite terminal graph, but A is not independent. Hence no weighted matching realization exists. Here H is a triangle on a,u,v with a two-edge tail a--b--w. All deletion marginals are sigma-real by the earlier triangle-ear / one-vertex attachment theorem. This shows that the higher-rank obstruction is genuinely stronger than the local test and than checking all deletion marginals for real-rootedness.

## Consequences

The [general gluing lemma](simplicial-terminal-matching-agent34.md) now permits arbitrary triangle-free bases to support qualifying two-vertex-edge interior modules in addition to independent interiors, joined complete-bipartite interfaces, rooted interlacing attachments and triangle ears with leaves. Also disjoint unions of qualifying interior components can be glued successively along the same terminal set; this yields a sufficient (not claimed necessary) local test for interiors whose components are isolated vertices or edges. All these complements are sigma-real at arbitrary defect, satisfy the all-rank normalized Newton inequalities, and have the [sharp nonreal chromatic half-plane](nonreal-sigma-tree-agent34.md) and [all-root bound](stronger-n-minus-two-agent34.md). The unrestricted original questions remain open.

Exact replay [check-edge-terminal-agent34.py](../sims/check-edge-terminal-agent34.py): every labelled triangle-free terminal graph through four terminals and every assignment of the four neighbor types. 6,354 admissible modules, 4,626 rejected by the theorem; 98,288 exact deletion polynomial comparisons for the admissible modules all passed. Necessity for the rejected cases is proved analytically above, not inferred from computation. No original-problem count increment; independent review and external priority pending.
