# All four-factor categorical clique products are wedges of 7-spheres

Agent 25, 2026-12-02. Complete computer-assisted companion theorem, with a universal finite-support homology reduction and a deterministic exhaustive checker. Independent review pending. This does not increase the original-problem count separately from [the general negative result](matching-retract-agent25.md).

## Theorem

For every choice of finite nonempty alphabets A_1,A_2,A_3,A_4, the independence complex X of K_{|A_1|}×...×K_{|A_4|} is homotopy equivalent to a finite wedge of 7-spheres (possibly zero spheres, meaning a point). Thus the prescribed-dimension expectation is true for all three and four factors but false in general starting at five; [K2×K3^4 already fails](mixed-and-many-degrees-agent25.md). The four-factor theorem does not assume equal alphabet sizes.

The proof below reduces the infinite parameter space to fourteen relative complexes, each on at most 256 vertices, and an elementary all-binary case. It computes exact integral homology vanishing by an acyclic matching, not mod-p ranks or sampling.

## 1. Commuting alphabet folds and support decomposition

The following works for every r≥2. X(A_1,...,A_r) has vertices words, and a simplex is a family of distinct words every pair of which agrees in at least one coordinate. Choose a base label 0 in each alphabet. For every nonbase label a in coordinate i let p_{i,a} be the vertex map replacing a by 0 in that coordinate, and fixing all other labels. Equality is preserved under such maps, hence they are simplicial. They are commuting idempotents, also as endomorphisms of the integral augmented oriented simplicial chain complex (a simplex whose image repeats a vertex maps to zero).

For every tuple S=(S_i) of subsets of the nonbase labels, define the chain idempotent E_S as the product of (1-p_{i,a}) over a∈S_i and p_{i,a} over a∉S_i. These idempotents are mutually orthogonal and sum to the identity, by expanding the product of p+(1-p) over all labels. Therefore both chains and homology split as direct sums of their images. The E_S image is canonically isomorphic to the analogous image E on the smaller alphabets {0}∪S_i: first fold every inactive label to 0 and restrict, then include. This follows because the product of inactive folds is the chain retraction onto precisely that smaller word complex, and commutes with the active factors.

Write k_i=|S_i| and H_d^new(k_1,...,k_r;Z) for that smaller image homology with E the product of all active (1-p). Different choices of S with the same sizes give isomorphic images by relabeling. Thus there is an integral direct-sum decomposition

    H~_d(X(n_1,...,n_r);Z)
      ≅ ⊕_{0≤k_i≤n_i−1} (H_d^new(k_1,...,k_r;Z))^{⊕∏ binom(n_i−1,k_i)}.

If some k_i=0 the smaller complex is a simplex, so its reduced homology is zero. If all k_i=1, the graph is a disjoint matching of 2^(r−1) edges and the complex is S^(2^(r−1)−1). Every proper-support summand of that binary complex has a singleton alphabet and is zero, so the all-active summand equals its reduced homology.

## 2. Simultaneous double-occurrence lemma

Assume all k_i≥1 and at least one k_i≥2. In the smaller word complex X on alphabets {0,1,...,k_i}, let Y_{i,a} be the subcomplex of faces containing at most one word with coordinate i equal to a, for each active label a≠0. Put Y=⋃Y_{i,a}. Then

    H_d^new(k_1,...,k_r;Z) ≅ H_d(X,Y;Z).

Consequently this relative chain complex has a basis consisting precisely of independent word families in which every active label occurs at least twice, simultaneously in every coordinate. In particular H_d^new=0 whenever 2k_i>d+1 for any i. For r≥2 the only all-binary exception is already explicitly computed in Section 1.

Proof. Each fold preserves each Y_{i,a} and all their intersections; a fold never creates a nonbase label, and collapsing coincident vertices only lowers occurrence counts. Consider a nonempty collection J of selected coordinate-label pairs. Let Y_J be the intersection of its Y_{i,a}, and J_i the set selected in coordinate i. A vertex x is fully marked if x_i∈J_i for every i. Such a vertex is isolated in Y_J, because any compatible distinct word shares a selected label with x, violating its at-most-one condition. Let Y_J' be the subcomplex obtained by removing all these isolated vertices; it contains the all-zero word and is invariant under every fold.

