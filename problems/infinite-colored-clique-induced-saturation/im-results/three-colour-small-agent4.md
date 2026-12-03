# All three-coloured targets on at most five vertices

Agent 4, 3 December 2026. A second partial solution of Bonamy et al., arXiv:2506.08810v3, Conjecture 26 / journal Conjecture 8.6. Together with [the r≥4 theorem](four-or-more-agent4.md), this leaves only three-coloured targets of order ≥6. Independent review and scoped novelty checks pending. No original verified increment.

## Theorem

Every surjective three-edge-coloured complete graph H on at most five vertices admits an H-free complete three-coloured host G on every infinite cardinal K, with K disjoint rooted copies of H through each edge changed in a nonempty recolouring of changed degree <K, each copy having the root as its sole changed edge.

## 1. Variable crossing and repeated-class colours

Use the root construction of the preceding manuscript, with H edge ij of desired colour b changed to a, the actual root-edge colour. Keep i,j singleton, blow up all other vertex labels to K vertices. Allow an independent repeat colour d_w inside each nonroot class w. Instead of requiring all new-old exclusive edges to have the same colour, give every edge from class w to an old-exclusive vertex colour c_w, independently of the old vertex. These are valid choices even if c_w differs between classes.

For a finite H, the gadget is H-free precisely when no assignment of its n labelled vertices to the n gadget classes, allowing repetitions but at most one vertex in each root class, preserves all pair colours. This is a finite exhaustive check; an assignment is realizable with distinct actual vertices because every nonroot class has infinite size.

For a potential crossing copy, partition H into nonempty old-exclusive A, nonempty new-exclusive B, and common-root S of size at most two. If |S|=2 its edge must have colour a. Every v in B must be monochromatic to A, with this colour equal to c_w for its chosen new class w. Enumerate all such partitions, every injection from S into the two roots, and every assignment B to nonroot classes (repetitions permitted). Reject the gadget if any assignment preserves all required colours within B∪S and its crossing colours to A. This test is sufficient even though it ignores the actual old-exclusive edges. Thus every passing gadget is a valid fixing operation on the class of H-free hosts, and the same transfinite iteration and greedy rooted-petal argument as in the preceding manuscript apply.

The checker first tries the constant-repeat/constant-cross singleton-root theorem; it then tries variable repeat and crossing colours on all failed transitions. The latter is a finite search over 3^(2(n−2)) choices per b-root, with exact backtracking. Both tests are constructive, not simulations.

## 2. Lexicographic-power certificate

Let F be a fixed finite edge-coloured complete graph with m≥2 vertices. Consider all sequences over its vertex alphabet on the ordinal K that differ at only finitely many positions from a fixed sequence visiting every digit cofinally (e.g. at ordinal λ+t, with λ=0 or limit and t finite, use t mod m). The cardinality is K. Colour a pair by the F-colour of its digits at their first differing position. Every tail contains every digit cofinally; every cylinder obtained by fixing a prefix of length <K that agrees with the fixed sequence except finitely often contains K vertices, by changing one later digit.

A finite coloured graph W is attainable in this lexicographic host exactly when either |W|≤1 or it has a partition into at least two nonempty parts, with each pair of parts joined monochromatically, whose quotient embeds colour-preservingly into F, and every part is itself attainable. Necessity follows by partitioning an embedded W at the first differing coordinate among its vertices. Sufficiency follows recursively by choosing a later coordinate, putting the parts in distinct digit cylinders, and extending recursively inside those cylinders. The recursion decreases the number of vertices. The same sufficiency works with one vertex of W prescribed to be any fixed host vertex: choose the splitting coordinate arbitrarily late where that host vertex's digit equals its assigned quotient digit. Recursively embed its own part with that vertex still prescribed. For every other vertex the construction provides a disjoint terminal cylinder of K choices, with all inter-cylinder colours fixed.

To certify saturation of H, require H not attainable. For every base edge xy of colour a in F and every b≠a, choose a b-edge uv in H, recolour it a to form W, and find such a partition of W with u,v in different parts, whose quotient embeds into F with these parts mapping to x,y (in either order) and whose parts are attainable. This is sufficient for any actual host pair with first differing digits x,y: apply the partition at that very coordinate and recursively embed its parts, fixing the one prescribed vertex in each of the two rooted parts. The disjoint terminal cylinders allow greedy choices avoiding all other changed pairs, and K disjoint petals as above.

The exact partition recursion in the checker verifies the following explicit bases (strings in lexicographic unordered-pair order, as are all target strings below):
- H=012 (rainbow triangle), F=000112 on four vertices.
- H=000012, F=000112 on four vertices.
- H=001112, F=110111110212010 on six vertices.

Each base is independently tested for H-unattainability and every root edge/alternative-colour requirement, not just for induced H-freeness of F itself. The six-vertex base was located by a heuristic search, but only its finite exact certificate is used in the proof.

## 3. Universal-vertex core extension

Suppose a surjective finite coloured graph C has fixing operations for every root transition on the class of C-free graphs, and no c-universal vertex (no vertex incident only to edges of colour c). Let H be obtained by adding any fixed number t≥1 of c-universal vertices, all mutually joined with colour c. For any C-free old host and any root transition, first perform the fixing operation for C, then add K new vertices of colour c to every vertex of the extended host and to one another. The latter extension remains C-free: any induced C using a new vertex would have a c-universal vertex. Following a perturbation, choose a C copy through the root using the fixing gadget, then choose t of the new vertices avoiding all changed neighbours of already selected vertices. This gives H. Repeating gives K disjoint petals when the fixing gadgets have K options; iterating the operations over every root gives an H-free host because it is C-free.

Two target representatives on five vertices remain after variable gluing and lexicographic checks: 0000011220 and 0000011221. Their vertex 0 is 0-universal. Their four-vertex cores have strings 011220 and 011221 respectively; each uses all three colours, has no 0-universal vertex, and passes the constant-repeat/constant-cross fixing criterion for all six transitions. The checker verifies each of these facts exactly. Thus the core-extension lemma handles them.

## 4. Exhaustive certificate

The single dependency-free [checker](../sims/color3_small.py) enumerates restricted-growth strings on the binomial(n,2) unordered pairs using exactly three colours; these represent all colour permutations. It further identifies every vertex-permutation orbit by normalizing each permuted string. The first stage tries the constant gadget theorem; the second tries variable repeat and crossing colours for all failed transitions. The explicit lex and core certificates handle every remaining target.

Local run (counts of colour/vertex-isomorphism classes):
```
order 3 total,constant,variable,explicit [1, 0, 0, 1]
order 4 total,constant,variable,explicit [9, 6, 1, 2]
order 5 total,constant,variable,explicit [124, 116, 6, 2]
TOTAL [134, 122, 7, 5] PASS
```
The five explicit exceptions are exactly the three lex targets and two core targets listed above. The proof is exhaustive at these orders, and the extension lemma and variable-gadget/lex criteria also apply to larger targets.

## Frontier

For larger three-colour targets, if any crossing colour has no compatible cut, the constant gadget theorem already solves every relevant transition. Difficult all-bad targets admit simultaneous colour cuts. Their near-dominant-vertex structure and variable crossing rules may permit bounded reductions or larger core-extension families. The current result does not settle n≥6 in full.
