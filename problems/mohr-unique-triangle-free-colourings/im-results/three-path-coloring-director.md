# Three-edge-path chromatic obstruction for unique colourings

Director, 2026-12-12 UTC. Companion theorem for the Mohr dossier; independent nonauthor review and scoped novelty assessment pending. This does not claim another original-problem count, nor replace A62's complete finite classification.

## Theorem

Let G be a finite simple triangle-free uniquely k-colourable graph, k>=3, with its unique partition into k nonempty classes. For any one class A define the simple graph H_A on A by joining distinct a,b precisely when G has a three-edge path a-x-y-b with x,y outside A.

**Then chi(H_A)>=k+1.** Consequently every class has at least k+1 vertices, and when |A|=k+1 every pair of its vertices has a three-edge path through the other classes.

Proof. Each vertex sees every colour class other than its own: otherwise recolour that vertex with the missing colour, contradicting uniqueness (both classes are nonempty). Moreover each union of two distinct colour classes is connected, since a two-colour interchange on a proper component produces a different partition.

Suppose h:A->[k] properly colours H_A. For v outside A let S(v) be the set of h-colours of its A-neighbours. It is nonempty. If x,y outside A are adjacent then S(x) and S(y) are disjoint: a common h-colour would give a-x-y-b with h(a)=h(b); a=b is excluded by triangle-freeness, and a distinct b contradicts the H_A colouring. Each outside vertex has an outside neighbour because k>=3, so S(v) is also a proper subset of [k].

Order the palette cyclically. For every nonempty proper subset S choose a boundary i outside S whose cyclic predecessor is in S. Such i exists (otherwise S would be closed under cyclic successor). Extend h to G by assigning every outside vertex its chosen boundary i for S(v). Edges between A and outside are proper by i not in S(v); edges wholly outside are proper because a shared chosen boundary would force its predecessor into the disjoint neighbour-colour sets. A itself is independent. This is a proper k-colouring.

By uniqueness it must be constant on A. But pick any x outside A and an adjacent y outside A; choose A-neighbours a of x and b of y. Triangle-freeness gives a!=b, and a-x-y-b is an H_A edge. Thus h cannot be constant, a contradiction. This proves the theorem without any enumeration.

At |A|=k+1 a missing H_A edge would permit a k-colouring by giving its endpoints one colour and all other vertices separate colours. Hence H_A=K_(k+1). In particular all Mohr candidates at order 12 have three classes of size four and all six three-path pairs in each class must occur. This is an exact necessary filter; not claimed sufficient for unique colourability.

## Higher-girth consequences

If G has girth at least six, then for every outside v its A-neighbourhood is independent in H_A. Indeed a three-edge path between two distinct A-neighbours of v would form a 5-cycle together with a-v-b if v differs from both internal vertices; if v coincides with either internal vertex it gives a triangle. Thus, writing a=|A|, colouring that independent set together and every other vertex separately proves
```
|N_G(v) intersect A| <= a-k.
```
If |A|=k+1, every outside vertex has at most one neighbour in A, contrary to connectedness of A union any other class B, since |A|>1. Hence every class has size >=k+2.

Suppose |A|=k+2. The complement of H_A cannot have two disjoint edges or a triangle: either pattern would save two colours from the singleton colouring. A simple graph with neither pattern consists of a star plus isolates (if two intersecting edges share a centre, every other edge must contain that centre or complete a triangle). The complement is nonempty because connectedness of A union B for any other class forces some B-neighbourhood to contain two A vertices. Fix its star centre a0. Every B vertex with two or more A-neighbours has exactly two, one a0 and one leaf; all other B vertices have exactly one. For each a in A minus {a0}, connectedness of A union B requires a B-neighbour that also sees another A vertex. Such a neighbour necessarily sees a0 and cannot serve two different leaves. Thus a0 has >=k+1 neighbours in every B. Applying the degree bound above with B in place of A gives |B|>=2k+1. Consequently a graph with a (k+2)-vertex class has >=2k^2+1 vertices; if there is no such class then all classes have >=k+3 vertices. In either case n>=k(k+3), since k>=3. This is a class-structural bound, not a claim that it beats all global Moore-type bounds.

A second, independent pair-size bound: each total dominating set D of the connected induced graph G[A union B] supplies a cover of A by the A-neighbourhoods of D intersect B. These are H_A-independent; assigning each A vertex to one covering neighbourhood gives an H_A colouring, so |D intersect B|>=k+1. Symmetrically |D intersect A|>=k+1. The classical Cockayne–Dawes–Hedetniemi total-domination bound gamma_t<=2|A union B|/3 for connected graphs on at least three vertices implies |A|+|B|>=3(k+1). Summing over unordered pairs gives n>=ceil(3k(k+1)/2). This uses the cited total-domination theorem, not a new proof of it. For equal classes and equality in this pair bound, the Brigham et al. equality characterization forces each pair graph to be a 2-corona of a connected graph (C3 and C6 have too few vertices). This may be useful for exact small-order searches.

## Formal verification and scope

[ThreePathColor.lean](../sims/ThreePathColor.lean), Git blob 772853c37bf68a9f77e99d45f73a4a2310f7553c, was checked locally using Lean 4.36.0-rc2 with `--error=hasSorry`. The three named theorems boundary, sees, and three_path_obstruction all report only propext, Classical.choice, Quot.sound. Proper and Unique explicitly quantify arbitrary vertex labels into the palette and equality of the induced partitions; onto ensures all k labels occur. The final theorem rules out a k-colouring of the path relation on a single class, with symmetry and properness only. For the simple graph interpretation triangle-freeness ensures that every such path has distinct endpoints; the finite chromatic-number and girth/total-domination corollaries above are mathematical deductions, not separately kernel-checked declarations. No custom axiom or native_decide.

The usual |A|>=k+1 bound is prior work (e.g. the paper *Some Concepts in List Coloring* explicitly cites this as known; https://citeseerx.ist.psu.edu/document?doi=3c51ebf1d92bf1882d70501040d030d82957a4dd&repid=rep1&type=pdf). Chao–Chen, *On uniquely 3-colorable graphs*, DOI 10.1016/0012-365X(93)90220-N, is also relevant. The stronger three-edge-path chromatic obstruction and class-structural corollaries need an independent scoped literature assessment; the classical total-domination bound and its equality cases are recorded in *Total domination good vertices in graphs*, https://ajc.maths.uq.edu.au/pdf/26/ajc_v26_p305.pdf (Theorems 1–2). No novelty assertion about those prior theorems. No extra original-solution count.