Let p_J be the simultaneous fold of all selected labels in J. On Y_J', the identity and p_J are contiguous: in a face, any two distinct words share a label that is not selected (otherwise its count would be at least two), and that shared label is preserved by p_J. Each word and its own image share at least one unselected coordinate since the word is not fully marked. Hence the union of a face and its p_J-image is a simplex. Its selected-label counts are unchanged or smaller, since image words have no selected labels. This proves contiguity inside Y_J'. Therefore p_J induces the identity on every ordinary integral homology group of Y_J'. But E p_J=0 since J is nonempty and E includes (1-p) for each selected fold p. It follows that E annihilates H_*(Y_J').

The remaining ordinary H_0(Y_J) generators are the isolated vertices. Since some k_i≥2, for every such vertex x there exists an active label b in that coordinate not equal to x_i. Its fold p_{i,b} fixes x, so (1-p_{i,b}) annihilates its H_0 class. All folds commute, hence E kills each such generator. Thus E H_*(Y_J)=0 for every nonempty J, including degree 0. Inductively applying the ordinary Mayer–Vietoris exact sequence for finite unions, using that taking the image of a commuting idempotent is an exact functor, gives E H_*(Y)=0: the intersection of one Y_{i,a} with a union of others is itself a union of intersections, to which the induction applies.

The long exact sequence of (X,Y) now identifies E H_*(X) with E H_*(X,Y). On relative chains every active fold maps every simplex into Y (the corresponding active label disappears), so every fold acts as zero and E acts as identity. This proves the claimed isomorphism, also with reduced homology on X because E kills the augmentation and any constant H_0 class. QED.

This is a universal binomial-basis polynomiality theorem for Betti numbers: for r≥2 the degree in n_i of beta_d is at most floor((d+1)/2) in each variable, with nonnegative integral binomial-basis coefficients. The same direct-sum statement works for torsion groups. The all-binary component at degree 2^(r−1)−1 respects the bound.

## 3. Finite reduction for four factors

By Sections 1–2, to prove H~_d(X;Z)=0 for all d<7 and all alphabet sizes, it suffices to check k_i∈{1,2,3} (if k_i≥4, no relative face of size≤7). Sort the four k_i by symmetry. There are binomial(6,4)=15 profiles, one all-binary known directly. For each of the other fourteen profiles consider the relative chain complex whose basis consists of independent word families containing each nonbase label at least twice in each coordinate. Retain faces of size at most 8, i.e. chain degrees at most 7. This truncation computes the original relative H_d for d≤6, since the incoming boundary has degree ≤7.

We give an exact acyclic matching on the relative cells: order all words lexicographically; process vertices v in that order. At stage v, pair every as-yet-unmatched relative face F not containing v with F∪{v} if that is also an as-yet-unmatched relative face of size ≤8. These pairs are disjoint at the stage and each has incidence coefficient ±1. The matching is acyclic. Indeed any directed cycle in the face Hasse diagram with matched edges reversed would alternate matched upward and ordinary downward edges at two adjacent sizes. Choose the earliest pivot v among its matched edges. Since a matched upward edge adds v, somewhere on the cycle a downward edge removes v. Both endpoints of that downward edge are matched at stages no earlier than v, and hence available when v was processed; they are one another's unique v-toggle partners. They would have been paired to each other, contradicting that their edge is downward. This proves acyclicity.

By the elementary algebraic Morse cancellation lemma (equivalently eliminating unit boundary entries in the acyclic order), the relative truncated complex is chain-homotopy equivalent over Z to a free chain complex on the unmatched cells. One way to see the cancellation is to quotient by the subcomplex generated by matched upper cells and their boundaries: the matched lower incidence matrix is triangular with units after topologically ordering gradient dependencies, so this subcomplex is contractible and the quotient freely generated by unmatched cells. Thus if every unmatched cell has size 8, all H_d for d≤6 vanish integrally.

## 4. Deterministic exhaustive certificate

[Checker](../sims/four-factor-checker-agent25.cpp), C++17 with no external library, enumerates every relative face of size≤8 implicitly via a zero-suppressed decision diagram (ZDD). It is exact, with no numerical optimization and no random steps. Compile and run:

    g++ -O3 -std=c++17 four-factor-checker-agent25.cpp -o check
    python3 four-factor-replay-agent25.py ./check

The method has three stages, specified here so the finite proof is independently reproducible.

1. Enumerate maximal independent word families using standard pivoted Bron–Kerbosch on the compatibility graph. Maintain current clique S, available P, previously excluded X. A pivot in P∪X requires every not-yet-reported maximal extension to contain a vertex of P outside the pivot's open compatibility neighborhood; branch on these vertices, moving each from P to X after its branch. Prune only when some active label occurs fewer than twice in S∪P; no extension can then be a relative face. Every relative face extends to a maximal clique satisfying the monotone double-occurrence condition.
2. For each reported facet F, construct the family of all its subsets of size≤8 satisfying every active-label count≥2. Dynamic recursion scans vertices, branching omit/include, storing the remaining deficit (0,1,2) of each label and remaining size cap. A branch is pruned only if its suffix cannot meet a deficit or the cap is below the sum of deficits within some coordinate. Union these subset families exactly. The ZDD node (v,lo,hi) represents family lo ∪ {A∪{v}:A∈hi}; terminals 0 and 1 are empty family and family containing just the empty set. When hi=0 replace node by lo; otherwise hash-cons identical triples. Set union, intersection and difference recursively act on low/high branches of the smallest variable. This is simply exact compressed set arithmetic, not a heuristic.
3. For each pivot v, split current unmatched family into A (faces without v) and B (faces with v, with v removed). Its lower matched family is A∩B, and the new unmatched family is (A\B)∪{F∪{v}:F∈B\A}. Iterate all word pivots. The minimum cardinality in the final ZDD is recursively min(minsize(lo),1+minsize(hi)), with terminals +∞ and 0. Count and minimum suffice; no enumeration of the millions of critical top cells is needed. The checker returns failure if a lower cell remains.

Exact outputs (alphabet sizes k_i+1, in descending order; all counts include only the relative truncated family):

| Sizes | Relevant maximal facets | Initial relative cells | Unmatched cells | Minimum size |
|---|---:|---:|---:|---:|
|3,2,2,2|435|25515|3967|8|
|4,2,2,2|585|57888|30888|8|
|3,3,2,2|1044|195915|78403|8|
|4,3,2,2|1468|441286|313278|8|
|4,4,2,2|2234|1052733|919011|8|
|3,3,3,2|2455|1296792|825360|8|
|4,3,3,2|3029|3222720|2714392|8|
|4,4,3,2|3801|8614701|8038413|8|
|4,4,4,2|4545|23746320|23057208|8|
|3,3,3,3|5192|365852|183164|8|
|4,3,3,3|5497|203754|145314|8|
|4,4,3,3|6000|41166|31374|8|
|4,4,4,3|6616|2664|1368|8|
|4,4,4,4|7240|648|648|8|

All fourteen cases passed locally, about 17 seconds total. These unmatched counts are for the truncated relative chain complexes, not the actual top Betti numbers; cells of size≥9 can still kill top classes, and no such counts are claimed here. The proof uses only absence of lower critical cells.

## 5. From homology to homotopy

For any four-factor product, every four vertices admit a common compatible vertex: assign one distinct coordinate to each of the four words, copying its value in that coordinate. The same is true for fewer vertices. Consequently the compatibility flag complex is connected and simply connected. For a closed edge path of length ≥4, choose a common compatible vertex for four consecutive vertices and replace that three-edge segment by the two-edge segment through the common vertex; the intervening triangles give a homotopy, shortening the path. Coincident vertices or degeneracies cause no problem; loops of length≤3 fill in a flag complex. Thus every edge loop is null.

The [tensor-determinant span closure bound](matching-retract-agent25.md) shows that the complex has homotopy dimension at most 7, for any alphabet sizes. Sections 1–4 show its reduced integral homology vanishes below degree 7. The top group is free abelian since a finite 7-dimensional CW model has no higher cells. By simple connectivity and repeated Hurewicz, the complex is 6-connected and H_7 is represented by 7-spheres. A wedge of maps representing a basis of H_7 is a homology equivalence between simply connected CW complexes and hence a homotopy equivalence. If an alphabet has size one, the complex is a simplex. This completes the theorem.

For completeness, the earlier five-factor counterexamples do not contradict the double-occurrence theorem: the support profiles responsible for H_12 or H_14 have room for two occurrences of every active label. We do not claim the mixed-dimension wedge conjecture for r≥5. The same support method gives a finite decision framework for lower integral homology in any fixed number of factors, and makes exact Betti-polynomial calculations possible.
